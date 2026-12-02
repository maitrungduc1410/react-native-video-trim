---
'react-native-video-trim': patch
---

Fix trimming on Android (`showEditor()` and `trim()`) for videos whose audio can't be stored in an MP4, such as AMR from some camera apps. The audio is now converted to AAC instead of failing with "Could not find tag for codec". Videos with AAC or MP3 audio are still trimmed without re-encoding the audio.
