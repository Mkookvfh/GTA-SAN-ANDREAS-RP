# Deployment guide — Linux VPS

This project has passed the Phase 1 GitHub Actions compile check. These steps prepare a real open.mp server on a Linux VPS; GitHub Actions itself is not a game server.

## What you need

- A Linux VPS or dedicated Linux host that you are allowed to administer.
- An open.mp server package for Linux from the official releases page: https://github.com/openmultiplayer/open.mp/releases
- The compiled `ls_roleplay.amx` from the successful GitHub Actions run artifact.
- A firewall rule allowing inbound **UDP 7777** (or the port you configure).
- A GTA San Andreas multiplayer client compatible with open.mp for the actual connection test.

## Prepare the server folder

1. Download and extract the official open.mp Linux server package on the VPS.
2. From the successful Actions run, download the artifact named `ls-roleplay-phase-1`.
3. Copy `ls_roleplay.amx` into the server package's `gamemodes/` directory.
4. Copy this repository's `config.json` into the server package root (the same directory as the server executable).
5. Copy `scripts/start-linux.sh` into the server package root.
6. Run the startup script from that directory:

```sh
bash start-linux.sh
```

The script checks that the configuration and compiled gamemode exist before starting the server.

## Network setup

- Allow inbound UDP port **7777** in both the VPS provider firewall and the Linux firewall.
- Keep TCP/UDP rules limited to what the server actually needs. The initial setup only documents the game port.
- Connect using the VPS public IP and port `7777` from a compatible multiplayer client.
- Do not publish the server address until you have tested it and prepared moderation.

## Security before public hosting

- Keep RCON disabled initially (`rcon.enable: false`).
- Do not reuse the placeholder RCON password. If you later enable RCON, set a unique strong password and keep it private.
- Do not place passwords, SSH keys, or database credentials in this public repository.
- Keep `announce: false` until you intentionally want public listing.
- Use a supported operating system and keep it updated. Restrict SSH access and use the VPS provider's security guidance.

## Current limitations

This is a deployment-ready **Phase 1 foundation**, not a complete roleplay server. It currently provides the basic spawn and `/help`, `/rules`, and `/spawn` commands. Account registration, persistent characters, economy, jobs, vehicles, housing, and moderation tools still need to be implemented and tested before a full public RP launch.

A successful CI build proves that the Pawn source compiles and the AMX artifact is produced. It does not prove that a VPS is running or that an external player can connect.
