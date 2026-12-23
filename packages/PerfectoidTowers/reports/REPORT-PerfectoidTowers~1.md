Triage (claude) of REPORT-PerfectoidTowers~1 at 2ebd1c3
Verdict: confirmed

## Evidence

**What the roadmap asserts.** The anchor is in `TauCetiRoadmap/PerfectoidTowers/README.md`,
section P8.13 (G-clean neighbourhoods), in the paragraph that follows the definition of the
restricted orbit relation *MulAction.subsetOrbitRel*. The paragraph is unchanged between the
commit the reporter read (`00a4abfbb844`) and main (`2ebd1c3`). It reads, in full, that
*finite_quotient_chart* "applies the stabilizer of the selected point, with the G-clean
neighbourhood of its image and the given open set containing its closure", that it "identifies
the quotient of their intersection with the quotient of its union of translates", and that it
"gives the open map to the larger stabilizer quotient". P8.13 is the purely topological layer
(a group acting on a topological space, no adic hypotheses), so the data are: a point `x`, an
equivariant map `f` to a second `G`-space (the "image"; the map is not otherwise introduced in
P8.13), a `G`-clean neighbourhood `U` of `f x`, an open `V` containing the closure of `x`, the
set `W = f⁻¹(U) ∩ V`, and the group `H_x = Stab(x)`. The assertion is that `[w] ↦ [w]` identifies
`W / H_x` with `(⋃_g gW) / G`. No hypothesis relating `Stab(x)` and `Stab(f x)` is stated in
P8.13, and none is in force there: `U` is clean at `f x`, which controls only `Stab(f x)`.

**The statement is false as written (checked by hand).** Take `G = S_2` acting on `X = Fin 2`
(discrete) by the swap, `f` the map to a one-point space with trivial action, `x = 0`.

- `U` = the point is `G`-clean at `f x`: it is open, contains `f x`, the stabiliser of `f x` is
  all of `G` and `U` is `G`-stable; the disjointness clause is vacuous.
- `V = X` is open, contains the closure of `x` (which is `x` itself), and is stable under every
  subgroup.
- `H_x` is trivial, since the swap moves `0`.
- `W = f⁻¹(U) ∩ V = X`. So `W / H_x` has two points, while `⋃_g gW = X` and `X / G` has one
  point. The map `[w] ↦ [w]` is not injective, and no bijection exists.

The mechanism is general: for `w, gw ∈ W` cleanness of `U` gives only `g ∈ Stab(f x)`, and
`Stab(x) ⊆ Stab(f x)` can be strict (equivariance gives the inclusion, nothing more). An element
fixing `f x` and moving `x` glues two `H_x`-classes of `W` into one `G`-orbit.

**The corrected statement is true (proved by hand).** Put `H = Stab(f x)`, with `f` continuous
and equivariant, `G` acting by continuous maps, `U` clean at `f x`, `V` open, `W = f⁻¹(U) ∩ V`,
and `~` the restricted relation of `H` on `W` (`w ~ w'` iff `hw = w'` for some `h ∈ H`).

- `W` is open, and `GW = ⋃_g gW` is open and `G`-stable.
- `φ : W → GW / G`, `w ↦ [w]`, is the composite of the open inclusion `W ⊆ GW` and the orbit
  map, which is open for a group acting by homeomorphisms; so `φ` is continuous and open. It is
  surjective because every point of `GW` is a translate of a point of `W`.
- Fibres of `φ` are the `~`-classes: if `w, gw ∈ W` then `f w ∈ U` and `g · f w = f(gw) ∈ U`, so
  `U ∩ gU ≠ ∅` and cleanness of `U` at `f x` forces `g ∈ H`; the converse is trivial.
- A continuous open surjection is a quotient map, so `W / ~ → GW / G` is a homeomorphism,
  `[w] ↦ [w]`. The same argument with the saturation `V ∩ ⋃_h hA` of an open `A ⊆ W` shows
  `W / ~ → V / ~` is an injective open map. Invariance of `V` under `H` is not needed for
  either claim with the restricted relation; with it, `W` is `H`-stable and `~` is the orbit
  relation of `H` acting on `W`.

When `Stab(x) = Stab(f x)` and `V` is `H_x`-stable, `W` is `G`-clean at `x` and the roadmap's
wording with `H_x` is literally correct; that is the only case in which it is.

