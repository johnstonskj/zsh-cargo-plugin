# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: cargo
# @brief: Setup for the `cargo` package manager.
# @repository: https://github.com/johnstonskj/zsh-cargo-plugin
# @version: 0.1.1
# @license: MIT AND Apache-2.0
#
# @description
#
# Ensures the `CARGO_HOME` environment variable contains the directory of th
# user-local Cargo installation. Additionally, adds rustup and cargo `bin`
# directories to `PATH`.
#
# ### Variables
#
# * **CARGO_HOME**; Should contain the directory of the user-local Cargo
#   installation.
#

typeset -g CARGO_HOME

############################################################################
# @section Public
# @description Useful Cargo functions.
#

function cargo_all_installed {
    builtin emulate -L zsh

    local list=$(cargo install --list |grep -E "^[^ ]" | cut -d ' ' -f 1 | tr '\n' ':')
    printf '%s' ":${list}:"
}
zplugins_remember_fn cargo cargo_all_installed

function cargo_crate_exists {
    builtin emulate -L zsh

    [[ ":$(cargo_all_installed):" == *":${1}:"* ]]
}
zplugins_remember_fn cargo cargo_crate_exists

############################################################################
# @section Lifecycle
# @description Plugin lifecycle functions.
#

cargo_plugin_init() {
    builtin emulate -L zsh

    zplugins_envvar_save cargo CARGO_HOME
    CARGO_HOME="${CARGO_HOME:-${HOME}/.cargo}"

    zplugins_add_to_path cargo "$(brew --prefix rustup)/bin"
    zplugins_add_to_path cargo "${CARGO_HOME}/bin"
}

# @internal
cargo_plugin_unload() {
    emulate -L zsh

    zplugins_envvar_restore cargo CARGO_HOME
}
