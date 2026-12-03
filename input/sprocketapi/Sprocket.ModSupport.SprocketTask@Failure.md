## Summary

```csharp
public SprocketFailure Failure { get; }
```

Gets the failure the task ended with, where it failed or conflicted.

## Returns

[SprocketFailure](Sprocket.ModSupport.SprocketFailure)

## Remarks

Holds an empty [SprocketFailure](Sprocket.ModSupport.SprocketFailure), with no id, while the task runs and where it completed or was cancelled.

