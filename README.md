# MIQLA Web v2 — browser MVP

A static browser-based video trimmer. It processes a user-selected local video with FFmpeg.wasm.
No backend, API key, or account is required for the local trimming workflow.

## Run
Open `index.html` from a static web host (recommended) or a local HTTP server. The FFmpeg engine is loaded from jsDelivr on first use, so internet access is needed for the engine download.

## Current verified scope
- Responsive Arabic RTL UI.
- Local video file selection and preview.
- Start/end time validation.
- MP4 clip export in the browser using FFmpeg.wasm.
- Download link for each generated clip.

## Not implemented
- Automatic YouTube URL downloading (requires a compliant server-side fetch workflow).
- AI highlight/viral moment detection.
- Automatic speech recognition, subtitles, and burned-in captions.
- Production hosting / domain deployment.

This MVP intentionally does not claim those features. Browser-only YouTube downloading is blocked by platform/CORS restrictions in typical deployments.
