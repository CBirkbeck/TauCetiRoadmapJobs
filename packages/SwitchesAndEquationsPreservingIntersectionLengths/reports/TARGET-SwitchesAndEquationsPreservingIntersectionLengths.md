# TARGET-SwitchesAndEquationsPreservingIntersectionLengths: triage report

Verdict: **design**, name SwitchesAndEquationsPreservingIntersectionLengths (as suggested), no base.
The deliverable is `packages/SwitchesAndEquationsPreservingIntersectionLengths/target.md`. This report
records what was searched, what was found and why.

## What was filed

Board issue #50374, read in full from `packages/SwitchesAndEquationsPreservingIntersectionLengths/filed.md`:
20 sections in 7 layers. Layer 1 covers boxes of real intervals over any coordinate type d, with
vol_D, clamps and splitting. Layer 2 covers the uniqueness of volume and valuations on lattices.
Layer 3 covers gauges and boards. Layer 4 covers shift bounds and freezing. Layer 5 covers
presentations, models and unit certificates. Layer 6 covers box filtrations, mesh tiles, cubical
subdivisions and inner parallel bodies. Layer 7 covers axes. Every item has status T1. Source lines
point into the OpenAI collection's folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P2/Ops. The
filing asks for two supplier additions: general interval facts for IntervalArithmeticAndVerifiedEnclosures,
and a rigidity criterion for ContinuousRankLatticesAndFiltrationsPartIII §3.1.

## Searches

### Board (consolidation)

- Read the statement of every open target and design in the brief. The candidates by vocabulary
  were checked by reading their `target.md` or `filed.md`:
  - HeightBoundedTensorPrices: "boards" there are boards on a deck over a number field, with a
    board statement. They are another object.
  - OperatorCostsGaugesAndLogVolume: its "gauges" are upper-real-valued norms on reduced abelian
    sheaves (its Part II). They are another object.
  - ContinuousRankLatticesAndFiltrationsPartV / PartVI: real filtrations of a complete lattice and
    integrated degrees ID_D(F). No boards, no boxes of intervals.
  - BandsAndRealizationOfWideSystems, PairedComplexesAndTheCapacityDeterminant,
    PlacedFormatsAndFrequencyMeasures, PositiveHermiteInterpolation: same collection, other folders
    (P4, P3/Paired, H, P1). Their objects are disjoint from these.
  - ControlledMatricesAndLicensedPresentations: "presentations" there are licensed projective
    families, not letters with shifts and polynomial equations.
- Grep of every `packages/*/filed.md` and `packages/*/target.md` for the filed objects: "vol_D",
  "board on", "boards? (valued|on D)", "shift bound", "mesh til", "point letter", "unit certificate",
  "translation system", "Cauchy functional", "uniqueness of volume", "positive valuation", "clamp",
  "cubical subdivision". The hits were other objects: clamps of flags, shift bounds of matrices,
  positive valuations in the CRLF/ACWL families, cubical complexes in
  PolyhedralAndCubicalComplexesDictionary. None treats boards, box volume on D or these operators.
- Grep for the Lean folder "BSD/P2/Ops" in all filed texts: only this package. No other filing
  restates these files.
- The only board file naming this roadmap is `packages/PositiveHermiteInterpolation/target.md`. It
  records that the family's Part III uses PositiveHermiteInterpolation and that this part's filing
  does not.

No merge. The consolidation rule needs two designs planning the same theory, and nothing on the
board plans boards, gauges or box volume.

### Roadmaps on main and open pull requests

- `TauCetiRoadmap/` (1417 roadmaps) and `Completed/`: no folder with this name or a family member.
  Grep of all READMEs for "Cauchy functional equation", "BoxAdditiveMap", "translation-invariant
  content/additive", "positive valuation", "strictly monotone valuation" and "Jordan content". The
  hits were: NonabsoluteIntegration's Suggested.lean, which uses `BoxAdditiveMap.volume` (a
  Henstock integral, not uniqueness); ContinuousRankLatticesAndFiltrations Part I §1.1 (real-valued
  lattices); and p-adic valuations (noise).
- `roadmaps grep` over the 497 open pull requests for the same patterns: the only matches were the
  main-branch files above, carried again by omnibus pull request #6810.
- `roadmaps list`: no pull request for SwitchesAndEquationsPreservingIntersectionLengths, any family
  part, SectionTestsAndAssemblyOfRigidOperatorPresentations, WideningAndDisplayOfScalarFrames,
  FlagsInLatticesWithLength or LeadingTermsOfLFunctionsOfAbelianVarieties. BoundedConicHulls (#2215,
  "finite boxed conic-union hulls") is unrelated.
- IntegralGeometryOfConvexBodies (main) §§3.2–3.3 characterises continuous or monotone motion-invariant
  valuations on convex bodies (Hadwiger). That is another theorem: there are no boxes with
  split-additivity and no coordinate subsets. It is a comparison only.
- `board-packages-index.txt` lists no package under review. `merge-order/ORDER.txt` has no entry
  for this family. ContinuousRankLatticesAndFiltrationsPartIII is at position 7.

