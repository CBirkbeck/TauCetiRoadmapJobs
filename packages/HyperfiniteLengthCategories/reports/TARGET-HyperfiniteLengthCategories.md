# Triage report: TARGET-HyperfiniteLengthCategories (board issue #41552)

**Verdict: `design`.** HyperfiniteLengthCategories becomes a new roadmap, Part I of its six-part
family. Its supplier is NonstandardExtensionsAndTransfer §1(a), §1(d), §1(e) (board design #42755).
It has one general form beside the filed sections: G1, the bounded universe of any stage system.
It has six binding corrections, C1–C6. The deliverable is `packages/HyperfiniteLengthCategories/target.md`.

## Searches

Each search was by mathematical object as well as by name.

- **Roadmaps on main and at the heads of the open roadmap pull requests**, with `roadmaps grep -i`.
  - No match for `HyperfiniteLengthCategories`, "bounded ultrapower", "internal type", "legal
    famil" or "image ultrafilter".
  - "hyperfinite" matched only `TauCetiRoadmap/VonNeumannAlgebras/README.md` (hyperfinite von
    Neumann algebras and measured relations, another sense).
  - "overspill" matched only HigherRecursionTheory (an overspill argument in computability, about
    Nadel bounds).
  - "countable saturation" matched MetricUltraproductsOfNormedRings (countable saturation for norm
    conditions, NET's supplier) and DerivedDeRhamCohomology (another sense).
  - "Filter.Germ" and "Łoś" matched main and a few open pull requests: MetricUltraproductsOfNormedRings,
    ContinuousRankLatticesAndFiltrations, AdelicAlgebraicGroups, ProfiniteProPGroups and others.
    Each use is Mathlib's germs or Mathlib's one-sorted Łoś in an unrelated setting. None builds
    internal types, transfer or legality.
  - "testable" and "nonstandard" matches were unrelated (testing in other senses, "nonstandard" as
    an adjective).
  - The roadmap folders on main with related names are MeasurableCardinalsAndUltrapowers (the
    ultrapower of `ZFSet`, a comparison for NET) and SaturationAndQuantifierElimination (κ-saturated
    elementary extensions). Neither concerns germs of types, stages or legality.
- **Open roadmap pull requests**: the 82 names in the job's list. None is a nonstandard-analysis
  roadmap except MetricUltraproductsOfNormedRings (metric ultraproducts of normed rings). The
  top-level TateShafarevichFiniteness, RankAndOrderOfVanishing and ZerosOfEllipticLFunctions do not
  cite this roadmap.
- **Board packages**: `ls packages`, then grep of every `packages/*/*.md` for
  `HyperfiniteLengthCategories`, and the packages index (which lists no package under review).
  - **NonstandardExtensionsAndTransfer** (`packages/NonstandardExtensionsAndTransfer/target.md`, read
    in full): ultrapowers along an arbitrary ultrafilter, the full structure of a standard universe,
    internal sets, overspill, hyperfinite sums, saturation and standard parts. Its Scope places the
    collection's universe outside its scope ("HyperfiniteLengthCategories Part I and its later
    parts, consumers of this roadmap"), and its Consumers name this target.
  - **PressureLawsAndTaggedPacketsPartV** (design #42579): its "germ stage" is a stage of a
    different calculus. Its triage says outright that its stage is not a stage of this part.
    PressureLawsAndTaggedPacketsPartVI says the same.
  - **ValuationsOfOrderedFields** (#42657): it supplies HyperfiniteLengthCategoriesPartII, not this
    part.
  - Every other package that names the family (ActivationOfProjectedProductsPartIII,
    ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPacketsPartIII/IX,
    ResolutionInPositiveCharacteristicPartIII/IV/VI/VII) lists it as a neighbour with other
    objects.
- **Pinned Mathlib**:
  - `ModelTheory/Ultraproducts.lean` is one-sorted Łoś only (`boundedFormula_realize_cast`,
    `realize_formula_cast`, `sentence_realize`). There are no image ultrafilters, directed unions or
    products along a well-order.
  - `Order/Filter/Germ/Basic.lean` has germs, but no germs of bounded support and no internal
    types.
  - Checked present at the pin: `Ultrafilter.of` and `of_le` (`Ultrafilter/Defs.lean` 305, 308),
    `Ultrafilter.map` (175), `Ultrafilter.bind` (267), `Germ.coe_eq` (184), `Germ.map` (190),
    `Germ.map₂` (207), `Germ.const_inj` (274), `Small` and `Shrink` (`Logic/Small/Defs.lean` 39, 51),
    `small_of_surjective` (`Logic/Small/Basic.lean` 36), `Cardinal.lt_cof_ord_power` and
    `Ordinal.cof_toType` (`SetTheory/Cardinal/Cofinality/Ordinal.lean` 420, 58), `Nat.findGreatest`,
    `le_findGreatest` and `findGreatest_spec` (`Data/Nat/Find.lean` 165, 220, 210), and
    `Filter.atTop_neBot`.
- **Pinned Tau Ceti**: grep for `Filter.Germ`, `Hyperreal`, `hyperfinite`, `ultrapower`,
  `Ultraproduct` and `Łoś`. No matches except unrelated stalk "germs" in `CategoryTheory/Sites`.
  `ModelTheory/Saturation` has only `Basic.lean`, with no ultrapowers.
- **Merge order** (`merge-order/ORDER.txt`): MetricUltraproductsOfNormedRings is line 512.
  NonstandardExtensionsAndTransfer and ValuationsOfOrderedFields are not yet listed.
- **Board issues (read-only, as data)**: `gh search issues` and `gh issue view --json body` on the
  open targets that mention the family. These gave the consumer list and the sections each cites.
  SimultaneousNearMinimizers (#41572) cites "HyperfiniteLengthCategories (Part I) §§1, 3–8, 13(b)
  and, for comparison, 13(e)".

## Consolidation and verdict

- **Not a merge.** The only open design with related mathematics is NonstandardExtensionsAndTransfer.
  It plans the general ultrapower; this target plans a different object, a universe of germs of
  types of bounded support inside one ultrapower, with its own transfer calculus and legality. The
  overlap is exactly NET §1(a), (d), (e), which this target imports and does not plan (C2, C3).
  NET's triage excludes this universe and names it as a consumer. Parts II–VI of the family are
  separate targets that build on this one. None of them plans the universe.
- **Not a duplicate.** No roadmap, pull request, package or library declaration owns stages,
  germs of bounded support, internal types as germs of types, the transfer calculus, legal
  families over testable types, or saturation in this universe.
- **Not a Part II.** No existing roadmap goes in this direction: NET is general ultrapower theory,
  not this universe. The target is the base of its own family.
- **Name.** `HyperfiniteLengthCategories` is used by no roadmap on main, no open pull request and no
  other package. About thirty board targets already cite it by that name, so the name is kept.

## Generality (G1)

The §§4–13 routes use only these properties of the collection's model:

- the factoring preorder on stages;
- nonemptiness and directedness (§3(e) for two stages);
- countable directedness (§3(e) for sequences), only in §13(a) and §13(e);
- an element `H` of `ℕˢ` bounding testable types, infinite only for §13(c) and §13(e).

The filing's constants (57/100000, 510000001), the alphabet hierarchy, capture and fresh
coordinates enter none of these routes. So G1 states §§4–13 for any stage system. The collection's
system is an instance, and the one-stage system recovers the full ultrapower along any countably
incomplete ultrafilter.

G1 also resolves a statability problem (C6). In the Lean, the world ultrafilter is built from
`Classical.choice (Source.exists Requests)` (`NSA/Hull.lean`, `source`). The `Small (Fiber A)`
instance behind `Shrink` (`NSA/Boot.lean`) uses `exists_pay`, hence `Stage.joint`, hence §3(e). In
`Suggested.lean` these would rest on sorried proofs unless directedness is a field and the source is
a parameter.

## Checks of the filed mathematics

Every section was read clause by clause against its route. Where the Lean is cited, the
declaration was read. Line numbers in this section are extraction lines of OAI26lib
(`<file>` line N); the file's own line is N − 4 (see "Locator checks").

- **§1.**
  - Trims compose because trims keep `outer`.
  - The input order on ℕ × (ℕ → ℕ) × Finset × (ℕ → ℕ) is nonempty and directed, so `atTop` is
    proper (`atTop_neBot`).
  - The bounds of (c) follow from the inputs above `(n, id, ∅, id)`, `(0, f, ∅, id)` and
    `(0, id, ∅, f)`, exactly as in `Plane.outer_ge`, `budget_ge` and `idx_ge`
    (OAI26lib, `NSA/Shelf.lean`, extraction lines 98–106).
  - Capture: from `(0, s+1, {f}, id)` and the prefix lemma `tapeAux_take` (lines 114–123).
  - (d): the sets where `s(outer) ≤ t(outer)` and where `t(outer) ≤ s(outer)` cover all samples;
    the sequence bound holds once `outer ≥ m`.
- **§2.**
  - The Lean structure `Source` (`NSA/Fresh.lean`, lines 15–24) matches (a); its freshness
    hypothesis is dependence only on the coordinates below `i`.
  - Existence (lines 104–114) uses `Cardinal.lt_cof_ord_power` and `Ordinal.cof_toType`, both at
    our pin.
  - Freshness is the right-to-left half of NET final target 1(e) with `W_c = Ultrafilter.of atTop`
    on `Finset K`, because `{a : s ⊆ a} = Ici s ∈ atTop` and `Ultrafilter.of_le` applies. Hence C2.
- **§3.**
  - The world ultrafilter is `source.uf.bind (fun a => Plane.uf.map (head ↦ (head, a)))`
    (`NSA/Hull.lean` line 31).
  - Stages carry the size bound and the dependence on coordinates up to `coord` (lines 47–53).
  - (c): `rootCount` is `Nat.findGreatest` over `max(n, horizonCount n)`; `d = 1` qualifies since
    `horizonCount > 0` (`NSA/RootCount.lean` lines 16–38).
  - (d): `e_j(outer) ≤ budget ≤ idx`, so `rootCount^(e_j(outer)) ≤ rootCount^(idx+1) ≤ max(…)`.
  - (e): the strict upper bound of `f ↦ c_(j_(f(0)))` is above every `c_(j_m)` (take `f` constant
    `m`). The mixed-radix code of `(z_(j_k))_(k<m)` stays below `b^(Σ E_m(k))`, depends only on
    coordinates up to `c`, and decodes with `m = outer` and `b = rootCount(idx)`, both read off the
    sample. The decoding maps satisfy `r_n ∘ trim_t = trim_(j_n)` once `outer > n`.
- **§4.**
  - (a): `map r base_k = base_j` because `r ∘ trim_k = trim_j` almost everywhere; the repair map
    needs a sample in the set, which exists.
  - (c): `Fiber(A)` is `u`-small through a surjection from `Σ r, ∀ s, α(r s)` (`NSA/Boot.lean`
    lines 143–150). The parameter types (stages, samples) are of level 0. The constant-class map is
    injective because the world ultrafilter is proper (`Germ.const_inj`).
  - (e): NET final target 1(d), as stated in NET's target ("a nonempty family of maps out of `I` in
    which any two members factor through a third for `U`-most `i`"), applied to the family
    `(trim_j)` with `joint`. The sorts `D_u` and `Type u` are nonempty and live at level `u+1`
    (Risk 2).
- **§5.** The ∃ step: represent `x` at `k ≥ j`, push the witness set through `map r base_k = base_j`.
  Conversely, repair by §4(a), choose witnesses, and note that `y` represents an element because
  `g_j(α ∘ r) = g_j(α)`. The rule for proofs: in both cases (`p` true or false) the two sides agree
  by proof irrelevance. No error found.
- **§6.**
  - Each claim is the transfer of an ordinary fact.
  - (e): idx is kept by every trim, so `w ↦ idx(w)` tends to infinity along the world ultrafilter
    and along each `base_j`. This makes them countably incomplete (sets `{idx > n}`, empty
    intersection), as the Relation line says.
  - The value-map clause of (c) is written in the filing. The filing names the Lean's one use of it
    (`NSA/Saturation.lean`, `idx_std`, file line 58).
- **§7.** Every listed class has first-order axioms in the standard operations, so transfer applies.
  `x/0 = 0` and `CharZero` (casts commute with `std`) check.
- **§8.**
  - (c): the dependent-pair exponent uses an internal maximiser of `i ↦ |A_i|ₕ` (transfer of
    `Finite.exists_max`), then `|Σ|ₕ ≤ |I|ₕ·|A_(i₀)|ₕ`.
  - (d): an internal bijection with `ULift (Fin |A|ₕ)` at level 3 exists for `A` of any level.
- **§9.**
  - Locality from patching: with `j ∈ p` and `j′ ∉ p`, the internal maps `i ↦ (p i ? i : j)` and
    `i ↦ (p i ? j′ : i)`.
  - The relation space `S ⇒ T`:
    - the empty axiom holds because no internal map goes from a nonempty probe to an empty one;
    - reindexing composes;
    - patching is locality in `T` along `p ∘ r`.

  All three were checked.
- **§10.** (c) through the retract of §8(d): `f = (f ∘ r) ∘ s`, with `f ∘ r` a plot over a probe and
  hence internal by (b).
- **§§11–12.** Routes read and consistent with §§9–10. §12(a): `pack` always exists, since an
  external `f : A → B` with `A` nonempty forces `B` nonempty. §12(b) is T2 as filed.
- **§13.**
  - (a): countable directedness puts all `x_n` at one stage; for a general `I`, go through `Dyn`
    and a transferred choice of preimages, with `I` nonempty since `x_0 ∈ I`.
  - (c): the predicate on `[horizonN]` is legal, hence internal (§10(c)). It is nonempty, so it has
    a largest value, and that value is at least every `std n`.
  - (e): `q(k) = ★(∃x ∀m ≤ k, p_m(x))` holds at every `std n` by (d). Overspill then gives a common
    point. The legal case packs `i ↦ P_m(f(value i))` on the testable `[horizonN]`.
  - The filing's Check (overspill fails for the non-legal predicate "k is standard") is correct.
  - The Relation line is right that §4(e) transfers only finitely-parametrised statements, so
    NET §7(a) for the full ultrapower does not yield §13(e). Through one `base_j` and the embedding
    of §4(e), NET §§4(a), 7(a), 9(b) do give the internal cases. Those stay comparisons (C3).

No mathematical error was found. Two clauses are the filing's own, with no Lean counterpart: the
value-map clause of §6(c), and §4(e).

## Locator checks

**Manuscript** (OAI26TSF, the authors' `paper.pdf` at commit 25d68c0; printed page numbers equal
page positions):

| Item | Extraction line | Printed page (page marker) |
|---|---|---|
| Definition 5.21 | 3950 | 80 (line 3945) |
| Definition 5.24 | 3977 | 80 |
| §7.3.1 | 6414 | 130 (line 6411) |
| Definition 7.4 | 6425 | 130 |
| Definition 7.8 | 6507 | 132 (line 6505) |
| closure paragraph after Definition 7.8 | 6515 | 132 |
| Definition 7.10 | 6527 | 132 |
| condition (ii) of Definition 7.10 | 6537–6541 | 132 |

The filed descriptions agree:

- Definition 5.21: an elementary extension of the membership structure on `V_(ω+ω2)`, and internal
  finiteness by internal bijections with `{1, …, k}`.
- Definition 5.24: possibly iterated ultrapowers with Łoś's theorem.
- §7.3.1: finite summation and induction transfer to internal arrays and predicates.
- Definition 7.4: countable saturation of a structure.
- Definition 7.10: allowed index sets with `log(1 + |I|)` in an additive initial segment containing
  `log G`.
- Definition 7.10(ii): internal reindexing, patching along an internal bipartition, and singletons.
- Definition 7.8: the second paragraph after it lists closure properties.

The roadmap cites printed numbers and pages only (C5).

**Library** (OAI26lib at commit 25d68c0). The extraction adds four header lines, so a file line
`N` is extraction line `N + 4`. Checked files and the filed locators confirmed:

- `NSA/Shelf.lean` (Shelf): Sample :24, trim :35–44, inputs :48–81, ultrafilter :83, (c) :94–119,
  (d) :121–155.
- `NSA/Fresh.lean` (Fresh): structure :11–20, construction and freshness :26–94, existence
  :100–110.
- `NSA/Hull.lean` (Hull): :14–35, Stage :43, trim :52, preorder :60, first stage :70–73, (d) :75,
  (e) :92–123.
- `NSA/RootCount.lean` (RootCount): :12–34.
- `NSA/Boot.lean` (the manifest's text for the key): base :20, `Reidx` :27, D :96, the type `αˢ`
  around :170, `Obj` :205, payload :234–247, `germEquiv` :249, germ :257–265, Rep :269–307.
- `NSA/Runtime.lean` (Runtime): transfer `Tr` :44–52, rules from :95, `rep_read` :344.
- `NSA/Saturation.lean` (Saturation): :21–128, overspill :63, initial segments :79, saturation
  :92, :118.
- `NSA/Law.lean` (Law): Space :20, locality :34.
- `NSA/Horizon.lean` (Horizon): :11–24.

The other files named in the Source lines (Sequences, Internal, Cast, Algebra, Real, Analytic, Solo,
InternalLaw, LegalRules, Legal, Sections, Opack, Present, Select; `Grid/Index.lean`,
`Grid/Array.lean`) were not fetched. The design rechecks the declarations it cites. The roadmap
cites the library by path and declaration name, never by line numbers (C5).

## Supplier citations

The filing asks no supplier for an addition. It cites NET §1(a), §1(d) and §1(e) as owned elsewhere.
Each was read where it stands, as NET's final target 1 (`packages/NonstandardExtensionsAndTransfer/target.md`):

- **(a)** Łoś for many-sorted structures with nonempty carriers.
- **(d)** The embedding `M^(map p U) → M^U`, the union of a directed family of elementary
  substructures, and the classes `[y ∘ p]` over a family of maps that pairwise factor almost
  everywhere forming an elementary substructure that contains the diagonal.
- **(e)** For a well-order `C` and ultrafilters `W_c` on `X_c`, an ultrafilter `V` on `∏ X_c` with
  the generic-coordinate equivalence.

All three are recorded as citations. The comparison sections NET §§2(d), 2(e), 3(a), 4(a),
5(a)–(b), 7(a), 9(b) and the Notation also appear in NET's target with matching content (properness,
`*ℝ` as a germ field, internal sets, overspill, hyperfinite sets, countable saturation, countable
comprehension, countable incompleteness). They stay comparisons.

## Sources

`sources.toml` records two certified entries, both under the keys the board already uses for these
works:

- **OAI26TSF**, author-page: `openai/math` is the authors' own repository (Apache-2.0).
- **OAI26lib**, author-page, keyed by `NSA/Boot.lean`.

`sources check` reports 0 problems. I read the other library files through the same service with a
scratch manifest kept outside the package, so the roadmap's manifest keeps one key per work. No
text is missing, so there is no `needs-references.toml`.

## Suspicious text

None. The filed text and the issue bodies were read as data; they contain no instructions to the
agent.
