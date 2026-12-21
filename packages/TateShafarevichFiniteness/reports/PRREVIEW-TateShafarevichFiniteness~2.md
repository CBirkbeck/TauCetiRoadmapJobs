# Review of TateShafarevichFiniteness (pull request #7619 at 1d0454c)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The head is the one the previous review read, so its two small corrections and its format note stand unrepaired and are repeated below; none blocks. Recomputed independently: the exponent bounds of Layer 1, the five-way equivalence of 2.2, the symmetrisation of 2.4 and the change of level and p^∞ descent of 3.3–3.5 hold on every instance tried, all manuscript locators are where the README puts them, all 56 supplier citations resolve on main to sections that state what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. The human reviewers have one licence question.

## C01 — Two sentences still describe the roadmap's former title

The Summary of the README (line 3) says "the title names the argument of a machine-written manuscript that aims at the period bound", and the description says "the title's torsor points and pairing increments are not stated". The title is now "finiteness of Tate–Shafarevich groups", which names no such argument, so a reader looks in the title for objects it does not mention. Text that would be right in the README: "It contains neither the points of torsors nor the pairing increments with which a machine-written manuscript (OAI26TSF) aims at the period bound, following the points of a torsor of large period at one prime; no roadmap of the repository states those objects (Downstream consumers, below)." In the description: "No case of the conjecture is proved, and the manuscript's torsor points and pairing increments are not stated."

## C02 — The description names three earlier roadmaps as consumers of this one

The description says: "It also supplies geometric simplicity under extension and isogeny to SatoTateGroups, symmetric principal models to AbelianSchemesAndArithmeticModuli, and the abelian p^∞ Selmer group that KatoEulerSystems uses." All three roadmaps are on main and none cites this one; the README says only that 2.3, 2.4 and 3.3–3.5 state facts whose subject is those roadmaps' layers. Read literally the sentence describes supply to an earlier roadmap. Text that would be right: "It also states, in 2.3, 2.4 and 3.3–3.5, general facts whose home is SatoTateGroups Layer 8, AbelianSchemesAndArithmeticModuli Layer A3 and SelmerIwasawaCohomology Layer 2, among them the abelian p^∞ Selmer group that KatoEulerSystems §7.9 refers to without defining it."

## N01 — Three Checks, and 3.2(a), use something their *Needs:* line does not list

The second Check of 1.2 (line 72) uses the class of 1.1; the fourth Check of 2.1 (line 137) uses 2.4; the first Check of 3.2 (line 246) uses 3.1; and 3.2(a) uses Tau Ceti `TauCeti.AddCommGroup.maxDivisible`, which the supplier contracts say 3.2 uses. None creates a cycle. Each could be added to its *Needs:* line (lines 67, 130, 242), marked as used by a Check where that is so.

## Verified sound

