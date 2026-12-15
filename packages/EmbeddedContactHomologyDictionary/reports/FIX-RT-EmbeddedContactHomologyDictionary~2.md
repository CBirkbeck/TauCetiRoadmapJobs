# FIX-RT-EmbeddedContactHomologyDictionary~2

Repair of red-team round 2. Pass a (accepted) has one small correction and three format notes;
pass b (needs changes) has one finding, one small correction and two format notes. Pass a's N03
and pass b's N01 are the same note and are settled once. Nothing is disputed.

Files changed: `packages/EmbeddedContactHomologyDictionary/README.md` and
`additions/neat-surface-intersection-numbers.md`. `Suggested.lean`, `metadata.toml`,
`sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-EmbeddedContactHomologyDictionary~2b/F01 (P2) — applied differently

§5.4, route of "Moving the boundary": "isotopy extension on `∂W` supported near the trace" →
pinned `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem` (`Extension.lean`),
fixing a closed neighbourhood `V` of `∂G` missed by the trace. The collar spread and 5.2's
interior correction keep `Φ` the identity near `∂G`. This is cited instead of GeometricTopology
3.3, whose open-set wording is ambiguous. Needs updated.

## RT-EmbeddedContactHomologyDictionary~2a/C01 (small correction) — applied

7.1: "conventions … are these (CGH0, Proposition 4.1.2(3) and Definition 4.3.1):" → "for every
`L > 0`" the iterates of action less than `L` have them (Proposition 4.1.2(3)). For a fixed
perturbation, `2⌊kθ⌋ + 1` (2.1) leaves `±1` once `k|θ| > 1`. The Morse–Bott ECH index uses them
for every `k` as a convention (Definition 4.3.1).

## RT-EmbeddedContactHomologyDictionary~2b/C01 (small correction) — applied

§5.4 Check "Crossing boundaries": "while the classes stay the same" → "while at every time
`H₂(D⁴, U′_t; ℤ)` holds exactly one class with boundary `[U′_t]`, so the classes cannot record
the jump". The Check also gains a clause: the relative classes of 3.3 lie in
`H₂(D⁴, S³; ℤ) = 0` and do not determine `D · D′` (see a/N02).

## RT-EmbeddedContactHomologyDictionary~2a/N01 (format note) — applied

1.1 route: "that Reeb vector also has these two properties" → "`T` takes the value `1` under `dt`
and is `σ_v`-orthogonal to `Ker dt`, and so the Reeb vector is such a vector too
(`Module.Dual.reebVector_spec_of_exists`)". This matches the pinned conclusion `a r = 1 ∧ ∀ w,
a w = 0 → B r w = 0` (checked with `#check`).

## RT-EmbeddedContactHomologyDictionary~2a/N02 (format note) — applied differently

§5.4 Invariance: "(3.3)" → the class of `F` in `H₂(W, ∂F; ℤ)` is "the image of its relative
fundamental class `[F, ∂F]` (AlgebraicTopology 6.3) under the embedding". It cites 6.3, not 6.1,
because 6.1 (Layer 6) comes after this Layer 5 unit; the Needs line adds 6.3. The same pattern is
repaired in README 3.2 and the §5.4 contract.

## RT-EmbeddedContactHomologyDictionary~2a/N03, RT-EmbeddedContactHomologyDictionary~2b/N01 (format note) — applied

§5.4 opens with "Like the invariants of 5.3, this section is about surfaces in four-manifolds
(`k = 1`, `n = 3` in Convention 3)." Pass a's remark that the supplier's Layer 5 Dependencies and
Downstream consumers each need a line at the port cannot be carried by a package, whose
`additions.json` record holds only the unit. See "For the maintainer".

## RT-EmbeddedContactHomologyDictionary~2b/N02 (format note) — applied

