# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3533 at 67bfd4d)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 313 changed lines since `c5393aa`. Every changed passage of the README was checked: the new definition of semisimplicity with 2.1 (f), (g); the tame exponent of 8.4, now defined through Tau Ceti's Kummer character; the new *In standard terms* paragraphs in 1.2, 1.5, 2.3, 5.1, 6.4, 8.3, 8.4 and 9.1; the re-pointed citations of Layer 10; and the derivation moved from 7.3 into the route of 10.4. They were checked against the cited sections at this head and on main, against the libraries at the pins, and against the merge base as the record. No finding: two small corrections (a sentence of the description that this head contradicts about CrystallineRepresentationsAndKisinModules Layer 7, and the wording of the new sentence in 1.2) and one format note, none blocking; one scope fact is listed for the human reviewers.

## C01 — The description says that Layer 7 of CrystallineRepresentationsAndKisinModules keeps its six sections and that its numbers stay valid, but at this head that roadmap has no Layer 7

This roadmap on main cited that layer (§7.2 (b)–(d), (g), §7.3 (b), (c), §7.4 (b), (c)) in the Conventions, 10.3, 7.3 and the list of results taken from other roadmaps. A reader of the description would take the re-pointing done here as optional, when the old numbers no longer resolve. At this head the README of CrystallineRepresentationsAndKisinModules has headings for Layers 1–6 only, and the family index (`TauCetiRoadmap/ShortGRH/README.md`) says that roadmap has no comparison layer. This README's new citations (§3.1 (a), §3.4 (h), (i), §3.5 (d)–(f), §3.7 (g), (h)) all resolve and state what they are cited for.

The sentences "Layer 7 keeps all six sections and 29 statements under their numbers and titles" and "the numbers of Layer 7 stay valid as well" would be accurate as: "Layer 7 is dissolved: its statements stand in the sections that introduce the objects, and the roadmaps that cited it, among them GaloisRepresentationsOfUnitaryEigenforms (Conventions, 10.3, 10.4), cite those sections." Whether that roadmap must restore the layer under its ids is for its own review.

## C02 — Read literally, the new sentence in 1.2 says a killing polynomial that equals the characteristic polynomial forces `r(s)` to be non-derogatory, which is false

The sentence (lines 206–207) says that a monic polynomial of degree `n` that kills `r(s)` "is the characteristic polynomial of `r(s)` only where `r(s)` is non-derogatory". For `r(s) = I₂` the polynomial `(X − 1)²` kills `r(s)` and is its characteristic polynomial. What is true, and what 4.1 needs, is that the killing condition forces the characteristic polynomial exactly where `r(s)` is non-derogatory: at `I₂`, `(X − 1)(X − 2)` also kills it. Writing "is forced to be the characteristic polynomial of `r(s)` only where …" says this.

## N01 — 8.4 reads `TauCeti.inertiaKummerCharacter` "for the local field `E_w` with algebraic closure `ℚ̄_p`", but the declaration is stated on `AlgebraicClosure K`

A clause saying that the value is transported along an `E_w`-isomorphism `ℚ̄_p ≅ AlgebraicClosure E_w`, on which it does not depend (it is `σ(α)/α`), would tell an implementer what to formalise (line 1550).

## Questions for the author

