# Git Commit Messages

Based on <https://cbea.ms/git-commit/>.

- If `git log` shows Conventional Commits, write `type(scope): subject` with a
  lowercase subject. Otherwise capitalize the first word of the subject.
- Write the subject in the imperative mood. It must complete the sentence "If
  applied, this commit will …".
- Keep the subject to about 50 characters (72 at most) with no trailing period.
- Separate the subject from the body with a blank line, and wrap the body at 72
  characters.
- Use the body to explain what changed and why, not how: the problem, why this
  approach, and any side effects. Omit the body for trivial changes.
- Make one logical change per commit. Put issue references in a trailer, such as
  `Resolves: #123`.
