## Summary

```csharp
public SprocketTask Then(Func<SprocketTask> next)
```

Returns a task that runs this one, then the one next makes once this one has completed.

## Returns

[SprocketTask](Sprocket.ModSupport.SprocketTask)

The task standing for both.

## Parameters

* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-1?view=netframework-4.6)&lt;[SprocketTask](Sprocket.ModSupport.SprocketTask)&gt; next
## Remarks

The returned task completes as the second does, and ends as either one fails, conflicts or is cancelled. Sprocket stops it through whichever of the two is running. A null from next counts as a task already completed.

