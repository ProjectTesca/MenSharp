---
icon: lucide/scan-search
description: Static reflection in MenSharp.Reflection
tags:
  - Standard library
  - Reflection
---

# Static reflection

`MenSharp.Reflection` is not reflection that looks up type information at runtime. A visitor receives each field of a type, one at a time, at that field's static type. `Visit<TField>` is instantiated per field at compile time.

Your own attributes are ordinary classes. A constructed instance is available from `FieldInfo.Attribute<A>()`. Checks such as `Reflect.IsArray<T>` are all constants, and an `if` keeps only the branch that is taken. If some `T` matches none of the branches, the build fails and names that type.

```cs title="Ex4Reflect.cs"
using MenSharp;
using MenSharp.Reflection;
using UnityEngine;

// A visitor receives each field of a type, one at a time, at that field's static type.
// Visit<TField> is instantiated per field at compile time.
public class Dumper : IFieldVisitor
{
    public string Text;

    public void Visit<TField>(FieldInfo field, ref TField value)
    {
        if (!field.IsPublic)
        {
            return;
        }
        Text = Text == null ? "" : Text + ", ";
        Text = Text + field.Name + "=" + value;
    }
}

// Custom attributes are ordinary classes. A constructed instance is available from FieldInfo.Attribute<A>()
public class LabelAttribute : System.Attribute
{
    public readonly string Name;

    public LabelAttribute(string name)
    {
        Name = name;
    }
}

public struct Stats
{
    [Label("hp")] public int Health;
    public float Speed;
    public string Name;
}

public class Ex4Reflect : MenSharpBehaviour
{
    public void Start()
    {
        var stats = new Stats();
        stats.Health = 10;
        stats.Speed = 3.5f;
        stats.Name = "player";

        var dumper = new Dumper();
        Reflect.VisitFields(ref stats, dumper);
        Debug.Log(dumper.Text);       // Health=10, Speed=3.5, Name=player

        Debug.Log(Describe<int[]>());
        Debug.Log(Describe<Stats>());
    }

    // Every check below is a constant. An if keeps only the branch that is taken
    private string Describe<T>()
    {
        if (Reflect.IsArray<T>())
        {
            return "an array";
        }
        else if (Reflect.IsList<T>())
        {
            return "a List";
        }
        else if (Reflect.IsNullable<T>())
        {
            return "a nullable";
        }
        else if (Reflect.IsEnum<T>())
        {
            return "an enum";
        }
        else if (Reflect.Is<T, int>() || Reflect.Is<T, string>())
        {
            return "a primitive";
        }
        else if (Reflect.IsObject<T>())
        {
            return "an object with fields";
        }
        else
        {
            // If any T reaches here, the build fails and names that type
            Reflect.Unsupported<T>("Describe");
            return null;
        }
    }
}
```
