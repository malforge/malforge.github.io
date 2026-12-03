## Summary

```csharp
public SprocketMember Taking(ISprocketOption[] options)
```

Describes the values a whitelisted terminal action takes, options, so players can fill them in.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* ISprocketOption[] options
## Remarks

For a member made with [Whitelist(string)](Sprocket.ModSupport.SprocketBlock@Whitelist), or an override of one. Throws on a member of the mod's own: give such a member its options where it is made.

