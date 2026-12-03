**Assembly:** Sprocket.ModSupport.dll

```csharp
public abstract sealed class Option
```

Makes the options that a mod's functions, actions and awaitable actions take, which players fill in on the step.

## Remarks

Each option is named as players read it, with a plain string or a `MyStringId` naming one of the mod's own texts. Set a number option's unit or range on the `SprocketOption<T>` it returns.

## Methods

|Member|Description|
|---|---|
|[static Choice(SprocketText, SprocketType)](Sprocket.ModSupport.Option@Choice)|Makes an option called name whose value is one of the words of type, given to the callback as the word.|
|[static Choice<T>(SprocketText, SprocketEnumType<T>)](Sprocket.ModSupport.Option@Choice{T})||
|[static Color(SprocketText)](Sprocket.ModSupport.Option@Color)|Makes a color option called name, given to the callback as a `Color`.|
|[static Duration(SprocketText)](Sprocket.ModSupport.Option@Duration)|Makes a length of time option called name, written such as `2s` in programs and given to the callback as a `TimeSpan`.|
|[static Flag(SprocketText)](Sprocket.ModSupport.Option@Flag)|Makes a flag option, on or off, called name, given to the callback as a `bool`.|
|[static Integer(SprocketText)](Sprocket.ModSupport.Option@Integer)|Makes an integer option called name, given to the callback as a `long`.|
|[static Real(SprocketText)](Sprocket.ModSupport.Option@Real)|Makes a real number option called name, given to the callback as a `double`.|
|[static Text(SprocketText)](Sprocket.ModSupport.Option@Text)|Makes a text option called name, given to the callback as a `string`.|

