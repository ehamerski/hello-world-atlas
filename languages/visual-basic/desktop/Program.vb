' Program.vb - Visual Basic (VB.NET) desktop: open a window that shows "Hello, World!".
'
' Build and run it with ./build.sh and ./run.sh, which explain each step.
' The window is drawn by Avalonia, a cross-platform UI toolkit for .NET installed
' from NuGet (see hello-desktop-vb.vbproj). Avalonia's documentation shows C# and
' F#; it does not name Visual Basic, so this folder works but is not an officially
' documented Avalonia language (see README.md). Windows Forms, the usual
' Visual Basic desktop toolkit, runs only on Windows.
'
' Like ../../csharp/desktop, the window is built in code, not in XAML.

Imports Avalonia
Imports Avalonia.Controls
Imports Avalonia.Controls.ApplicationLifetimes
Imports Avalonia.Layout
Imports Avalonia.Themes.Fluent
Imports Avalonia.Threading

Module Program

    ' <STAThread> is an attribute (VB.NET writes it in angle brackets): it asks
    ' for a "single-threaded apartment", which Windows UI code needs.
    <STAThread>
    Sub Main(args As String())
        ' Configure(Of App)() says which Application class to create; "Of App"
        ' is VB.NET's generic type argument (C# writes <App>).
        ' UsePlatformDetect() picks the backend for this OS (Cocoa on macOS,
        ' Win32 on Windows, X11 on Linux).
        ' StartWithClassicDesktopLifetime runs the event loop until the last
        ' window is closed. The "_" at the end of a line continues the statement.
        AppBuilder.Configure(Of App)() _
            .UsePlatformDetect() _
            .StartWithClassicDesktopLifetime(args)
    End Sub

End Module

' "Inherits Application" is VB.NET's "extends".
Public Class App
    Inherits Application

    ' "Overrides" replaces a method of the base class (C# writes "override").
    Public Overrides Sub Initialize()
        ' A theme gives every control its look. Without one, nothing is drawn.
        Styles.Add(New FluentTheme())
    End Sub

    Public Overrides Sub OnFrameworkInitializationCompleted()
        ' TryCast gives Nothing (VB.NET's null) if the type does not match.
        Dim desktop = TryCast(ApplicationLifetime, IClassicDesktopStyleApplicationLifetime)
        If desktop IsNot Nothing Then
            ' "With { ... }" after New sets properties as the object is created.
            ' Content is what the window shows: here a TextBlock, a control
            ' that displays text.
            Dim label As New TextBlock With {
                .Text = "Hello, World!",
                .HorizontalAlignment = HorizontalAlignment.Center,
                .VerticalAlignment = VerticalAlignment.Center
            }
            Dim window As New Window With {
                .Title = "Hello, World!",
                .Width = 320,
                .Height = 160,
                .Content = label
            }
            desktop.MainWindow = window

            ' Self-check used by ./run.sh --verify (and scripts/verify-all.sh):
            ' with TF_VERIFY=1, print the text once the window is shown and close
            ' it after 2 seconds. A student running ./run.sh never sees this.
            If Environment.GetEnvironmentVariable("TF_VERIFY") = "1" Then
                ' AddHandler subscribes a method to an event: Opened fires when
                ' the window is on screen.
                AddHandler window.Opened,
                    Sub(sender, e)
                        ' Read the text back from the label, so this prints what is displayed.
                        Console.WriteLine(label.Text)
                        ' RunOnce calls the action one time after the delay, on the
                        ' UI thread, where windows may be touched.
                        DispatcherTimer.RunOnce(AddressOf window.Close, TimeSpan.FromSeconds(2))
                    End Sub
            End If
        End If

        MyBase.OnFrameworkInitializationCompleted()
    End Sub

End Class
