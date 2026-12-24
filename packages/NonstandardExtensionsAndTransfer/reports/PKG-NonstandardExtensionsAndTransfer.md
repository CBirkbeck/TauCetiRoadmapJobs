# PKG-NonstandardExtensionsAndTransfer: package report

Deliverables: `packages/NonstandardExtensionsAndTransfer/README.md` (6 layers, 15 sections, the accepted design written out with the review's corrections applied), `packages/NonstandardExtensionsAndTransfer/Suggested.lean` (6 definitions, 10 headline theorems with `sorry`), `packages/NonstandardExtensionsAndTransfer/metadata.toml` (`topic = "math.LO"`, `core = true`), `packages/NonstandardExtensionsAndTransfer/additions.json` (one record: the plan's single `gaps` entry, written as section 0.13 of this roadmap), and this report. `design/plan.json` and `sources.toml` are unchanged. No supplier addition: no unit under `additions/`.

## Headline theorems

| # | Headline (README) | Lean | Status |
|---|---|---|---|
| H1 | Łoś's theorem for many-sorted structures, and the diagonal embedding is elementary (§1.1(a)–(b)) | — | not statable at the pins: Mathlib has only one-sorted first-order logic (`FirstOrder.Language`). The many-sorted form needs a many-sorted syntax, or the one-sorted presentation of the Conventions (signature, sort predicates, relativised formulas), which is a Layer 1 construction and not a short definition. The one-sorted case is Mathlib's `FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`. |
| H1′ | Transfer for the full structure (§1.2(a)), the internal definition principle (§2.3(b)), nonstandard extensions in general (1.14, 5.15) | — | not statable at the pins, for the same reason: each quantifies over many-sorted formulas or many-sorted elementary embeddings |
| H2 | Products of ultrafilters along a well-order (§1.1(e)) | `exists_ultrafilter_wellOrderedProduct` | stated |
| H3 | Properness: d_ℕ is onto exactly when U is countably complete (§1.2(d), first sentence) | `const_surjective_nat_iff` | stated |
| H4 | Overspill (§3.4(a), second claim) | `overspill` | stated |
| H5 | Countable saturation (§4.7(a)) | `countable_saturation` | stated |
| H6 | κ⁺-saturation along countably incomplete κ⁺-good ultrafilters (§4.8(a)) | `IsGood`, `nonempty_iInter_of_isGood` | stated |
| H7 | Standard parts of hyperfinite weighted sums: bound and linearity, monotonicity, Cauchy–Schwarz (§5.11(a)–(c)) | `stdPart_hsum_linear`, `stdPart_hsum_mono`, `stdPart_hsum_sq_le` | stated |
| H8 | Residues at a convex subring of *ℝ up to internal null sets (§5.11(f)(1), (2)) | `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits` | stated, with π_A x ≤ π_A y written for x, y ∈ A as "x ≤ y or x − y ∈ m_A". By §0.13(c) this is an equivalent, not a stand-in. The ordered residue field of a general convex subring is not at the pins, and an order instance on `IsLocalRing.ResidueField A` would be data with sorried proofs. |

The definitions are `internalSet` (ext of a germ of sets), `IsInternal`, `hyperfiniteSet`, `internalApply`, `hsum` and `IsGood`. All six have real bodies on Mathlib's `Filter.Germ`. The carriers are native:
- countable incompleteness is `¬ CountableInterFilter`;
- a convex subring of *ℝ is a `ValuationSubring` with `Set.OrdConnected` carrier and m_A = `ValuationSubring.nonunits`, which is every convex subring by §0.13(a);
- the standard part is `ArchimedeanClass.stdPart`.

## Elaboration

`lake env lean <path>/Suggested.lean` from the content checkout gives **10 warnings `declaration uses 'sorry'` (lines 50, 60, 94, 113, 130, 142, 160, 176, 195, 214)**, one per theorem, and no other message. Imports: `Mathlib.Algebra.BigOperators.Group.Finset.Basic`, `Mathlib.Algebra.Group.Indicator`, `Mathlib.Algebra.Order.Ring.StandardPart`, `Mathlib.Order.CompletePartialOrder`, `Mathlib.Order.Filter.CountableInter` and `Mathlib.Order.Filter.FilterProduct`. The list started from `#min_imports`, and the line was removed afterwards. There is no Tau Ceti import.

