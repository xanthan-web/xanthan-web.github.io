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

### The components

`scripts/check-includes.rb` reads every component and every page that uses one. It looks for:

- a page or a guide that passes a setting the component ignores, or names a component that does not exist
- a setting missing from the comment block at the top of its component, or listed there and never read
- a component that no guide mentions
- a picture description that a quotation mark could cut short
- a "missing picture" warning that can never appear

`.github/workflows/check-includes.yml` runs it on every pull request, where a problem fails the check. From the **Run workflow** button in the Actions tab, it also looks at the five starters: whether their own pages use the components correctly, and whether their shared files still match these. If anything needs attention it opens an issue. It changes nothing.

It needs only Ruby, so run it before you push:

```bash
ruby scripts/check-includes.rb
```

It cannot tell whether two components overlap, or whether an explanation is clear. Those are for the monthly review: on the 1st of each month an AI assistant runs this script on Xanthan and the starters, reads the guides against the code, and posts what it finds as an issue called "Monthly review". It changes nothing, and whether to act on it is up to you.

### Releasing a version

Every change adds a line to **Unreleased** in `CHANGELOG.md`, in the same pull request. When enough has gathered to be worth telling people about:

1. Choose the number. A new feature raises the second one (2.0 to 2.1). A change that people have to act on when they bring a new version into their site raises the first.
2. In `CHANGELOG.md`, move the Unreleased entries under a heading with the version and the date, and add its comparison link at the end of the file.
3. In `_data/releases.yml`, add the version with three to five highlights, written for someone who uses Xanthan rather than someone who maintains it. The What's New page prints them.
4. In `_data/xanthan.yml`, change `version`. Every starter receives it.
5. Once that is merged, create a release on GitHub with a tag such as `v2.1.0`.

### The pictures of GitHub

The step-by-step guides show close-ups of GitHub's own screens, and GitHub changes its screens without telling us. `.github/workflows/check-github-pictures.yml` runs on the 2nd of each month and asks two things: whether GitHub's help pages still use the wording they used when the pictures were taken, and whether a semester is starting and nobody has compared the pictures by eye. If either needs attention, it opens an issue with a list. Otherwise it does nothing.

It cannot look at the screens themselves, because most of them need someone to be signed in.

All of this happens on GitHub, and nothing has to be installed or run by hand. To check at another time, open the **Actions** tab, choose **Check GitHub Pictures**, and click **Run workflow**. Tick the box there to get an issue with the full checklist. The report appears on the page for that run, and in the issue if there is one. The script also runs on a laptop: `ruby scripts/check-github-pictures.rb`, with `--all` for the checklist.

Every picture is listed in `.github/github-pictures.yml`, with how to reach its screen. Add new ones there. To replace one, save it under the same name, at twice the size it is shown, with account names and profile pictures hidden. After a look by eye, change the `reviewed:` date in that file.

GitHub switches off scheduled jobs in a repository that has had no activity for 60 days. The **Actions** tab has a button to turn the job back on.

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