- In 1.2, is there a representation satisfying the hypotheses of 4.1 at which `r(s)` is derogatory for infinitely many Frobenius data? The new sentence says non-derogatoriness "need not hold at all but finitely many places". That is clear for representations outside those hypotheses, such as the trivial one. Inside them (a torus with free exponents near `1`, diagonal matrices in the span) I found no instance, and the motivation for the filter rests on one.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result | Change |
|---|---|---|---|---|
| Conventions: semisimple = Mathlib's notion; in char 0 the trace-form criterion | char 3, trivial rank 3; `ℚ`, `ℤ/2` by swap; `ℚ`, `ℤ` by `U = [[1,1],[0,1]]` | trivial: complements exist, `tr(1·1) = 3 = 0`; swap: Gram `diag(2,2)`, det `4`; `U`: Gram `[[2,0],[0,0]]`, `⟨e₁⟩` uncomplemented | agrees with 2.1 (f), (g), 10.1 (c) | none |
| 2.1 (f), any field | char 2, `n = 1` trivial; char `p`, `U` | `tr(1) = 1 ≠ 0`, semisimple; for `U`, `N = U − 1` has `tr(N) = tr(N²) = 0`, degenerate, so (f) asserts nothing | holds | none |
| 2.1 (g), char 0 | `ℚ`, swap; `ℚ`, `U` | swap: nondegenerate, `ℚ² = ⟨(1,1)⟩ ⊕ ⟨(1,−1)⟩`; `U`: degenerate, not semisimple | both directions hold | none |
| 2.1, library paragraph | Tau Ceti `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation`, regular trace form pair; Mathlib iff | `[CharZero k]`, finite-dimensional, monoid; trace of `L_{xy}`; iff under `[CharZero K]` | names and hypotheses as stated | none |
| 2.3, *In standard terms* | `n = 0`; `n = 1`, `G = ℤ/2`, `T = (1, −1)` | `n = 0`: `X_g` gives `T = 0`; `n = 1`: `T(g)T(g) − T(1) = 0`, `ρ` = sign; §1.2 there needs `d ≥ 1`, handled | consistent with IntegralHecke §§0.2, 0.5, 1.2 | none |
| 1.2, new sentence | `r(s) = I₂` | `(X−1)²` kills and is the charpoly; `(X−1)(X−2)` kills, is not; cyclic `r(s)`: minimal = charpoly | literal reading false, intended reading true | C02 |
| 1.5, new paragraph | 6.3 (a); 6.4 (a), (c) | 6.4 (a): `r′|_N` attached to `P` along `N ⊆ G_E`; 6.3 (a): bound on a filter member chosen per `η` | consistent | none |
| 5.1, new sentence | theta lift of 7.1, `s > n` | `Q = P·Π(X − θ_l)` at almost all split `w`, so base change has character summands, not cuspidal; 10.6 (b): `Z` finite, uncontrolled | true | none |
| 6.4, AG2.6 rank one | `θ(x) = Π σ(x)^{−n_σ}`; `‖·‖` over `ℚ` | `χ_∞ = Π σ^{n_σ}`, so AG2.0 `a_τ = −n_τ`, HT `{−n_τ}` with `HT(ε) = −1`; `‖·‖`: `a = −1`, jump `−1` | matches 6.4 (e) | none |
| 8.3, new paragraph | PotentialAutomorphyInfrastructurePartII §4.1 | `ψ̄` the `α`-eigenspace, `s̄` the others; Hensel splitting of lifts; `r̄|G_F` absolutely irreducible | as stated | none |
| 8.4, `κ_A` and its presentation | `π ∈ E` uniformiser at `w`, `z^m = π`, `s ∈ I_A` | `(s(z)/z)^m = s(π)/π = 1`; `e(s(z)/z) = j(s)(e(z))/e(z)` by `coe_inertiaKummerCharacter_apply` | well defined, independent of `π`, `e` | N01 |
| 8.4, fundamental character, `q_w`-power ambiguity | `E_w = ℚ_p`, `h = 1, 2` | `h = 1`: `m = p − 1`, `p ≡ 1`, `a` unique; `h = 2`: `a ↦ pa` mod `p² − 1` (`ω₂`, `ω₂^p`); niveau `h·[k_w : 𝔽_p]` | true | none |
| 9.1, `ζ_ℓ` in every stabiliser | `ℓ = 2` (`−1`), `ℓ = 7` | `ζζ̄ = 1` so `ζI ∈ U(n)(E)`; central unit, so in `gK₀g⁻¹` for all `g`; order `ℓ` violates §3.4's hypothesis | true | none |
| 10.1 (a), (b) | merge base against head | same content; "sense of the Conventions" replaced by the trace form; equal to 2.1 (f), (g) | record kept | none |
| 10.2, definition and route (b) | continuous semisimple `r₀` | "usual sense" is now the Conventions' notion; semisimple gives semiprime span, conjugacy by 2.1 (b) | unchanged content | none |
| 10.3 (b), re-pointed citations | CrystallineRepresentationsAndKisinModules at this head | §3.1 (a) comparison ⇔ `MaxAdmissible`; §3.5 (d)–(f); §3.7 (g), (h) `β = r_D`; §3.4 (h) jump `u` = weight `−u` | all resolve | none |
| 10.4 route (b), Satake | `n = 2`, `j = 1`; general `j` | `t₁ = q^{1/2}e₁(α)`, coefficient `−q^{1/2}e₁`; exponent `j(j−1)/2 + j(n−j)/2 = j(n−1)/2` | `H_{q,n}(t) = Π(X − q^{(n−1)/2}α_i)` | none |
| 10.4 route (c), weights | `n = 2`, `λ_v = (3, 1)` | `a = −w₀λ = (−1, −3)`: HT `{0, −3}`; `J_κ(Φ_v) = {−3, 0}`; other embedding `{4, 1}` | match | none |
| Headline 7.3 | `n = 1` | 1.6 (c): `θ(ϖ) = −P_w(0) = t₁`; `X − ι(t₁)` kills `r(Frob)`; jumps `{−κ_v}` at `Φ_v`, `{κ_v}` else, as 6.4 (e) | consistent | none |
| Headline 8.2 | `n = 1`, character `ξ₀` | `θ = ξ₀` on `E_w^×` by 1.6 (c); `X − ι(ξ₀(x))` kills `Art(x)` by 6.4 (e) | consistent | none |
| Headline 5.9 | `Z = ∅` | unchanged; the new 5.1 sentence matches 6.4's use of `Z = ∅` | unchanged | none |
| Headline 9.1 (b) | `Δ = 1` | `Ψ = c·id`; the change adds commentary only | unchanged | none |

