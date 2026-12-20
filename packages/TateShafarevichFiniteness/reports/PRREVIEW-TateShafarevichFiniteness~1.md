# Review of TateShafarevichFiniteness (pull request #7619 at 1d0454c)
**Verdict:** accepted

**Summary.** Accepted, with no findings: the exponent bounds of Layer 1, the five-way reduction of 2.2, the symmetrisation of 2.4 and the p^∞ descent of 3.3–3.5 hold on every case computed (the Reichardt–Lind curve, `y² = x³ − x`, a Weil restriction from ℚ(i), a supersingular curve in characteristic 2), every manuscript locator is where the README puts it, and `Suggested.lean` elaborates with `sorry` as its only warning. Two small corrections concern text left over from the rename and a description that names three earlier roadmaps as consumers; there is one format note and one question. The human reviewers have one licence question, about Lean code adapted from the OpenAI statement file.

## C01 — Two sentences still describe the roadmap's former title

The Summary of the README (line 3) says that "the title names the argument of a machine-written manuscript that aims at the period bound". The description says that "the title's torsor points and pairing increments are not stated". After the rename the title is "finiteness of Tate–Shafarevich groups", which names no such argument, so a reader searches the title for objects it does not mention. Text that would be right, in the README: "It contains neither the points of torsors nor the pairing increments with which a machine-written manuscript (OAI26TSF) aims at the period bound, following the points of a torsor of large period at one prime; no roadmap of the repository states those objects (Downstream consumers, below)." In the description: "No case of the conjecture is proved, and the manuscript's torsor points and pairing increments are not stated."

## C02 — The description names three earlier roadmaps as consumers of this one

The description says: "It also supplies geometric simplicity under extension and isogeny to SatoTateGroups, symmetric principal models to AbelianSchemesAndArithmeticModuli, and the abelian p^∞ Selmer group that KatoEulerSystems uses." All three roadmaps are on main, so they precede this one, and none of them cites it. The README says only that 2.3, 2.4 and 3.3–3.5 belong in those roadmaps' layers and are stated here. Read literally, the sentence describes supply to an earlier roadmap. Text that would be right: "It also states, in 2.3, 2.4 and 3.3–3.5, general facts whose home is SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3 and SelmerIwasawaCohomology Layer 2, among them the abelian p^∞ Selmer group that KatoEulerSystems §7.9 refers to without defining it."

## N01 — Some Checks, and 3.2(a), use something their *Needs:* line does not list

The second Check of 1.2 (line 72) uses the class of 1.1. The fourth Check of 2.1 (line 137) uses 2.4. The first Check of 3.2 (line 246) uses 3.1. The statement 3.2(a) uses Tau Ceti `TauCeti.AddCommGroup.maxDivisible`, which the supplier contracts (line 360) say 3.2 uses. None of these creates a cycle. Each could be listed on its *Needs:* line (lines 67, 130 and 242), marked as used by a Check where that is so.

## Questions for the author

