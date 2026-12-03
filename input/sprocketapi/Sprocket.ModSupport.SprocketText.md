**Assembly:** Sprocket.ModSupport.dll

```csharp
public struct SprocketText
```

Represents words a mod gives Sprocket: a plain text, the same in every language, or a `MyStringId` naming a text in the mod's own texts, read in the player's language each time Sprocket shows it.

## Remarks

A string or a `MyStringId` converts to it, so every method taking a [SprocketText](Sprocket.ModSupport.SprocketText) takes either.

## Properties

|Member|Description|
|---|---|
|[Key](Sprocket.ModSupport.SprocketText@Key)|Gets the name of the mod's own text these words are, which Sprocket looks up in each player's language; null for plain words.|
|[Says](Sprocket.ModSupport.SprocketText@Says)|Gets the function that returns the words, which Sprocket calls each time it shows them.|

