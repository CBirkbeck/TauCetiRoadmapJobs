# Review of LinearityOfBraidAndArtinGroups (pull request #7219 at 9aa30ab)
**Verdict:** accepted

**Summary.** Accepted: the citation repair supplies the root-sign facts at the required integral generality, with no new finding. The title and description accurately describe this folder's addition and its headline results. There are no small corrections and one carried-forward format note, none blocking; the metadata point remains deferred. No new question requires a human decision.

## N01 — The needs line of §5.1 still omits §4.1

In `TauCetiRoadmap/LinearityOfBraidAndArtinGroups/README.md`, line 607, adding §4.1 would identify the arbitrary-positive-braid inclusion used at lines 576–580. Section 4.1 states that inclusion at line 438; §4.4 already depends on it, so this changes no dependency order.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: §2.1, lines 154–156 and 184–185, and the supplier contract, lines 780–781, cite RootSystems §1.5 and transport through §1.4.
- C02 — not repaired: deferred (D01).
- N01 — not repaired: §5.1's needs line still lists §§1.2, 2.3, 4.3, 4.4 without §4.1; retained as N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.1 root-sign dichotomy | A₂, rank one, empty index | A₂: Φ = ±{(1,0),(0,1),(1,1)}; union has 6 elements, intersection 0. Rank one: ±1. Rank zero: ∅ = ∅. | agrees with §1.5 | cite supplier |
| §2.1 simple reflection permutes other positive roots | A₂ with s₁(a,b) = (−a+b,b); rank one | s₁(0,1)=(1,1), s₁(1,1)=(0,1); s₁(1,0)=(−1,0) excluded. Rank one: ∅ maps to ∅. | permutation holds | cite supplier |
| §2.1 integral comparison | A₂, integer inclusion c | c(s₁(0,1))=(1,1)=s₁(c(0,1)); Gram entry −1 = 2(−1/2); coefficient signs unchanged. | normalization agrees | cite §1.4 |
| §5.1 inclusion used in the proof (N01) | rank-one positive monoid, x=σ², C₁={0}, C_s=ℕ≥1 | x+C₁={2} ⊆ ℕ≥1=C_(Lx); L(σ²)=s. For x=1: {0}⊆{0}. | §4.1 supplies the step | N01 |

The rows for untouched statements stand as in the previous review of `28427ac`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | GarsideTheory §5.1 | this PR, README line 607 | yes | κ, length and weak-order comparison |
| 2.1 | RootSystems §1.1 | main, README line 126 | yes | positivity and root orbit |
| 2.1 | RootSystems §1.2 | main, README line 155 | yes | sign/length criterion |
| 2.1 | RootSystems §1.4 | main, README line 257 | yes | injective equivariant integer inclusion; A=2B |
| 2.1 | RootSystems §1.5 | main, README line 293 | yes | sign dichotomy and permutation away from αᵢ |

- Source/ownership passages checked: two changed prose passages against RootSystems §§1.4–1.5; no new external source locator or mathematical target. The remaining seeded sample is unchanged.
- Cross-roadmap citations resolved: all five supplier citations in changed §2.1; the added supplier-contract entry agrees. No Lean declaration changed; the twelve elaborated signatures retain the previously checked binders.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check; none set aside. Independent elaboration succeeded with exactly ten `sorry` warnings.
- Dependency check output: `depcheck: 68 roadmaps, 247 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- PR text: addition of a new roadmap, GarsideTheory supplier, and the representation, faithfulness, exponent and Burau headlines match the files. No section or declaration was removed in the incremental change.
- Outside-folder comparison against the merge base: no changes beyond the three authorized roadmap folders and their record. No fingerprint transition belongs to this folder.
- Filed text: none found.

Overlap check: read RootSystems §§1.1–1.5 and GarsideTheory §5.1; RootSystems owns the root-sign facts, GarsideTheory owns the monoid and lift. The prior overlap audit of RightAngledArtinGroups, SoergelBimodules, GeometricTopology and SurfaceBundlesAndMappingClassGroupsOfSpheres stands unchanged; this repair adds no object.

Source independence: changed passages only — two prose passages compared with one supplier roadmap, RootSystems §§1.4–1.5; only standard mathematical terminology shared. No external source or layer arrangement changed. Previous largest share: paris02, 15 of 31 locators; its independent arrangement assessment stands.

Research link: Layers 2 and 4 are the faithfulness theorems of Krammer (2002) and Bigelow (2001) for braid groups and of Cohen–Wales (2002) and Digne (2003) for spherical Artin groups, in the form Paris (2002) uses to show that Artin monoids inject in their groups. Rests on the README's summary, paris02 §1 and Geneste–Hée–Paris §1.

Scope: mainstream mathematics — Krammer, Ann. of Math. 155 (2002); Bigelow, Geom. Topol. 3 (1999) and J. Amer. Math. Soc. 14 (2001); Paris, Comment. Math. Helv. 77 (2002); Cohen–Wales, Israel J. Math. 131 (2002). Venues verified from the journal headers of the texts and from Crossref records.

## Not verifiable

- No new limitation. Earlier limitations remain: Digne (2003) was attribution-only, and Paris, Krammer and Bigelow (2001) numbering was checked on arXiv versions rather than printed journal pages.

## Source issues

- none

## For the human reviewers

- none
