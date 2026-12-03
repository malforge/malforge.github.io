# Recipes

All of these go inside your registration's `api => { ... }`, with `myBlock` being your block. Where [Malware's Connector Exchange](https://steamcommunity.com/sharedfiles/filedetails/?id=3845156514) has the thing, the example is its real code; where it doesn't, the names are made up.

```csharp
var myBlock = api.Block("MyObjectBuilder_ShipConnector");   // every connector; add SubtypeIds for fewer
```

## A setting players can see

```csharp
myBlock.Text("setup_group", block => SetupGroupOf(block))   // no setter: read-only
    .Named("setup group", "The setup group whose offers and requests this connector uses.");
```

## ...and change

```csharp
myBlock.Real("speed", block => SpeedOf(block), (block, speed) => SetSpeed(block, speed))
    .Named("speed", "How fast it moves.")
    .Unit("m/s")
    .Range(0.5, 10);   // or per block: .Range(block => LowestOf(block), block => HighestOf(block))

// The same goes for Integer, Text, Color (a VRageMath.Color) and Duration (a TimeSpan).
```

## A percentage

```csharp
myBlock.Real("power_level", block => PowerLevelOf(block), (block, level) => SetPowerLevel(block, level))
    .Named("power level", "How much of its full power it uses.")
    .Percent();   // players see 0 to 100 %, your code gets 0 to 1
```

## On or off

```csharp
myBlock.Flag("is_exchanging", block => IsExchanging(block))
    .Named("exchanging", "Whether items or gas are moving across this connector right now.")
    .Reading("is exchanging", "is not exchanging");   // required: how it reads in a sentence, both ways

// Give it a setter, (block, on) => ..., and programs can switch it too.
```

## One of a few modes

```csharp
enum Mode { Normal, Fast, Quiet }

// The words come from the enum: normal, fast, quiet. They're saved in programs,
// so don't rename the enum's members after release.
// Give every word a name, which is what players read, or the registration is refused.
var modes = api.DefineType<Mode>()
    .Naming(Mode.Normal, "normal")
    .Naming(Mode.Fast, "fast")
    .Naming(Mode.Quiet, "quiet");

myBlock.Choice("mode", modes, block => ModeOf(block), (block, mode) => SetMode(block, mode))
    .Named("mode", "How it works.");
```

## Make it do something

```csharp
myBlock.Action("reset", block => Reset(block))
    .Named("reset", "Puts it back the way it started.");

// With options, up to three. Each arrives in its own type: Integer is a long.
myBlock.Action("set_count", Option.Integer("count"), (block, count) => SetCount(block, (int)count))
    .Named("set count to", "Sets how many it handles at once.");

// Options: Real, Integer, Flag, Text, Color, Duration, Choice(name, type).
// They take .Unit, .Range and .Percent like values do.
```

## An operation that runs over many ticks

```csharp
myBlock.Awaitable("push", block =>
    {
        var press = StartPush(block);   // your own mod's code
        var task = new SprocketTask();

        // End it from your own event, so it finishes the moment the push does and costs nothing until then.
        Action done = () => task.Complete();
        press.Done += done;

        // This runs once, however the task ends, so that's where you unhook.
        task.Ended(() => press.Done -= done);

        // Sprocket wants it stopped. stop.Cause says why: Stopped, SwitchedOff, BlockGone, Unloaded, Aborted, Failed, OtherEnded, Unknown.
        // Stop right away, then tell Sprocket with task.Cancel().
        task.Cancelling += stop =>
        {
            task.Cancel();
            press.Stop();
        };

        return task;
    })
    .Named("push", "Sends what this connector offers and the docked one requests, and finishes once everything that can go has gone.");
```

## ...and it can go wrong

```csharp
static readonly SprocketFailure NotDocked = new SprocketFailure("not_docked", "The connector is not docked to another connector.");
static readonly SprocketFailure StoppedElsewhere = new SprocketFailure("stopped_elsewhere", "Another program stopped the exchange.");

task.Fail(NotDocked);                                   // it went wrong; a program can catch it
task.Conflicted(StoppedElsewhere);                      // something else took over; players get a warning
task.Stuck("Nothing can move right now: the other side is full, or refuses what is left. Trying again.");   // not giving up yet; Stuck(null) once it moves again

return SprocketTask.Failed(NotDocked);   // can't even start
return SprocketTask.Completed;           // already done
```

## Your block has no event

```csharp
// Sprocket looks for you instead, over and over while a program waits.
// Slower, and it costs every time it looks. Use an event if you possibly can.
myBlock.Awaitable("warm_up", block => StartWarmingUp(block))
    .Named("warm up", "Gets it ready to work. Done when it's warm.")
    .PolledDone(block => IsWarm(block))
    .PolledFailure(block => IsBroken(block), Broken)
    .Cancelling((block, stop) => StopWarmingUp(block));

// Inside a task of your own:
return SprocketTask.Polled(() => IsWarm(block));
```

## Start automation when something happens

```csharp
_docked = myBlock.DefineSignal("docked")
    .Named("docks", "The connector locks to another.");

// Wherever it happens, on the server. Null in a world without Sprocket, hence the ?.
_docked?.Raise(someBlock);
```

## Tell Sprocket when a value changes

```csharp
// Without Announced, Sprocket checks the value every so often.
// With it, Sprocket only looks when you call Changed.
var ready = myBlock.Flag("is_ready", block => IsReady(block))
    .Named("ready", "Whether it's ready to work.")
    .Reading("is ready", "is not ready")
    .Announced();

// Call this every single time it changes. Miss one, and programs miss it too.
ready.Changed(someBlock);
```

## Put it under a heading

```csharp
myBlock.InGroup("Connector Exchange");    // a heading of your own
myBlock.InGroup(SprocketGroup.Opening);   // or beside the game's own doors
// Works on a single member too.
```

## Your own translations

```csharp
// Anything players read takes a MyStringId too, from your mod's own MyTexts.
.Named(MyStringId.GetOrCompute("SprocketConnector.Sprocket.Push"), MyStringId.GetOrCompute("SprocketConnector.Sprocket.PushTip"))
```

## Your terminal controls

```csharp
// Sprocket already lists them as the game names them.
// Whitelist one to put it in Sprocket's own list, under a better name. The id is the control's own.
myBlock.Whitelist("ConnectorExchange_KeepClear")
    .Named("keep clear", "Whether whatever lands in this connector is moved on into its construct.")
    .Reading("keeps clear", "does not keep clear");
```

## One subtype is a bit different

```csharp
var lights = api.Block("MyObjectBuilder_InteriorLight");
lights.Flag("glowing", block => IsGlowing(block), (block, on) => SetGlowing(block, on))
    .Named("glowing", "Whether it glows.")
    .Reading("glows", "is dark");

// Only BigLight gets the different description.
lights.Subtypes("BigLight").Override("glowing")
    .Described("Whether it glows. The big one takes a second to warm up.");
```
