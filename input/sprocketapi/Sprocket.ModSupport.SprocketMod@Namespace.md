## Summary

```csharp
public string Namespace
```

Holds the namespace unique to the mod, in which every id the mod gives Sprocket lives, such as `malforge.hover_repulsors`.

## Returns

[string](https://docs.microsoft.com/en-us/dotnet/api/System.String?view=netframework-4.6)

## Remarks

Make it the author's name and the mod's, joined by a dot, each lowercase words joined by underscores: `your_name.your_mod`. A namespace another mod has already registered is refused. The namespace is stored in players' programs: never change it once the mod is released.

