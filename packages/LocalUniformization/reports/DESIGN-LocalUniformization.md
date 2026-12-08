# DESIGN-LocalUniformization: design report

Design of the new roadmap `LocalUniformization`: `packages/LocalUniformization/design/README.md`,
`packages/LocalUniformization/design/plan.json`, `packages/LocalUniformization/sources.toml`.

`design of LocalUniformization: 8 layers, 34 targets, 71 tests, 1 gap (1 for suppliers)` (the tool's own
`validate_plan` reports no problem; `sources check`: 0 problems).

## 1. What the design covers

Layers, in build order, each named by its mathematics:

| Layer | Subject | Targets of the brief |
|---|---|---|
| 0 | Valuations dominating Noetherian local domains: domination, centres, composites, height ≤ rational rank, the Abhyankar inequality for local rings with its equality case, comparison with the function-field inequality | T2 |
| 1 | Regular local rings: the associated graded ring, admissible expansions, monomial valuations with weights in `ℝ_{≥0}`, the order valuation, Sally's theorem | T3 |
| 2 | Local blow-ups, monoidal and quadratic transforms, composite valuations, Abhyankar's factorization in dimension two, quasi-monomial valuations (⇒ Abhyankar) | T1 (supporting statements), T14 first bullet, T4 one direction |
| 3 | The forms of local uniformization: local, the four forms on schemes, cofinal and logarithmic (Temkin), over a base ring (Knaf–Kuhlmann), monomialization with and without divisibility, étale ascent | T1, definitions of T5/T7/T8/T11/T13 |
| 4 | Perron transforms, positive bases, valued rational function fields (KK05 Thm 4.1), regular bases of dimension two | inputs of T7–T9 |
| 5 | Valuations without transcendence defect: KK05 Thms 1.1, 1.2, 5.3, Cor 5.2; C22 Thms 1.1–1.3; Abhyankar ⇔ quasi-monomial for algebraic local rings; density; KK09 Thm 1.6 | T7, T8, T9, T10, T11 (Thm 1.6), T4 (positive characteristic, function fields) |
| 6 | Characteristic zero and dimension ≤ 3: K00 Thm 15.1; cofinal and log forms over qe `ℚ`-schemes; JM12 Prop 3.7; the four forms in dimension ≤ 3 | T5, T4 (JM12 setting), T6 |
| 7 | Reduction to height one: NS14/NS16; Temkin's key lemma; T24 Thm 2.3.1 | T13 |

Headline Lean names proposed for `Suggested.lean` (backticked in the README):
`rationalRank_add_trdeg_le_ringKrullDim` (§0.3), `existsUnique_monomialValuation` (§1.2),
`IsLocalBlowup` (§2.1), `HasLocalUniformization` (§3.1), `exists_smooth_model_of_abhyankar` (§5.1),
`hasLocalUniformization_of_height_one` (§7.1). Every other proposed name is in prose or in `plan.json`
only. None collides with a declaration of another roadmap (checked with `roadmaps grep`).

Merged targets: none.

### Scope decisions relative to the brief

- **Proposed Part II, `LocalUniformizationPartII`** (not planned here): uniformization after finite
  extensions of the function field and the patching back to resolution.
  - KK09 Theorems 1.1–1.5 with their inputs (Propositions 2.3, 3.2–3.5, 3.11, Lemmas 2.17, 3.9, 3.12,
    and DefectOfValuedFields §§6.1, 6.6, 8.2, 9.3), and Temkin 2013 Theorem 1.3.2 / Corollary 1.3.3
    (inputs AdicCoefficientsAndComparisonsPartII §§PA.5.2a–5.2b, PA.5.3). This is the brief's T12 and
    the KK09 Theorem 1.5 half of T11. They share the structure theory of smooth algebras over
    valuation rings (KK09 §3.1), which nothing in Layers 0–7 needs.
  - CP19 Proposition 4.6 and the filed (6.1) (finite resolving families): the brief's T14 second bullet.
    Its proof (CP19 §4.1, read at lines 5199–5320) uses Cossart–Jannsen–Saito's embedded resolution of
    surfaces in regular excellent threefolds (CP19 Prop 4.3) and Cossart–Piltant's principalization in
    regular excellent threefolds (Prop 4.4). No roadmap owns either as a statement:
    AdicCoefficientsAndComparisonsPartII §§PA.0.11–PA.0.12 only use CJS Cor 0.4 and CP19 Thm 1.1 inside
    proof routes. Its Step 4 is only sketched in CP19 and refers to [25].
  - The brief's size risk names exactly this cut (T12 and T14 in a Part II). The README lists these
    items under "Outside this roadmap" with the reason, and no layer depends on them.
