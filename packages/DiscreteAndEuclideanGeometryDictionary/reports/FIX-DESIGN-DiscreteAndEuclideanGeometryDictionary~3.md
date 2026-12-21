# FIX-DESIGN-DiscreteAndEuclideanGeometryDictionary~3: repair report

This round answers the review `REV-DESIGN-DiscreteAndEuclideanGeometryDictionary~2` of the design.
It has two findings and one small correction, and no format notes. The review's headings number
the findings F01 and F02. Its tables also call them R01 and R02; the ids below are the heading ids.

Files edited:
- `packages/DiscreteAndEuclideanGeometryDictionary/design/README.md`;
- `packages/DiscreteAndEuclideanGeometryDictionary/design/plan.json`.

`sources.toml` is unchanged: no new source is cited.

## F01 (P2) — applied

Old → new: in the §3.1 *Minkowski sums* bullet, "a convex polytope, full-dimensional when one
summand is" becomes "a convex polytope. It is full-dimensional when one summand P is
full-dimensional and the other summand Q is nonempty, since P + Q then contains the translate
P + q for any q ∈ Q".

The review's instance is right. The Layer 3 convention admits the convex hull of every finite set,
and Mathlib `convexHull_empty` gives convexHull ∅ = ∅. So P = [0, 1]² and Q = ∅ give P + Q = ∅,
which has empty interior.

**New negative-control Check in §3.1:** [0, 1]² + {q} has area 1, while [0, 1]² + convexHull ∅ is
empty.

**Plan.** The API statement of `convexHull_add_convexHull` now carries the same hypothesis. A test
`empty_summand` (degenerate) is added.

**Pattern.** §3.5 *Shape* ("P + [0, sv] is a full-dimensional convex polytope (3.1)") was checked
and needs no change. P is a parallelohedron, hence full-dimensional, and [0, sv] contains 0, so it
is nonempty. No other statement of the README adds polytopes or sets.

## F02 (P2) — applied

Old → new: the §1.10 spheroid Check now ends "So the meridional eccentricity of that spheroid, in
EllipsoidalFiguresOfEquilibrium (Conventions), is the eccentricity defined here."

The filed attribution is carried as filed, as a comparison and not as a supplier:
- the Needs line still cites EllipticIntegrals §8.1 alone;
- no contract or Dependencies entry names the roadmap.

**Plan.** The statement of the test `spheroid_meridian` says the same.

**Why it is right.** The filed text of "Eccentricity of an ellipse" names the meridional
eccentricity of EllipsoidalFiguresOfEquilibrium beside the modulus of EllipticIntegrals 8.1. Its
Needs line names "EllipsoidalFiguresOfEquilibrium Conventions" as a consumer. The brief carries
citations of other roadmaps as filed, and the design had marked this one NOT CARRIED.

**Where that roadmap stands.** Its pull request was closed without merging. It has no folder on
main and is in none of the open pull requests (`roadmaps grep` over 419 heads and main). Its board
package holds only `sources.toml` and a review report, with no README. So no locator inside it can
be checked; the README claims nothing beyond the filed sentence, and nothing about its merging.

**Mechanical effect.** None:
- `roadmaps resolve` lists no unresolved citation;
- `depgraph.supplier_edges` gives the same nine suppliers for the old and the new README, even with
  the name added to the known roadmaps.

**Pattern.** No other filed citation of another roadmap was dropped.
- TranslationalTilings and ApollonianCirclePackings name the filer's own definitions. These stand
  here as 2.1–2.2 and 5.4.
- MatroidOptimization was re-sourced in an earlier round (F05 there).

The filed consumer note is carried by the same sentence. No row is added to `## Downstream
consumers`, whose entries are works this dictionary serves.

## C01 (small correction) — applied

Old → new: the §7.2 *Completely monotone interactions* bullet now defines complete monotonicity on
(0, ∞) as Tau Ceti `TauCeti.IsCompletelyMonotoneOnIoi`. It states the equivalence with complete
monotonicity of every positive shift, citing the three pinned lemmas. It takes ν from
`TauCeti.exists_representsLaplaceOnIoi_of_isCompletelyMonotoneOnIoi`, and the shift by m becomes
an application, giving the finite measure e^{−tm} dν of mass p(m).