- Sections 2.3, 2.4 and 3.3–3.5 each say that they belong in a roadmap on main (SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3, SelmerIwasawaCohomology Layer 2), but they are stated here. Was adding them to those roadmaps as new sections, in this pull request, considered? A later roadmap that needs, for example, isogeny invariance of geometric simplicity, or the abelian `Sel_{p^∞}(A/K)`, will look there first. An open revision of SelmerIwasawaCohomology (the §2.12b added for RationalTwoTorsionTwoConverse) already uses the abelian `Sel_{p^∞}(A/K)`, which that roadmap does not define. The text does not show whether stating them here was deliberate, for instance to avoid conflicts with open revisions of SelmerIwasawaCohomology.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 restriction kernel | K = k; Reichardt–Lind `2y² = x⁴ − 17`, K = ℚ(√2) | index 1, kernel 0; model `Y² = 2x⁴ − 34` has points `Y/x² = ±√2` over ℚ(√2): nonzero class, killed by 2 | holds | none |
| 1.1 API | Ш(A_K/K) killed by e | `e·res x = 0` ⇒ `res(ex) = 0` ⇒ `[K:k]e·x = 0` | holds | none |
| 1.2 push-forward kernel | φ = [2], ψ = id; φ = 0 on dim ≥ 1 | ψφ = [2], kernel Ш[2] contains the Reichardt–Lind class; ψ∘0 = 0 ≠ [n], so no ψ exists | holds; hypothesis needed | none |
| 1.3 products | B = 0; A = B = E with Ш(E)[2] = (ℤ/2)²; exponents 2, 3 | Ш(A×0) = Ш(A); #Ш(E×E)[2] = 16 = 4², diagonal has 4; lcm = 6 | holds | none |
| 1.4 finite ⇔ finite exponent | ℚ_p/ℤ_p, ⊕_ℕ ℤ/2, ℤ, 0 | ℚ_p/ℤ_p: G[n] = ℤ/p^{v_p(n)}, infinite, no exponent; ⊕ℤ/2: exponent 2, G[2] infinite; ℤ: torsion 0, infinite; 0: exponent 1 | both directions consistent | none |
| 2.1 `IsSymmetricPrincipal` | O((0)), O(2·(0)), O((P)) with 2P ≠ 0, O(−(0)) | φ = a ↦ O((−a)−(0)) iso, passes; φ = [2], kernel rank 4, fails; O((−P)) ≇ O((P)), fails; degree −1, not ample, fails | wrong models excluded | none |
| 2.1 quantifier over T | supersingular E, char 2, O(2·(0)) | E[2](field) = 0, so injective on field points; T = E[2]: inclusion and zero map to the same class | all-T clause needed | none |
| 2.1 Lean (i) ⇒ (v) | F′ = F | `Algebra.id`, then `sha (X.baseChange F)` is finite by (i) | holds | none |
| 2.2 equivalence | dim 0; E × E′ over ℚ; Weil restriction R of E/ℚ(i) with E ≁ E^σ | r = 0, n = 1, bound 1; K = ℚ, bound lcm(e, e′); R simple over ℚ, `R_{ℚ(i)} ≅ E × E^σ` | holds; all fields needed | none |
| 2.2 (v) ⇒ (i) | Ш(A/k) infinite | finite kernels (1.1, 1.2) ⇒ infinite image in ∏Ш(Y_j/K) ⇒ some factor infinite over every F′ | holds | none |
| 2.3(a)–(d) | R above; `A_K ~ ∏B_j` over the endomorphism field | R simple, not geometrically simple, so no ℚ-isogeny to a geometrically simple product; `End⁰(B_{j,k̄}) = e·End⁰(A_K)·e` is a division algebra | holds | none |
| 2.4 symmetrisation | E, L₁ = O((P)) | φ_{L₁}(a) ↔ −a; `[−1]^*L₁ ⊗ L₁⁻¹` ↔ −2P; x = P + T with T ∈ E[2]; `t_x^*L₁ = O((−T))` symmetric | holds | none |
| 2.4 in general | `t_x^*L ≅ L ⊗ φ(x)` | `[−1]^*t_x^*L ≅ L ⊗ φ(−x) ⊗ φ(2x) = L ⊗ φ(x)` | holds | none |
| 3.1(a), (b) | `y² = x³ − x` over ℚ; `y² = −(x⁴+1)` | Sel₂ = (ℤ/2)² = E(ℚ)/2, so Ш[2] = 0 = Ш[2^∞]; no real point, so not in Ш; dim E_W = 1, geometrically simple | holds | none |
| 3.2(a)–(c) | `y² = x³ − x`, p = 2; A(K) = ℤ^r ⊕ T | D = (ℤ/2)² ⊗ ℚ₂/ℤ₂ = 0, Sel = 0, corank 0 = rank 0; T_p(Div) = ℤ_p^r versus A(K)⊗ℤ_p = ℤ_p^r ⊕ T⊗ℤ_p | holds; Check discriminates | none |
| 3.2(d), 3.3 image | Ш = ℤ/4, m = 2, h = 2 and h = 4 | h = 2: h·Ш[4] = {0, 2} ≠ 0 and 2 does not kill ℤ/4; h = 4: both sides zero | sides agree | none |
| 3.3 upward map | E(ℚ) = ℤP, from level 2 to level 4 | κ₂(P) ↦ κ₄(2P): class 2 mod 4, of order 2 | multiplication, not reduction | none |
| 3.4 structure | D[p]; E(ℚ) = ℤP; Ш[p^∞] = ℚ_p/ℤ_p | Tor sequence: D[p] is a quotient of A(K)/p ↪ Sel_p (finite); D ≅ ℚ_p/ℤ_p, corank 1; a Prüfer Ш adds 1, Div ≠ D | holds | none |
| 3.5 action | σ̃′ = σ̃τ with τ ∈ G_K; composite; (i, 1−i) over ℚ(i) | inner conjugation trivial; `(στ)_*c(g) = σ̃τ̃·c(τ̃⁻¹σ̃⁻¹gσ̃τ̃)`, a left action; image (−i, 1+i) lies on the curve | holds | none |
| Conventions witness | (i, 1−i) and (−i, 1+i) on `y² = x³ − x` | `i³ − i = −2i = (1−i)²`; `(−i)³ + i = 2i = (1+i)²` | holds | none |
| Lean headlines 1.4, 2.2, 3.1(a), 3.2(b) | one-tactic probe; `#check @` | rfl, simp, infer_instance, decide and trivial all fail; types match the README's generality and universes | not padding | none |
| Summary, line 3 | old title against new title | "torsor points and pairing increments for Tate–Shafarevich classes" against "finiteness of Tate–Shafarevich groups" | sentence out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SelmerIwasawaCohomology §2.12a | yes | yes | Ш, finite Ш[n], restriction |
| 1.1 | ProfiniteCohomology §10.7 | yes | yes | index annihilation |
| 1.2 | SelmerIwasawaCohomology §2.12a | yes | yes | descent sequence, Ш[n] finite |
| 1.2 | ProfiniteCohomology §1.7 | yes | yes | additivity in coefficients |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | points functorial in homomorphisms and in the field |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | isogenies, finite kernel |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | [n] is an isogeny |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.3 | yes | yes | quotient property |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | factorisation through [n] |
| 1.2 | AbelianSchemesAndArithmeticModuli §A6.41 | yes | yes | quasi-inverse in Hom⁰ |
| 1.3 | SelmerIwasawaCohomology §2.12a | yes | yes | Ш carrier |
| 1.3 | ProfiniteCohomology §1.7 | yes | yes | additivity |
| 1.3 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | points |
| 1.4 | SelmerIwasawaCohomology §2.12a | yes | yes | "Descent makes Ш(A/K)[n] finite" |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | `ShaFinitenessConjecture`; ⊕ℕℤ/2 Check |
| 2.1 | SelmerIwasawaCohomology §2.12a | yes | yes | Ш |
| 2.1 | SatoTateGroups §8.3 | yes | yes | `IsGeomSimple` = IsSimple of base change to k̄ |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | dual points as rigidified bundles |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | Mumford map, elliptic formula |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | principal iff isomorphism |
| 2.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | rank of isogeny = rank of kernel |
| 2.1 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | `IsSimple`, wording identical |
| 2.2 | SatoTateGroups §8.2 | yes | yes | endomorphism field finite Galois |
| 2.2 | SatoTateGroups §8.3 | yes | yes | geometric simplicity |
| 2.2 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | Mumford map |
| 2.2 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | base change of polarisations |
| 2.2 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | (i) |
| 2.3 | SatoTateGroups §8.2 | yes | yes | all geometric endomorphisms defined over K |
| 2.3 | SatoTateGroups §8.3 | yes | yes | definition |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.3 | yes | yes | quotients |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | g∘f = [n] |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.3 | yes | yes | images are abelian subvarieties |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | End⁰ is a division algebra; elliptic simple |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Poincaré over every field |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.31 | yes | yes | Check only: geometric splitting |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | Pic⁰ points |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | φ of a translate, `φ_{f^*L}` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | principal iff isomorphism |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.8 | yes | yes | (1): projective over a normal base, hence ample bundle |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.10 | yes | yes | Pic⁰ = kernel of L ↦ φ_L |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | [2] an isogeny |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.11 | yes | yes | principal quotient after finite, possibly inseparable, extension |
| 3.1 | SelmerIwasawaCohomology §2.12a | yes | yes | elliptic comparison |
| 3.1 | SatoTateGroups §8.3 | yes | yes | geometric simplicity |
| 3.1 | HeightsRationalPointsAndObstructions §1.4 | yes | yes | Check: Sel² = (ℤ/2)², Ш[2] = 0 |
| 3.2 | SelmerIwasawaCohomology §2.11 | yes | yes | corank |
| 3.2 | SelmerIwasawaCohomology §2.12a | yes | yes | carriers |
| 3.2 | SelmerIwasawaCohomology §2.28 | yes | yes | Check: (iii) rational ± decomposition |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes | yes | Mordell–Weil |
| 3.3 | SelmerIwasawaCohomology §2.12a | yes | yes | descent sequences |
| 3.4 | SelmerIwasawaCohomology §2.11 | yes | yes | corank of (ℚ_p/ℤ_p)^r ⊕ F |
| 3.4 | SelmerIwasawaCohomology §2.12a | yes | yes | finite Sel_p; `finiteCotype_primaryDecomposition` |
| 3.4 | ProfiniteCohomology §10.2 | yes | yes | filtered colimits, compact G |
| 3.5 | SelmerIwasawaCohomology §2.12a | yes | yes | local conditions |
| 3.5 | SelmerIwasawaCohomology §2.28 | yes | yes | Check: eigenspaces |
| 3.5 | ProfiniteCohomology §2.4 | yes | yes | inner automorphisms trivial |

