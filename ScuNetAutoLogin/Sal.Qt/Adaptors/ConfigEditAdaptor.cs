using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using Qt.Quick;
using Sal.GUI.Models;
using Sal.GUI.ViewModels;
using Sal.Qt.Common;

namespace Sal.Qt.Adaptors;

[QmlElement(Name = "ConfigEditAdaptor", Singleton = true)]
public partial class ConfigEditAdaptor : ConfigEditViewModel
{
    [ObservableProperty]
    public partial string SaveError { get; set; } = string.Empty;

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
