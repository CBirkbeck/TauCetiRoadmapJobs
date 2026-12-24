# PORT-NonstandardExtensionsAndTransfer: port report

Branch `roadmap/nonstandard-extensions-and-transfer`, head commit
`b0aba09cf4659481aa0e899b6a63da5dca79b3e9`, one commit on main `9f030c7`. The commit message is
`NonstandardExtensionsAndTransfer: roadmap (README, Suggested.lean, metadata)`. It adds
`TauCetiRoadmap/NonstandardExtensionsAndTransfer/{README.md,Suggested.lean,metadata.toml}` and
changes nothing outside that folder.

## Build

`lake build TauCetiRoadmap.NonstandardExtensionsAndTransfer.Suggested`:

```
Build completed successfully (4492 jobs).
```

There are 10 warnings, all `declaration uses 'sorry'`, one for each theorem (lines 47, 57, 91,
110, 129, 144, 162, 178, 199, 218). There is no other message.

## Gate

```
gate NonstandardExtensionsAndTransfer: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
```

The first gate run after the commit stopped on a GitHub API rate limit while it fetched the merge
order. The run above, a few minutes later, is the complete one.

## Draft pull request body

The results this roadmap ultimately serves are arithmetic and are stated given named inputs:
- for elliptic curves over ℚ, that every zero of the completed L-function lies on Re s = 1
  (ZerosOfEllipticLFunctions);
- for elliptic curves over ℚ, that the rank equals the order of vanishing at s = 1
  (RankAndOrderOfVanishing);
- that abelian varieties over number fields have finite Tate–Shafarevich groups
  (TateShafarevichFiniteness).

The planned HyperfiniteLengthCategories and SimultaneousNearMinimizers roadmaps reach them by
arguing with hyperfinite objects in ultrapowers, and they take their nonstandard analysis from
here.

This roadmap builds that nonstandard analysis as general mathematics, along an arbitrary
ultrafilter:
- ultrapowers of many-sorted structures, with Łoś's theorem, image ultrafilters, directed unions
  and products of ultrafilters along a well-order;
- the nonstandard extension of a standard universe, with transfer and properness, and nonstandard
  extensions in general;
- internal and external sets, the internal definition principle and internal choice;
- overspill, hyperfinite sets, internal cardinality and hyperfinite sums;
- countable saturation along every countably incomplete ultrafilter and κ⁺-saturation along good
  ones, with comprehension and hyperfinite approximation;
- standard parts of hyperfinite weighted sums, and their residues at any convex subring of *ℝ up
  to internal null sets. This is where the consumers' arguments land.

Mathlib has the germ field, the hyperreals, the one-sorted Łoś theorem and the standard part of an
ordered field. It has no internal sets, overspill, hyperfinite sums or saturation of internal sets.

`Suggested.lean` states, against the pinned Mathlib:
- properness;
- overspill;
- countable saturation and saturation along good ultrafilters;
- the product of ultrafilters along a well-order;
- the standard-part and residue laws.

It records that the many-sorted Łoś theorem and transfer cannot be stated at the pins, since the
pinned Mathlib has only one-sorted first-order logic.

## Suppliers that are still pull requests

- **LengthSpacesAndPointedLimitsDictionary** (§1.7). Cited by the Conventions and by §§1.2, 4.7
  and 4.8.
- **MetricUltraproductsOfNormedRings** (§§3.1, 3.5, 5.1). Cited by §§4.7 and 5.10.

Both stand before this roadmap in the merge order (lines 514 and 515; this roadmap is line 516).
Every other roadmap the README names is either on main or named in prose only:
- on main: SaturationAndQuantifierElimination, MeasurableCardinalsAndUltrapowers,
  TateShafarevichFiniteness;
- in prose only, with no `*Needs:*` line: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing,
  ValuationsOfOrderedFields, HyperfiniteLengthCategories, SimultaneousNearMinimizers,
  VerticalFluxReductionPartII.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form. It has 10 headline theorems and
