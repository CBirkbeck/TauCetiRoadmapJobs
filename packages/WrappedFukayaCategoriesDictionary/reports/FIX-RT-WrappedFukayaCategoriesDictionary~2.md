# FIX-RT-WrappedFukayaCategoriesDictionary~2

This round repairs the two red-team reviews of the package at head cae774a:
- `RT-WrappedFukayaCategoriesDictionary~2a` (needs changes): one finding (F01, P2; the body of the
  review also calls it S01), two small corrections (C01–C02) and three format notes (N01–N03);
- `RT-WrappedFukayaCategoriesDictionary~2b` (accepted): four small corrections (C01–C04) and one
  format note (N01).

Two pairs overlap: 2a/C01 = 2b/C02 (embeddedness of the top stable sets) and 2a/C02 = 2b/C04 (the
left Kan extension in E2.10). Each pair is settled once below. I settled every item on the
mathematics, against the cited sources and the supplier roadmaps on main. None is disputed.

Files changed:
- `packages/WrappedFukayaCategoriesDictionary/README.md` (§§2.1, 2.3, 6.4, 6.5, 6.6, Scope and
  ownership)
- `packages/WrappedFukayaCategoriesDictionary/Suggested.lean` (`IsWeinstein.isClosed_subcritical`
  loses its `IsContinuousRiemannianBundle` binder; its docstring and the module docstring follow)
- `packages/WrappedFukayaCategoriesDictionary/additions/cat-valued-sheafification.md` (one citation
  in the proof route)
- `packages/WrappedFukayaCategoriesDictionary/sources.toml` (AS10 and GPS24a locators)

`metadata.toml`, `design/plan.json`, `additions.json` and `additions/ainfinity-two-entry-functors.md`
are unchanged. No Lean name is added, renamed or deleted. The ids and titles of E2.10 and §2.5 are
unchanged.

## RT-WrappedFukayaCategoriesDictionary~2a/F01 (P2) — applied

§2.3: "`α|_B` contact and `dα` symplectic on each page" → orient `M` (`dim 2m + 1`) by
`α ∧ (dα)^m`, pages by "page basis, then a `dθ`-positive vector", `B` as a page boundary; supported
when `(dα)^m > 0` on pages and `α ∧ (dα)^(m−1) > 0` on `B` (HS26 §2.4). New third Check: signs on
`S³`, mirror refused.

### Evidence

- HS26 §2.4 (HS26 lines 508–518) orients the pages so that the page orientation followed by the
  one induced by `θ` gives that of `M`, orients `K = ∂(page)`, and asks `dα` symplectic on each page
  and `α` contact on `K`, each inducing the given orientation. The README had dropped both
  orientation clauses.
- The reviewer's witness holds. At `(0, 1) ∈ S³`: `α = ½ dy₂`, `dα = dx₁ ∧ dy₁` on `T S³`,
  `α ∧ dα = ½ dx₁ ∧ dy₁ ∧ dy₂`, `d(arg z₂) = dy₂`. So the page of `arg z₂` is oriented by
  `(∂_(x₁), ∂_(y₁))` and `dα > 0` on it. For `−arg z₂` the page is oriented by `(∂_(y₁), ∂_(x₁))` and
  `dα < 0`. The old wording accepted both.
- The binding sign, recomputed for the new Check. At `(1, 0)`: `α = ½ dy₁`, and
  `α ∧ dα = ½ dy₁ ∧ dx₂ ∧ dy₂`. Near `B`, `dθ = dy₂ / t` on `z₂ = t > 0`, so the page is oriented by
  `(∂_(y₁), ∂_(x₂))`. The outward normal is `−∂_(x₂)`, and `(−∂_(x₂), ∂_(y₁))` is positive, so `B` is
  oriented by `∂_(y₁)`, where `α = ½ > 0`.
- `m ≥ 1` is stated because for `m = 0` the binding has dimension `−1`.
- GPS20 Definition 2.17's normal form `α = (1 + ½r²)^(−1)(α|_B + ½r² dθ)` satisfies the oriented
  condition. On a page, `(dα)^m = m f^(m−1)|f′| α_B ∧ (dα_B)^(m−1) ∧ dr` with `f = (1 + ½r²)^(−1)`.
  This is positive on `(B-basis, ∂_r)`, which is the boundary orientation, so that sentence stays.
- Pattern: §2.3 is the only place that defines support. HS26's `cited_for` entry in `sources.toml`
  already lists "open books and supported contact forms (§2.3)".

## RT-WrappedFukayaCategoriesDictionary~2a/C01, RT-WrappedFukayaCategoriesDictionary~2b/C02 (small correction) — applied