- Downstream use: `shaFiniteness_tfae` (2.2; the predicate equivalence a later period-bound roadmap consumes), 9 clauses: number fields in u → Mathlib `NumberField`; A → Tau Ceti `AbelianVariety`; Ш → `sha` (Mathlib `ContinuousCohomology.tateShafarevich`, Tau Ceti `Place.Completion`, `ofDiscreteModule`); finite and finite exponent → Mathlib `Finite`, `AddMonoid.ExponentExists`; geometric simplicity → `IsGeomSimple` (SatoTateGroups §8.3); symmetric principal L → `IsSymmetricPrincipal` (Tau Ceti `mumfordPicardMap`, `IsAmple`, `pullback`, `mulBy`), its meaning → 2.1; finite extension → number field with `Algebra F F′`; base change → Tau Ceti `baseChange`; proof → 1.1–1.4, 2.3, 2.4.
- Downstream use: `finrank_tateModule_pSelmer_of_periodBound` (3.2(b), fourth headline), 7 clauses: period bound → 2.1; A, K → Tau Ceti, Mathlib; p prime → `Fact p.Prime`; Sel_{p^∞} → `pSelmer` = 3.4(b) (`primaryPoints`, `primaryInclusion`, Tau Ceti `coeffMap`); T_p with ℤ_p-structure → Tau Ceti `TateModule`; rank → `RationalPoints`, Mathlib `Module.finrank`, HeightsRationalPointsAndObstructions §1.7; proof → 2.2, 3.4(c)–(e). The finite-quotient clause of 3.2(a) elaborates alone as `Finite (pSelmer A p ⧸ maxDivisible (pSelmer A p))`, but it would be a weakened substitute; the docstring stands.
- Downstream use: `finite_sha_iff_exponentExists` (1.4, first headline), 4 clauses: A over a number field → Tau Ceti; Ш → `sha`; finiteness and exponent → Mathlib; finite Ш[n] → SelmerIwasawaCohomology §2.12a.
- Source locators: 27 checked against OAI26TSF (pp. 1, 2, 3, 14, 40, 517, 532, 534, 595, 599–601; Lemma 1.3 also on the rendered page 3, where the proof applies Poincaré over k̄₀), plus OAI26ERH Theorem 1.1, p. 1 and OAI26RHE Theorem 3.5, p. 114.
- Library declarations opened at the pin: Tau Ceti `AbelianVariety` (AbelianVariety/Basic.lean:78), `mumfordPicardMap` (PicardFunctor/Mumford.lean:64), `TateModule` (Algebra/Module/Torsion/TateModule.lean:137), `maxDivisible` (GroupTheory/Divisible/MaxDivisible.lean:108), `absoluteGaloisGroupExtend` with open-range and index (FieldTheory/Galois/AbsoluteGaloisGroup/FiniteExtension.lean:251, 329, 338), `index_nsmul_eq_zero_of_res_eq_zero` (ContCohomology/Annihilation.lean:287), `coeffMap` (ContCohomology/Functoriality.lean:296), `Place.Completion`, `WeierstrassCurve.sha` (Selmer/NumberField.lean:65), `IsIsogeny.baseChange` (AbelianVariety/Isogeny/Basic.lean:123), `mulBy` (End/Basic.lean:237); no dual abelian variety at the pin.
- Cross-roadmap citations: 56 *Needs:* citations into five roadmaps on main resolved (table above), plus KatoEulerSystems §7.9, EllipticCurves Layer 7, SelmerIwasawaCohomology §§2.12, 2.26, 4.29, HeightsRationalPointsAndObstructions §§1.3, 3.17a–3.17d, AbelianVarietiesOverFiniteFields §5.3 and ProfiniteCohomology §§6.2, 10.5.
- Automatic checks: all passed; dependency check output `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`; section check output `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` on `Suggested.lean`: four `declaration uses sorry` warnings (lines 161, 234, 244, 289), nothing else; `#check @` for ten declarations matched the README; no sorry'd data, no `set_option`; `metadata.toml` has `topic = "math.NT"`, `core = true`.