Previous review: it had no findings. Its C01, C02 and N01 are unrepaired (the head is unchanged) and are repeated above. Its question to the author, whether 2.3, 2.4 and 3.3–3.5 were considered as additions to the roadmaps they belong with, is not repeated: each of those sections says where it belongs, and nothing in the text is left unstated.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 restriction kernel | K = k; `2y² = x⁴ − 17` over ℚ(√2) | index 1, kernel 0; `(2y)² = 2x⁴ − 34` has points at infinity `Y/x² = ±√2`, so class dies over ℚ(√2), killed by 2 = degree | holds | none |
| 1.1 API | Ш(A_K/K) killed by e | `res(e·x) = 0` ⇒ `[K:k]·e·x = 0` | holds | none |
| 1.2 push-forward | φ = [n], ψ = id; φ = 0, dim ≥ 1; φ = ψ = id | kernel = Ш[n], bound attained; ψ∘0 = 0 ≠ [n]; kernel 0 | holds; hypothesis needed | none |
| 1.3 products | B = 0; A = B = E; exponents 2 and 3 | Ш(A×0) = Ш(A); `#Ш(E×E)[2] = (#Ш(E)[2])²` against diagonal `#Ш(E)[2]`; lcm = 6 | holds | none |
| 1.4 finite ⇔ finite exponent | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | G[n] finite, no exponent, infinite; exponent 2, G[2] infinite (hypothesis fails); G[n] = 0, no exponent, infinite; exponent 1, finite | both directions hold | none |
| 2.1 `IsSymmetricPrincipal` | O((0)); O(2(0)); O((P)), 2P ≠ 0; O(−(0)) | φ = `a ↦ O((−a)−(0))` iso, passes; φ = [2], kernel rank 4, fails; `[−1]^*O((P)) = O((−P)) ≇ O((P))`, fails; degree −1, not ample, fails | wrong models excluded | none |
| 2.1 quantifier over all T | supersingular E, char 2, O(2(0)) | E[2] has only the zero field point; over T = E[2] inclusion and zero have equal image under [2] | field points insufficient; clause needed | none |
| 2.1 (i) ⇒ (v), Lean form | F′ = F, identity algebra | `sha (X.baseChange F)` finite by (i); negation of README (v) equals the Lean ∃-form | holds | none |
| 2.2 (iii) ⇒ (ii) | dim 0; E × E′ over ℚ | r = 0, bound `[K:k]·n·lcm() = 1·1·1`; K = ℚ, n = 1, bound lcm(e, e′) | holds | none |
| 2.2 (iv) ⇒ (iii) | X geom. simple, `u : X_{F′} → Y`, ψu = [n] | Y geom. simple by 2.3(a),(b); Ш(X/F) killed by `[F′:F]·n·e` | holds | none |
| 2.2 (v) ⇒ (i) | Ш(A/k) infinite | finite kernels (1.1, 1.2) give infinite image in ∏Ш(Y_j/K) (1.3), some factor infinite over every F′ ⊇ K | holds | none |
| 2.2, 2.3 Weil restriction Check | R = Res E, E/ℚ(i), E ≁ E^σ | a 1-dimensional ℚ-factor C would give `C_{ℚ(i)} ~ E` and `~ E^σ`; so R simple, `R_{ℚ(i)} ~ E × E^σ` not simple | Check true; all fields needed | none |
| 2.3(d) | `A_K ~ ∏ B_j` over endomorphism field K | `End⁰(B_{j,k̄}) = e·End⁰(A_k̄)·e = e·End⁰(A_K)·e = End⁰(B_j)`, division algebra, so no idempotent, so simple | holds | none |
| 2.4 symmetrisation | general L₁; E with O((P)) | `[−1]^*t_x^*L₁ = L₁ ⊗ φ(−x) ⊗ φ(2x) = L₁ ⊗ φ(x) = t_x^*L₁`; on E: φ(a) ↔ −a, M ↔ −2P, x = P + T, `t_x^*L₁ = O((−T))` | holds | none |
| 3.1(a), Checks | `y² = x³ − x` over ℚ; `y² = −(x⁴+1)` | `#Sel₂ = 4 = #E(ℚ)/2`, so Ш[2] = 0 = Ш[2^∞]; no real point, class nonzero and outside Ш | holds | none |
| 3.2(a)–(c) | `y² = x³ − x`, p = 2; A(K) = ℤ^ρ ⊕ T | `(ℤ/2)² ⊗ ℚ₂/ℤ₂ = 0`, Sel_(2^∞) = 0, corank 0 = rank; `T_p D = ℤ_p^ρ` against `A(K) ⊗ ℤ_p = ℤ_p^ρ ⊕ T ⊗ ℤ_p` | holds; Check discriminates | none |
| 3.2(d), 3.3 image | Ш = ℤ/4, m = 2, h = 2 and 4 | h = 2: `h·Ш[4] = {0, 2} ≠ 0`, exponent 4 ∤ 2; h = 4: both zero. `(hШ)[m] = h·Ш[mh]` by x = hy, mhy = 0 | sides agree | none |
| 3.3 upward map | E(ℚ) = ℤP, level 2 to 4 | 2Q = P ⇒ 4Q = 2P: class of P ↦ class of 2P, order 2 in ℤ/4 | multiplication, not reduction | none |
| 3.4(c)–(e) | D[p]; Ш[p^∞] = ℚ_p/ℤ_p; E(ℚ) = ℤP | Tor sequence: D[p] = image of A(K)/p, finite; s = 1 gives corank r + 1 and max divisible ≠ D; D ≅ ℚ_p/ℤ_p | holds | none |
| 3.5 action | σ̃′ = σ̃τ, τ ∈ G_K; composite; (i, 1−i) | pairs differ by an inner pair, trivial on H¹; `σ̃·(σ̃⁻¹gσ̃·P) = g·σ̃·P` compatible; image (−i, 1+i) | well defined, left action | none |
| Conventions witness | (i, 1−i), (−i, 1+i) on `y² = x³ − x` | `i³ − i = −2i = (1−i)²`; `(−i)³ + i = 2i = (1+i)²`; Lean `specGalois (σ*τ) = specGalois σ ≫ specGalois τ` gives `(στ)·P = σ·(τ·P)` | holds | none |
| Lean 3.2(b) | zero abelian variety; p prime | `pSelmer` = 0, T_p = 0, finrank 0; points trivial, finrank 0; `Module ℤ_[p]` instance on `TateModule p (pSelmer A p)` found | holds | none |
| Lean headlines 1.4, 2.2, 3.1(a), 3.2(b) | one-tactic probe | `rfl`, `Iff.rfl`, `infer_instance`, `simp`, `tauto`, `aesop` all fail on each | not padding | none |
| Summary, line 3 | old title against new | "torsor points and pairing increments" against "finiteness of Tate–Shafarevich groups" | out of date | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SelmerIwasawaCohomology §2.12a | yes | yes | Ш, restriction under finite extension, Ш[n] finite |
| 1.1 | ProfiniteCohomology §10.7 | yes | yes | class killed by restriction to open U is killed by the index |
| 1.2 | SelmerIwasawaCohomology §2.12a | yes | yes | descent sequence of φ, Ш[n] finite |
| 1.2 | ProfiniteCohomology §1.7 | yes | yes | `map φ (f + g) = map φ f + map φ g` |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | points functorial in L and under homomorphisms |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | isogeny, finite locally free kernel |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | [n] an isogeny for n ≠ 0 (Check) |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.3 | yes | yes | quotient initial among maps killing H |
| 1.2 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | factorisation through [n] |
| 1.2 | AbelianSchemesAndArithmeticModuli §A6.41 | yes | yes | quasi-inverse in Hom⁰ |
| 1.3 | SelmerIwasawaCohomology §2.12a | yes | yes | Ш carrier |
| 1.3 | ProfiniteCohomology §1.7 | yes | yes | additivity |
| 1.3 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | points |
| 1.4 | SelmerIwasawaCohomology §2.12a | yes | yes | Ш(A/K)[n] finite for n ≥ 1 |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | `ShaFinitenessConjecture`; its ⊕ℕℤ/2 Check |
| 2.1 | SelmerIwasawaCohomology §2.12a | yes | yes | Ш |
| 2.1 | SatoTateGroups §8.3 | yes | yes | `IsGeomSimple A := IsSimple (A.baseChange k̄)` |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | T-point of the dual = rigidified class on A_T |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | Mumford map; `φ_{O(d·0)} = [d]` |
| 2.1 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | ample gives isogeny; principal iff isomorphism |
| 2.1 | AbelianSchemesAndArithmeticModuli §A3.1 | yes | yes | rank of isogeny = rank of kernel |
| 2.1 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | `IsSimple`, same definition |
| 2.2 | SatoTateGroups §8.2 | yes | yes | endomorphism field finite Galois |
| 2.2 | SatoTateGroups §8.3 | yes | yes | geometric simplicity |
| 2.2 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | Mumford map |
| 2.2 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | base change of polarisations and degrees |
| 2.2 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | (i) |
| 2.3 | SatoTateGroups §8.2 | yes | yes | K minimal with `End(A_K) = End(A_k̄)` |
| 2.3 | SatoTateGroups §8.3 | yes | yes | definition; test over K |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.3 | yes | yes | quotients |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.4 | yes | yes | g∘f = [n] |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.3 | yes | yes | images are abelian subvarieties |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.4 | yes | yes | simple ⇒ End⁰ division; elliptic curves simple |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.5 | yes | yes | Poincaré over the original field |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.31 | yes | yes | Check only: `Res_{L/K}(X)_L ≅ ∏ σX` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.2 | yes | yes | points of the dual |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | yes | yes | `φ_{t_a^*L} = φ_L`, `φ_{f^*L} = f^∨φ_L f` |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.5 | yes | yes | principal iff isomorphism |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.8 | yes | yes | (1): projective over a normal base |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.10 | yes | yes | Pic⁰ = kernel of L ↦ φ_L |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | [2] an isogeny |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.11 | yes | yes | principal quotient, finite field of definition, inseparable allowed |
| 3.1 | SelmerIwasawaCohomology §2.12a | yes | yes | elliptic comparison of Sha carriers |
| 3.1 | SatoTateGroups §8.3 | yes | yes | geometric simplicity |
| 3.1 | HeightsRationalPointsAndObstructions §1.4 | yes | yes | Check: Sel² = (ℤ/2)², Sha[2] = 0 |
| 3.2 | SelmerIwasawaCohomology §2.11 | yes | yes | corank, additive, r for (ℚ_p/ℤ_p)^r |
| 3.2 | SelmerIwasawaCohomology §2.12a | yes | yes | carriers |
| 3.2 | SelmerIwasawaCohomology §2.28 | yes | yes | Check: (iii) rational ± decomposition |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes | yes | A(K) = ℤ^r ⊕ finite |
| 3.3 | SelmerIwasawaCohomology §2.12a | yes | yes | Kummer maps and descent sequences |
| 3.4 | SelmerIwasawaCohomology §2.11 | yes | yes | corank |
| 3.4 | SelmerIwasawaCohomology §2.12a | yes | yes | finite Sel_φ; `finiteCotype_primaryDecomposition` |
| 3.4 | ProfiniteCohomology §10.2 | yes | yes | compact G, filtered colimits of discrete coefficients |
| 3.5 | SelmerIwasawaCohomology §2.12a | yes | yes | local conditions, local comparison |
| 3.5 | SelmerIwasawaCohomology §2.28 | yes | yes | Check: σ-eigenspaces |
| 3.5 | ProfiniteCohomology §2.4 | yes | yes | inner automorphisms act trivially |

