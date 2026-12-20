# Review of TorsorPointsAndPairingIncrementsForTateShafarevichClasses (pull request #7619 at f9a3a69)
**Verdict:** accepted

**Summary.** Accepted, with no findings. I checked the mathematics by computation and found no errors: the exponent bounds of Layer 1, the five-way equivalence of 2.2 and its Lean form, the symmetrisation of 2.4, and the descent at p^∞ of Layer 3. Every supplier citation resolves on main and states what it is used for. There are four small corrections: a sentence that misdescribes the manuscript's proof of its Lemma 1.3, a citation for the base change of ampleness, one sentence of the description, and the title. There is also one format note. Two things are left for a human: the licence of the Lean code adapted from OAI26CC, and a spurious prerequisite in the generated merge-order block.

## C01 — The README misdescribes how the manuscript's proof of Lemma 1.3 uses Poincaré reducibility

The paragraph after the route of 2.2 (line 152) says that the manuscript "applies Poincaré reducibility over an algebraic closure of the ground field". This hides the point the roadmap's own route repairs. In the proof of Lemma 1.3 (OAI26TSF, p. 3) the decomposition is taken over k₀ itself. The resulting factors are only simple over k₀, yet the lemma asserts geometric simplicity. The Weil-restriction Check of 2.2 is exactly a k₀-simple variety that is not geometrically simple. The text extraction at that place reads "Over k0" with no bar, while the same extraction keeps the bar of k̄ twelve times elsewhere.

A sentence that would be right: "The manuscript's proof of its Lemma 1.3 applies Poincaré reducibility over k₀, whose factors are simple over k₀ but need not be geometrically simple (the Weil restriction of the Checks above); the route above passes to the endomorphism field, over which 2.3(d) gives geometrically simple factors."

## C02 — The route of (v) ⇒ (i) cites §A2.5 for the base change of ampleness, which §A2.5 does not state

In 2.2, line 150, the route says that base change preserves "ampleness, symmetry and principality by AbelianSchemesAndArithmeticModuli §A2.5". An implementer looking there for the ampleness of the base-changed bundle will not find it. §A2.5 states the base change of polarizations and their degrees (`Polarization.baseChange`), which covers principality, but nothing about an ample line bundle.

The pinned Tau Ceti has what is needed: `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple.pullback` (in `TauCeti/AlgebraicGeometry/LineBundle/Ample.lean`) says that pullback along an affine morphism preserves ampleness, and the projection from a base change along a field extension is affine. Symmetry under base change is functoriality of pullback. Add that declaration to the sentence and to the *Needs:* line of 2.2.

## C03 — The description says the roadmap supplies sections to two of its own suppliers

The summary block of the description says: "It also supplies geometric simplicity under extension and isogeny to SatoTateGroups, symmetric principal models to AbelianSchemesAndArithmeticModuli, and the abelian p^∞ Selmer group that KatoEulerSystems uses." The pull request changes nothing outside its folder. SatoTateGroups and AbelianSchemesAndArithmeticModuli are suppliers of this roadmap and consume nothing from it. Sections 2.3 and 2.4 are stated here, with a sentence naming the layer where each belongs.

Text that would be right: "It also states, in 2.3, 2.4 and 3.3–3.5, general facts whose natural home is SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3 and SelmerIwasawaCohomology Layer 2 (those roadmaps are unchanged); 3.4 defines the abelian p^∞ Selmer group that KatoEulerSystems §7.9 uses."

## C04 — The title names objects that the README says it does not contain

The title is "torsor points and pairing increments for Tate–Shafarevich classes" (line 1). The first paragraph (line 3) then says the roadmap "contains neither the points of torsors nor pairing increments". A reader of the roadmap list is led to expect the manuscript's final argument, and a later roadmap that does carry that argument (Downstream consumers) would find its natural name taken. A title naming what is built would avoid both problems, for instance "the reduction of Tate–Shafarevich finiteness to a period bound, and descent at prime powers". Whether the folder name follows is the maintainers' call.

