# It doesn't show up

Your block's in the world, Sprocket's in the world, and your members just... aren't there. Here's what it usually is.

**First, check the log.** Open the game's log (`SpaceEngineers_*.log`) and search for `[Sprocket]`. Whatever Sprocket didn't like about your registration is in there, and it says why.

## The usual suspects

- **It's the stable Sprocket.** For now, the API is only in [Sprocket Automation (Bleeding Edge)](https://steamcommunity.com/sharedfiles/filedetails/?id=3807234771). The stable release doesn't know about it yet, so your members won't show there.
- **The block type or subtype is wrong.** It's the `TypeId` and `SubtypeId` from your block's definition. `MyObjectBuilder_Door` and `Door` both work. With subtypes, the type has to be the block's own, not one it's built on, and the subtype has to match exactly.
- **You only registered on the server.** For multiplayer, you register for both server and client. A player's editor reads the registration on their own machine, so if you only register on the server, nobody in multiplayer will see your members.
- **A flag has no `Reading`.** Your whole registration is refused, and the log says which flag. Other mods aren't affected.
- **A word of a type has no name.** Every word of a `DefineType` needs a `Naming`. Same thing: refused, and the log says which word.
- **An id breaks the rules.** Lowercase words with underscores, like `power_level`. A bad member id gets your registration refused, and the log says which. A bad namespace (it needs a dot: `yourname.your_mod`) throws right there in your `LoadData`, so you'll know.
- **Somebody else has your namespace.** Two mods can't share one. The second one is refused.
- **A whitelisted id doesn't exist on the block.** The log says so, and the rest still works.
- **It's a choice of a type nobody defined.** A member using a type that's never registered isn't offered at all.

## It shows up, but...

- **...the value never changes.** If you said `Announced()`, you have to call `Changed` every time. Every single time.
- **...the program waits forever.** Your task never ended. Check that your event fires, and that you `Complete()` it for _every_ way it can get there.
- **...it takes ages to stop.** Your `Cancelling` handler has to stop right away and call `task.Cancel()`. If it's still not stopped a second later, it's logged.
- **...a signal never starts anything.** Raise it on the server, on the block it happened to.
