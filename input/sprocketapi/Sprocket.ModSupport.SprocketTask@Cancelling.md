## Summary

```csharp
public Action<SprocketCancel> event Cancelling
```

Occurs when Sprocket stops the task, with the reason it stopped it.

## Returns

[Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-1?view=netframework-4.6)&lt;[SprocketCancel](Sprocket.ModSupport.SprocketCancel)&gt;

## Remarks

Stop the work right away, as fast as it can possibly be done, then call [Cancel()](Sprocket.ModSupport.SprocketTask@Cancel). A task that has not ended a second later is logged as breaking the mod support guidelines.  
  
A stop is never optional: Sprocket has already let go, and nothing the task reports after it reaches the program. Once Sprocket has stopped it, the task ends as cancelled however it ends, so what the mod does to stop may raise its own events in any order.

