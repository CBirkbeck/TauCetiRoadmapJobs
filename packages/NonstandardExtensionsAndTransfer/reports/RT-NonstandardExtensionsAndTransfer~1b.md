<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44570#issuecomment-8026942803 -->
Red team round 1 pass b (claude) of 942c40e

Verdict: accepted

**Source independence:** 14 passages compared with 4 sources (GN: proofs of Lemma 8.6, Theorems 8.11, 8.21, 8.24–8.28 beside the routes of 1.2(c), 2.3(b), 4.9(a), 3.4, 4.9(c); DGL: proofs of Propositions 2.41, 2.66, 2.67 and Theorem 2.78, Definition 2.64 with Remark 2.65, the Notation, beside 1.2(d), 3.4(a)–(b), 4.7, 3.6, 5.12; ADH: Lemmas 3.5.10–3.5.11 beside 0.13; OAI26lib Saturation.lean beside the docstrings), none shared: the routes of 3.4(a)–(b) and 4.9(a), (c) give the sources' arguments in other words, runs of at most five common words; largest share GN, 15 of 29 printed-source citation groups (DGL 11, ADH 3); contents compared with GN §8 (8.1–8.5) and DGL Chapter 2 (§§1–9): independent (GN puts saturation before overflow and both put the standard part first; Layer 3 merges and reverses DGL §§6–7; 0.13, §1.1(d)–(e), 3.6, 4.8, 5.11, 5.12, 5.15 match no section of either; the order Layer 1 → 2 → 3, 4 is forced by the *Needs:* lines of 2.3, 3.4, 3.5 and 4.7).

**Research link:** Layers 1–4 are the framework of nonstandard methods in combinatorial number theory (Di Nasso, Goldbring and Lupini, 2018, Chapter 2, read); Layer 5 and §1.1(d)–(e) are the classical counterparts of the hyperfinite arguments of the OpenAI formal library (2026) toward statements on elliptic L-functions and ranks; README Summary and both sources.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for the fourth headline (§5.11, residues of hyperfinite sums at convex subrings), which no printed source states and OAI26lib carries (HMeasure.lean, REval.lean, read). Headlines 1–3: DGL (arXiv v2 read; the manifest names Springer LNM 2239, 2019, not opened); 0.13: ADH, Ann. of Math. Studies 195, Princeton 2017 (arXiv v7 read). Field: logic. No author match found.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Two small corrections and one format note, none blocking. Every statement of the README and all 16 declarations of `Suggested.lean` were recomputed on degenerate and boundary instances (table below); every supplier section, every pinned declaration and every locator into GN, DGL and ADH that the cache allows was opened.

## C01 — Section 4.7 reads as if no printed source states countable saturation of an ultrapower, but DGL proves it for ultrafilters on ℕ

The Conventions say that where no printed source states a result, its section says so and the route is this roadmap's; the source paragraph of 4.7 (line 301) then cites GN and DGL only for the *notion* and calls the route this roadmap's. A reader concludes that §4.7(a) has no printed statement. It has one: DGL, Theorem 2.78 (printed p. 21; DGL line 1197) proves countable saturation of the ultrapower model along every ultrafilter on ℕ that is not principal, by a diagonal choice of the same kind, and the sentence after its proof (DGL line 1210) says the result extends to every countably incomplete ultrafilter on any index set; the principle itself is DGL, Definition 2.71 (p. 20). The smallest change: add to that paragraph "for an ultrafilter on ℕ that is not principal, (a) is DGL, Theorem 2.78, p. 21, which remarks that it extends to countably incomplete ultrafilters", and add the two numbers to the DGL entry of References and of the manifest. Nothing in the statement or the route changes.

## C02 — Two hypotheses of the Lean statements are needed by no statement: `[Infinite K]`, and the nonemptiness `hX` of the hyperfinite set

