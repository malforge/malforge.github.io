## Summary

```csharp
public SprocketMember Reading(SprocketText on, SprocketText off)
```

Sets how a flag reads in a sentence when it is on, on, and when it is off, off, such as "has grip" and "has no grip".

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* [SprocketText](Sprocket.ModSupport.SprocketText) on
* [SprocketText](Sprocket.ModSupport.SprocketText) off
## Remarks

Required on every flag the mod makes, or the registration is refused. Throws on a member of the mod's own that is not a flag.