2.3: §1.1 "builds the product as `Y × [a, b]`; the two are identified by exchanging the factors",
and the interval-first orientation is preserved by that exchange. The 2.3 Needs line ("the
products `Y × [a, b]`, written `[a, b] × Y` here") and the §1.1 contract say the same.

## Checks run

- **Elaboration.** `lake env lean packages/EmbeddedContactHomologyDictionary/Suggested.lean`, run
  from the content checkout, exits 0 in 1.5 s with one message: the warning "declaration uses
  `sorry`" at line 70. No `TauCeti.*` module had to be built.
- **Signatures.** I made a scratch copy of `Suggested.lean` with `#check @…` of
  `isStableHamiltonian_timeForm_fiberForm` and of the three Tau Ceti names in the changed 1.1
  sentence, and it elaborates with no error.
  - The one declaration keeps every binder of README 1.1: `IsManifold I ∞ M`, `T2Space`,
    `LocallyCompactSpace`, `φ`, `hσ`, `IsSymplectic`, and no `FiniteDimensional`. Nothing changed.
  - `Module.Dual.reebVector_spec_of_exists` concludes exactly the two properties the new sentence
    names.
- **Pinned Tau Ceti name of the addition.** `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem`
  was read in `TauCeti/Geometry/Manifold/SmoothIsotopy/Extension.lean` at the pin `f98bd9c` (the
  rev in `lake-manifest.json`).
  - It assumes a smooth isotopy of a boundaryless source into a finite-dimensional boundaryless,
    Hausdorff, σ-compact target; compact `A₀ ⊆ A`, closed `C`, the motion of `A₀` never in `C`,
    and `A ∖ A₀` stationary.
  - It gives a compactly supported diffeotopy that extends the motion of `A` after the time change
    `unitInterval.smoothTransition` and fixes `C` pointwise.
  - Its olean is not built on this host, so it was not `#check`ed. The addition has no Lean file.
- **Dependency check** (the command in the brief) prints

      depcheck: 30 roadmaps, 120 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- **Scratch gate.** I copied README, `Suggested.lean` and `metadata.toml` into a scratch repository
  and ran it after the last edit:
  `gate EmbeddedContactHomologyDictionary: … depcheck=0 gaps=0 … source-material=0 OK`, with every
  counter 0.
- **Supplier addition.** `tauceti_roadmap_worker.additions.package_problems` reports 0 problems.
  The supplier's Layer 5 on the newest main (`roadmaps show SurfacesInFourManifolds`) is identical
  to the content checkout's and still ends with `### 5.3 Invariance`, so `5.4` is the next free id.
- **Citations resolver.** Its only lead is "SurfacesInFourManifolds §5.4: … has no 5.4 (checked
  main)", which is this package's addition. Under "Lean names found nowhere" it reports None. It
  did not check Lean names outside TauCetiRoadmap, so those were checked by hand as above.
- **Sources.** `sources check sources.toml` reports 0 problems. No source was added. The CGH0 entry
  already records Proposition 4.1.2 and Definition 4.3.1.
- **Lines.** No changed line of the README or of the addition is longer than 100 characters.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| addition §5.4, Moving the boundary | Tau Ceti `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem` | yes (pin `f98bd9c`) | yes | with source `∂F`, target `∂W` (a closed 3-manifold), `A = A₀ = ∂F` and `C = V`, it gives an extension of `∂F_t` that fixes `V` |
| addition §5.4, Moving the boundary | SurfacesInFourManifolds §5.1, §5.2 | yes (main) | yes | §5.2 "Moving boundary": extend on `∂W`, spread over the collar by a cutoff, then correct rel boundary; the rel-boundary form is "compactly supported in the interior of `W`" |
| addition §5.4, Invariance | AlgebraicTopology 6.3 | yes (main) | yes | relative fundamental classes; the supplier's 3.3 cites it for the same thing |
| addition §5.4, Invariance | AlgebraicTopology 6.4; CharacteristicClasses 2.4; §§1.3, 2.2, 3.3 | yes (main) | yes | unchanged since round 1 |
| addition §5.4, opening | SurfacesInFourManifolds Convention 3, §5.3 | yes (main) | yes | `k = 1`, `n = 3`; Layer 5 is dimension-free except 5.3 |
| README 2.3 | SurfacesInFourManifolds §1.1 | yes (main) | yes | builds `Y × [a, b]` as a regular band, oriented interval first (Convention 5) |
| README 3.2 | SurfacesInFourManifolds §5.4 | supplier addition of this package | yes | dependence on the classes in `H₂(W, ∂F)` and `H₂(W, ∂G)`, as the addition now says |
| README 7.1 | CGH0 Proposition 4.1.2(3), Definition 4.3.1 | source (CGH0 lines 676–687, 754–760) | yes | `L`-dependent perturbation; convention for all `j` |

