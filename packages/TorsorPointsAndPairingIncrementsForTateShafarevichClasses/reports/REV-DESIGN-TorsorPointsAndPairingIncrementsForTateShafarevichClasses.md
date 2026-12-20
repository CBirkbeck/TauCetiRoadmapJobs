<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40292#issuecomment-7888094281 -->
Review (claude) of 810ab5f

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources (2.2 route against the proof of Lemma 1.3; 3.2(a)–(c) against Corollary 1.8 and its proof; 3.2(d) and the change-of-level route against Corollary 30.1 and its proof; the Conventions on Selmer groups against Definition 1.2; 2.1(i) against Theorem 1.1; the last-step paragraph of Downstream consumers against the proof of Theorem 1.1; 1.1 and 1.4 against the first paragraph of the proof of Lemma 1.3 and the paragraph after Theorem 1.1; the Check of 2.1 against OAI26CC), none copied; the longest shared run is about eight words in the statement of 3.2(d) (OAI26TSF line 30010), which the mathematics forces, and the change-of-level route follows the two-line computation of OAI26TSF lines 30012–30015 in its own words; largest share OAI26TSF, 18 of 30 locators; contents compared with OAI26TSF: independent (its thirty sections are the tensor-geometric argument; Layers 1–3 correspond to its §1.2, one corollary of §1 and two pages of §30, in an order the needs lines force: 2.2 needs 1.1–1.4, 3.2 needs 2.2).

**Research link:** the headline targets are the reduction (Lemma 1.3) and descent corollaries (Corollaries 1.8, 30.1) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), with the conjecture of Tate and Shafarevich as stated there; rests on OAI26TSF and the README's Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the unrefereed OpenAI preprint, whose Lean library (openai/math, guide lean/docs/386.md, ShaAV/Finiteness.lean) carries finiteness of Ш, its reduction and the Selmer corank statement; this meets the published-mathematics and personal-mathematics tests. Field: number theory. Fit: built on Tau Ceti's abelian varieties and Mathlib's Ш.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The planned addition to AbelianSchemesAndArithmeticModuli Layer A6 defines geometric simplicity, which SatoTateGroups §8.3 and AbelianVarietiesOverFiniteFields §5.3 already define on main, and the draft unit cites a consumer of its own supplier

   The predicate of 2.1(iii)–(v) would have three owners, and the supplier would point at a roadmap that depends on it. SatoTateGroups §8.3 (`TauCetiRoadmap/SatoTateGroups/README.md`, the section "Simple, geometrically simple, squarefree, primitive, isotypic") defines, for an abelian variety over any field of characteristic zero (the standing hypothesis of its Layer 8), `IsGeomSimple A := IsSimple (A.baseChange k̄)` with `IsSimple` from AbelianSchemesAndArithmeticModuli §A6.4, and proves that geometric simplicity implies simplicity and is decided over the endomorphism field of its §8.2, a finite Galois extension. AbelianVarietiesOverFiniteFields §5.3 defines `IsGeometricallySimple A := IsSimple (A.baseChange (AlgebraicClosure K))` by the same formula. The design mentions only the second, describes it as the predicate "over finite fields" and calls the addition "its form over every field" (the paragraph on geometric simplicity under "Stated by other roadmaps and cited", and the last sentences of the draft unit in the supplier contracts); SatoTateGroups is not mentioned. The draft unit also cites AbelianVarietiesOverFiniteFields §5.3 in a Check and in its closing sentence, and that roadmap's §5.3 needs AbelianSchemesAndArithmeticModuli §§A6.4 and A6.7, so the new section of the supplier would cite upward.

   Layers 2 and 3 use the predicate only over number fields, which SatoTateGroups §8.3 covers. The smallest change: cite SatoTateGroups §8.3 for the predicate and for "geometrically simple implies simple" (in the Conventions, in 2.1 and in the supplier contracts), and keep as new only what no roadmap states: invariance under algebraic extension and under isogeny, dimension one, and the splitting of `A_{K′}` into geometrically simple factors after a finite extension. Since a section of AbelianSchemesAndArithmeticModuli cannot cite SatoTateGroups, these remaining statements are stated in this roadmap (a section of Layer 2 before 2.1, needing SatoTateGroups §§8.2 and 8.3, AbelianSchemesAndArithmeticModuli §§A3.3, A3.4, A6.3 and A6.5 and SchemeAndStackFoundations §0.9), with a sentence saying that they belong with the theory of simple abelian varieties. If the author prefers to keep a section in the supplier, it states the splitting theorem directly in terms of `IsSimple` of the base change to an algebraic closure, defines no predicate and cites no consumer of that roadmap. The Weil-restriction and `(T² − 2)²` examples remain true and can stay as Checks of the section in this roadmap.

