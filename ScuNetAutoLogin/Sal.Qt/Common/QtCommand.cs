using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using System.Windows.Input;

namespace Sal.Qt.Common;

public sealed class QtCommand : ObservableObject
{
    private readonly ICommand _inner;
    private readonly IAsyncRelayCommand? _async;

    public QtCommand(ICommand inner)
    {
        _inner = inner;
        _inner.CanExecuteChanged += (_, _) => OnPropertyChanged(nameof(CanRun));

        if (_inner is IAsyncRelayCommand asyncCommand)
        {
            _async = asyncCommand;
            asyncCommand.PropertyChanged += (_, e) => OnPropertyChanged(e.PropertyName);
        }
    }

    public bool CanRun => _inner.CanExecute(null);
    public bool IsRunning => _async?.IsRunning ?? false;
    public bool CanBeCanceled => _async?.CanBeCanceled ?? false;
    public bool IsCancellationRequested => _async?.IsCancellationRequested ?? false;

    public bool CanExecute() => _inner.CanExecute(null);
    public bool CanExecute(object? parameter) => _inner.CanExecute(parameter);
    public void Execute() => _inner.Execute(null);
    public void Execute(object? parameter) => _inner.Execute(parameter);
    public void Cancel() => _async?.Cancel();
}