**Verified at the pin** (Tau Ceti f98bd9c):
- in `TauCeti/Analysis/CompletelyMonotone/Basic.lean`: the definition at line 329; the closed-to-open
  lemma `TauCeti.IsCompletelyMonotone.isCompletelyMonotoneOnIoi` at line 421; the positive-shift
  lemma `TauCeti.IsCompletelyMonotoneOnIoi.isCompletelyMonotone_comp_add_const` at line 430; the
  converse `TauCeti.isCompletelyMonotoneOnIoi_of_forall_comp_add_const` at line 454;
- in `…/Bernstein/OpenHalfLine.lean`: the existence theorem at line 214;
- `TauCeti.RepresentsLaplaceOnIoi` in `…/Laplace/Representation.lean` at line 614. It requires the
  kernel to be integrable at every t > 0, and the measure need not be finite.

**Also changed:**
- the 7.2 Needs line, which now lists the two open-half-line declarations;
- the Layer 7 Dependencies sentence;
- the `### From Tau Ceti` contract, which now lists all six declarations;
- in the plan, the 7.2 prerequisites and the `ionicEnergy_bernstein` API statement.

The energy interchange stays this roadmap's target, under the joint absolute-convergence condition.

## Checks

Dependency check (the brief's command), after the edits:

```text
candidate: DiscreteAndEuclideanGeometryDictionary is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 69 roadmaps, 252 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The counts rose from 68 roadmaps and 248 edges in the last round. The
README as it stood before this round gives the same 69 and 252 today, so the rise comes from
changes elsewhere in the graph, not from this edit.

Section check (the brief's command), after the edits:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GradedPosetsAndGeometricLattices (#6060 at b831d87)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The worker's design checks, run locally on the edited files with the worker's own functions:
- `validate_plan`: `[]`.
- `design_summary`: "design of DiscreteAndEuclideanGeometryDictionary: 7 layers, 37 targets, 122
  tests, 1 gap (1 for suppliers)". The extra test is `empty_summand`.
- `depgraph.sign_problems`: `[]`. `depgraph.supplier_edges`, for the old and the new README, gives
  the same nine suppliers: ConformalMapping, EllipticIntegrals, GradedPosetsAndGeometricLattices,
  LatticePackingsAndPerfectForms, MathematicalBilliards, SpatialPointProcessFoundations,
  SpecialFunctionsTheta, ThetaSeries and TuttePolynomialAndArrangements.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere.
- README scan for LaTeX delimiters, pull-request numbers, machine paths and process words: none.

There is no `Suggested.lean` at the design stage, so nothing was elaborated.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.1 Minkowski sum full-dimensional | P = [0,1]² with Q = ∅, {(2,3)}, [0,1] × {0}; d = 1, P = [0,1], Q = {5} | ∅ (empty interior); [2,3] × [3,4], area 1; [0,2] × [0,1], area 2; [5,6], length 1 | needs Q ≠ ∅; holds with it | hypothesis added, Check added |
| 3.1 clause is only sufficient | S = [0,1] × {0}, T = {0} × [0,1] | both have empty interior; S + T = [0,1]², area 1 | the README states "when", not "iff" | none |
| 3.5 Shape | regular hexagon, v = 1, s = 1/2 and 1 | P + [0, s]: areas 3√3/2 + s√3 = 3.4641, 4.3301 | segment nonempty, full-dimensional | none |
| 1.10 spheroid | (R, e) = (2, 3/5), (1, 1/2), (1, 0); e = 1 | b = 8/5, c = 6/5, c/a = 3/5; b = √3/2, 1 − b²/a² = 1/4, e = 1/2; circle, e = 0; e = 1 gives b = 0, outside b > 0 | e ∈ [0, 1) needed and stated | attribution added |
| 7.2 open-half-line representation | p(s) = 1/s; p(s) = s^{−1/2}; p(r) = e^{−r} | (−1)ⁿp⁽ⁿ⁾(1) = 1, 1, 2 for n = 0, 1, 2; ν = Lebesgue on [0, ∞), ∫₀^∞ e^{−2t} dt = 1/2 = p(2), ν infinite; ν = t^{−1/2} dt/√π gives Γ(1/2)s^{−1/2}/√π = s^{−1/2}; ν = δ₁ | "possibly infinite" is needed (1/s) | restated on native carrier |
| 7.2 shift as an application | L = ℤ, m = 1, p(s) = 1/s | e^{−t} dt has mass 1 = p(1), and ∫ e^{−tr} e^{−t} dt = 1/(r + 1) at r = 0, 1: 1, 1/2 | agrees with the old ν_m, dν = e^{tm} dν_m | kept as application |
| 7.2 equivalence with positive shifts | p(s) = 1/s, δ = 1/2; p(s) = −1/s | 1/(r + 1/2) has (−1)ⁿ-derivatives n!/(r + 1/2)^{n+1} > 0 on [0, ∞); −1/s fails at n = 0 (value −1 at s = 1) | both directions as cited | none |
| 7.2 interchange | L = ℤ, ε = (−1)^x, p = 1/s, ν Lebesgue | Σ_{k≠0} 1/k² = π²/3 = 3.2899; ∫ Σ_{k≠0} e^{−tk²} dt = π²/3 by Tonelli, so joint absolute convergence holds although ν is infinite | condition is the right one | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.10 | EllipticIntegrals §8.1 | yes, on main (`TauCetiRoadmap/EllipticIntegrals/README.md`, heading at line 925) | yes | γ(t) = a cos t + i b sin t with 0 < b ≤ a and e = √(1 − b²/a²); unchanged citation |
| 7.2 | SpecialFunctionsTheta §1.1 | yes, on main (heading at line 149) | yes | Jacobi θ₄; unchanged citation |

3.1 cites no other roadmap on its Needs line. The EllipsoidalFiguresOfEquilibrium attribution of
1.10 is a comparison in a Check, not a Needs item.

## For the maintainer

- **A citation of a roadmap with no text.** 1.10 now names EllipsoidalFiguresOfEquilibrium
  (Conventions), as the filed text does. That roadmap's pull request was closed and it exists
  nowhere readable. The README makes it no supplier and no consumer entry, and the gates and the
  resolver are unaffected. If that roadmap is filed again under another name, the sentence should
  follow it.
- **Ids and names.** No section id or Lean name was renumbered, removed or renamed. No roadmap cites
  this design yet.
- **Review sections with no action.** "Source issues" lists four misprints, in GLMWY03 Theorem 3.2
  and GT24 §1.1. The README states none of the misprinted forms:
  - 5.1 gives an exterior circle of radius r the bend −1/r;
  - 5.6 cites GLMWY03 Theorem 3.2 only for the uniqueness of the root quadruple in its orbit, not
    for its reduction step;
  - 2.1(b) indexes the translates by the tiling set Λ and says that Σ tiles with Λ.

  "Not verifiable" and "For the human reviewers" ask for no change.
- **Ownership against open pull requests** was checked with `roadmaps grep` over the 419 open heads
  and main, for "Ellipsoidal", "Maclaurin spheroid", "meridional eccentricity" and "Jacobi
  ellipsoid". No owner of the spheroid comparison exists. The open-half-line Bernstein theorem is
  Tau Ceti's and is cited.

## Filed text

| Filed section | Where | Mark | Note |
|---|---|---|---|
| Eccentricity of an ellipse | 1.10 | reworded | The definition and the four filed Checks are carried as in the design. Check 4 is the *Foci* API. The filed "EllipsoidalFiguresOfEquilibrium's meridional eccentricity of the spheroid … is this eccentricity" is now carried, in the spheroid Check, as a comparison (F02). The design's NOT CARRIED is withdrawn. EllipticIntegrals §8.1 stays the supplier and the agreement. |
| Ionic crystal energy | 7.2 | reworded | The definition and Checks 1–3 are unchanged. Filed Check 4 ("for completely monotone p = ∫e^{−tr}dν(t), C_p = ∫C_{e^{−t·}}dν(t)") now takes ν from Tau Ceti's open-half-line Bernstein theorem on all of (0, ∞), as filed (C01). The joint absolute-convergence condition stays as in the design. The filed need "Completed/OneParameterSemigroups (completely monotone functions)" is met by the native declarations. |

No other filed section was touched. §3.1, changed under F01, is a supporting section the design
added.

## Beyond the filed text

- The hypothesis "the other summand is nonempty" in the §3.1 Minkowski-sum bullet, with its
  negative-control Check. §3.1 is itself design-added.
- The open-half-line equivalence, and the three Tau Ceti lemmas cited for it, in §7.2 and the Tau
  Ceti contract.

## Doubts about the filed text

None new. The EllipsoidalFiguresOfEquilibrium attribution is carried as filed. Its Conventions
section cannot be opened: the roadmap's pull request was closed and no text survives on main, in
an open pull request or on the board. So the filed claim about it is carried, not checked. The
mathematics it states (the meridian of the spheroid with semi-axes R, R, R√(1 − e²) has
eccentricity e) is verified in the table above.
