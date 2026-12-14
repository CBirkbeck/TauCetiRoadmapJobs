# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `e08abbd`: ten lines of `README.md`, which repair the previous review's first small correction, and the generated `PROGRESS.md` and `STATUS.md`, which are `main`'s own. The three changed citations (§AG2.6.27 in the *Needs* line of §11.2 and in the contract list, §AG2.6.6 for the premise) resolve on `main` and state what is used, and I recomputed the Checks of §11.2 at `p = 2`. There is no finding. Four small corrections (one about the description, three carried in untouched text) and one format note remain, none blocking; nothing is left for a human to decide.

## C01 — The description has no entry for this roadmap, and three of its citations still name a layer where the description says a section is named

The description says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it lists no entry for KloostermanMomentsAndPotentialAutomorphy. At this head the proof sketch, the *Needs* line of §11.2 and the two contract entries cite §§AG2.6.6 and AG2.6.27, but three places still cite the layer for that one section's object: the Check of §11.2 that ends "the input is Layer AG2.6" (line 2372), the scope bullet "Layer AG2.6 owns local–global compatibility at the coefficient prime for regular algebraic polarized cuspidal representations of totally real fields" (lines 2673–2675), which is the statement of §AG2.6.27, and the contract entry "Layer AG2.5, full away-prime compatibility" (line 3031), which carries the title of §AG2.5.3.

Either write §AG2.6.27 in lines 2372 and 2673, or add an entry to the description, for example: "KloostermanMomentsAndPotentialAutomorphy: no layer is divided. In §11.2's proof sketch and *Needs:* paragraph and in the supplier contracts, the coefficient-prime comparison and its premise cite AutomorphicGaloisRepresentationsPartII §§AG2.6.27 and AG2.6.6 in place of Layer AG2.6; a Check of §11.2, Scope and ownership and the citations of Layer AG2.5 stay layer citations." The citation of Layer AG2.5 is better left as it is: §AG2.5.3 is stated for CM fields, and the totally real case used here is reached through the layer.

## C02 — Untouched text: README.md declares six supplier gaps that it already had on `main`

Each is a statement of this roadmap that rests on a contract no supplier states:

- gap:toric-exponential-sum-hodge-bound and gap:toric-exponential-sum-ordinarity, used in §1.7 (lines 532–560), with contracts on PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (lines 2810, 2823);
- gap:irregular-stationary-phase, used in §§4.1 and 5.4 (lines 1044, 1065, 1267, 1288), with its contract on MixedHodgeModulesAndIrregularHodgeTheory (line 2876);
- gap:nori-weight-filtration, used in §§4.4 and 7.4 (lines 1146, 1773), with its contract on MotivesAndAlgebraicCycles (line 2961);
- gap:higher-thickness-picard-lefschetz, used in §9.1 (lines 2043, 2060), with its contract on PadicDifferentialEquationsAndRigidCohomology §RD.7.20 (line 2804);
- gap:orthogonal-motive-root-number, used in §11.3 (lines 2394, 2406), with its contract on MotivesAndAlgebraicCycles (line 2966).

The repair belongs in a separate pull request: state each one in its supplier as a new section at the end of the named layer and cite it from here, or state it in this roadmap if it is special to it.

## C03 — Untouched text: the contract of gap:irregular-stationary-phase (line 2876) is false as written, because a part of slope strictly between 0 and 1 at `∞` makes the transform singular at `τ = 0`

The contract allows "parts of slope different from one" beside the factors `E^{c_i t} ⊗ R_i` and asserts that the inverse transform is smooth on `𝔸¹ ∖ {c_i}`. Take `π(x) = x²` and `M = π_+E^x ⊕ E^t`. At `∞`, `π_+E^x` has the factors `e^{±t^{1/2}}`, of slope `1/2`. The phase `tτ + t^{1/2}` is critical at `t^{1/2} = −1/(2τ)`, with critical value `1/(4τ) − 1/(2τ) = −1/(4τ)`, so the transform carries `E^{−1/(4τ)}` at `τ = 0`, while the only `c_i` is `1`. The roadmap applies the contract only to `⊕_j E^{2(2j−k)t} ⊗ L_{−1}^{⊗k}` (§5.2), so requiring the extra parts to have slope greater than one, or dropping the clause, keeps every use. The three previous reviews made the same remark.

