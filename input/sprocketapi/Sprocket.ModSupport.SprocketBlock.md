**Assembly:** Sprocket.ModSupport.dll

```csharp
public sealed class SprocketBlock
```

Represents a set of blocks a mod tells Sprocket about, and gives those blocks their members: values, functions, actions, awaitable actions and signals of the mod's own, and the game's own terminal members it whitelists.

## Remarks

Made by [Block(string, String[])](Sprocket.ModSupport.SprocketModBuilder@Block). A narrower set made from it with [Subtypes(String[])](Sprocket.ModSupport.SprocketBlock@Subtypes) has every member this set has, and may add its own or change the details of those it inherits with [Override(string)](Sprocket.ModSupport.SprocketBlock@Override).  
  
Every member made here needs a name and description given with [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named), and every flag its readings given with [Reading(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Reading), or the registration is refused. A member id that breaks the naming convention, or one the mod has already used, throws.

## Properties

|Member|Description|
|---|---|
|[Index](Sprocket.ModSupport.SprocketBlock@Index)|Gets the set's place among the mod's sets of blocks.|

## Constructors

|Member|Description|
|---|---|
|[SprocketBlock(ISprocketRegistry, int, int, string, String[])](Sprocket.ModSupport.SprocketBlock@.ctor)||

## Methods

|Member|Description|
|---|---|
|[Action(string, Action<IMyTerminalBlock>)](Sprocket.ModSupport.SprocketBlock@Action)|Defines the action id, which run does on the block at once when a program reaches it.|
|[Action<T1>(string, SprocketOption<T1>, Action<IMyTerminalBlock, T1>)](Sprocket.ModSupport.SprocketBlock@Action{T1})||
|[Action<T1, T2>(string, SprocketOption<T1>, SprocketOption<T2>, Action<IMyTerminalBlock, T1, T2>)](Sprocket.ModSupport.SprocketBlock@Action{T1,T2})||
|[Action<T1, T2, T3>(string, SprocketOption<T1>, SprocketOption<T2>, SprocketOption<T3>, Action<IMyTerminalBlock, T1, T2, T3>)](Sprocket.ModSupport.SprocketBlock@Action{T1,T2,T3})||
|[Awaitable(string, Func<IMyTerminalBlock, SprocketTask>)](Sprocket.ModSupport.SprocketBlock@Awaitable)|Defines the awaitable action id, which start begins on the block, returning the task that the program waits on until the mod ends it.|
|[Awaitable<T1>(string, SprocketOption<T1>, Func<IMyTerminalBlock, T1, SprocketTask>)](Sprocket.ModSupport.SprocketBlock@Awaitable{T1})||
|[Awaitable<T1, T2>(string, SprocketOption<T1>, SprocketOption<T2>, Func<IMyTerminalBlock, T1, T2, SprocketTask>)](Sprocket.ModSupport.SprocketBlock@Awaitable{T1,T2})||
|[Awaitable<T1, T2, T3>(string, SprocketOption<T1>, SprocketOption<T2>, SprocketOption<T3>, Func<IMyTerminalBlock, T1, T2, T3, SprocketTask>)](Sprocket.ModSupport.SprocketBlock@Awaitable{T1,T2,T3})||
|[Awaitable(string, Action<IMyTerminalBlock>)](Sprocket.ModSupport.SprocketBlock@Awaitable)|Defines the awaitable action id, which kick begins on the block, for a block with no event to end a task from.|
|[Awaitable<T1>(string, SprocketOption<T1>, Action<IMyTerminalBlock, T1>)](Sprocket.ModSupport.SprocketBlock@Awaitable{T1})||
|[Awaitable<T1, T2>(string, SprocketOption<T1>, SprocketOption<T2>, Action<IMyTerminalBlock, T1, T2>)](Sprocket.ModSupport.SprocketBlock@Awaitable{T1,T2})||
|[Awaitable<T1, T2, T3>(string, SprocketOption<T1>, SprocketOption<T2>, SprocketOption<T3>, Action<IMyTerminalBlock, T1, T2, T3>)](Sprocket.ModSupport.SprocketBlock@Awaitable{T1,T2,T3})||
|[Choice(string, SprocketType, Func<IMyTerminalBlock, string>, Action<IMyTerminalBlock, string>)](Sprocket.ModSupport.SprocketBlock@Choice)|Defines the choice id, whose value is one of the words of type, which programs read through read, and set through write where it is given.|
|[Choice<T>(string, SprocketEnumType<T>, Func<IMyTerminalBlock, T>, Action<IMyTerminalBlock, T>)](Sprocket.ModSupport.SprocketBlock@Choice{T})||
|[Choice<T1>(string, SprocketType, SprocketOption<T1>, Func<IMyTerminalBlock, T1, string>)](Sprocket.ModSupport.SprocketBlock@Choice{T1})||
|[Choice<T1, T2>(string, SprocketType, SprocketOption<T1>, SprocketOption<T2>, Func<IMyTerminalBlock, T1, T2, string>)](Sprocket.ModSupport.SprocketBlock@Choice{T1,T2})||
|[Color(string, Func<IMyTerminalBlock, Color>, Action<IMyTerminalBlock, Color>)](Sprocket.ModSupport.SprocketBlock@Color)|Defines the color id, which programs read through read, and set through write where it is given.|
|[Color<T1>(string, SprocketOption<T1>, Func<IMyTerminalBlock, T1, Color>)](Sprocket.ModSupport.SprocketBlock@Color{T1})||
|[Color<T1, T2>(string, SprocketOption<T1>, SprocketOption<T2>, Func<IMyTerminalBlock, T1, T2, Color>)](Sprocket.ModSupport.SprocketBlock@Color{T1,T2})||
|[DefineSignal(string)](Sprocket.ModSupport.SprocketBlock@DefineSignal)|Defines the signal id, a moment the mod raises on a block, which starts the automation waiting on it there.|
|[Duration(string, Func<IMyTerminalBlock, TimeSpan>, Action<IMyTerminalBlock, TimeSpan>)](Sprocket.ModSupport.SprocketBlock@Duration)|Defines the length of time id, which programs read through read, and set through write where it is given.|
|[Duration<T1>(string, SprocketOption<T1>, Func<IMyTerminalBlock, T1, TimeSpan>)](Sprocket.ModSupport.SprocketBlock@Duration{T1})||
|[Duration<T1, T2>(string, SprocketOption<T1>, SprocketOption<T2>, Func<IMyTerminalBlock, T1, T2, TimeSpan>)](Sprocket.ModSupport.SprocketBlock@Duration{T1,T2})||
|[Flag(string, Func<IMyTerminalBlock, bool>, Action<IMyTerminalBlock, bool>)](Sprocket.ModSupport.SprocketBlock@Flag)|Defines the flag id, on or off, which programs read through read, and set through write where it is given.|
|[Flag<T1>(string, SprocketOption<T1>, Func<IMyTerminalBlock, T1, bool>)](Sprocket.ModSupport.SprocketBlock@Flag{T1})||
|[Flag<T1, T2>(string, SprocketOption<T1>, SprocketOption<T2>, Func<IMyTerminalBlock, T1, T2, bool>)](Sprocket.ModSupport.SprocketBlock@Flag{T1,T2})||
|[InGroup(SprocketText)](Sprocket.ModSupport.SprocketBlock@InGroup)|Lists the values, actions and signals of these blocks under a heading of the mod's own, heading.|
|[InGroup(SprocketGroup)](Sprocket.ModSupport.SprocketBlock@InGroup)|Lists the values, actions and signals of these blocks under group, one of Sprocket's own headings.|
|[Integer(string, Func<IMyTerminalBlock, long>, Action<IMyTerminalBlock, long>)](Sprocket.ModSupport.SprocketBlock@Integer)|Defines the integer id, which programs read through read, and set through write where it is given.|
|[Integer<T1>(string, SprocketOption<T1>, Func<IMyTerminalBlock, T1, long>)](Sprocket.ModSupport.SprocketBlock@Integer{T1})||
|[Integer<T1, T2>(string, SprocketOption<T1>, SprocketOption<T2>, Func<IMyTerminalBlock, T1, T2, long>)](Sprocket.ModSupport.SprocketBlock@Integer{T1,T2})||
|[Override(string)](Sprocket.ModSupport.SprocketBlock@Override)|Changes the details of the member id that these blocks inherit from a wider set, for these blocks only.|
|[Real(string, Func<IMyTerminalBlock, double>, Action<IMyTerminalBlock, double>)](Sprocket.ModSupport.SprocketBlock@Real)|Defines the real number id, which programs read through read, and set through write where it is given.|
|[Real<T1>(string, SprocketOption<T1>, Func<IMyTerminalBlock, T1, double>)](Sprocket.ModSupport.SprocketBlock@Real{T1})||
|[Real<T1, T2>(string, SprocketOption<T1>, SprocketOption<T2>, Func<IMyTerminalBlock, T1, T2, double>)](Sprocket.ModSupport.SprocketBlock@Real{T1,T2})||
|[Subtypes(String[])](Sprocket.ModSupport.SprocketBlock@Subtypes)|Returns the narrower set of the blocks in this set that have one of subtypes.|
|[Text(string, Func<IMyTerminalBlock, string>, Action<IMyTerminalBlock, string>)](Sprocket.ModSupport.SprocketBlock@Text)|Defines the text id, which programs read through read, and set through write where it is given.|
|[Text<T1>(string, SprocketOption<T1>, Func<IMyTerminalBlock, T1, string>)](Sprocket.ModSupport.SprocketBlock@Text{T1})||
|[Text<T1, T2>(string, SprocketOption<T1>, SprocketOption<T2>, Func<IMyTerminalBlock, T1, T2, string>)](Sprocket.ModSupport.SprocketBlock@Text{T1,T2})||
|[Whitelist(string)](Sprocket.ModSupport.SprocketBlock@Whitelist)|Puts the game's own terminal action or property gameId of these blocks in Sprocket's organized list.|