2. **F02** (P2) Sections 1.2 and 1.3 take the map `f_* : Ш(A/k) → Ш(B/k)` for an arbitrary homomorphism from SelmerIwasawaCohomology §2.12a, which supplies it only for isogenies

   Section 1.3 is built on the projections and inclusions of `A × B`, which are not isogenies, and the third Check of 1.2 uses the zero homomorphism, so an implementer of Layer 1 finds no supplied map to work with. Section 1.2 says that the map induced by a homomorphism f "carries Ш(A/k) into Ш(B/k) (SelmerIwasawaCohomology §2.12a)", and the supplier contract lists "functoriality in isogenies and homomorphisms" under §2.12a. I read §2.12a on main: homomorphism compatibility is stated for the point groups and the torsion kernels; the local `H¹` comparison is "compatible with Kummer maps and isogenies"; the descent sequence gives `ker(Ш(A/K) → Ш(B/K))` for an isogeny; the Kummer conditions have "isogeny functoriality". A map on Ш along a general homomorphism is not stated there.

   The statement is true and short, so the repair is to own it: in 1.2, "construct f_* and prove that it carries Ш(A/k) into Ш(B/k)" becomes part of the target. A homomorphism acts Galois-equivariantly on geometric points (HeightsRationalPointsAndObstructions §1.0a), the coefficient map commutes with the restriction maps along `Field.absoluteGaloisGroup.map` to each completion (functoriality of Mathlib `ContinuousCohomology.map`), and Ш is the joint kernel of those restrictions. Then narrow the contract line for §2.12a to "functoriality in isogenies; homomorphism compatibility of points and torsion". Tested on the instance that failed: for the projection `A × B → A`, the route gives the map with no appeal to isogenies.

**Summary.** The mathematics of the three layers and of the five planned supplier sections recomputes soundly, and every source locator I opened holds, but the design needs changes on two points of ownership. The planned addition to AbelianSchemesAndArithmeticModuli defines geometric simplicity although two roadmaps on main already define it, and the draft unit cites one of them, a consumer of that supplier (R01); Layer 1 attributes the push-forward on Ш along arbitrary homomorphisms to a supplier section that states it only for isogenies (R02). There are six small corrections and one format note, none blocking.

## C01 — The declaration `TauCeti.AlgebraicGeometry.AbelianVariety.baseChangePointMulEquiv` does not exist at the pin

Section 1.1 (route and needs line) and the supplier contracts list it in the namespace of abelian varieties. At the pinned Tau Ceti the declaration is `TauCeti.GroupScheme.baseChangePointMulEquiv` in `TauCeti/AlgebraicGeometry/GroupScheme/BaseChange.lean`; it is a statement about a group object `G` over a scheme and a morphism `s : Y ⟶ X`, not about `AbelianVariety.baseChange`. Use that name, and say in the route that it is applied to the group object underlying A.

## C02 — Four needs lines cite a whole supplier layer "with its addition"

Sections 2.1, 2.2, 3.1 and 3.2 need "AbelianSchemesAndArithmeticModuli Layer A6, with its addition", "Layer A3, with its addition" or "SelmerIwasawaCohomology Layer 2, with its additions". As written each makes the section wait for an entire layer (Layer A6 runs to §A6.43, Layer 2 to §2.28) where one new section and a few old ones are used. When the additions receive their ids, replace each by the sections used: for 3.2, for instance, the three new sections with SelmerIwasawaCohomology §§2.11 and 2.12a.

