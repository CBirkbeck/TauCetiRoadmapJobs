# FIX-RT-PressureLawsAndTaggedPackets~1

Repair of red-team round 1 (passes a and b) of `packages/PressureLawsAndTaggedPackets`. The two
reviews raise one finding each, and they are the same defect, so it is settled once below.

## RT-PressureLawsAndTaggedPackets~1a/F01, RT-PressureLawsAndTaggedPackets~1b/F01 (P2) — applied differently

Old: caps were stated only in the route of 5.8 (which needs 5.5), yet 5.5 used them. New: section
**2.13 Caps from the pressure laws and rebates**, ending Layer 2: for `K` Galois, Laws and Rebates
give, for every `m`, some `T ≥ 0` with `Caps(κ, m, T)`; needs §§1.6, 1.8, 1.10, 2.5, 2.7, 2.11;
5.5 and 5.8 cite it.

Verification. The finding holds. In OAI26lib, `Analytic/DES/Caps.lean`, theorem `caps` has the
signature `(ι : K →+* F) (m : ℕ) : ∃ T, 0 ≤ T ∧ Caps P ι m T`. Its variable block is `[Laws P]`,
`[IsGalois ℚ K]`, `[Rebates P]`, with no WAPI and no Harvest. The proof picks a prime
`p ≥ |discr K| + 1` and uses `Rebates.rebate … .tag` and `Flow.Laws.aligned`, then
`Codec.safe_exists` for the count of high parts. `Analytic/DES/Shadow.lean`, `Fade.shadow` calls
`caps P ι m` before anything of `destruction`. So 5.5 rested on a clause of 5.8, and 5.8 needs 5.5.

Why the repair differs from both suggestions. Pass a put the statement inside 5.5. Pass b gave it a
section of its own before 5.5, which would mean renumbering. The rule for such cycles is that the
shared part becomes a new section at the end of the layer where it can first be done. The caps
theorem rests only on Layers 1 and 2 (1.6, 1.8, 1.10, 2.5, 2.7, 2.11), so it goes at the end of
Layer 2 as 2.13. No section is renumbered, and 5.5 now rests only on earlier sections.

What changed, item by item:

- New §2.13: the statement above, with a route in two steps.
  - Step (1): the reveal law and `Q(v, 0, exact(s, f)) ≤ s·ent(f) ≤ s·rangeLog f` of 1.8, together
    with the tag clause of 2.7 at one prime `p > abs(d_K)`, bound the desk's entropy by
    `rangeLog(high parts) + N(n_K m log p − m ℓ_b)`.
  - Step (2): the high parts are counted by disjoint translates of a fundamental domain of the
    lattice of `𝒪_K`. In Hartley coordinates that lattice has covolume `abs(d_K)^(1/2)`: Mathlib
    `NumberField.mixedEmbedding.covolume_integerLattice` gives `2^(−r₂) abs(d_K)^(1/2)`, and the
    Hartley change has determinant 2 at each complex place. The fundamental domain is from
    `ZLattice.isAddFundamentalDomain`, and the ball case uses `EuclideanSpace.volume_ball` with
    `Γ(N/2+1) ≥ (N/(2e))^(N/2)`. The terms `n_K m log p` cancel.
  - All three Mathlib names were checked at the pin: `Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean:127`,
    `Mathlib/Algebra/Module/ZLattice/Basic.lean:645`, `Mathlib/MeasureTheory/Measure/Lebesgue/VolumeOfBalls.lean:308`.
- Layer 2 opening: one sentence saying that 2.13 derives caps. Layer 2 Dependencies: "2.13 needs 1.6,
  1.8, 1.10, 2.5, 2.7 and 2.11."
- 5.5 route: "Caps bounding dev" becomes "take `T` from 2.13 … the caps of 2.13 bound `e` above".
  *Needs:* §§2.5, 2.7, 2.11, 5.2, 5.3 becomes §§2.5, 2.7, 2.11, 2.13, 4.1, 5.2, 5.3. The added 4.1
  is pass b's N01.
- 5.8 route: "caps come from the tag clause of 2.7 at one prime … (OAI26lib: …caps)" becomes "caps
  are 2.13". 2.13 is added to its *Needs:*. The Layer 5 Dependencies follow.
- Summary guide, scope and ownership: Layer 2 "derives caps from the pressure laws and rebates (2.13)".
- Supplier contracts, From Mathlib: one bullet for the three Mathlib names of 2.13.
- `Suggested.lean`, module docstring: §2.13 is added to the list of statements that are not statable
  at the pins. It lacks the same carriers as §§5.2, 5.5 and 5.7 (setups, batches, Laws, Rebates,
  Caps).

