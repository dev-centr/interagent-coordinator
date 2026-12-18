<a id="readme-top"></a>
<div align="center">

<a href="https://github.com/dev-centr/interagent-coordinator/graphs/contributors"><img src="https://img.shields.io/github/contributors/dev-centr/interagent-coordinator.svg?style=for-the-badge" alt="Contributors"></a>
<a href="https://github.com/dev-centr/interagent-coordinator/network/members"><img src="https://img.shields.io/github/forks/dev-centr/interagent-coordinator.svg?style=for-the-badge" alt="Forks"></a>
<a href="https://github.com/dev-centr/interagent-coordinator/stargazers"><img src="https://img.shields.io/github/stars/dev-centr/interagent-coordinator.svg?style=for-the-badge" alt="Stargazers"></a>
<a href="https://github.com/dev-centr/interagent-coordinator/issues"><img src="https://img.shields.io/github/issues/dev-centr/interagent-coordinator.svg?style=for-the-badge" alt="Issues"></a>
<a href="https://github.com/dev-centr/interagent-coordinator/blob/main/LICENSE"><img src="https://img.shields.io/github/license/dev-centr/interagent-coordinator.svg?style=for-the-badge" alt="MIT License"></a>

# interagent-coordinator

SQLite store, CLI, and local web UI for tracking agent task plans, wait schedules, and chat transcript links.

[Changelog](CHANGELOG.adoc)

</div>

<details>
<summary>Table of contents</summary>

- [About](#about)
- [Getting started](#getting-started)
- [Command](#command)
- [Local app and API](#local-app-and-api)
- [Hosted database](#hosted-database)
- [Wait queue](#wait-queue)
- [Built with](#built-with)
- [License](#license)
- [Contact](#contact)

</details>

## About

`interagent-coordinator plan` manages task plans as a tree of nodes. Each node holds a title, its dependencies, and a link back to the originating chat transcript.

`interagent-coordinator schedule` attaches wait rows (an estimated duration, status, and an optional [wait-hub](https://github.com/dev-centr/wait-hub) signal ID) directly to existing plan nodes without duplicating node titles or dependencies.

The same SQLite database backs local workstation use and, when started with `--public` and token authentication, remote access from other machines. Recurring work outside the database stays in a git-tracked routine ledger.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Getting started

Requires [LDC](https://github.com/ldc-developers/ldc) and [DUB](https://dub.pm/). Clone the repository and build or test with `ldc2`:

```powershell
git clone https://github.com/dev-centr/interagent-coordinator.git
cd interagent-coordinator
dub build -c cli --compiler=ldc2
dub test --compiler=ldc2
```

The library target is also packaged for the [DUB registry](https://code.dlang.org/) under `interagent-coordinator`.

By default, the SQLite database lives at `%LOCALAPPDATA%\AgentWorkspace\interagent-coordinator\interagent-coordinator.db` on Windows, or under `$AGENT_WORKSPACE_ROOT` when set.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Command

Running `interagent-coordinator` with no arguments prints the full CLI help. Use `plan import`, `plan boards`, and `plan tree` to inspect stored plans, `schedule wait` to record waits, and `doctor` to print the version, database path, and board/node/wait counts.

`interagent-coordinator plan resolve` follows a chat transcript link and exits with code `2` and a diagnostic hint if the chat was never recorded, split across workspace folders, or moved.

```powershell
dub run -c cli --compiler=ldc2 -- serve
dub run -c cli --compiler=ldc2 -- plan import
dub run -c cli --compiler=ldc2 -- plan tree --board <chat-id>
```

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Local app and API

`interagent-coordinator serve` starts the HTTP server in the background on `http://127.0.0.1:17359` and prints the instance ID, stop command (`serve stop <id>`), and log path. Pass `-listen` to run in the foreground with logs printed to the current terminal, or run `serve status` to list active instances and the terminals that started them.

Opening `http://127.0.0.1:17359` in a browser shows the local web UI: boards, the plan tree, active waits, transcript folder aliases, and a link resolution form.

`GET /health` returns the service version and build ID as JSON. `GET /api/diagnostics` returns database paths and record counts in plain text without exposing auth tokens.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Hosted database

`interagent-coordinator serve --public` binds on `0.0.0.0` (or the address passed to `--bind`) and requires a `Bearer` token with the `hosted` plan on API calls. Issue tokens from the local machine:

```powershell
dub run -c cli --compiler=ldc2 -- account issue --token <secret> --plan hosted --label "dev-centr"
```

Missing tokens receive HTTP `401`, and `workstation` tokens receive HTTP `402` on the public port (billing and provisioning happen outside this binary).

If the HTTP server goes down, `interagent-coordinator doctor` still reads the local SQLite file directly and `interagent-coordinator serve` restarts the listener. Meanwhile, [plan-stack](https://github.com/dev-centr/plan-stack) on port `17358` falls back to its own local JSON schedule files, which stay separate from any git-tracked routine ledger.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Wait queue

[plan-stack](https://github.com/dev-centr/plan-stack) renders scheduled phases as duration-sized session columns and syncs them via `POST /api/queue/mirror`. On the first save it creates the plan node (linked by `planNodeId`), and on later saves it updates only the wait row so existing node titles and dependencies stay intact. Wait rows can reference a [wait-hub](https://github.com/dev-centr/wait-hub) ID for live completion tracking.

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## Built with

| Role | Stack |
| --- | --- |
| Runtime | [LDC](https://github.com/ldc-developers/ldc) |
| Database | SQLite via [d2sqlite3](https://code.dlang.org/packages/d2sqlite3) |
| CLI help | [prohelp](https://code.dlang.org/packages/prohelp) |
| Local app | Static HTML/JS UI served by the daemon |

<p align="right">(<a href="#readme-top">back to top</a>)</p>

## License

MIT. See [LICENSE](LICENSE).

## Contact

Dev-Centr: [github.com/dev-centr](https://github.com/dev-centr)
