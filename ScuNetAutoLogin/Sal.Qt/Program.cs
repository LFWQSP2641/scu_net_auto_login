using System.Runtime.InteropServices;
using Qt.Quick;

namespace Sal.Qt;

public partial class Program
{
    [LibraryImport("ucrtbase.dll", StringMarshalling = StringMarshalling.Utf8)]
    private static partial int _putenv_s(string name, string value);

    internal static void Main(string[] args)
    {
#if DEBUG
        // Ensure Qt always writes QML/runtime warnings and errors to stderr in VS F5 Debug builds
        _ = _putenv_s("QT_ASSUME_STDERR_HAS_CONSOLE", "1");
        _ = _putenv_s("QT_FORCE_STDERR_LOGGING", "1");
#endif
        _ = _putenv_s("QT_QUICK_CONTROLS_STYLE", "Material");
        Qml.LoadFromModule("QML", "Main");
        Qml.WaitForExit();
    }
}
