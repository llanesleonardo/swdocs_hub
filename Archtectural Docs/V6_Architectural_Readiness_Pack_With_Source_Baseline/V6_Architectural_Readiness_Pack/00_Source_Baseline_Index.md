# 00 Source Baseline Index

Document ID: ARP-SCAF-V6-SOURCE-INDEX  
Version: 1.0.0  
Status: Included Source Baseline

---

# 1. Purpose

This file records the full V6 CONOPS, SRD, and TSD documents included with the Architectural Readiness Pack.

The Architectural Readiness Pack is not a replacement for the source documents.

It is the architecture baseline layer that organizes, reviews, and freezes the architectural decisions derived from them.

---

# 2. Included Source Documents

| Source Document | Location | Role |
|---|---|---|
| V6 CONOPS | `source-baseline/V6_CONOPS.md` | Defines operational concept, actors, lifecycle, governance, and usage model |
| V6 SRD | `source-baseline/V6_SRD.md` | Defines system requirements and traceability basis |
| V6 TSD | `source-baseline/V6_TSD.md` | Defines technical design, subsystems, architecture decisions, and implementation direction |

---

# 3. Relationship to Architecture Pack

```text
V6 CONOPS
  -> operational intent

V6 SRD
  -> system requirements

V6 TSD
  -> technical architecture

Architectural Readiness Pack
  -> architecture freeze, boundaries, decisions, risks, patterns, review checklist
```

---

# 4. Relationship to Implementation Pack

```text
Architectural Readiness Pack
  -> freezes why the system is shaped this way

Implementation Readiness Pack
  -> freezes exact contracts to build
```

---

# 5. Freeze Rule

The architecture baseline should not be marked accepted unless the source baseline documents and architecture pack are reviewed together.
