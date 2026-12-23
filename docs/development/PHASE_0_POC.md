# Phase 0
Status: planned, not tested.

- Verify Flutter stable SDK and pin version; build `flutter build web --release --wasm`.
- Test Skwasm and JS/CanvasKit fallback in browsers.
- Build shared Content AST and semantic HTML with matching Flutter content, no-JS fallback and accessible handoff.
- Verify go_router deep links, 404, locale query, canonical and hreflang.
- Integrate user_ui_settings via Host Adapter; test anonymous preferences and Wasm compatibility.
- Assess Workspace package reuse without modifying upstream.
- Measure cold/warm startup and accessibility; test controlled Cloudflare deployment only.
- Record actual evidence, limitations and WEB IDs (323–411, 337-1–6, 449–466, 511–519). Stop for acceptance review.