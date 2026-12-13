# Review of PhiGammaModulesAndIwasawaCohomology (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `382c87f`. Both small corrections of the previous review are repaired, and each repair was checked: the trace-dual declarations now named exist at the pinned Tau Ceti and give the stated equivalence under the stated hypotheses, and the sections now cited for coherent sheaves state them. The remaining changed lines (the three Needs lines of §7.6) are `main`'s own text and resolve. No finding. Accepted, with two small corrections and two format notes, none blocking; nothing is left for a human to decide beyond noting that a decision was applied.

## C01 — Untouched text: the two Needs lines of §7.7 (lines 3171 and 3182) still cite RigidAnalyticGeometry §§6.1–6.3 for coherent sheaves, which the Needs line of §1.1a no longer does

A reader who opens the citation finds G-sites, sheaves on them, the classical presentation and relative compactness, and no coherent sheaf; this is the clause that §1.1a's Needs line (line 655) now corrects, so the README gives two different sections for the same supply. RigidAnalyticGeometry's table of former sections sends coherence and quasi-Stein spaces to AdicSpacesPartIII R3.2–R3.4. The same wording as in §1.1a would do: "RigidAnalyticGeometry §§6.1–6.3 G-topologies, sheaves and rigid spaces; AdicSpacesPartIII §§R3.2–R3.4 coherent sheaves". Both lines are identical on `main`.

## C02 — The description's paragraph "Corrections to `*Needs:*` lines" does not name this roadmap's §1.1a

The paragraph lists, roadmap by roadmap, the Needs lines that "now cite the sections they use", and the description's sentences on this roadmap speak only of §§6.4–6.6 and §6.0. Since this head, §1.1a cites AdicSpacesPartIII §§R3.2–R3.4 (in place of §R3.4, and of RigidAnalyticGeometry §§6.1–6.3 for coherent sheaves), and the supplier contracts name `LinearMap.dualTransferEquiv` for the trace dual. A clause such as "PhiGammaModulesAndIwasawaCohomology §1.1a (coherent sheaves are AdicSpacesPartIII §§R3.2–R3.4), and its supplier contracts name Tau Ceti's `LinearMap.dualTransferEquiv`" would state it. No supplier is gained: AdicSpacesPartIII was cited before.

## N01 — The overview (lines 55–56) cites §§6.4–6.6 by number, the only section numbers in the guide to the layers

"Layer 6 also compares Wach modules with `D_cris` over the open disc and proves Wach's crystallinity criterion" would say the same. Form only.

## N02 — Untouched text: the reference key Berger-Wach-2004 names Wach, although Berger wrote the paper alone

With Wach-1996 beside it a reader may take the 2004 paper for joint work; a key such as Berger-2004 would avoid this, if the author wishes.

## Previous findings

The previous review (at `382c87f`) had no finding. Its remarks at this head:

- C01 (`Module.Dual.traceCompEquiv`) — repaired: "Use Tau Ceti `LinearMap.dualTransferEquiv` and `LinearMap.dualTransferEquiv_apply` in `TauCeti/LinearAlgebra/Dual/Transfer.lean`, at the trace `Algebra.trace F E`, whose multiplication pairing is perfect by `Algebra.isPerfPair_mul_compr₂_trace`".
- C02 (§1.1a cites RigidAnalyticGeometry §§6.1–6.3 for coherent sheaves) — repaired at line 655: "§§6.1–6.3 G-topologies, sheaves and rigid spaces; AdicSpacesPartIII §§R3.2–R3.4 coherent sheaves, dense restrictions, …". The same clause remains in §7.7: C01 above.
- N01 — not repaired (N01 above). N02 — untouched text, stands as N02 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Supplier contract: `Hom_E(V,E) ≃ Hom_F(V,F)`, `f ↦ Tr_(E/F)∘f`, by `LinearMap.dualTransferEquiv` at `Algebra.trace F E` | `E = F`; `F = ℚ`, `E = ℚ(i)`, `V = E`, `f = id`; `V = Eⁿ`, `[E:F] = d`; `E = 𝔽_p(t^{1/p})` over `𝔽_p(t)` | `E = F`: trace is the identity, map is the identity. `ℚ(i)`: `Tr(f(1)) = 2`, `Tr(f(i)) = 0`, nonzero functional. Dimensions `nd = nd`. Inseparable: trace `0`, map `0`, no equivalence | holds exactly under finite separable; the instance asks `FiniteDimensional` and `Algebra.IsSeparable` | none |
| The same, elaborated | a probe file against the two pinned modules | with `[Field F] [Field E] [Algebra F E] [FiniteDimensional F E] [Algebra.IsSeparable F E] [Module E V] [Module F V] [IsScalarTower F E V]`, no finiteness of `V`: the equivalence and `dualTransferEquiv_apply` (value `Tr(f v)`) elaborate, exit code 0 | the README's hypotheses are the declaration's | none |
| §1.1a Needs: coherent sheaves from AdicSpacesPartIII §§R3.2–R3.4 | sections opened at this head | R3.2 Kiehl's theorem (coherent sheaves on a strongly noetherian Tate affinoid are the `M̃`); R3.3 operations on `Coh`; R3.4 quasi-Stein exhaustions, dense restrictions, Theorems A–B | each states what is used | none |
| §1.1a Needs: RigidAnalyticGeometry §§6.1–6.3 "G-topologies, sheaves and rigid spaces" | headings opened | 6.1 G-sites and sheaves; 6.2 classical presentation of the common geometry; 6.3 relative compactness and properness | the gloss now matches the sections | none |
| §7.6 Needs (three lines, `main`'s text): RigidAnalyticGeometry §8.1 and AdicSpacesPartIII §R3.7 | sections opened | §8.1 constructs relative analytification over `Sp A`; RigidAnalyticGeometry has no §8.4 heading and its table of former sections sends §8.4 to AdicSpacesPartIII R3.7; R3.7 is "proper GAGA" with *proper-gaga* (a), (b) | resolve | none |

The rows for the statements the change does not touch stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1a | RigidAnalyticGeometry §§1.1–1.4 | yes | yes: affinoid presentations, tensor products and complete field extension (§1.3), fraction algebras | untouched clause |
| §1.1a | RigidAnalyticGeometry §§6.1–6.3 | yes | yes: G-sites and sheaves, the classical presentation, relative compactness | gloss changed by this head |
| §1.1a | AdicSpacesPartIII §§R3.2–R3.4 | yes | yes: Kiehl's theorem and coherent sheaves (R3.2), operations on coherent sheaves (R3.3), quasi-Stein exhaustions, dense restrictions, Theorems A–B (R3.4) | changed by this head |
| §1.1a | PadicFunctionalAnalysis §§1.3–1.4 | yes | yes: §1.3 finite-dimensional spaces; §1.4 finite Banach modules | untouched clause |
| §1.1a | DerivedModuleAlgebra §1.1 | yes | yes: derived limits of towers | untouched clause |
| §7.6 | RigidAnalyticGeometry §8.1 | yes | yes: absolute and relative analytification over `Sp A`, with universal property and fibre products | `main`'s text |
| §7.6 | AdicSpacesPartIII §R3.7 | yes | yes: analytification of coherent sheaves and proper GAGA | `main`'s text |

- The change: 22 lines of the README; 10 of them (§1.1a's Needs line and the trace-dual paragraph) are the pull request's own, 12 (the three Needs lines of §7.6) are identical on `main`. `Suggested.lean` is unchanged.
- Library declarations opened at the pin: 4 (`LinearMap.dualTransferEquiv`, `LinearMap.dualTransferEquiv_apply` in `TauCeti/LinearAlgebra/Dual/Transfer.lean`; `Algebra.isPerfPair_mul_compr₂_trace` in `TauCeti/RingTheory/Trace/Dual.lean`; `Module.Dual.traceCompEquiv` confirmed absent from the pinned Tau Ceti).
- Cross-roadmap citations resolved: 7 rows above, each section opened at this head (which contains `main`). The supplier contracts' "§8.4 proper GAGA" of RigidAnalyticGeometry resolves through that roadmap's table of former sections.
- Source locators: none added or changed by the diff; none re-read. Of the sampled sections only §1.1a is touched, in its Needs line; its locators (KPX Definition 2.1.3, Lemma 2.1.4) are unchanged.
- Record: no layer or section removed, retitled or renumbered; no heading changed since `382c87f`.
- Outside the folder: every file the pull request changes lies in a roadmap folder that is the pull request's own; nothing else.
- Automatic checks: all passed. Dependency check output: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as the only warning; the file is unchanged, so the one-tactic probe was not repeated.

Overlap check: read PadicHodgeTheory, SelmerIwasawaCohomology, NoncommutativeAndEquivariantIwasawa, WachLatticesOverTheCyclotomicTower; nothing shared (the change adds no object). The one other open pull request that touches this roadmap (marking the core roadmaps) merges cleanly with this head.

Source independence: changed passages only; 2 passages (§1.1a's Needs line, the trace-dual paragraph) compared with 0 sources, none shared: both are citations of roadmap sections and library declarations, with no source wording; largest share KPX, 90 of about 120 keyed mentions; contents not compared, the change adding, removing or reordering no layer.

Research link: Layers 3–7 are the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao; Layer 6's Wach modules (Wach 1996, Berger 2004) underlie the Iwasawa theory of modular forms of Lei–Loeffler–Zerbes (2010, 2011). Rests on the README's References and on Berger's and Wach's texts as read.

## Not verifiable

- none in the changed passages. The source locators of the sampled sections (0.3, 0.6, 1.0b, 1.1a, 1.2, 2.7, 3.3, 3.4.1, 5.1, 5.6, 5.7, 7.1, 7.4, 7.5, 7.7) lie outside the change and were not re-read.

## Source issues

- none

## For the human reviewers

- The decision on published theorems leaving the family's roadmaps was applied: §§6.4–6.6 here state what the `Corollary of` lines of WachLatticesOverTheCyclotomicTower 6.4 and 6.5 cite.
