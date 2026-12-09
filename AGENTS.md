# Skill commits

Enable the repository's pre-commit hook in each new clone with `git config --local core.hooksPath .githooks`. If another hook path is already configured, chain this repository's hook from the existing pre-commit hook.

Commit with the hook enabled. It runs `unvibe` for each changed skill that has evaluations. If the hook fails, resolve the failure before committing.
