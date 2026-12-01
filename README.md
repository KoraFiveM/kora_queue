> [!WARNING]
> **Kora Framework is in alpha and actively being developed.**
>
> This resource is a work in progress. Features may be incomplete or unstable,
> and APIs, configuration, and behavior may change. It is not ready for production use.
>
> **Help shape Kora:** try it out, share feedback, report bugs through this
> repository’s Issues, and contribute improvements through pull requests.

# kora_queue

Connection queue for the Kora framework, a rework of ConnectQueue, with:
- Simple API
- Priority System
- Config
    - Ability for whitelist only
    - Require steam
    - Language options

Report bugs through this repository's Issues.

## Requirements and installation

Requires `kora_lib`. The normal install path is the [Kora installer](https://github.com/KoraFiveM/kora-installer) or the [txAdmin recipe](https://github.com/KoraFiveM/txAdminRecipe). Manually:

- Drop the folder inside your resources folder.
- Add `ensure kora_queue` inside your server.cfg. - *Preferrably at the top*
- Set convars to your liking.
- Open `kora_queue/server/sv_queue_config.lua` and edit to your liking.
- Keep the folder name `kora_queue`; renaming the resource may cause problems.

## ConVars
	set sv_debugqueue false # prints debug messages to console (default: false)
	set sv_displayqueue true # shows queue count in the server name '[count] server name'

## How to use / Examples
To use the API add `server_script "@kora_queue/connectqueue.lua"` at the top of the `fxmanifest.lua` file in question.
I would also suggest adding `dependency "kora_queue"` to it aswell.
You may now use any of the functions below, anywhere in that resource.

### OnReady
This is called when the queue functions are ready to be used.
```Lua
    Queue.OnReady(function() 
        print("HI")
    end)
```
All of the functions below must be called **AFTER** the queue is ready.

### OnJoin
This is called when a player tries to join the server.
Calling `allow` with no arguments will let them through.
Calling `allow` with a string will prevent them from joining with the given message.
`allow` must be called or the player will hang on connecting...
```Lua
Queue.OnJoin(function(source, allow)
    allow("No, you can't join")
end)
```

## AddPriority
Call this to add an identifier to the priority list.
The integer is how much power they have over other users with priority.
This function can take a table of ids or individually.
```Lua
-- individual
Queue.AddPriority("STEAM_0:1:33459672", 100)
Queue.AddPriority("steam:110000103fd1bb1", 10)
Queue.AddPriority("ip:127.0.0.1", 25)

-- table
local prioritize = {
    ["STEAM_0:1:33459672"] = 100,
    ["steam:110000103fd1bb1"] = 10,
    ["ip:127.0.0.1"] = 25,
}
Queue.AddPriority(prioritize)
```

## RemovePriority
Removes priority from a user.
```Lua
Queue.RemovePriority("STEAM_0:1:33459672")
```

## IsReady
Will return whether or not the queue's exports are ready to be called.
```Lua
print(Queue.IsReady())
```

## Other Queue Functions
You can call every queue function within sh_queue.lua.
```Lua
local ids = Queue.Exports:GetIds(src)

-- sets the player to position 1 in queue
Queue.Exports:SetPos(ids, 1)
-- returns whether or not the player has any priority
Queue.Exports:IsPriority(ids)
--- returns size of queue
Queue.Exports:GetSize()
-- plus many more...
```

## Tests

Run `lua .workspace/test/smoke/join_delay.lua` from the resource root to check startup admission timing with a controlled clock and deferrals. The check does not start FiveM or external services.

Run `lua .workspace/test/smoke/queue_facade.lua` to check consumer readiness, callbacks and exports across queue restarts without starting FiveM.

Full documentation: see [.workspace/docs/](.workspace/docs/index.md). The helper script is `@kora_queue/connectqueue.lua`.

## Credits

Based on [ConnectQueue](https://github.com/Nick78111/ConnectQueue) by Nick78111 and contributors.

## Licence

GPL-3.0, see [LICENSE](LICENSE).