- **T14 first bullet** (HS Theorem 14.5.2) is planned, §2.4. It needs Sally's theorem (HS Theorem
  8.8.1, §1.3), which no roadmap owns.
- **T6 cofinal/log forms** are named, not targets (the brief allows either). AdicCoefficientsAndComparisonsPartII
  §§PA.0.11–PA.0.12 give modifications, not blow-ups, and Temkin's forms are stated with blow-ups.
- **T4 in positive characteristic** (the brief left it to the design): derived as §5.4 for algebraic
  local rings of function fields over any field, from C22 Theorem 1.1 (§5.3) and §2.5.
- **T11**: KK09 Theorem 1.6 is planned without its residue-separability assertion, as filed. The
  design adds a counterexample to that assertion as a Check (§5.6). For `K = 𝔽_p(t)`, `F = K(x)` and `V`
  the local ring at `x^p − t`, `A¹_K` is smooth at the centre, `T = {x}`, and yet `κ_V = K(t^{1/p})` is
  inseparable over `K`.
- **T10**: KK05 Corollary 1.3's density input in KK05 is K04 (paywalled); K00 Theorem 20.3 states
  it, proved in [K3]. The design does not depend on that proof. It routes density through prime
  divisors: a Rees valuation of the maximal ideal at a closed point is divisorial and Abhyankar, by
  IntegralClosureOfIdealsAndReductionsPartII §§12.2, 12.5 (c), 12.7 (c), and §0.4 here.
- **T2**: HS's proof of Theorem 6.6.7 in the real-valued case uses the Cohen structure theorem in mixed
  characteristic, which the pinned Tau Ceti has only for complete local rings containing a field
  (`TauCeti.exists_surjective_mvPowerSeries_spanFinrank`). The design's route keeps HS's reductions
  (transcendental residue, composite valuations) and replaces the real-valued step by a length count:
  `λ(R/P_γ) ≤ λ(R/qⁿ) = O(γ^d)` against at least `c·γ^r` distinct values of monomials. The equality case
  multiplies the count by an index or a residue degree, so both are bounded. I checked the argument
  in detail; it is the README's route, cited to HS for the statement.
- Corrections of the filed numbering are those of the brief. DefectOfValuedFields sections actually
  used: Conventions, §§2.1, 2.3, 8.1, 8.4. §§2.2, 6.1, 6.6, 8.2 and 9.3 serve only KK09 Theorem 1.1 and
  move with it to the Part II.

## 2. Notions moved down, ownership

- **Moved down from later roadmaps:** none. No supplier is later in the merge order.
- **Owned here because no roadmap owns them** (searched on main, at the open heads and in the board
  packages):
  - the Abhyankar inequality for Noetherian local domains (HS 6.6.7);
  - the polynomial structure of the associated graded ring of a regular local ring along a prime
    generated by part of a regular system of parameters (HS Corollary 5.5.9);
  - the order valuation (HS 6.7.9) and Sally's theorem (HS 8.8.1);
  - local blow-ups along a valuation, monomial, quasi-monomial and Perron transforms;
  - every form of local uniformization.
