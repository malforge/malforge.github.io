**Assembly:** Sprocket.ModSupport.dll

```csharp
public abstract sealed class SprocketModSupport
```

Registers a mod with Sprocket, so that its blocks get values, actions and signals in Sprocket's editor.

## Example

```csharp  
_sprocket = SprocketModSupport.Register(new SprocketMod  
    {  
        Namespace = "malforge.hover_repulsors",  
        Name = "Hover Repulsors",  
        Author = "Malware",  
    },  
    api =>  
    {  
        var controller = api.Block("FunctionalBlock", "HoverControllerLarge").InGroup("Hover");  
        controller.Real("ride_height", b => Height(b), (b, v) => SetHeight(b, v))  
                  .Named("ride height", "How high the vehicle rides above the ground.").Unit("m");  
    });  
  
```

## Remarks

A mod makes one registration, with [Register(SprocketMod, Action<SprocketModBuilder>)](Sprocket.ModSupport.SprocketModSupport@Register), as it loads. Everything in it lives in the namespace the mod gives in [Namespace](Sprocket.ModSupport.SprocketMod@Namespace).  
  
Every id the mod gives Sprocket, for a member, a signal, a type, a word or a failure, is lowercase words joined by single underscores and starting with a letter, such as `power_level`. Ids are stored in players' programs: never change one once the mod is released.

## Methods

|Member|Description|
|---|---|
|[static Register(SprocketMod, Action<SprocketModBuilder>)](Sprocket.ModSupport.SprocketModSupport@Register)|Registers mod with Sprocket, and runs build to describe the mod's blocks once Sprocket answers, whichever of the two loads first.|

