## Summary

```csharp
public SprocketMember Integer(string id, Func<IMyTerminalBlock, long> read, Action<IMyTerminalBlock, long> write)
```

Defines the integer id, which programs read through read, and set through write where it is given.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

The member, to give its name and other details to.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, [long](https://docs.microsoft.com/en-us/dotnet/api/System.Int64?view=netframework-4.6)&gt; read
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-2?view=netframework-4.6)&lt;IMyTerminalBlock, [long](https://docs.microsoft.com/en-us/dotnet/api/System.Int64?view=netframework-4.6)&gt; write
## Remarks

Name it with [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named), or the registration is refused. Give it a unit with [Unit(string)](Sprocket.ModSupport.SprocketMember@Unit), or show it as a percentage with [Percent()](Sprocket.ModSupport.SprocketMember@Percent).