## C03 — "The later parts of this family" are given ownership, but no such roadmap exists

The Downstream consumers section and the last bullet of "Not planned here" say that the manuscript's objects and its last step "belong to the later parts of the family". No roadmap of that description is on main, in an open pull request or among the board's packages. Say that these are outside this roadmap and planned, and name what a later part would still need that nobody owns (the tensor models of the manuscript's Theorem 21.3 and the pairing increment of its Definition 23.1).

## C04 — The first Check of 3.1 identifies an unconditional theorem with the conditional statement (b)

It ends "its theorem is (b) for K = ℚ". The collection's statement (OAI26CC, ShaFiniteness.lean, `WeierstrassCurve.Affine.Rat.finite_tateShafarevich`) asserts finiteness outright, whereas (b) is an implication from the period bound. Write "its theorem is the conclusion of (b) for K = ℚ". The third Check of 2.1 has the same shape ("its theorem is (i) in the lowest universe") and reads correctly because (i) is itself the proposition asserted.

## C05 — OAI26RHE Theorem 3.5 is not in §3.3.8

The References and the manifest cite "Theorem 3.5 (§3.3.8)". The theorem (the arithmetic tensor product formula) is stated at OAI26RHE line 5738, before the paper says that its Sections 3.2 and 3.3 prove it (line 5791); §3.3.8 (line 8847) is a later subsection on the normalisation for number fields. Cite Theorem 3.5 alone, or "Theorem 3.5, proved in §§3.2–3.3".

## C06 — The title names objects that this roadmap does not contain

The title is "torsor points and pairing increments for Tate–Shafarevich classes"; the Summary says the family carries the name of the argument. Neither torsor points nor pairing increments occur in any target, so a reader who searches for the exponent bounds or the reduction will not find them under this title. A title that describes what is proved here (for instance the reduction of finiteness of Ш to a period bound) would serve readers better; the family name could stay in the Summary. This is offered, not required.

## N01 — Which model of `G_K` is meant in 3.1

The Conventions fix `G_K = Field.absoluteGaloisGroup K` (Mathlib, on the algebraic closure), while `WeierstrassCurve.sha` and `TauCeti.galoisSubgroup` are stated on Tau Ceti's `AbsoluteGaloisGroup K` of the separable closure, and 3.1 writes `H¹(G_K, E(Kˢ))`. One clause in 3.1 saying that the comparison of SelmerIwasawaCohomology §2.12a passes between the two models would remove the ambiguity.

## Questions for the author

- Is the addition on symmetric principally polarised models meant for every field, including characteristic 2? The route chooses x with `φ_{L₁}(2x) = [−1]^*L₁ ⊗ L₁⁻¹` using surjectivity of [2] on K̄-points, which holds in every characteristic, so I believe so; I did not check that AbelianSchemesAndArithmeticModuli §A3.11 delivers `L₁` over a finite, possibly inseparable, extension in the form the route uses beyond reading its statement.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 kernel of restriction killed by [K : k] | K = k; Reichardt–Lind curve over ℚ(√2) | index 1, kernel 0; `Y = 2y` gives `Y² = 2x⁴ − 34`, points at infinity `Y/x² = ±√2`, class dies over ℚ(√2), killed by 2 | holds | none |
| 1.2 kernel of φ_* killed by n when ψ ∘ φ = [n] | φ = ψ = id; φ = [n], ψ = id; φ = 0 | kernel 0; kernel = Ш[n], bound attained; ψ ∘ 0 = 0 ≠ [n], kernel all of Ш | holds; Checks true | R02 on the source of f_* |
| 1.3 Ш(A × B) = Ш(A) × Ш(B) | B = 0; A = B = E; exponents 2 and 3 | Ш(A); 2-torsion of order `(#Ш(E)[2])²`, diagonal proper when Ш(E)[2] ≠ 0; lcm = 6, exact | holds | R02 (projections are not isogenies) |
| 1.4 finite ⇔ finite exponent, given finite G[n] | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | no exponent, infinite; exponent 2, G[2] infinite (hypothesis fails); G[n] = 0, no exponent, infinite; exponent 1 | holds in both directions | none |
| 2.1 implications (i)⇒(ii)⇒(iii)⇒(iv), (i)⇒(v) | zero variety; F′ = F | not simple, clauses (iii)–(v) silent; F is a finite extension of itself, so (i) contradicts a pair as in (v) | holds | R01 for the predicate |
| 2.2 (iii)⇒(ii) | dimension 0 (r = 0); E × E′ over ℚ | empty product, bound `[K:k]·n·1`; K = ℚ, n = 1, bound lcm(e, e′) | holds | none |
| 2.2 (iv)⇒(iii) and (v)⇒(i) | X with isogeny u to principally polarised Y over F′; infinite Ш(A/k) | bound `[F′:F]·n·e`; finite kernels (1.1, 1.2) keep the image infinite, one factor infinite, stays infinite over every F′ by 1.1 | holds | none |
| 2.2 Check, Weil restriction R of E/ℚ(i) | E not isogenous to E^σ | abelian curves in `E × E^σ` are the two factors (Hom(E, E^σ) = 0), swapped by σ, so R is simple over ℚ and `R_{ℚ(i)} ~ E × E^σ` is not geometrically simple | true | none |
| 3.1 (a), (b) | `y² = x³ − x` over ℚ | E(ℚ)/2 has 4 elements = #Sel_2, Ш[2] = 0, so Ш[2^∞] = 0; dimension 1 gives geometric simplicity | holds | C04 |
| 3.2 (a)–(c) | r = rank, Ш[p^∞] ≅ (ℚ_p/ℤ_p)^s ⊕ F | Sel ≅ (ℚ_p/ℤ_p)^{r+s} ⊕ F; image of A(K) ⊗ ℚ_p/ℤ_p is maximal divisible iff s = 0; then T_p = ℤ_p^r, V_p of dimension r; torsion T contributes nothing | holds | none |
| 3.2 (d) and the change-of-level addition | h = 1; m = 2 on `y² = x³ − x`; general | identity; Ш[2] = 0 so every h works; `(hШ)[m] = h·Ш[mh]` (x = hy, mx = 0 ⇒ mhy = 0), zero iff h kills Ш[ℓ^∞] for each ℓ dividing m, since a nonzero ℓ-primary group has ℓ-torsion | holds, unconditionally in the "h kills" form | none |
| Conventions, direction of level maps | E(ℚ) = ℤP | P in E(ℚ)/2 goes to 2P in E(ℚ)/4, of order 2; colimit of ℤ/p^m along p is ℚ_p/ℤ_p | holds | none |
| Conventions, Galois action | `(i, 1 − i)` on `y² = x³ − x` | `i³ − i = −2i = (1 − i)²`; conjugate `(−i)³ + i = 2i = (1 + i)²`; `P ∘ Spec(στ) = (τ·P) ∘ Spec σ`, a left action | holds | none |
| Addition: field automorphisms | pair (`g ↦ σ̃⁻¹gσ̃`, `P ↦ σ̃P`) | compatible: `σ̃(σ̃⁻¹gσ̃ · P) = g · σ̃P`; Kummer cocycle `g ↦ gQ − Q` goes to `g ↦ g(σ̃Q) − σ̃Q`, that of σP; composition gives a left action; two lifts differ by an inner automorphism | holds | none |
| Addition: symmetric principal polarisation | E, `L₁ = O((P))` | φ(a) ↔ −a; `[−1]^*L₁ ⊗ L₁⁻¹` ↔ −2P; x = P + T, T ∈ E[2]; `t_x^*L₁ = O((−T))`, symmetric; O((P)) symmetric iff 2P = 0; general identity `[−1]^*t_x^*L₁ ≅ L₁ ⊗ φ(−x) ⊗ φ(2x)` checked | holds | none |
| Addition: passage to p^∞, (b) | fixed target ∏_v H¹(K_v, A) | filtered colimit of kernels into a fixed target is the kernel of the colimit map | holds | none |
| Addition: geometric simplicity (d), (e) | elliptic curve; E × E′; zero variety; `(T² − 2)²` over 𝔽₂ | simple; not; not (dimension 0); isogenous to E² over 𝔽₄ | true | R01 on ownership |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SelmerIwasawaCohomology §2.12a | yes, main | yes | Ш over all places, restriction to finite extensions, finite Ш[n] |
| 1.1 | ProfiniteCohomology §10.7 | yes, main | yes | annihilation by the index |
| 1.2 | SelmerIwasawaCohomology §2.12a | yes | no, for non-isogenies | R02 |
| 1.2 | ProfiniteCohomology §1.7 | yes | yes | additivity of `map` in the coefficient map |
| 1.2 | HeightsRationalPointsAndObstructions §1.0a | yes | yes | integer multiplication, homomorphisms on points |
| 1.2 | AbelianSchemesAndArithmeticModuli §§A3.1, A3.2, A3.3, A3.4, A6.41 | yes | yes | quotient initial among maps killing the kernel; quasi-inverse in A6.41 |
| 1.3 | SelmerIwasawaCohomology §2.12a; ProfiniteCohomology §1.7; HeightsRationalPointsAndObstructions §1.0a | yes | partly | R02 for the projections |
| 1.4 | SelmerIwasawaCohomology §2.12a | yes | yes | finite Ш[n] for n ≥ 1 |
| 2.1 | HeightsRationalPointsAndObstructions §6.5 | yes | yes | `ShaFinitenessConjecture` |
| 2.1 | AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 | yes | yes | Mumford map, polarisations |
| 2.1, 2.2, 3.1 | AbelianSchemesAndArithmeticModuli Layer A6, with its addition | layer yes, addition planned | see R01 | C02 |
| 2.2 | AbelianSchemesAndArithmeticModuli Layer A3, with its addition | layer yes, addition planned | draft unit recomputed | rests on §§A2.8, A3.11, A2.10, A2.2, A3.2, each read |
| 3.1 | SelmerIwasawaCohomology §2.12a | yes | yes | elliptic comparison with EllipticCurves Layer 7 |
| 3.2 | SelmerIwasawaCohomology Layer 2, with its additions | layer yes, additions planned | draft units recomputed | §§2.11, 2.12a read; C02 |
| 3.2 | HeightsRationalPointsAndObstructions §1.7 | yes | yes | Mordell–Weil |
| 3.2 Check | SelmerIwasawaCohomology §2.28(iii) | yes | yes | rational ± decomposition |
| additions | ProfiniteCohomology §§2.4, 10.2; SchemeAndStackFoundations §0.9; AbelianSchemesAndArithmeticModuli §§A2.2, A2.8, A2.10, A3.11, A6.3, A6.4, A6.5 | yes | yes | each opened on main |
| addition (Layer A6) | AbelianVarietiesOverFiniteFields §5.3 | yes | yes | upward for the supplier: R01 |
| Scope | SelmerIwasawaCohomology §§2.12, 2.26, 4.29; HeightsRationalPointsAndObstructions §§1.3, 1.4, 3.17a–3.17d; ProfiniteCohomology §§6.2, 10.5; EllipticCurves Layer 7; RiemannHypothesisStatementsAndConsequences | yes | yes | deferrals only |

## Verified sound

- Dependency check: `candidate: TorsorPointsAndPairingIncrementsForTateShafarevichClasses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections`; `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 499e97f3ed36`.
- Sources, the sampled targets 1.1–1.4, 2.1, 2.2, 3.1, 3.2 and every other locator of the README (18 into OAI26TSF): Theorem 1.1 and the paragraph after it (p. 1, lines 21–25); §1.1 inputs (p. 2, lines 86–89); Definition 1.2 and (1.1) (p. 2, lines 93–99); Lemma 1.3 and proof (p. 3, lines 102–124); Corollary 1.8 (p. 14, line 663); Proposition 2.24 (p. 40); Theorem 21.3 (p. 517); Definition 23.1 (p. 532); Proposition 23.4 (p. 534, bound `P⁻⁴` at line 26711); Theorem 29.1 (p. 595, bound `c/P`); §30 proofs (pp. 599–600); Corollaries 30.1 and 30.2 (p. 600); §30.2 and Proposition 30.3 (p. 601). OAI26CC: both statement files read, the structure has four fields matching `TauCeti.AlgebraicGeometry.AbelianVariety` (`toOver`, `grpObj`, `isProper`, `geometricallyIntegral`). OAI26lib: Finiteness.lean (`SAV.afterBaseChange`, `SAV.main`), NoSimpleBad.lean, NoBad.lean. OAI26ERH Theorem 1.1 (p. 1). One slip: C05.
- Library declarations opened at the pins: Mathlib `ContinuousCohomology.tateShafarevich`, `tateShafarevich_eq_ker_pi`, `mem_tateShafarevich` (`Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean`), `AddMonoid.ExponentExists`, `AddSubgroup.torsionBy`, `Field.absoluteGaloisGroup.map`; Tau Ceti `TauCeti.galoisSubgroup`, `galoisSubgroup_index`, `galoisSubgroupEquiv`, `absoluteGaloisGroupExtend`, `TauCeti.ContinuousCohomology.index_nsmul_eq_zero_of_res_eq_zero`, `isAddTorsion_continuousCohomology`, `continuousCohomology_preservesFilteredColimits`, `TauCeti.ContCohomology.explicitConj1_eq_id_of_mem`, `TauCeti.TateModule`, `TauCeti.TateModule.exact_map`, `WeierstrassCurve.sha`, `mem_sha_iff`, `sha_eq_shafarevichTateGroup`, `finite_torsionBy_sha`, `toAbelianVariety`, `dim_toAbelianVariety`, `toAbelianVarietyBaseChangeIso`, and `AbelianVariety.baseChange`, `prod`, `trivial`, `mulBy`, `IsIsogeny`, `dim`. One name wrong: C01. The pins stated in the README equal those of the content repository's manifest.
- Placement of the planned additions: the last units are SelmerIwasawaCohomology §2.28, AbelianSchemesAndArithmeticModuli §A3.13 and §A6.43, as the design says; both suppliers are on main. Neither open revision of SelmerIwasawaCohomology that I read adds a section after §2.28.
- Duplication audit by object: abelian `Sel_{p^∞}`, the change-of-level maps, the action of field automorphisms on Selmer groups, exponent bounds for Ш under restriction, isogeny and product, and symmetric principally polarised models were searched in the roadmaps on main and at the open heads. SelmerIwasawaCohomology §2.12 has the elliptic `Sel_{p^∞}` only and §2.28 uses a conjugation action on `Sel_n(A/K)` without defining it; no owner found for the others. Geometric simplicity has owners: R01. FaltingsFinitenessAndIsogenyTheoremsPartII §5.4 states a quantitative factorisation over extensions of a number field; it does not state the splitting into geometrically simple factors after a finite extension.
- Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, SelmerIwasawaCohomology (both open revisions), RationalTwoTorsionTwoConverse, NeronModelsAndSemistableAbelianVarieties, CyclicCoverDescent, AbelianVarietiesOverFiniteFields; shared object: geometric simplicity, owned on main by AbelianVarietiesOverFiniteFields §5.3 and SatoTateGroups §8.3 (R01); nothing else shared.
- Downstream use: the equivalence of 2.2, 7 clauses: number fields in one universe → Mathlib `NumberField`; abelian variety and base change → Tau Ceti `AbelianVariety`, `AbelianVariety.baseChange`; Ш(A/k) → SelmerIwasawaCohomology §2.12a; finite exponent → Mathlib `AddMonoid.ExponentExists`; geometrically simple → SatoTateGroups §8.3 (R01); symmetric ample L with φ_L an isomorphism → AbelianSchemesAndArithmeticModuli §§A2.3, A2.5 and the Conventions; finite extension F′ → Conventions.
- Downstream use: 3.1(b), 4 clauses: W elliptic → Mathlib `WeierstrassCurve.IsElliptic`; Ш(W/K) → Tau Ceti `WeierstrassCurve.sha`; comparison with Ш(E_W/K) → SelmerIwasawaCohomology §2.12a; period bound → 2.1(iii).
- Downstream use: 3.2, 6 clauses: `Sel_{p^∞}(A/K)`, Kummer map, level maps and automorphism action → the three planned sections of SelmerIwasawaCohomology Layer 2 (recomputed above); corank → SelmerIwasawaCohomology §2.11; rank → HeightsRationalPointsAndObstructions §1.7; Tate module → Tau Ceti `TauCeti.TateModule`; finiteness of Ш → 2.2; maximal divisible subgroup → SelmerIwasawaCohomology §2.12a (structure of Ш[p^∞]).
- No `Suggested.lean` at the design stage: no elaboration, no padding probe. This lane does not elaborate.
- Principles: no route-specific shortcut (p = 2 and real places included, all number fields), no re-planned roadmap beyond R01, no algorithm, no machine path in the three files, no gap token in the README.
- Source independence: 9 passages compared with 2 sources (2.2 route against the proof of Lemma 1.3; 3.2(a)–(c) against Corollary 1.8 and its proof; 3.2(d) and the change-of-level route against Corollary 30.1 and its proof; the Conventions on Selmer groups against Definition 1.2; 2.1(i) against Theorem 1.1; the last-step paragraph of Downstream consumers against the proof of Theorem 1.1; 1.1 and 1.4 against the first paragraph of the proof of Lemma 1.3 and the paragraph after Theorem 1.1; the Check of 2.1 against OAI26CC), none copied; the longest shared run is about eight words in the statement of 3.2(d) (OAI26TSF line 30010), which the mathematics forces, and the change-of-level route follows the two-line computation of OAI26TSF lines 30012–30015 in its own words; largest share OAI26TSF, 18 of 30 locators; contents compared with OAI26TSF: independent (its thirty sections are the tensor-geometric argument; Layers 1–3 correspond to its §1.2, one corollary of §1 and two pages of §30, in an order the needs lines force: 2.2 needs 1.1–1.4, 3.2 needs 2.2).
- Research link: the headline targets are the reduction (Lemma 1.3) and descent corollaries (Corollaries 1.8, 30.1) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), with the conjecture of Tate and Shafarevich as stated there; rests on OAI26TSF and the README's Summary.
- Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the unrefereed OpenAI preprint, whose Lean library (openai/math, guide lean/docs/386.md, ShaAV/Finiteness.lean) carries finiteness of Ш, its reduction and the Selmer corank statement; this meets the published-mathematics and personal-mathematics tests. Field: number theory. Fit: built on Tau Ceti's abelian varieties and Mathlib's Ш.

