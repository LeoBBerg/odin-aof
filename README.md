# Debugging

To debug in VS Code, install the Microsoft C/C++ extension and GNU GDB, with
`gdb` available on `PATH`. Open the project folder, set a breakpoint, and start
the **Debug** launch configuration with **F5**. VS Code runs the **Build** task
first; it compiles the project with Odin's `-debug` flag and writes
`build/debug.exe`.
