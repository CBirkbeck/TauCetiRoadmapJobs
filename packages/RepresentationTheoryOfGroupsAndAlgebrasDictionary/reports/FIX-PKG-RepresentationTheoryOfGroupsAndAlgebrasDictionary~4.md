# FIX-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary~4

Repair of the review `REV-PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary~3` (one finding F01,
three small corrections C01–C03, four format notes N01–N04). Files changed:
`packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/README.md` (Conventions item 7, §3.7,
Layer 6 opening, §§6.1 and 6.4, References) and `sources.toml` (locators of AGKRRV and LNY24).
`Suggested.lean`, `metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are
unchanged.

## F01 (P2) — applied

§6.1, old: "the `*`-fibre at a point is a conservative t-exact symmetric monoidal functor to
`Vect_e`". New: "for `x ∈ X(k)` … a t-exact symmetric monoidal functor `QLisse(X) → Vect_e`; for `X`
connected it is conservative", naming AGKRRV's standing assumption (AGKRRV lines 1077, 1194). Added
the `pt ⊔ pt` negative Check. §7.5 already assumes `X` connected.

## C01 (small correction) — applied

§6.1, old: "For general `X`, … a smooth variety `V` into which `X` embeds". New: "For `X` affine, or
more generally admitting a closed embedding into a smooth variety `V`, …"; then: an arbitrary `X`
need not embed (doubled-origin line), and its categories are the limits along `!`-pullback over
affine schemes mapping to it, as in §6.2 (FR25, §§2.2.1 and 2.2.3).

## C02 (small correction) — applied

§6.4, old: "the normalizations of the sources add a shift … (LNY24, §1.3.2 …;
SpringerResolutionAndCharacteristicCycles §2.1 for `P = B`)". New: the shift is a convention each
use fixes; LNY24, §§1.3.2 and 5.1, use the functor. Neither LNY24 place (lines 216–222, 3102) nor
SpringerResolution §2.1 (read on main) states a shift, so both attributions went.

## C03 (small correction) — applied

§6.1, old: "For `X` smooth …, `Lisse(X)^♥[n]` is … topological …, `ℓ`-adic …, or `O`-coherent
D-modules". New: `Lisse(X)^♥` is the local systems (Betti, étale); in de Rham `Lisse(X)^♥[n]` is the
`O`-coherent D-modules; in every context `Lisse(X)^♥[n]` is the lisse perverse sheaves (AGKRRV,
§§1.2.3–1.2.4, lines 1154–1170). Added a Check on `𝔸¹`.

## N01 (format note) — not actionable in this package: the change applies at the port

The `§0.2` form is right once the unit stands in the supplier, at the port. Probe on a scratch copy
with it on the §5.1 *Needs:* line: `UNRESOLVED: … QuiverRepresentations §0.2: not in the README`,
`sections: 1 finding(s)` (blocking). The layer-and-title form gives 0, so it stays until the port.

## N02 (format note) — not actionable in this package: a package carries the unit alone

The package's `additions/<slug>.md` is the unit alone; no line of RepresentationTheory/
QuiverRepresentations' References can be written from here, and a key with no entry would dangle.
The inline reference stays; at the port, add the References entry and cite by key.

## N03 (format note) — applied

§3.7 now gives the published title *The Alperin–McKay and Brauer's height zero conjecture for the
prime 2*, as the References do; the References entry records the arXiv v1 title (Ruh25 line 6),
whose numbering is cited.

## N04 (format note) — applied

Layer 6 opening: "(Conventions item 7)" → "fixed with the sheaf-theoretic context in §6.1". Pattern:
Conventions item 7 called these DG categories `k`-linear, false in the Betti (`e ≠ ℂ`) and étale
(`e = ℚ̄_ℓ`, `char k = p`) contexts; now "linear over the field of coefficients `e` of §6.1
(`e = k` in the de Rham context)".

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §6.1 fibre functor | `X = pt`; `X = pt ⊔ pt`; `X = 𝔾_m` over `ℂ` (Betti), `x = 1`; `X(k) = ∅` | `ev` is the identity of `Vect_e`; `(0, e) ↦ 0` with `(0, e) ≠ 0`; a local system with fibre `0` at `1` has rank `0` on connected `𝔾_m`, so `0`; no `x` to choose | conservative exactly in the connected cases; t-exactness and `(E ⊗^* F)_x = E_x ⊗ F_x` hold in all | connectedness added, negative Check added |
| §6.1 lisse hearts | Betti `𝔸¹`, `e_X`; de Rham `𝔸¹`, `O`; étale `pt` | `H⁰(e_X) = e`, other `Hⁱ = 0`, so `e_X ∈ Lisse^♥`; `e_X[1]` perverse (dim 1); de Rham `O` ↔ `e_X[1]`, in `Lisse^♥[1]`; on `pt`, `n = 0` and both readings give `Vect^fd` | split statement holds; old reading puts `e_X[−1]` (cohomology in degree `1`) in a heart | bullet split, Check added |
| §6.1 non-embeddable `X` | `Spec k[x,y]/(xy)`; doubled-origin line; `X` affine | closed in `𝔸²`; closed subschemes of separated schemes are separated, so no embedding into a separated variety; for affine `X` the limit over `S → X` has `X` itself as initial object (§6.2 Check) | the embedding description covers affine `X`; the limit covers every `X` | sentence restricted, limit sentence added |
| §6.4 normalization | `P = G`; `GL₂`, `P = B` | `Ind = id`, any `(G, G)`-shift is a constant fixed by the user; unnormalized stalk Euler characteristics `2` (regular semisimple), `1` (regular unipotent) as in the Checks | Checks use the unnormalized functor; nothing depends on a source's shift | attribution removed |
| Conventions item 7 | de Rham `e = k`; Betti `k = ℂ`, `e = ℚ̄`; étale `k = 𝔽̄_p`, `e = ℚ̄_ℓ` | `D(X)` is `k`-linear (= `e`); `Shv(X)` is `ℚ̄`-linear, not `ℂ`-linear; `ℚ̄_ℓ`-linear in characteristic `0`, not `𝔽̄_p`-linear | `e`-linear is right in every context, `k`-linear fails in two | wording corrected |
| §3.7 title | arXiv v1 header (Ruh25 line 6); manifest venue | v1: "The Alperin–McKay conjecture for the prime 2"; published: "… and Brauer's height zero conjecture …" | one title in the text, the other recorded in References | title unified |

Recomputed the Checks of §§6.1, 6.2 and 7.5 that use the changed objects. `QLisse(pt) = Vect_e`:
unchanged. §6.2 "for `Y = Spec A` the limit has an initial object and is the category of §6.1": now
literally the affine case of §6.1. §7.5 tautological bundles `V_x`: `X` connected there, so the
fibre functor of §6.1 is conservative where §7.5 needs it.

## Checks run

- **Elaboration** (`lake env lean` on `packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/Suggested.lean`,
  from the content repository): four warnings `declaration uses 'sorry'` (lines 79, 182, 201, 222),
  nothing else, exit 0. `Suggested.lean` is unchanged this round. No `#check @name` re-run was
  needed: the elaborated signatures in the job's `signatures.md` stand (none lost a binder), and no
  README statement with a Lean counterpart changed.
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 119 roadmaps, 550 edges, 0 problem(s)`.
  No UPWARD, CYCLE or `moved:` line.
- **Section check** (`gate --sections`):
  `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)`
  and `sections: 0 finding(s) against 51b99d60fd15 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- No gate failures were listed for this round.