The route of §2.1's fifth item now proves embeddedness (continuous metric): points of a stable set
converging outside its own topology leave a small ball around `p`, as only the local stable disc
stays in it; their exits limit to an unstable point with `φ > φ(p)`. Index-`n` limits from other
zeros are excluded as for closedness.

### Evidence

- Both reviews are right that an injectively immersed `ℝⁿ` need not be a submanifold, and that §1.5
  asks for a Lagrangian submanifold of the complement of the lower part.
- The argument, written out:
  - Flow forward so that `x` lies in the interior of the local stable disc `D` (HeegaardFloer
    §1.0a). If `ψ_T(x_j) ∈ D` for infinitely many `j`, the `x_j` converge in the intrinsic topology,
    which is a contradiction.
  - So the trajectories leave the ball, after times that tend to `∞`.
  - The exit points `y_j` lie on the stable set off `p`, so `φ(y_j) < φ(p)`. Their limit `y` has its
    backward trajectory in the ball and converges back to `p`, so `φ(y) > φ(p)`. This is absurd.
- A limit in the stable set of another index-`n` zero `q` contradicts the cocore hypothesis for `q`,
  by the exit argument of the next section. So each index-`n` stable set is closed off the
  subcritical part.
- The reviewer's option to strengthen `exists_isotropic_immersion` to an embedding was left
  unused, as the review allows. The route now proves more than the item states.

## RT-WrappedFukayaCategoriesDictionary~2b/C01 (small correction) — applied

The closedness no longer assumes a continuous metric. The README now says "the first three
statements below and the closedness in the fifth hold for every metric". The fifth item drops "For
a continuous metric", and its route gains a metric-free proof that every zero has index `≤ n`. In
`Suggested.lean`, `isClosed_subcritical` loses `[IsContinuousRiemannianBundle …]`.

### Evidence

- **The review's argument has a gap.** It concludes only that the limiting zero `q` has index
  `≠ n`. Index `< n` also needs index `≤ n`, which the README derived from the fourth item, and the
  fourth item uses continuity.
- **The bound holds for every metric**, and I added its proof to the route.
  - In a chart at a zero `p`, `dφ_x(Z(x)) = xᵀHAx + O(|x|³)`. The left side is `≥ 0` for every
    metric, since the inequality's right side is `≥ 0`. So `HA + AᵀH ⪰ 0`.
  - For `x ∈ V₊`, the sum of the generalized eigenspaces of `A` with positive real part, put
    `y = e^(−tA)x`. Then `d/dt (yᵀHy) = −yᵀ(HA + AᵀH)y ≤ 0` and `yᵀHy → 0`, so `xᵀHx ≥ 0`.
  - A negative definite subspace of `H` therefore meets `V₊` only in `0`, so
    `index H ≤ 2n − dim V₊`.
  - `L_Z ω = ω` at a zero gives `ω(Au, v) + ω(u, Av) = ω(u, v)`, so `A − ½ ∈ sp(ω_p)`. Its
    eigenvalues pair as `±μ`, so those of `A` pair as `½ ± μ`, with real parts summing to `1`. At
    least one of each pair is positive, so `dim V₊ ≥ n`.
- **The closedness route**, which uses no continuity:
  - `x = lim x_j` lies in `W^s(q)`: `φ ≤ φ(p)` along its forward trajectory, and `φ` is proper.
  - If `q` has index `n`, the first exits from a closed ball around `q` accumulate at `y ≠ q`. Its
    backward trajectory stays in the ball, and its `α`-limit is a set of zeros (by the inequality,
    for any metric), so it converges to `q`.
  - The forward limit `q′` of `y` has `φ(q′) > φ(q)` and lies in the closed, invariant cocore. That
    forces `q′ = q`, a contradiction.
- **Recomputed instances.** For `Z = 2x∂_x − y∂_y` and `φ = x² − y²`: `A = diag(2, −1)`,
  `H = diag(2, −2)`, `HA + AᵀH = diag(8, 4)`, `V₊` is the `x`-axis, and the index is
  `1 ≤ 2 − 1`. For radial `Z` on `ℂ`: `A = ½I`, `V₊ = ℝ²`, and index `2` is excluded. For `T*S¹`:
  indices `0` and `1`.

## RT-WrappedFukayaCategoriesDictionary~2a/C02, RT-WrappedFukayaCategoriesDictionary~2b/C04 (small correction) — applied

In E2.10's route, "`h_U ⊗ D` … left Kan extended from the value D at U (§E3.1)" → "… along the
inclusion of the object U into `Cᵒᵖ`, which need not be full (the pointwise left Kan extension of
GeneralizedCohomology §G2.11, whose colimits exist since `Cat∞` is presentable)". "§E3.1, dually"
stays for the right Kan extension.

### Evidence

