# Review of PhiGammaModulesAndIwasawaCohomology (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 31 lines changed since `61d121e`. The author's one change, the semisimplicity step in the route of §6.5, is now derived from cited sections and the derivation was recomputed; the other changed lines are `main`'s own text, arrived by the merge of `main`, and every declaration and section they name was opened at the pins and on `main`. No finding. Accepted, with two small corrections (both on untouched text) and two format notes, none blocking; nothing is left for a human to decide beyond noting that a decision was applied.

## C01 — Untouched text: `Module.Dual.traceCompEquiv` (Exact supplier contracts, From Tau Ceti, line 3387) is not a declaration of the pinned Tau Ceti

The paragraph tells the reader to use `Module.Dual.traceCompEquiv` and `Module.Dual.traceCompEquiv_apply` in `TauCeti/RingTheory/Trace/Dual.lean`, so a reader who searches for them finds nothing. At the pin that file declares only `isPerfPair_mul_compr₂_trace` and `apply_eq_zero_iff_forall_trace_eq_zero`; the equivalence `Hom_E(V,E) ≃ Hom_F(V,F)` is `(Algebra.trace F E).dualTransferEquiv`, with `LinearMap.dualTransferEquiv` and `LinearMap.dualTransferEquiv_apply` in `TauCeti/LinearAlgebra/Dual/Transfer.lean`. This pull request did not write the paragraph (it is identical on `main`); a separate change would name those declarations instead.

## C02 — Untouched text: the Needs line of §1.1a (line 655) cites RigidAnalyticGeometry §§6.1–6.3 for coherent sheaves, which those sections do not state

A reader who opens the citation finds G-sites, sheaves on them, the classical presentation and relative compactness, and no coherent sheaf. RigidAnalyticGeometry's own scope table gives coherence and quasi-Stein spaces to AdicSpacesPartIII R3.2–R3.4, and §1.1a already cites AdicSpacesPartIII §R3.4 in the same line. The clause is identical on `main`; a separate change would read "§§6.1–6.3 G-topologies and sheaves; AdicSpacesPartIII §§R3.2–R3.4 coherent sheaves, dense restrictions, …".

## N01 — The overview (lines 55–56) cites §§6.4–6.6 by number, the only section numbers in the guide to the layers

"Layer 6 also compares Wach modules with `D_cris` over the open disc and proves Wach's crystallinity criterion" would say the same. Form only.

## N02 — Untouched text: the reference key Berger-Wach-2004 names Wach, although Berger wrote the paper alone

With Wach-1996 beside it a reader may take the 2004 paper for joint work; a key such as Berger-2004 would avoid this, if the author wishes.

## Previous findings

The previous review (at `61d121e`) had no finding. Its remarks at this head:

- C01 (§6.5 used "`V` is Hodge–Tate" with no provider) — repaired: the route now reads "`C⊗V ≅ ⊕_j C(−r_j)`: `V` is de Rham (PadicPeriodRings §7.3), so `grⁱD_dR(V)` … embeds in `(C(i)⊗V)^{G_F}` (§3.3), and Tate's `H⁰` (§1.9) makes the sum … direct".
- C02 (`Module.Dual.traceCompEquiv`) — not repaired, untouched text: C01 above.
- N01 — not repaired (N01 above). N02 — untouched text, stands as N02 above.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.5 route: `C⊗V ≅ ⊕_j C(−r_j)` from de Rham, `grⁱB_dR ≃ C(i)`, Tate's `H⁰` | general `V`, `dim_{ℚ_p}V = m` | `Σ_i dim_F grⁱD_dR = dim_F D_dR = m`; `⊕_i C(−i)⊗_F(C(i)⊗V)^{G_F} → C⊗V` injective since `H⁰(C(k)) = 0`, `k ≠ 0`, and `= F`, `k = 0`; source dimension ≥ `m` = target dimension | isomorphism | none |
| §6.5 route: sign of the twist | `V = ℚ_p(1)`; `V = ℚ_p(−1)` | `D_dR(ℚ_p(1)) = F·t⁻¹e`, jump `i = −1`, summand `C(1)`, README weight `r = −1`, `C(−r) = C(1)`; `ℚ_p(−1)`: jump `1`, `C(−1)`, `r = 1` | agrees with §6.4's convention and the Check `χ(γ)^{−1}` | none |
| §6.5 route: providers | PadicPeriodRings §§7.3, 3.3, 1.9 opened on `main` | §7.3 states crystalline ⇒ de Rham for every `ℚ_p`-space with `G_K`-action; §3.3 states `grⁱB_dR ≃ C_K(i)`; §1.9 states `H⁰(G_K, C_K(i))` is `K` or `0` | each states what is used; all inside the Needs line's ranges | none |
| §5.0 (sampled; Needs line changed by `main`) | `Rlim` of the corestriction tower | DerivedModuleAlgebra §1.1 is "Derived limits of towers" and names `TauCeti.ModuleTower.derivedLimit`; declared at the pin | provider exists | none |
| §0.6 Needs (changed by `main`) | three named declarations | `exact_limOneToHomology_homologyToLim` (Milnor), `subsingleton_limOne_of_isMittagLeffler`, `limSubsequenceEquiv`: all declared at the pin | resolve | none |
| §1.0c Needs (changed by `main`) | AlgebraicVectorBundles Layers 1–2; `FiniteLocallyFreeSheaf` | Layers 1 and 2 exist on `main`; its README maps the labels L0A–L2B onto them; the `abbrev` is declared at the pin | resolve | none |

