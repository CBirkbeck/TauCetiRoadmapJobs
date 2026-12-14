# FIX-PKG-LengthSpacesAndPointedLimitsDictionary~2

This round repairs the package against the review REV-PKG-LengthSpacesAndPointedLimitsDictionary.
That review has one finding (F01, also called R01 in its summary and adversarial table), three small
corrections (C01–C03), two format notes (N01–N02) and one question for the author. There is one
review, so plain ids are used. All six items are verified and applied; none is disputed.

## F01 (P2) — applied

`Suggested.lean` now states the sphere headline's metric half: `AngleSphere n` (the unit sphere of
`ℝⁿ`) with `AngleSphere.instMetricSpace` (the angle metric, fully proved), and
`exists_equiv_euclideanCone_angleSphere`: `o ↦ 0`, `[r, u] ↦ r·u` is a bijection onto `ℝⁿ` carrying
`coneDist` to the Euclidean distance. The measure half moves from the Summary's headlines to the
Layer 3 guide.

Verified. For `n = 1`, `d([r, 1], [s, −1]) = √(r² + s² + 2rs) = r + s = |r·1 − s·(−1)|`. For
`n = 2`, `r = 3`, `s = 4` and `u ⊥ v`, `coneDist = √(9 + 16 − 0) = 5 = ‖(3, 0) − (0, 4)‖`. For
`n = 0` both sides are a point. Angles lie in `[0, π]`, so the truncation `min(π, ·)` is inactive
here. The chordal metric would make the theorem false (`2 sin 1 ≈ 1.683 ≠ 2`, 3.1 Checks), so the
statement separates the two metrics, as the review wanted.

The measure half was a Check of 3.4, not a headline. It is Mathlib's
`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd` read through the isometry, and it
fails at `n = 0` (the cone measure is `0`, Lebesgue measure on `ℝ⁰` is `δ₀`). Stating it would need
new definitions (a measure on `AngleSphere n` and the cone measure of 3.4) only to restate that
Mathlib theorem. Tau Ceti has `MeasurableSpace (Option X)`
(`TauCeti/MeasureTheory/MeasurableSpace/Option.lean`, line 30), so "no carrier" would not be a
true reason. I therefore took the review's second option for this half: the Summary keeps the
metric statement as a headline, and the guide to Layer 3 states the measure identity as an example
of its cone measures.

The instance's last field uses Mathlib `InnerProductGeometry.eq_of_angle_eq_zero_of_norm_eq`
(`Geometry/Euclidean/Angle/Unoriented/Basic.lean`, line 362). A probe replacing the new theorem's
`sorry` by `first | rfl | simp | infer_instance | exact?` leaves it unsolved. A scratch
`example … : dist a b = InnerProductGeometry.angle a.val b.val := rfl` confirms the instance's
distance.

The same statement occurs in other places, and they now agree:
- the Summary's cone headline;
- the module docstring's headline list;
- 3.1, API: the sphere bullet names `AngleSphere` and `AngleSphere.instMetricSpace`, and the isometry
  bullet names `exists_equiv_euclideanCone_angleSphere` and the case `n = 0`;
- 3.1's *Needs* line and `## Exact supplier contracts`: they add `EuclideanSpace`, `Metric.sphere`,
  `InnerProductGeometry.angle` and `InnerProductGeometry.eq_of_angle_eq_zero_of_norm_eq`.

3.4's Check on spheres is unchanged.

## C01 (small correction) — applied

3.5, API: "for compact `Z` the vertex is regular exactly when `C(Z)` is isometric to `ℝⁿ`" →
"… the vertex is regular of dimension `n` exactly when …".

Verified on two cases. For `Z = ∅` both
sides hold exactly when `n = 0`. For a circle of length `π` with `n = 2` both fail (`S(o, ε)` has
diameter `√2·ε < 2ε`). A search of the README found no other unqualified "regular".

## C02 (small correction) — applied

3.1, first Check: the witness now refutes only the map `[r, u] ↦ r·u`. A new sentence excludes
every isometry by 3.2's length criterion: chordal curves exceed their chord (`< π`; none joins `±1`
when `n = 1`), so the cone is not a length space, unlike `ℝⁿ`. 3.1's *Needs* line and Dependencies
name 3.2.

## C03 (small correction) — applied

Downstream consumers: every "use(s)" and "cites" → "would use", "would cite". This covers the
Ricci-limit, instanton, positive-mass, shrinker, sub-Riemannian, quantitative-homotopy and
polyhedral clauses. A search of main's READMEs, the open heads and the board found no such
roadmap citing this one. PositiveMass and RicciFlow mention no pointed Gromov–Hausdorff limit.

## N01 (format note) — applied