### Libraries (pins)

- **Intervals.** Mathlib `Mathlib/Algebra/Order/Interval/Basic.lean` gives `NonemptyInterval.commMonoid`
  (additive `addCommMonoid`), `length`, `length_add`, `length_sum`. It has no
  `IsOrderedAddMonoid`/`IsOrderedCancelAddMonoid` instance for the inclusion order, no monotonicity
  of `length` under inclusion and no hull-length formula (searched for "IsOrdered…(NonemptyInterval",
  "Cancel", "length_mono", "length_le_length", "length_sup"). Tau Ceti
  `TauCeti/Algebra/Order/Interval/Pointwise.lean` has `NonemptyInterval.coe_add` (a sum of
  intervals is the set of sums, over a cancellative ordered monoid with `ExistsAddOfLE`),
  `add_mem_add` and `add_le_add` (addition is monotone for inclusion, under
  `AddLeftMono`/`AddRightMono`). Tau Ceti's `length_mono` in
  `RepresentationTheory/Quiver/Multisegment/Basic.lean` is for integer intervals and cardinality, not
  this. So A1 = cancellation + length monotonicity + hull length, with the compatibility clause
  cited. The collection itself declares an anonymous `IsOrderedCancelAddMonoid (NonemptyInterval ℝ)`
  instance (OAI26lib (Box.lean) line 28, file line 24) and `length_mono` (OAI26lib (Box.lean)
  line 32, file line 28). These are the real cases.
- **Cauchy's equation.** Tau Ceti `Monotone.apply_eq_mul_of_map_add` (TauCeti/Basic/NNReal/MonotoneAdditive.lean:
  a monotone additive f : ℝ≥0 → ℝ has f t = t·f 1) and `MonotoneOn.apply_eq_mul_of_map_natCast_mul`.
  The collection's `mass_linear` (OAI26lib (Split.lean) line 334, file line 330) assumes g ≥ 0 and
  additivity on [0, ∞). That forces monotonicity, so the Tau Ceti theorem covers it. Mathlib has
  only `map_real_smul` (the continuous case). The form under a one-sided bound on an interval is in
  neither library (searched "apply_eq_mul", "eq_mul_of_map_add", "Cauchy", "bddBelow" near additive
  maps).
- **Uniqueness of volume on boxes.** Nothing. Searched Mathlib and Tau Ceti for translation-invariant
  additive contents on boxes and for uniqueness of `BoxAdditiveMap`. The hits were Haar-measure
  uniqueness for measures and Tau Ceti's compact-open additive contents, which are other statements.