The rows for the statements the change does not touch stand as in the previous review, of `61d121e`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.6 | NoncommutativeAndEquivariantIwasawa §F.3 | yes, on `main` | yes: F.3 lists arithmeticContinuousCochains with its finite, compact and rational comparisons and countable-tower Milnor sequence, arithmeticHochschildSerre with coherent quotient action, arithmeticLocalDuality | untouched clause |
| §0.6 | ProfiniteCohomology Layers 0–12 | yes, on `main` | yes: Layers 0–12 exist under these numbers (change of groups 6, Shapiro 7, cup products 8 and 12, all degrees 10) | untouched clause |
| §0.6 | PerfectoidTowers P9.0 | yes, on `main` | yes: P9.0 is continuous cochains and inverse limits, with the unit on cochains into an inverse limit | untouched clause |
| §0.6 | DerivedModuleAlgebra §§1.1, S.1 | yes, on `main` | yes: §1.1 derived limits of towers; §S.1 the spectral sequence of a first-quadrant double complex | clause changed by `main` |
| §0.6 | PadicMeasuresIwasawaAlgebras §5.2 | yes, on `main` | yes: compact inverse systems indexed by ℕ or a countably cofinal directed set, and topological Nakayama | untouched clause |
| Layer 1 (opening) | NoncommutativeAndEquivariantIwasawa §F.3 | yes, on `main` | yes: cochains, coherent Hochschild–Serre and duality, as in the §0.6 row | untouched clause |
| Layer 1 (opening) | PerfectoidTowers P9.0 | yes, on `main` | yes: continuous cochains and inverse limits | untouched clause |
| Layer 1 (opening) | DerivedModuleAlgebra §1.1 | yes, on `main` | yes: derived limits of towers | clause changed by `main` |
| §1.0c | AdicSpaces Layer 6 | yes, on `main` (a completed roadmap) | yes: Layer 6 is the adic Fargues–Fontaine curve | untouched clause |
| §1.0c | AdicSpacesPartII §§R0.3, R0.5 | yes, on `main` | yes: R0.3 the completed tensor product; R0.5 completed tensor products of Banach modules | untouched clause |
| §1.0c | AlgebraicVectorBundles Layers 1–2 | yes, on `main` | yes: Layer 1 pullback along morphisms of ringed spaces; Layer 2 flat pullback and base change of internal Hom | clause changed by `main` |
| §1.1a | RigidAnalyticGeometry §§1.1–1.4 | yes, on `main` | yes: affinoid presentations and topology, tensor products and complete field extension (§1.3), fraction algebras | untouched clause |
| §1.1a | RigidAnalyticGeometry §§6.1–6.3 | yes, on `main` | in part: G-sites, sheaves on them and gluing; coherence is not stated there | untouched clause; C02 |
| §1.1a | AdicSpacesPartIII §R3.4 | yes, on `main` | yes: quasi-Stein exhaustions with dense restrictions, dense Banach inverse-system exactness, Theorems A and B | untouched clause |
| §1.1a | PadicFunctionalAnalysis §§1.3–1.4 | yes, on `main` | yes: §1.3 finite-dimensional spaces; §1.4 finite Banach modules | untouched clause |
| §1.1a | DerivedModuleAlgebra §1.1 | yes, on `main` | yes: derived limits of towers | clause changed by `main` |
| §5.0 | DerivedModuleAlgebra §1.1 | yes, on `main` | yes: derived limits of towers, with `TauCeti.ModuleTower.derivedLimit` at the pin | clause changed by `main` |
| §5.0 | ProfiniteCohomology Shapiro (Layer 7) | yes, on `main` | yes: Layer 7 is coinduced modules and Shapiro's lemma | untouched clause, cited by name without the layer number |
| §5.0 | SelmerIwasawaCohomology §§3.1–3.2 (named as consumer, not in the Needs line) | yes, on `main` | yes: §3.1 Iwasawa cohomology; §3.2 Shapiro's lemma for Iwasawa cohomology | untouched sentence |
| §6.5 | PadicPeriodRings §§1.1–1.9 | yes, on `main` | yes: Tate's `H⁰(G_K, C_K(i))` (§1.9), Ax–Sen–Tate (§1.2) | the pull request's own change |
| §6.5 | PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | yes, on `main` | yes: `grⁱB_dR ≃ C(i)` (§3.3), crystalline ⇒ de Rham (§7.3) | the pull request's own change |

