# FIX-RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2

Both red-team passes of round 2 (RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2a and ~2b) accept
the roadmap and list no R or F finding. Between them they list four small corrections and three format
notes. I checked each one against the README, the units and the suppliers on main. Each has a section
below, under its qualified id, with the corrections and notes that both passes raised settled once.
I dispute none.

## RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2a/C01, RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2b/C01 (small correction) — applied

Last Check of §4.2. Old: "has one end (third bullet)". New: "has one end (the bullet on truncations)".
The wording no longer depends on the position of the bullet.

Evidence. The repair of round 1 put a bullet first, so the bullets after "Prove" now run: orientation
clause, the cylinder is Calabi–Yau, decay of g and J, Truncations (one end), phase rotation. The
Truncations bullet is the fourth. I rechecked the other ordinal pointers of the README (lines 454, 550,
776, 829, 1055 and the ones the reviews list). Each is right.

## RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2a/C02 (small correction) — applied

§9.1. Old Needs line: no K3Surfaces section. New: adds "K3Surfaces §§1.1 and 2.1 (Kähler metrics on
analytic K3 surfaces and their simple connectivity)". The Layer 9 Dependencies sentence for §9.1 adds
"and K3Surfaces §§1.1 and 2.1". The first Check now argues: Kähler (§1.1), simply connected (§2.1), and
the holomorphic 2-forms are the sections of `K ≅ O`, spanned by a nowhere-degenerate section.

Evidence. The first Check of §9.1 ("A K3 surface is IHS with n = 1") uses two facts that the
definition (trivial canonical bundle, `H¹(O) = 0`) does not give. I opened K3Surfaces on main:
- §1.1 ("Holomorphic Picard classes and analytic K3 surfaces") builds a Kähler class on a compact
  complex surface with trivial canonical bundle and `H¹(O) = 0`.
- §2.1 ("Ricci-flat forms and the integral cup lattice") proves "simple connectivity of the K3
  surface".

K3Surfaces is on main and §9.3 already cites it, so no new roadmap edge arises.

## RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2b/C02 (small correction) — applied

Unit RiemannianGeometry 1.4 (`additions/riemannian-holonomy.md`), route of the converse. Old: §1.2
applied to `y ↦ T_y` directly. New: first, the field is smooth, since on a coordinate ball about any y₀
it is the transport of `T_(y₀)` along the coordinate segments from y₀ to y, a smooth family of paths
(SmoothBundlesConnections B5.0); then §1.2 applies.

Evidence. RiemannianGeometry §1.2 on main characterises a *given* tensor field as parallel when every
transport along every smooth path preserves it, so the field's smoothness has to come first.

The reviewer's wording used radial geodesics in a normal ball. I used coordinate segments instead, for
one reason: that route needs no exponential map. It needs only B5.0, whose list of results includes
"Smooth finite-dimensional path families give smooth transport in initial points and parameters". The
Needs line of the unit adds "SmoothBundlesConnections B5.0 (transport along smooth families of paths,
smooth in the parameters)". In that line I wrote the roadmap's name before each of its three ids, so no
tool can read an id as RiemannianGeometry's own.

## RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2b/N02 (format note) — applied

§9.7. Old: "the fibres over the points where f is a submersion form an open set of B". New: "the points
of B over which f is a submersion form an open set of B". The statement is unchanged.

## RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2a/N01, RT-RicciFlatManifoldsAndSpecialHolonomyDictionary~2b/N01 (format note) — not actionable in this package: which of two pull requests keeps the id C-1.6 is settled by the order in which they merge