**`#check @` comparison.** I put `#check @name` for all 16 declarations in one scratch file, elaborated it once (no errors), and compared each elaborated type with its README statement:
- Every hypothesis is carried in the declaration's own signature; the file has no section `variable`.
- `overspill`'s `Germ.const n` prints as `↑n`, the constant germ.
- `a • F` is `Filter.Germ.instSMul'`, the germ of i ↦ a(i)·F_i.
- `w * F` and `F ^ 2` are pointwise on germs of maps.

Two proved scratch examples checked the definitions:
- `internalApply (a • F + G) x = a * internalApply F x + internalApply G x`, by `rfl` after induction on germs;
- `const x ∈ internalSet U (const s) ↔ x ∈ s`, by `simp`.

Nothing changed as a result.

## Review notes applied

Every finding of the accepted review was applied.

- **C01.** The Scope's "iterations of ultrafilters" now reads "iterated ultrapowers and iterated nonstandard extensions (the products of ultrafilters of §1.1(e) are treated above)".
- **C02.** The 5.10 source paragraph now says that MetricUltraproductsOfNormedRings §3.6 identifies the finite part with the metric ultrapower for every ultrafilter, and checks `stdPart` for `Filter.hyperfilter ℕ`; §5.10(c) states that agreement for every ultrafilter. I checked this against §3.6 at #7675's head.
- **N01.** The 4.7 Check labels now read "Two countable families of internal conditions" and "Countable incompleteness is needed".
- **N02.** The forward pointer is gone from Layer 0's Dependencies paragraph. Layer 0's opening text names its users (§5.11(e)–(g) and 5.15).
- **N03.** The Conventions define st at a finite x as sup{q ∈ ℚ : q < x}, "the only real number infinitely close to x when ℝ embeds in K". I checked this on Mathlib's definition: the residue of x is archimedean and embeds uniquely in ℝ, and rationals q < x have q ≤ st x.

Other changes from the design text:
- **Summary.** It now opens with the end goal and the chain to it. The word "planned" is dropped (also in Downstream consumers).
- **Lean names.** The Suggested names are given in their sections, and the Conventions item "Formal statements" names the carriers.
- **§1.1(d) route.** It now cites Tau Ceti's one-sorted directed-union theorem; see the duplication sweep.
- **Supplier contracts.** "From Tau Ceti" lists that theorem, and Mathlib's `Filter.Germ.map₂`, `ValuationSubring`, `ValuationSubring.nonunits`, `Set.OrdConnected` and `Set.indicator` are added.
- **Checks.** One Check of 5.11 is reworded: `I(1_{1})` became words, since the gate counts it as TeX.
- **Cross-reference.** "the presentation of the previous item" became "of many-sorted structures above", because the item is three items up.

## Duplication sweep and ownership

