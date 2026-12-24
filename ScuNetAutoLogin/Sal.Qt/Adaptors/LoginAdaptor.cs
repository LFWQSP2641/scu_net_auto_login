using Qt.Quick;
using Sal.GUI.Models;
using Sal.GUI.Resx;
using Sal.GUI.ViewModels;
using Sal.Qt.Common;

namespace Sal.Qt.Adaptors;

[QmlElement(Name = "LoginAdaptor", Singleton = true)]
public class LoginAdaptor : LoginViewModel
{
    public string UsernameLabel => ResUI.LbUsername;
    public string PasswordLabel => ResUI.LbPassword;
    public string ServiceLabel => ResUI.LbService;
    public string LoginLabel => ResUI.LbLogin;
    public string HotspotLabel => ResUI.LbEnableHotspot;
    public string ConnectWifiLabel => ResUI.LbConnectWifi;
    public string MessageLabel => ResUI.LbMessage;
    public string SuccessMessage => ResUI.MsgLoginSuccess;
    public ServiceOption[] ServiceChoices => LoginViewModel.ServiceOptions.ToArray();

    public QtCommand LoginQtC => field ??= new QtCommand(LoginCommand);
    public QtCommand OpenHotspotQtC => field ??= new QtCommand(OpenHotspotCommand);
    public QtCommand ConnectSCUNETWifiQtC => field ??= new QtCommand(ConnectSCUNETWifiCommand);
}
