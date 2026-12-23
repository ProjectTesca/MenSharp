---
icon: lucide/component
description: Calling between behaviours, engine APIs, and exceptions
tags:
  - Language features
  - Behaviour
  - Exceptions
  - VRChat
---

# Behaviours and exceptions

Another M# behaviour is retrieved by type, not by a string, and called as a typed method. Engine components use the same `GetComponent<T>`.

```cs title="Ex7Behaviour.cs"
using MenSharp;
using UnityEngine;
using VRC.SDKBase;
using VRC.Udon.Common.Interfaces;

public class Door : MenSharpBehaviour
{
    [UdonSynced] public bool open;

    public void Toggle()
    {
        Networking.SetOwner(Networking.LocalPlayer, gameObject);
        open = !open;
        RequestSerialization();     // Send synced fields to everyone
        Apply();
    }

    public void OnDeserialization()
    {
        Apply();
    }

    private void Apply()
    {
        transform.localRotation = Quaternion.Euler(0f, open ? 90f : 0f, 0f);
    }
}

public class Ex7Behaviour : MenSharpBehaviour
{
    public GameObject prefab;

    public void Start()
    {
        // Get another M# behaviour by type (not by a string)
        Door door = GetComponentInChildren<Door>();
        if (door != null)
        {
            door.Toggle();               // A real typed call
            Debug.Log(door.open);
        }

        // Engine components work the same way
        var body = GetComponent<Rigidbody>();
        if (body != null)
        {
            body.isKinematic = true;
        }

        SendCustomEvent("Later");
        SendCustomNetworkEvent(NetworkEventTarget.All, "Later");

        GameObject copy = Instantiate(prefab);
        Destroy(copy, 5f);

        try
        {
            Risky();
        }
        catch (System.InvalidOperationException error)
        {
            Debug.LogWarning(error.Message);   // Caught, so the behaviour survives
        }
    }

    public void Later()
    {
        Debug.Log("later");
    }

    private void Risky()
    {
        throw new System.InvalidOperationException("nope");
    }
}
```

Exceptions available in the standard library include `Exception` / `SystemException` / `InvalidOperationException` / `ArgumentException` / `ArgumentNullException` / `ArgumentOutOfRangeException` / `IndexOutOfRangeException` / `NullReferenceException` / `InvalidCastException`. `Message` / `InnerException` / `StackTrace` / `ToString()` are available.
