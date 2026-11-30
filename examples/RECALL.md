
<!-- vim: set foldmethod=marker fmr=###,--- :-->

# Recall

### 2026-11-20

The tide chart now reads the station from the URL (`?station=brest`) and falls back to Brest; tested in the browser but not on a phone. The French month names are done. Very next step: check the layout on a narrow screen, then upload.

### 2026-11-18

Switched the tide data from the old XML feed to the JSON one; the parser is in `tides.js` with three unit tests in `tides.test.js`, all passing. Dates still show in English. Very next step: French month names.