6 definitions with real bodies. There is no padding, no sorried data and no `set_option`. It names
in its module docstring the headlines that cannot be stated at the pins (many-sorted Łoś, transfer,
the internal definition principle, 1.14 and 5.15). The one change is the import header.
`#min_imports` was appended, elaborated by the build, and removed. It reported the six package
imports as minimal but normalisable to three:
- `Mathlib.Algebra.Order.Ring.StandardPart`
- `Mathlib.Order.CompletePartialOrder`
- `Mathlib.Order.Filter.FilterProduct`

The header now has these three, and the file builds with them.

Binder check: `#check @name` for all 16 declarations was appended to the file and elaborated in one
build, then removed. I compared each elaborated type with its README statement:
- every hypothesis is in the declaration's own signature (the file has no `variable`);
- §§1.1(e), 1.2(d), 3.4(a), 4.7(a), 4.8(a) and 5.11(a)–(c), (f)(1)–(2) agree binder for binder;
- nothing lost a binder, and nothing changed as a result.

## Supplier replacements and duplication removals

None. Searched by object:
- **Pinned Mathlib (`9a422c5`) and Tau Ceti (`f98bd9c`).** Searched for many-sorted logic,
  internal sets, overspill, hyperfinite sets, good ultrafilters, surjectivity of `Germ.const`,
  countable incompleteness, convex subrings and `OrdConnected` valuation subrings, and products of
  ultrafilters. Nothing states a target of this roadmap:
  - Mathlib's `Hyperreal` has only special values (`omega`, `epsilon`);
  - Tau Ceti `TauCeti/SetTheory/Forcing/BName/FilterQuotient.lean` is Łoś's theorem for Boolean-valued
    names, another object;
  - Tau Ceti's `FirstOrder.Language.aElementary_iSup` stays cited, as in the package, for the
    one-sorted case of §1.1(d).
- **Main and the open roadmap pull requests** (`roadmaps grep`, 483 open heads, including the 49
  listed checkouts). Searched for "overspill", "hyperfinite sum|set", "internal set", "good
  ultrafilter|κ⁺-good", "convex subring|convex valuation", "nonstandard extension", "countable
  saturation", "transfer principle" and "standard part". Only homonyms or compared neighbours
  matched:
  - overspill in models of arithmetic (HigherRecursionTheory) and internal sets of second-order
    models (SecondOrderArithmetic), both on main and in the progress pull request that changes
    them;
  - κ⁺-good functors (PresentableNCategories) and "good ultrafilter of states"
    (PressureLawsAndTaggedPacketsPartII);
  - "standard partition" (PressureLawsAndTaggedPacketsPartV) and "standard partners" (ShortGRH);
  - ResolutionInPositiveCharacteristicPartV, which cites a countable saturation of the OAI library
    and avoids it;
  - MetricUltraproductsOfNormedRings §5.3, the other notion of saturation that §4.7(c) already
    compares.
- **Closest roadmaps** (overlap report). I read the scope of MetricUltraproductsOfNormedRings,
  MeasurableCardinalsAndUltrapowers and SaturationAndQuantifierElimination; none owns an object
  stated here.
  - MetricUltraproductsOfNormedRings §3.6 identifies the finite part of the algebraic ultrapower
    with the metric ultrapower. It checks `stdPart` only for `Filter.hyperfilter ℕ`. So §5.10(c)
    (st[x] = lim_U x(i) for every U) is not stated there.
  - Keisler's theorem (SaturationAndQuantifierElimination §0.4) is for `Filter.Product` of
    structures in a countable language. §4.7(a) is for internal sets of the full structure and is
    compared with it, not restated.
- **Ownership.** No declaration of `Suggested.lean` takes the fully qualified name of a declaration
  in a roadmap I could read.

## Changes made in the port

