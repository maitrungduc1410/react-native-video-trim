---
'react-native-video-trim': patch
---

Fix HDR videos losing most of their frames on Android when `compress()`, `trim()` or the editor re-encodes them at a size that isn't a multiple of 16, such as 1920x1080 (regression in 8.4.2).
