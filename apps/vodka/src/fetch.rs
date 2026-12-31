//! `vodka fetch` and `vodka unzip` (`vodka_net`): kept for scripts and older launchers; the
//! launcher (`VODKA Launcher.exe`) uses `vodka_net` itself.

use std::path::Path;

use anyhow::{Context, Result};

/// `vodka fetch`.
pub fn run(url: &str, out: Option<&Path>, location: bool, size: bool) -> Result<()> {
    if location {
        println!("{}", vodka_net::location(url)?);
        return Ok(());
    }
    if size {
        println!("{}", vodka_net::size(url)?);
        return Ok(());
    }
    vodka_net::download(url, out.context("a file to write the download to")?, |_, _| {})
}

/// `vodka unzip`.
pub fn unzip(archive: &Path, dir: &Path, members: &[String]) -> Result<()> {
    vodka_net::unzip(archive, dir, members)
}
