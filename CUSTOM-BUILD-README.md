# Custom RustDesk Build

This branch contains a custom build of RustDesk with pre-configured server settings.

## Configuration

- **ID Server:** 10.217.64.214:21116
- **Relay Server:** 10.217.64.214:21117
- **App Name:** FreeLantz
- **Key:** ...

## Building

GitHub Actions will automatically build when you push to this branch.

### Manually trigger build:
1. Go to: https://github.com/nate-dash/rustdesk/actions
2. Select "Flutter Build" or "CI" workflow
3. Click "Run workflow"
4. Select branch: custom-config
5. Click "Run workflow"

### Download builds:
After build completes (~30 minutes):
1. Go to workflow run
2. Scroll to "Artifacts"
3. Download executables

## Updating

To sync with upstream RustDesk updates:

```bash
git fetch upstream
git merge upstream/master
./inject-config.sh  # Re-apply custom config
git commit -am "chore: sync with upstream and reapply config"
git push origin custom-config
```

## Generated
Generated on: Sat Nov  1 14:23:30 EDT 2025
