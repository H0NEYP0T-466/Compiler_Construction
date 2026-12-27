<h1 align="center">
  <img src="docs/assets/banner.svg" width="100%" alt="Compiler Construction Lab — Lex, Yacc and language parsing">
</h1>

<p align="center">

  <!-- Core -->
  ![GitHub License](https://img.shields.io/github/license/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=brightgreen)
  ![GitHub Stars](https://img.shields.io/github/stars/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=yellow)
  ![GitHub Forks](https://img.shields.io/github/forks/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=blue)
  ![GitHub Issues](https://img.shields.io/github/issues/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=red)
  ![GitHub Pull Requests](https://img.shields.io/github/issues-pr/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=orange)
  ![Contributions Welcome](https://img.shields.io/badge/Contributions-Welcome-brightgreen?style=for-the-badge)

  <!-- Activity -->
  ![Last Commit](https://img.shields.io/github/last-commit/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=purple)
  ![Commit Activity](https://img.shields.io/github/commit-activity/m/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=teal)
  ![Repo Size](https://img.shields.io/github/repo-size/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=blueviolet)
  ![Code Size](https://img.shields.io/github/languages/code-size/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=indigo)

  <!-- Languages -->
  ![Top Language](https://img.shields.io/github/languages/top/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=critical)
  ![Languages Count](https://img.shields.io/github/languages/count/H0NEYP0T-466/Compiler_Construction?style=for-the-badge&color=success)

  <!-- Community -->
  ![Documentation](https://img.shields.io/badge/Docs-Available-green?style=for-the-badge&logo=readthedocs&logoColor=white)
  ![Open Source Love](https://img.shields.io/badge/Open%20Source-%E2%9D%A4-red?style=for-the-badge)

</p>

A comprehensive collection of compiler construction laboratory exercises and projects, implementing lexical analyzers, parsers, and compiler components using Lex and Yacc tools.

---

## 🔗 Links

- 📚 **Documentation**: [Lab Manuals](./Manuals/)
- 🐛 **Report Issues**: [GitHub Issues](https://github.com/H0NEYP0T-466/Compiler_Construction/issues)
- 🤝 **Contributing**: [Contributing Guidelines](./CONTRIBUTING.md)
- 📜 **License**: [MIT License](./LICENSE)

---

## 📑 Table of Contents

- [🚀 Installation](#-installation)
- [⚡ Usage Examples](#-usage-examples)
- [✨ Features](#-features)
- [📂 Folder Structure](#-folder-structure)
- [🛠 Tech Stack](#-tech-stack)
- [📦 Dependencies & Packages](#-dependencies--packages)
- [🤝 Contributing](#-contributing)
- [📜 License](#-license)
- [🛡 Security](#-security)
- [📏 Code of Conduct](#-code-of-conduct)

---

## 🚀 Installation

### Prerequisites

Before you begin, ensure you have the following installed on your system:

- **Flex** (Fast Lexical Analyzer Generator)
- **Bison** (Yacc-compatible parser generator)
- **GCC** (GNU Compiler Collection)
- **Git**

### Setup Steps

1. **Clone the Repository**
   ```bash
   git clone https://github.com/H0NEYP0T-466/Compiler_Construction.git
   cd Compiler_Construction
   ```

2. **Install Flex & Bison**

   **On Ubuntu/Debian:**
   ```bash
   sudo apt-get update
   sudo apt-get install flex bison gcc
   ```

   **On macOS:**
   ```bash
   brew install flex bison
   ```

   **On Windows:**
   - Download Flex & Bison from [GnuWin32](http://gnuwin32.sourceforge.net/)
   - Add the binaries to your system PATH

3. **Verify Installation**
   ```bash
   flex --version
   bison --version
   gcc --version
   ```

---

## ⚡ Usage Examples

### Generating a Lexical Analyzer

```bash
# Navigate to any lab directory
cd Lab#3/TASK#1

# Generate the lexical analyzer
lex filename.l

# Compile the generated C code
gcc lex.yy.c -o output

# Run the lexical analyzer
./output
```

### Generating a Parser with Lex/Yacc

```bash
# Generate the parser
yacc -d filename.y

# Generate the lexical analyzer
lex filename.l

# Compile everything together
gcc y.tab.c lex.yy.c -o parser

# Run the parser
./parser
```

### Example: Running Calculator Parser

```bash
cd Lab#5/Task#2

# Build the calculator
yacc -d parser.y
lex scanner.l
gcc parser.tab.c lex.yy.c -o calc

# Run the calculator
./calc
```

---

## ✨ Features

- 🎯 **Lexical Analysis**: Implementation of tokenizers using Flex
- 🔍 **Syntax Analysis**: Parser generation using Bison/Yacc
- 🧮 **Expression Parsing**: Arithmetic expression evaluation
- 📝 **Symbol Table Management**: Variable and identifier tracking
- 🔄 **Three-Address Code Generation**: Intermediate code representation
- 📚 **Comprehensive Lab Materials**: Complete lab exercises with documentation
- 🎓 **Educational Focus**: Designed for learning compiler construction concepts
- 🔧 **Multiple Implementations**: Various compiler components across different labs

---

## 📂 Folder Structure

```
Compiler_Construction/
├── 📁 Lab#3/                    # Lexical Analysis Fundamentals
│   ├── 📄 Lab#3.l              # Main lexical analyzer
│   ├── 📁 TASK#1/              # Token recognition exercises
│   └── ...
├── 📁 Lab#4/                    # Parser Generation
│   ├── 📁 TASK#2/              # Basic parser implementation
│   ├── 📁 TASK#3/              # Grammar rules
│   └── ...
├── 📁 Lab#5/                    # Expression Parsing & Evaluation
│   ├── 📁 Task#2/              # Calculator implementation
│   ├── 📁 Task#3/              # Expression handling
│   └── ...
├── 📁 Lab#6/                    # Advanced Parsing Techniques
│   ├── 📁 Q#3/                 # Complex grammar implementation
│   ├── 📁 Q#4/                 # Error handling
│   └── ...
├── 📁 Lab#7/                    # Syntax-Directed Translation
│   └── ...
├── 📁 Lab#9/                    # Code Generation
│   ├── 📁 Task#3/              # Three-address code
│   ├── 📁 Task#4/              # Code optimization
│   └── ...
├── 📁 OEL#1/                    # Open Ended Lab - Project 1
│   ├── 📁 GROUP#1/             # Group project implementations
│   └── 📁 GROUP#3/             # Advanced projects
├── 📁 OEL#2/                    # Open Ended Lab - Project 2
│   └── ...
├── 📁 QUIZ#1/                   # Quiz Solutions
│   ├── 📁 Q1/                  # Quiz 1 solutions
│   ├── 📁 Q2/                  # Quiz 2 solutions
│   └── ...
├── 📁 Manuals/                  # Lab Manuals & Documentation
│   ├── 📄 Lab4-Manual.pdf
│   ├── 📄 Lab5-Manual.pdf
│   └── ...
└── 📄 README.md                 # This file
```

---

## 🛠 Tech Stack

### Languages
![C](https://img.shields.io/badge/C-00599C?style=for-the-badge&logo=c&logoColor=white)
![Lex](https://img.shields.io/badge/Lex-000000?style=for-the-badge&logo=data:image/svg+xml;base64,&logoColor=white)
![Yacc](https://img.shields.io/badge/Yacc-000000?style=for-the-badge&logo=data:image/svg+xml;base64,&logoColor=white)

### Tools & Utilities
![Flex](https://img.shields.io/badge/Flex-000000?style=for-the-badge&logo=data:image/svg+xml;base64,&logoColor=white)
![Bison](https://img.shields.io/badge/Bison-000000?style=for-the-badge&logo=data:image/svg+xml;base64,&logoColor=white)
![GCC](https://img.shields.io/badge/GCC-000000?style=for-the-badge&logo=gnu&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white)

### Operating Systems
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Windows](https://img.shields.io/badge/Windows-0078D6?style=for-the-badge&logo=windows&logoColor=white)
![macOS](https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=apple&logoColor=white)

---

## 📦 Dependencies & Packages

### Build Tools
![Flex](https://img.shields.io/npm/v/flex?style=for-the-badge&label=flex)
![Bison](https://img.shields.io/npm/v/bison?style=for-the-badge&label=bison)
![GCC](https://img.shields.io/badge/GCC-13.2.0-blue?style=for-the-badge&label=GCC)

### Runtime Dependencies
This project has **no external runtime dependencies**. All components are built using standard C libraries and the Flex/Bison toolchain.

### Development Dependencies
- **Flex** - Fast lexical analyzer generator
- **Bison** - Parser generator compatible with Yacc
- **GCC** - GNU Compiler Collection for C compilation
- **Make** - Build automation tool (optional)

### Installation Commands

```bash
# Ubuntu/Debian
sudo apt-get install flex bison gcc make

# macOS
brew install flex bison

# Windows (using MSYS2)
pacman -S flex bison gcc make
```

---

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guidelines](./CONTRIBUTING.md) for details on how to:

- 🍴 Fork and clone the repository
- 🔧 Set up your development environment
- 📝 Follow our code style and conventions
- 🧪 Test your changes
- 📤 Submit pull requests

---

## 📜 License

This project is licensed under the **MIT License**. See the [LICENSE](./LICENSE) file for details.

---

## 🛡 Security

If you discover any security vulnerabilities, please review our [Security Policy](./SECURITY.md) for responsible disclosure guidelines.

---

## 📏 Code of Conduct

This project adheres to a [Code of Conduct](./CODE_OF_CONDUCT.md). By participating, you are expected to uphold this code.

---

<p align="center">Made with 💚 by <a href="https://github.com/H0NEYP0T-466">H0NEYP0T-466</a></p>