- EnhancedDerivedSheaves §E3.1 on main is "Relative left Kan extension along a full inclusion"
  (its README line 1093). The inclusion of one object of `Cᵒᵖ` is full only when `U` has no
  endomorphisms other than the identity.
- 2b suggests citing the absolute Kan extensions that Layer E3's opening takes from
  BordismFormalGroups F6.5. BordismFormalGroups on main (its README lines 3814–3830) assigns those
  "coherent and absolute Kan extensions" to their owner, GeneralizedCohomology G2.11. G2.11 defines
  left Kan extensions by their functor-space universal property and proves the pointwise
  comma-category formula and existence when the pointwise colimits exist (its README lines
  1600–1604). So I cited the owner.
- The unit's *Needs:* line already lists GeneralizedCohomology §G2.11, and it keeps §E3.1 for the
  right Kan extension along the neighbourhood poset, which is a full inclusion. No list line
  changes.
- `Cat∞` is presentable earlier in the same route, so the colimits exist.
- The README has no other mention of this Kan extension (grep for `E3.`, `h_U` and "Kan extension").

## RT-WrappedFukayaCategoriesDictionary~2b/C03 (small correction) — applied

§6.6: "take a Lagrangian transverse to `Λ` to which the handle's Morse function restricts with a
nondegenerate local minimum there" → "take a germ of `Z`-invariant Lagrangian through the zero,
transverse to `Λ`, … (GPS24a §§5.2–5.3); its flow-out under `Z` is `D_p`".

### Evidence

- GPS24a §5.2 (GPS24a lines 2528–2529) defines a coupled handle by a Lagrangian germ through `p`
  to which `Z` is tangent.
- §5.3 (lines 2574–2579) takes "another" such Lagrangian through the critical point, and §12
  (lines 3925–3926) calls the linking disk "a Lagrangian plane invariant under the Liouville flow".
- Pattern: §2.2 already says "a germ of `Z`-invariant Lagrangian through `p`".

## RT-WrappedFukayaCategoriesDictionary~2b/N01 (format note) — applied

In the fourth item of §2.1, "the stable manifold theorem (HeegaardFloer §1.0a) gives the immersed
`ℝ^k`" → "… gives the local stable disc, and its images under the backward flow exhaust the stable
set, an injectively immersed `ℝ^k`". HeegaardFloer §1.0a on main constructs local stable manifolds
at hyperbolic zeros with injectively immersed open-ball parametrizations.

## RT-WrappedFukayaCategoriesDictionary~2a/N01 (format note) — applied

§6.4: "AS10 Lemma 3.12, (3.40), Remark 3.13" → "AS10 Lemma 3.12, (3.39), Remark 3.13". The AS10
locator in `sources.toml` was changed the same way. In AS10, display (3.39) is the statement of
Lemma 3.12 (AS10 line 1224), and (3.40) is the limit over the filtration `C_w` inside its proof
(line 1229).

## RT-WrappedFukayaCategoriesDictionary~2a/N02 (format note) — applied

§6.5: "GPS24a Definitions 2.15, 2.31" → "GPS24a Definitions 2.15, 2.20, 2.31", and Definition 2.20
was added to the GPS24a locator in `sources.toml`. Definition 2.15 is the wrapping sequence of the
first bullet (GPS24a line 1421). Definition 2.20 defines `W_S` (line 1533), and Definition 2.31
specialises it (line 1733).

## RT-WrappedFukayaCategoriesDictionary~2a/N03 (format note) — applied

Scope and ownership, subanalytic paragraph: added "and LogicAndDefinabilityInNumberTheory §6.3
states only the globally subanalytic subsets of `ℝⁿ`, as the `ℝ_an`-definable sets". On main, §6.3
of that roadmap (its README lines 1463–1467) identifies the `ℝ_an`-definable sets with the globally
subanalytic sets in compactifying coordinates, and goes no further.

## Checks

- **Elaboration.** `lake env lean packages/WrappedFukayaCategoriesDictionary/Suggested.lean`, run
  from the content checkout, finished in 1.2 s. Its only output was five `declaration uses 'sorry'`
  warnings (lines 122, 134, 152, 197, 210). There were no errors.
- **Signatures.** I put `#check @name` for all 9 declarations in one scratch copy and elaborated it
  once, then compared each type with its README statement.
  - `IsWeinstein.isClosed_subcritical` now carries `[FiniteDimensional ℝ E]`, `[IsManifold I ∞ M]`,
    `[T2Space M]`, `[I.Boundaryless]` and `[RiemannianBundle …]`, and no
    `IsContinuousRiemannianBundle`. This matches "Hausdorff, without boundary, finite-dimensional;
    the closedness for every metric".
  - The other eight types are unchanged.
  - `IsWeinstein` has no `[FiniteDimensional ℝ E]`, since its fields do not use it, as before. Every
    theorem about it carries that binder.