Neither makes a statement false; an implementer who meets them will look for where they are used and find nothing. `nonempty_iInter_of_isGood` holds for finite `K` as well: `hfip` at `s = Finset.univ` gives a point of `⋂ α ∈ univ, X α = ⋂ α, X α` (for `K` empty, `hfip ∅` says the germ type is nonempty), so `[Infinite K]` is used by neither the statement nor the route of §4.8(a). In `stdPart_hsum_linear`, `stdPart_hsum_mono`, `stdPart_hsum_sq_le`, `residue_hsum_le_of_null` and `exists_null_of_hsum_mem_nonunits`, if `hyperfiniteSet U S` is empty then `S i = ∅` for `U`-most `i`, every `hsum U S _` is `0`, and the conclusions read `|0| ≤ C·0`, `st 0 = st a·0 + st b·0`, `0 ≤ 0`, `0² ≤ 0·0`, `0 ≤ 0`, and `ν = const ∅` with `0 ∈ A.nonunits`: all true. The README needs "nonempty" only for the average and for the existence of the bound `C`. It would be enough to drop `[Infinite K]` and `hX`, or to keep them and say in the docstrings that they mirror the README's setting; the author's choice.

## N01 — The *Needs:* line of 5.15 omits §§1.1 and 1.2, which clause (d) and its route cite directly

Clause (d) of 5.15 names §1.1(d) and §1.2(d), and its route cites "§§1.14(c)–(d), 1.2(d), 4.7 and 4.8(a)" (lines 449–451), while the *Needs:* line (line 455) and the Layer 5 Dependencies paragraph list 1.14 but neither 1.1 nor 1.2. They are reached through 1.14, so no order changes; add "1.1, 1.2" to both lists.

## Verified sound

Counts: 16 declarations of `Suggested.lean` read (10 theorems, 6 definitions) and compared with their elaborated types; 15 sections with all their clauses, routes, Checks and Examples read (README lines 1–530, whole); 57 locators opened (GN 24, DGL 30, ADH 3); the 48 bullets of Checks and Examples recomputed; 6 *Needs:* supplier citations and 6 prose comparisons with other roadmaps opened at main or at the open head; the 67 distinct backticked library names of the README found at the pins (the additive `Finset.sum_*` names through their `to_additive` sources or a use site), and the 3 Tau Ceti names in the files named.

### Headline theorems and `Suggested.lean`

Headlines of the Summary: (H1) Łoś's theorem for many-sorted structures with the elementary diagonal embedding; (H2) properness exactly for countably incomplete `U`, and countable saturation; (H3) overspill; (H4) standard parts of hyperfinite weighted sums, and residues at convex subrings up to internal null sets. H2 is `const_surjective_nat_iff` and `countable_saturation` (with `nonempty_iInter_of_isGood` for §4.8(a)), H3 is `overspill`, H4 is the three `stdPart_hsum_*` theorems and the two residue theorems; `exists_ultrafilter_wellOrderedProduct` states §1.1(e). H1, transfer (§1.2(a)), the internal definition principle (§2.3(b)) and 1.14/5.15 are named in the module docstring as not statable, with the missing carrier (a many-sorted first-order language; Mathlib has `FirstOrder.Language` only). I agree: the README's own one-sorted presentation (sort predicates, relativised quantifiers, functions extended off their sorts) is a construction with proofs, not a short definition, and stating H1 for one sort would restate Mathlib's `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`.

Padding probe, by reading the definitions and the pinned library: no declaration follows by one tactic or one library lemma, none restates a definition, none mirrors a Check or computes a value. The six definitions have real bodies on `Filter.Germ` (`Germ.LiftRel`, `Germ.map`, `Germ.map₂`); no `sorry`'d data, no `set_option`, no `lemma`, no section `variable` (so no binder can be lost; the elaborated types agree), imports are six Mathlib modules that exist at the pin. Every Lean name occurs in the README and every backticked name of the roadmap's own is declared. Library near-matches: none (`Germ.const` surjectivity, `CountableInterFilter` with `Ultrafilter`, `stdPart` of sums: no pinned declaration states any of the ten theorems).

### Adversarial pass: the table

