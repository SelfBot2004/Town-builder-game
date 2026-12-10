# Risks, Failure Recovery and Quality Assurance

## 1. Reliability rules
- No major system fails silently.
- No ordinary failure permanently softlocks a save.
- Automated decisions respect player authority, policy and budget.
- A blocked project has an explanation and recovery path.
- Simulation correctness is independent of rendering frame rate and visual LOD.
- Offline progress is bounded and validated.
- Save data is recoverable wherever practical.
- A successful build alone is not sufficient evidence of completion.

## 2. Failure-mode register

| Failure | Detection / feedback | Recovery |
|---|---|---|
| Town insolvency | Treasury forecast, unpaid costs and deficit alerts | Spending controls, reprioritisation, tax/fee review, restructuring or recovery funding |
| Material shortage | Project input shortage and supplier status | Alternative suppliers, imports, production expansion or rescheduling |
| Ineffective/unavailable leader | Missed duties, poor results, stalled proposals | Watchdog, reassignment, replacement, succession and handover |
| Duplicate/looping projects | Duplicate objective and resource-reservation checks | Deduplicate, cancel safely, restore reserved funds/materials |
| Blocked construction | Access, parcel or utility obstruction reason | Replan, acquire alternate land, reroute access or pause with reason |
| Utility overload/outage | Capacity alarms and affected-building list | Load management, repairs, backup, emergency priority and upgrades |
| Traffic deadlock | Route failure, queue growth, blocked critical access | Reroute, traffic control, network upgrade or player intervention |
| Conflicting policies | Policy validation and proposal conflict | Apply authority hierarchy; central arbitration |
| Population decline | Migration, vacancy, employment and affordability trends | Housing/economic/service recovery proposals |
| Settlement merger error | Connectivity validation and merger audit | Reject invalid merge or restore pre-merge mapping |
| Save corruption | Integrity, version and reference validation | Last known-good backup and safe recovery mode |
| Offline clock anomaly | Negative or implausible elapsed time | Clamp/reject elapsed time and explain correction |
| Offline runaway growth | Invariant, cap and balance checks | Bounded catch-up, analytical caps and safe checkpoint rollback |
| Missing visual asset | Catalogue/asset validation | Tracked temporary placeholder; simulation remains functional |
| World discontinuity | Chunk-edge and persistent-seed checks | Deterministic boundary generation and stored terrain overrides |

## 3. Governance safeguards
Leaders cannot exceed delegated spending/decision authority or silently override player restrictions. Town-wide policy overrides district policy. Shared infrastructure proposals require coordination. Unique project goals and resource reservations prevent duplicates. Projects cannot restart indefinitely without changed conditions or an explicit reason. Central arbitration prevents permanent departmental deadlocks. Significant decisions and commitments are logged. Leader replacement safely hands over projects, records and commitments.

## 4. District and settlement invariants
- Every developed parcel has exactly one primary administrative district unless a documented exception is supported.
- Zoning remains independent of district type.
- Boundary edits cannot delete or duplicate buildings, residents or businesses.
- Building assignment follows a stable parcel/anchor rule.
- Merge/split operations preserve stable IDs and historical records where appropriate.
- A road alone cannot trigger settlement merger.
- Merger requires continuous built-up geography under a defined rule.
- Original names, centres, landmarks and local identities remain accessible after merger.
- Policy hierarchy is deterministic and testable.

## 5. Automated test programme

### Unit tests
Economy arithmetic, taxes, costs, budgets and caps; material input/output and inventory conservation; population/migration; building capacity, footprint and lifecycle; utility capacity/coverage; road connectivity and route costs; district boundary operations and policy resolution; leader authority/proposal validation; save serialization/schema/migration; offline elapsed-time validation and catch-up bounds.

### Integration tests
Construction consumes funds/materials correctly; production depends on inputs/staffing; population responds to housing/jobs/affordability/services; outages affect buildings and recovery restores service; district administrators coordinate with central departments; governance proposals create valid projects and log outcomes; traffic/freight connect suppliers and customers; settlement merging preserves references; save/load preserves authoritative state.

### Stress and long-duration tests
Many households/buildings/businesses/vehicles; high density and multiple settlements; material and supplier failures; tax collapse and recovery; population boom/decline/migration shock; leader vacancy/incompetence/conflicts; long unattended simulation; long offline absence and interrupted catch-up; repeated save/load/migration/recovery; repeated expansion and chunk streaming.

### Physical-device tests
Install, launch, save, load and resume on target Android class; sustained frame-time, CPU, GPU, memory and thermal profiling; low-memory and background/foreground behaviour; battery/storage use; phone UI readability and touch interaction. Performance degradation must not corrupt or alter authoritative simulation results.

## 6. Definition of done
A system is complete only when intended behaviour/data ownership are documented; normal, boundary and failure cases are tested; dependencies are verified; save/offline behaviour is covered where relevant; performance is profiled; device tests pass where required; limitations/issues are recorded; and roadmap status is updated with evidence.

## 7. First-slice acceptance
A persistent settlement can be created/saved/loaded; expansion/reload preserves terrain/buildings; roads provide valid access; construction consumes resources and respects blockers; economy/population respond to conditions; an autonomous leader makes bounded useful decisions; one district can be edited safely; offline progress is bounded; player can inspect events while away; app remains stable on target Android class.