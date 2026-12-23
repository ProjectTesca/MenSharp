---
icon: lucide/timer
description: async/await, Task, and Scheduler
tags:
  - Language features
  - async
---

# async / await

`Scheduler` and `Task` cover waiting, running in parallel, and cancellation. `Scheduler.Delay` is in seconds, and `Task.Delay` is in milliseconds.

```cs title="Ex5Async.cs"
using System.Threading;
using System.Threading.Tasks;
using MenSharp;
using UnityEngine;

public class Ex5Async : MenSharpBehaviour
{
    private CancellationTokenSource running;

    public async void Start()
    {
        await Scheduler.Delay(1f);          // seconds
        await Scheduler.NextFrame();
        await Scheduler.DelayFrames(10);
        await Task.Delay(500);              // milliseconds (same as .NET)

        await Scheduler.WaitUntil(() => Time.time > 5f);

        // Two at once
        await Task.WhenAll(Step("a", 0.5f), Step("b", 1f));

        // Fire and forget: exceptions are logged instead of killing the event
        Scheduler.Run(() => Step("background", 2f));

        // Cancellation
        running = new CancellationTokenSource();
        running.CancelAfter(3000);
        await Loop(running.Token);
    }

    public void Interact()
    {
        if (running != null)
        {
            running.Cancel();
        }
    }

    private async Task Step(string name, float seconds)
    {
        await Scheduler.Delay(seconds);
        Debug.Log(name);
    }

    private async Task<int> Count(int to)
    {
        int total = 0;
        for (int i = 0; i < to; i++)
        {
            total = total + i;
            await Scheduler.NextFrame();    // Spread the work across frames
        }
        return total;
    }

    private async Task Loop(CancellationToken token)
    {
        try
        {
            while (true)
            {
                await Scheduler.Delay(0.25f, token);
                Debug.Log(await Count(3));
            }
        }
        catch (System.OperationCanceledException)
        {
            Debug.Log("stopped");
        }
    }
}
```

The following APIs are also available.

- `Scheduler.WaitWhile` / `Scheduler.Yield()`
- `Task.CompletedTask` / `Task.FromResult` / `Task.WhenAny`
- `TaskCompletionSource<T>` (`TrySetResult` / `TrySetException`)
- `task.After(seconds)` / `task.OnNextFrame()` / `task.AfterFrames(n)`