## C04 — Untouched text: §§10.3 and 11.2 cite ArithmeticGaloisRepresentations §2.7 for local constants of Weil–Deligne representations, which that section does not state

A reader who follows the citation in the first proof sketch of §11.2 ("§2.7 (equality of local constants)") or the contract entry ("local constants and their invariance under the same filtration") finds only constants of characters: on `main`, §2.7 of ArithmeticGaloisRepresentations has Tate's character constants by Gauss sums, test-function evaluations, the root-number product formula and character globalisation, and that roadmap says that the higher-rank Deligne–Langlands constants and their Weil–Deligne extension are ArtinRepresentations §2.4's. §10.3 (lines 2153, 2165) uses "the local constants of ArithmeticGaloisRepresentations §2.7" for higher-rank parameters in the same way, and the *Needs* line of §11.2, which this change rewrote, still lists "§§2.5–2.7" for it.

A separate pull request would cite ArtinRepresentations §2.4 for the Weil–Deligne constant and its multiplicativity in §§10.3 and 11.2 and in the contract list, keeping ArithmeticGaloisRepresentations §2.7 for the character constants and the conventions. ArtinRepresentations is on `main`.

## N01 — In the proof sketch of the slope theorem (line 2327), "its Layer AG2.5" has §AG2.6.27 as its antecedent

"AutomorphicGaloisRepresentationsPartII Layer AG2.5" would read unambiguously.

## Previous findings

The previous report (of `e08abbd`, accepted) had no finding; its small corrections and format note stand as follows.

