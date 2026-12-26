<p align="center">
  <img src="assets/banner.jpg" width="100%" alt="BS-Obfuscator Studio Banner">
</p>

<h1 align="center">BS-Obfuscator Studio</h1>

<p align="center">
  <strong>24-Layer Commercial .NET IP Protector &amp; IL Hardening Studio for Windows.</strong><br>
  Protect C# / .NET Framework &amp; desktop assemblies against unauthorized decompilation (dnSpy, ILSpy, de4dot) with polymorphic 3-Gate ARX string encryption, EH-safe control flow flattening, dynamic delegate proxies, and low-entropy AV-clean output.
</p>

<p align="center">
  <a href="https://badsector.cc"><img src="https://img.shields.io/badge/Website-badsector.cc-D0FE01?style=flat-square&labelColor=060608" alt="Website"></a>
  <a href="https://forum.badsector.cc"><img src="https://img.shields.io/badge/Community-forum.badsector.cc-D0FE01?style=flat-square&labelColor=060608" alt="Forum"></a>
  <img src="https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D4?style=flat-square" alt="Windows 10 and 11">
  <img src="https://img.shields.io/badge/Target-.NET%20%2F%20C%23%20IL-512BD4?style=flat-square" alt=".NET IL">
  <img src="https://img.shields.io/badge/Layers-24%20Active-22C55E?style=flat-square" alt="24 Layers">
</p>

> [!NOTE]
> This is the official showcase &amp; documentation repository for **BS-Obfuscator Studio** by **BADSECTOR**. Binaries and commercial licenses are distributed exclusively through [badsector.cc](https://badsector.cc).

---

## Why BS-Obfuscator Studio Beats Legacy .NET Obfuscators

Most free or outdated .NET protectors (like ConfuserEx forks) either break WinForms/WPF bindings, trigger massive antivirus false-positives due to high-entropy packing, or get unpacked in seconds by automated de4dot scripts.

**BS-Obfuscator Studio** is built from the ground up on `dnlib` with a native 60 FPS WPF interface, exception-handler-safe IL transformations, and low-entropy resource encoding (~3.95) engineered for clean commercial software releases.

| Capability | **BS-Obfuscator Studio** | Legacy ConfuserEx Forks | Basic Renamers |
| :--- | :---: | :---: | :---: |
| **24 Modular IL &amp; Runtime Protection Layers** | **Yes** | Partial | No |
| **3-Gate Polymorphic ARX String Vault** | **Yes** | No | No |
| **EH-Safe Control Flow Flattening &amp; MBA Math** | **Yes** | Often breaks EH | No |
| **Low-Entropy Encoding (~3.95) + Valid PE CheckSum** | **Yes** | No (High FP) | Partial |
| **Shared Cloud Presets &amp; Community Configs** | **Yes** | No | No |
| **Local Protected Binaries Vault &amp; Symbol Maps** | **Yes** | No | No |
| **Single-EXE .NET DLL Packer + Custom C# Hook** | **Yes** | Partial | No |

---

## Screenshots

### 24-Layer Protection Pipeline (Native 60 FPS WPF Studio)
![BS-Obfuscator Studio Main UI](assets/studio-main.png)

### Cloud Presets &amp; Community Configurations
![BS-Obfuscator Cloud Presets](assets/cloud-presets.png)

### Local Protected Binaries Vault &amp; Build History
![BS-Obfuscator Vault and History](assets/vault-history.png)

---

## 24-Layer Protection Architecture

### 1. Renamer &amp; Resources
- **Classes &amp; Namespaces:** WinForms/WPF-safe aggressive renaming with 7 custom charset schemes (CleanCompiler, Mixed Cyrillic + JP + Glitch, Zero-Width, etc.) and configurable length (6-64 chars).
- **Methods, Overloads, Fields, Props &amp; Events:** Full symbol mangling with automatic `_mapping.txt` export for decoding customer stack traces.
- **Polymorphic Strings (3-Gate ARX):** Encrypts string literals into a 3-gate ARX runtime vault with Caller Assembly Guard.
- **Encrypt Resources (`.pak`) &amp; Strip PDB:** Compresses and encrypts embedded manifest resources while stripping debug symbols, locals, and sequence points.

### 2. Control Flow &amp; Math
- **Control Flow Flattening:** Rebuilds method IL into encrypted switch state machines.
- **Opaque Predicates (EH-Safe) &amp; Junk State Blocks:** Injects decoy math branches safely inside `try`/`catch` blocks without corrupting CLR verification.
- **Constant &amp; Float Melting + MBA Arithmetic (`sizeof()`):** Mutates `int32`, `int64`, and `double` constants into XOR chains and Mixed Boolean-Arithmetic identities.
- **IL Stack Confusion:** Entangles local register flow to break AST decompilers.

### 3. Calls &amp; Metadata
- **Reference Proxy &amp; `ldftn + calli` Pointers:** Wraps method calls in per-class hidden proxies and indirect calli function pointers.
- **Dynamic Delegate Proxy (`.cctor`):** Binds call targets dynamically through static constructor `MulticastDelegate` fields.
- **Anti-De4dot Trap Types &amp; Custom Watermark:** Blocks automated deobfuscation signatures and stamps custom assembly watermarks.

### 4. Runtime Shield &amp; Packer
- **Anti-Tamper (SHA-256 Seal):** Verifies binary SHA-256 integrity inside `<Module>..cctor`.
- **Anti-Debug Watchdog &amp; Anti-Dump:** Detects attached reverse-engineering tools and protects PE headers in memory.
- **Single-EXE .NET DLL Packer:** Bundles and encrypts external `.dll` dependencies into a single standalone `.exe`.
- **AV Low-Entropy &amp; PE CheckSum:** Keeps resource entropy around ~3.95 and stamps valid PE checksums for clean commercial deployment.

---

## Documentation

- [Protection Layers Breakdown](docs/PROTECTION_LAYERS.md)
- [Framework &amp; UI Compatibility](docs/COMPATIBILITY.md)
- [Changelog](CHANGELOG.md)
- [Security Policy](SECURITY.md)

---

## Author &amp; Links

Developed and maintained by **[eddit-git](https://github.com/eddit-git)** at **BADSECTOR**.

- Official Website: [badsector.cc](https://badsector.cc)
- Community &amp; Support: [forum.badsector.cc](https://forum.badsector.cc)
- License: [Proprietary](LICENSE)