- Downstream use: `shaFiniteness_tfae` (2.2; the equivalence a roadmap bounding periods would consume, per Downstream consumers), 9 clauses: number fields in u → Mathlib `NumberField`; A → Tau Ceti `AbelianVariety`; Ш → `sha` (Mathlib `ContinuousCohomology.tateShafarevich`, Tau Ceti `Place.Completion`, `ofDiscreteModule`); finite, finite exponent → Mathlib `Finite`, `AddMonoid.ExponentExists`; geometrically simple → `IsGeomSimple` (SatoTateGroups §8.3); symmetric principal L → `IsSymmetricPrincipal` (Tau Ceti `mumfordPicardMap`, `IsAmple`, `pullback`, `mulBy`), meaning → 2.1; finite extension → number field with `Algebra F F′`; base change → Tau Ceti `baseChange`; proof → 1.1–1.4, 2.3, 2.4.
- Downstream use: `finrank_tateModule_pSelmer_of_periodBound` (3.2(b)), 7 clauses: period bound → 2.1(iii); A, K → Tau Ceti, Mathlib; p → `Fact p.Prime`; Sel_(p^∞) → `pSelmer` = 3.4(b) (`primaryPoints`, `primaryInclusion`, Tau Ceti `coeffMap`); T_p over ℤ_p → Tau Ceti `TateModule` (instance found by elaboration); rank → `RationalPoints`, `Module.finrank`, HeightsRationalPointsAndObstructions §1.7; proof → 2.2, 3.4(c)–(e).
- Downstream use: `finite_sha_iff_exponentExists` (1.4), 4 clauses: A over a number field → Tau Ceti; Ш → `sha`; finiteness, exponent → Mathlib; finite Ш[n] → SelmerIwasawaCohomology §2.12a.
- Source locators: 27 checked against OAI26TSF, read at the authors' repository (pp. 1, 2, 3, 14, 40, 517, 532, 534, 595, 599–601; Lemma 1.3's proof also on the rendered page 3, which has "over k̄₀" where the text extraction loses the bar; bibliography entries [31], [32] are OAI26RHE, OAI26ERH); OAI26CC ShaAV.lean and ShaFiniteness.lean read (structure fields, meet of the two kernels, theorem names).
- Library declarations opened at the pins: Tau Ceti `AbelianVariety` (AbelianVariety/Basic.lean), `mumfordPicardMap` and `mumfordPicardMap_app` (PicardFunctor/Mumford.lean), `TateModule` (Algebra/Module/Torsion/TateModule.lean), `WeierstrassCurve.sha`, `finite_torsionBy_sha` (EllipticCurve/GaloisCohomology/Selmer/NumberField.lean), `coeffMap` (ContCohomology/Functoriality.lean), Mathlib `ContinuousCohomology.tateShafarevich` (ContCohomology/Sha.lean); 45 further names of the README found by declaration search, none missing.
- Cross-roadmap citations: the 56 *Needs:* citations above, plus KatoEulerSystems §7.9, EllipticCurves Layer 7, AbelianVarietiesOverFiniteFields §5.3, SelmerIwasawaCohomology §§2.12, 2.26, 4.29, HeightsRationalPointsAndObstructions §§1.3, 3.17a–3.17d, ProfiniteCohomology §§6.2, 10.5 (headings found on main); RiemannHypothesisStatementsAndConsequences is a package on the board and a folder of an open pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 58 roadmaps, 205 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7aa8c96fd2d4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `declaration uses sorry` warnings (lines 161, 234, 244, 289) and nothing else; `#check @` on six declarations matches the README; no sorry'd data, no `set_option`; `metadata.toml` has `topic = "math.NT"` and `core = true`. No change outside the folder.

