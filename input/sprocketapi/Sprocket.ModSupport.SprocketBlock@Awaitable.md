## Summary

```csharp
public SprocketMember Awaitable(string id, Func<IMyTerminalBlock, SprocketTask> start)
```

Defines the awaitable action id, which start begins on the block, returning the task that the program waits on until the mod ends it.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

The member, to give its name and other details to.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, [SprocketTask](Sprocket.ModSupport.SprocketTask)&gt; start
## Remarks

Runs on the server, where automation runs. The mod ends the task with [Complete()](Sprocket.ModSupport.SprocketTask@Complete), [Fail(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Fail) or [Conflicted(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Conflicted), and with [Cancel()](Sprocket.ModSupport.SprocketTask@Cancel) when Sprocket stops it. A null task counts as one already completed.  
  
Name the member with [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named), or the registration is refused. For a block with no event to end a task from, use [Awaitable(string, Action<IMyTerminalBlock>)](Sprocket.ModSupport.SprocketBlock@Awaitable) instead.

## Summary

```csharp
public SprocketMember Awaitable(string id, Action<IMyTerminalBlock> kick)
```

Defines the awaitable action id, which kick begins on the block, for a block with no event to end a task from.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

The member, to give [PolledDone(Func<IMyTerminalBlock, bool>)](Sprocket.ModSupport.SprocketMember@PolledDone), its name and other details to.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-1?view=netframework-4.6)&lt;IMyTerminalBlock&gt; kick
## Remarks

Say when it is done with [PolledDone(Func<IMyTerminalBlock, bool>)](Sprocket.ModSupport.SprocketMember@PolledDone), or the registration is refused: Sprocket asks it on its own cadence while a program waits, and the program moves on once it holds. Fail the action with [PolledFailure(Func<IMyTerminalBlock, bool>, SprocketFailure)](Sprocket.ModSupport.SprocketMember@PolledFailure), and stop it with [Cancelling(Action<IMyTerminalBlock, SprocketCancel>)](Sprocket.ModSupport.SprocketMember@Cancelling), where the block needs it.  
  
Runs on the server, where automation runs. Name the member with [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named), or the registration is refused. Where the block has an event for the end, use [Awaitable(string, Func<IMyTerminalBlock, SprocketTask>)](Sprocket.ModSupport.SprocketBlock@Awaitable) instead: its task costs nothing while it waits, and the program moves on at once.

