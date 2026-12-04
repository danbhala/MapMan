# MapMan on Xbox

Two routes, one usable today.

## 1. The web version in Edge on the console (works now)

The web build (`docs/web.md`, hosted on Vercel from `web-master`) runs in
Microsoft Edge on Xbox Series X|S. Edge passes the controller to the page
through the browser Gamepad API, which Godot reads as a joypad:

| Controller | In play | On a sheet |
| --- | --- | --- |
| Left stick | Steer. A gentle push walks, a full push runs (`TiltInput.pad_tilt()`, scaled like the touch stick) | Move between buttons |
| D-pad | Steer at full speed, like the arrow keys | Move between buttons |
| A | Shake free of a sticky tile | Press the highlighted button, or continue |
| B | Pause (like Android's back) | Step back one sheet (`main.gd` `go_back()`), never closes the game from the main menu |
| Menu (≡) | Pause | |

The tutorial names the controller's buttons (`description_pad` in
`data/tutorial.json`) whenever a controller is connected. A browser only
reports a controller once one of its buttons has been pressed, which the
title screen's "tap to start" takes care of.

Things only the console can tell us: whether Edge on Xbox hands every button
to the page (older Edge builds kept some for the browser), and how it runs at
the TV's resolution.

## 2. A real Xbox build (needs ID@Xbox)

Since December 2026 a retail Xbox can be switched into a dev kit, but only
for members of ID@Xbox, Microsoft's programme for independent developers.
Applying is free; Partner Center may charge a small one-time fee.
Console builds use the Microsoft GDK on a Windows PC, and Godot's console
export templates are not public (console SDKs are under NDA), so a native
build means getting them through ID@Xbox or a porting partner. Microsoft's
public "XBOX Godot Sample" only targets Xbox on PC (the Windows Xbox app),
not the console.