`W` is an ultrafilter on ℕ that is not principal, `N = [i ↦ i]`, `ε = 1/N`.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `exists_ultrafilter_wellOrderedProduct`, §1.1(e) | `C = ∅`; `C = {0}`; `C = {0 < 1}`, `W₀ = W₁ = W` | `C = ∅`: product is a point, `∀ c` vacuous. `C = {0}`: `p a x = q a`, both sides `∀ᶠ a in W₀, q a`. `C = {0<1}`, `V = {S : ∀ᶠ a₁, ∀ᶠ a₀, (a₀,a₁) ∈ S}`: at `c = 1` both sides are `∀ᶠ a₁, ∀ᶠ a₀, p a₁ (a₀, ·)`; at `c = 0` both are `∀ᶠ a₀, q a₀`. Route (i)–(iii) rechecked at successor `c` (tail filter of `{c′ < c}` principal at the predecessor) and at limit `c` | true; latest coordinate outermost | none |
| Check "direction of the product" (1.1) | `P = (x(0) > x(1))` | for `W`-most `a₂`, for `W`-most `a₁`: `a₁ > a₂` holds (cofinite set) → `x(0) > x(1)` for `V`-most `x` | agrees with the Lean statement at `c = 1`, `p a x = (x 0 > a)` | none |
| `const_surjective_nat_iff`, §1.2(d) | `U` principal; `U = W`; `U` countably complete not principal | principal: both sides true. `W`: `N ≠ const n` for all `n`, and `{i ≥ n} ∈ W` have empty intersection: both false. Countably complete: the fibres of `x : I → ℕ` partition `I` into countably many sets, one lies in `U`: both true. Converse: from `Aₙ ∈ U` with `⋂ ∉ U`, `n(i) =` least `n` with `i ∉ A₀ ∩ … ∩ Aₙ` (on the complement of the intersection) is not constant `U`-most | true | none |
| `internalSet`, `IsInternal`, §§1.2(c), 2.3(a) | `σ = const s`; `σ = [i ↦ {0..i}]`; `σ = [i ↦ ∅]` | `{[x] : x i ∈ s U-most} = *s`; `{M ≤ N}`; `∅` | the intended `ext`; wrong model "germs of members of the union" excluded by the second instance | none |
| `hyperfiniteSet`, §3.5 | `S = [i ↦ {1..i}]` along `W`; `U` principal at `i₀` | `{1..N}`, internal cardinality `[i ↦ i] = N ∉ ℕ`; principal: the finite set `S i₀` | as README | none |
| `internalApply`, §2.3(a) | `F = const f`; `F = [i ↦ (· + i)]`, `x = N` | `*f`; `[i ↦ 2i] = 2N` | as README | none |
| `overspill`, §3.4(a) | `B = *ℕ`; `B = {M ≤ N}`; `U` principal, `B = ℕ` | any infinite `N`; that `N`; principal: excluded by `hU` (no `N` above all `const n`, so the conclusion would be false) | true; `hU` needed | none |
| §3.4(b), (d), (e) | `B = {M ≥ 5}`; `s(n) = n/N`; `X = *ℕ`, `F = n` on ℕ and `0` elsewhere | `n = 5`; `s(n) ≈ 0` for `n ≤ ⌊√N⌋`, `s(N) = 1`; external `F`: finite values, no bound in ℕ | true | none |
| `hsum`, §3.6 | `S = [i ↦ {1..i}]`, `F = const (1/·)`; `F = const 1`; `g(n) = n²`, `N = 3` | harmonic numbers `[Hᵢ]`, infinite; `[i ↦ i] = \|X\|`; `1 + 3 + 5 = 9 = 3²` | as README | none |
| §3.6(d) | `M = ℕ`, telescoping | `g(1) − g(0)` truncates in ℕ: stated for groups only | true as stated | none |
| `countable_saturation`, §4.7(a), (b) | `Xₙ = {0 < x < 1/n}` in `*ℝ`; `Xₙ = {m ≥ n}` with `U` principal; `A` empty | `ε` is common; principal: finite intersections `∋ max`, total intersection `∅` (excluded by `hU`); `A` empty: `hfip 0` false, vacuous | true; `hU` needed | none |
| `IsGood` | `K` finite; `K = ℕ`; `U` principal; wrong model with `s = ∅` allowed | finite: `G α = ⋂ₛ f s ∈ U`; ℕ: `Gₙ = ⋂_{s ⊆ {0..n}} f s`, and `⋂_{α∈s} G α ⊆ G_{max s} ⊆ f s`, so every ultrafilter is good at ℕ; principal at `i₀`: `G α = {i₀}`, good at every `K`; with `s = ∅`: `univ ⊆ f ∅` would force `f ∅ = I`, so `s.Nonempty` is right | the standard notion (multiplicative refinement `g(s) = ⋂_{α∈s} G α`) | none |
| `nonempty_iInter_of_isGood`, §4.8(a) | `K = ℕ` (reduces to countable saturation); `U` principal, `X α = {m ≥ n(α)}` with `n : K → ℕ` onto; route with `f s = J_{#s} ∩ {⋂ₛ S_α ≠ ∅}` | principal `U` is good at every `K` and the intersection is empty: `hU` is needed. Route: `f` antitone, `f ∅ = I`, `i ∉ J_k` gives `#sᵢ < k`, `G α ⊆ {x(i) ∈ S_α(i)}` | true | C02 (`[Infinite K]` unused) |
| §4.8(b) | `X = *ℕ` and `X = {0..N}` along `W` | `≤ 𝔠` sets `X ∖ {x}`, finite intersections nonempty, total intersection `∅` | true | none |
| §4.9(a)–(d) | `X₀ = ∅`, `X ≠ ∅ = Y`; `N_m = N − m` | no map `X → ∅`: the condition on `Y` is needed; `⌊N/2⌋ ≤ N − m` for all `m` | true | none |
| `stdPart_hsum_linear`, §5.11(a) | `X = {1..N}`, `w = 1/N`, `F = G = 1`, `a = b = 1/2`; `C < 0`; `X = ∅` | `\|1\| ≤ 1·1`; `st 1 = ½·1 + ½·1`; `C < 0` with `X ≠ ∅` makes `hF` false (vacuous); `X = ∅`: `0 ≤ 0`, `0 = 0` | true | C02 (`hX` unused) |
| `stdPart_hsum_mono`, §5.11(b) | `w = 1`, `F = 1/N`, `G = 0` (mass `N`); `w = 1/N`, `F(1) = N` | first: `st F ≤ st G` yet `st I(F) = 1 > 0`, excluded by `hm`; second: `st F(1) = 0` (junk value) and `I(F) = 1`, excluded by the real bound `hF` | true with both hypotheses | none |
| `stdPart_hsum_sq_le`, §5.11(c) | `w = 1/N`, `F = n/N`, `G = 1` | `st I(FG) = 1/2`, `st I(F²) = 1/3`, `st I(G²) = 1`: `1/4 ≤ 1/3` | true | none |
| `residue_hsum_le_of_null`, §5.11(f)(1) | `A` finite elements, `X = {1..N}`, `w = 1/N`, `ν = {1}`, `F = 1_{1}`, `G = 0`; `A = *ℝ` | `I(1_ν) = 1/N ∈ m_A`; off `ν`, `F = G`; conclusion `I(F) − I(G) = 1/N ∈ m_A` (second disjunct). `A = *ℝ`: `m_A = {0}`, null means `w = 0` on `ν`, conclusion `I(F) ≤ I(G)` | true | none |
| `exists_null_of_hsum_mem_nonunits`, §5.11(f)(2) | same `A`, `X`, `w`, `F = 1_{1}`; `F = 0` | `c = 1/N`, `b = N^{−1/2} ∈ m_A`, `ν = {F > b} = {1}`, `I(1_ν) = 1/N ≤ b`; `c = 0`: `ν = ∅` | true | none |
| §5.11(e), (f)(3), (f)(4), (g) | `A = P_N ⊇` finite elements, point `{1}`; `K = ℚ` | `1/N ∈ m_A` for the finite elements, a unit of `P_N`: converse of (4) fails, as the Check says; in `*ℚ` no square root of `2/N²`, so (2)–(3) are stated only with squares | true | none |
| §0.13(a)–(e) | `ℤ_(2) ⊆ ℚ`; `ℝ(t)` with `t` infinitesimal, `A` finite elements, `A′ = ℝ(t)`; `x = −t`; `P_g` for `g = 2` in ℚ and `g = N` | `1/2 ∈ [0,1] ∖ ℤ_(2)`; `m_{A′} = {0} ⊆ m_A`; `π(−t) = π(0)` with `−t < 0`; `P_2 = ℚ`; `N ∈ P_N`, `1/N ∈ P_N`, `N^N ∉ P_N`; `\|x + y\| ≤ 2\|g\|^m ≤ \|g\|^{m+1}` uses `\|g\| ≥ 2` | true; (d) needs only that `A`, `A′` are valuation rings | none |
| §1.1(a)–(d) | cofinite filter, "not even" at `[id]`; one-point `I`; `p = r ∘ h` | evens and odds both outside the filter: Łoś fails without an ultrafilter; `M^U = M`; `[y ∘ p] = [(y ∘ r) ∘ h]` gives `N_p ⊆ N_h` | true | none |
| One-sorted presentation (Conventions, route of 1.1(a)) | infinitely many sorts, `U = W` | the ultrapower of the disjoint union has classes in no sort; relativised quantifiers ignore them, functions land in the value sort, so the sorted classes form a substructure | route sound | none |
| §1.2(b), (c), (e) | `S(i) = {0..i}`, `T(i) = {0..i+1}` | `[i ↦ i+1] ∈ ext[T] ∖ ext[S]` | true | none |
| §1.14, §5.15 | identity of 𝔉; `S = 2ℕ`, `ι(k) = 2k` | trivial extension: not proper, §3.4(a) fails at `B = ℕ`, ℕ internal; `*ι(N) = e(2m)` forces `N = e(m)`. Clauses of 5.15(a) checked one by one for a route by transfer alone (§3.5(c) first sentence by transfer of "a set of cardinality `n` is `{a₁..aₙ}`" for each `n`) | true | N01 |
| §2.3(c)–(e) | `U` principal; sup `s` of the infinitesimals | principal: every subset internal; `s ≥ ε > 0`, `2ε′ ≤ s` for every infinitesimal `ε′`, so `s/2` is a smaller upper bound | true | none |
| §3.5(a)–(e) | `X = ∅`; `{N..N}`; `*S` for infinite `S` | `\|∅\| = 0`; `\|{N..N}\| = 1`; `*S = [T]` with `T` finite `U`-most forces `S = T(i)` finite | true | none |
| §4.7(c) | `(A, P(A), E_A)` one-sorted | finite language; type `{(v, σₙ) ∈ E}` with the sort predicate for `A`; SaturationAndQuantifierElimination §0.4 assumes `Countable L.Symbols` and `¬ CountableInterFilter U`: covers the use | comparison true | none |
| §5.10(a)–(d) | `x = −N`, `r = −5`; `x(i) = (−1)^i`, evens in `U`; `X = {n ≥ 1}`, `F = 1 − 1/n`; `U` principal, `F = −1/(n+1)` | `−N ≤ j(−5)` but `st(−N) = 0`: "finite" is needed and stated (Mathlib `stdPart_le_of_le` has `0 ≤ mk x`); `st[x] = 1 = lim_U`; sup `1` not attained, `st F(N) = 1` attained; principal: sup `0` not attained | true | none |
| §5.12(a)–(c) | evens in `{1..N}`; `r = 0`, `r = 1`; `X × Y` | `⌊N/2⌋/N ∈ (1/2 − 1/N, 1/2]`; `M = 0` gives `∅`, `M = \|X\|` gives `X`; `\|C\|/(\|X\|\|Y\|) = E_x \|C_x\|/\|Y\|` | true | none |
| Examples of Layers 3 and 5 | `E_{n ≤ N} n/N`; `{1..M}`, `M/N ≈ 0` | `(N+1)/(2N)`, `st = 1/2`; `I(1) = M/N ∈ m_A` | true | none |

