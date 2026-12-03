**Assembly:** Sprocket.ModSupport.dll

```csharp
public sealed class SprocketEnumType<T>: SprocketType
```

## Properties

|Member|Description|
|---|---|
|[FullName](Sprocket.ModSupport.SprocketType@FullName)|Gets the type's full name, its namespace and id joined by a dot, such as `malforge.hover_repulsors.speed_unit`.<br /><br />_Inherited from [SprocketType](Sprocket.ModSupport.SprocketType)_|
|[Id](Sprocket.ModSupport.SprocketType@Id)|Gets the type's id in its namespace, such as `speed_unit`.<br /><br />_Inherited from [SprocketType](Sprocket.ModSupport.SprocketType)_|
|[IsDefined](Sprocket.ModSupport.SprocketType@IsDefined)|Gets whether the mod defined this type, rather than naming one defined elsewhere.<br /><br />_Inherited from [SprocketType](Sprocket.ModSupport.SprocketType)_|
|[Namespace](Sprocket.ModSupport.SprocketType@Namespace)|Gets the namespace the type belongs to.<br /><br />_Inherited from [SprocketType](Sprocket.ModSupport.SprocketType)_|
|[Words](Sprocket.ModSupport.SprocketType@Words)|Gets the type's words as programs write them, in order.<br /><br />_Inherited from [SprocketType](Sprocket.ModSupport.SprocketType)_|

## Constructors

|Member|Description|
|---|---|
|[SprocketEnumType(ISprocketRegistry, string, string, String[], T[])](Sprocket.ModSupport.SprocketEnumType{T}@.ctor)||
|[SprocketType(ISprocketRegistry, string, string, String[])](Sprocket.ModSupport.SprocketType@.ctor)|_Inherited from [SprocketType](Sprocket.ModSupport.SprocketType)_|

## Methods

|Member|Description|
|---|---|
|[Naming(T, SprocketText)](Sprocket.ModSupport.SprocketEnumType{T}@Naming)||
|[Value(string)](Sprocket.ModSupport.SprocketEnumType{T}@Value)||
|[Word(T)](Sprocket.ModSupport.SprocketEnumType{T}@Word)||
|[Naming(string, SprocketText)](Sprocket.ModSupport.SprocketType@Naming)|Sets the name players read for the word word, name.<br /><br />_Inherited from [SprocketType](Sprocket.ModSupport.SprocketType)_|

**Inheritance:**   [SprocketType](Sprocket.ModSupport.SprocketType)

