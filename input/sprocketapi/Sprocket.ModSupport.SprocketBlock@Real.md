## Summary

```csharp
public SprocketMember Real(string id, Func<IMyTerminalBlock, double> read, Action<IMyTerminalBlock, double> write)
```

Defines the real number id, which programs read through read, and set through write where it is given.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

The member, to give its name and other details to.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, [double](https://docs.microsoft.com/en-us/dotnet/api/System.Double?view=netframework-4.6)&gt; read
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-2?view=netframework-4.6)&lt;IMyTerminalBlock, [double](https://docs.microsoft.com/en-us/dotnet/api/System.Double?view=netframework-4.6)&gt; write
## Remarks

Name it with [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named), or the registration is refused. Give it a unit with [Unit(string)](Sprocket.ModSupport.SprocketMember@Unit), or show it as a percentage with [Percent()](Sprocket.ModSupport.SprocketMember@Percent).

