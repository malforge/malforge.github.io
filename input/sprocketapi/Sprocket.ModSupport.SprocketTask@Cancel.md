## Summary

```csharp
public void Cancel()
```

Notifies Sprocket that the task has stopped, after Sprocket asked for it through [Cancelling](Sprocket.ModSupport.SprocketTask@Cancelling).

## Remarks

Call it as soon as the work has stopped. A task made by [Polled(Func<bool>)](Sprocket.ModSupport.SprocketTask@Polled) or [Delay(double)](Sprocket.ModSupport.SprocketTask@Delay) says so by itself.

