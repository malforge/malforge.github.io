## Summary

```csharp
public SprocketMember Choice(string id, SprocketType type, Func<IMyTerminalBlock, string> read, Action<IMyTerminalBlock, string> write)
```

Defines the choice id, whose value is one of the words of type, which programs read through read, and set through write where it is given.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

The member, to give its name and other details to.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketType](Sprocket.ModSupport.SprocketType) type
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6)&gt; read
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-2?view=netframework-4.6)&lt;IMyTerminalBlock, [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6)&gt; write
## Remarks

Name it with [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named), or the registration is refused.

