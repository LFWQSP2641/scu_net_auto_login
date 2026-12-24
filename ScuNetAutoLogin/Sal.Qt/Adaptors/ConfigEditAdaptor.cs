using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Qt.Quick;
using Sal.GUI.Models;
using Sal.GUI.Resx;
using Sal.GUI.ViewModels;
using Sal.Qt.Common;

namespace Sal.Qt.Adaptors;

[QmlElement(Name = "ConfigEditAdaptor", Singleton = true)]
public partial class ConfigEditAdaptor : ConfigEditViewModel
{
    [ObservableProperty]
    public partial string SaveError { get; set; } = string.Empty;

    public string RemarkLabel => ResUI.LbRemark;
    public string UsernameLabel => ResUI.LbUsername;
    public string PasswordLabel => ResUI.LbPassword;
    public string ServiceLabel => ResUI.LbService;
    public string InitialDelayLabel => ResUI.LbInitialDelayMs;
    public string RetryCountLabel => ResUI.LbRetryCount;
    public string RetryDelayLabel => ResUI.LbRetryDelayMs;
    public string HotspotLabel => ResUI.LbEnableHotspot;
    public string ConnectWifiLabel => ResUI.LbConnectWifi;
    public string AddStartupLabel => ResUI.LbAddStartup;
    public string RemoveStartupLabel => ResUI.LbRemoveStartup;
    public ServiceOption[] ServiceChoices => ConfigEditViewModel.ServiceOptions.ToArray();

    public QtCommand AddWindowsStartupQtC => field ??= new QtCommand(AddWindowsStartupCommand);
    public QtCommand RemoveWindowsStartupQtC => field ??= new QtCommand(RemoveWindowsStartupCommand);
    public QtCommand SaveAndCloseQtC => field ??= new QtCommand(SaveAndCloseCommand);

    [RelayCommand]
    private async Task SaveAndCloseAsync()
    {
        SaveError = string.Empty;
        try
        {
            await SaveNowAsync();
        }
        catch (Exception ex)
        {
            SaveError = ex.Message;
        }
    }
}