1. Review REV-PKG C01 (small correction), applied. The 1.1 Check "Nonempty carriers" showed no
   failure. It is replaced by "Where nonempty carriers enter", which says three things:
   - for the ultrapower, (a) holds with an empty carrier, since both sides of ∃ over that sort are
     false;
   - the hypothesis is used by the one-sorted presentation;
   - for an ultraproduct of differing factors it is needed. If a carrier is empty at some index,
     on a set of indices not in U, then ∃v (v = v) holds in U-most factors, but there is no family.
2. Review N01, applied. §2.3(a): "When T ⊆ B with B nonempty" becomes "When the T(i) are subsets of
   a nonempty B ∈ 𝒮".
3. Review C02 and C03 had already been applied in the package before the port: the docstrings
   explain `hX` and `[Infinite K]`, and Downstream consumers reads "Parts I–III, V and VI". No
   change.
4. Review N02 concerns `sources.toml` (ADH `cited_for` lists 5.11). The manifest is not part of the
   roadmap folder, so nothing in the port carries it. The board's `sources.toml` is unchanged; the
   entry could drop "5.11" there.
5. The review's question to the author (the direction of §1.1(e)) is answered. The consumer's filed
   construction (HyperfiniteLengthCategories §2(b), `add_i`) makes "for W-most a" the outer
   quantifier for each new coordinate: the latest coordinate is outermost. That is the direction
   §1.1(e) and its Check state. The consumer's freshness property (§2(a) there) follows from
   §1.1(e) as stated. No change.
6. Upstream-reviewer fix, §5.15 Check "Saturation is a hypothesis, not a consequence of properness".
   It asserted the point without testing anything. It now exhibits a proper nonstandard extension
   that is not ℵ₁-saturated:
   - the elementary substructure 𝔐 of the ultrapower along the well-ordered product V of copies of
     a non-principal W on ℕ, formed by §1.1(d) from the coordinate restrictions π_k;
   - the classes a_k of the coordinates are infinite;
   - by §1.1(e), every infinite [y ∘ π_k] exceeds a_k, so §4.9(d) fails in 𝔐.

   The derivation is in the adversarial table below. It uses only §§1.1(d)–(e), 1.14(d) and
   4.9(d), all on the 5.15 *Needs:* line.