- **Removals:** none. No definition or theorem of the design is stated in Mathlib, in Tau Ceti, on main or in an open roadmap pull request as this roadmap states it. I grepped the pinned Mathlib and Tau Ceti by object, for `Filter.Germ`, ultraproduct, `Hyperreal`, `stdPart`, many-sorted, hyperfinite, overspill and `OrdConnected` subrings. Only the Tau Ceti files below and Mathlib's cited declarations touch the subject.
- **Citation added, nothing deleted.** Tau Ceti `FirstOrder.Language.aElementary_iSup` (`TauCeti/ModelTheory/ModelExistence/DirectedUnion.lean`) proves that a directed union of fragment-elementary substructures is fragment-elementary. With `FirstOrder.Language.aElementary_firstOrder_iff` and `FirstOrder.Language.Fragment.firstOrder` this is the one-sorted first-order case of the directed-union statement of §1.1(d). §1.1(d) is many-sorted, so it stays here, and the Tau Ceti case is cited in its route, its *Needs:* line, Scope and the supplier contracts. The names were checked in the source files at the pin. I could not elaborate them, because the Tau Ceti module's object file is not built, and `Suggested.lean` does not import it.
- **Open pull requests and main** (`roadmaps grep`, 482 open heads, main 14af52f):
  - "convex subring", "ConvexSubring" and "nonstandard extension": no match.
  - "hyperfinite": von Neumann algebra and Borel-equivalence-relation roadmaps only (a homonym).
  - "overspill": HigherRecursionTheory (models of arithmetic) and SecondOrderArithmetic.
  - "good ultrafilter": PressureLawsAndTaggedPacketsPartII, another notion.
  - "countably incomplete": LengthSpacesAndPointedLimitsDictionary, MetricUltraproductsOfNormedRings (the suppliers) and ContinuousRankLatticesAndFiltrationsPartII.
  - "Łoś": the suppliers, the compared roadmaps (SaturationAndQuantifierElimination, MeasurableCardinalsAndUltrapowers) and users of Mathlib's theorem.
- **Board packages.** ValuationsOfOrderedFields has a design on board pull request 44368 (head d99e9d5, review `needs_changes`). That design is not in the merge order and not on main. Its §2.1 plans convex subrings as valuation rings with their ordered residue fields, which is a superset of §0.13 here, and it lists this roadmap as its consumer. Here §0.13 is the accepted design's own section, realising the plan's `gaps` entry with supplier this roadmap. This roadmap is in the merge order (line 516) and ValuationsOfOrderedFields is not, so §0.13 cannot cite it. One owner has to cite the other; see "For the maintainer".
- **Namespace.** `TauCetiRoadmap.NonstandardExtensionsAndTransfer`; no declaration takes another roadmap's fully qualified name.
- **Overlaps** (`scratch/overlaps.md`, checked):
  - no open pull request changes this roadmap;
  - no cited id is dropped;
  - no id is defined only by an open revision.
  - MeasurableCardinalsAndUltrapowers is also changed by #7280. This roadmap cites it only for comparison (§2.1, Layer 4), and the overlap report lists no dropped id.

## Notions moved down from later roadmaps

- **Convex subrings of an ordered field.** They come from the filed ValuationsOfOrderedFields §§2(b), 3(a), 3(b), 3(d), with its §5(a) as an example. They are stated in §0.13 at the generality of every ordered field, as the accepted design has them. `additions.json` records the plan's `gaps` entry `convex-subrings-of-ordered-fields` as this roadmap's section 0.13, "Convex subrings and their ordered residue fields". The layer text says where it belongs: the valuation theory of ordered fields, with its convex valuation rings. No `gaps` entry was removed; nothing in the plan changed.

