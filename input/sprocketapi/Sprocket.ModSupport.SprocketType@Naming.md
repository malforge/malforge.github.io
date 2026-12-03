## Summary

```csharp
public SprocketType Naming(string word, SprocketText name)
```

Sets the name players read for the word word, name.

## Returns

[SprocketType](Sprocket.ModSupport.SprocketType)

This type, so calls chain.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) word
* [SprocketText](Sprocket.ModSupport.SprocketText) name
## Remarks

Every word of a type the mod defines needs a name, or the registration is refused. A word the type does not have throws, so any word of a type named with [Type(string)](Sprocket.ModSupport.SprocketModBuilder@Type) does.

