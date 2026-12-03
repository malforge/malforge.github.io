**Assembly:** Sprocket.ModSupport.dll

```csharp
public sealed class SprocketMember
```

Represents one member a mod gives its blocks in Sprocket, and sets its details one at a time.

## Remarks

Made on a [SprocketBlock](Sprocket.ModSupport.SprocketBlock): a value, a function, an action, an awaitable action, a whitelisted terminal member, or an override. Every method returns the member, so calls chain.  
  
A detail that does not fit the member's kind throws as it is given, so a mistake shows on the first load. A missing detail that the member needs, such as its name, refuses the registration.  
  
Every method taking a [SprocketText](Sprocket.ModSupport.SprocketText) takes a plain string or a `MyStringId` naming one of the mod's own texts, read in the player's language. [Joined(string)](Sprocket.ModSupport.SprocketMember@Joined) and [Unit(string)](Sprocket.ModSupport.SprocketMember@Unit) take a plain string only.

## Properties

|Member|Description|
|---|---|
|[Id](Sprocket.ModSupport.SprocketMember@Id)|Gets the member's id: in the mod's namespace, or the game's own id for a whitelisted member.|

## Constructors

|Member|Description|
|---|---|
|[SprocketMember(ISprocketRegistry, int, string, string)](Sprocket.ModSupport.SprocketMember@.ctor)||

## Methods

|Member|Description|
|---|---|
|[Announced()](Sprocket.ModSupport.SprocketMember@Announced)|Tells Sprocket that the mod calls [Changed(IMyTerminalBlock)](Sprocket.ModSupport.SprocketMember@Changed) every time the value changes, so Sprocket stops checking the value on its own cadence.|
|[Cancelling(Action<IMyTerminalBlock, SprocketCancel>)](Sprocket.ModSupport.SprocketMember@Cancelling)|Calls stopping when Sprocket stops the awaitable action's task on a block, with the reason.|
|[Changed(IMyTerminalBlock)](Sprocket.ModSupport.SprocketMember@Changed)|Notifies Sprocket that the value may have changed on block, so everything reading it is checked again now.|
|[Described(SprocketText)](Sprocket.ModSupport.SprocketMember@Described)|Sets the description shown in the member's tooltip, description, and keeps its name.|
|[InGroup(SprocketText)](Sprocket.ModSupport.SprocketMember@InGroup)|Lists the member under a heading of the mod's own, heading, in place of its set of blocks' heading.|
|[InGroup(SprocketGroup)](Sprocket.ModSupport.SprocketMember@InGroup)|Lists the member under group, one of Sprocket's own headings, in place of its set of blocks' heading.|
|[Joined(string)](Sprocket.ModSupport.SprocketMember@Joined)|Sets the word a sentence places between the value and its block, join, in place of "of".|
|[Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named)|Sets the name players read for the member in sentences, name, and the description shown in its tooltip, description.|
|[Percent()](Sprocket.ModSupport.SprocketMember@Percent)|Shows the number to players as 0 to 100 %, while the mod's callbacks read and write it as a share from 0 to 1.|
|[PolledDone(Func<IMyTerminalBlock, bool>)](Sprocket.ModSupport.SprocketMember@PolledDone)|Completes the awaitable action's task once done returns true for the block.|
|[PolledFailure(Func<IMyTerminalBlock, bool>, SprocketFailure)](Sprocket.ModSupport.SprocketMember@PolledFailure)|Fails the awaitable action's task with failure once fails returns true for the block.|
|[Range(double, double)](Sprocket.ModSupport.SprocketMember@Range)|Sets the lowest and highest value players can give, least and most, the same on every block.|
|[Range(Func<IMyTerminalBlock, double>, Func<IMyTerminalBlock, double>)](Sprocket.ModSupport.SprocketMember@Range)|Sets the lowest and highest value players can give per block, asked from the block each time through least and most.|
|[Reading(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Reading)|Sets how a flag reads in a sentence when it is on, on, and when it is off, off, such as "has grip" and "has no grip".|
|[Taking(ISprocketOption[])](Sprocket.ModSupport.SprocketMember@Taking)|Describes the values a whitelisted terminal action takes, options, so players can fill them in.|
|[Unit(string)](Sprocket.ModSupport.SprocketMember@Unit)|Sets the unit players see after the number, unit, such as "m/s".|