Context: there is no `variable` line in `Suggested.lean`; every hypothesis is in its own signature (`hU` in the three theorems that need countable incompleteness, `hm`, `hw`, `hF`, `hG` in the five theorems of Layer 5, `hA` in the two residue theorems). `a • F` is the germwise action (`Filter.Germ.instSMul'`), `w * F` and `F ^ 2` pointwise on germs of maps, `ν.map fun N => N.indicator 1` the germ of the indicators with values in ℝ, `A.nonunits` is `ValuationSubring.nonunits` (the elements of valuation `< 1`, containing `0`).

### Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at its open head | yes: countably incomplete (a sequence of members with empty intersection) ⇔ some `n : I → ℕ` tends to infinity ⇔ not `CountableInterFilter`; principal ones are not, the others on a countable set are | used in (d) and in the Conventions |
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes, at its open head | yes: any filter `l`, `n → ∞` along `l`, nonempty `X_i`, `P_m(i)` decreasing and nonempty for `l`-most `i`; a family in `P_m(i)` for `l`-most `i`, every `m` | hypotheses cover the route (the sets `A` are nonempty) |
| 4.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes (the map tending to infinity) | |
| 4.8 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes (a sequence of members with empty intersection; decreasing after finite intersections) | |
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes | yes: a real family bounded for `U`-most `i` has exactly one limit along `U` | (c) |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes | yes: along a countably complete `U` every family is bounded `U`-most and the class is `0` exactly when the terms vanish `U`-most | (b) |

