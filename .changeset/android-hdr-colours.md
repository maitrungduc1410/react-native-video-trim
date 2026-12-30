---
'react-native-video-trim': patch
---

Fix HDR videos losing their colour information on Android when they are re-encoded, for example by `compress()` or a precise trim. The H.264 stream now says it is HDR, not only the MP4 container.
