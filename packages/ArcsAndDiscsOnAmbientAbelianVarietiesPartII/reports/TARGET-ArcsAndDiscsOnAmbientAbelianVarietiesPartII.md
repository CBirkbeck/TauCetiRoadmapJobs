# Triage report: TARGET-ArcsAndDiscsOnAmbientAbelianVarietiesPartII (board issue #42718)

**Verdict: part-ii.** Name ArcsAndDiscsOnAmbientAbelianVarietiesPartII, base
ArcsAndDiscsOnAmbientAbelianVarieties. The brief is `packages/ArcsAndDiscsOnAmbientAbelianVarietiesPartII/target.md`.

## What I read

- The whole filed text (`filed.md`): §§1–22, the addition (A1), "Why it matters", "Known sources" and
  the licence note.
- The issue texts (data, read-only) of the family's other open targets: AmbientAbelianVarieties
  I–IV (#42677–#42680), ArcsAndDiscsOnAmbientAbelianVarieties I and III (#42717, #42719),
  SmallSectionsOnAmbientAbelianVarieties I–III (#42739–#42741).
- The board's triage files of the same collection: EllipticCurveTorsorPointsPartIV (the format and
  the family conventions for ids, the keys OAI26TSF and OAI26lib, and locators) and
  LocalDifferentsThroughEmbeddings (its handling of a filed "addition" with a fallback, and its
  README ids 1.1(d), 4.10 for the filed §1(d), §10).
- Roadmaps on main: FormalLagrangeInversion Layer 3 (3.1–3.3) and its Scope; FunctorOfPoints 3.2,
  5.1, 7.3; GroupSchemesOverABase 4.5; LogicAndDefinabilityInNumberTheoryPartII 0.5;
  ArithmeticGaloisRepresentations 7.7; ReducibilityIdealsAndUltrafilterPatching 4.8 (on main under
  RiemannHypothesisForDirichletLFunctions/); TateShafarevichFiniteness (Downstream consumers, Scope,
  "Not planned here"). Open pull request #4675 (RightEquivalenceOfFormalPowerSeries), 1.2 and Scope.
- The manuscript OAI26TSF and the 28 restated Lean files of OAI26lib at commit 25d68c0, all fetched
  through the sources service (author-page: the publisher's own repository).

## Searches for an owner or an overlap

By object, with `roadmaps grep -i --readme-only` (main and every open roadmap pull request), the
board packages and the sibling issue texts:
- "augmented algebra": only homonyms (augmented algebras in Hochschild homology, an augmented
  smooth algebra in AdicSpacesPartIII, "dual-augmented" heights). None is the residue-map notion.
- "infinitesimal point": AbelianSchemesAndArithmeticModuli (tangent vectors of A^∨ over K[ε]),
  MotivesAndAlgebraicCycles (μ_p), FunctionFieldArithmeticPartII: scheme-theoretic remarks, not this
  calculus.
- "formal arc": PrismaticCohomology, PurityForFlatCohomology, ArcTopologyAndDescent (the arc
  topology), Modality (lifting tangent vectors when Ext² vanishes). Homonyms.
- "square system": CocliquesColouringsAndTheta, EffectiveBoundsPartII, EllipticSystemsAndElasticity,
  CertifiedFourierApproximation. Homonyms.
- "SmoothKit", "formal reversion": no match anywhere. "ShaAV": only TateShafarevichFiniteness, which
  puts the collection's ambient formulation under "Not planned here".
- "compositional inverse": FiniteOperatorCalculus, TangentialBordism, TaylorBoundsAndDepths... (one
  variable or formal groups). "implicit function theorem": FormalLagrangeInversion 3.3 (one dependent
  variable), RightEquivalenceOfFormalPowerSeries #4675 (uses 3.2; its routes solve in several
  variables inside its own proofs but state no implicit function theorem; it records PaperLib's
  `MvPowerSeries.existsUnique_implicitSolution`, not a dependency of Tau Ceti), and analytic or
  group-theoretic namesakes.
- "Jacobson radical" with uniqueness: ClassicalAdicEtaleCohomology (Gabber's henselian test),
  ElementarySubgroupsOfChevalleyGroups, others: no polynomial-system uniqueness statement.
- Sibling texts: AmbientAbelianVarietiesPartIV §2 defines augmented algebras, R-points, eval, form
  and formal arcs; §3 parameters, evalInf_p, formal arcs at x, arc_p and SmoothKit, and says (§3(e))
  that the instance is proved in the Lean and not in that roadmap. AmbientAbelianVarieties I §6(c)
  has lead(act_g x) = lead(x) and the conjugation of polynomials (a repeat of filed §9(b)'s first
  clauses); its §8 defines tangent(x, i) and linear parameters but has neither the generator test nor
  the chart test of filed §10(a)–(b). No AmbientAbelianVarieties part mentions this family (grep for
  "ArcsAndDiscs" and "Arcs and discs": no hit), so no cycle. Part I (#42717) is power series at worlds
  and truncated rings: disjoint. Part III (#42719) cites this part (§§1, 2(b), 2(d), 2(e), 13, 13(b),
  14(c)–(d), 15(c), 16(a)–(c), 19, 20(a), 20(c)) and restates none of it. SmallSections I and II cite
  §§1(e), 10(a), 11(a)–(b), 14(d), 19, 20(b), 20(d); SmallSections III cites nothing here.
- Board index and merge order: the board-packages index lists no package; ORDER.txt contains none of
  the AmbientAbelianVarieties, ArcsAndDiscs, SmallSections or LocalDifferentsThroughEmbeddings names.
  The name ArcsAndDiscsOnAmbientAbelianVarietiesPartII is used by no roadmap, pull request or other
  package.

Conclusion: no duplicate and no merge. The only neighbour with shared objects,
AmbientAbelianVarietiesPartIV, defines them; this part computes with them and proves the instance
that part leaves open.

## Library checks (the filed citations and the additions)

Pinned Tau Ceti, read in the source:
- `MvPowerSeries.existsUnique_subst_eq_of_two_le_order_sub_X` (RingTheory/MvPowerSeries/ImplicitFunction.lean):
  for finitely many f_i with 2 ≤ order(f_i − X_i) over a commutative ring and any q with zero
  constant terms, exactly one zero-constant a with f_i(a) = q_i. `MvPowerSeries.subst_eq_X_of_subst_eq_X`:
  such a right inverse is two-sided. These cover filed §16(c)'s existence, uniqueness and
  two-sidedness (C3), and the substitution step of §19.
- `MvPowerSeries.existsUnique_subst_sumElim_X_eq_zero_of_killCompl_eq_X`: hypothesis
  killCompl inr (f i) = X i, that is F(0, y) = y exactly (stronger than J = 1). The filing's
  paraphrase is right.
- `TauCeti.Algebra.FormallyUnramified.ext_of_quotient_eq` (RingTheory/Unramified/Diagonal.lean):
  maps out of an essentially finite type formally unramified algebra that agree modulo an ideal
  inside the Jacobson radical are equal. The formal unramifiedness of R[y][δ⁻¹] over R[z] that the
  filing's alternative route needs was not found stated; I did not search Mathlib's presentation API
  exhaustively for it, so the brief keeps this as a second route in a Remark.
- `LinearMap.exists_basis_forall_apply_eq` (LinearAlgebra/Pi/Descent.lean): the linear form behind
  §15(a). `MvPowerSeries.pderiv_subst` (RingTheory/MvPowerSeries/Derivative.lean): chain rule for
  substitution. `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed`: LocalDifferentsThroughEmbeddings
  1.1(d).
- Not in the pinned library: FormalLagrangeInversion's `existsUnique_subst_inverse_iff`,
  `existsUnique_subst_eq_zero`, `jacobianAtZero`, and FunctorOfPoints' `projectiveSpace_local_equiv`
  (roadmap targets). No Euler derivation of a weight on power series in Mathlib or Tau Ceti (grep
  "euler" in both MvPowerSeries folders).

Pinned Mathlib: `MvPowerSeries.pderiv` with `coeff_pderiv` (coefficient formula identical to the
filed eulerPD_i, so C3 forbids a second definition); `hasSubst_of_constantCoeff_zero` (needs
`[Finite σ]`); `subst_comp_subst_apply`; `Submodule.span_eq_top_of_ne_zero` (LinearAlgebra/Dual/Lemmas.lean,
namespace Submodule; the filed name is exact); `Matrix.adjugate_mul`; `Module.Free.chooseBasis`;
`TrivSqZeroExt`, `DualNumber`.

The filed addition (A1), searched by object:
- (i), several dependent variables with invertible J: FormalLagrangeInversion 3.3 has one dependent
  variable; 3.2 has the inverse function theorem for any invertible J(0), from which (i) follows; Tau
  Ceti has the J = 1 and F(0, y) = y forms. I checked the filing's reduction to the first Tau Ceti
  theorem: J⁻¹F(x, y) = ℓ(x) + y + (order ≥ 2), so the family (x, J⁻¹F − ℓ(x)) has identity linear
  part, and its solution for the right side (x, −ℓ(x)) has first block x and second block f with
  F(x, f) = 0. The general (i) with its coefficient clauses is stated nowhere: it stays the addition.
  No route of this roadmap uses it (the §19 route goes through revert), so the brief makes it
  non-blocking.
- (ii), uniqueness in an ideal inside the Jacobson radical: only the abstract unramified form above.
  It is not a power-series statement and is used only here, so the brief states it here as G2 (new
  §14(e)) instead of asking FormalLagrangeInversion. I checked the divided-difference induction
  (L_j for P·y_i is v_i·L_j(P) + δ_ij·P(w), congruent to ∂_j(P·y_i)(0) modulo I).

## Mathematics checked

- §15(a): with x of minimal support and val y = g∘val x, the combination with
  t = (val y)_i/((val y)_i − (val x)_i) vanishes at i and has support inside that of val x.
- §16(b)–(c): since f − X has order ≥ 2, the coefficients of degree ≤ n + 1 of (f − X)(g) depend
  on those of g of degree ≤ n, so r_m agrees with revert(f) in degrees ≤ n for m ≥ n.
- §§17–19: the chain J(z)·∂z/∂T_a = A_a, §17(c) with φ = evaluation at z, and the family lemma §18(b)
  give P(z) = 0 for residual P; u = z + aff_den(x) has u_den = 1 and P(u) = 0 for the homogeneous
  equations (shift_(aff x)(P) is residual), so §2(e) applies; §17(d) identifies evalInf. z from revert
  substituted at Σ_a A_(j,a)T_a solves q_i(z) = Σ_a A_(i,a)T_a.
- §8(d), ν_(mn): composition of Tracks gives factor ν_n(ξ)^(m²)·ν_m(nξ) in degree m²n², as filed.
- §3(b): the steps (unimodular vector up to a unit, chart, P(v) = v_i^d·P(v/v_i), the cut condition
  for the reduction, unit lead coordinate) are sound; the converse "local with residue field ℂ implies
  augmented" is immediate and is added (C8).
- G1: the route uses only §4(b) (push is functorial, depends only on the map, commutes with algebra
  maps) and §11(b)–(d); it specialises to the filed §12(b).
- No error found in the statements. The defects are notational (C7: p and A each have two meanings;
  g, T, r, w, S, d, L also collide) and Needs-line omissions (C6).

## Sources

- **OAI26TSF**, fetched as author-page from the openai/math repository at commit 25d68c0
  (sha256 37b8295c…; same file as the family). Printed pages equal page positions (running heads
  read, e.g. "Finiteness of Tate–Shafarevich groups 23" on page 23). Witnesses for C2:
  - opening of §2: OAI26TSF lines 815–829 (page 17, marker at line 794), the parameters at zero
    cutting out a smooth flag at lines 823–826, followed by Definition 2.2 at line 830;
  - Lemma 2.13: line 1381 (p. 28); its proof on p. 31: translation of a formal disk at the identity
    line 1506, addition formulas on primitive coordinates lines 1509–1510, lifting by smoothness line
    1519, the divided-difference matrix lines 1523–1524, parameters distinguishing lifts line 1526;
  - Definition 2.15: line 1647 (p. 34), smooth parameters based at a lift line 1649;
  - §24.3 heading line 26979 and Definition 24.6 with the paragraph after it lines 26982–26990
    (p. 540);
  - Theorem 24.12: line 27157 (p. 543); the unique lift in its proof: line 27195 (p. 544);
  - Lemma 24.14: line 27238, the unique lift in its proof line 27250 (p. 545);
  - Definition 25.3: line 27321 (p. 546), clause (ii) with algebraic arcs in F⟦u⟧ lines 27326–27328
    (p. 547).
- **OAI26lib**, keyed by ShaAV/Smooth/Discharge.lean (sha256 e56afcd5…): the instance
  `smoothKit : SmoothKit` with no argument at OAI26lib line 55 (file line 51; the extraction adds four
  header lines), fields `dim` from `tangent_dimension` and `exists_arc` from `nonempty_system`,
  `nonempty_solution` and `exists_arc`. The other 27 files were fetched through the service into a
  scratch manifest (not the package's). I indexed every declaration of the 28 files and mapped each
  filed "File.lean:a–b" to declaration names (C2); the filed line numbers are file lines (e.g.
  `eval_eq` at Fraction.lean line 88, `form_ev` 206, `form_mul` 272, `push` 29, `pair` 87,
  `implicit_unique` 54, `nonempty_system` 151, `revert` 116, `exists_defined_system` 159), consistent
  with the filing. A scan of the 28 files for `sorry`, `admit`, `axiom`, `native_decide`,
  `implemented_by` and `extern` found nothing. Class arguments confirmed: Inf/Standard.lean and
  Disc/Add.lean take `[X.Standard]` (and `[X.Algebraic]` in Add) as instance arguments, Add takes
  `(h : p.Disc w r)` explicitly; Smooth/VelocityArc.lean and Smooth/Arith.lean take `[SmoothKit]`.
- `sources check` on the manifest: 0 problems. Nothing is missing, so no `needs-references.toml` was
  written. No book or paper is cited.

## Why the verdict

- *Not a duplicate*: no roadmap, pull request, package or library declaration owns infinitesimal
  points of a projective set in normalised coordinates, their group law, square systems, residual
  equations or the instance of SmoothKit (searches above).
- *No merge*: the sibling with shared objects (AmbientAbelianVarietiesPartIV) defines them and
  explicitly leaves the instance's proof out; the other siblings cite this part as a supplier or are
  disjoint.
- *part-ii*: the filing is Part II of a three-part family whose Part I is the base by name; Part III
  consumes it. Part II does not use Part I, which the brief records (the merge order may put it
  first).

## Generality

- G1 (new §12(d)): tangent dimension is invariant under regular isomorphisms; the filed §12(b) is
  translation. G2 (new §14(e)): the filed (A1)(ii) in full generality, here, with §14(b) its case.
- Not taken: a base field other than ℂ (the family's choice), arcs for non-linear parameters
  (AmbientAbelianVarietiesPartIV's class is about linear ones), and the multivariable implicit function
  theorem (left as the requested addition (A1)(i), on no route here).

## Suspicious text

None. The filed text and every fetched file were read as data; none contained instructions.
