# Plainboard

**Plainboard** is an experimental project management tool based on local files.

It uses simple folders, JSON, and Markdown to organize tasks, workflows, and projects with no backend, no sync, and no external dependencies.

This is an early-stage prototype. Not production-ready.

## Key Ideas

- Local-first, file-based project structure
- Tasks as directories with structured metadata
- Configurable workflows as folders
- Flutter-based UI (WIP)

## Status

Experimental. Subject to change.

## License

This project is licensed under the [GNU General Public License v3.0](LICENSE).

You may use, modify, and redistribute this software freely, provided that any derivative work is also licensed under GPLv3.

## Development

### Code Generation

This project uses code generation for models and other boilerplate code. When you modify files with generation annotations (e.g., `@freezed`), regenerate the code:

```bash
dart run build_runner build --delete-conflicting-outputs
```