Overlap check: read SelmerIwasawaCohomology (main and its two open revisions), RationalTwoTorsionTwoConverse, EllipticCurveModularityPartIIGL2TypeAbelianVarieties, NeronModelsAndSemistableAbelianVarieties, AbelianVarietiesOverFiniteFields, CyclicCoverDescent. Shared: the abelian `Sel_{p^∞}(A/K)`, used without definition by KatoEulerSystems §7.9 and by an open revision of SelmerIwasawaCohomology; its owner is this roadmap's 3.4. Geometric simplicity over finite fields is owned by AbelianVarietiesOverFiniteFields §5.3 and not used here. `ShaFinitenessConjecture` is owned by HeightsRationalPointsAndObstructions §6.5 and cited. Nothing else shared.

Source independence: 19 passages compared with 2 sources (13 sampled sections and 5 further passages against OAI26TSF, the `Suggested.lean` carrier against OAI26CC), none shared beyond what the mathematics forces (the route of 3.3 and OAI26TSF line 30012 share the one-line computation "mhQ = P, m(hQ) = P"); largest share OAI26TSF, 17 of 25 source citations; contents compared with OAI26TSF (Parts I–IV, §§1–30): independent, the roadmap draws only on §1.2, §1.5 and §30.1, in the order 2.2 needing Layer 1 and 3.2 needing 2.2 forces. Lean reuse from OAI26CC is reported to the human reviewers.

