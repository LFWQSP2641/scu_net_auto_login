using CommunityToolkit.Mvvm.ComponentModel;
using Qt.Quick;
using Sal.GUI.Resx;

namespace Sal.Qt.Adaptors;

[QmlElement(Name = "MainWindowAdaptor", Singleton = true)]
public partial class MainWindowAdaptor : ObservableObject
{
    public string LoginTitle => ResUI.NavLogin;
    public string ConfigTitle => ResUI.NavConfig;

    [ObservableProperty]
    public partial string CurrentPage { get; set; } = "login";
}