7. Upstream-reviewer fixes in the Summary:
   - The headline "along a countably complete U this fails" becomes "… fails already for *ℕ". For a
     finite A it does not fail.
   - The residue headline ("the residue maps at the convex subrings of *ℝ obey the same laws, up to
     internal null sets") now gives the hypotheses §5.11(e)–(f) use, mass and values in A, and says
     what the null sets do: monotonicity needs the inequality only outside an internal null set.
   - The object paragraph and the neighbours paragraph are tightened, with no claim added or lost.
     The overview went from 575 to 565 words counted with symbols, about 520 of prose.
8. `Suggested.lean`: the import header only (above).

## Checks

Dependency check (`gate --depcheck … --movable`):

```
depcheck: 113 roadmaps, 508 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against 9f030c76cf5e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. It
checked main at 6631a9d and the 483 open heads. Names outside TauCetiRoadmap were checked by hand
at the pins:
- all 21 Mathlib and Tau Ceti files named under Exact supplier contracts exist;
- every backticked library declaration exists;
- `Finset.sum_bij`, `Finset.sum_product`, `Finset.sum_union_inter` and `Finset.sum_range_sub` are
  the `to_additive` forms of `prod_bij`, `prod_product`, `prod_union_inter` and `prod_range_div`,
  and are used under those names elsewhere in Mathlib.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at #6314 head 53b7c0e ("1.7 Ultralimits of pointed metric spaces", paragraph "Countably incomplete ultrafilters") | yes. Countably incomplete ⇔ some n : I → ℕ tends to infinity ⇔ not a `CountableInterFilter`. Principal ultrafilters are not countably incomplete; the others on a countable set are. | used in (d) and in the Conventions |
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes, at #7675 head bab5dad ("5.1 A diagonal choice") | yes. Any filter l, n → ∞ along l, nonempty X_i, P_m(i) ⊆ X_i decreasing in m and nonempty for l-most i give a family x with x_i ∈ P_m(i) for l-most i, for every m. | X_i = A is nonempty; in Lean `hfip 0` forces the germ type to be nonempty |
| 4.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes: the map ν tending to infinity | |
| 4.8 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes: a sequence of members with empty intersection. Its finite intersections give J_0 = I ⊇ J_1 ⊇ … | |
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes ("3.1 Limits along an ultrafilter") | yes. A real family bounded for U-most i has exactly one limit lim_U, and ‖[x]‖ = lim_U ‖x_i‖. | used in (c), and in (b) together with §3.5 |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes ("3.5 Countably complete ultrafilters") | yes. Along a countably complete U every family is bounded for U-most i, and ‖[x]‖ = ‖x_i‖ for U-most i, so a family tending to 0 along U vanishes for U-most i. | used in (b) |

The prose comparisons were checked and none is on a *Needs:* line:
- SaturationAndQuantifierElimination §0.4 (Keisler, with `¬ CountableInterFilter U`) and §0.3, on
  main;
- MeasurableCardinalsAndUltrapowers §2.1 and Layer 4, on main;
- MetricUltraproductsOfNormedRings §§3.6 and 5.3, at its head.

## Adversarial pass

Notation: W is an ultrafilter on ℕ that is not principal, N = [i ↦ i] along W, ε = 1/N.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.13(a) | K = ℚ, A = ℤ_(2); K = ℝ(t) with t above ℝ, A the finite elements, x = t | 1/2 ∈ [0, 1] but 1/2 ∉ ℤ_(2), so ℤ_(2) is not convex; t ∉ A, and t⁻¹ ∈ (0, 1) ⊆ A, so abs(t⁻¹) < 1 | holds | none |
| 0.13(b) | ℤ_(2) as a negative control; A the finite elements of ℝ(t), a = t⁻¹, u = 1 | 2 ∈ m(ℤ_(2)) with 2 ≥ 1, outside (−1, 1), so (b) fails without convexity; abs(t⁻¹) < 1 = abs(u) | holds | none |
| 0.13(c) | ℝ(t), 0 < t < every positive real, A finite, x = −t, y = 0 | x ≤ y, so π(−t) ≤ π(0), and −t − 0 ∈ m_A, so π(−t) = π(0). The "sign" order would give π(−t) < 0. | holds; the Check separates the two | none |
| 0.13(d) | A finite ⊆ A′ = ℝ(t) | m_(A′) = {0} ⊆ m_A = infinitesimals; t ∈ m_A ∖ m_(A′) | holds | none |
| 0.13(e) | K = *ℝ along W, x = [2 + 1/(i + 1)] | the residue of x goes to 2 = st x | holds | none |
| ring at a scale | K = ℚ, g = 2; K = *ℝ, g = N | P_2 = ℚ; N ∈ P_N, and N^N > N^n for every n ∈ ℕ, so N^N ∉ P_N | holds | none |
| 1.1(a) | U principal at i₀; the cofinite filter on ℕ as a control; M_s empty | principal: both sides are evaluated at i₀. Cofinite: "not even" holds at [id], but the odd i are not cofinite. Empty M_s: ∃ of sort s is false on both sides. | holds; (a) holds with an empty carrier | Check rewritten (C01) |
| 1.1(a), differing factors | factor empty at index 0 only, U = W | ∃v (v = v) holds at all i ≥ 1, a set in W; no family exists, so the sort is empty in the ultraproduct | fails, as the new Check says | new Check text |
| 1.1(b)–(c) | a ≠ b; U principal | {i : a = b} = ∅ ∉ U, so d a ≠ d b; principal: [x] = d(x(i₀)) | holds | none |
| 1.1(d) | I′ a point; p = r ∘ h | p_*U is principal and the embedding is d; [y ∘ p] = [(y ∘ r) ∘ h], so N_p ⊆ N_h | holds | none |
| 1.1(e), `exists_ultrafilter_wellOrderedProduct` | C = ∅; C = {0}; C = {0 < 1}, W_c = W, with p(a, x) = (x(0) > a) at c = 1 and p(a) at c = 0 | ∅: the product is a point and ∀ c is vacuous. {0}: V = W_0, and both sides read "W_0-most a, p(a)". At c = 1 both sides read "W-most a_1, W-most a_0, a_0 > a_1", which is true. At c = 0 both read "W-most a_0, p(a_0)". | holds | none |
| 1.1(e) direction against the consumer | HyperfiniteLengthCategories §2(b), add_i | add_i: "W-most a" outside, "u-most x" inside, so the new coordinate is outermost, the same as through(c) here | agrees | none |
| 1.2(d), `const_surjective_nat_iff` | U principal; U = W; S_n ∈ U with ⋂ S_n ∉ U and n(i) = least n with i ∉ S_n | Principal: `CountableInterFilter` holds and `const` is onto. W: {i ≥ n} ∈ W with ⋂ = ∅, and [id] ≠ const n. ⇒: {n = k} ∩ S_k ∩ (⋂ S)ᶜ = ∅, so no {n = k} ∈ U and [n] ∉ d(ℕ). ⇐: the {x = n} cannot all lie outside U. | holds both ways | none |
| 1.2(b)–(c) | finite A = {a_1, a_2}; S(i) = {0..i}, T(i) = {0..i+1} | one of {x = a_1}, {x = a_2} lies in U; x(i) = i + 1 puts [x] in ext[T] ∖ ext[S] | holds | none |
| 1.14 | the identity of 𝔉; d(𝔉) inside the proper *𝔉 along W | the identity is not proper, every subset is internal and the hyperfinite sets are the finite ones; d(𝔉) is elementary (§1.1(b)) and not proper | holds | none |
| 2.3(a) | S(i) = ∅ for U-most i | [S] = ∅ | holds | N01 wording |
| 2.3(e) | U principal; s = sup of the infinitesimals | principal: every subset is internal. s ≥ ε > 0, and every infinitesimal ε′ has 2ε′ ≤ s, so s/2 is an upper bound. | holds | none |
| 3.4(a), `overspill` | U principal with B = ℕ (excluded by `hU`); B = {M ≤ N}; B = *ℕ | principal: no infinite N exists; {M ≤ N}: that N; *ℕ: any infinite N | holds | none |
| 3.4(b) | B = {M ≥ 5} | n = 5 | holds | none |
| 3.4(d), prolongation | s(n) = n/N | s(n) is infinitesimal for n ∈ ℕ; at N′ = ⌊√N⌋, s(N′) ≤ 1/√N is infinitesimal; s(N) = 1 | holds | none |
| 3.4(e) | U principal, X = ℕ, F(n) = n | finite values and no bound in ℕ, so the standing countable incompleteness is needed | holds | none |
| 3.5(a)–(c) | X = ∅; X = [i ↦ {1..i}]; {N..N} | abs(∅) = 0; abs(X) = N ∉ ℕ while X is infinite; abs({N..N}) = 1 | holds | none |
| 3.6(b) | g(n) = n², N = 3; F = 1 | 1 + 3 + 5 = 9 = 3²; Σ_X 1 = abs(X) | holds | none |
| 3.6(d) | M = ℕ with truncated subtraction, g = (3, 0) | g(1) − g(0) truncates to 0 ≠ g(1) − g(0) in ℤ, so telescoping is stated for groups only | holds as restricted | none |
| definitions `internalSet`, `hyperfiniteSet`, `internalApply`, `hsum` | σ = const s; σ the germ of ∅; S = const {a, b}, F = const f; x = const a | [x] ∈ internalSet(const s) iff x(i) ∈ s for U-most i, so it is *s; the germ of ∅ gives ∅; `hsum` = const(f a + f b); `internalApply` = const(f a) | real bodies, correct values | none |
| 4.7(a), `countable_saturation` | {x : 0 < x < 1/n}; U principal; A empty | ε lies in all of them; principal: {m ≥ n} has the finite intersection property and empty intersection (excluded by `hU`); A empty: `hfip 0` is false, so the statement is vacuous | holds | none |
| `IsGood`, 4.8(a), `nonempty_iInter_of_isGood` | U principal at i₀ with K = ℕ and X_n = {m ≥ n}; K finite; κ ≤ κ′ | Principal U is good: G_α = {i₀} ⊆ f(s), since i₀ ∈ f(s) ∈ U. The other hypotheses hold and ⋂ X_n = ∅, so `hU` is needed. Finite K: the conclusion is `hfip Finset.univ`. Monotone in κ: f′(s) = f(s ∩ κ). | holds; `hU` not redundant | none |
| 4.8(b) | *ℕ along W | #*ℕ ≤ 𝔠; the sets *ℕ ∖ {x} have the finite intersection property and empty intersection | holds | none |
| 4.9(a), (d) | X ≠ ∅ = Y with X_0 = ∅; N_m = N − m | there is no map X → ∅, so the condition is needed; ⌊N/2⌋ lies below every N_m | holds | none |
| 5.10(a) | x = −N, r = −5; x = ε, y = 0 | −N ≤ −5 but st(−N) = 0 > −5, so "finite" is needed and stated; st ε = st 0 although ε > 0 | holds | none |
| 5.10(b)–(c) | U principal; U = W; x(i) = (−1)^i with the evens in U | principal: j is onto. W: ε ≠ 0 is infinitesimal. st[x] = 1 = lim_U x(i). | holds | none |
| 5.10(d) | X = {n ≥ 1}, F = 1 − 1/n along W; U principal, X = ℕ, F = −1/(n + 1) | W: sup 1 is not attained, but st F(N) = 1. Principal: sup 0 is not attained. | holds | none |
| 5.11(a), `stdPart_hsum_linear` | X = {1..N}, w = 1/N, F = G = 1, a = b = 1/2; X = ∅ | I(F) = 1, and st I(aF + bG) = 1 = ½·1 + ½·1; abs(I(F)) = 1 ≤ 1·1. X = ∅: all sums are 0 and both conclusions read 0 = 0. | holds | none |
| 5.11(b), `stdPart_hsum_mono` | w = 1 (mass N), F = 1/N, G = 0; w = 1/N, F(1) = N, F = 0 elsewhere | first: st I(F) = 1 > 0 = st I(G), excluded by `hm`; second: st F ≡ 0 but I(F) = 1, excluded by `hF` | holds with the stated hypotheses | none |
| 5.11(c), `stdPart_hsum_sq_le` | w = 1/N, F = 1, G the indicator of {1..M} with M = ⌊N/2⌋ | I(FG) = M/N → 1/2, I(F²) = 1, I(G²) = M/N, and (1/2)² ≤ 1·(1/2) | holds | none |
| 5.11(d) | X = Y = {1..N}, w = v = 1/N, H = [x = y] | both iterated sums are 1/N, with standard part 0 | holds | none |
| 5.11(e) | A = *ℝ; A the finite elements | *ℝ: m_A = {0} and π = id, so these are the laws of §3.6. Finite: (a)–(d) through §0.13(e). | holds | none |
| 5.11(f)(1), `residue_hsum_le_of_null` | A finite, X = {1..N}, w = 1/N, F the indicator of {1}, G = 0, ν = {1} | I(1_ν) = 1/N ∈ m_A, and I(F) − I(G) = 1/N ∈ m_A, so the second disjunct holds | holds | none |
| 5.11(f)(1), null set needed | as above with F the indicator of {1..M}, M = ⌊N/2⌋, ν = {1..M} | I(1_ν) → 1/2 ∉ m_A; I(F) − I(G) → 1/2 > 0 and not in m_A, so the conclusion fails | the nullness hypothesis is needed | none |
| 5.11(f)(2), `exists_null_of_hsum_mem_nonunits` | F the indicator of {1}, w = 1/N, A finite; F = 0 | c = 1/N, b = N^(−1/2) ∈ m_A, ν = {F > b} = {1}, I(1_ν) = 1/N ≤ b; c = 0 gives ν = ∅ | holds | none |
| 5.11(f)(4) | A finite ⊆ P_N, the point {1} | 1/N ∈ m_A, and 1/N is a unit of P_N, so the converse fails | holds | none |
| 5.11(g) | K = ℚ | there is no ordered ring embedding ℝ → ℚ, and no √2 in *ℚ; the last sentence of (e) is claimed only with an embedding | holds as restricted | none |
| 5.12(a)–(c) | the evens in {1..N}; r = 0 and r = 1; A finite | ⌊N/2⌋/N ∈ (1/2 − 1/N, 1/2]; M = 0 gives ∅ and M = abs(X) gives X; #(A ∩ X)/abs(X) is infinitesimal | holds | none |
| 5.15(a)–(c) | the identity of 𝔉; 𝔐 of the new Check | identity: §3.4(a) fails at B = ℕ, so (b) needs properness. 𝔐: a_0 > n, since {a ≤ n} ∉ W. For infinite N′ = [y ∘ π_k], N′ ≤ a_k holds V-most iff W-most a have N′ ≤ *a (§1.1(e) at c = k), and no a does, so N′ > a_k. §4.9(d) fails, and 𝔐 is proper and not ℵ₁-saturated. | holds | Check replaced |
| Summary, countable saturation headline | U principal with A = ℕ; U principal with A finite | ℕ: {m ≥ n} has the finite intersection property and empty intersection; A finite: a common element always exists | "fails" needed "for *ℕ" | sharpened |

Context: every Lean statement carries its hypotheses in its own signature, as the `#check @`
comparison above shows.

Generality: the README's carriers equal the Lean carriers:
- a well-ordered C is `LinearOrder` with `WellFoundedLT`;
- κ is `[Infinite K]`, families indexed by K with repetitions;
- convex subrings are `ValuationSubring` with an `OrdConnected` carrier, which is every convex
  subring by §0.13(a);
- internal maps are germs of maps defined everywhere, as the Conventions say.

## Anything unresolved

- **Two planned owners of the convex-subring facts.** §0.13 here, and the ValuationsOfOrderedFields
  design (a board package at design stage, not in the merge order and not on main), both state the
  convex-subring facts. When that roadmap is placed, one must cite the other. The text of §0.13
  says where it belongs.
- **Manifest.** Review N02 (ADH `cited_for` in `sources.toml`) is a board manifest note that the
  port does not carry.
- **Main has advanced.** At the resolver's run main was at 6631a9d, past 9f030c7. The gate passed
  against `origin/main` as fetched in this worktree. The worker's rebase check applies.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| Scope, Neighbours, statuses, Owned elsewhere, Notation | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded, as in the package. "All twelve sections T1" is carried by the Routes convention. The citations of MetricUltraproductsOfNormedRings "§6", "§6(a)", "§6(b)", "§3", "§7" follow that text to its ids at its head: LengthSpacesAndPointedLimitsDictionary §1.7, which it cites itself for countable incompleteness, then §5.1, §3.1 and §3.5, and §5.3. |
| §1 | 1.1 | reworded. The port rewrote one Check (C01); the statement is unchanged. |
| §2 | 1.2 | reworded. *Needs:* follows MetricUltraproductsOfNormedRings "§6" to LengthSpacesAndPointedLimitsDictionary §1.7, as above. |
| §3 | 2.3 | reworded. The port reworded the clause on extending internal maps (N01); the statement is unchanged. |
| §4 | 3.4 | reworded |
| §5 | 3.5 | reworded |
| §6 | 3.6 | reworded; (d) added beside it |
| §7 | 4.7 | reworded. The filed "ValuationsOfOrderedFields §10 (comparison only)" is carried as the mathematical case in §4.7(c), without the name: that roadmap has no README, the dependency check refuses it, and this is recorded as the package records it. |
| §8 | 4.8 | reworded |
| §9 | 4.9 | reworded |
| §10 | 5.10 | reworded. The filed ValuationsOfOrderedFields §2 citation is carried as `cited: Mathlib ArchimedeanClass.FiniteElement, FiniteResidueField, stdPart and the lemmas §5.10 names`. These are the declarations that section names, and they state the same facts. The citation of a roadmap not in the merge order is refused by the dependency check. |
| §11 | 5.11 | reworded. The filed ValuationsOfOrderedFields §§2(b), 3(a), 3(b), 3(d) and 5(a) citations are refused by the dependency check. They are recorded as the plan's gap `convex-subrings-of-ordered-fields` and realised as §0.13 of this roadmap, whose text names ValuationsOfOrderedFields as the roadmap it belongs to. (g) is added beside it. |
| §12 | 5.12 | reworded |
| Why it matters for the library (end goal) | Summary, first paragraph; draft pull request body | reworded. The end goal is ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through HyperfiniteLengthCategories and SimultaneousNearMinimizers. |
| Known sources | References | same works and locators; ADH was added at the design stage |

No row reads `corrected` or `NOT CARRIED`: no repair corrected a filed statement, and the accepted
design carries every filed section.

## Beyond the filed text

Carried from the package:
- §0.13, convex subrings of an ordered field, moved down from ValuationsOfOrderedFields (ADH,
  Lemmas 3.5.10–3.5.11 and p. 149);
- 1.14 and 5.15, nonstandard extensions in general;
- §3.6(d), sums in a commutative monoid, and §5.11(g), every ordered field K ∈ 𝒮;
- Tau Ceti's `FirstOrder.Language.aElementary_iSup` in §1.1(d);
- the Checks and Examples;
- the Conventions on numbering, the one-sorted presentation and the formal carriers;
- the 10 theorems and 6 definitions of `Suggested.lean`.

Added in this port:
- the §5.15 Check exhibiting a proper nonstandard extension that is not ℵ₁-saturated, derived from
  §§1.1(d)–(e), 1.14(d) and 4.9(d);
- the rewritten 1.1 Check on nonempty carriers, with the ultraproduct of differing factors as
  negative control;
- the Summary's "fails already for *ℕ" and the hypotheses of the residue headline.

## Doubts about the filed text

- **ValuationsOfOrderedFields citations.** The filed text cites ValuationsOfOrderedFields
  (§§2, 3, 5, 10), which exists only as a board design. The citations are carried as in the table.
  No statement changed.
- **Goodness "written here".** The filed §8 calls the definition of goodness "written here". The
  notion is Keisler's κ⁺-good ultrafilter, which DGL Theorem 2.80 names. The README claims as its
  own only the form (multiplicative refinement through the sets G_α) and the route.
- **OAI library locators.** The filed Source lines cite files of the OpenAI library (OAI26lib)
  other than `Saturation.lean`. I did not open them. They are cited as analogues only; no filed
  status says a statement is proved there for this roadmap's own statement.
- **§1(e) direction.** The package listed a doubt about the direction of §1(e). It is settled: the
  consumer's construction agrees with the statement as filed.
- No plain slip was found.

## Suspicious text

None. The filed text, the package, the reviews, the supplier READMEs at their heads and the
consumer's filed text gave no instruction to the agent.

## Ownership against open pull requests

Checked:
- by object, with `roadmaps grep` over the 483 open heads, the 49 listed checkouts among them;
- by reading the two supplier heads (#6314, #7675);
- against the closest roadmaps of the overlap report.

The overlap report lists no open pull request that changes this roadmap, no dropped id and no id
defined only by an open revision.


Pull request: #8484 (roadmap/nonstandard-extensions-and-transfer at b0aba09)