Overlap check: read SelmerIwasawaCohomology (main and two open revisions), RationalTwoTorsionTwoConverse, EllipticCurveModularityPartIIGL2TypeAbelianVarieties, NeronModelsAndSemistableAbelianVarieties, AbelianVarietiesOverFiniteFields, CyclicCoverDescent. Shared objects: the abelian `Sel_{p^∞}(A/K)`, which KatoEulerSystems §7.9 and the SelmerIwasawaCohomology §2.12b added with RationalTwoTorsionTwoConverse use without defining it (its owner is this roadmap's 3.4); geometric simplicity over finite fields, owned by AbelianVarietiesOverFiniteFields §5.3 and not used here. Nothing else is shared.

Source independence: 19 passages compared with 5 sources. These are the 13 sampled sections and 6 further passages against OAI26TSF, the `Suggested.lean` carrier against OAI26CC, and locators only for OAI26lib, OAI26ERH and OAI26RHE. Nothing is shared beyond forced formulas: the 3.3 route shares the eight-token computation "if mhQ = P then m(hQ) = P, so the Kummer cocycle" with OAI26TSF line 30012. The largest share is OAI26TSF, 21 of 34 source citations. Contents compared with OAI26TSF (Parts I–IV, §§1–30): independent. The roadmap draws only on §1.2, §1.5 and §30.1, in an order forced by 2.2 needing Layer 1 and 3.2 needing 2.2. The Lean code reused from OAI26CC is reported to the human reviewers.

Research link: Layer 2 is the reduction (Lemma 1.3) on which OpenAI's 2026 manuscript OAI26TSF rests its claimed proof of the Tate–Shafarevich conjecture (Cassels 1962; Tate, Séminaire Bourbaki 1966, as its bibliography gives them). Layer 3 is its Corollaries 1.8 and 30.1 on p^∞ descent. This rests on OAI26TSF §§1.1–1.5 and §30.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance. The headlines are OAI26TSF Theorem 1.1, Lemma 1.3 and Corollaries 1.8 and 30.1: an unrefereed openai/math preprint built on its arithmetic tensor geometry (§1.3), with Lean files ShaAV.lean and ShaAV/Finiteness.lean. Field: number theory. No author name matches CBirkbeck.

## Not verifiable

- OAI26CC, file ShaFiniteness.lean (cited in 3.1 and its first Check): not in the sources cache, and this review fetches nothing. The 3.1 locator to OAI26TSF Theorem 1.1 was checked.
- OAI26lib files ShaAV/NoSimpleBad.lean, ShaAV/NoBad.lean and lean/docs/386.md (Scope, "Not planned here"): only ShaAV/Finiteness.lean is cached. The four declaration names were confirmed there; the description of their content was not.

## Source issues

- none

## For the human reviewers

- Licence: `specClosure`, `specGalois`, `GeometricPoints` and its Galois action in `TauCetiRoadmap/TateShafarevichFiniteness/Suggested.lean` are adapted, renamed with the same proof steps, from openai/math `lean/ComparatorChallenges/ShaAV.lean`, whose header is Apache-2.0 ("The Formal Conjectures Authors"); a docstring credits it.
