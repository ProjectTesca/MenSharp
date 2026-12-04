---
icon: lucide/braces
description: Read and write JSON with MenSharp.Json
tags:
  - Standard library
  - JSON
  - Result
---

# JSON

`Json.Parse<T>` and `Json.TryParse` in `MenSharp.Json` convert JSON into a type. Use `JsonName` for a field name, `JsonIgnore` to leave a field out of serialization, and `JsonRequired` for a required field. On failure, `JsonError` carries a path and a message.

```cs title="ExJson.cs"
using MenSharp;
using MenSharp.Json;
using UnityEngine;

public class Player
{
    public string name;
    [JsonName("level")] public int Level { get; set; }
    [JsonIgnore] public float cachedScore;
}
public class Config
{
    [JsonRequired] public string title;
    public float size;
    public float[] color;
    public System.Collections.Generic.List<Player> players;
    public int? maxPlayers;
}
public class ExJson : MenSharpBehaviour
{
    public void Start()
    {
        string text = "{\"title\":\"hello\",\"size\":2.5,\"color\":[1,0,0]," +
                    "\"players\":[{\"name\":\"a\",\"level\":3}],\"maxPlayers\":16}";

        Result<Config, JsonError> parsed = Json.Parse<Config>(text);
        switch (parsed)
        {
            case Result<Config, JsonError>.Ok(var config):
                Debug.Log(config.title + " " + config.players[0].Level + " " + config.maxPlayers);
                break;
            case Result<Config, JsonError>.Err(var error):
                Debug.LogWarning(error.Path + ": " + error.Message);   // "$.players[0].level: ..."
                break;
        }
        // out form
        Config value;
        string why;
        if (Json.TryParse<Config>(text, out value, out why))
        {
            Debug.Log(value.size);
        }
    }
}
```

Success and failure branches work the same way as [`Result<T, E>`](result.md).
