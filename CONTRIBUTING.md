# 🤝 Contributing to Compiler Construction Lab

Thank you for your interest in contributing to this project! This document provides guidelines and instructions for contributing.

---

## 📋 Table of Contents

- [Getting Started](#getting-started)
- [How to Contribute](#how-to-contribute)
- [Code Style & Standards](#code-style--standards)
- [Bug Reports & Feature Requests](#bug-requests--feature-requests)
- [Testing Guidelines](#testing-guidelines)
- [Documentation](#documentation)
- [Pull Request Process](#pull-request-process)

---

## 🚀 Getting Started

### Fork & Clone

1. **Fork the Repository**
   - Click the "Fork" button at the top right of this repository
   - This creates a copy of the repository in your GitHub account

2. **Clone Your Fork**
   ```bash
   git clone https://github.com/YOUR_USERNAME/Compiler_Construction.git
   cd Compiler_Construction
   ```

3. **Add Upstream Remote**
   ```bash
   git remote add upstream https://github.com/H0NEYP0T-466/Compiler_Construction.git
   ```

4. **Install Dependencies**
   ```bash
   # Ubuntu/Debian
   sudo apt-get install flex bison gcc

   # macOS
   brew install flex bison
   ```

---

## 🔧 How to Contribute

### Branch Naming Convention

Create a new branch for your work:

```bash
git checkout -b feature/your-feature-name
# or
git checkout -b bugfix/your-bugfix-name
# or
git checkout -b lab/lab-number-task
```

### Making Changes

1. **Navigate to the appropriate lab directory**
   ```bash
   cd Lab#3/TASK#1
   ```

2. **Make your changes to the source files** (`.l`, `.y`, or `.c` files)

3. **Test your changes**
   ```bash
   # For lexical analyzers
   lex filename.l
   gcc lex.yy.c -o output
   ./output

   # For parsers
   yacc -d filename.y
   lex filename.l
   gcc y.tab.c lex.yy.c -o parser
   ./parser
   ```

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "feat: add new token recognition for Lab#3"
   ```

5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

---

## 📝 Code Style & Standards

### C Code Style

- Use **4 spaces** for indentation (no tabs)
- Use meaningful variable and function names
- Add comments for complex logic
- Follow the K&R style for braces

```c
// Good Example
int tokenize_input(char *input) {
    if (input == NULL) {
        return -1;
    }
    // Process tokens
    return token_count;
}
```

### Lex/Flex Code Style

- Use clear token names in uppercase
- Add comments explaining complex patterns
- Organize rules logically

```lex
/* Digits and numbers */
[0-9]+      { return NUMBER; }

/* Identifiers */
[a-zA-Z_][a-zA-Z0-9_]*  { return IDENTIFIER; }
```

### Yacc/Bison Code Style

- Use descriptive grammar rule names
- Add semantic actions clearly
- Document grammar rules

```yacc
expression: expression '+' term
          | term
          ;

term: term '*' factor
    | factor
    ;
```

---

## 🐛 Bug Reports & Feature Requests

### Reporting Bugs

If you find a bug, please create an issue using the bug report template:

1. Go to [Issues](https://github.com/H0NEYP0T-466/Compiler_Construction/issues)
2. Click "New Issue"
3. Select "Bug report"
4. Fill in the required information:
   - **Summary**: Clear description of the bug
   - **Steps to Reproduce**: How to trigger the bug
   - **Expected Behavior**: What should happen
   - **Actual Behavior**: What actually happens
   - **Environment**: OS, Flex/Bison versions, GCC version
   - **Logs/Screenshots**: If applicable

### Requesting Features

To request a new feature:

1. Go to [Issues](https://github.com/H0NEYP0T-466/Compiler_Construction/issues)
2. Click "New Issue"
3. Select "Feature request"
4. Describe:
   - **Problem**: What problem does this solve?
   - **Solution**: Your proposed solution
   - **Alternatives**: Other approaches considered
   - **Scope**: What's included/excluded

---

## 🧪 Testing Guidelines

### Testing Your Implementation

Before submitting a pull request:

1. **Build Successfully**
   ```bash
   # Test compilation
   lex filename.l
   gcc lex.yy.c -o output
   ```

2. **Run Test Cases**
   - Test with valid inputs
   - Test with edge cases
   - Test with invalid inputs (error handling)

3. **Verify Output**
   - Compare with expected output
   - Check for memory leaks (if applicable)

### Adding Test Cases

If you're adding new test cases:

- Place test inputs in a `test.txt` file
- Include expected outputs as comments
- Test various scenarios (valid/invalid inputs)

---

## 📚 Documentation

### Updating Documentation

When making changes, please update relevant documentation:

- **README.md**: If adding new features or changing structure
- **Lab Manuals**: If modifying lab requirements
- **Code Comments**: If changing implementation details

### Commenting Code

```c
/*
 * Function: tokenize
 * Description: Breaks input string into tokens
 * Parameters: input - string to tokenize
 * Returns: number of tokens, or -1 on error
 */
int tokenize(char *input) {
    // Implementation
}
```

---

## 📤 Pull Request Process

1. **Update your branch**
   ```bash
   git fetch upstream
   git rebase upstream/main
   ```

2. **Run final tests**
   - Ensure all changes compile without warnings
   - Test all lab exercises you modified

3. **Create Pull Request**
   - Go to your fork on GitHub
   - Click "New Pull Request"
   - Fill out the PR template:
     - **Title**: Descriptive title
     - **Summary**: What changes did you make?
     - **Motivation**: Why are these changes needed?
     - **Testing**: How did you test?

4. **Code Review**
   - Maintainers will review your PR
   - Address any feedback
   - Make requested changes

5. **Merge**
   - Once approved, your PR will be merged
   - 🎉 Congratulations on your contribution!

---

## 📜 Code of Conduct

Please read our [Code of Conduct](./CODE_OF_CONDUCT.md) before contributing.

---

## ❓ Questions?

If you have questions or need help:

- Open a [Discussion](https://github.com/H0NEYP0T-466/Compiler_Construction/discussions)
- Check existing [Issues](https://github.com/H0NEYP0T-466/Compiler_Construction/issues)

---

**Thank you for contributing! 🎉**
