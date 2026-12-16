---
summary: Quick copy-paste Python command to launch the ArcGIS Pro MCP Bridge inside ArcGIS Pro's Python window
tags:
  - tools
  - gis
  - arcgis-pro
  - mcp
aliases:
  - ArcGIS Pro MCP Command
  - pro_bridge
updated: 2026-12-16
---

# ArcGIS Pro MCP Bridge — Quick Launch

Jalankan **1 kali per sesi** di **Python Window** ArcGIS Pro (*Analysis → Python*):

```python
p = r"C:/Users/nassb/MCP-ArcGISPro/pro_bridge.py"
exec(open(p).read(), {"__file__": p})
```

> [!tip] Catatan Penting (`__file__`)
> Gunakan **double underscore** `"__file__"` (bukan `"_file_"`) agar modul tambahan (*hardening*, *recipes*, dan *socket transport*) di folder `MCP-ArcGISPro` ikut termuat otomatis.

## Menghentikan Bridge

Jika perlu menghentikan bridge di tengah sesi ArcGIS Pro:

```python
_bridge_active = False
```

## Referensi Terkait
- Script bridge: `C:/Users/nassb/MCP-ArcGISPro/pro_bridge.py`
- IPC folder: `~/.arcgis_mcp` (`command.json`, `result.json`)
- Setup mesin: [[environment]]
- Proyek GIS aktif: [[02-projects/studio-cilaki-45/overview|Studio Cilaki 45 Overview]]
