# Your first block

Add the `Mal.MdkModMixin.SprocketModSupport` package to your MDK² mod project, then:

```csharp
using System;
using Sandbox.ModAPI;
using Sprocket.ModSupport;
using VRage.Game.Components;

[MySessionComponentDescriptor(MyUpdateOrder.NoUpdate)]
public class HoverSession : MySessionComponentBase
{
    // Define your failure definitions once, and reuse them. The id is saved in programs, and the text is what players read.
    static readonly SprocketFailure NoLift = new SprocketFailure("no_lift", "The vehicle has no repulsor able to lift.");

    IDisposable _sprocket;
    SprocketSignal _gainsGrip;

    public override void LoadData()
    {
        // For multiplayer, you register for both server and client. A player's editor reads the registration on their own machine.
        // In a world without Sprocket, nothing happens.
        _sprocket = SprocketModSupport.Register(
            // The namespace must be unique to you and your mod. Use your own name, a dot, and your mod's name,
            // in lowercase with underscores between words: yourname.hover_engines.
            // Two mods can't share a namespace, and the second one to register is refused.
            // The namespace and every id below are saved in players' programs, so never change them after release.
            // The name and author are what will be shown to players, in Sprocket's list of mods. Those you can change any time.
            new SprocketMod { Namespace = "yourname.hover_engines", Name = "Hover Engines", Author = "Your Name" },
            api =>
            {
                // Your blocks, by TypeId and SubtypeId. To take every block of the type, leave the subtypes out like this:
                // var engine = api.Block("MyObjectBuilder_FunctionalBlock");
                // (Yes, it does mean you can add new Sprocket members to all functional blocks, if you so wish)
                var engine = api.Block("MyObjectBuilder_FunctionalBlock", "HoverEngineLarge", "HoverEngineSmall")
                    .InGroup("Hover");   // the values and actions are listed under a "Hover" heading

                // A setting players can read. Since it has a setter, programs can change it too.
                engine.Real("ride_height", block => RideHeightOf(block), (block, height) => SetRideHeight(block, height))
                    .Named("ride height", "How high the vehicle rides above the ground.")   // what players read; change any time
                    .Unit("m")
                    .Range(0.5, 10);

                // Something programs can check. A flag needs Reading: how it reads in a sentence, both ways.
                engine.Flag("has_grip", block => HasGrip(block))
                    .Named("grip", "Whether the repulsor field grips the ground.")
                    .Reading("has grip", "has no grip");

                // An operation that runs over many ticks. A program can wait for it to finish (see Settle below).
                engine.Awaitable("settle", block => Settle(block))
                    .Named("settle", "Lowers the vehicle until it rests on the ground.");

                // Something that starts automation. Store the signal, and raise it when it happens.
                _gainsGrip = engine.DefineSignal("gains_grip")
                    .Named("gains grip", "The repulsor field grips the ground.");
            });
    }

    protected override void UnloadData() => _sprocket.Dispose();

    // Call this from wherever your mod notices the grip, on the server.
    // _gainsGrip is null in a world without Sprocket, hence the ?.
    public void GripGained(IMyTerminalBlock engine) => _gainsGrip?.Raise(engine);

    SprocketTask Settle(IMyTerminalBlock block)
    {
        var hover = HoverOf(block);   // your own mod's code, like RideHeightOf and HasGrip

        // If it can't even start, fail it right away. A program can catch that.
        if (!hover.CanLift)
            return SprocketTask.Failed(NoLift);

        var task = new SprocketTask();

        // End it from your own event, so it finishes the moment the vehicle settles and costs nothing while it waits.
        Action settled = () => task.Complete();
        hover.Settled += settled;

        // This runs once, however the task ends, so that's where you unhook.
        task.Ended(() => hover.Settled -= settled);

        // Sprocket wants it stopped: a player stopped the program, the block is gone, and so on.
        // Stop right away, then tell Sprocket with task.Cancel().
        task.Cancelling += stop =>
        {
            hover.HoldHeight();
            task.Cancel();
        };

        hover.Settle();
        return task;
    }
}
```

Load a world with your mod and Sprocket, open Sprocket's editor, pick your hover engine. There it is.
