<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42122#issuecomment-7937014289 -->
Red team round 2 pass b (claude) of 978d1c0

Verdict: accepted

**Source independence:** 9 passages compared with 4 sources, no copied sentence; longest shared prose run 8 words (a standard name, ACT lines 284–285), and one definition in code, `width`, with the library's formula; largest share OAI26lib, 88 of the 106 locators on the README's locator lines; contents compared with OAI26lib's HeckeWeil/T folders (Core, Exact, Coffer, Cube, Extract, Cloud, Parity), which the layers split and recombine, Layer 4 before Layers 11 and 14 being forced by the needs lines (14.1 needs 11.3, which needs 4.2): independent

**Research link:** Headlines 14.1 and 15.1–15.3 formalise the adelic comparison of ACT Theorem A.1 (OpenAI 2026), compared in 16 with OAI26RHE Theorem 3.27 (OpenAI 2026), used toward zeros of elliptic-curve L-functions and order ≤ rank; 8.1 is compared with FritzVS2 Theorem 2.4 (Fritz 2021). Rests on the README and these three sources.

**Scope:** in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, and importance and fit: openai/math (HeckeWeil/T, HeckeWeil/Flats, ExtendedRiemannHypothesis) carries the headlines and prices, anchors, thermal families and flats. Its preprints are unrefereed. Field: number theory and analysis, passes. No source author matches the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** Accepted. There is one small correction and two format notes, none blocking. Every finding and remark of round 1 is repaired at this head, or was disputed for a reason that holds. The new planar headline `exists_isExactPrice_isThermalFamily_of_finrank_le_two` says what 15.3(d) says, at the same generality. The fresh pass covered:
- the mathematics of all 35 sections and their Checks, recomputed;
- the three supplier additions, including the normalisation of the 11.4 Lean statement;
- every supplier section cited, at main or at its open head;
- the Mathlib and Tau Ceti names cited, at the pins;
- the locators into ACT, OAI26RHE and FritzVS2;
- the filed text, all sixteen sections.

None of it turned up a false or unsupported statement.

## Round 1, finding by finding

- **a/F01 (P2), 15.3 statable but absent: repaired.** `Suggested.lean` line 509 now declares `exists_isExactPrice_isThermalFamily_of_finrank_le_two`. Its binders are `1 ≤ Module.finrank ℝ E` and `Module.finrank ℝ E ≤ 2`, and its conclusion is `∃ H : PriceFn K E, IsExactPrice H ∧ ∀ k : CoeffFamily K, k.DenseAtInfinity → ∀ (t : ℝ) (ht : 0 < t), ∃ μ, IsThermalFamily H k t ht μ`. That is 15.3(d) (README line 938) exactly.
  - The module docstring (lines 42–50) and the Conventions bullet "Formal statements" (README line 44) now list as not statable only 7.2 and 15.1–15.2, which do take a flat as a hypothesis. They give the true reason for stating 15.3.
  - The repair introduced no error. Its docstring's (AP) clause for d = 2 holds: for a totally complex K the ℂ-family is dense at infinity (1.1).
  - Non-vacuity: at x = 1 + i over ℚ(i) the upper bound forces the product sum to be ≤ t·ln √2 − t·ln √2 = 0. So the statement asks for prices that are tight at every place.
