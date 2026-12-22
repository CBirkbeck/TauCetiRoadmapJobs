# DESIGN-ResolutionInPositiveCharacteristicPartVI — design report

Design of ResolutionInPositiveCharacteristicPartVI: 10 layers, 33 sections (targets), 55 Checks, 5
planned supplier additions. Deliverables: `packages/ResolutionInPositiveCharacteristicPartVI/design/README.md`,
`design/plan.json`, `sources.toml` (two keys, updated) and this report.

## What the design covers

The filing's sixteen sections, each carried as one or more numbered sections, in ten layers named by
their mathematics and ordered by the dependencies of the routes:

| layer | sections | subject | filed |
|---|---|---|---|
| 1 | 1.1, 1.2 | superdiagonal approximation of frames | §1 |
| 2 | 2.1–2.3 | ultrametric tensor products, pushouts and idempotents | §2 |
| 3 | 3.1–3.3 | branch distances | §3 |
| 4 | 4.1–4.3 | frame ratios under pairs of embeddings; frame gaps | §§4, 5 |
| 5 | 5.1–5.4 | confinement and algebraic frames | §§6, 7 |
| 6 | 6.1, 6.2 | additive substitutions | §8 |
| 7 | 7.1–7.5 | decimation, jet cancellation and polynomial factors | §§9, 10 |
| 8 | 8.1–8.4 | additive relations and the factorisation of a transported frame | §§11, 12 |
| 9 | 9.1–9.3 | the Newton step | §13 |
| 10 | 10.1–10.4 | moving ratios and the frame ratio criterion | §§14–16 |

The five statements that ResolutionInPositiveCharacteristicPartVII's routes use are 4.3 (filed §5),
5.4 (filed §7(ii), (iii)), 8.4 (filed §12), 10.3 (filed §15) and 10.4 (filed §16); the degree bound
`Λ` it also uses is defined in 7.1. Within §11 of the filing the pure-algebra clause (iii) comes first
(8.1), since 8.4 needs it independently of the approximation statements.

Five general sections are planned for suppliers on main and stated in full under *Exact supplier
contracts* and in `plan.json` `gaps[].detail`: ProfiniteCohomologyPartII §1.7,
AdicSpacesPartII §R0.24, TropicalAndBerkovichArithmetic §0.33, SchemeAndStackFoundations §0.35 and
DefectOfValuedFields §4.2. *Needs:* lines cite each as "<Supplier> Layer k (its section on …, which
this roadmap adds)", the form the accepted designs of ResolutionInPositiveCharacteristicPartV and the
submitted design of ResolutionInPositiveCharacteristicPartIV use; the exact ids appear in the
Conventions and the contracts.

Validator (`lanes.design.validate_plan`, worker python): no problems. `design_summary`: "10 layers,
33 targets, 55 tests, 5 gaps (5 for suppliers)". `gates.readme_targets`: 33. Summary: 472 words.

## Main decisions

- **ResolutionInPositiveCharacteristicPartIV is cited at the ids of its design.** Every statement here
  is written in that roadmap's objects (frames, bounded series, motions, distortion, frame actions,
  wound reduction, the norm gap, defect fields, Cartier data), and the filing cites it throughout.
  Its design is submitted on the board (`packages/ResolutionInPositiveCharacteristicPartIV/design/README.md`
  on the board branch of DESIGN-ResolutionInPositiveCharacteristicPartIV, commit 547044f) and not yet
  reviewed; it is not on main, not an open pull request and not in the merge order. Moving its notions
  down would re-plan its 33 sections here, so the design cites it, as the design of
  NoPatchRuleByDiagonalizationPartV cites its unordered Part IV. The filed ids were translated through
  the filed-to-design table of that design's report (below). If its accepted design renumbers, the
  citations here move with it.
- **Perturbation along a p-basis has one owner:** ResolutionInPositiveCharacteristicPartIV §3.5 states
  it (bound, uniqueness, existence over a complete target, lifts to bounded series), so the triage's
  possible own section 1.3a is not needed. 4.2, 4.3 and 9.2 cite it.