Prose comparisons, all opened: MetricUltraproductsOfNormedRings §3.6 (the finite part modulo the infinitesimals, every ultrafilter; the `stdPart` Check for the hyperfilter) and §5.3; SaturationAndQuantifierElimination §§0.3 and 0.4 on main; MeasurableCardinalsAndUltrapowers §2.1 and Layer 4 on main. Each states what the README says it states. The merge order has this roadmap directly after its two suppliers; no later roadmap is cited as a supplier, and none of the roadmaps that may not be cited is cited.

Ownership by object, on main and at the open heads: "nonstandard extension", "internal definition principle", "hyperfinite sum": no match; "overspill": HigherRecursionTheory only (models of arithmetic); "good ultrafilter": two unrelated uses; "convex subring" of an ordered field: none. Pinned Tau Ceti: `FirstOrder.Language.aElementary_iSup`, `aElementary_firstOrder_iff` and `Fragment.firstOrder` exist in the files named and are cited in §1.1(d) for one sort; no Tau Ceti module states ultrapowers of germs, internal sets or standard parts. Pinned Mathlib: no `OrdConnected` subring or convex valuation subring of an ordered field beyond `ArchimedeanClass.FiniteElement`.

### Pinned declarations

Opened at the pin, each in the file the README names: `Filter.Germ.compTendsto`, `map₂`, `LiftPred`, `LiftRel`, `const_lt_iff`, `instField`, `instLinearOrder`, `instIsStrictOrderedRing`; `Hyperreal` (defined as the germ type along `hyperfilter ℕ`), `Hyperreal.stdPart_coe`; `Ultrafilter.map`, `bind`, `of`, `Filter.hyperfilter`; `boundedFormula_realize_cast`; `Substructure.isElementary_of_exists`; all fifteen `ArchimedeanClass` names of 0.13 and 5.10, with the finiteness hypothesis `0 ≤ mk x` where the README says "finite" (`stdPart_eq_zero : stdPart x = 0 ↔ mk x ≠ 0` matches "infinitesimal or infinite"); `ValuationSubring.nonunits`; `Set.OrdConnected`; `Set.indicator`; the thirteen `Finset` lemmas (`sum_sq_le_sum_mul_sum_of_sq_le_mul` has hypotheses `0 ≤ f`, `0 ≤ g`, `r² ≤ f·g`, met by `r = wFG`, `f = wF²`, `g = wG²`).

