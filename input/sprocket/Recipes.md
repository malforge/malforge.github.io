# Recipes

All of these go inside your registration's `api => { ... }`, with `myBlock` being your block:

```csharp
var myBlock = api.Block("MyObjectBuilder_FunctionalBlock", "HoverEngineLarge");
```

## A setting players can see

```csharp
myBlock.Real("ride_height", block => RideHeightOf(block))   // no setter: read-only
    .Named("ride height", "How high the vehicle rides above the ground.")
    .Unit("m");
```

## ...and change

```csharp
myBlock.Real("ride_height", block => RideHeightOf(block), (block, height) => SetRideHeight(block, height))
    .Named("ride height", "How high the vehicle rides above the ground.")
    .Unit("m")
    .Range(0.5, 10);   // or per block: .Range(block => LowestOf(block), block => HighestOf(block))

// The same goes for Integer, Text, Color (a VRageMath.Color) and Duration (a TimeSpan).
```

## A percentage

```csharp
myBlock.Real("safety_margin", block => MarginOf(block), (block, margin) => SetMargin(block, margin))
    .Named("safety margin", "Lift kept in reserve past the vehicle's rated load.")
    .Percent();   // players see 0 to 100 %, your code gets 0 to 1
```

## On or off

```csharp
myBlock.Flag("hold_position", block => IsHolding(block), (block, on) => SetHolding(block, on))
    .Named("hold position", "Keeps the vehicle on the spot where it stopped.")
    .Reading("holds position", "does not hold position");   // required: how it reads in a sentence, both ways
```

## One of a few modes

```csharp
enum LiftMode { Normal, Express, Service }

// The words come from the enum: normal, express, service. They're saved in programs,
// so don't rename the enum's members after release.
// Give every word a name, which is what players read, or the registration is refused.
var modes = api.DefineType<LiftMode>()
    .Naming(LiftMode.Normal, "normal")
    .Naming(LiftMode.Express, "express")
    .Naming(LiftMode.Service, "service only");

myBlock.Choice("mode", modes, block => ModeOf(block), (block, mode) => SetMode(block, mode))
    .Named("mode", "How the lift answers calls.");
```

## Make it do something

```csharp
myBlock.Action("open_doors", block => OpenDoors(block))
    .Named("open the doors", "Opens the landing's doors.");

// With options, up to three. Each arrives in its own type: Integer is a long.
myBlock.Action("call_to", Option.Integer("floor"), (block, floor) => CallTo(block, (int)floor))
    .Named("call to", "Sends the car to a floor.");

// Options: Real, Integer, Flag, Text, Color, Duration, Choice(name, type).
// They take .Unit, .Range and .Percent like values do.
```

## An operation that runs over many ticks

```csharp
myBlock.Awaitable("call_the_car", block =>
    {
        var lift = LiftOf(block);
        var task = new SprocketTask();

        // End it from your own event, so it finishes the moment the car arrives and costs nothing until then.
        Action arrived = () => task.Complete();
        lift.Arrived += arrived;

        // This runs once, however the task ends, so that's where you unhook.
        task.Ended(() => lift.Arrived -= arrived);

        // Sprocket wants it stopped. stop.Cause says why: Stopped, SwitchedOff, BlockGone, Unloaded, Aborted, Failed.
        // Stop right away, then tell Sprocket with task.Cancel().
        task.Cancelling += stop =>
        {
            lift.TakeBackCall(block);
            task.Cancel();
        };

        lift.Call(block);
        return task;
    })
    .Named("call the car", "Calls the car here. Done when it arrives.");
```

## ...and it can go wrong

```csharp
static readonly SprocketFailure OutOfService = new SprocketFailure("out_of_service", "The lift is out of service.");

task.Fail(OutOfService);            // it went wrong; a program can catch it
task.Conflicted(Redirected);        // something else took over; players get a warning
task.Stuck("The car is blocked.");  // not giving up yet; Stuck(null) once it moves again

return SprocketTask.Failed(OutOfService);   // can't even start
return SprocketTask.Completed;              // already there
```

## Your block has no event

```csharp
// Sprocket looks for you instead, over and over while a program waits.
// Slower, and it costs every time it looks. Use an event if you possibly can.
myBlock.Awaitable("unjam", block => StartUnjamming(block))
    .Named("unjam", "Frees the door. Done when it moves again.")
    .PolledDone(block => !IsJammed(block))
    .PolledFailure(block => IsBroken(block), Broken)
    .Cancelling((block, stop) => StopUnjamming(block));

// Inside a task of your own:
return SprocketTask.Polled(() => IsOpen(block));
```

## Start automation when something happens

```csharp
_gainsGrip = myBlock.DefineSignal("gains_grip")
    .Named("gains grip", "The repulsor field grips the ground.");

// Wherever it happens, on the server. Null in a world without Sprocket, hence the ?.
_gainsGrip?.Raise(someBlock);
```

## Tell Sprocket when a value changes

```csharp
// Without Announced, Sprocket checks the value every so often.
// With it, Sprocket only looks when you call Changed.
var carHere = myBlock.Flag("car_here", block => CarIsAt(block))
    .Named("car here", "Whether the car is at this landing.")
    .Reading("has the car", "does not have the car")
    .Announced();

// Call this every single time it changes. Miss one, and programs miss it too.
carHere.Changed(someBlock);
```

## Put it under a heading

```csharp
myBlock.InGroup("Hover");                 // a heading of your own
myBlock.InGroup(SprocketGroup.Opening);   // or beside the game's own doors
// Works on a single member too.
```

## Your own translations

```csharp
// Anything players read takes a MyStringId too, from your mod's own MyTexts.
.Named(MyStringId.GetOrCompute("Hover_RideHeight"), MyStringId.GetOrCompute("Hover_RideHeightTip"))
```

## Your terminal controls

```csharp
// Sprocket already lists them as the game names them.
// Whitelist one to put it in Sprocket's own list, under a better name. The id is the control's own.
myBlock.Whitelist("RideHeight")
    .Named("ride height", "How high the vehicle rides.")
    .Unit("m");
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
