## Summary

```csharp
public SprocketMember Awaitable<T1, T2, T3>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, SprocketOption<T3> o3, Func<IMyTerminalBlock, T1, T2, T3, SprocketTask> start)
```

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T1&gt; o1
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T2&gt; o2
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T3&gt; o3
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-5?view=netframework-4.6)&lt;IMyTerminalBlock, T1, T2, T3, [SprocketTask](Sprocket.ModSupport.SprocketTask)&gt; start
## Summary

```csharp
public SprocketMember Awaitable<T1, T2, T3>(string id, SprocketOption<T1> o1, SprocketOption<T2> o2, SprocketOption<T3> o3, Action<IMyTerminalBlock, T1, T2, T3> kick)
```

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T1&gt; o1
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T2&gt; o2
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T3&gt; o3
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-4?view=netframework-4.6)&lt;IMyTerminalBlock, T1, T2, T3&gt; kick
