# Ghidra project recovery inventory ? MSVBVM60.DLL

Date: 2026-12-23
Scope: read-only inspection of Ghidra project containers and prior export logs. No project was opened for write, migrated, repaired, or modified.

## MSVBVM60-specific project containers

Two project names were found under D:\\PROJETO-AUDITORIA\\AUDITORIA\\PEOS_SORTEIO:

- ghidra-msvbvm60-original / MSVBVM60_Original_20261223
- ghidra-msvbvm60-recovery2-20261223 / MSVBVM60_Original_Recovery2_20261223

Each .rep directory contains only four small metadata/index files (352 bytes total). Neither contains an idata/00 program database or a ~00000000.db file. These containers do not hold a recoverable Ghidra Program checkpoint.

The separate isolated project at D:\\Ghidra_Loto\\_ghidra_projects\\MSVBVM60_Targeted_NoAnalysis_20261223_R2 does contain a 6,815,744-byte Ghidra database, but it is the controlled -noanalysis import. The recorded single-target probe at 6605B67C found no existing function boundary and correctly emitted NO_EXISTING_FUNCTION_BOUNDARY without decompiling or creating a function. It is not a historical analyzed checkpoint.

## Existing Sorteio.exe projects ? not the DLL checkpoint

Two larger projects exist:

- ghidra-project / Sorteio_PEOS: 10,388,560 bytes in the .rep container.
- ghidra-project-ascii / Sorteio_PEOS: 20,775,989 bytes in the .rep container.

Both program metadata files identify the program as Sorteio.exe. The analysis log explicitly records import of D:/Loto/Sorteio.exe, then loading C:/Windows/SysWOW64/msvbvm60.dll for library symbols/exports, followed by ?Library not saved to project.? The log also says the external library was not found in the project. The exported function inventory has 157 rows (146 Global functions and 11 external MSVBVM60.DLL namespace entries); it is an application-side inventory, not a decompilation of MSVBVM60.DLL.

The ASCII project log records an initial 180-second analysis timeout. The subsequent resume log records successful completion and save of analysis for /Sorteio.exe. The exporter then successfully produced function, call-reference, and defined-string inventories. This project remains potentially useful for caller-side analysis of Sorteio.exe, but it cannot supply the missing internal MSVBVM60.DLL checkpoint.

## Search scope and disposition

The scan found the two MSVBVM60-specific metadata-only projects, the two Sorteio.exe projects, and the two isolated projects under D:\\Ghidra_Loto. No additional .gpr projects were found in the checked locations C:\\Users\\Alex\\Documents, C:\\Users\\Alex\\AppData\\Roaming\\ghidra, D:\\instala??es\\PEOS, and D:\\PROJETO-AUDITORIA\\AUDITORIA.

All historical project folders, database files, lock files, and logs were left untouched. No attempt was made to clear stale locks or repair the metadata-only projects.

## Conclusion

The historical MSVBVM60.DLL decompilation checkpoint remains unrecovered. The next recovery path is to search external backups or prior exported decompilation artifacts, then reconcile any recovered output against the original DLL hash before importing it into a new isolated Ghidra project. Do not repeat full-image auto-analysis on the current host.
