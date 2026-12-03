# Your first block

Add the [`Mal.MdkModMixin.SprocketModSupport`](https://github.com/malforge/mdk2-packages/blob/main/docs/libraries/Mal.MdkModMixin.SprocketModSupport-Installation.md) package to your MDK² mod project. Or, if you'd rather not set up the package feed, just copy [`SprocketModSupport.cs`](https://github.com/malforge/mdk2-packages/blob/main/libraries/Mal.MdkModMixin.SprocketModSupport/Mal.MdkModMixin.SprocketModSupport/SprocketModSupport.cs) into your mod: it's all in that one file. Don't edit it, though, and you're on your own for updates: NuGet tells you when there's a new version and updates it for you, a copied file doesn't. Check for new versions yourself, and replace the whole file.

Here's the real thing: the Sprocket support of [Malware's Connector Exchange](https://steamcommunity.com/sharedfiles/filedetails/?id=3845156514), a mod that moves items between docked connectors, cut down to one of each kind of member. The whole of it is in [its source](https://github.com/malware-dev/SprocketConnector/blob/main/SprocketConnector/Automation/SprocketSupport.cs).

```csharp
using System;
using Sandbox.ModAPI;
using Sprocket.ModSupport;
using VRage.Game.Components;

[MySessionComponentDescriptor(MyUpdateOrder.NoUpdate)]
public class ConnectorSession : MySessionComponentBase
{
    // Define your failures once, and reuse them. The id is saved in programs, and the text is what players read:
    // a whole sentence of its own, shown as you wrote it.
    static readonly SprocketFailure NotDocked = new SprocketFailure("not_docked", "The connector is not docked to another connector.");
    static readonly SprocketFailure StoppedElsewhere = new SprocketFailure("stopped_elsewhere", "Another program stopped the exchange.");

    IDisposable _sprocket;
    SprocketSignal _docked;

    public override void LoadData()
    {
        // For multiplayer, you register for both server and client. A player's editor reads the registration on their own machine.
        // In a world without Sprocket, nothing happens.
        _sprocket = SprocketModSupport.Register(
            // The namespace must be unique to you and your mod. Use your own name, a dot, and your mod's name,
            // in lowercase with underscores between words: yourname.your_mod.
            // Two mods can't share a namespace, and the second one to register is refused.
            // The namespace and every id below are saved in players' programs, so never change them after release.
            // The name and author are what will be shown to players, in Sprocket's list of mods. Those you can change any time.
            new SprocketMod { Namespace = "malware.connector_exchange", Name = "Malware's Connector Exchange", Author = "Malware" },
            api =>
            {
                // Your blocks, by TypeId, and SubtypeIds if you want fewer. With no subtypes, like here, you get every
                // connector there is, modded ones included.
                var connector = api.Block("MyObjectBuilder_ShipConnector")
                    .InGroup("Connector Exchange");   // the values and actions are listed under a "Connector Exchange" heading

                // A terminal property your mod already adds can go in as it is. Its id is the property's own.
                connector.Whitelist("DockedConstruct")
                    .Named("docked construct", "The name of the construct docked to this connector, empty when nothing is docked.");   // what players read; change any time

                // Something programs can check. A flag needs Reading: how it reads in a sentence, both ways.
                connector.Flag("is_exchanging", block => IsExchanging(block))
                    .Named("exchanging", "Whether items or gas are moving across this connector right now.")
                    .Reading("is exchanging", "is not exchanging");

                // An operation that runs over many ticks. A program can wait for it to finish (see Push below).
                connector.Awaitable("push", block => Push(block))
                    .Named("push", "Sends what this connector offers and the docked one requests, and finishes once everything that can go has gone.");

                // Something that starts automation. Store the signal, and raise it when it happens.
                _docked = connector.DefineSignal("docked")
                    .Named("docks", "The connector locks to another.");
            });
    }

    protected override void UnloadData() => _sprocket.Dispose();

    // Call this from wherever your mod notices the docking, on the server. Sprocket runs your values, actions and
    // signals on the server, since the game is server-authoritative.
    // _docked is null in a world without Sprocket, hence the ?.
    public void Docked(IMyTerminalBlock connector) => _docked?.Raise(connector);

    SprocketTask Push(IMyTerminalBlock block)
    {
        var press = StartPush(block);   // your own mod's code, like IsExchanging

        // If it can't even start, fail it right away. A program can catch that.
        if (press == null)
            return SprocketTask.Failed(NotDocked);

        var task = new SprocketTask();

        // End it from your own events, so it finishes the moment the push does and costs nothing while it waits.
        Action done = () => task.Complete();
        Action stopped = () => task.Conflicted(StoppedElsewhere);
        Action<bool> resting = isResting => task.Stuck(isResting ? "Nothing can move right now: the other side is full, or refuses what is left. Trying again." : null);
        press.Done += done;
        press.StoppedElsewhere += stopped;
        press.Resting += resting;

        // This runs once, however the task ends, so that's where you unhook.
        task.Ended(() =>
        {
            press.Done -= done;
            press.StoppedElsewhere -= stopped;
            press.Resting -= resting;
        });

        // Sprocket wants it stopped: a player stopped the program, the block is gone, and so on.
        // Stop right away, then tell Sprocket with task.Cancel().
        task.Cancelling += stop =>
        {
            task.Cancel();
            press.Stop();
        };

        return task;
    }
}
```

A stuck task isn't a failed one. `Stuck` just tells the player why it's not getting anywhere right now, and `Stuck(null)` takes that back once it moves again.

Load a world with your mod and Sprocket, open Sprocket's editor, pick a connector. There it is.
