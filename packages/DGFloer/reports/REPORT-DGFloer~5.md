Triage (claude) of REPORT-DGFloer~5 at 4da5bd1
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/DGFloer/README.md`, Layer 1, the item on the degree-one
Hurewicz isomorphism (README lines 290–316 at `4da5bd1`), describes how Tau Ceti's cubical
declarations behave; these are consumed facts, not targets. It says three things:

1. Item text: the cubical boundary of a `1`-cube `c` is `c(0) − c(1)`; the cubical Hurewicz
   isomorphism sends a loop to minus the class of the same path read as a `1`-cube
   (`TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`); the comparison carries
   the class of the cube to Stage 8.3's Hurewicz class
   (`GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz`).
2. Check on `S¹`: the comparison carries the class of the `1`-cube `t ↦ e^{2πit}` to minus the
   fundamental class (`TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop`),
   so the cubical Hurewicz isomorphism sends the standard loop to minus the generator, and a
   transport through Stage 8.3's map would send it to the generator.
3. Check over the model `1`-cube: `∂c = c(0) − c(1)`, a path and its cube have opposite classes,
   and the cubical Hurewicz homomorphism on `π₁` is minus the cubical Hurewicz isomorphism
   (`HomotopyGroup.cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv`, the anchor).

What I checked myself.

- Against the pinned Tau Ceti (`f98bd9c`, 2026-12-07) the README is accurate: the anchor's name
  exists in `TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Cubical.lean` (line 225) and states
  `cubicalHurewiczHom ℤ 0 a = -hurewiczCubicalHomologyAddEquiv x (…)`. So the text was right when
  written and is still right relative to the pin of `lake-manifest.json`.
- Tau Ceti main is 23193 commits ahead of that pin and contains the merge commit `9b64fcb`
  (2026-12-27) of TauCeti pull request 71478, "give the cubical boundary the textbook sign"
  (GitHub compare of the pin with `9b64fcb`: ahead, behind by 0). I read the two affected files
  on Tau Ceti main, as data:
  - `TauCeti/AlgebraicTopology/Homotopy/Hurewicz/One/Cubical.lean`: the anchor's name is gone.
    In its place is `HomotopyGroup.cubicalHurewiczHom_zero_eq_hurewiczCubicalHomologyAddEquiv`,
    with statement `cubicalHurewiczHom ℤ 0 a = hurewiczCubicalHomologyAddEquiv x (…)` (no minus
    sign). `TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk` now has right-hand
    side `GenLoop.cubicalHurewicz ℤ ((genLoopEquivOfUnique (Fin 1)).symm γ)` with no minus sign.
    `GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz` now says the comparison carries the
    cubical class of a loop to minus its Hurewicz class (the module docstring gives the sign in
    degree `n + 1` as `(-1)^((n+1)(n+2)/2)`, which is `−1` at `n = 0`). The module docstring
    states the cubical boundary of a `1`-cube as `c(1) − c(0)`.
  - `TauCeti/AlgebraicTopology/Singular/Cubical/Comparison/Circle.lean`:
    `TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop` now has right-hand
    side `(circleFundamentalClass (ModuleCat.of k k)).hom 1`, with no minus sign.
- Consistency by hand. Write `h` for Stage 8.3's Hurewicz class of a loop, `s` for the class of
  its singular `1`-simplex, `q` for the comparison image of the class of its `1`-cube. Tau Ceti's
  degree-one isomorphism gives `s`, and `s = −h` (unchanged, both at the pin and on main). At
  the pin `q = h = −s`: the cubical isomorphism (which is `s` transported) is minus the cube's
  class, and the cubical Hurewicz homomorphism (the cube's class) is minus the cubical
  isomorphism. On main `q = −h = s`: the cubical isomorphism is the cube's class and equals the
  cubical Hurewicz homomorphism. For `S¹`, `h` of the standard loop is minus the fundamental
  class in both versions (the proof on main rewrites with `hurewicz_circleGenLoop` and
  `neg_neg`), so on main `q` is the fundamental class, and a transport through Stage 8.3's map
  would give minus the generator. All three corrected statements of the reporter's account
  agree with this.
- Scope. In the roadmap tree only `TauCetiRoadmap/DGFloer/README.md` carries the anchor's name
  or the formula `c(0) − c(1)`; `TauCetiRoadmap/DGFloer/Suggested.lean` names none of the
  cubical Hurewicz declarations. The "From Tau Ceti" paragraph for Layer 1 inputs speaks only of
  the simplicial sign (`HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁`), which did not
  change.

What I take from the reporter: only the pointer to pull request 71478; each statement above was
read in the files.

Why confirmed rather than rejected. The three passages record the behaviour of Tau Ceti's
declarations, and the item is to be built on Tau Ceti main, where the anchor's name no longer
exists and the three sign statements are false. They are not a convention the roadmap may
choose: the cubical boundary is Tau Ceti's. One caveat for the person correcting: the README is
still accurate against the roadmap repository's current pin (`f98bd9c`), where the new name
does not exist. The correction therefore belongs with a pin bump of Tau Ceti to a revision at or
after `9b64fcb`; before the bump the new name resolves nowhere in the pinned sources. I did not
check what else in the roadmap repository the sign change touches at a bumped pin (the pull
request changes many files under `TauCeti/AlgebraicTopology/`, including the DG local system
path files); `Suggested.lean` of DGFloer was not re-elaborated against Tau Ceti main.

## Correction

All in `TauCetiRoadmap/DGFloer/README.md`, Layer 1, the degree-one Hurewicz item and its checks;
to land with a Tau Ceti pin at or after `9b64fcb`. No item is deleted; the three passages are
restated.

1. Item text (cubical form). A loop goes to the class of the same path read as a `1`-cube
   (`TauCeti.HurewiczOne.hurewiczCubicalHomologyAddEquiv_ofMul_of_mk`), with no sign: the cubical
   boundary of a `1`-cube `c` is `c(1) − c(0)`, as the simplicial boundary of a `1`-simplex `σ`
   is `σ(1) − σ(0)`. The comparison carries the class of the cube to minus Stage 8.3's Hurewicz
   class (`GenLoop.singularCubicalHomologyIso_inv_cubicalHurewicz`), that is, to Tau Ceti's
   degree-one class. The emphasised word "minus" and the phrase "the negative of Tau Ceti's"
   go.
2. Check on `S¹`. The comparison carries the class of the `1`-cube `t ↦ e^{2πit}` to the
   fundamental class of `S¹`
   (`TauCeti.singularCubicalHomologyIso_inv_cubicalHurewicz_circleGenLoop`), so the cubical
   Hurewicz isomorphism sends the standard loop to that generator; a transport through Stage
   8.3's map would send it to minus the generator.
3. Check over the model `1`-cube. The two boundaries agree, `∂c = c(1) − c(0)` and
   `∂σ = σ(1) − σ(0)`, so a path and its cube have the same class in `H₁` under the comparison,
   and the cubical Hurewicz homomorphism on `π₁` is the cubical Hurewicz isomorphism
   (`HomotopyGroup.cubicalHurewiczHom_zero_eq_hurewiczCubicalHomologyAddEquiv`, replacing
   `HomotopyGroup.cubicalHurewiczHom_zero_eq_neg_hurewiczCubicalHomologyAddEquiv`).

Unchanged: the sentence that AlgebraicTopology Stage 8.3's degree-one Hurewicz map is the
negative of Tau Ceti's simplicial isomorphism
(`HomotopyGroup.hurewiczHom_hom_one_eq_neg_hurewicz₁`) and that the roadmap uses Tau Ceti's sign.