**A correction this repair needs (2.11 and 5.1).** Section 1.10 defines `e = e_x/N` for a batch,
where `e_x` is the desk's entropy. But 2.11 wrote Caps, Coarse and Calibrated, and 5.1 wrote `dev`,
with `e_x`/`e_z`. The library's statements use `x.e`, which is `Batch.e := x.desk.e / x.N`, the
entropy per lane (`Sharp/Batch.lean`; `Analytic/Calibration.lean`, `Caps.cube`, `Caps.rms`, `Coarse`,
`Calibrated`). Read literally, Caps bounded the desk's entropy by a quantity independent of `N`, and
2.13 would then be false for many lanes. For example, the Grading desk on `{−1, 0, 1}^N` has
`e_x = N log 3`. 2.11 now says "For a batch `x`, `e = e_x/N` is its entropy per lane, as in 1.10",
and uses `e` in the four places; `dev(w, z) = 1 + abs(e − n_K w)` names `e` likewise in 5.1.

## Small corrections and format notes

All were checked and applied, except one clause of pass b's N01, explained at the end.

- a/C01 (library pointers). Checked against the files at the cited commit: `PowerTag` is a `def` in
  `Sharp/Batch.lean`; `discFactor` is a `def` in `Sharp/Target.lean`; `vol` is a `def` in
  `Analytic/Alphabet.lean`; `ray` is a `def` in `Analytic/Zeta/Xi.lean`. Each name was moved to its
  file in 1.9, 2.12, 2.8 and 3.2. `Analytic/Box.lean` and `Analytic/RMSVol.lean` stay cited as files.
- a/C02 (5.5 route, "rescaled by `e^i`"). `Fade.shadow` sets `D := 10 * exp i`,
  `H := d K * (C * m^2 * exp (-i) * i) + m^2 * envelope K D / 2` and
  `V := 2 + m + d K * (T + |rdLog K|)`, with `shelf_high`; no batch is rescaled. The route now states
  this shelf, `H` (with `E` the supremum of `abs(kernel_K(A, A; 0, 0))` on the shelf) and `V`. I
  recomputed the dev bound: `e ≤ n(w + T − R/2) − mℓ` and `e ≥ n(w − R/2) − mℓ − 1` with `ℓ < 1`
  give `dev ≤ 2 + m + n(T + abs(R))`.
- a/C03 and b/C03 (4.4(b)). Checked against the pinned
  `TauCeti.hasLaplace_toMeromorphicNFOn_or_exists_rightmost_real_pole_of_ae_le_exp`
  (`TauCeti/Analysis/LaplaceTransform/Meromorphic.lean:191`). Under an upper bound, a rightmost real
  pole has a negative real trailing coefficient. At a real point `z ∈ (0, 1)` of the spectrum,
  `toll(A, B; z) > 0`; for refBand at `z = 3/4` it is `0.2622·0.0964/0.1875 = 0.1348`. So the upper
  bound alone gives `Z(K)`. Pass b's form was applied in the README and in Lean:
  - `zerosOnLine_of_one_sided` now takes
    `hG : (upper bound) ∨ ((∀ s : ℝ, xi K s ≠ 0) ∧ lower bound)` in place of
    `hreal` plus a disjunction.
  - (c) now reads "either `σ < 1` or no real zero", because the case `σ ≤ −1` is an upper bound.
  - The route, the Check (now "needed for the lower bound"; `e^(t/4)` fails the upper bound for
    `ε < 1/4`) and the summary sentence were updated.
  - 5.4 uses the lower bound for `ℚ` with 3.6(e), and (a) for `K`, so it is unchanged.
- a/C04 and b/C02 (5.6, Galois). The library uses `IsGalois` through `Wash.power_limit` and
  `kernel_sum` (`Power.lean` has `variable {K} [IsGalois ℚ K]` and omits it only for `ping_symm`,
  `ideal_symm`, `energy_zero`). Those are its spectral lemmas, which the README states for every
  number field (3.6, 4.1). I followed the route step by step:
  - the spectral energy on the line;
  - `abs(c) ≤ 1` from `−1/n_K ≤ c ≤ 1`;
  - the symmetry of `ideal`;
  - the wash weights;
  - the hue bound `b ≥ 1 + (n_K + 1) sup abs(p)`;
  - the cancellation by `p`, a real zero of `ξ_K` at `1/2` being taken by the constant term.

  No step uses a Galois group. The hypothesis was dropped from 5.6 and from `Shadow.height_nonneg`,
  with a sentence saying why the library has it. The summary's "over a Galois field" and the
  docstring were updated. With the hypothesis gone, `Mathlib.FieldTheory.Galois.Basic` was no longer
  used, and its import line was removed.
