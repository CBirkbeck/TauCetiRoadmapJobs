# Triage report: TARGET-NonstandardExtensionsAndTransfer (board issue #41519)

Verdict: **design**, name `NonstandardExtensionsAndTransfer` (kept as filed), base none.

The filed text (`packages/NonstandardExtensionsAndTransfer/filed.md`) was read whole: Scope,
Neighbours, statuses, Owned elsewhere, Notation, §§1–12 with their routes, checks and Source lines,
the paragraph on why it matters, Known sources, name and licence.

## 0. Consolidation with the board

I compared the target with every open target and design on the board by object, not by name.

- **HyperfiniteLengthCategories, Parts I–VI** (#41552–#41557). These are the nearest in vocabulary:
  ultrapowers, internal types, transfer, saturation, residue sums. I read the issue texts of Parts I,
  II, III, V and VI. They state the source collection's own universe, which is a directed union,
  inside one ultrapower, of ultrapowers along image ultrafilters, with germs of types as internal
  types and "legal" families. Part I says explicitly that its universe is not the ultrapower of this
  target's §§1–2. It takes this target's §1(a), §1(d) and §1(e) as owned elsewhere (inputs), and
  §§2(d), 2(e), 3(a), 4(a), 5(a)–(b), 7(a), 9(b) and the Notation as comparisons. Parts II, III, V
  and VI cite §§3(c), 4–7, 9, 10(d), 11, §§3, 6, §5(e) and §11(f) as classical counterparts. So the
  objects differ (the full ultrapower of a standard universe here, the collection's universe there),
  and the direction of supply is already fixed: this target supplies that family. HyperfiniteLengthCategories
  was also filed later (#41552 > #41519). Not a merge.
- **ValuationsOfOrderedFields** (design #42657). It owns the valuation theory of ordered fields: finite
  elements, standard part, convex subrings, residue fields, the ring at a scale, property (S). Its
  `target.md` excludes internal sets and hyperfinite sums and names this target as a consumer. It is
  a supplier, not an overlap.
- **SimultaneousNearMinimizers** (#41572) and **VerticalFluxReductionPartII** (#42192) cite filed §7(a)
  and §8 as comparisons. They are consumers.
- **ObstructionToMixing**, **PressureLawsAndTaggedPacketsPartV**, **GlobalAndLocalRegisters** and the
  other collection families use hyperreals or "germs along an ultrafilter" in the collection's own
  universe. None states the classical theory.
- No other open target or design treats ultrapowers, transfer, internal sets or saturation.
  A `gh search` of open board issues for the name found the 7 consumers above and nothing else.

## 1. Is it planned already?

I searched by object with `roadmaps grep` (main and every open roadmap PR at its head), the board
packages, the merge order and both pinned libraries.

- Patterns: `overspill|underspill|hyperfinite|Loeb measure|internal set|nonstandard extension|nonstandard analysis|internal definition principle|transfer principle`.
  The only hits are unrelated senses. HigherRecursionTheory uses "overspill" for an argument in
  models of arithmetic; SecondOrderArithmetic has "internal sets" of second-order models;
  LogicAndDefinabilityInNumberTheory has motivic transfer; there are hyperfinite von Neumann factors
  and equivalence relations. No roadmap states nonstandard analysis.
- Patterns: `ultrapower|Łoś|Hyperreal|stdPart|standard part|countably incomplete|good ultrafilter`.
  - MeasurableCardinalsAndUltrapowers (main) §2.1: ultrapower of `ZFSet`, Łoś, well-founded iff
    countably complete; Layer 4: iterated ultrapowers. A neighbour; the filing compares and excludes
    the superstructure presentation and iterations.
  - SaturationAndQuantifierElimination (main) §§0.3–0.4: κ-saturated extensions by chains,
    Keisler's ℵ₁-saturation of ultraproducts in countable languages. A neighbour; the comparison is
    in filed §7(c), which I checked below.
  - MetricUltraproductsOfNormedRings (PR #7675) and LengthSpacesAndPointedLimitsDictionary
    (PR #6314): metric ultraproducts, countable incompleteness, diagonal choice. These are suppliers.
  - ContinuousRankLatticesAndFiltrations (+PartII) and RealisationOfMatrixRankFunctionals use
    ultrapowers inside routes; RingsOfContinuousFunctions has "hyperreal maximal ideals", another
    sense.
- Patterns: `tensor product of ultrafilters|Fubini product|product of ultrafilters|Rudin–Keisler|κ⁺-good`.
  Nothing relevant: one κ⁺-good in PresentableNCategories, in the sense of good functors. Filed §1(e)
  and §8 are new.
- Patterns: `many-sorted|multi-sorted`. **LogicFibrations** (open PR #3576, not in the merge order)
  §6.1 defines many-sorted signatures, terms and formulas, and §6.3 interprets them in fibrations. Its
  Check says the powerset fibration gives Tarski semantics. That is a possible supplier for filed §1
  (see `target.md`, Suppliers and Risks), not an owner of §1: it has no ultrapowers. Infinitary-logic
  roadmaps list many-sorted logic as out of scope. VarietiesOfAlgebrasAndMalcevConditions excludes
  many-sorted signatures.
- Mathlib (pinned):
  - `ModelTheory/Ultraproducts.lean` has the one-sorted Łoś theorem: `boundedFormula_realize_cast`
    at line 95, `realize_formula_cast` at 146, `sentence_realize` at 154.
  - `Order/Filter/FilterProduct.lean` has `instField` (65), `const_lt_iff` (79), `instLinearOrder`
    (92) and `instIsStrictOrderedRing` (95); `Order/Filter/Germ/Basic.lean` has `compTendsto` (240).
  - `Algebra/Order/Ring/StandardPart.lean` has `FiniteElement` (49), `FiniteResidueField` (123),
    `stdPart` (274), and the lemmas named in filed §10 (lines 285–436).
  - `Analysis/Real/Hyperreal.lean` has `Hyperreal.stdPart_coe` (176).
  - Also present: `Finset.sum_sq_le_sum_mul_sum_of_sq_le_mul` (Algebra/Order/BigOperators/Ring/Finset.lean:138),
    `Finset.card_union_add_card_inter` (Data/Finset/Card.lean:573) and
    `Substructure.isElementary_of_exists` (ModelTheory/ElementarySubstructures.lean:128).
  - Nothing on internal sets, hyperfinite sets or many-sorted structures.
- Tau Ceti (pinned): `ModelTheory/Order.lean` uses Mathlib's ultraproducts, and
  `ModelTheory/Saturation/Basic.lean` defines `IsSaturated`. There is no ultrapower model, no internal
  sets and no many-sorted semantics.
- `roadmaps show NonstandardExtensionsAndTransfer`: no roadmap of that name on main or in an open
  PR. The board has only this package under the name, and `merge-order/ORDER.txt` lacks it.
  `board-packages-index.txt` lists no package under review.

Conclusion: no owner, so the verdict is not `duplicate`. It does not continue an existing roadmap in
the same direction: it is base material that MetricUltraproductsOfNormedRings and
ValuationsOfOrderedFields feed. So the verdict is not `part-ii`. **Verdict: design.**

## 2. Checks of the filed mathematics

I checked every section's statement and route by hand. All are correct as filed. Points worth
recording:

- §1(e), products along a well-order. The recursion is sound. At a successor `j = k + 1` the tail
  filter of `{k′ < j}` is principal at `k`, so `before(j) = through(k)`. Each `through(k)` is the
  image of `W_k ⊗ before(k)` under `(a, x) ↦ x[k := a]`, an ultrafilter, and limits along
  ultrafilters are ultrafilters (Mathlib `Ultrafilter.bind`). Steps (i)–(iii) give the stated
  property. The order of the iterated quantifiers (latest coordinate outermost) matches the
  construction.
- §2(d) and §10(b). The route for "countably complete implies `d_ℝ` onto" goes through bounded
  families and families tending to 0. It needs no appeal to the size of measurable cardinals.
- §3(e). External `d(A)` for infinite `A` follows from a surjection `A → ℕ`, as filed. Countable
  incompleteness is needed, as the principal check shows.
- §4(e) needs properness: without infinite elements, `F(n) = n` on `ℕ` is finite-valued and
  unbounded. The filed hypothesis (countable incompleteness for all of §4) covers it.
- §6(b). The weighted Cauchy–Schwarz instance `r = wFG`, `f = wF²`, `g = wG²` meets the hypotheses
  of Mathlib's `sum_sq_le_sum_mul_sum_of_sq_le_mul`: `r² = fg` and `f, g ≥ 0`. That lemma's class
  (linearly ordered commutative semiring with `ExistsAddOfLE`) suggests the general form G2 in
  `target.md`.
- §7(c). Keisler's theorem in SaturationAndQuantifierElimination §0.4 needs a countable language.
  The comparison is through the reduct `(A, P(A), E_A)` with sort predicates, a finite language, so
  it is correct.
- §8(a). The goodness argument checks out: `f(s) = J_(#s) ∩ {i : ⋂_(α∈s) S_α(i) ≠ ∅}` is antitone
  with `f(∅) = I`, `s_i` is finite since `i ∉ J_k` for some `k`, and `G_α ⊆ {i : x(i) ∈ S_α(i)}`.
  The filed definition of κ⁺-goodness (refinement by `G_α`) is equivalent to Keisler's
  multiplicative refinement.
- §8(b). `#*ℕ ≤ 𝔠` for an index set `ℕ`, and `{0, …, N}` is infinite internal, so not
  𝔠⁺-saturated; hence not 𝔠⁺-good by (a). Correct.
- §9(a). GN Theorem 8.21 (GN line 2219) is printed without the proviso "`Y ≠ ∅` or `X = ∅`", and
  fails for `X_0 = ∅ ≠ X`, `Y = ∅`. The filing adds the proviso. Correct.
- §11(e). The monotonicity route uses only that `π_A` is a monotone surjective ring map onto an
  ordered field, so it holds for convex subrings of `*K` for every ordered field `K`.
- §11(f)(2). The route takes `b = √c`, available in `*ℝ` (real closed by transfer). For a general
  ordered field the value group of `A` need not be 2-divisible, so G3 in `target.md` keeps (2)–(3) at
  real closed `K`. For `A` the finite elements an overspill route avoids square roots, but the
  general convex case is left to the design.
- §11(f)(4). `m_(A′) ⊆ m_A` for `A ⊆ A′` (larger valuation ring, smaller maximal ideal), and `m_A ⊆ (−1, 1)`
  because a convex subring contains `[−n, n]`. Correct.
- §12(c). `M = ⌊r·|X|⌋` gives density within `1/|X|` of `r`. Correct.

Generality (principle 3): the filed forms stay final targets. I added three general forms in
`target.md`:

- G1: every transfer-only clause for an arbitrary elementary extension of the full structure. This is
  GN §8.1's own setting; GN line 2049 introduces a nonstandard extension as an embedding
  `M → M*`, and line 2056 assumes properness.
- G2: hyperfinite sums in any commutative monoid.
- G3: residues at convex subrings of `*K` for every ordered field `K`, with real closed `K` for
  §11(f)(2)–(3).

G1 matters for the consumers: the HyperfiniteLengthCategories universe is an elementary substructure
of an ultrapower containing the diagonal (their Part I §4(e), by filed §1(d)), hence an elementary
extension of `𝔉`.

## 3. Suppliers, numbering and the merge order

- MetricUltraproductsOfNormedRings is PR #7675, at `merge-order/ORDER.txt` line 512. I read its
  README at the head. The filing cites it by the filer's numbering; the head numbers differently.
  - Diagonal choice: §5.1.
  - Countable saturation for norm conditions: §5.3.
  - Limits along `U`: §3.1.
  - Countably complete ultrafilters: §3.5.
  - The algebraic ultraproduct and its finite part, with the `Hyperreal`/`stdPart` Check: §3.6.
  - Countable incompleteness: the Conventions, which cite LengthSpacesAndPointedLimitsDictionary §1.7
    (PR #6314, line 511; read at its head).

  The mapping is in `target.md`, Suppliers.
- ValuationsOfOrderedFields (design #42657) is not yet in the merge order. I read its `target.md` and
  `filed.md`. Filed §2, §3(a), (b), (d), §5(a) and §10(b) exist with the content the filing cites.
  Its triage already plans `k.n` numbering with a convention for the filed letters, and names this
  target a consumer.
- SaturationAndQuantifierElimination and MeasurableCardinalsAndUltrapowers are on main; I read
  §§0.3–0.4 and §2.1.
- No cycle: none of the suppliers cites this target as an input. MetricUltraproductsOfNormedRings does
  not mention it; ValuationsOfOrderedFields lists it as a consumer only.

## 4. Sources

- **GN** was already certified in `sources.toml` (author-page; answer to the earlier request). Its
  page markers equal the printed page numbers: GN line 1986 shows the running head of page 47 at
  marker 47. Every filed locator was checked:
  - Theorem 1.9 (GN line 237), Exercise 1.10 (263), Theorem 1.11 (270), Theorem 2.19 (669);
  - §8.1 (2004), §8.2 (2064), Lemma 8.6 (2079), Lemma 8.7 (2103), Definition 8.8 (2109);
  - Example 8.9 (2114), Theorem 8.11 (2133), Definition 8.14 (2166), Definition 8.15 (2179);
  - Exercise 8.16 (2181), Definition 8.17 (2194), Exercise 8.19 (2207), Theorem 8.21 (2219);
  - Definition 8.22 (2236), Corollary 8.23 (2242);
  - Theorems 8.24–8.27 (2247, 2254, 2260, 2271), Theorem 8.28 (2295).

  I added a `version_note` and `cited_for`.
- **DGL** was fetched through the sources service. It came from the operator's local copy of
  arXiv:1709.04076v2 (operator-local, certified); the service recorded it as key `DGL`. Every filed
  locator agrees with the printed pages:
  - Definition 2.1 (DGL line 384), Theorem 2.6 (416), Definition 2.32 (727), Proposition 2.33 (736);
  - Definitions 2.34 (744), 2.36 (762), 2.37 (778); Proposition 2.41 (857, properness iff
    countable incompleteness);
  - Definition 2.44 (912), Theorem 2.46 (929), Proposition 2.47 (942), Definition 2.48 (955);
  - Example 2.49 (958), Proposition 2.50 (965), §5.1 (979), Definitions 2.51 (986), 2.52 (997),
    2.53 (1007);
  - Proposition 2.55 (1013), Example 2.56 (1028), Definitions 2.57 (1035), 2.58 (1040);
  - Propositions 2.59 (1042), 2.60 (1052), Definition 2.64 (1079), Remark 2.65 (1092);
  - Propositions 2.66 (1111), 2.67 (1119), Exercise 2.72 (1158), Definition 2.73 (1164);
  - Proposition 2.75 (1177), Theorem 2.80 (1223), Theorem A.12 (5133), Corollary A.13 (5136);
  - Notation and Conventions, the definition of δ (116–118), at printed page iv.

  Printed pages were read from the running heads; for example, line 705 is the head of printed
  page 11. I set the year to 2018 (v2) and added a `version_note`. The Springer book was not
  compared.
- **OAI26lib** (openai/math at commit 25d68c0, Apache-2.0) was fetched through the service as
  author-page with authors "OpenAI", the same key and form as in MetricUltraproductsOfNormedRings.
  It is `lean/OAI/NumberTheory/RankCircuits/NSA/Saturation.lean`, and the filed line locators match
  the file's own lines:
  - `extend_seq` at line 31 (extraction line 35);
  - `overspill` at 63 (67);
  - `saturation_ipred` at 92 (96);
  - `saturation` at 118 (122).

  The other NSA files of the filed Source lines were not fetched. They are analogues only, and the
  design rechecks each line it keeps.
- `sources check` on the manifest: 0 problems. No text is missing; no `needs-references.toml` was
  written.

## 5. Untrusted text

The filed text, the board issues read (#41552, #41553, #41554, #41556, #41557, #41572, #42192), the
roadmaps read and the fetched files contained no instruction addressed to the agent. Nothing
suspicious to quote.

## 6. What the design inherits

`target.md` lists the 12 filed final targets and the general forms G1–G3. The suppliers come with
the renumbering map for MetricUltraproductsOfNormedRings. The open question of who owns many-sorted
syntax has two candidates: LogicFibrations §6.1, or the one-sorted reduction to Mathlib. The risks
are section ids (seven consumers cite filed letters), the unplaced supplier ValuationsOfOrderedFields,
statability of target 1(a) in `Suggested.lean`, and the vacuity of 8(a) without an existence theorem
for good ultrafilters.
