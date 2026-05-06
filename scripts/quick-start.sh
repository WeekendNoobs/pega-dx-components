#!/bin/bash

# Pega DX Components - Quick Start
# Creates a new component scaffold

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "========================================"
echo "Pega DX Components - Quick Start"
echo "========================================"
echo ""

# Get component name from argument or prompt
COMPONENT_NAME=${1:-}

if [ -z "$COMPONENT_NAME" ]; then
    echo "Enter component name (UpperCamelCase, no spaces):"
    read COMPONENT_NAME
fi

# Validate name
if [[ ! "$COMPONENT_NAME" =~ ^[A-Z][a-zA-Z0-9]*$ ]]; then
    echo -e "${RED}❌ Invalid name${NC}"
    echo "   Use UpperCamelCase (e.g., PhoneInput, TermsUrl)"
    echo "   Start with uppercase, letters and numbers only"
    exit 1
fi

# Get component type
COMPONENT_TYPE="field"
if [ -n "$2" ]; then
    COMPONENT_TYPE="$2"
else
    echo ""
    echo "Component type:"
    echo "  1) Field (text input, dropdown, checkbox, etc.)"
    echo "  2) Widget (stakeholders, attachments, etc.)"
    echo "  3) Layout Template (custom form layouts)"
    echo ""
    read -p "Select type [1]: " TYPE_SELECT
    
    case "$TYPE_SELECT" in
        2) COMPONENT_TYPE="widget" ;;
        3) COMPONENT_TYPE="template" ;;
        *) COMPONENT_TYPE="field" ;;
    esac
fi

# Get library name
LIBRARY_NAME=${3:-CustomFields}

# Get organization from package.json or prompt
if [ -f "package.json" ]; then
    ORG=$(node -p "require('./package.json').organization || 'MyOrg'" 2>/dev/null || echo "MyOrg")
else
    ORG="MyOrg"
fi

if [ -z "$3" ]; then
    echo ""
    read -p "Library name [$LIBRARY_NAME]: " INPUT_LIBRARY
    if [ -n "$INPUT_LIBRARY" ]; then
        LIBRARY_NAME="$INPUT_LIBRARY"
    fi
fi

# Create directory structure
COMPONENT_DIR="src/components/custom-sdk/${COMPONENT_TYPE}/${ORG}_${LIBRARY_NAME}_${COMPONENT_NAME}"
mkdir -p "$COMPONENT_DIR/tests"

echo ""
echo -e "${GREEN}Creating component...${NC}"
echo "   Name: $COMPONENT_NAME"
echo "   Type: $COMPONENT_TYPE"
echo "   Library: $LIBRARY_NAME"
echo "   Organization: $ORG"
echo "   Location: $COMPONENT_DIR"
echo ""

# Create config.json
cat > "$COMPONENT_DIR/config.json" << EOF
{
  "name": "${ORG}_${LIBRARY_NAME}_${COMPONENT_NAME}",
  "label": "${COMPONENT_NAME}",
  "description": "Custom ${COMPONENT_TYPE} component",
  "version": "1.0.0",
  "organization": "${ORG}",
  "library": "${LIBRARY_NAME}",
  "type": "${COMPONENT_TYPE}",
  "properties": []
}
EOF

# Create index.tsx
cat > "$COMPONENT_DIR/index.tsx" << EOF
import React, { useEffect, useState } from 'react';
import { PCoreProps } from '@pega/pcore-pconnect-typedefs';

interface ${COMPONENT_NAME}Props extends PCoreProps {
  placeholder?: string;
}

export default function ${COMPONENT_NAME}(props: ${COMPONENT_NAME}Props) {
  const { getPConnect, placeholder = 'Enter value...' } = props;
  const pConnect = getPConnect();
  
  const [value, setValue] = useState('');
  const propName = pConnect.getPropertyName?.() || '';
  
  useEffect(() => {
    // Initialize with current value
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
    <div className="${COMPONENT_NAME}">
      <input
        type="text"
        value={value}
        onChange={(e) => handleChange(e.target.value)}
        placeholder={placeholder}
      />
    </div>
  );
}
EOF

# Create index.stories.tsx
cat > "$COMPONENT_DIR/index.stories.tsx" << EOF
import React from 'react';
import { Meta, Story } from '@storybook/react';
import ${COMPONENT_NAME} from './index';

// Mock PConnect for Storybook
const getMockPConnect = () => ({
  getPropertyName: () => 'TestProperty',
  getValue: () => '',
  setValue: () => {},
  subscribe: () => () => {},
  isEditable: () => true,
  isVisible: () => true,
});

export default {
  title: '${COMPONENT_TYPE^}/${COMPONENT_NAME}',
  component: ${COMPONENT_NAME},
  argTypes: {
    placeholder: { control: 'text' },
  },
} as Meta;

const Template = (args: any) => (
  <${COMPONENT_NAME} getPConnect={getMockPConnect} {...args} />
);

export const Default = Template.bind({});
Default.args = {
  placeholder: 'Enter value...',
};
EOF

# Create test file
cat > "$COMPONENT_DIR/tests/index.test.tsx" << EOF
import { render, screen } from '@testing-library/react';
import ${COMPONENT_NAME} from '../index';

// Mock getPConnect
const getMockPConnect = () => ({
  getPropertyName: () => 'TestProperty',
  getValue: () => '',
  setValue: () => {},
  subscribe: () => () => {},
  isEditable: () => true,
  isVisible: () => true,
});

describe('${COMPONENT_NAME}', () => {
  it('renders without crashing', () => {
    render(<${COMPONENT_NAME} getPConnect={getMockPConnect} />);
    expect(screen.getByRole('textbox')).toBeInTheDocument();
  });
});
EOF

echo -e "${GREEN}✅ Component created successfully!${NC}"
echo ""
echo "Files created:"
echo "  $COMPONENT_DIR/config.json"
echo "  $COMPONENT_DIR/index.tsx"
echo "  $COMPONENT_DIR/index.stories.tsx"
echo "  $COMPONENT_DIR/tests/index.test.tsx"
echo ""
echo "Next steps:"
echo "  1. Edit config.json to add properties"
echo "  2. Edit index.tsx to implement your component"
echo "  3. Run: npm run startStorybook"
echo "  4. Find your component at: http://localhost:6006"
echo ""