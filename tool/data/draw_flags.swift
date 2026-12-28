// Draws a flag as a waving cloth, so that it looks at home among flag emoji.
// The shape and the light are computed here; nothing is taken from a font.
//
//   swift tool/data/draw_flags.swift flag.svg assets/flags/XAB.png left
//
// The last word says which part stays where the flag is longer than the cloth:
// left (for a flag with something in its corner) or center.
import AppKit

let arguments = CommandLine.arguments
guard arguments.count == 4, let picture = NSImage(contentsOfFile: arguments[1]),
      ["left", "center"].contains(arguments[3])
else {
  print("usage: draw_flags.swift <flag.svg> <out.png> <left|center>")
  exit(1)
}

func bitmap(_ width: Int, _ height: Int) -> CGContext {
  CGContext(
    data: nil, width: width, height: height, bitsPerComponent: 8,
    bytesPerRow: width * 4, space: CGColorSpace(name: CGColorSpace.sRGB)!,
    bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
}

let width = 240
let cloth = 154.0  // height
let wave = 10.0
let height = Int(cloth + 2 * wave)
let corner = 3.0
let samples = 4  // along each side of a pixel

// The flag itself, larger than needed and as tall as the cloth.
let scale = 4.0
let flagHeight = Int(cloth * scale)
let flagWidth = Int(
  max(Double(width), cloth * picture.size.width / picture.size.height) * scale)
let flat = bitmap(flagWidth, flagHeight)
flat.interpolationQuality = .high
NSGraphicsContext.current = NSGraphicsContext(cgContext: flat, flipped: false)
picture.draw(in: NSRect(x: 0, y: 0, width: flagWidth, height: flagHeight))
let flag = flat.data!.bindMemory(to: UInt8.self, capacity: flagWidth * flagHeight * 4)
let cut = Double(flagWidth) - Double(width) * scale
let start = arguments[3] == "left" ? 0 : cut / 2

let result = bitmap(width, height)
let out = result.data!.bindMemory(to: UInt8.self, capacity: width * height * 4)

for y in 0..<height {
  for x in 0..<width {
    var sum = [0.0, 0.0, 0.0, 0.0]
    for sample in 0..<(samples * samples) {
      let px = Double(x) + (Double(sample % samples) + 0.5) / Double(samples)
      let py = Double(y) + (Double(sample / samples) + 0.5) / Double(samples)
      let phase = (px / Double(width) + 0.03) * 2 * .pi * 0.9
      let cy = py - wave - wave * sin(phase)
      // How far inside the cloth, whose corners are round.
      let dx = max(corner - px, px - (Double(width) - corner), 0)
      let dy = max(corner - cy, cy - (cloth - corner), 0)
      let inside = dx > 0 && dy > 0
        ? corner - hypot(dx, dy)
        : min(px, Double(width) - px, cy, cloth - cy)
      if inside <= 0 { continue }
      // Folds that face the light are brighter.
      let light = 0.905 - 0.085 * cos((px / Double(width) + 0.02) * 2 * .pi * 1.12)
      let fx = min(flagWidth - 1, Int(start + px * scale))
      let fy = min(flagHeight - 1, max(0, Int(cy * scale)))
      let hem = max(0, 1 - inside / 3.6) * 0.5
      for channel in 0..<3 {
        let color = Double(flag[(fy * flagWidth + fx) * 4 + channel]) * light
        sum[channel] += color * (1 - hem) + 130 * hem
      }
      sum[3] += 255
    }
    for channel in 0..<4 {
      out[(y * width + x) * 4 + channel] = UInt8(sum[channel] / Double(samples * samples))
    }
  }
}

let png = NSBitmapImageRep(cgImage: result.makeImage()!)
  .representation(using: .png, properties: [:])!
try! png.write(to: URL(fileURLWithPath: arguments[2]))
