**Assembly:** Sprocket.ModSupport.dll

```csharp
public sealed class SprocketSignal
```

Represents a signal: a moment a mod raises on its blocks, such as "gains grip", which starts the automation waiting on it.

## Remarks

Made by [DefineSignal(string)](Sprocket.ModSupport.SprocketBlock@DefineSignal). Every method but [Raise(IMyTerminalBlock)](Sprocket.ModSupport.SprocketSignal@Raise) returns the signal, so calls chain.

## Properties

|Member|Description|
|---|---|
|[Id](Sprocket.ModSupport.SprocketSignal@Id)|Gets the signal's id in the mod's namespace.|

## Constructors

|Member|Description|
|---|---|
|[SprocketSignal(ISprocketRegistry, SprocketMember)](Sprocket.ModSupport.SprocketSignal@.ctor)||

## Methods

|Member|Description|
|---|---|
|[InGroup(SprocketText)](Sprocket.ModSupport.SprocketSignal@InGroup)|Lists the signal under a heading of the mod's own, heading, in place of its set of blocks' heading.|
|[InGroup(SprocketGroup)](Sprocket.ModSupport.SprocketSignal@InGroup)|Lists the signal under group, one of Sprocket's own headings, in place of its set of blocks' heading.|
|[Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketSignal@Named)|Sets the name players read for the signal, name, and the description shown in its tooltip, description.|
|[Raise(IMyTerminalBlock)](Sprocket.ModSupport.SprocketSignal@Raise)|Raises the signal on block, which starts every sequence waiting on it there.|