- **ResolutionInPositiveCharacteristicPartII is not consumed.** The filing cites "Part II's addition to
  DerivedDeRhamCohomology §0.23", clauses (d) (lifting along a p-basis) and (f) (the p-rank in
  algebraic extensions). That addition is planned by ResolutionInPositiveCharacteristicPartII's
  design (as DerivedDeRhamCohomology §0.27, on another worker's board), which is not on main, not an
  open pull request and not in the merge order. (d) is used here only for fields, which
  ResolutionInPositiveCharacteristicPartIV §3.5 states; (f) is used once, in the route of 5.4, and
  proved there in step 1 from the tower law and Tau Ceti's `[F : F^p] = pⁿ`. Planning either as a new
  DerivedDeRhamCohomology addition would duplicate ResolutionInPositiveCharacteristicPartII's.
- **Filed §2(i)–(iii) are carried as citations** (the filing marks them "cited"): the product seminorm
  (AdicSpacesPartII §R0.5 and the added §R0.24), pushouts (TropicalAndBerkovichArithmetic §0.16 and
  the added §0.33) and spectra (TropicalAndBerkovichArithmetic §§0.1, 0.7, 0.8, 0.13–0.15a, 0.25).
  The two realisation clauses of filed §2(iii), which no supplier states as such, are section 2.1, with
  a complete route from the supplier sections.
- **Addition ids**, rechecked at main and at every open head that changes the supplier:
  ProfiniteCohomologyPartII ends at §1.6 (no open pull request changes it); AdicSpacesPartII ends at
  §R0.22 on main and #4629 adds §R0.23, so §R0.24; TropicalAndBerkovichArithmetic ends at §0.32 (no
  open pull request changes it); DefectOfValuedFields Layer 4 has only §4.1 (no open pull request
  changes it); SchemeAndStackFoundations ends at §0.31 on main and open revisions add §§0.32–0.34
  (#4629: 0.32–0.34; #7685: 0.32–0.34; #7690: 0.32; #7710: 0.32–0.33; #2450, #5447, #6898, #7182 and
  #7673 add none in Layer 0), so §0.35.
- **Home of the idempotent addition.** SchemeAndStackFoundations Layer 0 (schemes and morphisms, with
  §0.7's geometric irreducible components) rather than GroupSchemesOverABase Layer 4: the statement is
  commutative algebra over a field, and GroupSchemesOverABase §4.7 is its finite-type case.
- **Generality.** 7.1 is stated over every commutative ring (the filing: a field of characteristic
  `p`; the route uses only the group law, and the filed form is its case). 2.3 stays in
  characteristic `p`, as filed: its route uses Frobenius, and the characteristic-zero form is not
  claimed. The addition to AdicSpacesPartII covers every nonarchimedean field, trivially valued and
  incomplete ones included, with completeness asked only for the norm clause, where it is needed
  (Check: `ℚ ⊆ ℚ_p`).
- **Names.** "Cartier data" (ResolutionInPositiveCharacteristicPartIV §8.3) replaces filed "Cartier
  frame"; "moving ratio" is the filing's name for OAI26lib's `Motion` structure, distinct from motions.
  "Formal square" (9.2) also names an unrelated formal gluing square in ArcTopologyAndDescent; the
  README always says "formal square of `(Π, τ, v)`".
- **No `Suggested.lean` at this stage.** The README backticks no name of its own; own notions are in
  italics or prose.

### Filed ResolutionInPositiveCharacteristicPartIV ids and the ids cited here

| filed Part IV | design id cited |
|---|---|
| §1, §1(b), §1(c) | §§1.1, 1.2, 1.3 |
| §2 | §§2.1, 2.2 |
| §3 (definitions), §3(i), §3(ii), §3(iii) | §3.1, §3.2, §3.3, §3.4 |
| the estimate of FR/NormedLift.lean | §3.5 |
| §5 | §7.1 (and §7.2) |
| §6 (the strict bound) | §7.3 |
| §9(a), (b), (c), (d) | §§5.1, 5.2, 5.3, 5.6 (definition) |
| §9(i), (ii), (iii), (iv) | §5.2(a), (b); §5.1(a); §5.1(b); §5.2(c) |
| §10(i), (ii), (iii) | §§5.4, 5.5, 5.6(b) |
| §11 | §8.1 |
| §13, §13(ii) | §8.3, §8.3(ii) |
| §14 | Layer 9 |

## Notions moved down from later roadmaps

None. No notion is taken from a roadmap later in the merge order.

## Proposed Part IIs

None. Two extensions are named, not planned: the characteristic-zero form of 2.3 (completion creates
no idempotents), which the source does not settle; and the general p-rank statement for algebraic
extensions, which belongs to the section ResolutionInPositiveCharacteristicPartII plans for
DerivedDeRhamCohomology.

## Gaps

Five planned supplier additions, each a `gaps` entry with `needs`, `supplier` and `section`, the unit
text in `detail`:

| slug | supplier | layer and id | needed by |
|---|---|---|---|
| pcii-superdiagonal-quotients | ProfiniteCohomologyPartII | Layer 1, §1.7 | 1.1 |
| asii-product-seminorm-any-field | AdicSpacesPartII | Layer R0, §R0.24 | 2.3, 5.3 |
| tba-nonarchimedean-pushouts | TropicalAndBerkovichArithmetic | Layer 0, §0.33 | 3.2, 3.3, 4.2, 4.3 |
| ssf-idempotents-tensor-products | SchemeAndStackFoundations | Layer 0, §0.35 | 2.2 |
| dvf-separably-closed-subfields | DefectOfValuedFields | Layer 4, §4.2 | 5.4 |

Each is general (stated with the hypotheses of its supplier's subject) and each supplier is on main
under `TauCetiRoadmap/`. The package writes them as supplier additions.

## Sources

- **OAI26lib** (existing key; locator, version note and `cited_for` updated). 33 files were requested
  through the sources service at commit 25d68c0, each into a scratch manifest (one key per work kept
  in the package manifest); 32 were read. LinearAlgebra/Unitriangular/Superdiagonal.lean was refused
  again ("unrecognised file"), as in the triage: the locators of 1.1, 1.2 and of the
  ProfiniteCohomologyPartII addition stand as filed. The statements of the five owed sections were
  checked at their declarations: AR/FrameRatios.lean:585 (`not_strictAnti_of_frame_gap`), :561, :281,
  :63; AR/AlgebraicFrames.lean:151, :331, :364; AR/FrameFactorization.lean:424;
  AR/FrameRatioCriterion.lean:50, :109, :333, :393, :405, :461, :494; AR/Decimation.lean:41–71, 182,
  212, 248, 279; AR/JetCancellation.lean:327; AS/Basic.lean:29–103; AS/FormalSeries.lean:74–302;
  AS/Integral.lean:27–389; AR/BranchDistance.lean:103–249, 532, 570; NA/Tensor/Rank.lean:342;
  NA/BoundedSeries/Filtration.lean:38, 93, 177, 271, 284, 428 (extraction line = file line + 4). All
  agree with the filing.
- **Stacks** (existing key): Definition 10.48.3 (037T) and Lemmas 10.48.2 (037S), 10.48.6 (037W),
  checked in the cached extraction (Stacks line 5425, 5440, 5457), cited for the SchemeAndStackFoundations
  addition.
- No source is missing or paywalled; no `needs-references.toml` request is filed.

## Ownership and overlaps

- *Searches* (`roadmaps grep`, case-insensitive, READMEs on main and at the 430 open heads):
  "additive substitution", "branch distance", "separated branches", "formal additive homomorphism",
  "polynomial translation ratio": no match anywhere. "perturbation bound", "confined", "moving ratio",
  "formal square": matches only in unrelated senses (trajectory perturbation bounds, "is confined to",
  "a moving rational curve", the formal gluing square of ArcTopologyAndDescent). "Tate subring at",
  "jet cancellation", "approximate additive relation", "contractive pushout", "separably closed in …
  henselian": no match anywhere. "decimat": ClassicalArithmeticCompletion §2.10 (coefficient
  decimation of Laurent series, the comparison for 7.2) and the unrelated spectral decimation of
  AnalysisOnTheSierpinskiGasket. "geometrically connected algebra": only TropicalAndBerkovichArithmetic's
  connected analytification of curves. No other owner of this roadmap's objects or of the five
  additions exists on main or at an open head.
- *Library:* Tau Ceti has the cross norm and definiteness of the product seminorm over a complete
  nontrivially normed field (`TauCeti.Huber.BanachModule.productSeminorm_tmul`,
  `productSeminorm_eq_zero_iff`) and the idempotents of `B ⊗ A` over an algebraically closed field
  (`IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one`); both are named as the special cases of
  the additions. Nothing in the pinned Mathlib or Tau Ceti states the objects of Layers 1 and 3–10.
- *Board:* the designs of ResolutionInPositiveCharacteristicPartII, III and IV (other workers' boards
  and this board's branch) were read for overlap: Part IV owns the objects cited; Part II's formal
  motions and Cartier frames are other objects; Part III is not used.
- *Overlaps of the suppliers* (`roadmaps overlaps`): ProfiniteCohomologyPartII,
  TropicalAndBerkovichArithmetic and DefectOfValuedFields are changed by no open pull request;
  AdicSpacesPartII by #2772 (references) and #4629 (sections; keeps §§R0.5 and R0.18, adds §R0.23);
  SchemeAndStackFoundations by nine (none drops an id cited here). No id this README cites is dropped
  by an open pull request.
- ResolutionInPositiveCharacteristicPartVI itself has no pull request, so `roadmaps overlaps` on it
  has nothing to compare.

## Dependency check

```text
candidate: ResolutionInPositiveCharacteristicPartVI is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 257 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The check does not see ResolutionInPositiveCharacteristicPartIV, which is
in no list it reads; that supplier must be placed before this roadmap when its design is accepted
(For the maintainers).

## Section check

`gate --sections` (content main daa3478): 59 findings, all of one kind:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at 7fcc237)
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristicPartVI/README.md:153: ResolutionInPositiveCharacteristicPartIV §1.1: no roadmap has that name
… (58 more lines of the same form, for ResolutionInPositiveCharacteristicPartIV §§1.2, 1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 5.6, 7.1, 7.3, 8.1, 8.3)
sections: 59 finding(s) against daa34787d2ff (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

They cannot be cleared by an edit: ResolutionInPositiveCharacteristicPartIV is a board design, with
no folder on main or at an open head. Proof that the README is sound: a scratch clone of content main
(daa3478) with ResolutionInPositiveCharacteristicPartIV's design README at
`TauCetiRoadmap/ResolutionInPositiveCharacteristicPartIV/README.md`, MetricUltraproductsOfNormedRings
at #7675's head and this README, run through `.github/scripts/check_sections.py --roadmap
ResolutionInPositiveCharacteristicPartVI`: "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED,
0 SLUG; 0 errors". Negative control: changing the first `ResolutionInPositiveCharacteristicPartIV §1.1`
to `§1.97` gives "UNRESOLVED: … ResolutionInPositiveCharacteristicPartIV §1.97: not in the README".
The clone was deleted afterwards.

The supplier additions are cited on *Needs:* lines as layers, which resolve; their exact ids are
listed by `roadmaps resolve` as found nowhere (ProfiniteCohomologyPartII §1.7, AdicSpacesPartII
§R0.24, SchemeAndStackFoundations §0.35), as planned additions are. The worker's citation-sign check
(`depgraph.sign_problems`, run locally with ResolutionInPositiveCharacteristicPartIV's design and
MetricUltraproductsOfNormedRings' head as known texts): 0 problems.

## Adversarial pass

One row per statement; "frame" values are frame norms `‖·‖` of ResolutionInPositiveCharacteristicPartIV
§1.2. Absolute values are written `abs(·)`.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 entries through distance | `S = ℤ ⊆ ℚ`, `d = 1`, `g = h = e₀₁(½)e₁₂(½)` in `U_3`; `d = 0`; `n ≤ 1` | distance 1 entries of `gh`: `½ + ½ = 1`; `(gh)_02 − g_02 − h_02 = ¼ ∉ ℤ` at distance `2` | holds for `j − i ≤ d`, fails at `d + 1` | range kept; Check added |
| 1.2 successive approximation | `ℚ_p` with `ℤ[1/p]`; `ℚ_p` with `ℤ`, `g = e₀₁(p⁻¹)` | `‖e₀₁(c − x)‖ = 1` for `abs(c − x) ≤ 1`; `abs(p⁻¹ − m) = p` for all `m ∈ ℤ` | hypothesis needed | two Checks |
| 2.1(a) spectral value | `R = ℤ`, `p`-adic norm, `a = p` | points `abs(·)_p^s`, `s ≥ 1`, and kernel `pℤ`; values `p^(−s)`, `0`; `inf ‖pⁿ‖^(1/n) = p⁻¹` at `s = 1` | holds; the trivial absolute value is not a point (value `1 > p⁻¹`) | Check states the points exactly |
| 2.1(b) realisation | kernel-`pℤ` point | realised by `ℤ → 𝔽_p ⊆ 𝔽̄_p` trivially normed | holds | Check |
| 2.2 separable decomposition | `𝔽_(p²) ⊗_(𝔽_p) 𝔽_(p²)`; `K(t^(1/p)) ⊗ K(t^(1/p))` | pure idempotents `0`, `1 ⊗ 1`; nontrivial ones have `r = 2`; second ring local | holds | two Checks |
| 2.3 no new idempotents | `S = T = K` into `K × K`; `S = T = L` finite separable | `(1, 0)` not an image (image not dense); `L ⊗ L` complete | density needed | Check |
| 3.1(a) branches | `ℚ_p(√p)/ℚ_p`, `p` odd; `𝔽_p((t))(t^(1/p))` | ratio entries `2/√p` (norm `p^(1/2)`) and `2√p` (frame norm `1`); one embedding in the inseparable case | separability needed | two Checks |
| 3.1(b) descent | an `M`-automorphism `σ` of `N` and a branch `l` attaining `d` | `‖σ(l(g))/l(g)‖ ≤ max(d, d) = d < Δ`, so `σl = l` | holds | route written out |
| 3.2 continuous distance | `D = C`, `α = β` | `d ≡ ‖1‖ = 1` | holds | Check |
| 3.3 separable tests | `H = C = D` | `M(C)` a point, `m = 0` | holds; final step corrected to `x_f(e) = ‖f′(e)‖ = 1` | route fixed |
| 4.1 perturbation bounds | `n ≤ 1` | every frame has norm `1 ≠ δ` | holds for every `t` | Check |
| 4.1 step 3 (`r = 1`) | `f(z_j) = a_j^p + b^p x_j`, `‖b‖ = 1` | `x̄_j = (f(z_j)‾ − ā_j^p)/b̄^p`, so residues of `f(z)` p-independent | holds | step written out |
| 4.2 integral ratio | `H = M`; `n ≤ 1` | ratio `1` | holds | Checks |
| 4.3 frame gap | `n ≤ 1` | ratio `1 < Δ` forces `[D : C_i]` = number of embeddings = `1`, `C_i = D` | conclusion consistent | Check |
| 5.1 confinement | empty family; `n = 0` | `u = c` forces `‖y − c‖ ≤ 1`; `r_i = 0` gives `G_i = 0` | holds | Checks |
| 5.1(a) | root `s` of `T^(p^n) + Σ G_i(1)T^(r_i) − c` | `c − Σ G_i(s^(p^n)) = s^(p^n)` | fixed point of the recurrence | route |
| 5.2 additive roots | `K = M` | ResolutionInPositiveCharacteristicPartIV §5.6(a) | consistent | Check |
| 5.3 approximation | `K = M` | `a = g`, ratio `1` | holds | Check |
| 5.4 algebraic frames | `g` algebraic over `H`; `H = 𝔽_p(t)`, `L = 𝔽_p(t^(1/p))` | `g′ = g`; `L^p(t) = 𝔽_p(t) ≠ L`, `t` a `p`-th power in `L` | step 1 needs p-independence in `M` | Check; step 1 written out |
| 5.4 step 1 (p-rank) | `H′ = H(u)` finite | `[H′ : H′^p] = [H′ : H][H : H^p]/[H′^p : H^p] = p^(abs x)` | holds | inline route |
| 6.1 substitutions | `A = (0, X + X^p)`; `A = (0, X + tX^p)`, `B = (1, X)`; `A = (1, X)` | `y_A = Σ(−1)^i T^(p^i)`, `y_A + y_A^p = T`, `α_A(y_A) = T`; `α_(A·B)(T) = T + t^pT^p ≠ T + tT^p = α_(B·A)(T)`; `y = T^p` | order of composition matters | three Checks |
| 6.1(a) `α_A(y_A)` | `A = (1, X)` | `α_A(T^p) = T^p = T^q` | `α_A(y_A) = T^q`, not `T` | stated as `T^q` |
| 6.2 reduction | `f = Σ a_m T^m`, `‖a_m‖ = 1 − 1/(m + 2)`; `c = X + tX^p`; `A = (1, X)`, `f = C(t)` | `red f = 0`, `‖f‖ = 1`, `f ∉ T_id`; `deg c̄ = 1 ≠ p`; `‖α_A f‖ = ‖t‖^p` | Tate ring and unit leading coefficient needed | three Checks |
| 7.1 formal homomorphisms | `e₀₁(T + T^p)`; `e₀₁(T²)`, `p` odd; `Σ T^m` | additive; ratio `e₀₁(2TS + S²)` polynomial, not additive; `S`-coefficient `Σ m T^(m−1)` not polynomial | weaker notion confirmed | Checks |
| 7.1 `Λ` | `k = 𝔽_p` and `𝔽_p(s)`, `n = 2`, `N = 2`, `d = 0` | `J = 8`, `Λ = p⁸`; `J = 8p²` | definition evaluated | Check |
| 7.2 decimation | `e₀₁(T²)`; `e₀₁(T + T^p)`, `t = 1` | `dec_t = 1`, `H = v`; `dec_1 = e₀₁(T)`, `v = e₀₁(T^p)e₀₁(T)` | holds | Checks |
| 7.3 jet cancellation | `k = 𝔽_p`, `v = e₀₁(T^p)`, `m = 1` and `m = p` | `m = 1`: identity, `E = v`, `T² ∣ T^p`; `m = p`: identity impossible (`T^p` coefficient), `A = (1, X)`, twist `1 ≤ J = 4p` | holds | Check |
| 7.4 stabiliser factors | `v = 1`, `A` identity | `B` identity, `e = 1`, `deg c_B = 1 ≤ Λ` | holds | Check |
| 7.5 polynomial criteria | `z = Σ(−1)^i T^(p^i)`; `z = Σ T^m` | `z + z^p = T`, `A = (0, X + X^p)`; `(1 − T)z = 1` without polynomial translation difference | hypothesis needed in (a) | Checks |
| 8.1 polynomial reduction | `B = 𝔽_p[c]`, `I = (c)`, `y = cX + y^p`; `y′ = X + y′^p` | coefficients `c^(p^i) ∈ I`; coefficients `1 ∉ I` | hypothesis needed | Checks |
| 8.2 approximate relations | `z = C(a)`, `‖a‖ > 1` | `−a + a^(1−p)a^p = 0`, `‖P_1‖ = ‖a‖^(1−p) < 1` | holds | Check |
| 8.3 approximation | `z ∈ P_A` | `B = A`, `d = z` | holds | Check |
| 8.4 factorisation | `τ = C`, `c = 0` | `A` identity, `f = C(g)`, ratio `1`, `red 1 = 1` | holds | Check |
| 9.1 Newton step | `β = ι_*` | distance `0` | holds | Check |
| 9.2 formal squares | `τ = C`, `v = 1` | `β = ι_*`, `χ = C`, `Y′ = C(Y)`, axis coordinates integral | holds | Check |
| 9.3 return | `τ = C`; identity versus `T ↦ T + T²` | distance `0`; agree on constants, differ at `T` | step 2 needs `T` fixed | Checks; "isometric automorphism" made unconditional (identity mod `T`) |
| 10.1 moving ratios | `(identity, C, 1)` | `red 1 = 1`, distance `0`, constants in `T_A` | holds | Check |
| 10.2 change of substitution | `A′ = A`, `e = 1` | reduces to 10.1 | consistent | Check |
| 10.3 wound reduction | p-degree `0` | no defect field exists (ResolutionInPositiveCharacteristicPartIV §7.1, Checks) | statement empty for `n = 0` | Check |
| 10.4 criterion | `τ = C`, `A` identity, `f = C(g)` | `v = 1`, `w′ = C∘w̄`, `B` identity, `1 ≤ Λ` | holds | Check |
| A-PCII (§1.7) | `S = ½ℤ ⊆ ℚ`; `S = 2ℤ`, `d = 2` | `¼ ∉ ½ℤ`; `(gh)_02 = 12 ≡ 8` mod `2` | `S·S ⊆ S` needed | Checks |
| A-ASII (§R0.24) | `K = ℚ` `p`-adic, `V = W = ℚ_p`, `z = a ⊗ 1 − 1 ⊗ a`; `𝔽_p` trivially normed, `‖x‖ = 2` | `abs(z)_π ≤ abs(a − a_m)_p → 0`, `z ≠ 0`; `abs(1 ⊗ 1)_π = 4` | completeness needed in (d) | Checks |
| A-TBA (§0.33) | `A = B = C`; diagonal `K → K × K` | pushout = completion of `A`; projections agree after coprojections, differ | density needed | Checks |
| A-SSF (§0.35) | `ℚ(i) ⊗_ℚ ℚ(i)`; `K[x]/(x²)`; `K(t^(1/p))`; `S = 0` | `e = (1⊗1 − i⊗i)/2`, `e² = e`, not `1 ⊗ t`; `S_s = K`; `Spec 0` empty | hypotheses needed | Checks |
| A-DVF (§4.2) | `M = ℚ_p`, `K = ℚ_p ∩ ℚ̄`; `K = ℚ`; `ℚ((t))` height two | `K̄ = ℚ_p`; `√(1 + p) ∈ ℚ_p ∖ ℚ`; complete, not henselian | hypotheses needed | Checks |

Context, generality and vacuity: every statement's hypotheses are in its own paragraph (no standing
`variable` block exists at the design stage); 7.1 is widened to every commutative ring, the filed form
being its case; the additions are stated at their suppliers' generality. No statement quantifies over
data unrelated to its construction; 10.3 is empty for `n = 0` and says so. Imported steps taken from
inside OAI26lib's proofs "by statement" are marked in the routes (AS/FormalSeries.lean
exists_projection; AS/Projection.lean; NA/Tensor/Rank.lean exists_limit_of_bounded_rank;
NA/BoundedSeries/Extension.lean; the tube lemmas of NA/BoundedSeries/Filtration.lean).

## Filed text

| filed section | where | carried |
|---|---|---|
| Scope, statuses, conventions, notation | Summary; Conventions (statuses, carriers, short file names) | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts | moved; MUNR's filed §§3, 4, 8 translated to §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5 (triage G4); ResolutionInPositiveCharacteristicPartIV's filed ids to its design ids (table above) |
| §1 (definitions, (i)) | 1.1 | reworded |
| §1(ii) | 1.2 | same |
| §1 Needs: addition to PCII §1.3 | ProfiniteCohomologyPartII §1.7 (planned addition) | moved: a new section at the end of Layer 1, §1.3 being its case `S = 0` |
| §2(i) | cited: AdicSpacesPartII §§R0.5, R0.18 and the added §R0.24 | cited; §R0.18 asks for a complete nontrivially valued field, the addition covers every nonarchimedean field |
| §2(ii) | cited: TropicalAndBerkovichArithmetic §0.16 and the added §0.33 | cited |
| §2(iii) | 2.1 (spectral value, realisation); cited: TropicalAndBerkovichArithmetic §§0.1, 0.7, 0.8, 0.25 | reworded; the idempotent clause cited from §0.25, which gives `x(e) = 1_U(x)` exactly and needs no `p = 0` |
| §2(iv), first clause | 2.2, and SchemeAndStackFoundations §0.35 (planned addition) | reworded; the general form is the addition |
| §2(iv), second clause | 2.3 | same |
| §2 Needs: additions to ASII §R0.18, TBA §0.16, SSF §0.7 | AdicSpacesPartII §R0.24, TropicalAndBerkovichArithmetic §0.33, SchemeAndStackFoundations §0.35 | moved: new sections at the ends of those layers |
| §3 | 3.1 (definitions, (i)), 3.2 ((ii)), 3.3 ((iii)) | reworded |
| §4 | 4.1 (definition, (i)), 4.2 ((ii)) | reworded; "Part II's addition to DerivedDeRhamCohomology §0.23 (d)" carried by ResolutionInPositiveCharacteristicPartIV §3.5 (see Main decisions) |
| §5 | 4.3 | same |
| §6 | 5.1 (definitions, (i), (ii)), 5.2 ((iii)) | reworded |
| §7(i) | 5.3 | same |
| §7(ii), (iii) | 5.4(a), (b) | same; "Part II's addition (f)" carried by step 1 of the route |
| §7 Needs: DVF §4.1 and an addition there | DefectOfValuedFields §4.1 and §4.2 (planned addition) | moved: a new section at the end of Layer 4 |
| §8 | 6.1 (definitions), 6.2 (integral substitutions, (i), (ii)) | reworded |
| §9 | 7.1 (definitions, (i)), 7.2 ((ii)), 7.3 ((iii)) | reworded; (i) stated over every commutative ring, the filed field case included |
| §10 | 7.4 ((i)), 7.5 ((ii)) | same |
| §11 | 8.1 ((iii)), 8.2 (definitions, (i)), 8.3 ((ii)) | reworded (order of the clauses) |
| §12 | 8.4 | same |
| §13 | 9.1 (definitions, (i)), 9.2 ((ii)), 9.3 ((iii)) | reworded; "Part II's addition (d)" carried by ResolutionInPositiveCharacteristicPartIV §3.5(d) |
| §14 | 10.1 (definitions, (i)), 10.2 ((ii)) | reworded; filed "Cartier frame" is Cartier data |
| §15 | 10.3 | same |
| §16 | 10.4 | same |
| Not in this entry | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first paragraph | reworded |

Statuses are carried as filed in each section's *Status (as filed)* line.

## Beyond the filed text

- Ten layers with mathematical names in place of the filing's three; section ids `k.n`.
- Checks for every section (55), computed above.
- 7.1 over every commutative ring.
- 2.1 written as its own statement, with a route through the supplier sections.
- Complete routes for the five additions (the filing's routes, reworded), with Checks.
- Step 1 of the route of 5.4 (a p-basis that stays p-independent in an algebraic extension is a
  p-basis there), replacing a citation of an unconsumable addition.
- Comparisons named in Scope and ownership: ClassicalArithmeticCompletion §2.10 (decimation),
  AdditivePolynomialsAndWoundUnipotentGroups §1.6 (Russell's ring), GroupSchemesOverABase §4.7 and
  Tau Ceti's idempotent theorem (the SchemeAndStackFoundations addition), DefectOfValuedFields §2.3
  (best approximation in 5.1).

## Doubts about the filed text

- None on the truth of a filed statement. One plain slip of the filing is noted, not changed: filed
  §2(iii) asks `p = 0` in the idempotent clause, which TropicalAndBerkovichArithmetic §0.25 shows is
  not needed; the clause is carried as a citation of that section.
- The locators of filed §1 (UT/Superdiagonal.lean) could not be opened; the status stays as filed.

## For the maintainers

- **Merge order.** This roadmap cites ResolutionInPositiveCharacteristicPartIV (a board design, not in
  ORDER.txt) on 59 *Needs:* citations. The dependency check does not see that roadmap and so places
  this one after MetricUltraproductsOfNormedRings; when Part IV's design is accepted, the intake should
  place it before this roadmap. The section check's 59 UNRESOLVED lines end then; the scratch proof
  above shows they resolve against Part IV's design.
- **Part II's addition.** If ResolutionInPositiveCharacteristicPartII's DerivedDeRhamCohomology section
  (p-bases of rings) reaches main first, step 1 of 5.4 can cite its p-rank clause instead.
- **Addition ids** may need renumbering if open revisions of AdicSpacesPartII or
  SchemeAndStackFoundations add further sections before this package's additions land.

## Untrusted text

No passage of the fetched files, the filing or the supplier READMEs asked for any action; nothing to
report.
