# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines changed since `fdb3467`. Accepted, with no finding. The change is confined to the generated `STATUS.md` and `PROGRESS.md`, which reached this branch through the merge of `main` and now record the real Weil representation ring of §1.2; `README.md` and `Suggested.lean` are unchanged, and the pull request's own change to the folder (the dyadic spinor norm, §4.7, citing GeometryOfNumbersAndQuadraticArithmetic §2.10) is as the previous review read it. Two small corrections and one format note, all about untouched text and none blocking. One bookkeeping fact about the declared gaps is left to the human reviewers.

## C01 — Untouched text: README, §1.3 *Needs:* line and the ReductiveGroups contract: `gap:split-orthogonal-regular-form` asks ReductiveGroups for an identification that its §9B.6 already states

The contract under "From TauCetiRoadmap.RepresentationTheory and ReductiveGroups" (line 3230) and §1.3's "ReductiveGroups Layer 9 with the identification requested there" (lines 230–231) present as missing something ReductiveGroups on `main` already supplies, so an implementer waits on a request that is already met. ReductiveGroups §9B.6 identifies `SO(q_{2n+1})` with the pinned model of the adjoint `B_n` datum and `SO(q_{2n})`, `n ≥ 2`, with that of the `D_n` datum, for the split forms `q_l = Σ_{i≤n} x_i x_{l+1−i}` (plus `x_{n+1}²` for `l` odd): the contract's two forms, for example `x₁x₃ + x₂²` and `x₁x₄ + x₂x₃`. `SO(q)` is a group scheme over `ℤ` there, so the comparison holds on `ℤ₂`-points by base change.

The fix, made as this pull request handles the spinor norm in §4.7: replace the "What ReductiveGroups must provide" bullet with a citation of ReductiveGroups §9B.6, and in §1.3 replace "with the identification requested there" with "§9B.6".

## C02 — Untouched text: six further statements are still requested of suppliers instead of being stated in them

The README has had these on `main` since before this pull request, and the pull request closes none of them, so each of the sections that uses one rests on a statement nobody owns: `gap:sp2g-lowest-weight-modules` and `gap:siegel-adelic-lift` (AutomorphicFormsOnReductiveGroups, contract lines 3045 and 3052), `gap:gross-volume-rationality` (AutomorphicSpectralTheory §6.17, line 3104), `gap:scalar-lowest-weight-packet-character` (ModularityAndLanglandsExtensions §3.22, line 3124), `gap:boecherer-theta-image` (MetaplecticAutomorphicForms §6.14, line 3145) and `gap:conway-group-average-charpoly` (CFSGBasicProperties P2-L, lines 2632, 2649 and 3219).

The repair is the one §4.7 received: state each in its supplier as a new section at the end of the layer whose subject it is, and cite that section here in place of the request; a statement special to this roadmap is stated in this roadmap instead. This pull request is a natural place for it but need not be the one.

## N01 — Untouched text: two headings in Layer 4 name masses that their sections do not determine

The heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1476) and the label "4.17 The masses of Sp₁₆" (line 1555) promise more than the text delivers: §4.13 itself says the masses are determined only through `SO₁₃` and `Sp₁₂`. The words after the numbers could read "Mass tables through SO₁₃ and Sp₁₂" and "Recovery with part of the masses known".

## Previous findings

