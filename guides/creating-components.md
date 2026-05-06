# Creating Custom DX Components

Step-by-step guide to building custom DX components for Pega Constellation UI. For full documentation, see the [official Pega guide](https://docs.pega.com/bundle/platform/page/platform/user-experience/creating-custom-dx-components-con.html).

## What You Need First

| Requirement | Version | Notes |
|-------------|---------|-------|
| Pega Platform | 8.8+ | Constellation required |
| Node.js | 18+ | nodejs.org |
| npm | 9+ | Comes with Node |
| React knowledge | Basic | Components are React |
| OAuth client | Configured | For publishing |

## The Process

```
npm run create → DXCB CLI → Enter details → Files created → Storybook → Publish
```

## Step 1: Start Component Creation

```bash
cd /path/to/your/sdk
npm run create
```

DXCB launches an interactive CLI.

## Step 2: Choose Component Type

| Number | Type | Use Case |
|--------|------|----------|
| 1 | Field | Text boxes, dropdowns, checkboxes, dates, URLs |
| 2 | Widget | Stakeholders, attachments, comments, todo lists |
| 3 | Layout Template | Custom form layouts |

Choose `1` for a Field.

## Step 3: Select Sub-Type (Fields)

- Text Input
- Text Area
- Dropdown/Select
- Checkbox
- Radio Button
- Date/Time Picker
- URL Field
- Currency

## Step 4: Enter Details

DXCB asks for:

**Component Name**
- No spaces, use UpperCamelCase
- Example: `TermsConditionsUrl`

**Component Label**
- Human-readable name for App Studio
- Example: "Terms and Conditions URL"

**Version**
- Leave blank to use `sdk-config.json` default
- Format: `1.0.0`

**Library Name**
- Groups related components
- Example: `CustomFields`, `EnterpriseWidgets`

**Organization**
- From your `package.json`
- Example: `Acme`

## Step 5: File Structure

DXCB creates:

```
src/components/custom-sdk/{type}/
└── {Organization}_{Library}_{ComponentName}/
    ├── config.json           # Component definition
    ├── index.tsx             # React component
    ├── index.stories.tsx     # Storybook mock
    └── tests/
        └── index.test.tsx
```

## Step 6: Edit config.json

```json
{
  "name": "Acme_CustomFields_PhoneInput",
  "label": "Phone Input",
  "type": "field",
  "subType": "phone",
  "properties": [
    {
      "name": "placeholder",
      "type": "text",
      "label": "Placeholder",
      "defaultValue": "Enter phone number..."
    }
  ]
}
```

## Step 7: Write the Component (index.tsx)

```typescript
import React, { useEffect, useState } from 'react';
import { PCoreProps } from '@pega/pcore-pconnect-typedefs';

interface MyComponentProps extends PCoreProps {
  placeholder?: string;
}

export default function MyComponent(props: MyComponentProps) {
  const { getPConnect, placeholder = 'Enter value...' } = props;
  const pConnect = getPConnect();
  
  const [value, setValue] = useState('');
  const propName = pConnect.getPropertyName?.() || '';
  
  useEffect(() => {
    // Get initial value
    const initial = pConnect.getValue?.(propName) || '';
    setValue(initial);
    
    // Subscribe to changes
    const unsub = pConnect.subscribe?.(propName, (newVal: string) => {
      setValue(newVal || '');
    });
    
    return () => unsub?.();
  }, [pConnect, propName]);
  
  const handleChange = (newValue: string) => {
    setValue(newValue);
    pConnect.setValue?.(propName, newValue);
  };
  
  return (
    <div className="my-component">
      <input
        value={value}
        onChange={(e) => handleChange(e.target.value)}
        placeholder={placeholder}
      />
    </div>
  );
}
```

## Step 8: Test in Storybook

```bash
npm run startStorybook
```

Opens at http://localhost:6006

Use Storybook controls to test different props. Check accessibility.

## Step 9: Configure OAuth for Publishing

In `sdk-config.json`:

```json
{
  "dxcbConfig": {
    "serverConfig": {
      "authInfo": {
        "oauth2ClientID": "your-client-id",
        "oauth2ClientSecret": "your-client-secret"
      }
    }
  }
}
```

## Step 10: Publish to Pega

```bash
npm run upload
```

This authenticates and publishes your component. It appears in App Studio's component palette.

## Naming Convention

The full component key follows this pattern:

```
{organization}_{library}_{componentName}
```

Example: `Acme_Forms_RichTextEditor`

## Quick Reference: PCore in Components

| Task | Code |
|------|------|
| Get bound property name | `pConnect.getPropertyName()` |
| Read value | `pConnect.getValue(propName)` |
| Write value | `pConnect.setValue(propName, value)` |
| Subscribe to changes | `pConnect.subscribe(propName, callback)` |
| Check if editable | `pConnect.isEditable()` |
| Refresh section | `pConnect.getActions().refreshSection('sectionName')` |

See [PConnect API Reference](https://docs.pega.com/bundle/pcore-pconnect/page/pcore-pconnect-public-apis/api/using-pcore-pconnect-public-apis.html) for full reference.

## Common Problems

| Problem | Fix |
|---------|-----|
| Component not in palette | Check OAuth worked; verify ruleset in application |
| Storybook blank page | Run `npm install` first |
| Upload fails (401) | OAuth credentials wrong in sdk-config.json |
| Name too long | Shorten organization/library names |

## Related

- [Troubleshooting Guide](https://docs.pega.com/bundle/constellation-dx-components/page/constellation-dx-components/custom-components/troubleshooting-component-builder.html) — Fix problems
- [PConnect API Docs](https://docs.pega.com/bundle/pcore-pconnect/page/pcore-pconnect-public-apis/api/using-pcore-pconnect-public-apis.html) — API reference
- [UI Gallery Storybook](https://pegasystems.github.io/constellation-ui-gallery/) — Component examples
