# PKG-SymplecticContactAndFloerTopologyDictionary

The accepted design (10 layers, 39 targets, 5 planned own sections) is written out as
`packages/SymplecticContactAndFloerTopologyDictionary/README.md`, with `Suggested.lean`,
`metadata.toml` (`topic = "math.SG"`, `core = true`: symplectic and low-dimensional topology is
geometry and topology) and `additions.json`. `sources.toml` is unchanged: the package cites no work
and no locator the manifest does not already record (35 entries, 30 certified, 5 uncertified;
checked that AAO14, HK19 and GH18, which the Lean docstrings cite, carry those locators).
`design/plan.json` is untouched (`validate_plan` gives `[]`; `design_summary`: 10 layers, 39
targets, 155 tests, 5 gaps).

The README is the design README with the changes listed below; every target, Check and example of
the design stays.

## Changes from the accepted design

- **Review notes applied.** C01 of the accepting review: the Morse–Bott sentence of §9.1 now gives
  all three conditions of Lin18 Chapter 2, Definition 1.2 (submanifolds closed, connected and
  finite-dimensional; entirely reducible or irreducible; invertible normal Hessian; for a reducible
  one, blow-down a Morse–Bott critical submanifold of the reducible locus over which the blow-down
  restricts to a fibration), and says that KLMM26 Definitions 3.6 and 3.8 state the condition before
  blowing up, on `B*(Y, s)` and on `B^red(Y, s)` (read at Lin18 lines 1246–1255, KLMM26 lines
  1364–1371 and 1444–1449). The `ℂP^{m−1}` Check of §9.1 now verifies the third condition (its
  blow-down is the nondegenerate point `[B, 0]`). N01: the front of the negative-control Check of
  §5.3 is written `¾|x − x₀|^{4/3}`.
- **The review's question on the end goal.** The filed "Why it matters for the library" does not
  open with an end goal; it counts papers that use the definitions. No consumer roadmap is named in
  the filed text, the plan or the design. So the Summary names no end goal (as the brief asks
  when none is given), and the review proposed none either.
- **Summary.** The clause "a shared vocabulary that no single roadmap holds" was a sweeping claim
  about the project and is dropped. The first headline bullet now states the theorem the layers
  state (every generalized closed characteristic on `∂Ē(a)` has action `m a_j`, `m ≥ 1`; the
  coordinate circle has action `a_j`; so `c_EHZ(Ē(a)) = min_j a_j`).
- **Lean names in the README.** §1.1 names `closedEllipsoid`; §2.1 names
  `IsGeneralizedClosedCharacteristic`, `closedCharacteristicAction` and states the theorem
  `exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid` in prose with a route; §2.2 names
  `ehzCapacity` and states `ehzCapacity_closedEllipsoid` with its route. §2.1's Needs line gains
  §1.1 and Mathlib `AbsolutelyContinuousOnInterval`.
- **"Belongs in" sentences** for the five own sections planned as gaps (brief, Writing an
  addition, rule 2): §4.1 in CharacteristicClasses layer C2 after its §2.3; §4.2 in
  EmbeddedContactHomologyDictionary Layer 1 beside its §1.4; §8.1 in AlgebraicTopology Layer 6
  beside its §§6.4–6.5; §10.1 with the topological dynamics of continuous flows, beside Mathlib's
  `Flow` and Tau Ceti's exit times; §10.2 in GeneralizedCohomology Layer 2 beside its §2.4. The
  Scope paragraph that says where they belong is kept.
- **Scope.** The paragraph "Not owners of anything here: … has no three-dimensional Floer theory"
  made negative claims about named roadmaps; it is restated positively (what each neighbour's notion
  is and which section here compares with it). SeibergWittenTheory's README is titled
  "four-dimensional Seiberg–Witten theory" and lists three-dimensional monopole Floer theory as not
  in scope (its line 1521), which the new sentence matches.
- **Duplication sweep** (next section): Tau Ceti citations added in Convention 5 and §§4.1, 5.1,
  7.1, 8.2, 8.3, in Scope and in `### From Tau Ceti`; Mathlib contracts gain
  `AbsolutelyContinuousOnInterval`, `intervalIntegral` and `HasDerivAt`.
- **Form.** Ten code spans that ran across a line break were rejoined onto one line (the full gate
  read `X_{hS¹} = ES¹ ×_{S¹} X`, split over two lines in §2.3, as TeX). Pure reflow.