- Source locators checked against a text: none added by the change; its citations are roadmap sections and library declarations. The seeded targets in the change (1.2, 5.1, 6.4, 10.1, 10.3) are in the table.
- Library declarations opened at the pins (8): Mathlib `Representation.IsSemisimpleRepresentation` (`Mathlib/RepresentationTheory/Semisimple.lean:34`), `Representation.isSemisimpleRepresentation_iff_isSemisimpleModule_asModule` (`:37`). Tau Ceti `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation` (`TauCeti/RepresentationTheory/Semisimple.lean:63`), `TauCeti.isSemisimpleRing_of_nondegenerate_regularTraceForm` (`TauCeti/RingTheory/Semisimple/Trace/Form.lean:83`), `TauCeti.isSemisimpleRing_iff_nondegenerate_regularTraceForm` (`:115`), `TauCeti.inertiaKummerCharacter` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean:173`), `TauCeti.coe_inertiaKummerCharacter_apply` (`:186`), `TauCeti.inertiaKummerCharacter_eq_of_isUniformizer` (`:319`).
- Cross-roadmap citations resolved (21): CrystallineRepresentationsAndKisinModules §3.1 (a), §3.4 (h), (i), §3.5 (d), (e), (f), §3.7 (g), (h) at this head; IdelicReciprocityCountsAndCyclotomicClassGroups §1.3 (a), (b); AdelicUnitaryGroupsAndAlgebraicModularForms §6.1. On main: AutomorphicGaloisRepresentationsPartII AG2.0 (two items) and AG2.6 (Nonselfdual de Rham comparison at `ℓ`); IntegralHeckeAndGaloisDeterminants §§0.2, 0.5, 1.2; PotentialAutomorphyInfrastructurePartII §§3.4, 4.1; PadicLocalLanglandsForGL2Qp §0.3. Internal: 6.3 (a), 6.4 (a), (c), (d), 10.6 (b). No citation of CrystallineRepresentationsAndKisinModules Layer 7 remains in this README.
- Record against the merge base: no heading removed or retitled. The lettered statements of every section are kept, and 2.1 (f), (g) are new. The numbered derivation after 7.3 moved, step by step, into the route of 10.4; no roadmap on main or at this head cites its steps.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 50 roadmaps, 248 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` is unchanged by the pull request (no declarations; its docstring names the headlines not statable at the pins, still accurate). `lake env lean` exits 0 with no messages.
- Downstream use: not run (review of a change).
- Overlap check: read RiemannHypothesisForDirichletLFunctions/BaseChangeAndGaloisRepresentationsForUnitaryGroups, CongruencesOfTwistedThetaLifts, IdelicReciprocityCountsAndCyclotomicClassGroups and AutomorphicGaloisRepresentationsPartII. Nothing shared: 2.1 (f), (g) and the 8.4 presentation are owned here and cited by CongruencesOfTwistedThetaLifts. The Kummer character is Tau Ceti's, and IdelicReciprocity §1.4 states tame generators, not `κ_A`.

Source independence: changed passages only; 9 passages compared with 7 texts (CrystallineRepresentationsAndKisinModules §§3.1, 3.4, 3.7; AutomorphicGaloisRepresentationsPartII AG2.6; PotentialAutomorphyInfrastructurePartII §§3.4, 4.1; PadicLocalLanglandsForGL2Qp §0.3; IntegralHeckeAndGaloisDeterminants §§0.2, 0.5, 1.2; the Tau Ceti docstrings of `Tame/Character.lean` and `Trace/Form.lean`). None shared beyond forced mathematics, and no literature locator was added. Largest share `[ShortProof]`, 44 of about 60 locators. Arrangement not compared: no layer added, removed or reordered.

Research link: Layers 6–8 adapt Chenevier–Harris (2013, Theorem 3.2.3), Labesse (2011, Corollary 5.3), Barnet-Lamb–Gee–Geraghty–Taylor (2014, Theorem 2.1.1) and BLGGT's local–global compatibility (2014, Theorem 1.1) to definite unitary groups. Layer 10 reads the results through those standard theorems (README *Origin* lines of 6.4, 7.3, 8.2; README only).

## Not verifiable

- The literature locators of the seeded targets outside the change (1.6, 2.2, 2.4, 3.3, 4.3, 5.4, 5.6, 6.1, 8.1, 8.2): untouched and unaffected, outside a review of the change; the sources cache holds no text of this roadmap.
- `[ShortProof]`, cited by source path in every section: no copy is available, so it was not opened.

## Source issues

- none

## For the human reviewers

- Scope: the route is `[ShortProof]`, a machine-checked proof cited by source path in every section (Conventions table), not a refereed publication; the stated goal is the Riemann hypothesis for Dirichlet `L`-functions (README, first sentence). Unchanged here.
- Not tested: `[ShortProof]`, the source with the largest share of locators, was not read. The change adds or reorders no layer, so the arrangement check did not apply.
