## Summary

```csharp
public SprocketMember Duration<T1, T2>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, Func<IMyTerminalBlock, T1, T2, TimeSpan> read)
```

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T1&gt; o1
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T2&gt; o2
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-4?view=netframework-4.6)&lt;IMyTerminalBlock, T1, T2, [TimeSpan](https://docs.microsoft.com/en-us/dotnet/api/System.TimeSpan?view=netframework-4.6)&gt; read