Nothing changed. The overlap report confirms the clash. This package and SeveralComplexVariablesDictionary
(and its open pull request) both add a unit with the id C-1.6 to ComplexComparisonPartII. C-1.6 is
the next free id of that layer on main, and the worker's check refuses any other id for the unit. So no
edit here can settle the clash. The second pull request to merge renumbers its addition and its
citations, as both notes say.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| §9.1, first Check: a K3 surface is IHS, n = 1 | an analytic K3 surface S, compact connected with `K_S ≅ O_S`, `H¹(O) = 0`; then σ = dz₁ ∧ dz₂ | holomorphic 2-forms are `H⁰(K_S) ≅ H⁰(O_S) = ℂ` (compact, connected); a trivialising section is nonzero at every point, so nondegenerate on a surface; `dz₁dz₂dz̄₁dz̄₂ = −(dz₁dz̄₁)(dz₂dz̄₂) = −(−2i)² dx₁dy₁dx₂dy₂ = 4 dx₁dy₁dx₂dy₂ > 0`; Kähler by K3Surfaces §1.1; π₁ = 1 by K3Surfaces §2.1 | holds |
| §9.1, second Check (control: a 2-dimensional complex torus) | `ℂ²/Λ` | π₁ = ℤ⁴ ≠ 1, so it is not IHS even though it is Kähler with σ = dz₁ ∧ dz₂; the new citation does not affect this Check | holds |
| §9.7, openness clause (reworded) | elliptic K3 `S → ℙ¹`; the projection `S₁ × S₂ → S₁` | the points of X where f is a submersion (B smooth at f(x), df surjective) form an open set; its complement, the critical set, is closed; f is proper, so the image of the critical set is closed, and its complement in B, the points over which f is a submersion, is open. For the elliptic K3 this is ℙ¹ minus finitely many points (the singular fibres) | holds |
| unit 1.4, holonomy principle, converse | flat ℝⁿ; round S² with the area form; `T_x` fixed by Hol | flat ℝⁿ: transport along segments is the identity, so `T_y` is the constant field, which is smooth and parallel. S²: the area form is fixed by SO(2), and transporting it gives the Riemannian area form, smooth. In general, a chart φ with `φ(U)` ⊇ a ball about φ(y₀) and the paths `c_y(t) = φ⁻¹(φ(y₀) + t(φ(y) − φ(y₀)))` give a map smooth in (t, y), with `c_y(0) = y₀` and `c_y(1) = y`. `T_y = P_(c_y) T_(y₀)` because transport does not depend on the path, and B5.0 makes it smooth in y | holds |
| unit 1.4, the three Checks | T², S², ℝP², the cone of angle 2πβ | unchanged; the new step does not touch them | holds |
| §4.2, last Check (pointer only) | the order of the bullets after "Prove:" | 1 orientation clause, 2 the cylinder is Calabi–Yau, 3 decay of g and J, 4 Truncations (V has exactly one end), 5 phase rotation | the pointer now names the bullet on truncations |

## Checks

- **`Suggested.lean`:** unchanged in this round. `lake env lean` (run from the content checkout)
  exits 0. Its only output is six `declaration uses 'sorry'` warnings, at lines 81, 146, 151, 156,
  163 and 169. No declaration changed, so I did not rerun the `#check @name` comparison; the worker's
  elaborated signatures still apply to all 11 declarations.
- **Dependency check:** `depcheck: 134 roadmaps, 645 edges, 0 problem(s)`. No UPWARD, CYCLE or moved
  line.
- **Section check:** `sections: citations of roadmaps not on main read against the head of the open
  pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c);
  LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at
  392e33b)` and `sections: 0 finding(s) against a7c830b7d78e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and
  UNSECTIONED (a roadmap new to main) block)`.
- **Ids of the units:** they are still free on main at the checked-out head: RiemannianGeometry 1.4,
  SpinGeometry 4.5, ComplexKahlerGeometry 1.5 and ComplexComparisonPartII C-1.6. No heading or label
  with these ids exists.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | K3Surfaces §1.1 | yes (main) | yes | a Kähler class on a compact complex surface with trivial canonical bundle and `H¹(O) = 0` |
| 9.1 | K3Surfaces §2.1 | yes (main) | yes | "This proves simple connectivity of the K3 surface" |
| 1.4 (unit) | SmoothBundlesConnections B5.0 | yes (main) | yes | "Smooth finite-dimensional path families give smooth transport in initial points and parameters" |
| 1.4 (unit) | RiemannianGeometry §1.2 | yes (main) | yes | a tensor field is parallel exactly when every parallel transport along smooth paths preserves it |

## For the maintainer

- No name that another roadmap cites changed. The four units keep their ids and titles, and
  `additions.json` is unchanged.
- The id clash on ComplexComparisonPartII §C-1.6 with SeveralComplexVariablesDictionary stands: the
  second to merge renumbers.
- The reviews' "For the human reviewers" questions (the CdlO90 licence, the comparison with public G₂
  formalisations) are left to the humans, as the brief says.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Asymptotically cylindrical Calabi–Yau manifold | §4.2 | corrected: F01 (second design review), carried as corrected; this round changes only the bullet pointer in its last Check |
| Lagrangian fibration | §9.7 | same; only the wording of the added openness clause changed |

The §9.1 change and the change to the RiemannianGeometry unit touch no filed statement.

## Beyond the filed text

- §9.1: the citations K3Surfaces §§1.1 and 2.1 in its first Check and its Needs line.
- Unit RiemannianGeometry 1.4: the smoothness step of the route and its citation of
  SmoothBundlesConnections B5.0.

## Doubts about the filed text

None.