- The change: 31 lines; 4 of them (§6.5's route) are the pull request's own, the rest are identical on `main` (the folder's difference from `main` is the same 149 insertions and 5 deletions as before, plus the §6.5 repair).
- Library declarations opened at the pin: 9 (`TauCeti.ModuleTower`, `TauCeti.ComplexTower`, `ComplexTower.exact_limOneToHomology_homologyToLim`, `ModuleTower.subsingleton_limOne_of_isMittagLeffler`, `ModuleTower.limSubsequenceEquiv`, `ModuleTower.derivedLimit`, `AlgebraicGeometry.FiniteLocallyFreeSheaf`, `LinearMap.dualTransferEquiv`, the two declarations of `TauCeti/RingTheory/Trace/Dual.lean`).
- Cross-roadmap citations resolved: 21 rows above, each section opened on `main`. The remaining mentions of DerivedModuleAlgebra §1.T.1 and AlgebraicVectorBundles §§L0A–L2B in the supplier contracts resolve through the maps those two READMEs keep for their former labels.
- Source locators: none added or changed by the diff; none re-read.
- Record: no layer or section removed or retitled; no heading changed since `61d121e`.
- Automatic checks: all passed. Dependency check output: `depcheck: 36 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as the only warning; the file is unchanged, so the one-tactic probe was not repeated.
- Description: its sentences on this roadmap (§§6.4–6.6, the two inputs, Wach 1996, §6.0's Needs clause, no section lost or renumbered, no supplier gained) agree with the head; the repair of §6.5's route changes nothing they state.

Overlap check: read PadicHodgeTheory, SelmerIwasawaCohomology, NoncommutativeAndEquivariantIwasawa, WachLatticesOverTheCyclotomicTower; nothing shared (the change adds no object).

Source independence: changed passages only; 1 passage (the new clause of §6.5's route) compared with 1 source (Berger-Wach-2004, Proposition III.2.2), none shared: the clause is the README's own derivation from PadicPeriodRings; largest share KPX, 90 of about 120 keyed mentions; contents not compared, the change adding, removing or reordering no layer.

Research link: Layers 3–7 are the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao; Layer 6's Wach modules (Wach 1996, Berger 2004) underlie the Iwasawa theory of modular forms of Lei–Loeffler–Zerbes (2010, 2011). Rests on the README's References and on Berger's and Wach's texts as read.

## Not verifiable

- none in the changed passages. The source locators of the sampled sections (0.5, 1.5, 2.8, 3.1, 3.3, 3.6, 5.0, 5.1, 5.3, 6.1, 6.3, 7.1, 7.2, 7.4, 7.5) lie outside the change and were not re-read; of §5.0 only the changed Needs line was checked.

## Source issues

- **Gap** in Berger-Wach-2004 at Définition III.4.1, p. 21: the source defines a Wach module over `B_F^+` without an étaleness condition; it should require that the extension to `B_F` be an étale `(φ,Γ)`-module; affects a stated result; corrected in print at the author's errata, section 2.

## For the human reviewers

- The decision on published theorems leaving the family's roadmaps was applied: §§6.4–6.6 here state what the `Corollary of` lines of WachLatticesOverTheCyclotomicTower 6.4 and 6.5 cite.
