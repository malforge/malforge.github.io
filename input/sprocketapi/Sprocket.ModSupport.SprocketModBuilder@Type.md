## Summary

```csharp
public SprocketType Type(string fullName)
```

Returns the type named fullName, defined by Sprocket or another mod, for the mod's choice members and options.

## Returns

[SprocketType](Sprocket.ModSupport.SprocketType)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) fullName
## Remarks

Does not check that the type exists: a member or option using a type that is never registered is not offered to players. A name without a namespace, or one that breaks the naming convention, throws.

