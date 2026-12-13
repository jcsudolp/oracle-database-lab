# Laboratorio 7 — Subsanación documental

**Alumno:** E021
**Fecha:** 13/12/2026
**DBID:** 1509902213

## 1. Incidencia documental

Seis registros complementarios obtenidos mediante SQL*Plus
carecen de la cabecera normalizada exigida por el verificador.

Los originales se conservan sin modificar. Se realizaron
comprobaciones posteriores con la cabecera oficial del laboratorio.

## 2. Correspondencia entre registros

| Registro original sin cabecera | Comprobación posterior |
|---|---|
| [C08 — Diagnóstico](lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt) | [Recuperación histórica](lab7/evidencia/casos/20261213T173601Z_C08_recuperacion_historica.txt) |
| [C17 — Diagnóstico](lab7/evidencia/casos/20261213T150040Z_C17_diagnostico_complementario.txt) | [Recuperación AWR](lab7/evidencia/casos/20261213T173641Z_C17_recuperacion_historica.txt) |
| [INC-606 — Arreglo](lab7/evidencia/incidentes/20261213T154743Z_INC-606_arreglo.txt) | [Comprobación posterior](lab7/evidencia/incidentes/20261213T173358Z_INC-606_comprobacion_posterior.txt) |
| [INC-607 — Arreglo](lab7/evidencia/incidentes/20261213T161550Z_INC-607_arreglo.txt) | [Comprobación posterior](lab7/evidencia/incidentes/20261213T173436Z_INC-607_comprobacion_posterior.txt) |
| [INC-610 — Diagnóstico](lab7/evidencia/incidentes/20261213T171058Z_INC-610_diagnostico.txt) | [Recuperación histórica](lab7/evidencia/incidentes/20261213T173921Z_INC-610_recuperacion_historica.txt) |
| [INC-610 — Arreglo](lab7/evidencia/incidentes/20261213T171305Z_INC-610_arreglo.txt) | [Comprobación posterior](lab7/evidencia/incidentes/20261213T173515Z_INC-610_comprobacion_posterior.txt) |

## 3. Alcance y limitaciones

Las comprobaciones posteriores acreditan el estado corregido
de los tres incidentes.

La recuperación histórica de C17 permite consultar información
conservada en AWR.

Las recuperaciones de C08 e INC-610 no permiten reconstruir
íntegramente los diagnósticos originales.

No se han añadido cabeceras retrospectivas ni se han modificado
los scripts oficiales de verificación.

## 4. Estado de las validaciones

- Casos evaluables completados: 10/10.
- Fases experimentales completadas: 60/60.
- Validaciones de los casos: 35/35.
- Incidentes personalizados resueltos: 3/3.
- Validaciones de los incidentes: 12/12.
- Referencias locales de las respuestas: 94/94.

Persisten seis fallos D6 relativos a los registros originales.
Las comprobaciones posteriores no eliminan automáticamente
estos incumplimientos documentales.

## 5. Integridad SHA-256 de los registros originales

```text
d2930967bbaf52e8224fd5f016d397bc3e00d9354d676856450adc27ce1a91ed  docs/bitacora/lab7/evidencia/casos/C08_diagnostico_complementario_20261213.txt
ab174a6708e9ef856f5469aeda67c8fd02776b9d3f5c6a5d558b5aa74ede9c00  docs/bitacora/lab7/evidencia/casos/20261213T150040Z_C17_diagnostico_complementario.txt
4abca71e780ddb9023d07ef777302e4f1b4a9268d24a6cc93e5481d13bd6c0e2  docs/bitacora/lab7/evidencia/incidentes/20261213T154743Z_INC-606_arreglo.txt
1119fb56543a1c452a856ec2df886f49c07f36d0efde15fa06d7293f921e9063  docs/bitacora/lab7/evidencia/incidentes/20261213T161550Z_INC-607_arreglo.txt
88132bc6e0091cc199b25b73f5c1f1cb2565103eb59993c65a80a0d1113a76a6  docs/bitacora/lab7/evidencia/incidentes/20261213T171058Z_INC-610_diagnostico.txt
a2e98919c81e1e92ebe77f182049914de3b5a6c4381b8c2567c82776ccf25612  docs/bitacora/lab7/evidencia/incidentes/20261213T171305Z_INC-610_arreglo.txt
```
