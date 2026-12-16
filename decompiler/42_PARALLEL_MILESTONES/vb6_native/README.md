# Native VB6 lab (local, authorized)
Product identification information is not proof of entitlement or an installer; no product ID, key, license file, installer or compiler is committed. Use an existing authorized VB6 installation, preferably SP6, in an isolated Windows VM. The script does not install or activate VB6, modify registry licensing, or run the original application.
From this directory on Windows, use PowerShell:
```powershell
.\run_native.ps1 -VB6Exe 'C:\Program Files (x86)\Microsoft Visual Studio\VB98\VB6.EXE' -EvidenceDir 'C:\Lab\sorteio-native-check-01'
```
Requires Python and a new evidence directory. The native project contains only three existing partial helpers and twelve independent smoke checks; it does not implement or run the complete original forms, invoke COM/SQL, or alter authorization. A PASS demonstrates only compiler and helper execution; not one of the 1470 original evaluations and not certification. The preparation CI is platform independent and does not execute VB6. Before sharing evidence, review compiler logs and remove any personal paths or other private information.
