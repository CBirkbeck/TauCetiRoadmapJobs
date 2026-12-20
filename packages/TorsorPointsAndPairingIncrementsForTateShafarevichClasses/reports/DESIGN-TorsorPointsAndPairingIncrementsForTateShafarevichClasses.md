# DESIGN-TorsorPointsAndPairingIncrementsForTateShafarevichClasses — design report

Deliverables: `packages/TorsorPointsAndPairingIncrementsForTateShafarevichClasses/design/README.md`, `design/plan.json`, `sources.toml` (cited_for updated, one locator added) and this report. No text was missing, so there is no `needs-references.toml`.

Validator: `design of TorsorPointsAndPairingIncrementsForTateShafarevichClasses: 3 layers, 8 targets, 25 tests, 5 gaps (5 for suppliers)`; `validate_plan` returns no problems.

## 1. What the design covers

The design follows the triage (target.md) with two changes of ownership, explained in §3.

| Layer | Sections | Content |
|---|---|---|
| 1. Exponent bounds for Tate–Shafarevich groups | 1.1–1.4 | restriction kernel killed by [K : k]; isogeny kernel killed by n when ψ ∘ φ = [n]; Ш of a product; a group with finite n-torsion is finite iff it has finite exponent |
| 2. The reduction to geometrically simple principally polarised varieties | 2.1–2.2 | the five predicates (i) finiteness = HeightsRationalPointsAndObstructions §6.5, (ii) exponent bound, (iii) period bound, (iv) principally polarised symmetric form, (v) the manuscript's persistence form; their equivalence in every universe |
| 3. Consequences of the period bound | 3.1–3.2 | elliptic curves (unconditional iff, conditional finiteness of Tau Ceti's `WeierstrassCurve.sha`); Selmer groups at p^∞ (Corollaries 1.8 and 30.1 of the manuscript) |

Map from the triage ids: A1 → 1.1; A2 → 1.2, 1.3; A3 → 1.4; A4 → 2.1, 2.2; B0 → 2.1(iii); B1 → 2.2 ((iii) ⇒ (i)); B2 → 3.1; B3 → Checks of 2.1 and 3.1; C1, C2 → planned additions to SelmerIwasawaCohomology Layer 2; C3 → 3.2; D1, D2, D4 → Scope and ownership; D3 → Downstream consumers.

Headline statements for the package's `Suggested.lean`: the restriction bound (1.1), the equivalence (2.2), the elliptic statement (3.1) and, through the additions, the p^∞ sequence. The README backticks no name of this roadmap's own; proposed Lean names are in plan.json only.

## 2. Planned supplier additions (the five gaps)

Each gap is a statement that a supplier on main should own; the package writes it as a new section at the end of the named layer. The README lists all five under "Exact supplier contracts", with statements, routes, Checks and locators.

| Gap | Supplier, layer | Needed by |
|---|---|---|
| `geometric-simplicity` | AbelianSchemesAndArithmeticModuli, Layer A6 (after §A6.43) | 2.1, 2.2, 3.1 |
| `principal-symmetric-model` | AbelianSchemesAndArithmeticModuli, Layer A3 (after §A3.13) | 2.2 |
| `abelian-selmer-level-change` | SelmerIwasawaCohomology, Layer 2 (after §2.28) | 3.2 |
| `abelian-selmer-p-infinity` | SelmerIwasawaCohomology, Layer 2 (after §2.28) | 3.2 |
| `selmer-field-automorphisms` | SelmerIwasawaCohomology, Layer 2 (after §2.28) | 3.2 |

The ids A3.14, A6.44 and §2.29 onward are free on main and at the heads of every open revision of these two roadmaps (checked: ASAM at #5447 and #6719 ends Layer A3 at A3.13 and Layer A6 at A6.43; SIC at #7290 ends Layer 2 at §2.28; #3403's head predates §§2.26–2.28 of main).

Maintainer note: the package lane's section check writes only the package README over content main and applies no additions, so a citation of an addition by its new id is read as UNRESOLVED there. The design cites each addition as "<Supplier> Layer N, with its addition(s)", which resolves; the package will have to choose between the addition ids and that form.

## 3. Ownership decisions and changes from the triage

- **Abelian Selmer groups at p^∞ (triage C1, C2) move to SelmerIwasawaCohomology.** SIC on main owns the finite-level abelian groups (§2.12a), the elliptic passage to p^∞ (§§2.12, 2.26), the Weil-restriction and quadratic comparisons for abelian varieties (§§2.27, 2.28, which already use `lim_m Sel_{p^m}(A/K)` and the σ-action), and coranks (§2.11). The abelian direct-limit group, its exact sequence and corank, the finite-descent stabilisation (manuscript Corollary 30.1) and the action of field automorphisms are in SIC's direction, and other roadmaps on main or in revisions of SIC use the object without defining it (KatoEulerSystems, "the classical Sel_(p^∞)(A/K), the direct limit of the [p^m]-Selmer groups of SelmerIwasawaCohomology §2.12a"; SIC §2.12b at the head of an open revision). Owned here, the object would sit after those users in the merge order; added to SIC, every one of them can cite it. Only the consequence of the period bound (3.2) stays here.
- **Geometric simplicity and models after a finite extension move to AbelianSchemesAndArithmeticModuli.** ASAM owns simplicity (§A6.4), Poincaré reducibility (§A6.5), principal quotients and their descent (§A3.11) and geometric isogeny factors (§A6.41). The general geometric-simplicity predicate is not stated anywhere for arbitrary fields (AbelianVarietiesOverFiniteFields §5.3 states it over finite fields only); the addition states it over every field, so §5.3 is its special case.
- **Layer 1 stays here.** The kernel bounds are short consequences of SIC §2.12a's functoriality and of ProfiniteCohomology §10.7, in the form the reduction uses; SIC §2.28 uses the same facts in its own route without stating them.
- **Triage target A3 loses a hypothesis.** "A torsion abelian group whose n-torsion is finite …" needs no torsion hypothesis: a group with finite exponent is torsion. 1.4 is stated without it.
- **Triage target A4 gains clause (ii)** (finite exponent for every A), which is the form `Suggested.lean` can state without a simplicity predicate (the triage's "Lean form" of B0); the README states the sharp form (iii) as the period bound.
- **Correction to the manuscript's proof of Lemma 1.3.** It applies Poincaré reducibility over the ground field k₀ and calls the factors geometrically simple; factors simple over k₀ need not be (Weil restriction of an elliptic curve over ℚ(i) not isogenous to its conjugate is ℚ-simple, geometrically E × E^σ). The route of 2.2 decomposes over k̄ and descends to a finite extension (the ASAM addition, through SchemeAndStackFoundations §0.9). Recorded as a Check of 2.2 and as a sentence of 2.2.
- **Isogeny quasi-inverses.** 1.2 takes ψ ∘ φ = [n] as a hypothesis and cites ASAM's quasi-inverse (§§A3.3, A3.4, used in §§A6.4 and A6.41) for its existence; the triage's "n = deg φ" is not claimed, since the étaleness of the kernel (Cartier) is not supplied.

Notions moved down from later roadmaps: none. Proposed Part IIs: none for the suppliers; the later parts of this family (the manuscript's objects and last step) are the Part II and onward of this roadmap, described under Downstream consumers.

Ownership against open pull requests: checked with `roadmaps grep` over the open heads and main (abelian `Sel_{p^∞}(A`, `A(K) ⊗ ℚ_p/ℤ_p`, geometric simplicity, period-bound phrasing, ShaFiniteness phrasing) and over the board's packages: no open roadmap or board package states the abelian p^∞ sequence, geometric simplicity over a general field, or the reduction. The board packages that match the word "period bound" (FaltingsFinitenessAndIsogenyTheoremsPartII, ArithmeticDynamics) use it for other objects.

## 4. Adversarial pass

Values computed by hand; "consistent" means both sides of the statement were evaluated and agree.

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| Convention: σ · P = P ∘ Spec σ | y² = x³ − x over ℚ(i), P = (i, 1 − i), σ = conjugation | i³ − i = −2i = (1 − i)²; σP = (−i, 1 + i), (−i)³ + i = 2i = (1 + i)²; Spec(στ) = Spec τ ∘ Spec σ gives (στ)·P = σ·(τ·P) | left action, coordinatewise | pinned in Conventions |
| Convention: transition maps on points | E(ℚ) = ℤP, p = 2 | E/2 → E/4: [P] ↦ [2P] = 2 ∈ ℤ/4, order 2; colim(ℤ/p^m, ·p) = ℚ_p/ℤ_p, lim(ℤ/p^m, reduction) = ℤ_p | multiplication by p, not reduction | pinned in Conventions and in the SIC addition |
| Convention: Ш over all places | y² = −(x⁴ + 1) over ℚ | −(x⁴ + 1) < 0 on ℝ, leading coefficient −1 not a real square: no real point | class nonzero in H¹, not in Ш | Check in Conventions and 3.1 |
| 1.1 restriction | K = k; Reichardt–Lind 2y² = x⁴ − 17, K = ℚ(√2); A = 0 | index 1 → kernel 0; model Y² = 2x⁴ − 34 has points Y/x² = ±√2 over ℚ(√2) → nonzero class in kernel, killed by 2 = [K : ℚ]; A = 0 → 0 | consistent | Checks added |
| 1.2 isogeny kernel | φ = ψ = id; φ = [n], ψ = id; φ = 0 on dim ≥ 1; A = 0 | kernel 0; kernel = Ш[n] (bound attained); ψ ∘ 0 = 0 ≠ [n] (an isogeny of degree n^{2g} ≥ 1), kernel all of Ш; on A = 0, [n] = id = 0, ψ = id works, kernel 0 | hypothesis ψ ∘ φ = [n], n ≥ 1, needed and sufficient | "n = deg φ" not claimed (§3) |
| 1.3 products | B = 0; A = B = E with #Ш(E)[2] = 4; exponents 2 and 3 | Ш(A × 0) = Ш(A); #Ш(E × E)[2] = 16 vs diagonal 4; lcm = 6 | consistent | Checks added |
| 1.4 finite ⇔ finite exponent | ℚ_p/ℤ_p; ⊕_ℕ ℤ/2; ℤ; 0 | G[n] = ℤ/p^{v_p(n)}: finite, not finite, no exponent; G[2] infinite (hypothesis fails), exponent 2, infinite; G[n] = 0, no exponent, infinite; exponent 1, finite | consistent; torsion hypothesis unused | hypothesis dropped |
| 2.1 predicates | A = 0; ⊕_ℕ ℤ/2; the collection's ShaAV.lean | Ш(0) = 0; per group exponent ≠ finiteness, for Ш equal by 1.4; meet over InfinitePlace and HeightOneSpectrum = kernel over their sum = all places, universe 0 | consistent | Checks added |
| 2.2 (iii) ⇒ (ii) | dim 0; E × E′ over ℚ | r = 0, empty product = 0, bound [K:k]·n·1 = 1; K = ℚ, n = 1, bound lcm(e, e′) | consistent | Checks added |
| 2.2 decomposition | Res_{ℚ(i)/ℚ}E, E not isogenous to E^σ over ℚ(i) | a dimension-one B ⊂ R over ℚ gives B_{ℚ(i)} ∈ {E × 0, 0 × E^σ} (ASAM §A6.5 Check), swapped by σ, contradiction: R is ℚ-simple; R_{ℚ̄} = E × E^σ not simple | manuscript's decomposition over k₀ insufficient | route decomposes over k̄; Check added |
| 2.2 quantifier | (iii) at F = ℚ only | R above is not geometrically simple; its factors live over ℚ(i) | the quantifier over all F is used | Check added |
| 2.2 (v) ⇔ (i) | Lemma 1.3 of the manuscript | contrapositive of (v) ⇒ (i); (i) ⇒ (v) with F′ = F | both directions | Layer 2 Examples |
| 3.1 elliptic | y² = x³ − x over ℚ; statement file over ℚ | #E(ℚ)/2 = 4 = #Sel_2 → Ш[2] = 0 → Ш[2^∞] = 0; file's group = W.sha at K = ℚ through SIC §2.12a and `sha_eq_shafarevichTateGroup` | consistent | Checks added |
| 3.2 Selmer given the bound | y² = x³ − x, p = 2; m = 1; T = A(K)_tors | E(ℚ) ⊗ ℚ₂/ℤ₂ = (ℤ/2)² ⊗ ℚ₂/ℤ₂ = 0, Sel_{2^∞} = 0, corank 0 = rank, Sel_{2^m} ⊇ (ℤ/2)² ≠ 0; m = 1: empty sum, exponent 1, every h; T_2 Sel = 0 while A(K) ⊗ ℤ₂ = (ℤ/2)² | consistent; the A(K) ⊗ ℤ_p variant is wrong | Checks added |
| Addition: level change | G = ℤ/4, m = 2, h = 2 and 4; G = ℤ/3, m = 2, h = 1; G = ℚ₂/ℤ₂, m = 2 | (2G)[2] = {0, 2} ≠ 0 and 2 does not kill G; 4G = 0; G[2] = 0 and the 2-part is 0; (hG)[2] = G[2] ≠ 0 for every h, and no h kills G[2^∞] | criterion (hG)[m] = 0 ⇔ h kills G[ℓ^∞] for ℓ ∣ m holds both ways | stated with "kills", 3.2 with "divisible by the exponent" (equivalent when finite) |
| Addition: p^∞ sequence | r = 1, s = 0, F = ℤ/p; r = 0, Ш[p^∞] = ℚ_p/ℤ_p | Sel ≅ ℚ_p/ℤ_p ⊕ ℤ/p, corank 1 = r, divisible part = κ-image; corank 1 ≠ r = 0, divisible part ≠ κ-image = 0 | (e) equivalences consistent | splitting stated (divisible ⇒ injective) |
| Addition: automorphisms | cocycle law; two extensions σ̃, σ̃τ; K = k | σ_*c(gh) = σ_*c(g) + g·σ_*c(h); (σ̃τ)_* = σ̃_* ∘ τ_* with τ ∈ G_K inner, trivial (ProfiniteCohomology §2.4 applied to G_K itself, not to G_K ⊂ G_k, which need not be normal); trivial group | well defined, left action | route names inner conjugation in G_K |
| Addition: geometric simplicity | elliptic; E × E′; dim 0; (T² − 2)² over 𝔽₂ | dimension one → simple over K̄; E × 0 subvariety; not simple; E² over 𝔽₄ (AbelianVarietiesOverFiniteFields §5.3 Check) | consistent | (b) stated for algebraic extensions only |
| Addition: symmetric principal models | E with L₁ = O((P)), P ∉ E[2]; dim 0 | t_a^*O((P)) = O((P − a)), so φ(a) ↔ −a (ASAM §A2.3 Check); [−1]^*L₁ ⊗ L₁⁻¹ ↔ −2P; φ(2x) = −2x = −2P ⇒ x = P + T, T ∈ E[2]; t_x^*L₁ = O((T)), symmetric; O((P)) symmetric iff 2P = 0; Y = Spec K′ | consistent | Check added |
| Context and universes | Mathlib `tateShafarevich` (f : V → Type u), Tau Ceti `AbelianVariety (K : Type u)`, `WeierstrassCurve.sha` (K : Type*) | all universe-polymorphic; the predicates of 2.1 are per universe | consistent | Conventions |
| Duplication by object | pinned Tau Ceti and Mathlib | no Ш of native abelian varieties, no geometric simplicity, no abelian Sel_{p^∞}; Tau Ceti `galoisSubgroup` (index = degree), `index_nsmul_eq_zero_of_res_eq_zero`, `isAddTorsion_continuousCohomology`, `TateModule`, `WeierstrassCurve.sha` are cited, not restated | no duplication | — |

## 5. Sources

All five manifest sources were read from the worker cache (OAI26TSF, OAI26lib, OAI26CC, OAI26ERH, OAI26RHE, all author-page, certified). The second statement file of OAI26CC (ShaFiniteness.lean) is not in the cache; I fetched it through the sources service into a scratch manifest only, to check the 3.1 Check (OAI26CC line 49–79 of that extraction: `WeierstrassCurve.Affine`, coefficients over `AlgebraicClosure ℚ`, meet over InfinitePlace and HeightOneSpectrum). The package manifest's OAI26CC entry already names that file. Locators checked against OAI26TSF (printed pages equal page markers): Lemma 1.3, line 102 (p. 3); Corollary 1.8, line 663 (p. 14); Corollary 30.1, line 30007 (p. 600); proof of Theorem 1.1, lines 29984–30001 (pp. 599–600); Theorem 21.3, line 25853 (p. 517, added to the manifest locator); Definition 23.1 (p. 532), Proposition 23.4 (p. 534), Theorem 29.1 (p. 595), Proposition 2.24 (p. 40) as the triage recorded.

`sources check`: 0 problems; `gates.manifest_text_problems`: none.

## 6. Checks run

- Direction (`gate --candidate … --only TorsorPointsAndPairingIncrementsForTateShafarevichClasses`):
  `candidate: … is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections`; `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Sections (`gate --sections`): `sections: 0 finding(s) against 2c403a8d8899`.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere (the tool did not check names outside TauCetiRoadmap; I read every cited Mathlib and Tau Ceti declaration at the pins: Mathlib `9a422c5b`, Tau Ceti `f98bd9c3`).
- The worker's citation-sign check (`depgraph.sign_problems`, run locally): one finding on the first draft (`HeightsRationalPointsAndObstructions §1.0a, and 1.2` in Layer 1's Dependencies), fixed by reordering; now no problems.
- Open revisions of the cited suppliers keep every cited id (SIC at #3403 and #7290; ASAM at #5447 and #6719; HRPO at #3027; ProfiniteCohomology at #1813 and #7247; SchemeAndStackFoundations at #6898 and #7182). SIC's two open revisions conflict with each other in its README; the SIC additions of this package touch the same file and will need rebasing on whichever merges first.

## 7. Suspicious text

None. The manuscript, the Lean files and the roadmaps were read as data.
