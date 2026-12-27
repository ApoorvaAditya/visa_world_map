// The globe on Android and web. `web_globe.dart` sends what to show and gets
// taps back. Everything it needs is in this folder: it never uses the network.
'use strict';

const UNLIT = 'rgba(6, 10, 20, 0.35)';
const EDGE = 85.0511287798; // Where the square world of web maps ends.

const send = (message) => {
  const text = JSON.stringify(message);
  if (window.Host) window.Host.postMessage(text);
  else window.parent.postMessage(text, window.location.origin);
};
// Without WebGL the map below cannot start. The app says so instead.
window.addEventListener('error', () => send({ type: 'failed' }));

const map = new maplibregl.Map({
  container: 'globe',
  attributionControl: false,
  center: [20, 20],
  zoom: 1.6,
  minZoom: 0.4,
  maxZoom: 5.5,
  maxPitch: 0,
  dragRotate: false,
  pitchWithRotate: false,
  style: {
    version: 8,
    projection: { type: 'globe' },
    // More would lie over the colours like fog.
    sky: { 'atmosphere-blend': 0.12 },
    sources: {
      earth: {
        type: 'image',
        url: window.earthAtNight,
        coordinates: [[-180, EDGE], [180, EDGE], [180, -EDGE], [-180, -EDGE]],
      },
      shapes: { type: 'geojson', data: { type: 'FeatureCollection', features: [] } },
      dots: { type: 'geojson', data: { type: 'FeatureCollection', features: [] } },
    },
    layers: [
      { id: 'sea', type: 'background', paint: { 'background-color': '#0a0f1a' } },
      { id: 'earth', type: 'raster', source: 'earth', paint: { 'raster-brightness-min': 0.03, 'raster-saturation': -0.1, 'raster-fade-duration': 0 } },
      { id: 'fill', type: 'fill', source: 'shapes', paint: { 'fill-color': UNLIT, 'fill-antialias': false } },
      { id: 'border', type: 'line', source: 'shapes', paint: { 'line-color': 'rgba(255, 255, 255, 0.3)', 'line-width': 0.6 } },
      { id: 'selected', type: 'line', source: 'shapes', filter: ['==', ['get', 'code'], '-'], paint: { 'line-color': '#fff', 'line-width': 2 } },
      { id: 'dots', type: 'circle', source: 'dots', paint: { 'circle-radius': 3.5, 'circle-color': 'rgba(255, 255, 255, 0.35)', 'circle-stroke-color': '#fff', 'circle-stroke-width': 0 } },
    ],
  },
});
map.touchZoomRotate.disableRotation();
map.keyboard.disableRotation();

// The globe grows towards the poles, as web maps do: how many degrees fit
// depends on the latitude in the middle.
const stretch = (lat) => Math.cos((lat * Math.PI) / 180);
// The `turn` that is still running.
let flight = null;
map.on('moveend', () => { flight = null; });

const commands = {
  // GeoJSON of the places. Only sent once.
  shapes({ shapes, dots }) {
    map.getSource('shapes').setData(shapes);
    map.getSource('dots').setData(dots);
    map.once('idle', () => send({ type: 'shown' }));
  },
  // Colour per code, already with its opacity for areas.
  colors({ lit }) {
    const code = ['get', 'code'];
    const pick = (key, otherwise) => ['case',
      ['has', code, ['literal', lit]],
      ['to-color', ['get', key, ['get', code, ['literal', lit]]]],
      otherwise];
    map.setPaintProperty('fill', 'fill-color', pick('fill', UNLIT));
    map.setPaintProperty('border', 'line-color', pick('line', 'rgba(255, 255, 255, 0.3)'));
    map.setPaintProperty('dots', 'circle-color', pick('line', 'rgba(255, 255, 255, 0.35)'));
  },
  select({ code }) {
    map.setFilter('selected', ['==', ['get', 'code'], code ?? '-']);
    map.setPaintProperty('dots', 'circle-stroke-width', ['case', ['==', ['get', 'code'], code ?? '-'], 2, 0]);
  },
  // `span` is how many degrees should fit; none shows the whole globe.
  turn(command) {
    const { lat, lng, span, padding, animate } = command;
    const room = Math.min(window.innerWidth - padding.left - padding.right, window.innerHeight - padding.top - padding.bottom);
    const scale = span ? (room * 0.7 * 360) / (512 * span) : (room * 1.25 * Math.PI) / 512;
    const zoom = Math.log2(scale * stretch(lat));
    const camera = { center: [lng, lat], zoom: Math.min(Math.max(zoom, 0.4), 4.5), padding };
    if (animate) {
      map.flyTo({ ...camera, duration: 1400, essential: true });
      flight = command;
    } else {
      map.jumpTo(camera);
    }
  },
  // Something else covers the edges now.
  pad({ padding }) {
    if (flight) commands.turn({ ...flight, padding });
    else map.easeTo({ padding });
  },
  zoom({ times }) {
    map.zoomTo(map.getZoom() + Math.log2(times));
  },
};

const receive = (text) => {
  const { type, ...command } = JSON.parse(text);
  commands[type](command);
};
window.receive = receive;
window.addEventListener('message', (event) => {
  if (event.source === window.parent && event.origin === window.location.origin && typeof event.data === 'string') receive(event.data);
});

map.on('click', ({ point, lngLat }) => {
  // Next to the globe the library answers with the nearest point on it.
  if (map.project(lngLat).dist(point) > 2) return send({ type: 'space' });
  send({
    type: 'tap',
    lat: lngLat.lat,
    lng: lngLat.wrap().lng,
    // Degrees under a finger.
    reach: (20 * 360 * stretch(map.getCenter().lat)) / (512 * 2 ** map.getZoom()),
  });
});
// Names, for a mouse.
const name = new maplibregl.Popup({ closeButton: false, closeOnClick: false, className: 'name', offset: 12 });
map.on('mousemove', ({ point, lngLat, originalEvent }) => {
  const [place] = originalEvent.buttons ? [] : map.queryRenderedFeatures(point, { layers: ['dots', 'fill'] });
  map.getCanvas().style.cursor = place?.properties.name ? 'pointer' : '';
  if (place?.properties.name) name.setLngLat(lngLat).setText(place.properties.name).addTo(map);
  else name.remove();
});
map.on('mouseout', () => name.remove());

map.once('load', () => send({ type: 'ready' }));
