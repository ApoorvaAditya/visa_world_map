"""Turns Natural Earth's 1:50m map units into the app's compact map asset.

Usage: python3 tool/data/build_map.py <units.geojson> <world.json>

"Map units", not "countries": the latter merges French Guiana, Reunion and
others into France, so a Schengen visa would colour them wrongly.

Output:
  shapes[]: code (null for areas nobody's rules apply to, drawn but not
            tappable), polygons[]: rings[]: flat [lng, lat, dLng, dLat, ...]
            in hundredths of a degree, first pair absolute, the rest deltas.
            The first ring is the outline, the others are holes.
  places{}: code -> center [lat, lng], bounds [west, south, east, north] of
            the main landmass, dot (true when too small to tap as a shape).
"""

import json
import sys

import codes

SCALE = 100
# A place whose main landmass is smaller than this (degrees) gets a dot.
DOT_BELOW = 1.0

# Natural Earth units without an ISO code, by GU_A3.
UNITS_WITHOUT_ISO = {
    "KOS": codes.KOSOVO,
    "CYN": codes.NORTHERN_CYPRUS,
    "SOL": codes.SOMALILAND,
    "KAS": None,  # Siachen Glacier: no civilian entry rules.
}

# Places with entry rules that the 1:50m data does not draw: (lat, lng).
POINTS = {
    "BVT": (-54.42, 3.36),
    "GIB": (36.14, -5.35),
    "UMI": (19.28, 166.65),
    codes.ABKHAZIA: (43.0, 41.0),
    codes.SOUTH_OSSETIA: (42.23, 43.97),
    codes.TRANSNISTRIA: (46.84, 29.63),
    codes.AKROTIRI_AND_DHEKELIA: (34.98, 33.75),
}


def quantise(ring):
    points = []
    for lng, lat in ring:
        point = (round(lng * SCALE), round(lat * SCALE))
        if not points or points[-1] != point:
            points.append(point)
    if len(points) > 1 and points[0] == points[-1]:
        points.pop()  # The app closes rings itself.
    return points


def delta_encode(points):
    flat = list(points[0])
    for (x0, y0), (x1, y1) in zip(points, points[1:]):
        flat += [x1 - x0, y1 - y0]
    return flat


def area(points):
    return abs(
        sum(x0 * y1 - x1 * y0 for (x0, y0), (x1, y1) in zip(points, points[1:] + points[:1]))
    ) / (2 * SCALE * SCALE)


def bounds(points):
    xs, ys = zip(*points)
    return [min(xs) / SCALE, min(ys) / SCALE, max(xs) / SCALE, max(ys) / SCALE]


def code_of(properties):
    iso = properties["ISO_A3_EH"]
    if iso != "-99":
        return iso
    unit = properties["GU_A3"]
    if unit not in UNITS_WITHOUT_ISO:
        sys.exit(f"No code for map unit {unit} ({properties['NAME']})")
    return UNITS_WITHOUT_ISO[unit]


def main(source, target):
    with open(source, encoding="utf-8") as file:
        features = json.load(file)["features"]

    shapes, largest = {}, {}
    for feature in features:
        code = code_of(feature["properties"])
        geometry = feature["geometry"]
        parts = geometry["coordinates"]
        if geometry["type"] == "Polygon":
            parts = [parts]
        for part in parts:
            rings = [quantise(ring) for ring in part]
            outline = rings[0]
            if len(outline) < 3:
                continue
            holes = [ring for ring in rings[1:] if len(ring) >= 3]
            shapes.setdefault(code, []).append(
                [delta_encode(ring) for ring in [outline, *holes]]
            )
            if code is not None:
                size = area(outline)
                if size > largest.get(code, (0, None, None))[0]:
                    label = feature["properties"]
                    largest[code] = (size, bounds(outline), (label["LABEL_Y"], label["LABEL_X"]))

    places = {}
    for code, (_, box, (lat, lng)) in largest.items():
        west, south, east, north = box
        # The label may sit on another island than the main one.
        if not (west <= lng <= east and south <= lat <= north):
            lat, lng = (south + north) / 2, (west + east) / 2
        places[code] = {
            "center": [round(lat, 2), round(lng, 2)],
            "bounds": box,
            "dot": max(east - west, north - south) < DOT_BELOW,
        }
    for code, (lat, lng) in POINTS.items():
        if code in places:
            sys.exit(f"{code} has a shape now: remove it from POINTS")
        places[code] = {
            "center": [lat, lng],
            "bounds": [lng - 0.5, lat - 0.5, lng + 0.5, lat + 0.5],
            "dot": True,
        }

    output = {
        "shapes": [
            {"code": code, "polygons": polygons}
            for code, polygons in sorted(shapes.items(), key=lambda item: item[0] or "")
        ],
        "places": dict(sorted(places.items())),
    }
    with open(target, "w", encoding="utf-8") as file:
        json.dump(output, file, separators=(",", ":"), ensure_ascii=False)
        file.write("\n")
    points = sum(len(r) // 2 for ps in shapes.values() for p in ps for r in p)
    dots = sum(place["dot"] for place in places.values())
    print(f"{len(shapes)} shapes, {points} points, {len(places)} places, {dots} dots")


if __name__ == "__main__":
    main(*sys.argv[1:])
