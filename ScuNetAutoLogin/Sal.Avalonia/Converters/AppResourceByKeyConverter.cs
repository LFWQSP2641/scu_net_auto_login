using System;
using System.Collections.Generic;
using System.Globalization;
using Avalonia;
using Avalonia.Data.Converters;
using Avalonia.Styling;

namespace Sal.Avalonia.Converters;

public sealed class AppResourceByKeyConverter : IMultiValueConverter
{
    public static AppResourceByKeyConverter Instance { get; } = new();

    public object? Convert(IList<object?> values, Type targetType, object? parameter, CultureInfo culture)
    {
        if (values.Count == 0 || values[0] is not string key || string.IsNullOrEmpty(key))
        {
            return AvaloniaProperty.UnsetValue;
        }

        var app = Application.Current;
        if (app is null)
        {
            return AvaloniaProperty.UnsetValue;
        }

        var theme = values.Count > 1 && values[1] is ThemeVariant tv
            ? tv
            : app.ActualThemeVariant;

        if (app.TryGetResource(key, theme, out var value))
        {
            return value;
        }

        return AvaloniaProperty.UnsetValue;
    }
}