## Headline theorems

The roadmap is a dictionary; its headline facts are the three the Summary names.

| headline | status |
|---|---|
| For finite `a_j > 0`, every generalized closed characteristic on `∂Ē(a)` has action `m a_j` (`m ≥ 1`), and `c_EHZ(Ē(a)) = min_j a_j` (§§2.1–2.2) | **stated**: `exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid`, `ehzCapacity_closedEllipsoid`, with the definitions `closedEllipsoid`, `IsGeneralizedClosedCharacteristic`, `closedCharacteristicAction`, `ehzCapacity` |
| For a gauge transformation `u : Y → S¹`, `L(u·x) − L(x) = 2π²([u] ∪ c₁(s))[Y]` (§8.4) | **not statable at the pins**: Tau Ceti has `Spinᶜ` structures as principal bundles in every rank with their determinant lines (`TauCeti.SpinCStructure`, `TauCeti.SpinCStructure.determinantLine`) and Dirac operators of Clifford-compatible connections (`CovariantDerivative.diracOperator`), but its spinor bundles are the rank-four half-spinor bundles (`TauCeti.SpinCStructure.halfSpinorBundle` takes `SpinCStructure F E 4`), and no connection induced on a determinant line was found under `Geometry/Manifold/VectorBundle/CovariantDerivative`. The functional has no carrier without a long hand-built encoding |
| No irreducible trajectory leaves a boundary-stable reducible critical point or arrives at a boundary-unstable one (§9.2) | **not statable at the pins**: needs the blown-up configuration space of §8.5 (a Hilbert manifold with boundary over Sobolev completions of three-dimensional `Spinᶜ` configurations) and the perturbed blown-up gradient; none is at the pins, for the reason of the previous row |

Other deep statements in the README (nonsqueezing, the agreement `c_EHZ = c_HZ = c_SH` on convex
bodies from AAO08/AK22, `∂² = 0` and invariance of the Floer invariants, existence of index pairs)
are cited theorems of papers that the dictionary does not prove. They are not its headlines, and
the Lean file does not state them.

## Elaboration

`lake env lean` on the absolute path of `Suggested.lean`, run from the content checkout: no
errors; exactly **2** warnings, both `declaration uses `sorry`` (lines 104 and 112, the two
theorems); no other message. Imports are four Mathlib modules (`PiL2`, trigonometric `Basic` for
`Real.pi`, `AbsolutelyContinuous`, `IntervalIntegral.Basic`); `#min_imports` on a draft with a bare
`import Mathlib` suggested `Mathlib.Analysis.CStarAlgebra.Module.Constructions`,
`Mathlib.Analysis.LocallyConvex.AbsConvexOpen` and `Mathlib.MeasureTheory.Function.AbsolutelyContinuous`;
the header uses the modules the file plainly needs instead, and it elaborates. No `set_option`, no
sorry'd data, no `example`.

Binder check: a scratch copy with `#check @` for all six declarations was elaborated once. Every
type carries its binders in its own signature: `{ι} [Fintype ι]` on all; the two theorems carry
`(ha : ∀ j, 0 < a j)`; `ehzCapacity_closedEllipsoid` carries `[Nonempty ι]`; the hypothesis
`IsGeneralizedClosedCharacteristic (closedEllipsoid a) γ T` is explicit. They match the README
statements ("finite `a_j > 0`", "`n ≥ 1`"). Nothing changed after the check.

The Lean definitions accept any set `K ⊂ ℂⁿ` and any finite index type `ι`; §§2.1–2.2 say so
("Both accept any set `K`; the roadmap uses them for convex bodies"). The closed ellipsoid is
defined for real `a`, used with `a_j > 0`; §1.1 says the Lean name is the finite positive case.

## Duplication sweep and removals

By object, against main, the open roadmap pull requests (`roadmaps grep --readme-only`) and the
pinned libraries (grep of the sources; `#check` where the module is built).

