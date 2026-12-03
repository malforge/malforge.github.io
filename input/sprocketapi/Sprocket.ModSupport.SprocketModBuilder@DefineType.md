## Summary

```csharp
public SprocketType DefineType(string id, String[] words)
```

Defines the type id, whose values are the fixed list of words, for choice members and options.

## Returns

[SprocketType](Sprocket.ModSupport.SprocketType)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [string[]](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) words
## Remarks

Give every word a name for players with [Naming(string, SprocketText)](Sprocket.ModSupport.SprocketType@Naming), or the registration is refused. An id or word that breaks the naming convention, no words, or an id the mod has already defined throws.  
  
Words are stored in players' programs. A word may be added after the mod is released, never removed or renamed.

