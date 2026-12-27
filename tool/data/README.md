# Data conversion scripts

One-time conversions, Python standard library only. The app never runs them;
their output in `assets/` is committed. Keep them to refresh the data or to
add another passport.

```bash
# Map outlines: Natural Earth 1:50m "map units" (public domain), v5.1.2
curl -L -o /tmp/units.geojson https://raw.githubusercontent.com/nvkelso/natural-earth-vector/v5.1.2/geojson/ne_50m_admin_0_map_units.geojson
python3 tool/data/build_map.py /tmp/units.geojson assets/map/world.json
```