| object | found | action |
|---|---|---|
| `Λ` recovered from its front by `y = dz/dx` (§5.1, was in "states, to be proved") | Tau Ceti `TauCeti.eq_of_isHorizontalMap_innerProductContactForm_of_codiscrete`, `TauCeti.isHorizontalMap_innerProductContactForm_graph_iff` (`Geometry/Contact/Standard/Front.lean`) | **removed** from the statements to be proved; cited where §5.1 uses it, and in Scope and `### From Tau Ceti` |
| `α₀ = dz − y dx` (Convention 5) | Tau Ceti `TauCeti.innerProductContactForm` for `V = ℝ` (`dz − p dq`); `TauCeti.standardContactForm` is `dz − x dy` | cited, with a two-term witness telling the two forms apart |
| Euler number of a closed surface as a signed count (§4.1, first Check) | `TauCeti.VectorBundleOrientation.evalFundamentalClass_eulerClass_eq_sum_sign` | cited as the closed case; §4.1 (with boundary) stays this roadmap's |
| `ℂⁿ` the completion of its unit ball (§7.1, first Check) | `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall` (`Geometry/Symplectic/Liouville/Ball.lean`) | cited in §7.1's prose; the Check stays |
| Spinᶜ structures (§8.2) | `TauCeti.SpinCStructure` (principal-bundle form, every rank), `TauCeti.SpinCStructure.determinantLine` | compared in §8.2; the Clifford-module form, in which connections and Dirac operators are written, stays |
| Dirac operator `D_B` (§8.2) | `CovariantDerivative.diracOperator`, `CovariantDerivative.IsCliffordCompatible` | cited in §8.2 and on its Needs line |
| Global Coulomb projection (§8.3) | `TauCeti.SmoothForm.existsUnique_codifferential_sub_mextDerivₗ_eq_zero` (smooth one-forms) | cited for smooth configurations, applied to `−i a`; the Sobolev statement stays with LM18 §3.2 |
| Gromov width, cylindrical capacity, Ekeland–Hofer, Fadell–Rabinowitz, ellipsoid embedding function, infinite staircase, Maslov potential, Chekanov–Eliashberg algebra, merodromy, disk surgery, Conley index, Chern–Simons–Dirac, blown-up configuration space, Seiberg–Witten Floer homotopy type | no match on main or in any open roadmap pull request (README grep); no Tau Ceti declaration (grep for `gromovWidth`, `EkelandHofer`, `FadellRabinowitz`, `Chekanov`, `merodrom`, `IsolatedInvariant`, `indexPair`, `ChernSimons`) | owned here |
| rational homology sphere | used as a hypothesis only (AlgebraicTopology, CombinatorialHeegaardFloer, GraphManifolds, HeegaardFloer, RiemannianGeometry on main; open heads likewise); no Tau Ceti declaration | §8.1 owned here, with its "belongs in" sentence |
| relative Euler numbers, weighted links | SurfacesInFourManifolds §2.4 (normal bundles), EmbeddedContactHomologyDictionary §§1.3–1.4, 3.1 (three-manifolds; open PR) | the design's comparisons kept; §§4.1–4.3 are the general forms |

No target was deleted outright: the only removal is the clause of §5.1's "states, to be proved"
list that Tau Ceti proves.

## What the README could not support

Nothing it states lacks a supplier: the five statements the design found missing from suppliers
are own sections (§§4.1, 4.2, 8.1, 10.1, 10.2), each with its "belongs in" sentence. What the
README cannot do is make two of its three headline facts checkable in Lean at the pins (see
Headline theorems).

## Notions moved down from later roadmaps

None. Every supplier cited is on main or earlier in the merge order (EmbeddedContactHomologyDictionary
is directly above this roadmap in `ORDER.txt` and is read at the head of its open pull request).

## Additions

`additions.json` has five records, one per planned gap, each with this roadmap as supplier and no
unit file (the plan's `gaps` name this roadmap as supplier for §§4.1, 4.2, 8.1, 10.1, 10.2; the
accepted design states them here). `additions.package_problems` gives `[]`. No other roadmap's
folder is changed.

