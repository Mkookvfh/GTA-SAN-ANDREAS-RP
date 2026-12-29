#include <open.mp>

#define COLOR_WHITE  0xFFFFFFFF
#define COLOR_GREEN  0x66CC66FF
#define COLOR_INFO   0x66CCFFFF
#define COLOR_YELLOW 0xFFD966FF

#define SPAWN_X      1481.0
#define SPAWN_Y     -1771.0
#define SPAWN_Z        18.8
#define SPAWN_ANGLE     0.0

main()
{
    print("----------------------------------------");
    print(" LOS SANTOS ROLEPLAY");
    print(" Phase 1 - Core Foundation");
    print("----------------------------------------");
}

public OnGameModeInit()
{
    SetGameModeText("Los Santos Roleplay | Phase 1");
    AddPlayerClass(0, SPAWN_X, SPAWN_Y, SPAWN_Z, SPAWN_ANGLE,
        0, 0, 0, 0, 0, 0);

    print("[CORE] Los Santos Roleplay initialized.");
    print("[CORE] Spawn class registered.");
    return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientMessage(playerid, COLOR_GREEN,
        "Welcome to Los Santos Roleplay!");

    SendClientMessage(playerid, COLOR_WHITE,
        "Your life in Los Santos starts here.");

    SendClientMessage(playerid, COLOR_INFO,
        "Type /help to see the available commands.");

    return 1;
}

public OnPlayerSpawn(playerid)
{
    SetPlayerInterior(playerid, 0);
    SetPlayerVirtualWorld(playerid, 0);
    SetCameraBehindPlayer(playerid);

    SendClientMessage(playerid, COLOR_GREEN,
        "You have entered Los Santos.");

    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (!strcmp(cmdtext, "/help", true))
    {
        SendClientMessage(playerid, COLOR_INFO,
            "===== LOS SANTOS ROLEPLAY =====");
        SendClientMessage(playerid, COLOR_WHITE,
            "/help - Show this help");
        SendClientMessage(playerid, COLOR_WHITE,
            "/rules - Read the server rules");
        SendClientMessage(playerid, COLOR_WHITE,
            "/spawn - Return to the city spawn");

        return 1;
    }

    if (!strcmp(cmdtext, "/rules", true))
    {
        SendClientMessage(playerid, COLOR_INFO,
            "===== SERVER RULES =====");
        SendClientMessage(playerid, COLOR_WHITE,
            "Respect other players.");
        SendClientMessage(playerid, COLOR_WHITE,
            "Do not exploit bugs or disrupt gameplay.");
        SendClientMessage(playerid, COLOR_WHITE,
            "Keep roleplay friendly and fair.");

        return 1;
    }

    if (!strcmp(cmdtext, "/spawn", true))
    {
        SetPlayerInterior(playerid, 0);
        SetPlayerVirtualWorld(playerid, 0);
        SetPlayerPos(playerid, SPAWN_X, SPAWN_Y, SPAWN_Z);
        SetPlayerFacingAngle(playerid, SPAWN_ANGLE);
        SetCameraBehindPlayer(playerid);

        SendClientMessage(playerid, COLOR_GREEN,
            "You have returned to the city spawn.");

        return 1;
    }

    SendClientMessage(playerid, COLOR_YELLOW,
        "Unknown command. Type /help.");

    return 1;
}
