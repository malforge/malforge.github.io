## Summary

```csharp
public SprocketMember Override(string id)
```

Changes the details of the member id that these blocks inherit from a wider set, for these blocks only.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

The override, to give the changed details to.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
## Remarks

A member keeps its name on every block: change its description with [Described(SprocketText)](Sprocket.ModSupport.SprocketMember@Described), and its unit, range, readings or heading with their own methods. [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named) on an override throws. An empty id throws.

