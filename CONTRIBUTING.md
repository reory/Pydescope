# 🤝 Contributing to Pydescope

Thank you for considering contributing to Pydescope.

Whether you're reporting a bug, suggesting a feature, improving documentation, or submitting code, your help is greatly appreciated.

---

## 🐛 Reporting Bugs

Before opening a bug report:

- Check existing GitHub Issues to see whether the problem has already been reported.
- Ensure you're using the latest version of the project.
- Include clear reproduction steps.
- Provide any relevant traceback information, screenshots, or example files.

A good bug report should answer:

- What happened?
- What did you expect to happen?
- How can somebody else reproduce it?

---

## 💡 Suggesting Enhancements

Ideas are always welcome.

Examples include:

- Improved graph visualisations
- Architectural rule checks
- Dependency analysis features
- New export formats
- Performance improvements
- Documentation improvements

Please open a GitHub Issue and use the `enhancement` label.

---

## 🚀 Development Setup

### Clone the repository

```bash
git clone https://github.com/reory/pydescope.git
cd pydescope
```

### Create a virtual environment

```bash
uv venv .venv
```

### Activate the environment

Linux / macOS:

```bash
source .venv/bin/activate
```

Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

### Install dependencies

```bash
uv sync
```

---

## 🧪 Running Tests

Run the full test suite:

```bash
uv run pytest
```

Run tests with coverage:

```bash
uv run pytest --cov
```

Generate an HTML coverage report:

```bash
uv run pytest --cov-report=html
```

Coverage reports are written to:

```text
htmlcov/index.html
```

---

## 🎲 Property-Based Testing

Pydescope uses Hypothesis for property-based testing.

Run all tests:

```bash
uv run pytest
```

Hypothesis tests are executed automatically alongside the standard Pytest suite.

---

## 🧹 Code Quality

Run Ruff before submitting a pull request:

```bash
uv run ruff check .
```

If applicable, also run:

```bash
uv run ruff format .
```

---

## 🔀 Pull Requests

1. Fork the repository.
2. Create a feature branch:

```bash
git checkout -b feature/my-feature
```

3. Make your changes.
4. Run tests and linting.
5. Commit your changes.
6. Push the branch.
7. Open a Pull Request.

---

## 📝 Coding Standards

- Follow PEP 8 where practical.
- Keep functions focused on a single responsibility.
- Add docstrings to public modules and complex functions.
- Add tests for new functionality whenever possible.
- Keep changes small and focused.

---

## 📄 Licensing

By contributing to Pydescope, you agree that your contributions will be licensed under the MIT License.
