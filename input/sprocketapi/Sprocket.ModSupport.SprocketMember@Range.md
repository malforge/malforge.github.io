## Summary

```csharp
public SprocketMember Range(double least, double most)
```

Sets the lowest and highest value players can give, least and most, the same on every block.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* [double](https://docs.microsoft.com/en-us/dotnet/api/System.Double?view=netframework-4.6) least
* [double](https://docs.microsoft.com/en-us/dotnet/api/System.Double?view=netframework-4.6) most
## Remarks

Does not guarantee what the mod's `write` is given: clamp the value there too. Throws on a member that is not a number.

## Summary

```csharp
public SprocketMember Range(Func<IMyTerminalBlock, double> least, Func<IMyTerminalBlock, double> most)
```

Sets the lowest and highest value players can give per block, asked from the block each time through least and most.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

This member, so calls chain.

## Parameters

* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, [double](https://docs.microsoft.com/en-us/dotnet/api/System.Double?view=netframework-4.6)&gt; least
* [Func](https://docs.microsoft.com/en-us/dotnet/api/System.Func-2?view=netframework-4.6)&lt;IMyTerminalBlock, [double](https://docs.microsoft.com/en-us/dotnet/api/System.Double?view=netframework-4.6)&gt; most
## Remarks

Asked as the editor shows a field and as a step is checked, never on a tick. Asked on the machine where the player edits, so on a client too: answer from what a client knows. Does not guarantee what the mod's `write` is given: clamp the value there too. Throws on a member that is not a number.