- **a/C01, count of types: repaired.** 3.2 route step 2 (line 235) now proves the count by the injection a ↦ a into {0, …, n}^I. It cites only "the count of types that the route of LargeDeviations §6.1 uses", and says that §6.1's stated targets are unused. Check: |I| = 2, n = 2 gives the three types (2,0), (1,1), (0,2), and 3 ≤ 9.
- **a/C02 and b/N02, deprecated Mathlib name: repaired.** Line 53, the *Needs:* line 59 and the contracts line 1077 cite `AbsoluteValue.Completion.denseRange_coe`. That name exists at the pin (Mathlib/NumberTheory/NumberField/Completion/InfinitePlace.lean and Topology/UniformSpace/Completion.lean).
- **a/C03 and b/C01, Parts VIII–X: repaired.** Line 1033 reads "The planned Parts VIII–X of the family are to cite it as follows", with "is to use" in each line. The ten parts agree with the filed texts of Parts IV–VII ("The roadmap has ten parts").
- **a/C04, pointer to soft_w: repaired.** Line 27 reads "as in the Conventions of ArithmeticTensorProductFormula ("Units")". The docstring of `Suggested.lean` (line 22) points the same way.
- **a/N01, FritzVS2 hypothesis: repaired.** Line 575 reads "a preordered semiring with 1 > 0 and a power universal element", as FritzVS2 Theorem 2.4 has it (FritzVS2 line 385).
- **a/N02, title of a Check: repaired.** The second Check of 7.2 (line 546) is titled "*Dimension 0 needs no flat.*".
- **b/N01, layers named on *Needs:* lines: disputed, and the reason holds.** §11.4, §1.5 and §3.9 exist only as this package's additions. On main, ArithmeticTensorPrices stops at §11.3, PadicFunctionalAnalysis Layer 1 at §1.4, and ConvexAnalysisAndDuality Layer 3 at §3.8, so the section check could not resolve the ids before the port. The Dependencies paragraphs (lines 345, 687, 851) and the contracts already name the ids. This is not re-raised.
- **b/N03, commit of the library text: disputed, and the reason holds.** The cached library text's header names the commit 25d68c0…; `sources.toml` records it. This is not re-raised.

## C01 — The plane Check of 6.3 credits ArithmeticTensorPricesPartII §9.0(b) with square devices for each minimal element, but that section states existence for one

The Check in 6.3, line 493, reads: "For E = ℝ² this is the square-device part of ArithmeticTensorPricesPartII §9.0(b), for each minimal element." A reader would take §9.0(b) to give square devices to every minimal dual-test price on the plane. At the open head of ArithmeticTensorPricesPartII, §9.0(b) says only that *there are* a dual-test price on ℝ² with Euclidean wires and square devices and a tight conic profile. Its route (steps 3 and 5) builds the devices for the minimal element it chooses. The statement 6.3(iii) is correct, and its route is the library's. Only the comparison overstates the supplier. The smallest repair: "For E = ℝ², §9.0(b) gives square devices for one minimal element; (iii) gives them for each."

## N01 — Three remarks use sections that their *Needs:* lines do not list

These are format only, and none creates a cycle:
- the definition 1.3(d), line 97, and the remark after (e), line 109, use 1.4 ("compact Hausdorff by 1.4");
- the last route bullet of 1.4, line 141, uses 3.1;
- the second Check of 9.1, line 622, uses 3.3.

Adding 1.4 to the *Needs:* line of 1.3, or marking the other two as uses by a remark or a Check only, would keep the lines exact.

## N02 — "Replacing e by 2 multiplies every rate by ln 2" (4.1, line 288) is ambiguous in direction

A bound e^(n·a) equals 2^(n·a/ln 2). So with base 2 the rate that describes the same approximation is a/ln 2. Equivalently, a base-2 rate a′ corresponds to the base-e rate a′·ln 2. One of these readings would be clearer, for example "a rate a′ in base 2 is the rate a′·ln 2 in base e". The sign of Σ n_v·a_v, the only thing the predicate tests, is the same either way.

## Verified sound

**Counts.** Read in full:
- the README: 1131 lines, 16 layers, 35 numbered sections;
- `Suggested.lean`: 43 declarations (40 definitions and structures with 3 instances, and 4 theorems);
- the filed text (16 sections), `additions.json` (7 records) and the three addition units with their 2 Lean files.

Also counted:
- source locators verified: 17 (ACT 8, OAI26RHE 5, FritzVS2 1, plus 3 file locators of OAI26lib checked for presence);
- Checks recomputed: 62;
- sibling citations checked: 44 (the table below);
- Mathlib and Tau Ceti names opened at the pins: 24.

**Lean.** I ran no Lean, as the pass is read-only. I compared the worker's elaborated signatures of all 43 declarations with the README. No binder is lost: each theorem carries the instances on E and the hypotheses its README statement has.

**Dependency check** (`gate --depcheck … --movable --pr 42122`):

```
depcheck: 74 roadmaps, 265 edges, 0 problem(s)
```

