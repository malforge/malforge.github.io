## Summary

```csharp
public SprocketMember Joined(string join)
```

Sets the word a sentence places between the value and its block, join, in place of "of".

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) join
## Remarks

Use it where "of" reads wrong: `Joined("on")` makes the value read "the load on Lift 1". Throws on an action, an awaitable action or a signal.

