import Cocoa
import FlutterMacOS

class MainFlutterWindow: NSWindow {
  override func awakeFromNib() {
    let flutterViewController = FlutterViewController()
    let windowFrame = self.frame
    self.contentViewController = flutterViewController
    self.setFrame(windowFrame, display: true)
    // The app is dark only, and needs room for the panel beside the globe:
    // MapKit on macOS cannot keep its legal link clear of a sheet.
    self.appearance = NSAppearance(named: .darkAqua)
    self.contentMinSize = NSSize(width: 860, height: 560)

    RegisterGeneratedPlugins(registry: flutterViewController)

    super.awakeFromNib()
  }
}
