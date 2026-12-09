# JARVIS — Personal Knowledge System

## Run locally
- **Mac:** extract the ZIP, open the `JARVIS-REBUILT` folder, double-click `START-JARVIS.command`. Keep Terminal open.
- **Windows:** extract the ZIP and double-click `START-JARVIS.bat`. Python 3 and the `py` launcher must be installed.
- Do not open `index.html` directly; the app uses a local web server.

## JARVIS voice commands
Tap the floating orb, tap the microphone, and speak a command. On iPad, use Safari over HTTPS and allow microphone access.

Built-in local commands (no AI API key required):
- `Remember that ...` — saves a memory in the Second Brain.
- `Note ...` — saves a note.
- `Add task ...` — creates a task.
- `Remind me to ...` — creates a local task, then can hand it to an Apple Shortcut.
- `Search the web for ...` — opens a Google search.
- `Search my brain for ...` — searches saved notes.
- `Open YouTube`, `Open Maps`, `Open Music`, `Open Safari`, `Open Shortcuts`, `Open Calendar`, `Open Messages`.
- `Text [contact] saying [message]` — opens a message draft; choose the recipient and press Send yourself.
- `Run shortcut [shortcut name] with [text]` — hands the text to an Apple Shortcut.
- `Show my tasks`, `What do you remember?`, `Export my workspace`.

## Apple Shortcuts setup (recommended for Reminders and device actions)
1. On the iPad, open Apple's **Shortcuts** app and create a shortcut named `Jarvis Add Reminder`.
2. Add the action **Add New Reminder**. Set its title to **Shortcut Input**. Optionally add a due date prompt.
3. Save the shortcut. In JARVIS → Settings → iPad Automation, enter the exact shortcut name and save.
4. Say `Remind me to ...`. JARVIS creates a local task and opens the shortcut with your spoken text. Review the action and approve any iPadOS prompts.
5. For other actions, create your own Shortcuts and call them with `Run shortcut [name] with [text]`.

iPadOS deliberately restricts third-party websites from silently controlling other apps or changing system settings. JARVIS can open supported app links and hand work to Shortcuts, but it cannot bypass iPadOS permission prompts. Message drafts are not sent automatically.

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
This app does **not** ship with a hosted conversational AI backend, API key, or API credits. Local voice commands work without one; open-ended AI conversation requires a secure server endpoint. To enable live AI, deploy a server-side endpoint that accepts POST JSON `{ "message": "...", "context": "...", "chats": [] }` and returns `{ "reply": "..." }`. Store provider API credentials only as server-side secrets. Do not put API keys in `app.js`, browser settings, or public hosting. The app's Assistant sends recent note context and recent imported chat excerpts to the endpoint you configure.

## Privacy and limitations
- Notes and imported chats are stored in the browser's local storage on this device/profile. They are not automatically synced to other devices.
- If you send a prompt while an AI endpoint is configured, the supplied context is sent to that endpoint.
- This is a local-first starter app, not a hosted production service. Google sign-in, Supabase sync, end-to-end encryption for the whole library, conflict resolution, and full background auto-organization are not included in this rebuild.
- The brain visualization is a lightweight animated network illustration, not a 3D anatomical model.
- JSZip is loaded from a CDN for ZIP import; internet access is required for that library unless you vendor it locally.
- For iPad use, deploy the folder to an HTTPS static host, then open it in Safari and use Share → Add to Home Screen. Microphone access and Apple app handoffs require HTTPS and iPadOS permission. A server running on your computer does not automatically make the app available on your iPad.
