# Contributing to Xanthan

Thank you for wanting to help. Contributions come from educators, historians, developers, and people who are none of those, and many of the most useful involve no code at all.

## Ways to Contribute

### 🐛 Report Bugs
If something is broken, [open an issue](https://github.com/xanthan-web/xanthan-web.github.io/issues) and include:
- What you expected to happen
- What actually happened
- Steps to reproduce the issue
- Your browser and operating system

### 💡 Suggest Features
If you have an idea for a component or an improvement, [open an issue](https://github.com/xanthan-web/xanthan-web.github.io/issues) before you build it. A short conversation first can save you from building something that is already under way or that doesn't fit the project.

### 📝 Improve Documentation
Documentation fixes are among the most valuable contributions, because a guide that confused you will confuse the next person. You can:
- Fix typos or clarify instructions
- Add examples or screenshots
- Write tutorials or guides
- Improve existing explanations

### 🎨 Submit New Components or Themes
Create pull requests with:
- New layouts, themes, or reusable components
- Example usage and clear documentation
- Code that follows existing patterns for consistency

## Development Workflow

1. **Fork the repository** to your GitHub account
2. **Clone your fork** locally:
   ```bash
   git clone https://github.com/YOUR-USERNAME/xanthan-web.github.io.git
   cd xanthan-web.github.io
   ```
3. **Create a branch** for your changes:
   ```bash
   git checkout -b my-improvement
   ```
4. **Make your changes** and test them thoroughly
   - Test in GitHub Pages or locally with Jekyll/Docker
   - Verify all links work and documentation is clear
5. **Commit** with clear messages describing what and why:
   ```bash
   git commit -m "Add new carousel component with documentation"
   ```
6. **Push** to your fork:
   ```bash
   git push origin my-improvement
   ```
7. **Open a Pull Request** from your branch to `xanthan-web/xanthan-web.github.io:main`

## Pull Request Guidelines

- **One feature per PR** - Keeps reviews focused and changes easier to understand
- **Test your changes** - Verify they work in GitHub Pages and don't break existing functionality
- **Update documentation** - If you add features, document them with examples
- **Describe your changes** - Explain what you changed and why in the PR description
- **Keep it simple** - A newcomer should be able to follow what you added

## Code Style

### HTML/Liquid Templates
- Follow existing include patterns in `_includes/`
- Use descriptive parameter names
- Add comments explaining non-obvious functionality
- Keep includes focused on single responsibilities

### CSS
- Use CSS variables for colors, spacing, and fonts
- Comment complex selectors or non-obvious styles
- Follow the two-tier color system (named colors → semantic variables)
- Test responsive behavior on mobile and desktop

### Markdown
- Use clear headings and structure
- Include code blocks with syntax highlighting
- Provide working examples users can copy-paste
- Write plainly, for someone who is new to this

### Documentation
- Write for beginners - assume no prior web development knowledge
- Explain both "what" and "why"
- Include screenshots where helpful
- Test all instructions by following them yourself

## Testing Your Changes

Before submitting a PR:
1. **Build locally** with Jekyll or Docker to catch errors
2. **Check all links** to ensure nothing is broken
3. **Test responsive design** on different screen sizes
4. **Verify examples work** by copying and pasting your own code
5. **Review the diff** to ensure only intended changes are included

## How this repository is published

This part is for people maintaining Xanthan itself. A site made from a starter needs none of it.

The Xanthan website is built by `.github/workflows/deploy-pages.yml` on every push to `main`. A second workflow, `sync-templates.yml`, carries the shared files to the five starters. [TEMPLATE_SYNC.md](.github/TEMPLATE_SYNC.md) describes it.

### Google Analytics

`analytics_id:` in `_config.yml` stays blank in Git, so that nobody who copies Xanthan sends their visitors to our account. The deploy workflow fills it in from a repository secret named `GA_MEASUREMENT_ID`, using a `_config.ci.yml` that it writes for the build and never commits. Without the secret, the site is published without analytics.

To try it on your own computer, put the ID in `_config.local.yml`, which Git ignores, and build with both files:

```bash
JEKYLL_ENV=production bundle exec jekyll serve --config _config.yml,_config.local.yml
```

## Questions?

If you are unsure about something, or want to ask before you start:
- [Open an issue](https://github.com/xanthan-web/xanthan-web.github.io/issues) and ask. Questions are welcome there.
- Check existing [Issues](https://github.com/xanthan-web/xanthan-web.github.io/issues) and [Pull Requests](https://github.com/xanthan-web/xanthan-web.github.io/pulls)
- Review the [documentation](https://xanthan-web.github.io/) for context

## Code of Conduct

Be kind, respectful, and constructive. Xanthan is built for teaching and learning, and everyone here is learning something.

## License

By contributing, you agree that your contributions will be licensed under the [GPL-3.0 License](LICENSE). This ensures all improvements to Xanthan remain open and free for everyone.

---

Thank you for helping. A fixed typo counts.
