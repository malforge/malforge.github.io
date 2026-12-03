## Summary

```csharp
public SprocketBlock Subtypes(String[] subtypes)
```

Returns the narrower set of the blocks in this set that have one of subtypes.

## Returns

[SprocketBlock](Sprocket.ModSupport.SprocketBlock)

## Parameters

* [string[]](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) subtypes
## Remarks

The narrower set takes only blocks of exactly this set's type. They have every member this set has, and the set may add members of its own or change the details of inherited ones with [Override(string)](Sprocket.ModSupport.SprocketBlock@Override).

