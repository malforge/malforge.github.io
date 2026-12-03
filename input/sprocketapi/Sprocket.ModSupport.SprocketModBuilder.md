**Assembly:** Sprocket.ModSupport.dll

```csharp
public sealed class SprocketModBuilder
```

Describes a mod's blocks and types to Sprocket, given to the mod's build callback once Sprocket has answered.

## Remarks

The mod gets it as the argument of the callback it passes to [Register(SprocketMod, Action<SprocketModBuilder>)](Sprocket.ModSupport.SprocketModSupport@Register), and uses it only inside that callback.

## Constructors

|Member|Description|
|---|---|
|[SprocketModBuilder(ISprocketRegistry)](Sprocket.ModSupport.SprocketModBuilder@.ctor)||

## Methods

|Member|Description|
|---|---|
|[Block(string, String[])](Sprocket.ModSupport.SprocketModBuilder@Block)|Returns the set of blocks of the type blockType, of subtypes where any are given, to give members to.|
|[DefineType(string, String[])](Sprocket.ModSupport.SprocketModBuilder@DefineType)|Defines the type id, whose values are the fixed list of words, for choice members and options.|
|[DefineType<T>()](Sprocket.ModSupport.SprocketModBuilder@DefineType{T})||
|[DefineType<T>(string)](Sprocket.ModSupport.SprocketModBuilder@DefineType{T})||
|[DefineType<T>(string, String[])](Sprocket.ModSupport.SprocketModBuilder@DefineType{T})||
|[Type(string)](Sprocket.ModSupport.SprocketModBuilder@Type)|Returns the type named fullName, defined by Sprocket or another mod, for the mod's choice members and options.|

