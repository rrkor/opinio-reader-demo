# Inventory Display

A small Solidity example for testing repository scope preparation.

InventoryDisplay stores a fixed item capacity when it is created. The inventory
operator supplies the current number of items, and readers can see the remaining
capacity and its display label. When the item count meets or exceeds capacity,
the remaining capacity is zero. The display has no external data feeds.

## Layout

The main implementation is in src/inventory/Inventory.sol. The interface and
helpers are organized in separate directories. tests/Inventory.t.sol checks that
a display with capacity 20 reports 15 free slots when five are used. Extra
folders contain drafts and sample files for the repository inventory check.

## Local check

Use Foundry to build the demo and run its unit test.

# Audit scope

## Included paths

- `src/inventory/Inventory.sol`
- `src/interfaces/IInventory.sol`
- `src/inventory/components/`
- `tests/Inventory.t.sol`

## Explicit exclusions

- `src/inventory/components/LegacyCapacity.sol`
- `src/examples/Inventory.sol`

## Supporting dependencies

- `lib/metadata/Labels.sol`