Module docstring, Conventions: added that `EuclideanCone` carries no `MetricSpace` instance, because
its metric property is the theorem `exists_metricSpace_euclideanCone`. A statement about the cone
quantifies over a structure whose distance is `coneDist` (as `properSpace_euclideanCone_iff` does),
or uses `coneDist` itself (as `exists_equiv_euclideanCone_angleSphere` does).

## N02 (format note) — applied

`sources.toml` `cited_for` changes:
- gms-convergence drops 2.3;
- sun-zhang-collapsing drops 1.2 and 2.1.

The same pattern, found by a script that matches each section's citations against its list:
- bgm-degrees drops 4.2;
- abb-subriemannian drops "Scope and ownership";
- sun-zhang-collapsing (Lemmas 2.2–2.3) and mohsen-tangent-groupoid (Theorem A) add it.

## Question for the author (not a finding)

The review asked about the second API bullet of 1.1: does it mean Dong–Song's literal
`ε`-approximations, and if so, what is the argument? The bullet claimed an equivalence for
arbitrary spaces. I could not prove that equivalence either, so the bullet now states only what is
proved:
- Dong–Song's approximations use `R = 1/ε` and ask that the whole ball `B(q, 1/ε)` lie within `ε`
  of the image of `B(p, 1/ε)` (Dong–Song §2.3, `dong-song-pmt` lines 239–252);
- convergence in their sense implies convergence in the sense of 1.1;
- the converse holds when `Y` is a length space.

Proof of their sense ⇒ 1.1, for arbitrary spaces. Given `R` and `ε`, take an `ε′`-approximation
with `ε′ < min(ε/2, 1/(R + 1))`. Its distortion is `< ε′ ≤ ε` on `B̄(p, R) ⊂ B(p, 1/ε′)`. A point
`y ∈ B̄(q, R − ε)` is within `ε′` of some `f(x)`, and
`d(x, p) ≤ d(y, q) + 2ε′ ≤ R − ε + 2ε′ ≤ R`.

Proof of 1.1 ⇒ their sense, for a length space `Y`. Fix `ε′ = δ/2` and `ρ = 1/ε′`. Take an
`(ρ + 1, η)`-approximation with `η < ε′/10`. A point `y` with `d(y, q) ≥ ρ − 4η` is first replaced
by a point `y′` on an almost minimizing curve from `q`, with `d(y′, y) ≤ 5η` and
`d(y′, q) < ρ − 4η`. An approximant `x` of `y′` has `d(x, p) < ρ` and `d(f x, y) < 7η < ε′`.

The difficulty in the general case is that the radius must avoid the boundary. Take
`X_i = {p, x_i}` with `d = a + 1/i` and `Y = {q, y}` with `d = a`. At `ρ = a + 1/(2i)` the point
`y ∈ B(q, ρ)` has no approximant inside `B(p, ρ)`, although other radii work. The 1.1 *Needs* line
and the Layer 1 Dependencies now name Tau Ceti's length spaces for this comparison.

## Adversarial pass (new or changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `AngleSphere.instMetricSpace` is a metric | `n = 0`; `n = 1`, `±1`; `n = 2`, `e₁, e₂, −e₁` | empty type; `angle(1, −1) = π`, `angle(1, 1) = 0`; `π ≤ π/2 + π/2` | holds; `angle = 0` forces equality on unit vectors | new, fully proved |
| `exists_equiv_euclideanCone_angleSphere` | `n = 0, 1, 2`; vertex; chordal metric | point = point; `r + s` both sides; `5 = 5`; `‖0 − r u‖ = r`; chordal `1.683 ≠ 2` | true for the angle metric, false for the chordal one | new theorem |
| bijectivity of `[r, u] ↦ r·u` | `x = (3, 4)`; `x = 0` | `[5, (0.6, 0.8)]`; vertex | onto, injective by uniqueness of polar form | new theorem |
| measure half (now an example in the Layer 3 guide) | `n = 0`; `n = 1`; `n = 2` | cone measure `0` vs `δ₀`; two rays of mass `1`·Leb give Leb on `ℝ`; unit ball `2π·½ = π` | needs `n ≥ 1`, kept | moved out of the headline list |
| 3.5 vertex regular of dimension `n` ⇔ `C(Z) ≅ ℝⁿ` | `Z = ∅`, `n = 0, 1`; circle of length `π`, `n = 2`; `S¹`, `n = 2` | both true / both false; diameter of `S(o, ε)` is `1.414ε` vs `2ε`, both false; `C(S¹) = ℝ²`, both true | holds with the dimension | C01 |
| 3.1 Check: chordal cone not isometric to `ℝⁿ` | `n = 1`; `n = 2`, `θ = π/2` and `θ = π` | no curve, infimum `∞ ≠ 2`; chord `1.414` vs arc `1.571`; chord `2` vs arc `π` | criterion of 3.2 fails, not a length space | C02 |
| 1.1 Dong–Song ⇒ 1.1 | `R = 5`, `ε = 0.2`, `ε′ = 0.09` | `d(x, p) ≤ 4.8 + 0.18 = 4.98 ≤ 5` | holds for arbitrary spaces | bullet restated |
| 1.1 1.1 ⇒ Dong–Song, length `Y` | `Y = ℝ`, `X_i = (1/i)ℤ`, `ε′ = 0.1`, `ρ = 10`, `y = 9.99` | `y′ = 9.99 − 5η`, approximant within `1/(2i)`, inside `B(0, 10)` | holds | bullet restated |
| 1.1 boundary effect, non-length `Y` | `{p, x_i}` at `a + 1/i`, `{q, y}` at `a`, `ρ = a + 1/(2i)` | `y ∈ B(q, ρ)`, `x_i ∉ B(p, ρ)` | that radius fails, another works | no general claim made |
| Downstream consumers | search of main, the open heads and the board | `0` roadmaps cite this one | "use" false, "would use" true | C03 |
| `cited_for` lists | script over the README's sections | 7 mismatches across 5 sources (above) | lists now match the citations | N02 |