## N01 — `Suggested.lean` line 144 is 102 characters long, over the 100-character limit.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Conventions, Galois-action witness | `(i, 1−i)` and `(−i, 1+i)` on `y² = x³ − x` | `i³−i = −2i = (1−i)²`; `(−i)³+i = 2i = (1+i)²`; Spec reverses composition, so the action is a left action | holds | none |
| 1.1 Restriction | K = k; Reichardt–Lind curve, K = ℚ(√2) | index 1, kernel 0; class nonzero in Ш[2], points at infinity `Y/x² = ±√2` over ℚ(√2), killed by `[ℚ(√2):ℚ] = 2` | holds | none |
| 1.2 Isogenies | φ = ψ = id; φ = [2], ψ = id; φ = 0 | kernel 0; kernel = Ш[2], containing the Reichardt–Lind class; `ψ∘0 = 0 ≠ [n]`, kernel all of Ш | holds; hypothesis needed | none |
| 1.3 Products | B = 0; A = B = E; exponents 2 and 3 | Ш(A×0) = Ш(A); `#Ш(E²)[2] = (#Ш(E)[2])²`; lcm 6, minimal | holds | none |
| 1.4 / `finite_sha_iff_exponentExists` | ℚ_p/ℤ_p; ⊕ℤ/2; ℤ; one-tactic probe | ℚ_p/ℤ_p: finite G[n], infinite, no exponent (both sides false); ⊕ℤ/2: G[2] infinite; → closes by `ExponentExists.of_finite`, ← does not | holds; not padding | none |
| 2.1 `IsSymmetricPrincipal` | O((0)); O(2·(0)); O((P)) with 2P ≠ 0; O(−(0)); supersingular E in char 2 | passes; kernel E[2], rank 4; `[−1]*O((P)) = O((−P))`, differs since −2P ≠ 0; degree −1; T = E[2] gives two points with one image | definition fixes the object | none |
| 2.1 predicates (Lean) | zero variety; F′ = F in (v) | dim 0 is not simple, so (iii)–(v) are vacuous there; identity `Algebra F F` witnesses (v) when Ш(X/F) is finite | match README | none |
| 2.2 `shaFiniteness_tfae` | dim 0; E × E′ over ℚ; Weil restriction R of E/ℚ(i) | r = 0, bound 1; bound lcm(e, e′) with K = ℚ, n = 1; R simple over ℚ, `R_ℚ(i) ~ E × E^σ` | holds; all F needed | none |
| 2.2 (iii)⇒(ii) bound | e kills Ш(B), ψ∘φ = [n] | x ∈ Ш(A): φ_*(ex) = 0 ⇒ nex = 0; res(e′x) = 0 ⇒ [K:k]e′x = 0 | `[K:k]·n·lcm` correct | none |
| 2.2 manuscript sentence (line 152) | OAI26TSF line 111 | README: reducibility over an algebraic closure; source: "Over k0", no bar (bar kept 12 times elsewhere) | misdescribed | C01 |
| 2.2 (v)⇒(i) ampleness | §A2.5 against Tau Ceti | §A2.5: base change of polarizations only; `IsAmple.pullback`: affine pullback keeps ampleness | provided, wrongly cited | C02 |
| 2.3 | elliptic E; E × E′; zero; R over ℚ(i) | dim 1 ⇒ simple ⇒ geometrically simple; E×0 is a subvariety; dim 0 excluded; projector moved by conjugation ⇒ endField ⊇ ℚ(i) | holds | none |
| 2.3(d) route | factor B_j of A_K | g ∈ End⁰(B_{j,K̄}) ⇒ f g r is K-rational ⇒ g = r(fgr)f is K-rational ⇒ End⁰ is a division algebra ⇒ simple | holds | none |
| 2.4 symmetrisation | general; E with L₁ = O((P)); dim 0 | `[−1]*t_x*L₁ = t_{−x}*[−1]*L₁ = L₁⊗φ(−x)⊗φ(2x) = t_x*L₁`; 2x = 2P, x = P+T, `t_x*L₁ = O((−T))`; Y = Spec K′ | holds | none |
| 3.1 / `weierstrass_sha_tfae` | `y² = x³ − x`; `y² = −(x⁴+1)`; derive 3.1(b) | #Sel₂ = 4 = #E(ℚ)/2 ⇒ Ш[2^∞] = 0; no real point ⇒ not in Ш; scratch proof from the two Lean theorems elaborates | holds | none |
| 3.2 / `finrank_tateModule_pSelmer_of_periodBound` | A = 0; `y²=x³−x`, p = 2; E(ℚ) ≅ ℤ; Ш[p^∞] ≅ ℚ_p/ℤ_p | 0 = 0; 0 = 0; T_p Sel = ℤ_p, 1 = 1; would give r+1 ≠ r, so the hypothesis is needed | holds | none |
| 3.2 route, T_p D | P torsion; P of infinite order | `P ⊗ p^{−m}` = 0 for torsion P; compatible system; `(A/tors)⊗ℤ_p ≅ ℤ_p^ρ ≅ T_p D` | holds | none |
| 3.3 change of level | h = 1; m = 1; m = 2 on `y²=x³−x`; E(ℚ) = ℤP | identity; Sel₁ = 0; Sel₂ = Kummer image; P ↦ 2P of order 2 in ℤ/4; `(hШ)[m] = h·Ш[mh]`, both inclusions | holds | none |
| 3.4 p^∞ structure | A = 0; `y²=x³−x`, p = 2; E(ℚ) = ℤ; Ш[p^∞] ≅ ℚ_p/ℤ_p | zero; D = 0, Sel = 0 although Sel_{2^m} ⊇ (ℤ/2)²; D ≅ ℚ_p/ℤ_p, corank 1; corank r+1, (e) fails | holds | none |
| 3.5 automorphisms | K = k; composite στ; conjugation on (i, 1−i) | trivial; `σ_*(τ_*c)(g) = σ̃τ̃·c(τ̃⁻¹σ̃⁻¹gσ̃τ̃) = (στ)_*c(g)`; image (−i, 1+i) on the curve | left action; holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SelmerIwasawaCohomology §2.12a | main | yes: restriction on Ш, finite Ш[n] | |
| 1.1 | ProfiniteCohomology §10.7 | main | yes: annihilation by the index | names the Tau Ceti theorem |
| 1.2 | SelmerIwasawaCohomology §2.12a | main | yes: Ш, descent sequence of an isogeny | |
| 1.2 | ProfiniteCohomology §1.7 | main | yes: additivity in coefficients | |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | main | yes: points, homomorphism functoriality | |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A3.1–A3.4, A6.41 | main | yes: [n] an isogeny, quotients, factorisation, quasi-inverse | |
| 1.3 | SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §1.7; HeightsRationalPointsAndObstructions §1.0a | main | yes | |
| 1.4 | SelmerIwasawaCohomology §2.12a | main | yes: Ш[n] finite | |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | main | yes: `ShaFinitenessConjecture` (a README name) | |
| 2.1 | SelmerIwasawaCohomology §2.12a | main | yes | |
| 2.1 | SatoTateGroups §8.3 | main | yes: `IsGeomSimple`, characteristic zero | |
| 2.1 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A3.1, A6.4 | main | yes: rigidified points of the dual, φ_L, isogeny for ample L, `IsSimple` as in Lean | |
| 2.2 | SatoTateGroups §§8.2, 8.3 | main | yes: endomorphism field finite Galois | |
| 2.2 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 | main | in part: polarizations, not ample bundles | C02 |
| 2.2 | HeightsRationalPointsAndObstructions §6.5 | main | yes | |
| 2.3 | SatoTateGroups §§8.2, 8.3 | main | yes | |
| 2.3 | AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3, A6.4, A6.5, A6.31 | main | yes; §A6.31 for a Check | |
| 2.4 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3, A2.5, A2.8, A2.10, A3.2, A3.11 | main | yes: §A3.11 over Spec K gives data over a finite, possibly inseparable, extension | |
| 3.1 | SelmerIwasawaCohomology §2.12a | main | yes: elliptic comparison | |
| 3.1 | SatoTateGroups §8.3 | main | yes | |
| 3.1 | HeightsRationalPointsAndObstructions §1.4 | main | yes: Sel² of `y²=x³−x` is (ℤ/2)², all Kummer | Check |
| 3.2 | SelmerIwasawaCohomology §§2.11, 2.12a, 2.28 | main | yes; §2.28(iii) for a Check | |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | main | yes: Mordell–Weil | |
| 3.3 | SelmerIwasawaCohomology §2.12a | main | yes: Selmer group of [n], descent sequence | |
| 3.4 | SelmerIwasawaCohomology §§2.11, 2.12a | main | yes: `finiteCotype_primaryDecomposition`, finite Sel_p | |
| 3.4 | ProfiniteCohomology §10.2 | main | yes: filtered colimits | |
| 3.5 | SelmerIwasawaCohomology §§2.12a, 2.28 | main | yes | |
| 3.5 | ProfiniteCohomology §2.4 | main | yes: inner conjugation trivial | |