## Not verifiable

- The remaining files of OAI26lib named in the manifest's locator (Bridge.lean, Comparator.lean, Descent/Interfaces.lean, Line/Standard.lean, Twist/Action.lean, AV/Basic.lean) were not opened; the README cites them only in "Not planned here" and no statement rests on them.
- The page of Theorem 3.5 in OAI26RHE was not read from a running head; the README gives none.
- The universe in which HeightsRationalPointsAndObstructions §6.5 states `ShaFinitenessConjecture` is not fixed by its text (its `Suggested.lean` does not declare it), so "(i) is that predicate" in 2.1 could be checked only up to the universe.
- Automatic checks set aside as false positives: none.

## Source issues

- **Gap** in OAI26TSF at Lemma 1.3, proof, p. 3: the source decomposes the counterexample into simple factors over the ground field and then treats a factor as geometrically simple; it should decompose over an algebraic closure and descend the factors to a finite extension; affects the proof.

## For the human reviewers

- Licence: OAI26CC's two statement files carry an Apache-2.0 header of another project with copied Mathlib attribution (manifest `version_note`); the README cites them by path and declaration only and takes no declaration from them.
- Scope: every headline locator is into one unrefereed, machine-written preprint (OAI26TSF) and its Lean library; the review applied maintainers' decision 1 on the strength of lean/docs/386.md and ShaAV/Finiteness.lean.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "810ab5f96ef66889e15d2b4223055962ac4a9b33", "job": "REV-DESIGN-TorsorPointsAndPairingIncrementsForTateShafarevichClasses", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
