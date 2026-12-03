## Summary

```csharp
public SprocketMember Whitelist(string gameId)
```

Puts the game's own terminal action or property gameId of these blocks in Sprocket's organized list.

## Returns

[SprocketMember](Sprocket.ModSupport.SprocketMember)

The member, to give a name, description or options to.

## Parameters

* [string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6) gameId
## Remarks

The member keeps the game's id, and needs no name: [Named(SprocketText, SprocketText)](Sprocket.ModSupport.SprocketMember@Named) is optional. Describe the values a whitelisted action takes with [Taking(ISprocketOption[])](Sprocket.ModSupport.SprocketMember@Taking).  
  
An id the block does not have is logged and left out. An empty gameId throws.

