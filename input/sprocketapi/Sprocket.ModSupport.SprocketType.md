**Assembly:** Sprocket.ModSupport.dll

```csharp
public class SprocketType
```

Represents a type whose values are a fixed list of words, such as a mode or a unit, for choice members and options.

## Remarks

One the mod defines with [DefineType(string, String[])](Sprocket.ModSupport.SprocketModBuilder@DefineType), or one Sprocket or another mod defines, named with [Type(string)](Sprocket.ModSupport.SprocketModBuilder@Type).  
  
Its words are stored in players' programs: a word may be added after the mod is released, never removed or renamed.

## Properties

|Member|Description|
|---|---|
|[FullName](Sprocket.ModSupport.SprocketType@FullName)|Gets the type's full name, its namespace and id joined by a dot, such as `malforge.hover_repulsors.speed_unit`.|
|[Id](Sprocket.ModSupport.SprocketType@Id)|Gets the type's id in its namespace, such as `speed_unit`.|
|[IsDefined](Sprocket.ModSupport.SprocketType@IsDefined)|Gets whether the mod defined this type, rather than naming one defined elsewhere.|
|[Namespace](Sprocket.ModSupport.SprocketType@Namespace)|Gets the namespace the type belongs to.|
|[Words](Sprocket.ModSupport.SprocketType@Words)|Gets the type's words as programs write them, in order.|

## Constructors

|Member|Description|
|---|---|
|[SprocketType(ISprocketRegistry, string, string, String[])](Sprocket.ModSupport.SprocketType@.ctor)||

## Methods

|Member|Description|
|---|---|
|[Naming(string, SprocketText)](Sprocket.ModSupport.SprocketType@Naming)|Sets the name players read for the word word, name.|

**Inheritors:**  
* [SprocketEnumType<T>](Sprocket.ModSupport.SprocketEnumType{T})