## Adversarial pass

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `closedEllipsoid a` (§1.1) | `n = 1`, `a = 1`; `a = (πr², πr²)`; radii model `{Σ|z_j|²/a_j² ≤ 1}` | disc of radius `π^{−1/2}`, area `1 = a`; `Σ|z_j|²/r² ≤ 1`, the ball `B(r)` of Convention 3; radii model gives area `π` for `a = 1` | areas, as Convention 3 | none |
| `IsGeneralizedClosedCharacteristic` (§2.1) | circle `r e^{2πit/T}` on the disc; reversed circle; constant loop; `T ≤ 0`; `ι` empty | `γ̇ = I·(2π/T)γ`, `Re⟨(2π/T)γ, y − γ⟩ ≤ (2π/T)(r|y| − r²) ≤ 0`; reversed: `v = −(2π/T)γ`, at `y = 0` the pairing is `(2π/T)r² > 0`, excluded; constant excluded by `exists_ne`; `T ≤ 0` by `period_pos`; `ι` empty: `frontier univ = ∅`, no loop | orientation pinned to `J N_K` | none |
| `closedCharacteristicAction` (§2.1) | circle once and twice around | `½∫₀ᵀ (2π/T)r² dt = πr²`; frequency doubled: `2πr²` | positive, period-dependent as intended | none |
| `ehzCapacity` (§2.2) | `Ē(1, 2)`; `B̄(r)`; `K = ℂⁿ` | actions `1, 2, 2, 3, …`, infimum `1`; `πr²`, the §2.2 Check; `ℂⁿ` has empty frontier, `sInf ∅ = 0` (junk, outside convex bodies) | agrees | none |
| `exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid` | `Ē(1, 2)` loop with both coordinates nonzero; `Ē(1, √2)`; route identity | closes iff `σ(T) ∈ ℤ ∩ 2ℤ`, action `2 = 1·a₂ = 2·a₁`; `ℤ ∩ √2ℤ = {0}`, only coordinate iterates; `⟨∇q(z), z⟩ = Σ(2π/a_j)|z_j|² = 2q = 2`, `A = ½∫ s·2 = σ(T)` | true; `σ(T) > 0` because `σ ≡ 0` makes `γ` constant | none |
| `ehzCapacity_closedEllipsoid` | `Ē(1, 2)`; ball; coordinate circle; `ι` empty | `⨅ = 1`; `|z_{j₀}|² = a/π`, `q = 1`, period `a`, action `a`; ball `πr²`; empty `ι` excluded by `[Nonempty ι]` (both sides would be `0`) | true | none |
| Convention 5 witness | `∂_x` at `(0, 1, 0)` | `α₀ = 0 − 1·1 = −1`; `dz − x dy = 0 − 0 = 0`; Tau Ceti `w − ⟪p, u⟫` at `p = 1`, `u = 1`: `−1` | distinguishes the two Tau Ceti forms | added |
| §4.1 closed case | Tau Ceti statement read at the pin | compact boundaryless base, rank = dimension, surjective linearization at the finitely many zeros, sign sum | matches the first Check | added citation |
| §5.1 recovery from the front | standard unknot `(cos θ, −(3/2)sin 2θ, sin³θ)` | `x′ = −sin θ` vanishes only at `θ = 0, π` (codiscrete); strand `f = ±(1 − x²)^{3/2}` gives `y = f′ = ∓3x(1 − x²)^{1/2}`, the §5.1 Check | hypotheses of the Tau Ceti theorems met for front-generic `Λ` | statement removed, cited |
| §5.3 negative control (N01) | `t = ±1` with `x − x₀ = t³` | `t⁴ = 1 = |±1|^{4/3}`; `(−1)^{4/3}` has no single real reading | absolute value correct | applied |
| §7.1 ball completion | `ω₀` on `ℂ` at `x = 1`, `v = i` | `½ Im⟨1, i⟩ = ½`; `λ₀ = ½(x dy − y dx)` on `∂_y` at `(1, 0)`: `½`; field `x/2`: `ι_Z ω₀ = ½ω₀(x, ·) = λ` | Convention 7 sign | added citation |
| §8.2 Tau Ceti comparison | signatures read at the pin | `SpinCStructure F E n` for `n ≥ 1`; `determinantLine (s : SpinCStructure F E n)`; `halfSpinorBundle (s : SpinCStructure F E 4)` | statement accurate | added |
| §8.3 Coulomb citation | `a = i b`; `a = i dh` on `S³` | `d*(a − d(ig)) = i d*(b − dg) = 0`, `∫ ig = 0`; `g = h − mean h`, projection `0` | `f = i g`, as written | added |
| §9.1 Morse–Bott (C01) | Lin18 Def. 1.2; KLMM26 Defs. 3.6, 3.8; `ℂP^{m−1}` over `[B, 0]` | three conditions there, three here; KLMM26 on `B*` and `B^red` before blow-up; blow-down of `ℂP^{m−1}` is one nondegenerate point, a trivial fibration | agrees | applied |
| Summary headline 1 | the §§2.1–2.2 statements | same hypotheses `a ∈ (0, ∞)ⁿ`; conclusion `m a_j`, `m ≥ 1`, and `min_j a_j` | agrees | reworded |
| Scope rewrite | SymplecticFieldTheory §§0.3, 0.5 headings; §7.2 last sentence; SeibergWittenTheory title and line 1521 | "free supercommutative algebra", "odd derivations of the orbit algebra"; "polygons of FukayaTheory §2.2 … are the compact case"; "four-dimensional Seiberg–Witten theory", three-dimensional monopole Floer theory not in scope | statements true | reworded |
| "belongs in" sentences | headings of the named layers on main / at the open head | CharacteristicClasses `## C2: Thom, Euler and Gysin theory` with §2.3; ECH dictionary `## Layer 1: Stable Hamiltonian structures, orbits and relative classes` with §1.4; AlgebraicTopology `## Layer 6: cohomology, products, and manifold duality` with §§6.4–6.5; GeneralizedCohomology `## Layer 2: A concrete spectral model and represented theories` with §2.4 | ids and titles exist | added |