- **Dependency check** (the brief's command, output in full):

      depcheck: 34 roadmaps, 132 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line. The roadmap count rose from 33 to 34 because the
  scope paragraph now names LogicAndDefinabilityInNumberTheory, which is on main. The edge count
  is unchanged.
- **Scratch gate** (a git repo with the package's README, `Suggested.lean` and `metadata.toml` at
  HEAD and after the edit, `gate . WrappedFukayaCategoriesDictionary --base HEAD~1`): every count
  was 0, `OK`.
- **Additions.** `tauceti_roadmap_worker.additions.package_problems` against the content checkout's
  `TauCetiRoadmap/` reported 0 problems.
- **Citation resolver.** It reports only `EnhancedDerivedSheaves E2.10`, which is this package's own
  addition. It checked main and the open heads that touch EnhancedDerivedSheaves, and none adds an
  E2.10. No Lean name is reported missing.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 (fourth and fifth items) | HeegaardFloer §1.0a | yes, on main | yes | local `C^k` stable manifolds at hyperbolic zeros, injectively immersed open-ball parametrizations, local embedded charts |
| Scope and ownership | LogicAndDefinabilityInNumberTheory §6.3 | yes, on main | yes (named as a non-owner) | `ℝ_an`-definable = globally subanalytic subsets of `ℝⁿ` |
| addition E2.10 | GeneralizedCohomology §G2.11 | yes, on main | yes | left Kan extensions with pointwise formula and existence (its README lines 1600–1604) |
| addition E2.10 | EnhancedDerivedSheaves §E3.1 | yes, on main | yes, for the right Kan extension along a full inclusion | no longer cited for the left Kan extension |

## Adversarial pass on the changed statements

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §2.3 supported open book (new) | `S³`, `θ = ±arg z₂`, at `(0, 1)` and `(1, 0)` | `α ∧ dα = ½ dx₁∧dy₁∧dy₂`; page `(∂_(x₁), ∂_(y₁))`, `dα = +1` for `arg z₂`, `−1` for `−arg z₂`; `B` by `∂_(y₁)`, `α = +½` | accepts `arg z₂`, refuses the mirror | new Check |
| §2.3, GPS20 Definition 2.17 normal form | `f = (1 + ½r²)^(−1)`, page of `B × D²` | `(dα)^m = m f^(m−1)\|f′\| α_B ∧ (dα_B)^(m−1) ∧ dr > 0` on `(B, ∂_r)` | compatible with the oriented notion | none |
| §2.3, `m = 0` | `dim M = 1` | binding of dimension `−1` | excluded by `m ≥ 1` | stated |
| index `≤ n` for every metric (new) | `Z = 2x∂_x − y∂_y`, `φ = x² − y²`; radial on `ℂ`; `T*S¹` | `HA + AᵀH = diag(8, 4)`, `dim V₊ = 1`, index `1 ≤ 1`; `A = ½I`, `V₊ = ℝ²`, index `0`; indices `0`, `1` | true | route |
| `isClosed_subcritical` without continuity | `T*S¹`; `n = 0`; a flow line from an index-`n` zero to another zero | `{(0, 0)}` closed, cocore `{θ = π}` proper; union over index `< 0` empty, closed; hypothesis fails (the closed cocore would contain a second zero) | true | instance dropped |
| embeddedness of index-`n` stable sets (new) | `T*S¹`, index-1 zero `(π, 0)` | stable set = zero section minus `(0, 0)`, closed in the complement of `{(0, 0)}` and embedded | true | route |
| E2.10 `h_U ⊗ D` | open sets of `X`; a one-object site with `End(U) = ℤ/2` | value `D` on `V ⊆ U` and `∅` elsewhere; value `Map(U, U) × D = D ⊔ D` at `U`, the functor from the point being not full | the G2.11 citation covers both | citation |
| §6.6 linking disk | `X = ℂ`, one stop, `n = 1`, `ℓ = 0` | the `Z`-invariant line through the index-0 zero, transverse to `Λ`, flows out to the arc of the existing Check | agrees with the first Check of §6.6 | none |

## For the maintainer

- `IsWeinstein.isClosed_subcritical` keeps its name. Its signature is more general, since the
  continuity instance is gone. No other roadmap cites it.
- The E2.10 unit cites one section differently, GeneralizedCohomology §G2.11 in place of
  EnhancedDerivedSheaves §E3.1. Its id, title, *Needs:* line and placement are unchanged.
- Ownership against open pull requests needed no new search: this round adds no target, carrier or
  supplier section.
- No passage in the reviews or the sources asked for anything outside this job.