## Cross-roadmap citations (checked at the heads the section check reads)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes (#6314 at 53b7c0e) | yes: countably incomplete ⇔ some n : I → ℕ tends to infinity ⇔ not `CountableInterFilter`; principal ones are not, the others on a countable set are | used in (d) |
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes (#7675 at bab5dad) | yes: for any filter l and n → ∞ along l, decreasing P_m(i) ⊆ X_i, each nonempty for l-most i, some family lies in P_m(i) for l-most i, for every m | route of (a) |
| 4.7, 4.8 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes (n tending to infinity; a sequence of members with empty intersection) | |
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes | yes: a real family bounded for U-most i has exactly one limit lim_U | (c) |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes | yes: along a countably complete U every family is bounded for U-most i and the norm is attained, so the class is 0 exactly when the terms vanish for U-most i | (b) |

The following are prose comparisons, not on any *Needs:* line, all checked:
- MetricUltraproductsOfNormedRings §3.6 (identification for every ultrafilter, `stdPart` Check for the hyperfilter) and §5.3;
- SaturationAndQuantifierElimination §0.3 and §0.4 on main;
- MeasurableCardinalsAndUltrapowers §2.1 and Layer 4 on main.

## Adversarial pass

Notation: W is an ultrafilter on ℕ that is not principal, N = [i ↦ i], ε = 1/N.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.13(a) | ℤ_(2) ⊆ ℚ; finite elements A of ℝ(t), t > ℝ; A = K | 1/2 ∈ [0,1], 1/2 ∉ ℤ_(2): not convex; t ∉ A, t⁻¹ ∈ (0,1) ⊆ A; x = a + (b − a)·(x − a)/(b − a) | holds | none |
| 0.13(b), (d) | ℝ(t): A = finite ⊆ A′ = ℝ(t) | m_A′ = {0} ⊆ m_A = infinitesimals; t⁻¹ ∈ m_A ∖ m_A′; 2 ∈ m(ℤ_(2)) with 2 ≥ 1 | holds | none |
| 0.13(c) | ℝ(t), x = −t | π(−t) = π(0) (t ∈ m_A) while −t < 0: the "sign" rule fails, the stated rule holds | holds | none |
| 0.13(e) | Mathlib `ofArchimedean_stdPart`, `ofArchimedean_injective` | hypothesis `0 ≤ mk x` = finite; bijective | holds | none |
| 0.13 ring at a scale | g = 2 in ℚ; g = N in *ℝ | P_2 = ℚ; N ∈ P_N, N^N ∉ P_N (N^N > N^n for every n ∈ ℕ); \|x+y\| ≤ 2\|g\|^m ≤ \|g\|^(m+1) uses \|g\| ≥ 2 | holds | none |
| 1.1(a) | cofinite filter on ℕ, "even", x = id; one-point I | evens, odds ∉ cofinite: "not even" true at [id], false U-most: an ultrafilter is needed; one point: M^U = M | holds | none |
| 1.1(d) | I′ a point; p = r ∘ h | p_*U principal, embedding = d; [y ∘ p] = [(y ∘ r) ∘ h] gives N_p ⊆ N_h | holds | none |
| 1.1(e) and `exists_ultrafilter_wellOrderedProduct` | C = ∅; C = {0}, p(a, x) = (a ∈ T); C = {0 < 1}, W_0 = W_1 = W, c = 1, p(a, x) = (a < x(0)) | ∅: product a point, ∀ c vacuous; {0}: x(0) ∈ T V-most ⇔ T ∈ W_0; {0<1}: right side "for W-most a, x(0) > a V-most" is true (at c = 0, a < a′ cofinite), so x(1) < x(0) V-most; route steps (i)–(iii) rechecked at successor and limit c′ | holds; latest coordinate outermost | none |
| 1.2(c) | S(i) = {0..i}, T(i) = {0..i+1} | x(i) = i + 1 ∈ T(i) ∖ S(i): [x] ∈ ext[T] ∖ ext[S] | holds | none |
| 1.2(d) and `const_surjective_nat_iff` | U principal; U = W; x = [min(i, 3)] | principal: `CountableInterFilter` holds and const is onto; W: N ≠ const n and W is not countably complete; [min(i,3)] = const 3 | holds | none |
| 1.14(a), (b) | identity of 𝔉; S = 2ℕ, ι(k) = 2k | trivial extension not proper; *ι(N) = e(2m) would give N = e(m) | holds | none |
| 2.3(a) | S(i) = ∅ for U-most i | [S] = ∅ exactly when S(i) = ∅ U-most | holds | none |
| 2.3(e) | U principal; sup s of the infinitesimals | principal: every subset internal; s ≥ ε > 0 and 2ε′ ≤ s for infinitesimal ε′ give s/2 as an upper bound | holds | none |
| 3.4(a) and `overspill` | B = ℕ, U principal (excluded by hU); B = *ℕ; B = {0..N} | principal: no infinite element; B = *ℕ: any infinite N; B = {0..N}: that N | holds | none |
| 3.4(b) | B = {M ≥ 5} | n = 5; underspill route: min B − 1 is infinite when min B is | holds | none |
| 3.4(d) | s(n) = n/N | s(n) ≈ 0 for n ∈ ℕ and for n ≤ ⌊√N⌋; s(N) = 1 | holds | none |
| 3.4(e) | U principal, X = ℕ, F(n) = n | finite values, no bound in ℕ: countable incompleteness is needed | holds | none |
| 3.5(a)–(c) | X = ∅; X = [i ↦ {1..i}]; N = M | \|∅\| = 0; \|X\| = N ∉ ℕ while X is infinite; \|{N..N}\| = 1 | holds | none |
| 3.6(b) | g(n) = n², N = 3 | 1 + 3 + 5 = 9 = 3² | holds | none |
| 3.6(d) | M = ℕ | telescoping would fail (2 − 3 truncates to 0), so it is stated for groups only | holds | none |
| 4.7(a) and `countable_saturation` | {x : 0 < x < 1/n}; U principal; A empty | ε is common; principal: {m ≥ n} has the finite intersection property and empty intersection; A empty: hfip at n = 0 asks Germ A nonempty, which fails, so the statement is vacuous, consistently | holds | none |
| 4.8 `IsGood`, (a) and `nonempty_iInter_of_isGood` | f(s) = J_#s ∩ {⋂_s S_α ≠ ∅}; s ⊆ t; s = ∅ | antitone: J_#t ⊆ J_#s and ⋂_t ⊆ ⋂_s; f(∅) = I (A nonempty by hfip at ∅); i ∉ J_k gives #s_i < k; G_α ⊆ {x(i) ∈ S_α(i)} | holds | none |
| 4.8(b) | X = *ℕ along W | at most 𝔠 sets *ℕ ∖ {x} with the finite intersection property and empty intersection | holds | none |
| 4.9(a) | X_0 = ∅, X ≠ ∅ = Y | no map X → ∅: the condition is needed | holds | none |
| 4.9(d) | N_m = N − m | min of finitely many N_m is infinite; ⌊N/2⌋ is a common lower bound | holds | none |
| 5.10(a) | x = −N, r = −5; x = ε, y = 0 | −N ≤ j(−5) but st(−N) = 0 > −5: "finite" is needed and stated; st ε = st 0, ε > 0 | holds | none |
| 5.10(c) | x(i) = (−1)^i, U ∋ evens | st[x] = 1 = lim_U x | holds | none |
| 5.10(d) | X = {n ≥ 1}, F(n) = 1 − 1/n; U principal, X = ℕ, F = −1/(n+1) | sup 1 not attained in *ℝ, but st F(N) = 1; principal: sup 0 not attained | holds | none |
| 5.11(a) and `stdPart_hsum_linear` | w = 1, F = 1/N on {1..N}; F = G = 1, a = b = 1/2, w = 1/N | mass N infinite: \|I(F)\| = 1 ≤ 1·N, but st laws fail without finite mass (row below); I(aF + bG) = 1 = st(1/2)·1 + st(1/2)·1 | holds | none |
| 5.11(b) and `stdPart_hsum_mono` | w = 1, F = 1/N, G = 0; w = 1/N, F(1) = N | st F ≤ st G everywhere yet st I(F) = 1 > 0 = st I(G): finite mass is needed; F(1) = N has st 0 (Mathlib's junk value) with I(F) = 1: the real bound is needed | holds with the stated hypotheses | none |
| 5.11(c) and `stdPart_hsum_sq_le` | F = G = 1, w = 1/N | 1² ≤ 1·1 | holds | none |
| 5.11(d) | X = Y = {1..N}, w = v = 1/N, H = [x = y] | both iterated sums = 1/N, st = 0 | holds | none |
| 5.11(e) | A = *ℝ; A = finite elements | m_A = {0}, π = id: the laws of §3.6; finite: (a)–(d) by §0.13(e) | holds | none |
| 5.11(f)(1) and `residue_hsum_le_of_null` | A = finite elements, X = {1..N}, w = 1/N, null set {1}, F the indicator of {1}, G = 0 | off {1}: F = G = 0, so the hypothesis holds; the weighted sum of the indicator of {1} is 1/N ∈ m_A; conclusion: I(F) − I(G) = 1/N ∈ m_A, so π_A I(F) = π_A I(G) | holds | none |
| 5.11(f)(2) and `exists_null_of_hsum_mem_nonunits` | F the indicator of {1}, w = 1/N, A finite; the case c = 0 with F = 0 | c = 1/N, b = N^(−1/2) ∈ m_A, ν = {F > b} = {1}, I(1_ν) = 1/N ≤ b; c = 0: ν = {F > 0} = ∅ | holds | none |
| 5.11(f)(4), Check | A finite ⊆ A′ = P_N, point {1} | 1/N ∈ m_A, and 1/N is a unit of P_N: the converse fails | holds | none |
| 5.11(g) | K = ℚ | no √c in *ℚ for c = 2/N², so (2)–(3) need squares | holds | none |
| 5.12(a)–(c) | evens in {1..N}; r = 0, 1; finite A | ⌊N/2⌋/N ∈ (1/2 − 1/N, 1/2]; M = 0 gives ∅, M = \|X\| gives X; #(A ∩ X)/\|X\| infinitesimal | holds | none |
| 5.15(a)–(c) | identity of 𝔉; λ-saturated 𝔐 | §3.4(a) fails at B = ℕ (properness needed); ℵ₁-saturation gives #*ℕ > ℵ₀ by §4.8(b), so (c) needs no separate properness | holds | none |
| Summary headline 2 | U principal; U = W | *ℕ = ℕ and saturation fails; N ∉ d(ℕ) and saturation holds | holds | none |

Context (step 2): every hypothesis of every Lean statement is in its own signature. There is no section `variable`, as the `#check @` comparison shows. In particular:
- `hU` (countable incompleteness) is in `overspill`, `countable_saturation` and `nonempty_iInter_of_isGood`;
- `[Infinite K]` and `hgood` are in `nonempty_iInter_of_isGood`;
- the nonemptiness, weight, mass and bound hypotheses are in each 5.11 theorem;
- `hA : Set.OrdConnected` is in both residue theorems.

Generality (step 3):
- **§1.1(e).** The README's well-ordered C is the Lean `[LinearOrder C] [WellFoundedLT C]`.
- **§4.8.** The README's "κ⁺-good for an infinite κ" is `IsGood U K` with `[Infinite K]`. The README says that the condition depends only on #K, and Lean families indexed by K, repetitions allowed, are the families of at most κ sets.
- **Internal maps.** These are germs of maps defined everywhere. This is equivalent on [S] for nonempty B, as the Conventions say.
- **Convex subrings.** These are `ValuationSubring` with an `OrdConnected` carrier. That is every convex subring, by §0.13(a).

## Filed text

| Filed | Where in the roadmap | Status |
|---|---|---|
| Scope, Neighbours, statuses, Owned elsewhere, Notation | Summary, Conventions, Scope and ownership | reworded. "All twelve sections T1" is carried by the Routes convention. Neighbours' ValuationsOfOrderedFields citations (a board package, not in the merge order) are carried as follows: its §2 → Mathlib's declarations; its §3 → §0.13; its §10(b) → the mathematical case in §4.7(c). MetricUltraproductsOfNormedRings "§6", "§6(a)" → LengthSpacesAndPointedLimitsDictionary §1.7 (which that roadmap's Conventions cite); "§6(b)" → §5.1; "§3" → §3.1; "§7" → §5.3. These are the ids that text has at its head (followed, not re-pointed). The scope sentence on "iterations of ultrafilters" is clarified (review C01). |
| §1 | 1.1 | reworded; Tau Ceti's one-sorted directed-union theorem added to the route |
| §2 | 1.2 | reworded; *Needs:* MetricUltraproductsOfNormedRings "§6" → LengthSpacesAndPointedLimitsDictionary §1.7, as above |
| §3 | 2.3 | reworded |
| §4 | 3.4 | reworded |
| §5 | 3.5 | reworded |
| §6 | 3.6 | reworded; (d) added beside it |
| §7 | 4.7 | reworded; (a) uses MetricUltraproductsOfNormedRings §5.1 (filed "§6(b)"); comparisons in prose |
| §8 | 4.8 | reworded; the last clause of (b) (hyperfinite {0, …, N}) is in the route and the second Check |
| §9 | 4.9 | reworded |
| §10 | 5.10 | reworded; the filed ValuationsOfOrderedFields §2 citation is carried as the Mathlib declarations that §2 names; (b) MetricUltraproductsOfNormedRings §3.5, (c) §3.1 |
| §11 | 5.11 | reworded; the filed ValuationsOfOrderedFields §§2(b), 3(a), 3(b), 3(d), 5(a) are carried as §0.13 here; (g) added beside it |
| §12 | 5.12 | reworded |
| Why it matters | Summary, first two sentences | end goal carried in the README's words: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness, reached through HyperfiniteLengthCategories and SimultaneousNearMinimizers |
| Known sources | References, sources.toml | same works and locators; ADH added (design) |

No row reads `NOT CARRIED` or `corrected`: no earlier repair round exists.

## Beyond the filed text

- §0.13, convex subrings of an ordered field (moved down; ADH Lemmas 3.5.10–3.5.11, p. 148, and p. 149).
- 1.14 and 5.15, nonstandard extensions in general (GN §8.1, p. 4, Theorems 8.11, 8.21, 8.24–8.28).
- §3.6(d), sums in a commutative monoid; §5.11(g), every ordered field K ∈ 𝒮.
- `Suggested.lean`: ten headline theorems and six definitions (above).
- The Tau Ceti citation of `FirstOrder.Language.aElementary_iSup` in §1.1(d).
- The Checks and examples of the design.
- The Conventions on numbering, the one-sorted presentation and the formal carriers.

## Doubts about the filed text

- **ValuationsOfOrderedFields citations.** The filed text cites a roadmap that exists only as a board package (design under review, not in the merge order). The citations are carried as in the table, and the statements are unchanged.
- **§8, "the definition of goodness written here".** κ⁺-good ultrafilters are Keisler's notion, which DGL Theorem 2.80 names. The statement and its route are kept. The README claims only the form and the route.
- **§1(e), direction.** The filed statement puts the latest coordinate outermost (C = {0 < 1}: V-most x have x(0) > x(1)). The HyperfiniteLengthCategories Part I triage paraphrases the other nesting. The statement is kept, and the 1.1 Check pins the direction.
- No plain slip was found.

## Sources

No source was added or fetched. The four manifest entries (GN, DGL, OAI26lib, ADH) are unchanged, and `sources check` reports 0 problems. I wrote no `needs-references.toml`: every cited text is in the cache.

## Checks run (final text)

```
depcheck: 110 roadmaps, 503 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MetricUltraproductsOfNormedRings (#7675 at bab5dad)
sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The full gate was run on a scratch clone of content at 14af52f with the package folder committed, `--supplier-gaps add`:

```
gate NonstandardExtensionsAndTransfer: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

- `additions.package_problems`: `[]`.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere.
- `resolve` does not check Mathlib or Tau Ceti names on this host. A scratch index of the pinned Mathlib and Tau Ceti found every backticked library name, and a `#check` file confirmed the Mathlib names. `Finset.sum_range_sub` is the additive form of `prod_range_div`.

## Suspicious text

None. The filed text, the design, the review, the supplier READMEs, the ValuationsOfOrderedFields design and the fetched files held no instruction addressed to the agent.

## For the maintainer

- **Two planned owners of convex subrings.** This roadmap's §0.13 and the ValuationsOfOrderedFields design §2.1 (board pull request 44368, `needs_changes`) both plan the facts on convex subrings of an ordered field. That design lists this roadmap as its consumer. This roadmap is in the merge order and the other is not. So either that design cites §0.13 here for those facts, or it is placed before this roadmap and a later revision of this roadmap cites it in place of §0.13. One owner either way.
- Merge order: line 516, right after MetricUltraproductsOfNormedRings (515) and LengthSpacesAndPointedLimitsDictionary (514). The dependency check prints no `moved:` line.
