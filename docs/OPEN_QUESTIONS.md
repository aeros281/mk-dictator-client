# Open questions

Suggestions are starting points, not decisions.

1. **Should the server acknowledge UDP motion?** Without it the app cannot detect blocked UDP and switch to the WebSocket by itself. It needs a schema change, which starts in the server.
2. **What comes next?** See the "Later" list in [REQUIREMENTS.md](REQUIREMENTS.md).
3. **How will releases be signed?** Release builds use the debug key for now. A real key is needed before publishing.
