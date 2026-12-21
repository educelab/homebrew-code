# Educelab Code

## How do I install these formulae?

`brew install educelab/code/<formula>`

Or `brew tap educelab/code` and then `brew install <formula>`.

## Updating formulae

### Automatic (scheduled)

`bump.yml` runs daily and opens a PR for any outdated formula.

### Manual

To bump a formula outside the schedule, trigger the **Bump formulae**
workflow from the Actions tab (optionally specifying one or more formula
names).

### Publishing bottles

Once a PR's `brew test-bot` CI is green, a maintainer runs the
**brew pr-pull** workflow (`publish.yml`) to publish its bottles and merge it:

```sh
gh workflow run publish.yml -f pull_request=<number> -f head_sha=<sha>
```

or use **Run workflow** on the Actions tab. `head_sha` is optional; when
given, the run fails if the PR has new commits since you reviewed it.
The workflow is started by hand so every publish follows maintainer review.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