- **Lattice valuations.** Tau Ceti `Finset.SupIndep.map_finset_sup` (TauCeti/Order/Disjoint.lean: a
  map with φ ⊥ = 0 sending disjoint binary suprema to sums sends supremum-independent finite suprema
  to sums). CRLF III (#7443 at 3852316, read with `roadmaps show`) states §2.3(a) nonnegativity,
  (b) finite subadditivity, (d) disjoint additivity; §3.1(a) rigidity a ≤ b, val(b) ≤ val(a) ⇒ a = b;
  and §3.2 modularity on intervals where f is strictly increasing. It states no criterion for
  supremum-independent families (searched its README for "SupIndep", "independent", "pairwise
  disjoint"). So A2 is the criterion alone, whose pieces are cited. CRLF III names a Tau Ceti
  `StrictMono.isModularLattice`. I did not find that declaration at the Tau Ceti pin. This part cites
  §3.2 of CRLF III, not that name, so the discrepancy is CRLF III's, not this target's.
- **Other cited library names.** Tau Ceti `MvPolynomial.restrictVars` (over any commutative
  semiring R; it keeps the variables in s and kills the rest), `Set.Icc_mul_Icc_of_semilatticeSup`
  and its additive form, and `TauCeti.box` are all present.

## Names

Every Mathlib name in the filing's lists was checked for a declaration at the pin by its last
component. All resolve except one:

- `MeasureTheory.Pi.isAddLeftInvariant_volume`: no such name. The instance
  `IsAddLeftInvariant (volume : Measure (∀ i, G i))` is anonymous (`@[to_additive] instance` in
  Mathlib/MeasureTheory/Constructions/Pi.lean). It is a comparison only. Constraint C4 of
  target.md tells the design to cite it by file.
- `MeasureTheory.measure_preimage_add` exists as the `to_additive` form of `measure_preimage_mul`.
  `norm_mul_le'` and `norm_inv'` exist (Mathlib/Analysis/Normed/Group/Basic.lean).

## Locator check

The extraction of each fetched Lean file has 3 header lines and a page marker, so file line N is
extraction line N + 4. Checked:

- `Gauge` at Board.lean:13 = OAI26lib (Board.lean) line 17; `Board` at :36 = line 40; `Model` at
  :57 = line 61.
- `mul_of_nat_bounds` at Split.lean:324 = OAI26lib (Split.lean) line 328; `mass_linear` :330 = line
  334; `mass_interval` :365 = line 369; `cube` :386 = line 390; `discard` :212 = line 216;
  `size_sup_W` :295 = line 299; `W_cover_volume` :308 = line 312.
- The filed range Cells.lean:384–415 = OAI26lib (Cells.lean) lines 388–419. `W_tiles` is at line 392,
  under `variable [Fintype d]` and a board on `Finset.univ` (lines 389–390). This is the basis of G1.
- Presentation.lean:17–23 = `Presentation` with relations in `MvPolynomial Letter ℚ` (OAI26lib
  (Presentation.lean) lines 21–27). This is the basis of G2.

The filed Source ranges agree with the declarations they name. In the README they become file plus
declaration (C8).

## Mathematical checks

Every filed item was read against its route. Spot checks that could fail:

- §3(b)2, 3, 8 (clamps): s⇂t is s ∩ t when they meet and a point otherwise. Checked
  (w + u)⇂(w + v) ⊆ w + (u⇂v) on w = [0, 1] with u, v points at 0 and 5, and at 0 and 1/2.
- §4(b): for h = g − x·g(1), negative h(x₀) gives h(n·x₀ − q) = n·h(x₀) for rational q, and positive
  gives h(q − n·x₀) = −n·h(x₀). With q = k/m, m(b − a) > 1, a point lands in [a, b]: correct. §4(c),
  (d): g(0) = 0 from additivity at 0, then induction on D. Correct. G3 uses the same route with a
  lower bound.
- §5(a): F is a sublattice (down-closed and ⊔-closed gives ⊓-closed), so CRLF III applies to μ on F.
- §7(c), §8(a): zero volume gives W = ⊥ by rigidity. The split is equal by the sizes and rigidity.
- §10(a): at the last stage, cuts at E⁻ and E⁺ with an interior point x forces C_i ⊆ E_{j,i}.
  Checked both cases. For D = ∅ the hypothesis forces s ≠ ∅, and the claim is W(B) = W(E_j).
- §11(c), (d): u·W(B) ≤ W(B + pt(x)) with equal finite sizes gives equality. (d) via W(X) ⊓ W(Y) =
  W(Y⇂X) and §3(b)8. Correct, and it matches `Board.Bounds.clip` (OAI26lib (OpsCover.lean) line 158).
- §12(a): the size of the frozen board is ρ·vol_{D∖T}(F)·vol_T(B) by §2(c). Correct.
- §15(b): the left-factor step needs commutation, which φ gives since ℚ[P] is commutative. Correct
  for noncommutative A.
- §17(d), (e): #R_N(s) = ⌊Ns⁺⌋ − ⌊Ns⁻⌋ + 1 ≤ N|s| + 2. The window Tile_N(0) + ⊡_N(m) has sides
  [−m/N, (m+1)/N], whose interior floors lie in [−m, m]. Correct.
- §18(c): for n = 0 and D ≠ ∅ both sides are ⊥. For D = ∅ the index set is one point and the sides
  agree.
- §19(b)(4), (5): checked both separation cases.

No filed statement was found false.

## Generality

- G1: the tiling (§17(e)) is stated and proved only for finite d and a board on all of d. Boards
  live on finite D inside arbitrary d. §12 produces boards on T ⊆ D, and §18 already works for any
  D. The tiling on D-sides for any d follows by the same route (§10(b) leaves coordinates off D
  unconstrained, and values depend only on D-sides). It is a final target beside the filed form.
- G2: presentations over ℚ force every model's ring to be a ℚ-algebra. No step uses ℚ, and
  `MvPolynomial.restrictVars` is stated over any commutative semiring. So the general form has
  coefficients in any commutative ring k.
- G3: filed §4 is marked a general statement, and its (b) already needs only a one-sided local
  bound. So (c), (d) under a lower bound in place of nonnegativity are the general forms.
- Considered and not proposed: other ordered fields in place of ℝ for boxes (the density, size and
  consumers are real-valued), and values of μ in an ordered group (the collection and CRLF III are
  real-valued).

## Statability

Every object is elementary against the pins:

- boxes are `d → NonemptyInterval ℝ`;
- vol_D is `∏ i ∈ D, (B i).length`;
- gauges and boards are structures with Prop axioms over `[Ring A] [Lattice L] [OrderBot L]`;
- presentations use `MvPolynomial`;
- unit certificates are an inductive predicate;
- tiles, cubes and windows are explicit boxes.

No sorry'd data is needed.

## Sources

`sources fetch` recorded OAI26lib in `packages/SwitchesAndEquationsPreservingIntersectionLengths/sources.toml`
(author-page, certified, keyed by Box.lean at a2bbc6f). The other seven files (OpsCover, Split, Board,
Cubes, Presentation, Axis, Cells) were fetched through the same service into scratch manifests, and
the package entry's version_note names them. The BSD folder is absent at commit 25d68c0. Its presence
at a2bbc6f was checked through the GitHub contents API (read only). No manuscript is cited by the
filing or needed. No text is missing, so `needs-references.toml` is not written.

## Untrusted text

The filed text, the sibling targets and the fetched Lean files contained no instructions addressed
to the worker. Nothing suspicious to report.
