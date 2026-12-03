## Summary

```csharp
public static SprocketTask WhenAny(IEnumerable<SprocketTask> tasks)
```

Returns a task that ends as the first of tasks to end, whichever way that one ended.

## Returns

[SprocketTask](Sprocket.ModSupport.SprocketTask)

The task standing for all of them.

## Parameters

* [IEnumerable](https://docs.microsoft.com/en-us/dotnet/api/System.Collections.Generic.IEnumerable-1?view=netframework-4.6)&lt;[SprocketTask](Sprocket.ModSupport.SprocketTask)&gt; tasks
## Remarks

The others are asked to stop, with the cause [SprocketCancelCause.OtherEnded](Sprocket.ModSupport.SprocketCancelCause). With no tasks, it never ends by itself.