**The later layer is not affected.** In P8.16 of the same README, the items
*clean-neighbourhood-on-invariant-qcqs-open* and *finite-quotient-chart* take `x` of rank one
and `f = π_Y`, the maximal Hausdorff quotient of the quasicompact invariant open `Y`; the proof
sketch there derives `Stab(π_Y(x)) = H` from injectivity of `π_Y` on rank-one points, and its
"growing stabilizer" negative control is exactly the failure above. So the adic chart lemma is
stated with the hypothesis that makes `H_x` correct. Only the topological sentence in P8.13,
which drops that hypothesis, is wrong. The phrase "the larger stabilizer quotient" in the same
sentence is also unclear (it can be read as `V / H_x` or as a quotient by `Stab(f x)`); under
either reading the first identification fails in the example.

**What I take from the reporter, read as data.** The commit linked in the report
(`229102318f48` of `TauCetiProject/TauCeti`, newer than the pin, read in the diff) adds
`TauCeti/Topology/Algebra/GroupAction/FiniteQuotientChart.lean`. I read the statements:

- `TauCeti.MulAction.IsGClean.orbitRelQuotientHomeomorph`: for `W` clean at `x`,
  `W / Stab(x) ≃ₜ (⋃ g, g • W) / G`.
- `TauCeti.MulAction.IsGClean.preimageInterHomeomorph`: for `U` clean at `f x`, `f` continuous
  equivariant, `V` an open subset invariant under `Stab(f x)`,
  `(f⁻¹(U) ∩ V) / Stab(f x) ≃ₜ (⋃ g, g • (f⁻¹(U) ∩ V)) / G`, with `_mk` and `_symm_mk` lemmas on
  point classes.
- `TauCeti.MulAction.IsGClean.preimage_inter` (in `CleanNeighbourhood.lean`): under
  `∀ g, g • f x = f x → g • x = x` and `V` stable under `Stab(x)`, `f⁻¹(U) ∩ V` is clean at `x`.
- An `example` for the swap on `Fin 2` and the map to `PUnit`: the whole target is clean at
  `f 0` and its preimage is not clean at `0`.

These agree with the hand argument above; the verdict rests on the hand counterexample and
proof, not on the names. The pinned Tau Ceti of this repository does not yet contain that file.
`TauCetiRoadmap/PerfectoidTowers/Suggested.lean` pins only `MulAction.IsGClean` and
`MulAction.exists_isGClean`, which are unaffected; the chart is "README only".

`TauCetiRoadmap/PerfectoidTowers/PROGRESS.md` and `STATUS.md` on main describe the proved chart
as `W/H_x ≅ (⋃ g·W)/G` "for a G-clean neighbourhood W of x", which is the correct clean-at-`x`
form, and mention the pulled-back version separately; they need no change.

## Correction

One item changes: the *finite_quotient_chart* sentence of section P8.13 in
`TauCetiRoadmap/PerfectoidTowers/README.md` (and nothing in `Suggested.lean`). It should be
restated, not removed, along these lines:

- *finite_quotient_chart* takes a continuous `G`-equivariant map `f` from `X` to a second
  `G`-space, a point `x`, a `G`-clean neighbourhood `U` of `f x`, and an open `V ⊆ X` containing
  the closure of `x`. It applies the stabiliser `H` **of the image `f x`** (not of `x`) to
  `W = f⁻¹(U) ∩ V`: the restricted orbit relation of `H` on `W` has quotient homeomorphic to
  `(⋃_g gW) / G` by `[w] ↦ [w]`, and `W / H → V / H` is an injective open map, both specified on
  point classes. The target should have `V` stable under `H` if the quotients are to be orbit
  spaces of `H`-actions, as in the proved form; for the restricted relation the stability is not
  needed.
- Add the comparison clause: `Stab(x) ≤ Stab(f x)` always; when they are equal and `V` is
  `Stab(x)`-stable, `W` is `G`-clean at `x` and the chart is the clean-neighbourhood chart
  `W / H_x ≅ (⋃_g gW) / G`. This is the case used in P8.16, where equality comes from
  injectivity of the maximal Hausdorff quotient of `Y` on rank-one points.
- Replace "the larger stabilizer quotient" by the explicit target `V / H`.
- Add a negative-control Check beside the existing `subsetOrbitRel` Checks: the swap on two
  points mapping to a point, where `U` is clean at the image, `W` is everything, `W / H_x` has
  two points and `(⋃_g gW) / G` has one, so the stabiliser of `x` cannot replace that of `f x`.

P8.16's *finite-quotient-chart* and *clean-neighbourhood-on-invariant-qcqs-open* stay as they
are; their `H` is both stabilisers by the stated rank-one argument. The proved declarations to
cite once the pin moves are `TauCeti.MulAction.IsGClean.preimageInterHomeomorph`,
`TauCeti.MulAction.IsGClean.orbitRelQuotientHomeomorph` and
`TauCeti.MulAction.IsGClean.preimage_inter`.
