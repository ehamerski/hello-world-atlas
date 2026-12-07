// Program.fs - F# web: an ASP.NET Core server that answers GET / with
// <p>Hello, World!</p>
//
// Build and run it with ./build.sh and ./run.sh, which explain each step.
// The server sends the finished HTML itself; there is no separate front end.

open System
open Microsoft.AspNetCore.Builder
open Microsoft.AspNetCore.Http

// EntryPoint marks the function the runtime calls first. It takes the
// command-line arguments and returns the exit code.
[<EntryPoint>]
let main args =
    // The builder collects settings and services (logging, configuration,
    // the Kestrel web server) before the app is created.
    let builder = WebApplication.CreateBuilder(args)
    let app = builder.Build()

    // MapGet connects the path "/" (HTTP GET only) to a handler. ASP.NET Core
    // expects a delegate, so the F# lambda is wrapped in Func<IResult>.
    // Results.Content sends the text with the given Content-Type; a plain
    // string would be sent as text/plain and the browser would show the tags.
    // MapGet returns a builder object; "|> ignore" discards it.
    app.MapGet("/", Func<IResult>(fun () -> Results.Content("<p>Hello, World!</p>", "text/html")))
    |> ignore

    // The port comes from PORT (default 8080); ./run.sh sets it.
    let port =
        match Environment.GetEnvironmentVariable "PORT" with
        | null | "" -> "8080"
        | p -> p

    // Run starts Kestrel and blocks until Ctrl+C. 127.0.0.1 means this
    // computer only: nobody else on the network can connect.
    app.Run($"http://127.0.0.1:{port}")
    0
