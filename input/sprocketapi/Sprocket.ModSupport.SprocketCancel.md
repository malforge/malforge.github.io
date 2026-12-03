**Assembly:** Sprocket.ModSupport.dll

```csharp
public sealed class SprocketCancel
```

Represents Sprocket stopping a task, and why it stopped it.

## Remarks

Given to [Cancelling](Sprocket.ModSupport.SprocketTask@Cancelling) and [Cancelling(Action<IMyTerminalBlock, SprocketCancel>)](Sprocket.ModSupport.SprocketMember@Cancelling). A stop is never optional: Sprocket has let go, and nothing the task reports after it reaches the program.

## Properties

|Member|Description|
|---|---|
|[Cause](Sprocket.ModSupport.SprocketCancel@Cause)|Gets why Sprocket stopped the task, so the mod can stop in the way that fits, such as holding still rather than dropping.|

## Constructors

|Member|Description|
|---|---|
|[SprocketCancel(ISprocketWiring, SprocketCancelCause)](Sprocket.ModSupport.SprocketCancel@.ctor)||

