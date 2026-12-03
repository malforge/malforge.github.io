## Summary

```csharp
public SprocketMember Flag(string id, Func<IMyTerminalBlock, bool> read, Action<IMyTerminalBlock, bool> write)
```

Defines the flag id, on or off, which programs read through read, and set through write where it is given.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

The member, to give its name and other details to.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, [bool](https://docs.microsoft.com/en-us/dotnet/api/System.Boolean?view=netframework-4.6)&gt; read
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-2?view=netframework-4.6)&lt;IMyTerminalBlock, [bool](https://docs.microsoft.com/en-us/dotnet/api/System.Boolean?view=netframework-4.6)&gt; write
## Remarks

Name it with [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named), and say how it reads both ways with [Reading(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Reading), or the registration is refused.

