using System.Runtime.InteropServices;
using Qt.Quick;

namespace Sal.Qt;

public partial class Program
{
    [LibraryImport("ucrtbase.dll", StringMarshalling = StringMarshalling.Utf8)]
    private static partial int _putenv_s(string name, string value);

    [LibraryImport("libc", EntryPoint = "setenv", StringMarshalling = StringMarshalling.Utf8)]
    private static partial int setenv(string name, string value, int overwrite);

    internal static void Main(string[] args)
    {
#if DEBUG
        // Ensure Qt always writes QML/runtime warnings and errors to stderr in VS F5 Debug builds
        SetEnvironmentVariable("QT_ASSUME_STDERR_HAS_CONSOLE", "1");
        SetEnvironmentVariable("QT_FORCE_STDERR_LOGGING", "1");
#endif
        SetEnvironmentVariable("QT_QUICK_CONTROLS_STYLE", "Material");
        Qml.LoadFromModule("QML", "Main");
        Qml.WaitForExit();
    }

    private static void SetEnvironmentVariable(string name, string value)
    {
        if (OperatingSystem.IsWindows())
        {
            _ = _putenv_s(name, value);
        }
        else
        {
            _ = setenv(name, value, 1);
        }
    }
}
