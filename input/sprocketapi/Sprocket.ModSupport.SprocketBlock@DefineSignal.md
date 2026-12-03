## Summary

```csharp
public SprocketSignal DefineSignal(string id)
```

Defines the signal id, a moment the mod raises on a block, which starts the automation waiting on it there.

## Returns

[SprocketSignal](Sprocket.ModSupport.SprocketSignal)

The signal, to name and to raise.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) id
## Remarks

Name it with [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketSignal@Named), or the registration is refused. Raise it with [Raise(IMyTerminalBlock)](Sprocket.ModSupport.SprocketSignal@Raise).

