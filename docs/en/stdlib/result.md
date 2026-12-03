---
icon: lucide/git-branch
description: Branching with Result<T, E> and Option<T>
tags:
  - Standard library
  - Result
---

# `Result<T, E>` and `Option<T>`

`Result<T, E>` returns a success value and an error as one value. `Ok` / `Err` can be used as bare names with `using static MenSharp.Result`. Type arguments are inferred from the return type.

The example below includes an exhaustive `switch`, `Switch` / `Match`, `TryGet`, `Map` / `AndThen`, and `Option<T>`. Omitting a `switch` case is a compile error.

```cs title="ExResult.cs"
using MenSharp;
using UnityEngine;
using static MenSharp.Result;   // Ok(...) / Err(...) as bare names

public class ExResult : MenSharpBehaviour
{
    public string input;

    private Result<int, string> ParseCount(string text)
    {
        int value;
        if (!int.TryParse(text, out value))
        {
            return Err("not a number: " + text);   // E is inferred from the return type
        }
        if (value < 0)
        {
            return Err("negative: " + value);
        }
        return Ok(value);                          // T works the same way
    }

    public void Start()
    {
        Result<int, string> parsed = ParseCount(input);

        // 1. Exhaustive switch — forgetting a case is a compile error
        switch (parsed)
        {
            case Result<int, string>.Ok(var count):
                Debug.Log("count = " + count);
                break;
            case Result<int, string>.Err(var error):
                Debug.LogWarning(error);
                break;
        }

        // 2. A two-way action / a two-way answer
        parsed.Switch(count => Debug.Log(count), error => Debug.LogWarning(error));
        int safe = parsed.Match(count => count, error => 0);

        // 3. out form
        int value;
        string why;
        if (parsed.TryGet(out value, out why))
        {
            Debug.Log("ok " + value);
        }

        // 4. Combinators
        Result<int, string> doubled = parsed.Map(count => count * 2);
        Result<int, string> chained = parsed.AndThen(count => ParseCount(count.ToString()));
        Debug.Log(doubled.UnwrapOr(0) + " " + chained.IsOk + " " + safe);

        // Option<T>
        Option<int> maybe = Find(3);
        Debug.Log(maybe.Match(v => "found " + v, () => "none"));
        Result<int, string> required = maybe.OkOr("not there");
        Debug.Log(required.ToString());
    }

    private Option<int> Find(int wanted)
    {
        int[] values = new int[] { 1, 2, 3 };
        foreach (int value in values)
        {
            if (value == wanted)
            {
                return Option.Some(value);
            }
        }
        return Option.None;
    }
}
```
