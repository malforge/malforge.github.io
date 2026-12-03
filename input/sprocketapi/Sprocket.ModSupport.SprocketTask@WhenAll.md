## Summary

```csharp
public static SprocketTask WhenAll(IEnumerable<SprocketTask> tasks)
```

Returns a task that completes once all of tasks have completed.

## Returns

[SprocketTask](Sprocket.ModSupport.SprocketTask)

The task standing for all of them.

## Parameters

* [IEnumerable](https://docs.microsoft.com/en-us/dotnet/api/System.Collections.Generic.IEnumerable-1?view=netframework-4.6)&lt;[SprocketTask](Sprocket.ModSupport.SprocketTask)&gt; tasks
## Remarks

Where one of them fails, conflicts or is cancelled first, the returned task ends the same way, and the others are asked to stop, with the cause [SprocketCancelCause.OtherEnded](Sprocket.ModSupport.SprocketCancelCause). With no tasks, it is already completed.

