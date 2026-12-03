## Summary

```csharp
public static IDisposable Register(SprocketMod mod, Action<SprocketModBuilder> build)
```

Registers mod with Sprocket, and runs build to describe the mod's blocks once Sprocket answers, whichever of the two loads first.

## Returns

[IDisposable](https://docs.microsoft.com/en-us/dotnet/api/System.IDisposable?view=netframework-4.6)

The registration. Disposing it withdraws the registration from Sprocket.

## Parameters

* [SprocketMod](Sprocket.ModSupport.SprocketMod) mod
* [Action](https://docs.microsoft.com/en-us/dotnet/api/System.Action-1?view=netframework-4.6)&lt;[SprocketModBuilder](Sprocket.ModSupport.SprocketModBuilder)&gt; build
## Remarks

Call it from a session component's `LoadData` or later, never from a constructor or a static field, on every machine. Dispose the result in `UnloadData`. In a world without Sprocket, build never runs.  
  
A namespace that breaks the naming convention, a missing [Name](Sprocket.ModSupport.SprocketMod@Name) or [Author](Sprocket.ModSupport.SprocketMod@Author), or a null build throws from this call.  
  
A mistake inside build, or one Sprocket finds in what it describes, such as a member with no name or a namespace another mod has already registered, refuses the registration instead: the mod gets no members in Sprocket, and the game log has a line saying why. Other mods are not affected.

