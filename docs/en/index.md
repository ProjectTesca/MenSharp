---
icon: lucide/zap
description: Documentation for MenSharp, a compiler that turns C# into Udon Assembly
---

# MenSharp compiler (M#)

The world's fastest C# compiler that compiles C# to Udon Assembly.

![Example of MenSharp in use](assets/example.png)

MenSharp is a compiler that targets Udon Assembly. It can compile up to about 8 times faster than the official Roslyn C# compiler.

You can use **almost all** C# features. The few things not supported yet include threads, `lock`, file I/O, and network access that does not go through the VRChat SDK.

Code that uses an unsupported feature stops with an explicit compile-time error. It does not fail at runtime.

## Read on

<div class="grid cards" markdown>

-   [**Installation**](getting-started/installation.md)

    ---

    Add MenSharp to VCC or ALCOM.

-   [**Usage**](getting-started/usage.md)

    ---

    Add a script and check it by clicking a Cube.

-   [**Distribution**](getting-started/distribution.md)

    ---

    A package template, and uploading a world.

-   [**Standard library**](stdlib/index.md)

    ---

    HTTP, JSON, `Result` / `Option`, and static reflection.

-   [**Language features**](language/index.md)

    ---

    async/await, collections and LINQ, and behaviours and exceptions.

-   [**FAQ**](faq.md)

    ---

    Supported platforms and the license.

</div>
