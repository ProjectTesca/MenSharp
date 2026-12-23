---
icon: lucide/globe
description: Fetch strings and JSON with MenSharp.Net.Http
tags:
  - Standard library
  - HTTP
  - async
  - Result
---

# HTTP

Send requests with `MenSharp.Net.Http` and async/await. Use `Http.GetString` for the body and `Http.GetJson<T>` for JSON. Both return a [`Result<T, HttpError>`](result.md). Set the URL with a `VRCUrl` in the Inspector, as the SDK requires.

```cs title="ExHttp.cs"
using MenSharp;
using MenSharp.Net;
using UnityEngine;
using VRC.SDKBase;

public class Motd
{
    public string message;
}

public class ExHttp : MenSharpBehaviour
{
    public VRCUrl url;          // Set in the Inspector, as the SDK requires

    public async void Interact()
    {
        // Raw text
        Result<string, HttpError> text = await Http.GetString(url);
        text.Switch(
            body => Debug.Log("got " + body.Length + " chars"),
            error => Debug.LogWarning(error.ToString()));   // "400: Invalid URL"

        // Straight into a type
        Result<Motd, HttpError> loaded = await Http.GetJson<Motd>(url);
        switch (loaded)
        {
            case Result<Motd, HttpError>.Ok(var motd):
                Debug.Log(motd.message);
                break;
            case Result<Motd, HttpError>.Err(var error):
                Debug.LogWarning(error.Code + " " + error.Message);
                break;
        }
    }
}
```

Omitting a branch in `switch` is a compile error. See [`Result<T, E>` and `Option<T>`](result.md) for details.
