## Summary

```csharp
public SprocketBlock Block(string blockType, String[] subtypes)
```

Returns the set of blocks of the type blockType, of subtypes where any are given, to give members to.

## Returns

[SprocketBlock](Sprocket.ModSupport.SprocketBlock)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) blockType
* [string[]](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) subtypes
## Remarks

With no subtypes, the set is every block of blockType and of every type built on it. With some, it is exactly the blocks of blockType with those subtypes. An empty blockType throws.

