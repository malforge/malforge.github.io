## Summary

```csharp
public SprocketMember Action(string id, Action<IMyTerminalBlock> run)
```

Defines the action id, which run does on the block at once when a program reaches it.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

The member, to give its name and other details to.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-1?view=netframework-4.6)&lt;IMyTerminalBlock&gt; run
## Remarks

Runs on the server, where automation runs. Name it with [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named), or the registration is refused. For an action that a program waits on until it is done, use [Awaitable(string, Func<IMyTerminalBlock, SprocketTask>)](Sprocket.ModSupport.SprocketBlock@Awaitable) instead.