The previous review (at `fdb3467`) had no finding. Its small correction and its format note concern untouched text that this change does not affect; neither is repaired, and both are written again above as C01 and N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.2 multiplication rule, as the status text now cites it (`I_a I_b = I_{a+b} + I_{a−b}`, `I₀ = 1 + e`) | `a = b = 1`; `a = 2, b = 1`; characters on the circle and trace at `j` | `(T+T⁻¹)² = T²+T⁻²+2`, trace at `j`: `0·0 = 0 = 1−1`; dims `4 = 2+1+1`. `a≠b`: `4 = 2+2`; `I_{−1} = I_1` matches README's `I_{|a−b|}` | agree | none |
| Status text: characters are the pairs `(f, c)`, `f` symmetric, `c ≡ f(1) mod 2` | `x = a·1 + b·e + Σ c_w I_w` | `f(1) = a+b+2Σc_w`, `c = a−b`; `a−b ≡ a+b mod 2`; conversely constant term and `c` recover `a, b` | consistent with §1.2's basis | none |
| Status text: `K∞^{≤w} ⊆ K∞^{≤w+2}`, `I_w²` leaves it | `w = 23` | `I₂₃² = I₄₆ + 1 + e`; `46 > 23` and `1 ∉ K∞^{≤23}` (odd `w`); README Check says the same | agree | none |
| Status frontier: `det I_w = e^{w+1}` (§1.4) | `w = 0, 1, 11` | `det Ind χ (j) = −χ(j²) = −(−1)^w`; `w=0`: `det(1+e) = e`; `w=11`: `e¹² = 1`, README Check | agree | none |
| §4.7 at `p = 2` from GeometryOfNumbersAndQuadraticArithmetic §2.10 (the pull request's own change, unchanged since `fdb3467`) | `q = xy`, `diag(3, 1/3)`; `q = x²+y²`, rotation by a quarter turn | spinor norms `3` (unit class) and `2` (not a unit; form has `det(c+cᵀ) = 4`, excluded by regularity) | hypothesis covers the use | none |

The rows for the untouched statements stand as in the previous review, of `fdb3467`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| STATUS.md, coverage and frontier (generated) | AutomorphicFormsOnReductiveGroups §2.5 | yes, "Weil groups and archimedean parameters" | yes: `W_ℝ` and its irreducible representations, as README §1.2 needs | generated text of `main` |
| STATUS.md, frontier (generated) | AutomorphicLFunctionsAndLocalFactors §AL.1.4 | yes, "Canonical archimedean factors" | yes | names the roadmap only; README §1.4 gives the section |
| §4.7 *Needs:* (unchanged since `fdb3467`) | GeometryOfNumbersAndQuadraticArithmetic §2.10 | yes, 2.10.1 at this head | yes: any local domain with fraction field of characteristic not 2, so `ℤ₂` | as in the previous review |

- Change since `fdb3467`: `PROGRESS.md` (+7) and `STATUS.md` (+20, −12) only; `README.md` and `Suggested.lean` byte-identical. Against `main` the folder still differs by the 18 README lines on §4.7.
- Source locators: none in the changed passages; no target of the seeded sample lies in them (README unchanged).
- Library declarations: the status text links Tau Ceti declarations of a commit later than the pin (`f98bd9c` has no `WeilGroup/Archimedean/RepresentationRing.lean`), so no README item is realised at the pin and no item needs a declaration name.
- Cross-roadmap citations resolved at this head: AutomorphicFormsOnReductiveGroups §2.5, AutomorphicLFunctionsAndLocalFactors §AL.1.4, GeometryOfNumbersAndQuadraticArithmetic §2.10, ReductiveGroups §9B.6; the supplier folders of the last two and ModularityAndLanglandsExtensions are unchanged since `fdb3467`.
- Automatic checks at this head: all of the worker's passed, the targeted build included. Dependency check: `depcheck: 33 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every file the pull request changes against `main` lies in a roadmap folder of its own.
- Elaboration of `Suggested.lean` with `lake env lean`: `sorry` is the only warning (lines 92, 135, 148, 160). The file is unchanged: no signature comparison or one-tactic probe was due.
- The roadmap as a record: eight layers at the merge base and at this head, same titles; no id removed. No open pull request drops an id this README cites; the open pull requests that touch this pull request's files conflict in other folders only.
- Pull request's text: the description's row "GeometryOfNumbersAndQuadraticArithmetic §2.10, §2.11, §6.12" covers this folder's change; the status and progress files are `main`'s and need no mention. No sentence is contradicted by this folder.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions and OrthogonalTamagawaAndLatticeMass on `main` (the closest open roadmaps are revisions of the last; the list by results and headings is empty); the changed passages share nothing with them.

Source independence: changed passages only; the 2 changed passages (the status file and the progress entry, both generated) compared with 1 source (CT20 §2.1), none shared beyond the forced multiplication rule; largest share CT20, unchanged by the diff; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the classification theorems of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), built on Arthur's endoscopic classification and Taïbi (2017); Chenevier–Taïbi (2019) realises the weight-13 forms on the Leech lattice; §4.7 is CT20 Proposition 3.7. Rests on the README's sources.

## Not verifiable

- The Tau Ceti declarations the status and progress text link (`RealWeilRepRing` and its lemmas) are not in the pinned Tau Ceti; the generated prose was checked against README §§1.2 and 1.4 by computation only.

## Source issues

- none

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `integral-spinor-norm-units`, which the README no longer declares (§4.7 cites GeometryOfNumbersAndQuadraticArithmetic §2.10), and lacks `sp2g-lowest-weight-modules` and `split-orthogonal-regular-form`, which the README declares.
