## Summary

```csharp
public SprocketMember Awaitable<T1, T2>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, Func<IMyTerminalBlock, T1, T2, SprocketTask> start)
```

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T1&gt; o1
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T2&gt; o2
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-4?view=netframework-4.6)&lt;IMyTerminalBlock, T1, T2, [SprocketTask](Sprocket.ModSupport.SprocketTask)&gt; start
## Summary

```csharp
public SprocketMember Awaitable<T1, T2>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, Action<IMyTerminalBlock, T1, T2> kick)
```

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T1&gt; o1
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T2&gt; o2
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-3?view=netframework-4.6)&lt;IMyTerminalBlock, T1, T2&gt; kick
