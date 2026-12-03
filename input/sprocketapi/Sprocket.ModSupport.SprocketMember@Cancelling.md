## Summary

```csharp
public SprocketMember Cancelling(Action<IMyTerminalBlock, SprocketCancel> stopping)
```

Calls stopping when Sprocket stops the awaitable action's task on a block, with the reason.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-2?view=netframework-4.6)&lt;IMyTerminalBlock, [SprocketCancel](Sprocket.ModSupport.SprocketCancel)&gt; stopping
## Remarks

Make stopping as fast as it can possibly be. The task has already ended as cancelled when it is called, so the stop needs no report, and the order of what it does does not matter. For an awaitable action made with a callback that begins it and returns nothing; throws on any other member.

