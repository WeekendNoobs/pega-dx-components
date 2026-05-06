---
name: pega-dx-components
description: Step-by-step guide to create, test, debug, and publish custom DX components for Pega Constellation. For Pega developers building React-based UI components — no Git/npm experience required.
---

# Pega Custom DX Components

A skill for building custom DX components in Pega Constellation UI. Covers creation, testing, debugging, and publishing workflow.

## Official Pega Help (Always Check Here First)

| Topic | Link |
|-------|------|
| DX Components Overview | https://docs.pega.com/constellation-ui-kit/introduction-dx-components |
| Create Components | https://docs.pega.com/constellation-ui-kit/creating-custom-dx-components |
| SDK Setup | https://docs.pega.com/constellation-ui-kit/setting-up-sdk |
| Publish to App Studio | https://docs.pega.com/constellation-ui-kit/publishing-custom-dx-components |
| PConnect API | https://docs.pega.com/constellation-ui-kit/pconnect-apis |
| PCore APIs | https://docs.pega.com/constellation-ui-kit/sdk-apis |
| DX API Reference | https://docs.pega.com/constellation-ui-kit/dx-api-reference |
| Troubleshooting | https://docs.pega.com/constellation-ui-kit/troubleshooting-dx-components |

## What This Skill Covers

- Scaffold new DX components with the DXCB CLI
- Build and test in Storybook (no Pega server needed)
- Debug components that fail to load or render wrong
- Publish to App Studio via OAuth

## When to Use

| Scenario | Start Here |
|----------|------------|
| First time building a component | [Creating Custom DX Components](https://docs.pega.com/constellation-ui-kit/creating-custom-dx-components) |
| Component won't load | [Troubleshooting](https://docs.pega.com/constellation-ui-kit/troubleshooting-dx-components) |
| Need API reference | https://docs.pega.com/constellation-ui-kit/pconnect-apis |
| Error lookup | [Troubleshooting](https://docs.pega.com/constellation-ui-kit/troubleshooting-dx-components) |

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
See publishing guide: https://docs.pega.com/constellation-ui-kit/publishing-custom-dx-components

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

Setup guide: https://docs.pega.com/constellation-ui-kit/setting-up-sdk

## External Resources

| Resource | Link |
|----------|------|
| Pega UI Kit docs | https://docs.pega.com/constellation-ui-kit/introduction-dx-components |
| Community Marketplace | https://community.pega.com/marketplace/components |
| Pega SDK on GitHub | https://github.com/pegasystems/pega-dxcomponents |
| Pega Community | https://community.pega.com |

## Common Tasks

| Task | How |
|------|-----|
| Read field value | `pConnect.getValue(propName)` |
| Write field value | `pConnect.setValue(propName, value)` |
| Subscribe to changes | `pConnect.subscribe(propName, callback)` |
| Refresh section | `pConnect.getActions().refreshSection('name')` |
| Get field metadata | `pConnect.getMetadata()` |

Full API: https://docs.pega.com/constellation-ui-kit/pconnect-apis

## Troubleshooting

| Problem | Fix |
|---------|-----|
| 401 on publish | Check OAuth credentials in sdk-config.json |
| Component not in palette | Verify ruleset is in your application |
| Storybook blank | Run `npm install` first |
| Name too long | Shorten org/library names |

See [Troubleshooting Guide](https://docs.pega.com/constellation-ui-kit/troubleshooting-dx-components) for full error list.