### Locators

GN (24, with the printed page read from the running head): Theorem 1.9 p. 6, Exercise 1.10 pp. 6–7, Theorem 1.11 p. 7, (NS4) p. 4, Theorem 2.19 p. 16 (one sort, ultrafilter on ℕ, proof left as an exercise), §8.1 pp. 47–48 with the definition of proper on p. 48, §8.2, Lemmas 8.6–8.7 and Definition 8.8 p. 49, Example 8.9 and Theorem 8.11 p. 50, Definitions 8.14–8.15 and Exercise 8.16 p. 51, Definition 8.17, Exercise 8.19 and Theorem 8.21 p. 52, Definition 8.22, Corollary 8.23, Theorems 8.24–8.26 p. 53, Theorem 8.27 pp. 53–54, Theorem 8.28 p. 54; the date November 10, 2014. DGL (30): Definition 2.1 p. 4, Theorem 2.6 p. 5, 2.32–2.34 p. 11, 2.36–2.37 p. 12, Proposition 2.41 p. 14, 2.44 and 2.46 p. 15, 2.47–2.50 and §5.1 p. 16, 2.51–2.53 and 2.55 p. 17, 2.56–2.60 p. 18, 2.64–2.67 p. 19, 2.72–2.73 p. 20, 2.75 p. 21, 2.80 p. 22, A.12–A.13 p. 110, and the definition of δ(A, I) in Notation and Conventions. ADH (3): Lemmas 3.5.10 and 3.5.11 p. 148, the ordered residue field of a convex valuation p. 149. Each supports the claim it is cited for, with the restrictions the README states (GN 2.19 for one sort; DGL A.12 for bounded formulas of a superstructure, without proof; DGL 2.75 for standard sets under enlarging; GN 8.21 without the condition on `Y`).

