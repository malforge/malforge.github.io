## Summary

```csharp
public void Ended(Action ending)
```

Calls ending once the task has ended, whichever way it ended.

## Parameters

* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action?view=netframework-4.6) ending
## Remarks

Calls it right away if the task has already ended. Use it to unsubscribe from the events the task is ended from.

