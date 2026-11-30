Ideas for improvements
- let's get rid of all the historical cruft in the documentation (README.md, AGENTS.md) and the
  comments in the files. i don't want to get rid of reasons and rationale, but there seems to be a
  lot of comments that are really about the choices made during migration, which does not need to be
  tightly coupled. i'd rather have that detail tucked away in separate docs (currently in runbooks)
  that provide the historical record and a clear statement of when the work was completed.
  - related: does this historical record really belong in runbooks?
  - related: how do we organize the documentation so that the most common recipes are easy to find?
    for example, how should i add a new homebrew package? how should i upgrade a package, or all
    packages? maybe an index of my custom scripts and functions.
- re-evaluate the decision to make Homebrew tap trust an explicit user action outside of the
  automatic application of these dotfiles. how much simpler can this system be if we just encode
  tap trust instead of having to plan around it (e.g. two chezmoi apply actions for a new mac).

- [DONE] write me a script that can help identify homebrew packages that are installed, but i don't
  explicitly depend on directly (or transitively) through the packages in by Brewfiles.
  - is `brew bundle dump` useful? it will likely dump `trusted`.

- show i give up on `fnm` and `rustup` and just use Bundle extensions?

- bring the changes in `window-management` and `sizeup` forward. LM Studio is gone and the other
  experimental packages are already added to the iris Brewfile.

- should i be setting the $XDG_CONFIG_HOME env var to ~/.config? if yes, then homebrew will start to
  find the base Brewfile as the global Brewfile. if i don't want that behavior then i'd have to find
  another way around it (such as the $HOMEBREW_BUNDLE_FILE_GLOBAL) variable. right now, the
  `brew bundle` commands are kind of neutered. they would need a `--file=` param.

- annotate Brewfiles with the short description of each package (and preserve my grouping)