- Downstream use: `shaFiniteness_tfae` (README 2.2, the statement a later roadmap bounding periods consumes), 8 clauses: number fields in u → Mathlib `NumberField`; abelian variety → Tau Ceti `AbelianVariety`; Ш → `sha` (Mathlib `tateShafarevich`, Tau Ceti `Place.Completion`, `ofDiscreteModule`; SelmerIwasawaCohomology §2.12a); finite exponent → Mathlib `AddMonoid.ExponentExists`; geometric simplicity → `IsGeomSimple` (AbelianSchemesAndArithmeticModuli §A6.4, SatoTateGroups §8.3); symmetric principal L → `IsSymmetricPrincipal` (Tau Ceti `IsAmple`, `pullback`, `mulBy`, `mumfordPicardMap`; 2.1); finite extension → `Algebra F F′` with `AbelianVariety.baseChange`; proof → 1.1–1.4, 2.3, 2.4.
- Downstream use: `finrank_tateModule_pSelmer_of_periodBound` (README 3.2(b), Corollary 1.8 of OAI26TSF), 7 clauses: period bound → 2.1; A[p^∞] → `primaryPoints` (Mathlib `primaryComponent`); map to H¹(K, A) → Tau Ceti `coeffMap`; Sel_(p^∞) → `pSelmer` (3.4(b)); T_p and its ℤ_p-structure → Tau Ceti `TateModule`; rank → `Module.finrank ℤ (RationalPoints A)`; structure → 3.4 (SelmerIwasawaCohomology §§2.11, 2.12a), Mordell–Weil → HeightsRationalPointsAndObstructions §1.7.
- Downstream use: 3.1(b), given the period bound Ш(W/K) is finite, 4 clauses: W elliptic → Mathlib `WeierstrassCurve`, `IsElliptic`; Ш(W/K) → Tau Ceti `WeierstrassCurve.sha`; comparison → `weierstrass_sha_tfae` (SelmerIwasawaCohomology §2.12a); period bound → `shaFiniteness_tfae`. A scratch proof from the two stated theorems elaborates, with universes matching.
- Source locators checked against the text: 24 in OAI26TSF (Theorem 1.1, p. 1; the paragraph after it; §1.1, p. 2; Definition 1.2 and (1.1), p. 2; Lemma 1.3 and proof, p. 3; Corollaries 1.8, 1.10, p. 14; Proposition 2.24, p. 40; Theorem 21.3, Definition 21.4, p. 517; Definition 23.1, p. 532; Proposition 23.4, p. 534; Theorem 29.1, p. 595; §30, pp. 599–600; Corollaries 30.1, 30.2, p. 600; §30.2, Proposition 30.3, p. 601), all printed pages correct; OAI26ERH Theorem 1.1, p. 1; OAI26RHE Theorem 3.5, p. 114; OAI26CC `ShaAV.lean`; OAI26lib names.
- Library declarations opened at the pins: Mathlib `ContinuousCohomology.tateShafarevich` (`ContCohomology/Sha.lean`); Tau Ceti `Place.Completion`, `WeierstrassCurve.sha` and `finite_torsionBy_sha` (`EllipticCurve/GaloisCohomology/Selmer/NumberField.lean`), `AbelianVariety` and `dim` (`AbelianVariety/Basic.lean`), the category (`Hom/Basic.lean`), `mumfordPicardMap` (`PicardFunctor/Mumford.lean`), `IsAmple.pullback` (`LineBundle/Ample.lean`), `ofDiscreteModule`, `absoluteGaloisGroupExtend` and its range lemmas, `index_nsmul_eq_zero_of_res_eq_zero`, `continuousCohomology_preservesFilteredColimits`, `maxDivisible`. 40 cited names were `#check`ed: all exist. The pins have no simplicity predicate, abelian Ш, dual abelian variety or abelian Kummer map, as the README says.
- Cross-roadmap citations: 28 rows above, all on main. The open revisions of SelmerIwasawaCohomology at #3403 and #7290 keep §§2.11, 2.12, 2.12a and 4.29; #3403 branched before §§2.26–2.28 and drops none of them.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7aa8c96fd2d4`. No change outside the folder; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings and nothing else. `#check @` of all 21 declarations in one scratch file, with `#print` of the predicates, shows each carrying its own binders at the README's generality. No `set_option` and no sorry'd data.
- Overlap check: I read EllipticCurveModularityPartIIGL2TypeAbelianVarieties (main and #4629), AbelianVarietiesOverFiniteFields, CyclicCoverDescent, SelmerIwasawaCohomology (main, #3403, #7290), RationalTwoTorsionTwoConverse (#3403), NeronModelsAndSemistableAbelianVarieties (#6719) and KatoEulerSystems. Shared objects and their owners:
  - The abelian Sel_(p^∞)(A/K) is used without definition by KatoEulerSystems §7.9 and by SelmerIwasawaCohomology §2.12b at #3403. Its owner is this roadmap (3.4).
  - Geometric simplicity over finite fields is AbelianVarietiesOverFiniteFields §5.3, not used here.
  - Nothing else is shared.
- Source independence: 16 passages compared with 3 sources (OAI26TSF, OAI26CC, OAI26lib); no prose is shared beyond steps the formulas force. The route of 3.3 follows the three-line proof of Corollary 30.1 at the level of its formulas. Largest share: OAI26TSF, 17 of 25 locators. Contents compared with OAI26TSF: independent. Layers 1–3 draw on §1.2, §1.5 and §30.1 in the order the *Needs:* lines force (2.2 needs 1.1–1.4, 3.1 needs 2.3, 3.2 needs 2.2). The Lean adapted from OAI26CC is reported to the human reviewers.
- Research link: Layers 1–2 reduce the Tate–Shafarevich finiteness conjecture (Tate, Cassels, as OAI26TSF §1 cites them) to the period bound. OpenAI (2026) bounds that period in OAI26TSF §30 through its Lemma 1.3. Layer 3 is the descent at p^∞ of its Corollaries 1.8 and 30.1. Rests on the README and OAI26TSF pp. 1–3, 14, 599–600.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics test for 2.2 and 3.2, carried only by OAI26TSF (openai/math preprint, December 2026, not refereed) and its Lean (`SAV.NoSimpleBad`, `SAV.afterBaseChange`). Field: number theory. No source author matches CBirkbeck. It serves the Tate–Shafarevich conjecture.

## Not verifiable

- OAI26CC's `ShaFiniteness.lean` (`WeierstrassCurve.Affine.Rat.finite_tateShafarevich`), described in the first Check of 3.1: the sources cache holds only `ShaAV.lean`, and this review edits no manifest.
- The description in Scope and ownership of the collection's "ambient" complex abelian varieties (twists by Aut(ℂ/F), law data, a re-embedding class): the cached OAI26lib file names `SAV.NoSimpleBad`, `SAV.NoBad`, `SAV.afterBaseChange` and `SAV.main` but does not contain their definitions.
- "proved in §§3.2–3.3" for OAI26RHE Theorem 3.5: only the theorem and its page were checked.

Automatic checks set aside as false positives: the elaborated-signature listing reports a declaration named `of` at line 201 of `Suggested.lean`. That is a word in the docstring of `IsSymmetricPrincipal`, not a declaration.

## Source issues

- **Gap** in OAI26TSF at Lemma 1.3, proof, p. 3: the source says Poincaré reducibility over k₀ gives simple factors, then takes a factor as geometrically simple; it should pass to a field over which the factors are geometrically simple, such as the endomorphism field, since a k₀-simple Weil restriction can split; affects the proof.

## For the human reviewers

- Licence: by their own docstring, `specClosure`, `specGalois`, `GeometricPoints` and its group and Galois-action instances in `Suggested.lean` are adapted from OAI26CC (openai/math, `lean/ComparatorChallenges/ShaAV.lean`: `spec`, `specMap`, `AbVar.Point`, `galoisRepresentation`). That file is Apache 2.0, "Copyright 2026 The Formal Conjectures Authors".
- Merge order: the description's generated merge-order block names #3403 (SelmerIwasawaCohomology) as a prerequisite. SelmerIwasawaCohomology is on main, #3403 adds RationalTwoTorsionTwoConverse, and no id this README cites is defined only at #3403.