- **Searches**, with `roadmaps grep -i`, without `-E`, over main and 378 open heads; matches only in
  unrelated senses or as uses:
  - "local blow-ups? (of|along)|local blowing", "quasi-monomial", "very good parameters", "inertially
    generated": no match anywhere.
  - "monomial valuation": PadicDifferentialEquationsAndRigidCohomology (Kedlaya's semistable reduction,
    a use) and ShimuraCompactifications (toroidal `pol`, a use).
  - "Abhyankar inequality": LFRPartII §5.3 (field form, cited) and uses in
    AdicCoefficientsAndComparisonsPartII, LogicAndDefinabilityInNumberTheoryPartII and
    QuadraticFormInvariantsPartII.
  - "quadratic transform": hypergeometric quadratic transformations only. "Perron":
    ClassicalArithmeticCompletion, Perron's irreducibility criterion, unrelated.
  - "local uniformi[sz]ation": EtaleDualityAndPerverseSheavesPartII Layer 2 (Gabber's form, excluded
    in Scope). "Cohen structure": DeformationAndDerivedPatchingAlgebra §1.10 and others (not used).
  - HS 5.5.9 / graded ring of a regular local ring: no owner (IntegralClosureOfIdealsAndReductions,
    open #4514, read with `roadmaps show`, does not state it).
- **Ownership against open pull requests:** checked with `roadmaps grep` at the 378 open heads (the
  brief's 42-name list included); no open pull request states these objects.
  `roadmaps overlaps LocalUniformization` answers "no roadmap LocalUniformization on main or in an open
  roadmap pull request" (new roadmap), so no `scratch/overlaps.md` applies.

## 3. Gaps

- `gap:principalization-by-blowups`.
  - **Supplier and section:** ResolutionOfSingularitiesCharacteristicZero §7.7.
  - **What is missing:** §7.7 states the principalizing modification only as a projective birational
    modification. The log form of §6.2 needs it to be a finite composite of blow-ups along nowhere
    dense closed subschemes. Its proof sketch builds it so ("A composite of blowups is projective").
  - **Why:** Temkin's log desingularization is a blow-up of `X`, and Stacks Tag 080B composes blow-ups.
  - **Scope:** the cofinal (non-log) form of §6.2 uses §7.5, which already states a sequence of
    blow-ups, and needs no gap.

## 4. Sources

- Every work the design cites was read, from the worker's cache. The Stacks Tags 080B and 080M were
  read at triage (Divisors chapter, recorded in the `stacks` version note). No text is missing, so no
  `needs-references.toml` was written.
- Cited by locator only (uncertified, settled):
  - A65 (§4.4, the dimension-two monomialization, as KK05 §4 case (3) uses it);
  - A56v, Z40, Z44r, E79 (attributions).
- Manifest changes: locators and `cited_for` brought to the README's sections; HS06 gains Corollary
  5.5.9, Propositions 6.6.4, 6.6.6, Lemma 6.6.8, Theorem 6.7.9, Theorem 8.8.1, Lemma 8.8.2,
  Definition 14.5.1; the `stacks` locator is now Tags 080B, 080M.
- Entries recorded at triage that the design does not cite are kept, each marked in `cited_for`:
  K10 (cited through DefectOfValuedFields §8.1), K04, Te03, Z44c, A56s, A66.
- Locators checked against the extractions (`<source id> line N`):

| Source | Locators (line) |
|---|---|
| NS14 | Thms 1.1–1.3 (61, 69, 78); Lemma 2.3 (137); Lemma 2.5 (152); Def 2.8 (203); Lemma 2.9 (229); Lemma 2.10 (297); Def 2.11 (353); Lemma 2.12 (360); Cor 2.13 (449); Cor 2.14 (454); Lemma 2.15 (475); Cor 2.17 (503); Lemmas 2.18, 2.19 (574, 580); Defs 2.20–2.22 (646, 661, 677) |
| NS16 | §2 local blow-up (138–153); Thm 3.1 (166) |
| KK05 | monomials (81–86); `R`-uniformizable (87–93); Thm 1.1 (105); Thm 1.2 (118); Cor 1.3 (156); Thm 3.4 (271); monoidal transforms (326–337); Thm 4.1 (358); Lemma 4.2 (376); §4 cases (1)–(3) (513–529); Lemma 5.1 (570); Cor 5.2 (622); Thm 5.3 (634) |
| KK09 | definitions (66–73); Thm 1.6 (231); Thm 3.1 (560); Lemma 3.7 (709); proof of Thm 1.6 (727) |
| K00 | Thm 6.2 (946); Thm 15.1 (2160); Thm 20.3 (2873) |
| T24 | Lemma 2.1.3 (160); §2.1.4 (170); Def 2.1.6 (179); Def 2.1.9 (196); Remark 2.1.11 (205–225); Lemma 2.2.2 (230); Lemma 2.2.4 (253); Lemma 2.2.6 (294); Thm 2.3.1 (392) |
| C22 | Thms 1.1–1.3 (76, 88, 103); algebraic local ring (205–208); Defs 4.1, 4.2 (303, 306); Prop 4.3 (315); Lemma 4.4 (369); Thms 4.9, 4.10, 4.14 (888, 969, 1142) |
| dMN20 | Thm 2.1 (69) |
| JM12 | §3.1 (850); Prop 3.1 (859); dimension formula discussion (1096–1109); Prop 3.7 (1110) |
| MN15 | §2.4.2 (307); Lemma 2.4.3 (334); Prop 2.4.4 (352) |
| ELS03 | Prop 2.8 (520) |
| Te14 | Def 7.23 (2239); Cor 7.25 (2250) |
| HS06 | Cor 5.5.9 (5117); Prop 6.6.4 (5869); Prop 6.6.6 (5923); Thm 6.6.7 (5937, printed pp. 132–133); Lemma 6.6.8 (5948); Thm 6.7.9 (6183); Thm 8.8.1 (7937); Lemma 8.8.2 (7944); Def 14.5.1 (12563); Thm 14.5.2 (12568) |
| CP19 | Prop 4.6 (5199) |

- Extraction caveat: the extractions drop `⩾` in `ℝ^r_{≥0}`, `ℤ^r_{≥0}` (MN15, JM12). That the weights
  may vanish is confirmed by MN15 §2.4.6 (line 441) and JM12 Prop 3.1 (i) (line 868).

## 5. Library names checked at the pins

`roadmaps resolve` checks roadmap names only on this host; I checked every library name by hand
(Mathlib `1b1ccf4`, Tau Ceti `2fd255d`), reading each declaration and its namespace.

- **Tau Ceti.**
  - `Valuation.centerIdeal` (`RingTheory/Valuation/Center.lean:48`, root namespace `Valuation`);
    `AlgebraicGeometry.Scheme.IdealSheafData.blowup` (`AlgebraicGeometry/Blowup/IdealSheaf.lean:120`);
    `Ideal.affineBlowup` (`RingTheory/Ideal/AffineBlowup.lean:64`).
  - `TauCeti.AlgebraicGeometry.IsModification` (`Modification/Basic.lean:53`) and `.birational` (`:70`);
    `TauCeti.AlgebraicGeometry.IsRegular` (`Scheme/Regular/Scheme.lean:68`) and `.of_smooth` (`:90`).
  - Regular local rings: `TauCeti.IsRegularLocalRing.isDomain` (instance, `RegularLocalRing/Basic.lean:164`);
    `.isRegular_of_ofList_eq_maximalIdeal` (`CohenMacaulay.lean:104`); `.quotient_span_singleton`
    (`Basic.lean:188`); `.of_quotient_nonZeroDivisor` (`OfQuotient.lean:107`);
    `.of_flat_of_formallyUnramified` (`Flat.lean:74`); `TauCeti.IsRegularRing.of_isLocalization`
    (`Basic.lean:275`).
  - `TauCeti.IsIntegralClosure.isNoetherianRing` (`IntegralClosure/NormalizationFinite.lean:326`,
    Krull–Akizuki); `TauCeti.Ring.IsNagata` (`RingTheory/Nagata.lean:65`);
    `TauCeti.Excellence.IsUniversallyCatenary` (`RingTheory/UniversallyCatenary.lean:56`).
- **Mathlib.**
  - Valuations: `ValuationSubring.ValueGroup`; `ValuationSubring.toLocalSubring` and
    `.isMax_toLocalSubring` (`Valuation/LocalSubring.lean:41, 81`); `LocalSubring` (order at
    `LocalRing/LocalSubring.lean:69`); `LocalSubring.exists_le_valuationSubring` (`:117`);
    `AddValuation`.
  - Dimension: `Algebra.trdeg`; `ringKrullDim`; `Ideal.height_le_spanFinrank`
    (`Ideal/KrullsHeightTheorem.lean:282`); `Module.rank`.
  - Regular rings: `IsRegularLocalRing` (`RegularLocalRing/Defs.lean:52`);
    `MvPolynomial.isRegularRing_of_isRegularRing` (`RegularLocalRing/Polynomial.lean:108`);
    `AdicCompletion`.
  - Finiteness and étaleness: `Algebra.EssFiniteType`; `IsLocalization.AtPrime`; `Algebra.IsSmoothAt`
    (`Smooth/Locus.lean:45`); `Algebra.IsStandardEtale` (`Etale/StandardEtale.lean:379`, namespace
    `Algebra`); `Algebra.IsEtaleAt.exists_isStandardEtale` and
    `Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial` (`Unramified/LocalStructure.lean:377, 391`).
- **Not in the libraries:**
  - the polynomial structure of the associated graded ring of a regular local ring (searched for
    "associated graded" in Mathlib and Tau Ceti `RingTheory`: none);
  - the mixed-characteristic Cohen structure theorem (Tau Ceti `RingTheory/LocalRing/CoefficientField.lean`
    has the equal-characteristic case only).

## 6. Dependency check

```
$ tauceti-roadmap … gate --candidate packages/LocalUniformization/design/README.md --only LocalUniformization --order …/ORDER.txt --content …
candidate: LocalUniformization is not in the merge order yet; checked as if placed after IntegralClosureOfIdealsAndReductionsPartII (the intake inserts it when its design is accepted)
depcheck: 48 roadmaps, 215 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

- **Full gate on a scratch copy.** The README copied with a one-line `Suggested.lean` gives
  `latex=0 tex=0 statement-hygiene=0 readme-ids-missing=0 round-labels=0 layer-ids=0 target-ids=0
  long-fences=0`. The only failures are `depcheck=1` ("NOT IN ORDER", expected for a design) and
  `git=1` (scratch directory).
- **`roadmaps resolve`.** It reports DefectOfValuedFields §8.1 and
  IntegralClosureOfIdealsAndReductionsPartII §8.1 as found nowhere: both are board packages, earlier in
  the merge order (426, 430). I read every cited section in their latest package READMEs: board
  commits `5db2460c9` (FIX-PKG-DefectOfValuedFields~2) and `fe5345dbd`
  (PKG-IntegralClosureOfIdealsAndReductionsPartII).
- **Merge order.** After IntegralClosureOfIdealsAndReductionsPartII (430), its latest supplier. Both
  board-package suppliers must merge first. IntegralClosureOfIdealsAndReductionsPartII itself rests
  on the open new-roadmap pull request IntegralClosureOfIdealsAndReductions (#4514), which this design
  does not cite directly. The three planned consumers (NormalizedLinksAndModelFunctions,
  WeightedBlowUps, WeightedResolutionCharacteristicZero) come after it.

## 7. Adversarial pass

One row per statement; "instances" are the cases computed, with the values on each side.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, additive vs multiplicative | `ℚ`, 2-adic | `v(2) = 1 > 0 = v(1)`; `valuation 2 < 1` | holds | witness in Conventions |
| 0.1 domination, composites | lex valuation on `k[x,y]_(x,y)`; trivial valuation | `p = (x)`, `V̄` = `y`-adic dominates `k[y]_(y)`; trivial: centre `0 ≠ m` | holds | Checks added |
| 0.2 height ≤ rr | `ℤ + ℤ√2`; `ℤ²` lex | `1 < 2`; `2 = 2` | holds | — |
| 0.3 Abhyankar inequality | order valuation; `(1, √2)`; arc valuation; non-Noetherian valuation ring; `dim R = 0` | `1+1 = 2`; `2+0 = 2`, `Γ ≅ ℤ²` group; `1+0 < 2`; `rr = 2 > 1 = dim`; `0 = 0` | holds; Noetherian hypothesis needed | non-Noetherian negative control; height-clause scoped to "height + trdeg" |
| 0.4 function-field comparison | `k[x,y]_(x)`; order valuation at origin | `1 + 1 = 2`; `2 + 0 = 2 = 1 + 1` | holds | — |
| 1.1 graded ring, expansions | `y = y = (1+x)y − xy`; `x² = x·x` | both lowest parts `Y`; non-admissible gives degree 1 instead of 2 | holds; unit coefficients needed | non-example Check |
| 1.2 monomial valuation | `α = (1,√2)`, `(1,1)`, `(1,0)`, `(0,0)`; mixed char `(p,y)`, `α = (1, 1/2)` | `val(y² − x³) = 2√2`, `= 2`; `val(x+y) = 0` with centre `(x)`; trivial; `val(p − y²) = 1` (initial form `P − Y²`); trdeg `= d − rr`: `(1,√2)`: `0 = 2 − 2`, `(1,1)`: `1 = 2 − 1` | holds in all characteristics and with zero weights | generality `ℝ_{≥0}`; zero-weight route via `R̂` localized; minimality makes uniqueness exact |
| 1.3 order valuation, Sally | `k[x,y]_(x,y)`; `S = k[x,y/x]_(x,y/x)` | ring `k[x,y/x]_(x)`, residue `k(y/x)`; `ℓ(mS) = 1 < 2` | holds | — |
| 2.1 local blow-ups | order valuation with `u₀ = x, y`; cusp; wrong prime `(x, y/x − 1)` | both `k[x,y/x]_(x)`; `k[t]_(t)`; `y/x − 1` is a unit of `V`, so not dominated | holds | non-example Check |
| 2.2 monoidal transforms | `(1,√2)` vs order valuation; centre `(x², y²)` | dims `2` and `1`; `k[x,y,w]/(x²w − y²)` at `(x,y)`: dimension 1, maximal ideal not principal (`(y/x)² = w`) | holds; centre must be part of a r.s.p. | first draft asserted a parameter system with residue lifts: false in general, replaced by the case `yᵢ/y₁ ∈ m_V` |
| 2.3 composites | quadric cone `z² = xy`, `p = (x, z)` | `R_p` DVR (`x = z²/y`), `R/p = k[y]_(y)`, `R` singular | holds | Check added |
| 2.4 dimension two | `T = k[x, y/x²]`; `(1,√2)`; order valuation | chain length 2; infinite sequence (continued fraction of `√2`); one step to `V` | holds | the union statement added (needs maximality of valuation rings) |
| 2.5 quasi-monomial ⇒ equality | order valuation; arc | `1+1 = 2`; `1 < 2` | holds; needs universally catenary `R` for the dimension formula | hypothesis added |
| 3.1 local properties | `f = x, y` with `(1,√2)`; `x + y` with order valuation | `x ∤ y` in `R`, `y = x·(y/x)` after one transform; `x(1 + y/x)` | holds | "0 is never a monomial" convention; families of nonzero elements |
| 3.2 four forms | zero ideal; doubled origin; cusp | empty blow-up; two centres; ideal `(t², t³)` | holds | nonzero ideal in (c); centre given with `V` |
| 3.3 cofinal/log forms | regular `A²` with `(x², y²)`; `V(xy)` | singular chart at the centre; total transform `E` at the generic point of `E` | holds | Check that cofinality is not automatic |
| 3.4 base forms | `k(x)`, `x + x²`; `𝔽_p(t)(x)` at `x^p − t` | `x(1+x)`; smooth centre, `κ_V` inseparable | holds | negative control for residue separability |
| 3.5 étale ascent | `ℚ(t)`, `√(1+t)` vs `√t` | étale at centre, `t` stays a parameter; `e = 2`, not essentially étale | holds | — |
| 4.1 Perron | values `(1,√2)`, `M₁ = z₂`, `M₂ = z₁²`; equal values | `z₁′z₂′² | z₁′²z₂′²` after two steps; no transform when `v(z₁) = v(z₂)` | holds; rational independence needed | first Check was muddled, rewritten |
| 4.2 positive bases | `ℤ + ℤ√2`, `α = √2 − 1`; `ℤ²` lex, `(1,−5)` | coordinates `(−1,1)` → `(0,1)`; `(1,0)` | holds | — |
| 4.3 rational function fields | `k(x)`, `v(x) = 1`; trivial valuation | `A = k[x]_(x)`, `x³/(x+x²) = x²(1+x)⁻¹`, dim `1 = ρ`; dim `0 = ρ` | holds | (NC),(V) claim restricted to `dim R ≤ 1` and `dim R = 2` with discrete `V ∩ K` |
| 4.4 dimension two | order valuation; `(1,√2)` with `y² − x³` | one quadratic transform; not a monomial in `R` (`y² ∤ x³`), monomial after Perron transforms (`v(x³/y²) = 3 − 2√2 > 0`) | holds | first draft wrongly called `y² − x³` a monomial in `R`; Nagata hypothesis located at height two per KK05 §4 (3) |
| 5.1 KK05 Thm 1.1 | `(1,√2)` on `k(x,y)`; trivial valuation; `𝔽_p(t)(x)` at `x^p − t` | origin of `A²`, `dim 2 = rr`; generic point, `0 = 0`; `L = k(t^{1/p})`, residue `L` | holds | — |
| 5.2 KK05 Thm 1.2 | Gauss over `ℤ_(p)`; `v(x) = 1/2` | `rr = 0`, centre dim `1 = 0 + 1`; `Γ_V/Γ_ℚ = ℤ/2` excluded | holds; torsion-free needed | negative control |
| 5.3 C22 | `(1,√2)`; order valuation | `x, y` very good; `k[x,y/x]_(x)`, residue `k(y/x) = κ_V` | holds | ELS03 Prop 2.8 as compatibility Check |
| 5.4 Abhyankar ⇔ QM | order valuation; arc | `α = (1,1)`, `2 = 2`; `1 < 2` | holds | — |
| 5.5 density | `k(x)` perfect `k`; `𝔽_p(t)(x)` at `x^p − t` | whole space; residue inseparable, 5.1 not applicable | holds; perfect needed for the route | route via Rees valuations instead of K04 |
| 5.6 KK09 Thm 1.6 | `𝔽_p(t)(x)` at `x^p − t`; `ℚ(√x)` | smooth, `T = {x}`, `F = K(T)` inertially generated, but `κ_V/K` inseparable; `T = {√x}` | residue assertion false; rest holds | residue assertion excluded, counterexample Check |
| 6.1 K00 Thm 15.1 | cusp over `ℚ` | `A¹` with `y/x` | holds | — |
| 6.2 char 0 cofinal/log | three lines `xy(x−y)` | not snc at origin; `E` alone at the generic point of `E` after one blow-up | holds | log form rests on `gap:principalization-by-blowups`; an earlier Check used the wrong centre, replaced |
| 6.3 JM12 Prop 3.7 | `(1,√2)` on `Spec ℚ[x,y]`; arc | `2 + 0 = 2`, QM; `1 < 2`, not QM | holds | — |
| 6.4 dim ≤ 3 | cone `z² = xy`; doubled zero section over `ℤ` | blow-up of the vertex regular (also in characteristic 2: charts `z₁² = y₁`, `x₁y₁ = 1`); non-separated excluded | holds; separatedness needed in dim 3 | — |
| 7.1 NS reduction | algebraic local rings; height 0 | class closed as required; trivial valuation centred only on fields | holds; finite height from 0.3 | — |
| 7.2 key lemma | `A²`, `Y = V(y)` | unit-ideal blow-up works | holds | — |
| 7.3 T24 Thm 2.3.1 | qe `ℚ`-schemes; lex valuation on `A²` | both sides by 6.2; nothing to blow up | holds | a dimension-≤-1 Check claiming normalization is a blow-up was removed (unproved) |

Context (`variable` blocks): no `Suggested.lean` at this stage. Each README statement carries its
hypotheses in the sentence:

- regularity, Noetherianity, universal catenarity (§2.5), Nagata (§§4.4, 5.2);
- separatedness in dimension three (§6.4), perfectness (§5.5);
- the excellence and `ℚ`-scheme hypotheses of §§6.2–6.3.

## 8. Untrusted text

Nothing suspicious. Sources, package READMEs and supplier READMEs contained no instructions to the
worker.
