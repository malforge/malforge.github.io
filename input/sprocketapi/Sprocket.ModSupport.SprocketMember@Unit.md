## Summary

```csharp
public SprocketMember Unit(string unit)
```

Sets the unit players see after the number, unit, such as "m/s".

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) unit
## Remarks

Does not convert anything: the mod's callbacks read and write the number in that unit. Throws on a member that is not a number, and on one already made a percentage with [Percent()](Sprocket.ModSupport.SprocketMember@Percent).

