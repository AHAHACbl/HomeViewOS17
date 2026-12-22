# Uniform & entry-point quick reference (generated from LLVM metadata)

Full machine-generated dump: `uniforms_and_entries.txt` (one section per selected .ll in `ir/`).
Per-library module/entry inventory (all 32 metallibs extracted, 849 modules): `metallib_ir_inventory.json`.
Raw AIR bitcode disassembly: `ir/<library>__<source_filename>.ll`.
Readable pseudo-C: `pseudo/<library>__<source_filename>.txt` (heuristic; verify against .ll for edge cases).

## Sampler-state constants found in key QuartzCore shaders
| sampler var | i64 value | usage |
|---|---|---|
| `__air_sampler_state.4` | 34901797601036873 = `0x7bff0000084a49` | glass background source_texture: normalized coords, linear + mipmap/trilinear, explicit LOD sampling |
| `__air_sampler_state.1` | 34901797601020489 = `0x7bff0000080a49` | glass foreground / SDF texture / WeatherUI: normalized, linear, no LOD control |
| `__air_sampler_state.2` | 34901797601028681 = `0x7bff0000082a49` | chromatic_aberration / simple_rim / generate_noise_kernel |
| `__air_sampler_state.3` | 34901797601017856 = `0x7bff0000080000` | brim/rim/outline/SDF-gen (texel offset sampling) |
| IconRendering/DesignLibrary | 34901797601053184 = `0x7bff0000088a00` | stitchable layer effects |
| DimensionalAnalog | 34901797600561737 = `0x7bff0000010a49` | repeat-address material samplers |
| ResponsiveArt / SiriUICore | 34901797601053257 = `0x7bff0000088a49` | half-float compute / nearest-or-linear clamp |
