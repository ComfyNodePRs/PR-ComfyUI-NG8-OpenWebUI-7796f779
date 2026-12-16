# NG8 Open WebUI for ComfyUI

Extract ComfyUI-NG8-OpenWebUI directly under custom_nodes. Requires the existing ComfyUI Python packages numpy, Pillow and aiohttp. No pip install required.

## Connection

Set `OPENWEBUI_URL` and `OPENWEBUI_API_KEY` in your ComfyUI launcher before startup. For optional Windows credential storage, run ./setup.ps1 from this directory once. Enter the Open WebUI HTTPS base URL including the port, without /api, and a personal API key. The URL and Windows DPAPI-protected secret are stored outside the node under %LOCALAPPDATA%/NG8-OpenWebUI/settings.json. Use the same Windows user and machine at startup. Run setup again to rotate credentials.

Call startup.ps1 with the PowerShell call operator & before launching ComfyUI in the same process. Alternatively set OPENWEBUI_URL and OPENWEBUI_API_KEY in the launcher environment yourself. Restart ComfyUI after changes. Startup puts the decrypted key in process memory and the environment. Only use trusted nodes and trusted users on this ComfyUI instance. Anyone able to queue this node can use your configured Open WebUI account. Prefer a limited account with model, skills and chat access.

Leave server_override empty for sharing. An explicit override is saved in the workflow. Only exact HTTPS base URLs in OPENWEBUI_URL or comma-separated OPENWEBUI_ALLOWED_URLS can receive the same key. No redirects, proxies or self-signed certificate bypass. Model names, selected skill IDs, prompts and ordinary inputs can appear in workflows and output metadata. Check other nodes separately before publishing.

## Use

Restart and refresh the browser. Add NG8 → Open WebUI → NG8 Open WebUI. Click Refresh / select model and skills. Pick a model explicitly and check any number of skills. Apply. You can also type model and comma-separated skill IDs directly. If you change servers, refresh the list and clear stale selections. The list refreshes only on click.

Enter your system prompt and user prompt. Connect enhanced_prompt to the downstream text encoder. The other outputs are original_prompt and statistics (JSON, elapsed seconds, optional server usage including duration fields in nanoseconds). Execution requires a connected downstream output such as a text display. Preview displays the returned prompt. Bypass returns the original prompt without requesting a completion. Cache uses ComfyUI input caching. Disable it to force a fresh completion after remote skill edits. Refreshing the catalog alone does not invalidate a cached result.

Optional images are sent as ordered PNGs. Connect one image or a batch to `images`. The node sends each frame in batch order. Leave it disconnected for text only. Use the system prompt to define each image’s role. No automatic resizing. Thinking and max_tokens are sent as request parameters and provider support can vary. Timeout applies to network operations. Truncated responses flagged by the server raise an error.

## Example prompts

Turbo 6-step

    Write a MiniMax H3 video prompt. Treat supplied images as first and last frames. Return only the finished prompt.

Vantage Loader

    Write a MiniMax H3 video prompt. Treat supplied images as visual references, not first or last frames. Return only the finished prompt.

Suggested skills are ng8-minimax-h3, ng8-video and ng8-characters. Camera defaults belong in the skill.

## Smoke test

Use a text display before connecting an expensive workflow. Test bypass, then a short text request, then two distinct stills with a request to describe each in order. Verify that a saved workflow with blank override has no connection details. For removal, remove the startup call and node folder, revoke the key and remove the local settings file.
