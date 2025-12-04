# Widget Renaming Plan - Flutter-equivalent with "S" prefix

## Naming Convention
- Follow Flutter widget naming EXACTLY
- Add "S" prefix
- Match Flutter widget names precisely

## Renaming Map

### Public Widgets (User-facing)
| Current Name | Flutter Equivalent | New Name |
|-------------|-------------------|----------|
| `LiquiScaleTap` | GestureDetector | `SGestureDetector` |
| `LiquiCircleButton` | IconButton | `SIconButton` |
| `LiquiCircleButtonGroup` | Row/ButtonGroup | `SButtonGroup` |
| `LiquiCloseButton` | IconButton | `SIconButton` (or keep as SCloseButton) |
| `LiquiMenuButton` | PopupMenuButton | `SPopupMenuButton` |
| `LiquiMenuItem` | PopupMenuItem | `SPopupMenuItem` |

### Functions
| Current Name | Flutter Equivalent | New Name |
|-------------|-------------------|----------|
| `showLiquiSheet` | showModalBottomSheet | `showSModalBottomSheet` |
| `showLiquiPopover` | showMenu | `showSMenu` |
| `showLiquiMenu` | showMenu | `showSMenu` |
| `showLiquiModal` | showModalBottomSheet | `showSModalBottomSheet` |

### Controllers/Utilities
| Current Name | Flutter Equivalent | New Name |
|-------------|-------------------|----------|
| `CustomBottomSheetController` | (no direct equivalent) | `SBottomSheetController` |
| `LiquidSpringConfigs` | (utility class) | `SSpringConfigs` |

### Internal Classes
| Current Name | New Name |
|-------------|----------|
| `LiquiMenuOption` | `SPopupMenuItem` (internal) |
| `LiquiMenuOptionGroup` | (internal, can keep) |
| `CustomBottomSheetRoute` | `SBottomSheetRoute` |
| `CustomBottomSheetWrapper` | `SBottomSheetWrapper` |

## Benefits
✅ Familiar to Flutter developers
✅ Easy to discover (autocomplete shows S* widgets)
✅ Consistent naming pattern
✅ Clear relationship to Flutter widgets