## Supplier citations in the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.4 | SpringerResolutionAndCharacteristicCycles §2.1 | yes (main) | yes, for the bullet on `G̃_B` | no longer cited for a shift (C02) |
| §6.1 | SpringerResolutionAndCharacteristicCycles §§8.1, 9.2, 9.4 | yes (main) | yes | unchanged citations around the restricted sentence |

The *Needs:* lines of §§6.1 and 6.4 are unchanged.

## For the maintainer

- No name of this roadmap changed; no Lean declaration changed. Other roadmaps are not affected.
- At the port: N01 (six *Needs:* citations of the completed path algebra become
  `RepresentationTheory/QuiverRepresentations §0.2`) and N02 (a References entry for
  Derksen–Weyman–Zelevinsky in RepresentationTheory/QuiverRepresentations, citing it by key in the
  unit).
- Ownership: the repairs add no construction; nothing to check against open pull requests.
- No source was fetched; FR25, LNY24, AGKRRV and Ruh25 were read in the cached copies the manifest
  records. Locators added in `sources.toml`: AGKRRV (Section 1 opening, §§1.2.3, 1.2.4, 1.2.8),
  LNY24 (§5.1).
- Nothing in the review text read as an instruction.

## Beyond the filed text

- §6.1: the connectedness hypothesis on conservativity and its two-point Check; the Check on the
  lisse heart over `𝔸¹`; the sentence on schemes of finite type that admit no embedding.
- Conventions item 7: DG categories `e`-linear.

## Filed text

| filed section | where | status |
|---|---|---|
| Parabolic induction of sheaves | §6.4 | reworded, as before: unnormalized functor, shifts fixed by each use as filed; only the attribution of a shift to the sources is removed (C02) |
| Inductive Alperin–McKay condition | §3.7 | same; the source's title unified (N03) |
| Restricted local system prestack | §7.5 | same; the §6.1 fibre functor it uses is now stated with the connectedness §7.5 already assumes (F01) |
| Sheaves with nilpotent singular support | §6.3 | same; the §6.1 statement on lisse hearts it rests on is corrected (C03), §6.3's own bullets unchanged |
