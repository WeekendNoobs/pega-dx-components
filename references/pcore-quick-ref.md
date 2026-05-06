# PCore and PConnect Quick Reference

Essential APIs for Pega Constellation custom DX components. Official reference: https://docs.pega.com/bundle/pcore-pconnect/page/pcore-pconnect-public-apis/api/using-pcore-pconnect-public-apis.html

## PCore

PCore is the main Constellation engine. It's the global entry point.

### Waiting for PCore to Load

```typescript
// Wait for Constellation to be ready
PCore.onPCoreReady(() => {
  // Safe to use PConnect here
  const pConnect = getPConnect();
});
```

### Getting the Store

```typescript
const store = PCore.getStore();
```

## PConnect

PConnect is the property context for your component. It's passed via `getPConnect()`.

### Property Operations

```typescript
const pConnect = getPConnect();

// Get the property name this field is bound to
const propName = pConnect.getPropertyName();

// Read value
const value = pConnect.getValue(propName);

// Write value
pConnect.setValue(propName, newValue);

// Get full property reference
const fullRef = pConnect.getFullReference();
```

### Metadata

```typescript
// Get field metadata (label, type, required, etc.)
const meta = pConnect.getMetadata();

// Example response:
{
  label: 'First Name',
  type: 'TextInput',
  required: true,
  hint: 'Enter your first name'
}
```

### Visibility and Editability

```typescript
// Check if field is visible
if (pConnect.isVisible()) {
  // Field is visible
}

// Check if field is editable
if (pConnect.isEditable()) {
  // Field is editable
}

// Check if bound to state
if (pConnect.isBoundToState()) {
  // Field is connected to Pega data
}
```

### Subscribing to Changes

```typescript
const propName = pConnect.getPropertyName();

// Subscribe to value changes
const unsubscribe = pConnect.subscribe(propName, (newValue) => {
  console.log('Value changed to:', newValue);
});

// Clean up subscription
unsubscribe();
```

### Actions

```typescript
// Refresh a section
pConnect.getActions().refreshSection('MySection');

// Refresh entire harness
pConnect.getActions().refreshContainer();
```

### Context Operations

```typescript
// Get current data context
const context = pConnect.getDataContext();

// Example response:
{
  name: 'CaseContext',
  id: 'CASE-123'
}
```

## Hook Pattern (React)

Most components use a hook pattern for PConnect:

```typescript
import { useEffect, useState } from 'react';

function usePConnect(getPConnect) {
  const [value, setValue] = useState('');
  
  useEffect(() => {
    const pConnect = getPConnect();
    const propName = pConnect.getPropertyName?.() || '';
    
    // Get initial value
    const initial = pConnect.getValue?.(propName) || '';
    setValue(initial);
    
    // Subscribe to changes
    const unsub = pConnect.subscribe?.(propName, (newVal) => {
      setValue(newVal || '');
    });
    
    return () => unsub?.();
  }, [getPConnect]);
  
  return { value, setValue };
}
```

## Complete Example Component

```typescript
import React, { useEffect, useState } from 'react';
import { PCoreProps } from '@pega/pcore-pconnect-typedefs';

interface MyFieldProps extends PCoreProps {
  placeholder?: string;
  maxLength?: number;
}

export default function MyField(props: MyFieldProps) {
  const { getPConnect, placeholder = 'Enter value...', maxLength = 255 } = props;
  
  const [value, setValue] = useState('');
  
  useEffect(() => {
    // Wait for PConnect to be available
    if (!getPConnect) return;
    
    const pConnect = getPConnect();
    const propName = pConnect.getPropertyName?.() || '';
    
    // Initialize with current value
    const initial = pConnect.getValue?.(propName) || '';
    setValue(initial);
    
    // Subscribe to changes
    const unsub = pConnect.subscribe?.(propName, (newVal: string) => {
      setValue(newVal || '');
    });
    
    return () => unsub?.();
  }, [getPConnect]);
  
  const handleChange = (newValue: string) => {
    const pConnect = getPConnect();
    pConnect.setValue?.(pConnect.getPropertyName?.() || '', newValue);
    setValue(newValue);
  };
  
  // Check visibility and editability
  const pConnect = getPConnect();
  const isVisible = pConnect.isVisible?.() !== false;
  const isEditable = pConnect.isEditable?.() !== false;
  
  if (!isVisible) return null;
  
  return (
    <input
      type="text"
      value={value}
      onChange={(e) => handleChange(e.target.value)}
      placeholder={placeholder}
      maxLength={maxLength}
      disabled={!isEditable}
    />
  );
}
```

## Error Handling

Always check for optional methods:

```typescript
// Safe call pattern
const propName = pConnect.getPropertyName?.() || 'default';
const value = pConnect.getValue?.(propName) || '';

// Subscribe returns unsubscribe function (or undefined)
const unsub = pConnect.subscribe?.(propName, callback);
if (typeof unsub === 'function') {
  unsub();
}
```

## Related

- [PConnect API Docs](https://docs.pega.com/bundle/pcore-pconnect/page/pcore-pconnect-public-apis/api/using-pcore-pconnect-public-apis.html)
- [Troubleshooting Guide](https://docs.pega.com/bundle/constellation-dx-components/page/constellation-dx-components/custom-components/troubleshooting-component-builder.html)
- [UI Gallery](https://pegasystems.github.io/constellation-ui-gallery/)

| Mistake | Fix |
|---------|-----|
| Calling `getPConnect()` directly | Use from props: `const { getPConnect } = props` |
| Not waiting for PCore | Wrap logic in `PCore.onPCoreReady()` |
| Forgetting to unsubscribe | Return cleanup function from useEffect |
| Not checking isVisible | Add visibility check before rendering |
| Using wrong property path | Use `getPropertyName()` not hardcoded strings |