Research link: Layer 2 is the reduction (Lemma 1.3) on which OpenAI's 2026 manuscript OAI26TSF rests its claimed proof of the Tate–Shafarevich conjecture (Cassels; Tate, as its introduction cites them); Layer 3 is its Corollaries 1.8 and 30.1 on p^∞ descent. Rests on OAI26TSF §§1, 1.2, 1.5 and 30, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance: the headlines are OAI26TSF Theorem 1.1, Lemma 1.3, Corollaries 1.8 and 30.1, an unrefereed preprint read in github.com/openai/math, built on its arithmetic tensor geometry (§1.3). Field: number theory. No author matches CBirkbeck.

## Not verifiable

- OAI26lib files ShaAV/NoSimpleBad.lean, ShaAV/NoBad.lean and the guide lean/docs/386.md (Scope, "Not planned here"): not read; ShaAV/Finiteness.lean was fetched, and the description of the other files' content was not checked against them.
- OAI26ERH Theorem 1.1 and OAI26RHE Theorem 3.5: checked only as entries [32] and [31] of OAI26TSF's bibliography and its §1.1, p. 2; the two preprints themselves were not opened.

## Source issues

- none

## For the human reviewers

- Licence: `specClosure`, `specGalois`, `GeometricPoints` and its Galois action in `TauCetiRoadmap/TateShafarevichFiniteness/Suggested.lean` are adapted, renamed, from openai/math `lean/ComparatorChallenges/ShaAV.lean`, whose header is Apache-2.0 ("The Formal Conjectures Authors"); a docstring credits it.
