## Summary

```csharp
public SprocketMember Percent()
```

Shows the number to players as 0 to 100 %, while the mod's callbacks read and write it as a share from 0 to 1.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Remarks

Throws on a member that is not a number, and on one already given a unit with [Unit(string)](Sprocket.ModSupport.SprocketMember@Unit).

