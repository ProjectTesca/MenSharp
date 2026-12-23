---
icon: lucide/play
description: Write a script and compile it to Udon Assembly
tags:
  - Getting started
---

# Usage

If the installation succeeded, an `Assets/MenSharp` directory is created when you open the project.

## Create a script

Create a C# script named `Test.cs` under `Assets/MenSharp`.

![Create Test.cs in Assets/MenSharp](../assets/unity-create-script.png)

## Add a component

Add a Cube to the scene and drag `Test.cs` onto the Inspector.

![Add Test.cs to a Cube](../assets/unity-attach-script.png)

## Write the code

Write `Test.cs` as follows.

```cs title="Test.cs"
using System.Collections.Generic;
using MenSharp;
using UnityEngine;

public class Test : MenSharpBehaviour
{
    public void Interact()
    {
        var list = new List<string> { "Hello", "world!" };
        
        foreach (var value in list) {
            Debug.Log(value);
        }
    }
}
```

!!! warning

    If editor completion is unavailable, save the script once and focus Unity again.

Once you save and focus Unity again, MenSharp compiles automatically and shows the following.

![Compile result](../assets/unity-compile-result.png)

## Check that it runs

Press Play and click the Cube. If you see the following, it worked.

![Play result](../assets/unity-play-result.png)

Saving the source compiles it to Udon Assembly automatically, and dragging it onto an object registers it.

To ship it as a package, continue to [Distribution](distribution.md).