Context (adversarial item 2): the only section variables are `{ι} [Fintype ι]`, and the `#check`
output shows them on every declaration.

## Dependency check

```text
depcheck: 85 roadmaps, 342 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. (An earlier run the same hour printed 84 roadmaps and 336 edges;
the counts drift as the open-head index refreshes.)

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EmbeddedContactHomologyDictionary (#6433 at ad50762)
sections: 0 finding(s) against 88af0cff5a99 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate on a scratch clone of content main with the package's three files added (`gate <clone>
SymplecticContactAndFloerTopologyDictionary --base <content HEAD>`): every count `0`, `OK`.
`roadmaps resolve` on the README: no cross-roadmap citation and no `TauCetiRoadmap` Lean name
found nowhere. Every library name the README backticks was found at the pin by declaration grep
(script output kept in scratch), and the built ones were `#check`ed.

## Ownership against open pull requests

Checked with `roadmaps grep` over the open heads and main (table above) and `roadmaps overlaps`
(no open pull request changes this roadmap; none drops a cited id). The closest roadmaps by
vocabulary (EmbeddedContactHomologyDictionary, WrappedFukayaCategoriesDictionary, HeegaardFloer,
DGFloer, BauerFurutaInvariants) were compared in the design rounds; the Scope section keeps those
boundaries.

## Filed text

