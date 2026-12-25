if not contains "$HOME/.laravel/bin" $PATH
    # Prepending path in case a system-installed binary needs to be overridden
    set -x PATH "$HOME/.laravel/bin" $PATH
end
