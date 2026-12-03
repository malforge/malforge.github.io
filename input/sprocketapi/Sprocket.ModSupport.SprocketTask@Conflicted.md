## Summary

```csharp
public void Conflicted(SprocketFailure failure)
```

Notifies Sprocket that something outside the task took over, such as a player changing the block by hand, for the reason failure gives.

## Parameters

* [SprocketFailure](Sprocket.ModSupport.SprocketFailure) failure
## Remarks

Does not mean that the action went wrong: the sequence stops, and players see failure as a warning rather than an error. For an action that went wrong, call [Fail(SprocketFailure)](Sprocket.ModSupport.SprocketTask@Fail).

