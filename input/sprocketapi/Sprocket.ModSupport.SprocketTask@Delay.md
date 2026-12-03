## Summary

```csharp
public static SprocketTask Delay(double seconds)
```

Returns a task that completes once seconds of game time have passed.

## Returns

[SprocketTask](Sprocket.ModSupport.SprocketTask)

The task.

## Parameters

* [double](https://docs.microsoft.com/en-us/dotnet/api/System.Double?view=netframework-4.6) seconds
## Remarks

Looked at on Sprocket's own cadence while a program waits, as [Polled(Func<bool>)](Sprocket.ModSupport.SprocketTask@Polled) is, so it completes at the first look after that time.

