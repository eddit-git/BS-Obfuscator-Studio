# Compatibility & Best Practices

BS-Obfuscator Studio is engineered for real-world commercial .NET software:

- **Target Frameworks:** `.NET Framework 4.6 - 4.8.1`, `.NET 6`, `.NET 8`, `.NET 9`, `.NET 10`
- **App Types:** WPF, WinForms, Console, Windows Services, Class Libraries (`.dll`)

## WPF Data Binding Best Practices
When aggressive Symbol Renaming is enabled, standard CLR property names are renamed, which can break XAML `{Binding PropertyName}` lookups.

Recommended patterns:
1. Mark ViewModel classes with `[Obfuscation(Exclude = true, ApplyToMembers = true)]`, **or**
2. Inherit bindable row ViewModels from `Dictionary<string, object>` and bind via `{Binding [Key]}` (indexer resolution on `mscorlib` is immune to renaming).

## Generic & Reflection-Sensitive Types
- Annotate reflection-invoked entry points or serialization DTOs with `[Obfuscation(Exclude = true, ApplyToMembers = true)]`.
- Keep P/Invoke `[DllImport]` declarations in dedicated static native helper classes.
- For WPF icons bundled in `<Resource>`, reference them with full pack URIs:
  `pack://application:,,,/<AssemblyName>;component/Resources/<icon>.ico`
