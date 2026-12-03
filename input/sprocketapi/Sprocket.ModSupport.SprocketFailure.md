**Assembly:** Sprocket.ModSupport.dll

```csharp
public struct SprocketFailure
```

Represents one way a mod's awaitable action can end badly: an id that programs catch it by, and the message players read.

## Remarks

Given to [Fail(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Fail), [Conflicted(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Conflicted) and [PolledFailure(Func<IMyTerminalBlock, bool>, SprocketFailure)](Sprocket.ModSupport.SprocketMember@PolledFailure). Define each one once, as a `static readonly` field, and reuse it, so every action meeting it fails the same way.

## Properties

|Member|Description|
|---|---|
|[Id](Sprocket.ModSupport.SprocketFailure@Id)|Gets the id programs catch the failure by, in the mod's namespace.|
|[Key](Sprocket.ModSupport.SprocketFailure@Key)|Gets the name of the mod's own text the message is, which Sprocket looks up in each player's language; null for plain words.|
|[Message](Sprocket.ModSupport.SprocketFailure@Message)|Gets the message players read, in their language where the mod gave it as a `MyStringId`.|

## Constructors

|Member|Description|
|---|---|
|[SprocketFailure(string, SprocketText)](Sprocket.ModSupport.SprocketFailure@.ctor)||

