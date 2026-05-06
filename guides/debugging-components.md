# Debugging Custom DX Components

Quick fixes for problems when building custom DX components. See [Troubleshooting Guide](https://docs.pega.com/bundle/constellation-dx-components/page/constellation-dx-components/custom-components/troubleshooting-component-builder.html) for the official guide.

## First: Find Where the Problem Is

Before fixing, figure out where the problem lives.

| Check Here | When |
|------------|------|
| Browser Console (F12) | Component loads but has errors |
| Network Tab | DX API calls failing |
| Pega Dev Studio Logs | Server-side errors |
| Storybook | Component renders wrong or not at all |

## Browser DevTools Quick Reference

### Console Errors

| Error | Meaning | Fix |
|-------|---------|-----|
| `Module not found` | Missing import | Check your component imports |
| `getValue of undefined` | PConnect not available | Component outside Constellation context |
| `Invalid token` | Auth failed | Check OAuth settings |

### Network Tab

Filter by `Fetch/XHR` to see `/api/` calls.
- Status 200 = success
- Status 400/401/500 = problem

## Common Problems and Fixes

| Problem | Symptom | Solution |
|---------|---------|----------|
| **Not in App Studio** | Published but can't find it | 1. Check OAuth in sdk-config.json 2. Verify ruleset version is in your application 3. Shorten component name if too long |
| **Shows Wrong Data** | Component loads but values wrong | `pConnect.getPropertyName()` to verify binding. `pConnect.getValue(propName)` to read. |
| **setValue Does Not Work** | Value stays same after setValue | `pConnect.setValue('.MyField', 'New Value')` then `pConnect.getActions().refreshSection('MySection')` |
| **Shows Blank** | Component renders but nothing appears | Check: `pConnect.isEditable()`, `pConnect.isVisible()`, `pConnect.isBoundToState()` |
| **Storybook Blank** | White page in Storybook | Run `npm install` then `npm run startStorybook`. Check imports. |
| **OAuth Fails** | Upload fails with 401 | Verify oauth2ClientID and oauth2ClientSecret in sdk-config.json match Pega OAuth client exactly |
| **Publish Works But Fails** | Appears but doesn't work | 1. Clear browser cache 2. Check console 3. Verify component key in config.json matches App Studio |

## Server-Side Issues (Dev Studio)

Check Pega logs for these errors:

| Error | What It Means | What To Do |
|-------|---------------|------------|
| Rule resolution fails | Cannot find component | Check ruleset version is in your application |
| Data transform errors | Data mapping wrong | Review property mappings |
| Auth errors | OAuth/session problem | Re-verify OAuth client settings |

## Debug Checklist

Copy this checklist and run through it when something breaks:

```
[ ] Check browser console for errors
[ ] Check Network tab for failed requests
[ ] Verify component is in correct ruleset
[ ] Confirm ruleset is in your application
[ ] Check component key matches config.json
[ ] Make sure PCore is available before using it
[ ] Use console.log to print property paths
[ ] Clear cache and reload
```

## PCore and PConnect Debug Reference

```typescript
// Get the property name this field is bound to
pConnect.getPropertyName()

// Read the current value
pConnect.getValue(propName)

// Write a new value
pConnect.setValue(propName, value)

// Get field metadata (label, type, required)
pConnect.getMetadata()

// Check if editable/visible
pConnect.isEditable()
pConnect.isVisible()

// Refresh a section after changes
pConnect.getActions().refreshSection('sectionName')

// Wait for PCore to be ready
PCore.onPCoreReady(() => {
  // Your code here
})
```

## Storybook Debugging

### Mock PConnect for Testing

```typescript
const getMockPConnect = () => ({
  getPropertyName: () => 'TestProperty',
  getValue: (propName) => 'Mock Value',
  setValue: (propName, value) => {},
  subscribe: (propName, callback) => () => {},
  isEditable: () => true,
  isVisible: () => true,
  getMetadata: () => ({ 
    label: 'Test', 
    type: 'TextInput', 
    required: false 
  })
});
```

Use in your story:

```typescript
const Template = (args) => (
  <MyField {...args} getPConnect={getMockPConnect} />
);
```

### Storybook Doesn't Start

**Problem:** Port 6006 in use

```bash
npm run startStorybook -- --port 6007
```

### Components Not Appearing

Check:
- File named `index.stories.tsx`
- Path in `.storybook/main.js` patterns
- File is in correct location

### Styles Not Loading

- Import styles in story file
- Check `main.js` has proper loaders
- Verify CSS module naming

## OAuth Debugging

OAuth fails are the most common publishing problem.

### Verify OAuth Setup

1. Open Pega Dev Studio
2. Search for OAuth client (same name as your sdk-config)
3. Verify Client ID and Secret match exactly
4. Check redirect URI is `http://localhost:3000/auth/callback`

### Test Authentication

```bash
npm run upload -- --debug
```

Shows detailed auth flow.

## Character Limit Issues

DXCB limits component key length. If publishing fails:

1. Shorten organization name in `package.json`
2. Shorten library name in `sdk-config.json`
3. Keep component name reasonable

The limit varies by Pega version. If stuck, shorten everything and try again.

## Getting More Help

If this guide doesn't fix your problem:

1. Check the browser console for the exact error
2. Search Pega docs for the error message
3. Drop a comment on the original LinkedIn article

## Quick Reference: Common Errors

- [Troubleshooting Guide](https://docs.pega.com/bundle/constellation-dx-components/page/constellation-dx-components/custom-components/troubleshooting-component-builder.html) — Error fixes

## Related

- [Creating Components](https://docs.pega.com/bundle/platform/page/platform/user-experience/creating-custom-dx-components-con.html) — How to create
- [PConnect API](https://docs.pega.com/bundle/pcore-pconnect/page/pcore-pconnect-public-apis/api/using-pcore-pconnect-public-apis.html) — API reference
- [UI Gallery](https://pegasystems.github.io/constellation-ui-gallery/) — Component examples
