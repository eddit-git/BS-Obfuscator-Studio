# 24-Layer Protection Architecture

BS-Obfuscator Studio processes .NET assemblies through four structured stages built on `dnlib`. Every layer can be enabled, tuned, or saved to a reusable Cloud Preset.

## Column 1: Renamer & Asset Protection
1. **Symbol Renamer (7 Charsets):** Renames types, methods, fields, properties, and parameters using selectable character sets (Invisible, Mixed, Unicode, Confusable, Hex, Short, Custom).
2. **3-Gate ARX String Encryption:** Encrypts string literals using Add-Rotate-XOR transformations with per-build randomized keys and runtime-only decoding.
3. **`.pak` Encrypted Resource Vault:** Packs embedded resources into an encrypted `.pak` container loaded transparently at runtime.
4. **Strip PDB & Debug Metadata:** Removes local build paths, source line maps, and compiler debug attributes.
5. **Namespace Flattening:** Collapses internal namespace hierarchies to hide project structure.
6. **Attribute Scrubbing:** Strips non-essential compiler and custom metadata attributes.

## Column 2: Control Flow & Mathematical Obfuscation
7. **Switch Control Flow Flattening (CFF):** Rewrites linear basic blocks into a state-machine dispatcher driven by a `switch` table.
8. **EH-Safe Opaque Predicates:** Injects runtime-invariant branches that respect `try/catch/finally` exception handler boundaries.
9. **Junk IL Blocks:** Inserts unreachable and semantically neutral IL sequences to disrupt pattern-based decompilers.
10. **Constant Melting:** Splits integer and numeric constants into multi-instruction runtime expressions.
11. **Mixed Boolean-Arithmetic (MBA) + `sizeof()`:** Replaces straightforward arithmetic and boolean operations with equivalent MBA identities combined with IL `sizeof` evaluation.
12. **Stack Confusion:** Reorders evaluation stack usage without violating CLR verification rules.

## Column 3: Calls & Metadata Hardening
13. **Reference Proxy:** Routes static and instance calls through generated proxy stubs.
14. **`ldftn + calli` Indirection:** Replaces direct `call` instructions with function-pointer indirect invocations.
15. **Dynamic `.cctor` Delegates:** Initializes call dispatch tables dynamically inside type static constructors.
16. **Anti-De4dot Markers:** Injects defensive metadata structures that halt common automated deobfuscators.
17. **Custom Watermark:** Embeds a signed build watermark for leak tracing.
18. **Metadata Guard:** Hardens token tables against naive dumping tools.

## Column 4: Runtime Shield & Single-EXE Packer
19. **RAM-Safe Anti-Tamper (SHA-256):** Verifies binary integrity at runtime without breaking in-memory `Assembly.Load(byte[])` execution.
20. **Anti-Debug:** Detects attached managed and native debuggers at startup and during execution.
21. **Anti-Dump:** Hardens in-memory PE headers to deter memory dumping utilities.
22. **Single-EXE DLL Packer:** Compresses and embeds dependent `.dll` libraries into a single standalone `.exe`.
23. **Caller Guard:** Restricts sensitive internal method calls to verified assembly callers.
24. **Low-Entropy Pass (~3.95) & PE CheckSum:** Balances section entropy to ~3.95 and recalculates the PE optional header CheckSum for clean deployment.
