# Common Errors and Fixes

Quick lookup for errors when building custom DX components.

## Publishing Errors

| Error | Cause | Fix |
|-------|-------|-----|
| `401 Unauthorized` | Wrong OAuth credentials | Verify oauth2ClientID and oauth2ClientSecret in sdk-config.json |
| `403 Forbidden` | Missing ruleset in application | Add your ruleset to the application |
| `404 Not Found` | Wrong server URL | Check `serverConfig.serverUrl` in sdk-config.json |
| `500 Internal Server Error` | Pega server issue | Check Pega logs in Dev Studio |
| `Component key too long` | Name exceeds limit | Shorten organization/library names |
| `Rule already exists` | Publishing duplicate | Increment version or delete existing rule |

## Storybook Errors

| Error | Cause | Fix |
|-------|-------|-----|
| Blank page | Missing dependencies | Run `npm install` |
| Blank page | Wrong import path | Check component import in stories |
| Port in use | Another process on 6006 | Run `npm run startStorybook -- --port 6007` |
| Module not found | Missing npm package | Check package.json, run npm install |
| Type error | Wrong TypeScript types | Update types from @pega/pcore-pconnect-typedefs |

## Component Not Appearing in App Studio

| Check | How to Fix |
|-------|------------|
| OAuth worked | Run `npm run upload` again, check for 401 |
| Ruleset version | Ensure your component's ruleset is in the application |
| Component name | Check key matches what you see in App Studio |
| Cache | Clear browser cache and reload |
| Version | Try publishing a new version |

## Runtime Errors in Browser

| Error | Meaning | Fix |
|-------|---------|-----|
| `getValue of undefined` | PConnect not ready | Check component is inside Constellation context |
| `Cannot read property of undefined` | Missing prop | Verify `getPConnect` is passed correctly |
| `setValue is not a function` | Wrong PConnect | Use the passed `getPConnect`, not imported one |
| `isEditable is not a function` | Optional method | Add optional chaining: `pConnect.isEditable?.()` |

## DXCB CLI Errors

| Error | Fix |
|-------|-----|
| `npm run create` not found | Run from SDK root directory |
| Interactive prompts stuck | Press Ctrl+C and restart |
| Component name invalid | Use only letters/numbers, start with uppercase |

## npm Errors

| Error | Fix |
|-------|-----|
| `EACCES permission denied` | Fix npm permissions or use nvm |
| `ECONNREFUSED` | Check internet connection |
| `ENOTFOUND` | Verify package name in npm |
| `peer dependency warning` | Usually safe to ignore |

## OAuth Debugging Steps

1. Open Pega Dev Studio
2. Go to Records → Security → OAuth Client
3. Find your client (matches sdk-config.json name)
4. Verify:
   - Client ID matches exactly
   - Client Secret matches exactly
   - Redirect URI is `http://localhost:3000/auth/callback`
5. Test by running `npm run upload`

## Quick Debug Commands

```bash
# Check Node.js and npm
node -v
npm -v

# Check SDK setup
npm run create -- --help

# Test OAuth
npm run upload -- --debug

# Clear and reinstall
rm -rf node_modules
npm install
```

## Still Stuck?

1. Copy the exact error message
2. Check Pega logs (Dev Studio → Logs)
3. Check browser console (F12 → Console)
4. See [Troubleshooting Guide](https://docs.pega.com/bundle/constellation-dx-components/page/constellation-dx-components/custom-components/troubleshooting-component-builder.html) for help.
