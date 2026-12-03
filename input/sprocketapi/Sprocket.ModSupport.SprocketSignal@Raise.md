## Summary

```csharp
public void Raise(IMyTerminalBlock block)
```

Raises the signal on block, which starts every sequence waiting on it there.

## Parameters

* IMyTerminalBlock block
## Remarks

Call it on the server, on the game's main thread: a raise on a client is ignored. A raise where nothing waits costs next to nothing. Does nothing before Sprocket has taken the registration.