- b/C01 (2.10 fee). `Design.Good` (`Sharp/Encoder.lean`) has `fee_pos : 0 < d.fee` with no mode,
  and `fee_le` depends on the mode. The text is now "`0 < fee`, with `fee ≤ e^(−g)` in soft mode and
  `fee ≤ Cg²` in hard mode".
- a/N01. The `Shelf` docstring now says it is unrelated to Mathlib's class `Shelf`
  (`Mathlib/Algebra/Quandle.lean:99`).
- a/N02 and b/N02. "§6.5 there" in 3.6 is now "ZerosOfLFunctions §6.5" (on main: "### 6.5 The
  edges"). The Layer 3 opening is now "No theorem of this layer assumes `K` Galois, the closed forms
  for Galois `K` in 3.6 and 3.7 aside".
- a/N03. 5.3 gains "No section of this roadmap exhibits a shadow: by 5.4 a shadow of any `K` gives
  `Z(ℚ)`, which is the Riemann hypothesis (3.5)". This is prose, outside the *Needs:* line.
- b/N01. 3.6 was added to the *Needs:* of 4.2 (its route uses 3.6(b)), and 4.1 to that of 5.5; the
  Layer 4 and 5 Dependencies follow.
  - Not applied: the third clause asks to put the ZerosOfLFunctions §5.6 comparison of the third Check
    of 3.7 on a *Needs:* line, or to mark it as used by the Check only. It already stands under
    **Checks.**, and a *Needs:* line holds prerequisites only. Adding it would create a scheduling
    edge for a sanity check, so it is left as it is.

## Adversarial mathematics pass (statements added or changed)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.13 caps, cube clause | `K = ℚ` (`n = 1`, `R = 0`), `m = 1`, `p = 2 > abs(d) = 1`, `e^w = 10` | integers with `abs(y) ≤ 5`: 11; high parts `⌊y/2⌋ ∈ [−3, 2]`: 6; bound `(10 + T)/2` with library `T ≥ 2(1 + 2·1) = 6`: `8 ≥ 6`; `e^w + T = 16 ≤ 10e^0.6 = 18.22` | holds | new section |
| 2.13 per-lane reading | wrong variant: Caps on the desk entropy `e_x` | Grading desk on `{−1,0,1}^N`: `e_x = N log 3`, while the cap `w + Te^(−w)` is fixed | the wrong variant is false for large `N`; the per-lane `e` (library `Batch.e`) is right | 2.11, 5.1 notation |
| 2.13 covolume | `ℚ(i)`: `ℤ[i] → (a + b, a − b)` | `abs(det) = 2 = √4`; mixed space `2^(−1)·√4 = 1` | agrees with `covolume_integerLattice` times 2 per complex place | none |
| 2.13 ball volume | `N = 1, 2`; `Γ` bound | `2R ≤ √(2πe)R = 4.13R`; `2πR² ≤ 2πe R² = 17.08R²`; `Γ(2) = 1 ≥ e^(−1) = 0.368`, `Γ(1.5) = 0.886 ≥ 0.429` | holds | none |
| 2.13 degenerate | `m = 0` (`q = 1`); `K` not Galois | tag budget `0`, the bound reduces to the lattice count; Rebates quantifies only over Galois `K` | the Galois hypothesis is needed for the tag clause | none |
| 5.5 coarse step | `i = 10`, band `≈ (22026.5, 33039.7)`, `D = 220264.7` | `1/D = 4.5·10⁻⁶ ≤ a`; `b ≤ D`; `b − a = 11013 ≥ 1/D`; `b ≤ 2a` | on the shelf | route rewritten |
| 5.5 `H`, `V` | coarse bounds | `n·excess ≤ nCm²e^(−i)i ≤ down + H` as `down ≥ −m²E/2`; `abs(e − nw) ≤ 1 + m + n(T + abs(R))` | holds | route rewritten |
| 4.4(b) upper bound | real zero `z = 3/4`, `A = B = refBand` | `toll = 0.2622·0.0964/0.1875 = 0.1348 > 0`, so its term `0.1348e^(t/4)` breaks every upper bound with `ε < 1/4` | consistent: a real point forbids the upper bound | hypothesis dropped from that branch |
| 4.4(b) lower bound | same | `0.1348e^(t/4) ≥ −Ct`, pole at `1/4` with positive coefficient | hypothesis needed (Check) | Check reworded |
| 4.4(c) | `σ = −2`; `σ = 0.5`; `σ = 2` | `G ≤ Ct/3`; `−(2/3)Ct ≤ G ≤ 2Ct`; `G ≥ −Ct/3` | the first two need no hypothesis, the third needs it | "`σ < 1`" |
| 5.6 for every `K` | `ℚ(∛2)` (`n = 3`, `r₁ = r₂ = 1`); `z = 1/2 + i` | hues in `[−1/3, 1]`, so `abs(c) ≤ 1`; `1 − z = z̄`, `z(1 − z) = 1.25 = abs(z)²`, so `flash(1 − z) = conj flash(z)`; a zero at `1/2` is handled by `p`'s constant term | no Galois step | hypothesis dropped |
| 2.10 `Good` | hard mode, `fee = −1` | good before the fix, not in the library (`fee_pos`) | fixed | text |
| `zerosOnLine_of_one_sided` (Lean) | elaborated type | `(∀ ε > 0, ∃ C, ∀ᶠ t, kernel ≤ C e^(εt)) ∨ ((∀ s : ℝ, xi K ↑s ≠ 0) ∧ ∀ ε > 0, ∃ C, ∀ᶠ t, −(C e^(εt)) ≤ kernel) → ZerosOnLine K` | matches README 4.4(b) | restated |
| `Shadow.height_nonneg` (Lean) | elaborated type | `{K} [Field K] [NumberField K] {D H A m}, Shadow K D A m H → 0 ≤ H` | matches README 5.6 | binder removed |

## Checks run

- **Elaboration.** `lake env lean packages/PressureLawsAndTaggedPackets/Suggested.lean`, run from the
  content checkout, exits with 0. Its output is 8 warnings `declaration uses 'sorry'`, at lines 166,
  172, 181, 213, 221, 230, 312 and 318: the 8 theorems. There are no errors. No `TauCeti.*` object
  file was missing.
- **Signatures.** I put `#check @…` for all 41 declarations in one scratch copy and elaborated it
  once, with no errors. Two declarations changed against the worker's `signatures.md`:
  `zerosOnLine_of_one_sided` (new hypothesis shape, as above) and `Shadow.height_nonneg`
  (`[IsGalois ℚ K]` gone). The other 39 types are unchanged, and no section binder is lost.
- **Dependency check** (`gate --depcheck … --movable`):

  ```text
  depcheck: 63 roadmaps, 227 edges, 0 problem(s)
  ```

  There is no UPWARD and no CYCLE line.
- **Section check** (`gate --sections`):

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
  sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Citations** (`roadmaps resolve`): no cross-roadmap citation and no Lean name found nowhere. The
  tool did not check names outside TauCetiRoadmap. I checked the three new Mathlib names by grep at
  the pinned Mathlib (files and lines above).

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.11 | RankAndOrderOfVanishing §4.1 | yes, at the head of its open pull request (new roadmap) | yes: `P(σ)` | citation unchanged; only the notation `e` changed |
| 3.6 | ZerosOfLFunctions §5.6a | yes, on main ("### 5.6a Ordinate summability of the zeros") | yes | unchanged |
| 3.6 | ZerosOfLFunctions §6.5 | yes, on main ("### 6.5 The edges") | yes: no zero of the completed function on `Re s = 1` or `0` | the shorthand "§6.5 there" is now spelled out |

2.13, 4.2, 4.4, 5.3, 5.5, 5.6 and 5.8 cite no other roadmap.

## Ownership, sources, pins

- 2.13 is this roadmap's own. It relates interfaces that only this roadmap defines (Laws, Rebates,
  Caps). `roadmaps grep -i 'rebates|pressure laws|Caps\('` over main and the open heads finds no
  other owner; its only hits are an unrelated `caps(t)` in KhovanovArcAlgebras. No board package
  other than this one states it. No supplier addition is made, `additions.json` stays
  `{"additions": []}`, and the `gaps` list of the plan stays empty.
- Sources: the only work used is OAI26lib, already in `sources.toml`. I read its files at the
  recorded commit from the open repository: `Analytic/DES/Caps.lean`, `Codec.lean`, `Shadow.lean`,
  `Response.lean`, `Power.lean`, `Wash.lean`; `Analytic/Calibration.lean`; `Sharp/Batch.lean`,
  `Encoder.lean`, `Target.lean`; `Analytic/Alphabet.lean`; `Analytic/Zeta/Xi.lean`. No new source,
  no manifest change and no `needs-references.toml`.
- No text in the reviews was taken as an instruction. Nothing suspicious was found.

## For the maintainer

- No name that another roadmap cites has changed. Two Lean signatures changed:
  `zerosOnLine_of_one_sided` (its hypotheses are now one disjunction `hG`, and the separate `hreal`
  is gone) and `Shadow.height_nonneg` (no `[IsGalois ℚ K]`). Both are stronger statements, and no
  roadmap cites them.
- New section id 2.13 (Layer 2). No section is renumbered.
- The 2.11 and 5.1 notation fix (`e` per lane instead of `e_x`) brings the README in line with the
  library. It was needed so that 2.13 is true; the reviews did not raise it.
