# OpenCode

Open source AI coding agent.

Alternative to [Claude Code], [Gemini CLI] and [Pi].

1. [TL;DR](#tldr)
1. [Gotchas](#gotchas)
1. [Troubleshooting](#troubleshooting)
   1. [Ollama ignores context size settings](#ollama-ignores-context-size-settings)
1. [Further readings](#further-readings)
   1. [Sources](#sources)

## TL;DR

Includes LSP integration and automatically configures language servers for the LLM.\
Supports running multiple parallel agents on the same project (_multi-session_), and sharing sessions via links.\
Stores **no** code or context data.\
Supports multiple model providers (Models.dev. Claude, GPT, Gemini, local servers).\
Includes free models by default.

<details>
  <summary>Setup</summary>

```sh
# Install
brew install 'anomalyco/tap/opencode'  # or 'opencode'
docker run -it --rm 'ghcr.io/anomalyco/opencode'
mise use -g 'opencode'
nix run 'nixpkgs#opencode'
npm i -g 'opencode-ai@latest'
pacman -S 'opencode'
paru -S 'opencode-bin'

# Desktop app
brew install --cask 'opencode-desktop'
```

Configure OpenCode using `opencode.json` (or `.jsonc`) configuration files.\
OpenCode **merges** the files. Values from _more_ specific files **override** settings from _less_ specific ones.

| Scope   | Location                                        | Summary                   |
| ------- | ----------------------------------------------- | ------------------------- |
| Remote  | `.well-known/opencode`                          | organizational defaults   |
| Global  | `~/.config/opencode/opencode.json`              | user preferences          |
| Custom  | `OPENCODE_CONFIG` environment variable          | custom overrides          |
| Project | `opencode.json` in the project's directory      | project-specific settings |
| Agent   | `.opencode` directories                         | agents, commands, plugins |
| Inline  | `OPENCODE_CONFIG_CONTENT` environment variables | runtime overrides         |

> [!caution]
> The [Permissions] page says they default to `ask` when not specified, but a new installation acted like everything
> was `allow`ed (including installing packages and reading and writing secrets outside the project's directory).\
> Probably best to just specify the default permissions in the global scope.

```json
{
  "$schema": "https://opencode.ai/config.json",
  "permissions": [
    { "action": "external_directory", "resource": "*", "effect": "ask" },
    { "action": "shell", "resource": "*", "effect": "ask" }
  ],
  "provider": {
    "ollama": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "Ollama (local)",
      "options": { "baseURL": "http://localhost:11434/v1" },
      "models": {
        "llama2": { "name": "Llama 2" },
        "qwen3-coder:30b-32k": {
          "name": "Qwen3 Coder 30B",
          "limit": {
            "context": 32768,
            "output": 4096
          }
        }
      }
    }
  }
}
```

</details>

<details>
  <summary>Usage</summary>

```sh
# Start in interactive mode.
opencode
opencode 'path/to/directory'

# List available models.
opencode models
opencode models 'anthropic'

# Update the cashed models list.
opencode models --refresh

# Run tasks in headless mode.
opencode run "Explain how closures work in JavaScript"
opencode run -m "ollama/lfm2.5:8b" "What tools do you have access to?"

# Start a headless server.
opencode serve

# Attach to headless servers.
opencode run --attach 'http://localhost:4096' "Explain async/await in JavaScript"

# List sessions that happened in the directory this command is executed from.
opencode session list

# Resume sessions.
opencode -c
opencode -s 'ses_0a8f93749ffeIjrFThAEIC6vxS'

# Delete sessions that happened in the directory this command is executed from.
opencode session delete 'ses_0a8f93749ffeIjrFThAEIC6vxS'

# List existing agents.
opencode agent list
```

</details>

<!-- Uncomment if used
<details>
  <summary>Real world use cases</summary>

```sh
```

</details>
-->

## Gotchas

- Limit concurrent `opencode run` invocations to 2-3.\
  Running 8+ in parallel can cause silent failures with **no** error and **missing** output.
- Do **not** pass the `--steps` parameter to `opencode run`.\
  It injects a max-steps instruction into the prompt that contaminates the model's output.
- Free models are served via the `opencode.ai/zen/v1` gateway (with apiKey set to `"public"`).\
  This is **not** OpenRouter's endpoint.
- Ollama seems to ignore context size settings defined in OpenCode.\
  Refer to the [troubleshooting section][ollama ignores context size settings]

## Troubleshooting

### Ollama ignores context size settings

The `provider.*.models.*.limit.context` setting appear to be currently used **only** to control when the compaction
triggers. It does **not** configure the context size for the provider.

OpenCode connects to [Ollama] via an OpenAI-compatible `/v1` endpoint. This has **no** `num_ctx` parameter.\
Ollama [auto-sizes context based on available VRAM][ollama / context auto-sizing] by default. On Apple Silicon hosts
with >= 48 GiB unified memory, it silently allocates 262k tokens and consumes most of the available RAM.

<details>
  <summary>Solution</summary>

Control context size on the Ollama side by:

1. \[_recommended_] Creating a model variant via Modelfile.\
   It creates a configuration pointing to the same weights at no disk cost, and is the most reliable solution.

   <details style='padding: 0 0 1rem 1rem'>

   ```sh
   ollama create model-32k --from model:tag --set "parameter num_ctx=32768"
   ```

   <details>

1. Setting the `OLLAMA_CONTEXT_LENGTH=32768` environment variable globally.\
   This affects **all** served models. May be overridden by VRAM auto-detection in newer Ollama versions.

</details>

## Further readings

- [Website]
- [Codebase]
- [Claude Code]
- [Gemini CLI]

### Sources

- [Documentation]

<!--
  Reference
  ═╬═Time══
  -->

<!-- In-article sections -->
[Ollama ignores context size settings]: #ollama-ignores-context-size-settings

<!-- Knowledge base -->
[Claude Code]: claude/claude%20code.md
[Gemini CLI]: gemini/cli.md
[Ollama / context auto-sizing]: ollama.md#gotchas
[Ollama]: ollama.md
[Pi]: pi.md

<!-- Files -->
<!-- Upstream -->
[Codebase]: https://github.com/anomalyco/opencode
[Documentation]: https://opencode.ai/docs
[Permissions]: https://opencode.ai/docs/permissions/
[Website]: https://opencode.ai

<!-- Others -->
