## Summary

```csharp
public SprocketMember Choice<T1, T2>(string id, SprocketType type, SprocketOption<T1> o1, SprocketOption<T2> o2, Func<IMyTerminalBlock, T1, T2, string> read)
```

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketType](Sprocket.ModSupport.SprocketType) type
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T1&gt; o1
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T2&gt; o2
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-4?view=netframework-4.6)&lt;IMyTerminalBlock, T1, T2, [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6)&gt; read
