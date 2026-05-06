---
name: pega-dx-components
description: Step-by-step guide to create, test, debug, and publish custom DX components for Pega Constellation. For Pega developers building React-based UI components — no Git/npm experience required.
---

# Pega Custom DX Components

A skill for building custom DX components in Pega Constellation UI. Covers creation, testing, debugging, and publishing workflow.

## Official Pega Help (Always Check Here First)

| Topic | Link |
|-------|------|
| DX Components Overview | https://academy.pega.com/topic/constellation-dx-components/v2 |
| Create Components | https://docs.pega.com/bundle/platform/page/platform/user-experience/creating-custom-dx-components-con.html |
| SDK Setup | https://academy.pega.com/challenge/setting-your-development-environment/v1 |
| PConnect API | https://docs.pega.com/bundle/pcore-pconnect/page/pcore-pconnect-public-apis/api/using-pcore-pconnect-public-apis.html |
| Troubleshooting | https://docs.pega.com/bundle/constellation-dx-components/page/constellation-dx-components/custom-components/troubleshooting-component-builder.html |
| UI Gallery | https://github.com/pegasystems/constellation-ui-gallery |
| Storybook Docs | https://pegasystems.github.io/constellation-ui-gallery/ |

## What This Skill Covers

- Scaffold new DX components with the DXCB CLI
- Build and test in Storybook (no Pega server needed)
- Debug components that fail to load or render wrong
- Publish to App Studio via OAuth

## When to Use

| Scenario | Start Here |
|----------|------------|
| First time building a component | [Creating Custom DX Components](https://docs.pega.com/bundle/platform/page/platform/user-experience/creating-custom-dx-components-con.html) |
| Component won't load | [Troubleshooting](https://docs.pega.com/bundle/constellation-dx-components/page/constellation-dx-components/custom-components/troubleshooting-component-builder.html) |
| Need API reference | [PConnect API](https://docs.pega.com/bundle/pcore-pconnect/page/pcore-pconnect-public-apis/api/using-pcore-pconnect-public-apis.html) |
| Error lookup | [Troubleshooting](https://docs.pega.com/bundle/constellation-dx-components/page/constellation-dx-components/custom-components/troubleshooting-component-builder.html) |

## Quick Start

**1. Check prerequisites:**
```bash
./scripts/check-env.sh
```

**2. Create a component:**
```bash
./scripts/quick-start.sh MyFieldComponent
```

**3. Test locally:**
```bash
npm run startStorybook
# Opens at http://localhost:6006
```

**4. Publish to Pega:**
```bash
npm run upload
```
See [Creating Custom DX Components](https://docs.pega.com/bundle/platform/page/platform/user-experience/creating-custom-dx-components-con.html) for publishing guide.

## File Structure

```
pega-dx-components/
├── SKILL.md
├── guides/
│   ├── creating-components.md     # Full workflow
│   └── debugging-components.md    # Debug guide
├── scripts/
│   ├── check-env.sh               # Verify Node.js/npm
│   └── quick-start.sh             # Scaffold new component
└── references/
    ├── pcore-quick-ref.md          # API cheat sheet
    └── common-errors.md            # Error → fix lookup
```

## Prerequisites

- Node.js 18+ (nodejs.org)
- npm 9+
- Pega Constellation SDK in your project
- Pega environment access (for publishing)
- OAuth client set up in Pega

See [Pega Academy SDK Setup](https://academy.pega.com/challenge/setting-your-development-environment/v1) for setup guide.

## External Resources

| Resource | Link |
|----------|------|
| DX Components Overview | https://academy.pega.com/topic/constellation-dx-components/v2 |
| Constellation UI Gallery | https://github.com/pegasystems/constellation-ui-gallery |
| Pega Community | https://community.pega.com |

## Common Tasks

| Task | How |
|------|-----|
| Read field value | `pConnect.getValue(propName)` |
| Write field value | `pConnect.setValue(propName, value)` |
| Subscribe to changes | `pConnect.subscribe(propName, callback)` |
| Refresh section | `pConnect.getActions().refreshSection('name')` |
| Get field metadata | `pConnect.getMetadata()` |

Full API: https://docs.pega.com/bundle/pcore-pconnect/page/pcore-pconnect-public-apis/api/using-pcore-pconnect-public-apis.html

## Troubleshooting

| Problem | Fix |
|---------|-----|
| 401 on publish | Check OAuth credentials in sdk-config.json |
| Component not in palette | Verify ruleset is in your application |
| Storybook blank | Run `npm install` first |
| Name too long | Shorten org/library names |

See [Troubleshooting Guide](https://docs.pega.com/bundle/constellation-dx-components/page/constellation-dx-components/custom-components/troubleshooting-component-builder.html) for full error list.
