## Summary

```csharp
public SprocketMember PolledDone(Func<IMyTerminalBlock, bool> done)
```

Completes the awaitable action's task once done returns true for the block.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, [bool](https://docs.microsoft.com/en-us/dotnet/api/System.Boolean?view=netframework-4.6)&gt; done
## Remarks

For an awaitable action made with a callback that begins it and returns nothing, which needs it, or the registration is refused. Throws on any other member.  
  
Sprocket asks done on its own cadence while a program waits, so the program moves on a little after the block gets there, and every look costs. Where the block has an event for it, make the awaitable action with a callback that returns a [SprocketTask](Sprocket.ModSupport.SprocketTask), and complete that task from the event instead: it costs nothing while it waits, and the program moves on at once.