- C01 — repaired: the *Needs* line of §11.2 reads "Layer AG2.5 and §AG2.6.27", the contract entry opens "§AG2.6.27, totally real polarized coefficient-prime descent", and the premise is "defined in AutomorphicGaloisRepresentationsPartII §AG2.6.6". What is left of it is C01 above.
- C02 — not repaired: the six `gap:` tokens and their "must provide" contracts stand (C02 above).
- C03 — not repaired: line 2876 still allows "parts of slope different from one" (C03 above).
- C04 — not repaired: §§10.3 and 11.2 and the contract list still cite ArithmeticGaloisRepresentations §2.7 for Weil–Deligne constants (C04 above).
- N01 — not repaired: line 2327 still reads "and its Layer AG2.5 does the same at `ℓ ≠ 2`" (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §11.2 slope theorem, whose *Needs* line changed | `k = 3`, `p = 2` | moments over `𝔽₂, 𝔽₄, 𝔽₈`: `3, −17, 63`; `Z₃ = 1 + 3T − 4T²`, `M₃ = 1 + 4T`, `v₂(4) = 2` = Hodge slope `2` | holds |
| same | `k = 5`, `p = 2` | moments `−5, 111, 703, −4353`; `Z₅ = 1 − 5T + 68T² − 64T³ = (1 − T)(1 − 4T + 64T²)`; slopes `2, 4` | holds |
| §11.2 Check, `k = 13`, `p = 2` | moments over `𝔽₂ … 𝔽₁₂₈` | coefficient valuations `0, 0, 2, 6, 12, 20, 30, 42`; leading coefficient `−2⁴²`; bound `n(n − 1)` met | Check true |
| same, degenerate | `k = 1` | moments `−1, −1, −1, −1`; `Z₁ = 1 − T`, `M₁ = 1`, no slope asserted | holds |
| Contract entry for §AG2.6.27 (changed) against the supplier | `n = 1`, `n = 2` | supplier: full WD comparison, premise for `n ≥ 2`; entry: same, twist `|det|^{(1−n)/2}` trivial at `n = 1`, `|det|^{−1/2}` at `n = 2` | agree |
| Premise sentence (changed): §2.43 discharges `ExtremelyRegularIrreducibility n` of §AG2.6.6 | read both | §AG2.6.6 asks for one `(ℓ′, ι′)` with irreducible `r`; §2.43 gives a density-one set of `ℓ` | existence follows |

The rows for the untouched statements stand as in the previous review, of `e08abbd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.2 (*Needs*, changed) | AutomorphicGaloisRepresentationsPartII §AG2.6.27 | yes, on `main`; that README is identical at this head | yes: de Rham and the full Weil–Deligne comparison above `ℓ` for regular algebraic essentially self-dual cuspidal `π` over a totally real field, `n ≥ 2` under the premise | same section as the proof sketch |
| §11.2 (*Needs*, changed) | AutomorphicGaloisRepresentationsPartII Layer AG2.5 | yes, on `main` | yes: §AG2.5.2 (totally real or CM, semisimplified with monodromy bound) and §AG2.5.3 (full comparison, CM) | layer citation kept |
| contract list (changed) | AutomorphicGaloisRepresentationsPartII §AG2.6.6 | yes, on `main` | yes: defines `ExtremelyRegularIrreducibility n` for `n ≥ 2` as a hypothesis | — |
| contract list (changed) | AutomorphicGaloisRepresentationsPartII §AG2.6.27 | yes, on `main` | yes, as in the first row | — |
| contract list (same sentence) | ModularityAndLanglandsExtensions §2.43 | yes, on `main` and at this head (heading "Irreducibility of `r_{l,ı}(π)` for density-one l") | yes | unchanged text |
| §11.2 (*Needs*, other items) | ArithmeticGaloisRepresentations §§2.5–2.7, 3.3, 5.3; ModularityAndLanglandsExtensions §§2.42, 2.49; PadicHodgeTheory §§3.2, 5.3; NoncommutativeAndEquivariantIwasawa §F.6.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.2–R07.3.3 | yes, as the previous review read them | yes, except §2.7 for Weil–Deligne constants (C04) | unchanged items |

- Change since `e08abbd`: 10 lines of `README.md` (4 citations); `PROGRESS.md` and `STATUS.md` equal `main`'s. Against `main` the folder differs by 12 lines of `README.md`, all in §11.2 and the contract list; no heading, layer, item or Lean declaration removed, added or renamed.
- Source locators checked against the text: 4 in §11.2, the section of the seeded sample the change touches: FSY Lemma 5.40, p. 58 (FSY line 2629), FSY Remark 5.41, p. 59 (FSY line 2660), Haessig-Hecke Theorem 1.1, p. 1 (line 52) and Theorem 4.1, p. 5 (line 339). The other fourteen seeded targets are neither changed nor cited by the change.
- Library at the pin: Tau Ceti is still `f98bd9c`, which has no `NumberTheory/KloostermanSum/Series.lean`; the generating series that `STATUS.md` reports is in a later Tau Ceti, so `momentSeries` in `Suggested.lean` duplicates nothing at the pin.
- Elaboration with `lake env lean`: five "declaration uses `sorry`" warnings and nothing else. `Suggested.lean` and the pins are unchanged since `e08abbd`, so the one-tactic probe and the binder comparison were not repeated.
- Automatic checks: all passed (one note on form, the bare `import Mathlib`; six inherited gaps, C02).
- Dependency check: `depcheck: 24 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: pull request #5417 (open) also changes this folder and merges cleanly with this one. No id cited here is dropped by an open pull request, and this pull request drops none. The pull request's branch has twelve later commits; none touches this folder.
- Outside the folder, the pull request changes only the README.md and Suggested.lean files of its other roadmap folders.

Overlap check: read KloostermanSheavesAndBesselIsocrystals, MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change. Coefficient-prime local–global compatibility is owned by AutomorphicGaloisRepresentationsPartII (scope bullet, lines 2673–2675).

Source independence: changed passages only. 4 passages (the *Needs* line of §11.2, the two contract entries and the premise sentence) compared with 1 source (FSY Lemma 5.40 and Remark 5.41); the passages are citations of other roadmaps and share no wording with it. Largest share FSY (62 of 70 parenthesised locators, as counted in the earlier review of the same text). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap proves the theorems of Fresán–Sabbah–Yu (2018) on the motives, Hodge numbers and functional equations of the `L`-functions of symmetric-power moments of Kloosterman sums, by potential automorphy, after Yun (2013). The changed citations supply the coefficient-prime comparison behind FSY Remark 5.41. Rests on the README summary and on FSY.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
