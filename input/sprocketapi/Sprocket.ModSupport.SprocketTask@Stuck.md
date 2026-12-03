## Summary

```csharp
public void Stuck(SprocketText message)
```

Notifies Sprocket that the task is stuck, with message as the reason players see on the waiting step.

## Parameters

* [SprocketText](Sprocket.ModSupport.SprocketText) message
## Remarks

Does not mean that the task has failed: it keeps running, and the program keeps waiting. Call `Stuck(null)` once it is moving again, which clears the reason. Ignored once the task has ended, and when message is the one already given.