| filed section | README | status |
|---|---|---|
| Gromov width | §1.3 | reworded (as the accepted design: absolute and relative widths; "the smallest one" is the Check `w ≤ c`; the upper bound on `Z(r)` stays cited) |
| Cylindrical capacity | §1.4 | reworded ("the largest one" is the Check `c ≤ c_Z`) |
| Hofer–Zehnder capacity | §1.5 | reworded (compared with Tau Ceti's `contractibleHZCapacity`; CHLS07's simple-Hamiltonian variant beside it) |
| Ekeland–Hofer–Zehnder capacity | §§2.1–2.2 | moved (generalized closed characteristics to §2.1); filed Checks carried; this package adds the Lean statements of the ellipsoid value |
| Ekeland–Hofer capacity | §§2.3–2.5 | reworded (index and `Γ_H` in §§2.3–2.4; pseudo-index as `inf_h ind_FR(ξ ∩ h(S⁺))` with the filed `h(ξ) ∩ S⁺` beside it) |
| Ellipsoid embedding function | §3.1 | same |
| Full filling | §3.2 | reworded (a supremum of volumes) |
| Infinite staircase | §3.3 | reworded (the filed definition is "staircase-shaped", CGHMP Definition 1.2 beside it) |
| Stabilized ellipsoid embedding function | §3.4 | same |
| Relative first Chern number | §§4.1–4.3 | reworded (any complex bundle over any manifold; the filed cases are instances); this package adds the Tau Ceti closed-case citation and the "belongs in" sentences of §§4.1–4.2 |
| Maslov potential | §5.3 (strands in §5.1) | corrected: F01 of the round-10 review (a function on `Λ` minus its cusp points, not on the front minus its cusps; filed "generic front" kept as front-generic). Filed wording: "a function from the front minus its cusps to ℤ, or to ℤ/2r …, constant on each strand". This package changes only the form `|x − x₀|^{4/3}` in a Check (N01) |
| Legendrian contact differential graded algebra | §5.4 | corrected: F03, F04, F09 of the first review (a base-pointed potential with even jumps; filed: "base points … and a Maslov potential"); front-generic and no chord at a cusp point as in FIX-DESIGN~12 |
| Lagrangian disk surgery | §6.2 | reworded (the local model written out; existence and isotopy cited) |
| Microlocal merodromy | §6.3 | corrected: F01 of reviews 8 and 9 (filed: "the merodromies along relative cycles dual … to a basis of compressing curves give the cluster A-coordinates"; new: a cited theorem, CW Theorem 1.1, for the canonical filling of a complete grid plabic graph) |
| Liouville manifold | §7.1 | as the accepted design (its DESIGN report row "corrected": filed Check 4's `T*U` over open `U` replaced by `T*[−n, n]` in `T*ℝ`; "exhausted by Liouville domains" kept as a Check that fails for symplectizations); this package adds the Tau Ceti ball citation |
| Pseudoholomorphic polygon | §7.2 | reworded (filed Checks 1–4 carried) |
| Lagrangian brane | cited: WrappedFukayaCategoriesDictionary §6.1 with §§5.1–5.3 | as the design; differences recorded in the DESIGN report |
| Lagrangian Floer cochain complex | cited: WrappedFukayaCategoriesDictionary §§6.2–6.5 and HeegaardFloer §5.2 | as the design |
| Blown-up configuration space | §8.5 | corrected: F05 of the first review (filed "closed oriented Riemannian 3-manifold … acts freely"; new: connected `Y`, and the product over components for disconnected `Y`) |
| Moduli space of Seiberg–Witten trajectories | §§9.1–9.2 | corrected: F05 of the first review (`Y` connected in Layer 9); this package completes the Morse–Bott sentence of §9.1 (C01 of the accepting review) |
| Monopole Floer chain complex | §9.3 | corrected: F05 of the first review (`Y` connected); filed Check 1 as the accepted design has it (the `∂^u_s` term kept) |
| Monopole Floer homology | §9.4 | corrected: F05 of the first review (`Y` connected; completed groups added beside the filed ones) |
| Seiberg–Witten Floer homotopy type | §10.3 | corrected: F03 of review 8 (filed "ℤ/p-actions preserving s and g"; carried for every `p`, the action preserving the orientation, `g` and the class of `s`, with a chosen splitting of `G_s`) |
| Chern–Simons–Dirac functional | §8.4 | corrected: C01 of review 2 (filed Check 1 "for flat B₀"; new "`F_{B₀^t} = 0`") |
| Seiberg–Witten configuration space | §§8.2–8.3 | corrected: F05 of the first review (stabilizers for connected and disconnected `Y`); this package adds the Tau Ceti comparisons of §8.2 and the Coulomb citation of §8.3 |
| Rules for this roadmap | whole README | same, except the rule on `Suggested.lean` ("declares the definitions that the pinned libraries can already express, and the checks as statements where they are short"): carried in the form the brief binds, so `Suggested.lean` states the headline theorems with only the definitions they need, and Checks stay in the README |

## Beyond the filed text

Unchanged from the design report, plus this package's additions: the Lean statements of the
ellipsoid value (§§2.1–2.2) and the route sentences that go with them; Convention 5's witness
separating `dz − y dx` from `dz − x dy`; the Tau Ceti comparisons in §§4.1, 5.1, 7.1, 8.2, 8.3; the
"belongs in" sentences of §§4.1, 4.2, 8.1, 10.1, 10.2. No new source is cited.

## Doubts about the filed text

The twelve doubts of the design report stand (staircase notions, Liouville exhaustion and Check 4,
monopole Check 1, pseudo-index conventions, the relative Euler number's Needs, the Gromov width's
Needs, the unused generalized Dehn twist, SymplecticFieldTheory §6.1, the sign in `∂a = 1 + t^{±1}`,
the merodromy form, the Conley index "no roadmap owns it", the integral signs of KM07). Nothing new
from this package.

## Not verifiable here

- EH90, FR78, Che02, HZ94 and KM07 stay uncertified (cited by locator); no new request was made, and
  `needs-references.toml` was not written.
- Whether Lin18's third Morse–Bott condition follows from the other two (the accepting review left
  it open) is not decided; the README now states all three as Lin18 does.
