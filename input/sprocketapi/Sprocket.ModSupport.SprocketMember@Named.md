## Summary

```csharp
public SprocketMember Named(SprocketText name, SprocketText description)
```

Sets the name players read for the member in sentences, name, and the description shown in its tooltip, description.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* [SprocketText](Sprocket.ModSupport.SprocketText) name
* [SprocketText](Sprocket.ModSupport.SprocketText) description
## Remarks

Required on every member the mod makes, or the registration is refused; optional on a whitelisted one. On an override it throws: a member keeps its name on every block, so change its description with [Described(SprocketText)](Sprocket.ModSupport.SprocketMember@Described).

