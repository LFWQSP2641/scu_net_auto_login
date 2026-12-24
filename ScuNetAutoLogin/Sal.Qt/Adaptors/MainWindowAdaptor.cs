using CommunityToolkit.Mvvm.ComponentModel;
using Qt.Quick;

namespace Sal.Qt.Adaptors;

[QmlElement(Name = "MainWindowAdaptor", Singleton = true)]
public partial class MainWindowAdaptor : ObservableObject
{
    [ObservableProperty]
    public partial string CurrentPage { get; set; } = "login";
}
