# GTA San Andreas Roleplay

An open.mp roleplay server project written in Pawn.

## Current milestone: Phase 1 — Project Foundation

- Core gamemode entry point and startup logging
- Player connection welcome messages
- Initial city spawn class
- Basic `/help`, `/rules`, and `/spawn` commands
- open.mp `config.json`
- GitHub Actions validation and Pawn compilation

## Project structure

```text
.
├── .github/workflows/validate.yml
├── gamemodes/ls_roleplay.pwn
├── scriptfiles/.gitkeep
├── config.json
├── .gitignore
└── README.md
```

## Build requirements

Use the Pawn compiler and include files shipped with the open.mp server/toolchain.

Compile the gamemode from the repository root:

```sh
pawncc -i qawno/include gamemodes/ls_roleplay.pwn -o gamemodes/ls_roleplay.amx
```

The compiled `gamemodes/ls_roleplay.amx` is loaded by open.mp. The GitHub Actions workflow downloads the official Linux server package and attempts the same compile in CI.

## Deploy to a Linux VPS

See [DEPLOYMENT.md](DEPLOYMENT.md) for the VPS setup guide. The guarded startup helper is `scripts/start-linux.sh` (run it with `bash scripts/start-linux.sh` after placing it in the server root). A successful Actions build creates the `ls-roleplay-phase-1` artifact; it does not host the server.

## Run locally

1. Download and extract the open.mp server package for your operating system.
2. Copy this repository's `gamemodes/ls_roleplay.pwn` into the server's `gamemodes/` folder.
3. Compile it with the open.mp Pawn compiler and includes.
4. Copy the project's `config.json` to the server root.
5. Start the server using `omp-server` (Linux) or `omp-server.exe` (Windows).

## Security

- RCON is disabled in the development configuration.
- Change the development-only RCON password before enabling RCON.
- Never commit real passwords, database credentials, API keys, or private environment files.
- The public server announcement is disabled until hosting and moderation are ready.

## Roadmap

1. Project foundation
2. Account registration and login
3. Character creation and persistence
4. Cash, bank accounts, and economy
5. Civilian jobs and activities
6. Vehicle ownership and garages
7. Housing and properties
8. Businesses and shops
9. Public-service departments
10. Roleplay chat and player commands
11. Save/load reliability and data validation
12. Performance and multiplayer testing
