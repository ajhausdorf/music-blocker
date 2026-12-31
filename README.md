# MusicBlocker

A tiny macOS menu bar app that closes Apple Music whenever something launches it,
such as an accidental play press on AirPods.

- One Swift file, no dependencies, no network access.
- Click **♪** in the menu bar to allow Music again or to quit. Blocking is back on at the next start.
- If Music is already open when the app starts, it is left alone.

## Use

    ./install.sh     # build from source, install to ~/Applications, start at login
    ./uninstall.sh   # remove everything

Needs Apple's Command Line Tools. Nothing prebuilt is distributed: read `main.swift`, then build it.

## Credit

Written from scratch, using [noTunes](https://github.com/tombonez/noTunes) (MIT) as a reference for the approach.