## Checks

- **Elaboration.** `lake env lean` on `Suggested.lean`, run from the content checkout, gives ten
  warnings `declaration uses 'sorry'` and nothing else; the exit status is 0. The ten are the nine
  earlier theorems and `exists_equiv_euclideanCone_angleSphere`. The `TauCeti.*` imports were
  already built.
- **`#check @name` file.** A scratch copy of `Suggested.lean` has `#check @…` for all 28
  declarations and `#min_imports`. The elaborated types of the 25 earlier declarations are
  unchanged.
  - The new types are `AngleSphere : ℕ → Type` and
    `AngleSphere.instMetricSpace : (n : ℕ) → MetricSpace (AngleSphere n)`.
  - `exists_equiv_euclideanCone_angleSphere` has type
    `∀ n, ∃ e, e none = 0 ∧ (∀ r u, e (some (r, u)) = ↑r • ↑u.val) ∧ ∀ a b, dist (e a) (e b) = coneDist a b`.
    It has no section binders, and its type matches README 3.1.
  - The four declarations of Layer 5 whose fibrewise `IsTopologicalAddGroup` and
    `ContinuousConstSMul` binders are thinned are untouched; as the review found, their types do
    not use those binders.
- **Imports.** Two new imports: `Mathlib.Analysis.InnerProductSpace.PiL2` and
  `Mathlib.Geometry.Euclidean.Angle.Unoriented.TriangleInequality`. `#min_imports` would put
  `…Angle.Unoriented.Basic` in place of `PiL2`, and
  `Mathlib.MeasureTheory.Measure.Haar.OfBasis` in place of the two Lebesgue modules. The header is
  kept, as both are modules the file uses.
- **Dependency check** (`gate --depcheck … --movable`): no UPWARD or CYCLE line. Output:

      depcheck: 24 roadmaps, 100 edges, 0 problem(s)

- **Scratch gate.** I ran it on a git copy, with the base holding the unedited README and Lean file
  and the head holding the edited ones:

      gate LengthSpacesAndPointedLimitsDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

- **Citations.** `roadmaps resolve` on the README found no cross-roadmap citation and no Lean name
  that resolves nowhere. I opened each new library name at the pin myself.
- **Unchanged files.** `additions.json` stays `{"additions": []}`. `design/plan.json` is unchanged,
  and no supplier gap is declared. No new source was needed, so no `needs-references.toml` was
  written.
- **Cross-roadmap citations.** None of the changed sections (Summary, 1.1, 3.1, 3.5, Downstream
  consumers) cites another roadmap.

## For the maintainer

- There are three new Lean names: `AngleSphere`, `AngleSphere.instMetricSpace` and
  `exists_equiv_euclideanCone_angleSphere`, all in the namespace
  `TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary`. No existing name changed, and no other
  roadmap cites this package.
- Ownership of the angle-metric sphere. The README's Scope already owned "the angle metric of the
  round sphere". No roadmap on main, no board package and none of the open heads I searched declares
  a metric space structure on the sphere by angles. MapProjections (an open pull request, not in the
  merge order) uses `InnerProductGeometry.angle` only as its convention for great-circle distance.
- The Summary's cone headline now asserts the metric identification only. The measure
  identification stays true, but as a Check (3.4) and an example in the guide to Layer 3.
