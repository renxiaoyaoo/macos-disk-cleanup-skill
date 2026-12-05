# Repository guide

- The root `SKILL.md` is the independently installable skill.
- Preserve vendor-neutral instructions. Keep machine-specific data and logs outside this repository.
- Run `ruby scripts/validate-skills.rb` and `git diff --check` before publishing or proposing changes. Validation is structural and does not perform maintenance on the host.
