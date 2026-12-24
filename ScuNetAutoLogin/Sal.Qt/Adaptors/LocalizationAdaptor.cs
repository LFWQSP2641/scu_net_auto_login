using Qt.Quick;
using Sal.GUI.Resx;

namespace Sal.Qt.Adaptors;

[QmlElement(Name = "LocalizationAdaptor", Singleton = true)]
public class LocalizationAdaptor
{
    public string GetString(string key)
    {
        return ResUI.ResourceManager.GetString(key) ?? key;
    }
}
