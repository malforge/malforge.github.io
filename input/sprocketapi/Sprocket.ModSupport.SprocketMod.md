**Assembly:** Sprocket.ModSupport.dll

```csharp
public struct SprocketMod
```

Describes a mod to Sprocket as it registers: its namespace, and its name and author as players read them.

## Remarks

Given to [Register(SprocketMod, Action<SprocketModBuilder>)](Sprocket.ModSupport.SprocketModSupport@Register). All three fields are required.

## Fields

|Member|Description|
|---|---|
|[Author](Sprocket.ModSupport.SprocketMod@Author)|Holds the mod's author as players read it.|
|[Name](Sprocket.ModSupport.SprocketMod@Name)|Holds the mod's name as players read it, such as "Hover Repulsors".|
|[Namespace](Sprocket.ModSupport.SprocketMod@Namespace)|Holds the namespace unique to the mod, in which every id the mod gives Sprocket lives, such as `malforge.hover_repulsors`.|

