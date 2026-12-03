## Summary

```csharp
public SprocketMember PolledFailure(Func<IMyTerminalBlock, bool> fails, SprocketFailure failure)
```

Fails the awaitable action's task with failure once fails returns true for the block.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, [bool](https://docs.microsoft.com/en-us/dotnet/api/System.Boolean?view=netframework-4.6)&gt; fails
* [SprocketFailure](Sprocket.ModSupport.SprocketFailure) failure
## Remarks

Asked on the same cadence as [PolledDone(Func<IMyTerminalBlock, bool>)](Sprocket.ModSupport.SprocketMember@PolledDone), and before it: where both hold at the same look, the task fails. Call it once for each way the action can fail; the first that holds, in the order given, ends the task. For an awaitable action made with a callback that begins it and returns nothing; throws on any other member.