**Section check** (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 72182dfc1b9e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Diff.** `git diff --stat origin/main...HEAD` shows 12 files, all inside the package folder.

### Declarations of `Suggested.lean`

Context: `namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII`, `open scoped Classical`. The sections and their variables are:
- Tariffs `{K} [Field K]`;
- Layouts `{ι}`;
- Books `{K ι : Type} [Field K]`;
- Eigenvector (none);
- Width (none: every declaration carries E's instances itself);
- Places `{K : Type} [Field K] [NumberField K]`.

| declaration | README | instances and values computed | result |
|---|---|---|---|
| `Tariff`, `corr`, `charge`, `vecNorm`, `opNorm`, `coldTariff` | Part I 2.1 | `vecNorm` of the empty family is ⨆ ∅ = 0, so `opNorm` = 0 on an empty domain; cold tariff, A ≠ 0: ratios in {0, 1}, so ‖A‖_op = 1; `charge 0 = ⊥`, `charge 1 = 0` | agrees |
| `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`, `IsBlockFamily`, `mapData` | Part I 2.2, Conventions | `mapData` along a constant map: the site 0 sees the meet of the L a (⊥ by separation), the others ⊤, and gluing holds; along (· + e) it is a relabelling, so finiteness and layout-ness are kept | agrees |
| `soft` | Conventions | (0, 0) at w = 1: ln 2; empty family: ⊥ for w > 0 and w ≤ 0; `TauCeti.softMaximum (1/w)` = w·ln Σ e^(x/w), as its definition at the pin reads log(partition)/β | agrees |
| `PriceFn`, `ObeysRules`, `IsPrice` | Part I 2.3, 3.1 | law (3) at c = 0: ⊥ = ⊥ + P; law (6) at X′ of one element: ln 1 = 0; law (5) at the ℓ² size, one site, λ = 1: soft_(1/2)(ln 3, ln 4) = ln 5 = ln‖(3, 4)‖ | agrees |
| `Crude`, `Fold`, `Split`, `labelData`, `sharedLabel`, `rate` | 3.1 | `labelData` is a layout (coordinates separate; gluing picks the a-th coordinate of f(a)); the ℓ² size at one site has label value λ·ln √2, rate λ/2 | agrees |
| `split_and_fold_of_crude` | 3.2(i) | ℓ² size, λ = 1: Split at 1/2 holds on disjoint supports; Fold at 1/2 + 1·1/2 = 1 holds (triangle inequality); T₁ = T₂ = (1) gives ln 2 > (1/2)·ln 2, so Fold at 1/2 fails, which the statement allows; Crude with w < 0 implies Crude at 0 (ln\|I\| ≥ 0), so allowing any w is harmless; flag on with a 2-adic absolute value: the all-ones covector has ℓ² operator norm ≤ 1 ≤ m^(\|s\|/2) | true as typed |
| `IsDominated`, `exists_isDominated_monoidHom` | 8.1 | M = {g^n}, p = (2^n + 1)/2: q(g) = 2 ((2^n − 1)(2^m − 1) ≥ 0 gives the lower test); p ≡ 1: q ≡ 1, and b > 1 gives 1 < b^n; M = {0, 1} multiplicative, p(0) = 5: q(0) = 1, and 5 < b^n for large n when b > 1; q ≥ 0 from the test a = −1, I = ∅ | true as typed |
| `width`, `IsExactPrice` | Part I 1.1, 2.3 | {a, b}: √(2π)·E⟨g, b − a⟩⁺ = ‖a − b‖; dilation only for r > 0 | agrees |
| `placeAbv`, `weight`, `tensorNorm` | Conventions | ℚ(i), v above 2: `localDegree` = e·f = 2, so `relativeAbsValue` = (1/2)^(1/2) ≈ 0.707107 at 1 + i; n_v = 2/2 = 1; complex place: n = 2/2 = 1; `normAbs` = \|·\|_v^(n_v) at the pin (Global/Places/Basic.lean, the [K : ℚ]-th root of the normalised value) | agrees |
| `powData`, `HasAdelicHeightInequality` | 4.1 | `n • ⊥ = ⊥` for n ≥ 1; Q ≡ ⊥, K = ℚ, s = {∞, 2}, a = −1: the hypothesis holds with Z = T^⊗n and the sum is −2 < 0, so the predicate fails, as the Check says | agrees |
| `IsAnchor` | 4.2 | f = g: equality by homogeneity; g = 0: legs at the origin, H° = 0; dimension 0: the zero price is an anchor | not vacuous |
| `CoeffField`, `CoeffField.tariff`, `CoeffFamily`, `DenseAtInfinity` | 1.1 | `arch := v.isRight`; ultrametric at finite v (forced anyway: \|n\|_v ≤ 1) | agrees |
| `PriceSpace` and 3 instances | 1.3, 1.4 | coordinates `unbotD 0` together with law (1) determine P, so the induced topology is T2; each coordinate lies in the compact interval of 1.4 | agrees |
| `CostsAtMost`, `IsCompatible` | 1.2 | ‖ι(A) ⊗ 1‖_op = ‖ι(A)‖_op for Z ≠ ∅, in both norms | agrees |
| `IsThermalFamily` | 1.3(d) | one element, x = 1 + i over ℚ(i): t·ln √2 + (−t·ln √2) = 0 | agrees |
| `exists_isThermalFamily` | 14.1 | E = {0}: the ℓ² size at the infinite places and the entry size at the finite ones give the sum t·Σ_v n_v·ln‖T‖_v ≥ 0 | true as typed |
| `exists_isExactPrice_isThermalFamily_of_finrank_le_two` | 15.3(d) | dim 1 via 2.1(i) along t ↦ (t, 0); ℚ(√−3), ℝ², ℂ-family dense; ℚ(√2): the ℂ-family is not dense and is not quantified | true as typed |

No padding: the four theorems are deep, and every definition is used by one of them. There is no `set_option`, no `lemma`, no sorry'd data and no `True`.

### Targets: the adversarial pass

| target | instances | values computed | result |
|---|---|---|---|
| 1.1 | ℚ(i) weights; v above 2; ℚ ℂ-family; finite v archimedean? | n = 1, 1; ‖(1, i)‖_∞ = √2 ≈ 1.414214; \|1 + i\|_v = 2^(−1/2) ≈ 0.707107; Mathlib's adic norm is \|·\|_v^(d_v) (N(v) = 2); the closure of ℚ in ℂ is ℝ; \|n\|_v ≤ 1 forces ultrametric | sound |
| 1.2 | A local, Z = ∅ and Z ≠ ∅; composition | ‖A ⊗ 1‖_op = 0 or 1; (BA) ⊗ 1 = (B ⊗ 1)(A ⊗ 1) | sound |
| 1.3 | one element; clause 5 from 1.4 | t·Σ n_v·ln\|x\|_v = 0; a continuous coordinate on a compact space is bounded and Borel | sound |
| 1.4 | 2-adic (3, 4) and (3, 1/4); flag on (3, 4); W = 0 wire | 0; ln 4 ≈ 1.386294; ln 4 ≤ ln 5 ≈ 1.609438 = soft_(1/2)(ln 3, ln 4); the wire lies in [0, (λ/2)·ln q] | sound |
| 2.1 | (F_0); dilation by 2; constant map; line | zero price, d = 0; 2‖a − b‖, restored by c = 1/2 (PlanarPrices §1.2 API); price 0; 3·log₂ q | sound |
| 3.1 | Fold ⇒ Crude; ℓ² rate | soft_w ≤ max + w·ln m; ρ = λ/2 | sound |
| 3.2 | entry size; ℓ² size | ρ = 0, c = 0, max; ln 2 ≈ 0.693147 > 0.346574 | sound |
| 3.3 | two points at the cold tariff; width comparison | ρ = ‖a − b‖; soft_(v+d) − (v+d)·ln m is non-increasing in the width (power means), so soft_(v+d) ≤ soft_v + d·ln m; at (0, 0), d = 1: 0.693147 = 0.693147 | sound |
| 4.1 | Z = 0; Q ≡ −∞ | Σ_(v∈s) n_v·ln\|T_x\|_v ≥ 0 for integral T_x; −2 < 0 | sound |
| 4.2 | wires; g = 0; f = g | triangle inequality × ln q; equality; equality | sound |
| 4.3 | (i) over ℚ, T = (1, 1); obstruction | arch = log₂ √2 = 1/2; s = the infinite places, Σ_w n_w = 1, so the conclusion is −α ≥ 0 with α > 0, matching ArithmeticTensorPrices §11.1 at main | sound |
| 5.1 | E = {0} | no pair at distance 1 | sound |
| 5.2 | J = 1, one letter | x^⊗n tests itself at entropy 0 | sound |
| 5.3 | one site | H(T) = 0 forces Z = 0, so a_v ≥ ln‖T‖_v | sound |
| 6.1 | Euclidean equality; ℓ¹ at (0,0), (1,1), o = (1,0), z = (0,1); t = 0 | identity; 4 > 1/2 + 1/2 − 1 = 0; d(o,z) ≤ d(x,z) | sound |
| 6.2 | triangle label; dilation by 3; r = 0 | (2 + √2)/2 ≈ 1.707107; 5.121320 = 3 × 1.707107; 0 | sound |
| 6.3 | E = {0} | the zero price has no outline | sound (C01 on its plane Check) |
| 7.1 | wire; point; without homogeneity | ‖a − b‖·ln q; zero price exact; exact iff p(r·x) = r·p(x) on nonzero objects | sound |
| 7.2 | rates; dim 0 | −ln 2 ≈ −0.693147; zero price, Z = 0 forced | sound |
| 8.1 | doubling; p = 2^(n²); p ≡ 0; route step 2 identity | q(g) = 2; p(g·g^m)/p(g^m) = 2^(2m+1) is unbounded; no hom (q(1) = 1); t_n(xz) = b·(t_(n+1)(z) − f_0(z)) checked term by term | sound |
| 9.1 | ℓ² burst | ‖(U, U)‖ = √2·‖U‖, equality at c_C·ln 2 | sound |
| 9.2 | (i) at one point; (i) by (upper) on the label | ρ ≤ c_C; w(s)·ln 2 + t·ln √2 = (w(s) + c_C)·ln 2 | sound |
| 10.1 | T = 0; one element, A ≥ 0 and A < 0 | ⊥ < A + B; error 0; t·ln\|x\|_v < A + B < B | sound |
| 11.1 | one point; −1 ∈ S; PSL₂(ℤ) | δ; ∫(−1) < 0; fixed points of z ↦ (2z+1)/(z+1) are (1 ± √5)/2, of its conjugate (3 ± √5)/2, which are disjoint; matches ArithmeticTensorPricesPartII §4.1 (0 ∈ S, sums dominate members, sup ≥ 0) | sound |
| 11.2, 11.3 | surplus at finite v; units; products | ≤ 0 for integral T; 0; f + f′ dominates over s ∪ s′ for T ⊗ T′ | sound |
| 12.1 | x = (1 + i)/3 over ℚ(i); T = (1/2) over ℚ | −0.752039 − 0.346574 + 1.098612 ≈ 0 (3 inert, weight 1); −t·ln 2 and +t·ln 2 | sound |
| 13.1 | n = 0; \|I\| = 1, n = 1 | probe = δ; bits at x₁ and 2x₁, check g(0) at loc(1) = x₁ | sound |
| 13.2 | \|I\| = 2, n = 1, (i) computed | origins (0,0) and (1,1): labels of width ‖x₁ − x₂‖ each; (0,1) and (1,0): one label on {2x₁, x₁+x₂, 2x₂}, width 2‖x₁ − x₂‖; total 4‖x₁ − x₂‖·ln 2 = (n+1)^\|I\|·w(s)·ln 2, so (i) holds with equality; syndrome count 2^(n^\|I\|)·2^((n+1)^\|I\| − n^\|I\|) = 2^((n+1)^\|I\|); \|I\| = 1, n = 1: (t/2)·ln 2 ≈ 0.346574·t on both sides | sound |
| 14.1 | ℓ² continuity bound at (3, 4), (3, 0); image regular | 2 ≤ 4; `InnerRegularCompactLTTop.map_of_continuous` together with the instance making a finite such measure regular on an R1 Borel space (Regular.lean, priority 50) | sound |
| 15.1 | ℚ(√2); dim 1 | completions dense, ℂ-family not; (F_ℝ) from (F_2) | sound |
| 15.2 | ℚ(i); d = 1 | totally complex; (AP) asks d ≥ 2 | sound |
| 15.3 | ℚ(√−3), ℝ² | totally complex, ℂ-family dense | sound |
| 16.1, 16.2 | scalars; bits and nats | λ·log\|c\|_v; λ·log₂ = λ·ln/ln 2; for integral T, Σ_finite n_v(H − E P_v) ≤ Σ_∞ n_v·t·ln‖T‖_v | sound |
| addition §11.4 | Z = 0; (1, 1) over ℚ; finite-place normalisation of the Lean | log₂ √2 = 1/2; `normAbs` = \|·\|_v^(n_v), so normAbs ≤ 2^(kβ) with β = n_v·a_v means \|·\|_v ≤ 2^(k·a_v); at w: ‖·‖^(n_w) ≤ 2^(k·n_w·a_w) | sound |
| addition §1.5 | ℚ → ℚ_3, T = (1,0), U = (3,1), a = 1/3; ℤ → ℚ_p | max(\|c\|, ‖y‖) identity checked; residual (0, −1/3) of norm 3 against 1; \|1 − bp\|_p = 1 | sound |
| addition §3.9 | ℤ with \|·\|; ℝ² with e₁, e₂; tilt along (1, 1); m = 0 | f(2) = 2; ‖z‖ − ‖z − e‖ ≤ ⟨e, z⟩/‖z‖, b = √2, sharp; √2 − 1 ≈ 0.414214 < 1/√2 ≈ 0.707107; φ_y is subadditive, finite (≥ −φ(−z)) and additive along y; f(0) = 0 | sound |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.2, 1.4, 9.1 | ArithmeticTensorProductFormula 2.1 | open head | yes | tariffs, c_C, ‖·‖_C, ‖·‖_op |
| 1.2, 1.4, 3.1, 4.1, 13.1 | ArithmeticTensorProductFormula 2.2 | open head | yes | layouts, local matrices |
| 1.2–1.4, 3.1–3.3, 4.2, 7.1, 9.1, 9.2, 10.1, 12.1, 13.2, 14.1 | ArithmeticTensorProductFormula 2.3 | open head | yes | laws (1)–(6) numbered as used; exact prices; the topology |
| 1.3, 3.3, 7.1, 9.2, 13.2 | ArithmeticTensorProductFormula 1.3 | open head | yes | w = V₁, pairs, translation |
| 4.3, 7.1 | ArithmeticTensorProductFormula 2.4 | open head | yes | the nonarchimedean dictionary |
| 3.1, 3.3, 9.2, 13.1 | ArithmeticTensorProductFormula 3.1 | open head | yes | views, copies_u |
| 3.1–3.3, 9.2, 10.1 | ArithmeticTensorProductFormula 3.2 | open head | yes | expansions |
| 2.1, 5.1, 5.3, 6.1, 6.2, 6.3, 7.1, 15.3 | ArithmeticTensorPricesPartII §8.4 | open head | yes | (a) laws, (c) compactness, insertion, change of field, (d) plane over every field of characteristic 0 |
| 5.2 | ArithmeticTensorPricesPartII §8.4 | open head | yes | defines c-short, dual-tested, words over 𝒜, asymptotically spanned and live, which 5.2 uses; the composition of spans is not stated there, and 5.2 says so and states it itself |
| 5.1, 5.3, 6.3 | ArithmeticTensorPricesPartII §9.0 | open head | yes | square devices, (c) height property for all large n; 6.3's plane Check overstates (b), see C01 |
| 6.1, 6.3 | ArithmeticTensorPricesPartII §§6.1, 6.2 | open head | yes | wire laws; the class |
| 7.1 | ArithmeticTensorPricesPartII §1.2 | open head | yes | translation invariance |
| 11.1 | ArithmeticTensorPricesPartII §4.1 | open head | yes | 0 ∈ 𝒮, h ≤ f + g, sup ≥ 0, mean ≥ 0 |
| 2.1 | PlanarPricesInPositiveCharacteristic §1.2 | open head | yes | API "Pull-backs and multiples" with c ≥ 0 |
| 7.1 | PlanarPricesInPositiveCharacteristic §1.4 | open head | yes | local price at w_p |
| 7.1 | PlanarPricesInPositiveCharacteristic §§5.1, 5.2 | open head | yes | joint convexity at fraction t; w_p = V₁ on convex C |
| 6.2 | PlanarPricesInPositiveCharacteristic §5.3 | open head | yes | (a) compact and minimal, (c) homogeneous |
| 4.1, 5.3, 11.3, 12.1 | ArithmeticTensorPrices §2.1 | main | yes | product formula; integral sign over s |
| 4.3 | ArithmeticTensorPrices §§8.3, 11.1 | main | yes | flexible prices; both predicates |
| 7.1 | ArithmeticTensorPrices §9.2 | main | yes | (c) moving a leg |
| 4.3 | ArithmeticTensorPrices §11.4 (added) | addition | yes | both implications are stated in the unit |
| 10.1 | PadicFunctionalAnalysis §1.5 (added) | addition | yes | any nonarchimedean F; no completeness |
| 13.2 | ConvexAnalysisAndDuality §3.9 (added) | addition | yes | abelian group, ℕ-homogeneous |
| 3.2 | LargeDeviations §6.1 | main | yes, as worded | count in its route; targets unused |
| 11.1 | ClassicalErgodicTheory §0.6 | main | yes | RMK identification, compactness, push-forward |
| 11.1 | AmenableGroups §9.2 | main | yes | commuting continuous affine maps, any index |

The additions are placed at the next free ids: ArithmeticTensorPrices has §§11.1–11.3 on main and at every open head that changes it, PadicFunctionalAnalysis Layer 1 has §§1.1–1.4, and ConvexAnalysisAndDuality Layer 3 has §§3.1–3.8 on main and at its open head. No open pull request or board package adds these ids, and nothing in the tree states them. The 11.4 Lean addition uses `CoordTensor`, `npowRec`, `archNorm` and `GlobalNumberFields.normAbs` as the supplier's `HeightInequality` does. It is written with its namespace in its name, after the supplier's `open` lines.

### Library names opened at the pins

`AbsoluteValue.Completion.denseRange_coe`, `NumberField.InfinitePlace.Completion.extensionEmbedding`, `…isometry_extensionEmbedding`, `…surjective_extensionEmbedding_of_isComplex`, `NumberField.FinitePlace.norm_embedding`, `NumberField.IsTotallyComplex`, `spectralNorm.nontriviallyNormedField`, `isNonarchimedean_spectralNorm`, `spectralNorm_extends`, `MeasureTheory.Measure.support_mem_ae_of_regular`, `MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous`, `IsCompact.elim_finite_subfamily_closed`, `stdOrthonormalBasis`, `geometric_hahn_banach_point_closed`, `RealRMK.rieszMeasure`, `TauCeti.softMaximum`, `TauCeti.softMaximum_eq_zero_of_isEmpty`, `NumberField.FinitePlace.relativeAbsValue`, `NumberField.FinitePlace.localDegree`, `TauCeti.GlobalNumberFields.normAbs`, `TauCeti.GlobalNumberFields.finprod_normAbs_eq_one`. Each exists and says what the README uses.

### Ownership

I searched main and the 432 open roadmap pull requests for the eigenvector lemma, dominated homomorphisms, invariant probabilities by separation, the tilt lemma, the descent of max-norm distances and the adelic height inequality. Nothing states them. The closest roadmaps (Part I, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPrices) are cited rather than restated.

ArithmeticTensorProductFormulaPartII, later in the merge order, is mentioned only as a comparison in 3.2. Its board design states folding for crude prices, a different class (a binary sum bound), with "flag on" meaning kernels with entries of absolute value at most 1, as 3.2 says.

### Source independence

Passages compared:
- ACT Theorem A.1 (1)–(4) against 16.1 (ACT lines 283–307);
- ACT Lemma A.6 against 16.1 and 4.1 (ACT line 588);
- OAI26RHE Definition 3.44 against 4.3(i) (OAI26RHE line 8045);
- OAI26RHE Theorem 3.27 against 16.2 (OAI26RHE line 6342);
- OAI26RHE "Recognizing the direct sum rule" against 3.2 route steps 1–3 (OAI26RHE line 6478);
- FritzVS2 Theorem 2.4 against 8.1 (FritzVS2 line 385);
- the docstrings of `exists_isThermalFamily` and `exists_isExactPrice_isThermalFamily_of_finrank_le_two` against ACT Theorem A.1;
- `width` in `Suggested.lean` against `width` in the library's HeckeWeil/T/Defs.lean (OAI26lib lines 25–30).

I also scanned the whole README and `Suggested.lean` for word runs shared with the four cached texts; for OAI26lib that text is HeckeWeil/T/Defs.lean alone. Apart from titles, the longest run in prose is 8 words, in 16.1(a), line 966 (ACT lines 284–285): the standard name of a translation-invariant Borel probability law, with its carrier. In code, `width` has the library's name and the same defining formula, a run of 12 tokens. The formula is the definition of the Gaussian width, and the binders differ; it is reported to the human reviewers below. 16.1 walks through the clauses of ACT Theorem A.1 in that theorem's order, because it states that theorem's content in order to compare it. Its wording is the roadmap's own, and the order is the theorem's mathematics, not an arrangement of a text.

Source independence: 9 passages compared with 4 sources, no copied sentence; longest shared prose run 8 words (a standard name, ACT lines 284–285), and one definition in code, `width`, with the library's formula; largest share OAI26lib, 88 of the 106 locators on the README's locator lines; contents compared with OAI26lib's HeckeWeil/T folders (Core, Exact, Coffer, Cube, Extract, Cloud, Parity), which the layers split and recombine, Layer 4 before Layers 11 and 14 being forced by the needs lines (14.1 needs 11.3, which needs 4.2): independent

Research link: Headlines 14.1 and 15.1–15.3 formalise the adelic comparison of ACT Theorem A.1 (OpenAI 2026), compared in 16 with OAI26RHE Theorem 3.27 (OpenAI 2026), used toward zeros of elliptic-curve L-functions and order ≤ rank; 8.1 is compared with FritzVS2 Theorem 2.4 (Fritz 2021). Rests on the README and these three sources.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, and importance and fit: openai/math (HeckeWeil/T, HeckeWeil/Flats, ExtendedRiemannHypothesis) carries the headlines and prices, anchors, thermal families and flats. Its preprints are unrefereed. Field: number theory and analysis, passes. No source author matches the pull request's author.

Filed text: 16 sections compared; departures: none

The rows the earlier rounds settled hold at this head:
- §6's CN clause and §3's nonarchimedean recognition are stated here in 6.1 and 3.2. The design records that their filed suppliers (an addition to ArithmeticTensorProductFormulaPartII) do not exist as roadmaps this one may consume.
- The filed "PadicFunctionalAnalysis §1.3" and "ConvexAnalysisAndDuality §3.1" additions are carried as §1.5 and §3.9, the next free ids of those layers.
- "Nine parts" is carried as ten, per Part I's triage and the filed texts of Parts IV–VII.
- Every filed status is carried, including "proved in the collection's Lean development" for 8.1 and 14.1, and "T1 given (F_E)" for 15.

## Beyond the filed text

- 1.4 at any tariff, set of sites and width function, and 3.1–3.3 on any set of sites at any width, where the filed text has E;
- the Lean statement of 15.3(d) and the statement of 15.3 as a section;
- the Checks throughout, and the comparison of 8.1 with FritzVS2 Theorem 2.4;
- the routes of the three additions as written.

Each is true by the computations above.

## Not verifiable

- The T2 routes of 3.2, 5.2, 5.3, 6.3, 9.2(iii), 10.1 and 13.2(i): their detailed proofs are the library's, which was read as text and not built. I checked their statements and the steps written in the README, not the library proofs beneath.
- Whether the 11.4 Lean addition elaborates against the supplier's file: I ran no Lean. The repair report records the package check of the additions as passing.

## Source issues

- none

## For the human reviewers

- Licence: `width` in `Suggested.lean` (line 301) has the name and defining formula of `width` in openai/math, lean/OAI/NumberTheory/HeckeWeil/T/Defs.lean (OAI26lib line 26); the binders differ. The filed text gives that library's licence as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "978d1c0930eb264070c9735e0d606c7e4c8cfda6", "job": "RT-ArithmeticTensorProductFormulaPartIII~2b", "model": "claude-opus-5-6", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
