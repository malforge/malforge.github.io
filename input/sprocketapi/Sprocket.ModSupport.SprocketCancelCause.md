**Assembly:** Sprocket.ModSupport.dll

```csharp
public enum SprocketCancelCause
```

Names why Sprocket stopped a task.

## Fields

|Member|Description|
|---|---|
|Aborted|The program ended the sequence with `abort`.|
|BlockGone|The block is gone.|
|Failed|Something else in the sequence failed.|
|OtherEnded|Another task in the same [WhenAll(IEnumerable<SprocketTask>)](Sprocket.ModSupport.SprocketTask@WhenAll) or [WhenAny(IEnumerable<SprocketTask>)](Sprocket.ModSupport.SprocketTask@WhenAny) ended first.|
|Stopped|A player pressed stop, or the program stopped the sequence with a stop step or a stopping trigger.|
|SwitchedOff|A player switched the logic system off.|
|Unknown|Sprocket named a cause this version of the wrapper does not know, such as one a newer Sprocket added.|
|Unloaded|The world is unloading.|

