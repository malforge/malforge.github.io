## Summary

```csharp
public SprocketMember Announced()
```

Tells Sprocket that the mod calls [Changed(IMyTerminalBlock)](Sprocket.ModSupport.SprocketMember@Changed) every time the value changes, so Sprocket stops checking the value on its own cadence.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Remarks

Does not call anything itself: a change the mod does not report with [Changed(IMyTerminalBlock)](Sprocket.ModSupport.SprocketMember@Changed) is a change programs miss. Throws on an action, an awaitable action or a signal.

