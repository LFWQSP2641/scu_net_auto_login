using Qt.Quick;
using Sal.GUI.Models;
using Sal.GUI.ViewModels;
using Sal.Qt.Common;

namespace Sal.Qt.Adaptors;

[QmlElement(Name = "LoginAdaptor", Singleton = true)]
public class LoginAdaptor : LoginViewModel
{
    public ServiceOption[] ServiceChoices => LoginViewModel.ServiceOptions.ToArray();

    public QtCommand LoginQtC => field ??= new QtCommand(LoginCommand);
    public QtCommand OpenHotspotQtC => field ??= new QtCommand(OpenHotspotCommand);
    public QtCommand ConnectSCUNETWifiQtC => field ??= new QtCommand(ConnectSCUNETWifiCommand);
}
