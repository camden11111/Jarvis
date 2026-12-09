# JARVIS — Personal Knowledge System

## Run locally
- **Mac:** extract the ZIP, open the `JARVIS-REBUILT` folder, double-click `START-JARVIS.command`. Keep Terminal open.
- **Windows:** extract the ZIP and double-click `START-JARVIS.bat`. Python 3 and the `py` launcher must be installed.
- Do not open `index.html` directly; the app uses a local web server.

## Features in this build
- Dark navy / deep-blue responsive workspace.
- Overview dashboard and animated knowledge network visualization.
- Local library, inbox, projects, tasks, and capture modal.
- Local browser storage and JSON backup/restore.
- ChatGPT export ZIP importer: reads `conversations.json` locally in the browser using JSZip from a CDN, imports messages and makes searchable conversation summaries.
- Assistant chat UI with a configurable HTTPS server endpoint.
- Installable PWA shell when deployed over HTTPS.

## Import ChatGPT conversations
1. In ChatGPT, open Settings → Data Controls → Export Data.
2. Download the ZIP from the email when it is ready.
3. In JARVIS open Settings → Import ChatGPT history and choose the ZIP.
4. The ZIP is read in your browser. Imported conversation text is stored in this browser's local storage.

## AI connection and security
This app does **not** ship with an OpenAI API key, a hosted AI backend, or API credits. To enable live AI, deploy a server-side endpoint that accepts POST JSON `{ "message": "...", "context": "...", "chats": [] }` and returns `{ "reply": "..." }`. Store provider API credentials only as server-side secrets. Do not put API keys in `app.js`, browser settings, or public hosting. The app's Assistant sends recent note context and recent imported chat excerpts to the endpoint you configure.

## Privacy and limitations
- Notes and imported chats are stored in the browser's local storage on this device/profile. They are not automatically synced to other devices.
- If you send a prompt while an AI endpoint is configured, the supplied context is sent to that endpoint.
- This is a local-first starter app, not a hosted production service. Google sign-in, Supabase sync, end-to-end encryption for the whole library, conflict resolution, and full background auto-organization are not included in this rebuild.
- The brain visualization is a lightweight animated network illustration, not a 3D anatomical model.
- JSZip is loaded from a CDN for ZIP import; internet access is required for that library unless you vendor it locally.
- For iPad use, deploy the folder to an HTTPS static host, then open it in Safari and use Share → Add to Home Screen. A server running on your computer does not automatically make the app available on your iPad.
