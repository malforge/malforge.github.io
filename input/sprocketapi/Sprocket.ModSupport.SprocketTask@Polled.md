## Summary

```csharp
public static SprocketTask Polled(Func<bool> condition)
```

Returns a task that completes once condition returns true, asked on Sprocket's own cadence while a program waits on it.

## Returns

[SprocketTask](Sprocket.ModSupport.SprocketTask)

The task.

## Parameters

* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-1?view=netframework-4.6)&lt;[bool](https://docs.microsoft.com/en-us/dotnet/api/System.Boolean?view=netframework-4.6)&gt; condition
## Remarks

For a block with no event to complete a task from. Where it has one, complete a `new SprocketTask()` from that event instead, and unsubscribe in [Ended(Action)](Sprocket.ModSupport.SprocketTask@Ended): it costs nothing while it waits, and the program moves on at once rather than at the next look.  
  
The task says it has stopped by itself when Sprocket stops it, before any other [Cancelling](Sprocket.ModSupport.SprocketTask@Cancelling) handler runs: a handler added to it only has to stop what the mod itself does.

## Summary

```csharp
public static SprocketTask Polled(Func<bool> condition, Func<SprocketFailure?> failing)
```

## Returns

[SprocketTask](Sprocket.ModSupport.SprocketTask)

## Parameters

* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-1?view=netframework-4.6)&lt;[bool](https://docs.microsoft.com/en-us/dotnet/api/System.Boolean?view=netframework-4.6)&gt; condition
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-1?view=netframework-4.6)&lt;[SprocketFailure?](Sprocket.ModSupport.SprocketFailure)&gt; failing