### Policy

The pull request changes only the package folder (README, `Suggested.lean`, `additions.json`, `metadata.toml`) and the package report. No `gap:` token, no "must provide", no pull-request number, no machine path, no process narrative in the README or the docstrings; `theorem` throughout; every section has a *Needs:* line and a locator or the statement that it is the roadmap's own. The one planned statement (convex subrings of ordered fields) is written as section 0.13 of this roadmap, recorded in `additions.json` with this roadmap as supplier and no unit file, and Layer 0 says where the facts belong.

Dependency check, as run:

```
depcheck: 111 roadmaps, 506 edges, 0 problem(s)
```

Section check, as run:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against c848e7aa0ebe (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Filed text

Compared section by section with the filed text of board issue 41519 (§§1–12 and the unnumbered Scope, Neighbours, statuses, Owned elsewhere, Notation, Why it matters, Known sources). Every lettered clause of §§1–12 is carried with its hypotheses and quantifier order (1.1, 1.2, 2.3, 3.4, 3.5, 3.6, 4.7, 4.8, 4.9, 5.10, 5.11, 5.12); the status "all twelve sections T1" is carried by the Routes convention and by complete routes; the last clause of the filed §8(b) (the hyperfinite set `{0, …, N}`) is in the route of §4.8(b). Citations: the filed MetricUltraproductsOfNormedRings "§6" is, at that roadmap's head, its Conventions item on countably incomplete filters, which itself cites LengthSpacesAndPointedLimitsDictionary §1.7 for the equivalences, and its Layer 5 (§5.1 the diagonal choice, §5.3 saturation for norm conditions); "§3" is §§3.1, 3.5, 3.6: the citations follow the text to the ids it has now. The filed citations of ValuationsOfOrderedFields (not on main, not an open pull request, not in the merge order) are carried as Mathlib's declarations (its §2) and as section 0.13 here (its §§3, 5(a)), the notion moved down as the accepted design planned; the comparison with its §10(b) is kept as the mathematical statement in §4.7(c). No filed statement was found false. Additions beyond the filed text (0.13, 1.14, 5.15, §3.6(d), §5.11(g), the Lean file, the Tau Ceti citation) were reviewed above like the rest.

Filed text: 12 sections compared; departures: none

Source independence: 14 passages compared with 4 sources (GN: proofs of Lemma 8.6, Theorems 8.11, 8.21, 8.24–8.28 beside the routes of 1.2(c), 2.3(b), 4.9(a), 3.4, 4.9(c); DGL: proofs of Propositions 2.41, 2.66, 2.67 and Theorem 2.78, Definition 2.64 with Remark 2.65, the Notation, beside 1.2(d), 3.4(a)–(b), 4.7, 3.6, 5.12; ADH: Lemmas 3.5.10–3.5.11 beside 0.13; OAI26lib Saturation.lean beside the docstrings), none shared: the routes of 3.4(a)–(b) and 4.9(a), (c) give the sources' arguments in other words, runs of at most five common words; largest share GN, 15 of 29 printed-source citation groups (DGL 11, ADH 3); contents compared with GN §8 (8.1–8.5) and DGL Chapter 2 (§§1–9): independent (GN puts saturation before overflow and both put the standard part first; Layer 3 merges and reverses DGL §§6–7; 0.13, §1.1(d)–(e), 3.6, 4.8, 5.11, 5.12, 5.15 match no section of either; the order Layer 1 → 2 → 3, 4 is forced by the *Needs:* lines of 2.3, 3.4, 3.5 and 4.7).

Research link: Layers 1–4 are the framework of nonstandard methods in combinatorial number theory (Di Nasso, Goldbring and Lupini, 2018, Chapter 2, read); Layer 5 and §1.1(d)–(e) are the classical counterparts of the hyperfinite arguments of the OpenAI formal library (2026) toward statements on elliptic L-functions and ranks; README Summary and both sources.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets…") meets the published-mathematics test for the fourth headline (§5.11, residues of hyperfinite sums at convex subrings), which no printed source states and OAI26lib carries (HMeasure.lean, REval.lean, read). Headlines 1–3: DGL (arXiv v2 read; the manifest names Springer LNM 2239, 2019, not opened); 0.13: ADH, Ann. of Math. Studies 195, Princeton 2017 (arXiv v7 read). Field: logic. No author match found.

The `Scope:` line is the earlier review's, carried as it stands (the decision it names is still in force). In this pass only Saturation.lean of OAI26lib was readable; see Not verifiable.

## Not verifiable

- The OAI26lib declarations outside Saturation.lean (Boot, Hull, Runtime, Internal, StrongSat, Extrema, HMeasure, REval, StdPart): only Saturation.lean is in the sources cache. Its four cited declarations (`extend_seq`, `overspill`, `saturation_ipred`, `saturation`) exist and have the forms the README gives them.
- The printed page "p. iv" of DGL's Notation and Conventions: the definition of δ(A, I) is there (DGL line 116), but the extraction shows no page numeral on that page.
- The Springer edition of DGL and the Princeton edition of ADH: the README cites the arXiv versions, which were read; the numbering of the printed editions was not compared.
- What the Downstream consumers section says of HyperfiniteLengthCategories and its Parts II, III, V, VI, SimultaneousNearMinimizers and VerticalFluxReductionPartII: these are packages on the board (they are in its index), whose texts were not among the checkouts; that they exist was confirmed, what they cite was not.
- Elaboration: no Lean was run in this pass; the elaborated types of the 16 declarations were read, not recomputed.

## Source issues

- **Error** in GN at Theorem 8.21, printed p. 52: the source says every map from a small subset of an internal set A into an internal set B extends to an internal map A → B; it should be assumed that B is nonempty or A is empty (for A₀ empty, A nonempty, B empty no map exists, and the proof uses a point of A₀); affects a stated result.
- **Misprint** in GN at Theorem 8.11, printed p. 50: the source says the variables y₁, …, y_m range over the power-set sort; it should be y₁, …, y_n, as in the displayed formula; affects nothing.
- **Misprint** in DGL at Proposition 2.75 (proof), printed p. 21: the source says the family for a point a consists of the finite Y ⊆ X with a ∈ X; it should be a ∈ Y; affects nothing.

## For the human reviewers

- Ownership: section 0.13 states convex subrings of ordered fields here because ValuationsOfOrderedFields exists only as a board package under review, outside the merge order; when it is placed, one of the two must cite the other.
- Licence: OAI26lib (openai/math, commit 25d68c0) is recorded in `sources.toml` as Apache-2.0 with class `author-page`; the README cites it by file and declaration and copies no line. Only Saturation.lean could be opened in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "942c40ece69e7de84b75812aa961d9206e2e108e", "job": "RT-NonstandardExtensionsAndTransfer~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
