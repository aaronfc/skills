# Skill evaluations

Enable the repository's pre-push hook in each new clone with `git config --local core.hooksPath .githooks`. If another hook path is already configured, chain this repository's hook from the existing pre-push hook.

Push with the hook enabled. It runs `unvibe` on changed skills with evaluations at each outgoing branch tip. Resolve any failure before pushing again.
