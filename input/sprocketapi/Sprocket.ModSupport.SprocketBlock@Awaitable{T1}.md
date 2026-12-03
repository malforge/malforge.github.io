## Summary

```csharp
public SprocketMember Awaitable<T1>(string id, SprocketOption<T1> o1, Func<IMyTerminalBlock, T1, SprocketTask> start)
```

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T1&gt; o1
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-3?view=netframework-4.6)&lt;IMyTerminalBlock, T1, [SprocketTask](Sprocket.ModSupport.SprocketTask)&gt; start
## Summary

```csharp
public SprocketMember Awaitable<T1>(string id, SprocketOption<T1> o1, Action<IMyTerminalBlock, T1> kick)
```

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
* [SprocketOption](Sprocket.ModSupport.SprocketOption{T})&lt;T1&gt; o1
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-2?view=netframework-4.6)&lt;IMyTerminalBlock, T1&gt; kick
