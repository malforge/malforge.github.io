## Summary

```csharp
public void Changed(IMyTerminalBlock block)
```

Notifies Sprocket that the value may have changed on block, so everything reading it is checked again now.

## Parameters

* IMyTerminalBlock block
## Remarks

Call it on the game's main thread. It costs next to nothing where nothing in Sprocket reads the block, and does nothing before Sprocket has taken the registration. Calling it for every change, and saying so with [Announced()](Sprocket.ModSupport.SprocketMember@Announced), saves Sprocket checking the value on its own.

