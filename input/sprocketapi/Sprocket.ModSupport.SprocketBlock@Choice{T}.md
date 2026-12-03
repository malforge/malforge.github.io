## Summary

```csharp
public SprocketMember Choice<T>(string id, SprocketEnumType<T> type, Func<IMyTerminalBlock, T> read, Action<IMyTerminalBlock, T> write)
```

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketEnumType](Sprocket.ModSupport.SprocketEnumType{T})&lt;T&gt; type
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, T&gt; read
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-2?view=netframework-4.6)&lt;IMyTerminalBlock, T&gt; write
