---
'react-native-video-trim': patch
---

Fix an iOS crash ("Seeking is not possible to time {INVALID}") in `showEditor()` when dragging the trim handles near the end of the video with `maxDuration` set. The selection now always stays inside the video.