Ownership: the changed text adds no target. The one new citation is a pinned Tau Ceti
declaration, so no new edge is added. Ownership of the §5.4 statement was checked in round 1 (main,
the open roadmap pull requests, the board packages), and its statement is unchanged.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §5.4 Moving the boundary, new route | `D⁴`, `G = D` the flat disc on the unknot `U`, `F_t` discs on push-offs `U′_t` that stay off `U` | the trace of `U′_t` is compact and misses `U`, so a closed tube `V` of `U` misses it; `Φ` fixes `V`; `D · D′₀ = lk(U, U′₀) = n = lk(U, U′₁) = D · D′₁` | consistent | F01 route |
| same, degenerate | `∂F = ∅` (closed `F`); `∂G = ∅` | trace empty: the extension on `∂W` is the identity and `Φ` is compactly supported in the interior; `V = ∅`: nothing to fix | route still applies | none |
| same, needs fixing near `∂G` | `Φ` the identity only away from the trace | if `Φ` moved `∂G`, `Φ₁⁻¹(G)` would have another boundary and its class would lie in another group | the support claim is needed, as F01 says | F01 route |
| §5.4 Invariance, which group | unknot `U`, push-off `U′`, `lk = n` | `H₂(D⁴, U) ≅ H₁(U) = ℤ`, one class with boundary `[U]`; `H₂(D⁴, S³) ≅ H₁(S³) = 0`; `D · D′ = n` for every `n` | the class in `H₂(W, ∂W)` determines nothing; the one in `H₂(W, ∂F)` is needed | a/N02, Check clause |
| §5.4 Check, crossing | one crossing of `U′_t` through `U` | `n ↦ n ± 1`; `H₂(D⁴, U′_t) ≅ ℤ` at every `t`, including the crossing time, since `U′_t` stays embedded | true as reworded | b/C01 |
| 7.1 perturbed indices | positive torus `θ = 0.01`; negative torus `θ = −0.01` | `k = 50`: `2⌊0.5⌋ + 1 = 1` and `2⌊−0.5⌋ + 1 = −1`; `k = 150`: `2⌊1.5⌋ + 1 = 3` and `2⌊−1.5⌋ + 1 = −3` | the values hold for `k|θ| < 1` only, as stated | a/C01 |
| 1.1 route, `R = T` | `r` the Reeb vector, `v = r − T` | `T`: `dt(T) = 1` and `σ_v(T, w) = 0` on `Ker dt`, so the hypothesis of `reebVector_spec_of_exists` holds; then `dt(v) = 0`, `σ_v(v, w) = 0` on `Ker dt`, and `isContact_iff_of_isRefl` gives `v = 0` | as stated | a/N01 |
| 2.3 exchange of factors | `(y, t) ↦ (t, y)` with the frames `(∂_t, e₁, e₂, e₃)` ↦ `(∂_s, e₁, e₂, e₃)` | interval first on both sides gives sign `+1`. Comparing with `Y`-first on `Y × I` instead gives `(−1)^{1·3} = −1` | orientation-preserving under Convention 5 | b/N02 |
| 3.2 classes of `S_ε` | two representatives `S¹`, `S²` of `Z` with the same end braids `L` | `S¹_ε − S²_ε` is a 2-cycle of `W_ε ≃ Y` of class `Z − Z = 0` (the collar parts lie in solid tori, `H₂ = 0`) | one class in `H₂(W_ε, L)`, so §5.4 applies as cited | a/N02 pattern |
| 3.2 ellipsoid Check (uses §5.4) | `γ₁γ₂` on `∂E(a, b)` | `Q_τ(γ₁γ₂) = 0 + 0 + 2 · 1 = 2` | unchanged | none |

## For the maintainer

- **Port of the addition.** At the port, SurfacesInFourManifolds' lists can take one line each.
  A package addition carries only the unit, so these lines are not in this package.
  - The Layer 5 Dependencies can name CharacteristicClasses 2.4, AlgebraicTopology 6.3–6.4 and Tau
    Ceti's `TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq_of_forall_notMem` for §5.4.
  - Its Downstream consumers can name this roadmap (2.3, 3.2 use §§1.1–1.2, 3.1–3.3, 4.1, 5.4,
    6.1, 6.3).
- **No name changed.** No Lean name changed, and no id this roadmap or the addition defines
  changed. The addition keeps id `5.4` and its title.
- The "For the human reviewers" items of both passes (scope, licences, the addition's layer) change
  nothing here.
