# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #4629 at e08abbd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence, in the proof sketch of the slope theorem at the coefficient prime `2` in §11.2, cites AutomorphicGaloisRepresentationsPartII §AG2.6.27 where it cited Layer AG2.6. I checked that §AG2.6.27 on `main` states the Frobenius-semisimple Weil–Deligne comparison above `ℓ` with the normalisation and the premise the sentence uses, that ModularityAndLanglandsExtensions §2.43 discharges that premise without a cycle, and I recomputed the Checks of §11.2 at `p = 2`. The folder is unchanged since the previous review, so there is again no finding, and the same four small corrections (one about the change, three about untouched text) and one format note stand, none blocking. Nothing is left for a human to decide.

## C01 — The supplier-contract entry and the *Needs* line of §11.2 still cite Layer AG2.6 for the theorem the proof sketch now cites as §AG2.6.27

The description says that "Citations elsewhere that name a single section's title or object now name that section", and it has no entry for this roadmap saying otherwise. In this folder only the proof sketch changed. The entry under "From TauCetiRoadmap.AutomorphicGaloisRepresentationsPartII" (line 3025) opens "Layer AG2.6, totally real polarized coefficient-prime descent", which is the title of §AG2.6.27, and the *Needs* line of §11.2 (lines 2380–2381) still reads "Layers AG2.5–AG2.6". Neither citation is wrong, since the layer contains the section, but a reader who goes from the proof sketch to the contract list finds the dependency at a coarser grain, and the description's sentence does not hold for line 3025. Writing "§AG2.6.27, totally real polarized coefficient-prime descent" at line 3025 and "Layer AG2.5; §AG2.6.27" in the *Needs* line would make the three places agree. Line 3019 could likewise cite the premise `ExtremelyRegularIrreducibility n` as §AG2.6.6, where it is defined.

## C02 — Untouched text: README.md declares six supplier gaps that it already had on `main`

Each is a statement of this roadmap that rests on a contract no supplier states:

- gap:toric-exponential-sum-hodge-bound and gap:toric-exponential-sum-ordinarity, used in §1.7 (lines 532–560), with contracts on PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (lines 2810, 2823);
- gap:irregular-stationary-phase, used in §§4.1 and 5.4 (lines 1044, 1065, 1267, 1288), with its contract on MixedHodgeModulesAndIrregularHodgeTheory (line 2876);
- gap:nori-weight-filtration, used in §§4.4 and 7.4 (lines 1146, 1773), with its contract on MotivesAndAlgebraicCycles (line 2961);
- gap:higher-thickness-picard-lefschetz, used in §9.1 (lines 2043, 2060), with its contract on PadicDifferentialEquationsAndRigidCohomology §RD.7.20 (line 2804);
- gap:orthogonal-motive-root-number, used in §11.3 (lines 2394, 2406), with its contract on MotivesAndAlgebraicCycles (line 2966).

The repair belongs in a separate pull request: state each one in its supplier as a new section at the end of the named layer and cite it from here, or state it in this roadmap if it is special to it.

## C03 — Untouched text: the contract of gap:irregular-stationary-phase (line 2876) is false as written, because a part of slope strictly between 0 and 1 at `∞` makes the transform singular at `τ = 0`

The contract allows "parts of slope different from one" beside the factors `E^{c_i t} ⊗ R_i` and asserts that the inverse transform is smooth on `𝔸¹ ∖ {c_i}`. Take `π(x) = x²` and `M = π_+E^x ⊕ E^t`. At `∞`, `π_+E^x` has the factors `e^{±t^{1/2}}`, of slope `1/2`. The phase `tτ + t^{1/2}` is critical at `t^{1/2} = −1/(2τ)`, with critical value `1/(4τ) − 1/(2τ) = −1/(4τ)`, so the transform carries `E^{−1/(4τ)}` at `τ = 0`, while the only `c_i` is `1`. The roadmap applies the contract only to `⊕_j E^{2(2j−k)t} ⊗ L_{−1}^{⊗k}` (§5.2), so requiring the extra parts to have slope greater than one, or dropping the clause, keeps every use. The two previous reviews made the same remark.

## C04 — Untouched text: §§10.3 and 11.2 cite ArithmeticGaloisRepresentations §2.7 for local constants of Weil–Deligne representations, which that section does not state

A reader who follows the citation in the first proof sketch of §11.2 (line 2310, "§2.7 (equality of local constants)") or the contract entry (line 2978, "local constants and their invariance under the same filtration") finds only constants of characters: on `main`, §2.7 of ArithmeticGaloisRepresentations has Tate's character constants by Gauss sums, test-function evaluations, the root-number product formula and character globalisation, and the roadmap says three times (its lines 2107, 5427, 5573) that the higher-rank Deligne–Langlands constants and their Weil–Deligne extension are ArtinRepresentations §2.4's. §10.3 (lines 2153, 2165) uses "the local constants of ArithmeticGaloisRepresentations §2.7" for higher-rank parameters in the same way.

A separate pull request would cite ArtinRepresentations §2.4 for the Weil–Deligne constant and its multiplicativity in §§10.3 and 11.2 and in the contract list, keeping ArithmeticGaloisRepresentations §2.7 for the character constants and the conventions. ArtinRepresentations is on `main`.

## N01 — In the changed sentence (line 2327), "its Layer AG2.5" now has §AG2.6.27 as its antecedent

"AutomorphicGaloisRepresentationsPartII Layer AG2.5" would read unambiguously.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §11.2 slope theorem, via §AG2.6.27 (changed) | `k = 3`, `p = 2`, rank one | `M₃(2;T) = 1 + 4T`, `v₂(4) = 2`; Hodge slope `2`; rank one needs no premise (§AG2.6.10) | holds |
| same | `k = 5`, `p = 2`, `n_i = 2` | `1 − 4T + 64T²`: Newton points `(0,0), (1,2), (2,6)`, slopes `2, 4` = Hodge `2, 4`; premise from §2.43 | holds |
| same, degenerate | `k = 1` | Kloosterman sums over `𝔽₂, 𝔽₄, 𝔽₈, 𝔽₁₆` sum to `−1` each: `Z₁ = 1 − T`, `M₁ = 1`, no slope asserted | holds |
| Normalisation, §11.2 against §§AG2.6.10, AG2.6.27 | `n = 1, 2` | supplier `ι⁻¹rec(Π_v|det|^{(1−n)/2})`; §11.2 `rec(π_{i,v}|det|^{(1−n_i)/2})`; twist trivial at `n = 1`, `|det|^{−1/2}` at `n = 2` | agree |
| Premise `ExtremelyRegularIrreducibility n` (§AG2.6.6) | read with ModularityAndLanglandsExtensions §2.43 | a proposition over all CM `F₁`; §2.43 proves it from a density-one set, using AG2.6's away-prime and admissibility comparisons only | no cycle |
| §11.2 Checks, `p = 2` (recomputed over `𝔽₂, 𝔽₄, 𝔽₈`) | `k = 3`; `k = 5` | `Σ Kl³`: `−1, −25, 47`; `Sym³` moments `3, −17, 63` → `1+3T−4T²`. `Σ Kl⁵`: `−1, −241, 2399`; `Sym⁵`: `−5, 111, 703` → `1−5T+68T²−64T³` | Checks agree |
| Headline `momentSeries_coeff_dvd` | `k = 3, 5`, `p = 2` | `1, 3, −4` against `1, 1, 4`; `1, −5, 68, −64` against `1, 1, 4, 64` | holds |
| Headline `momentSeries_weights` | `k = 3`, `p = 2` | reciprocal root `−4`, `|−4| = 2² = p^{(k+1)/2}` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.2 (slope theorem, proof sketch) | AutomorphicGaloisRepresentationsPartII §AG2.6.27 | yes, on `main`; README identical at this head | yes: de Rham and full WD comparison above `ℓ` for regular algebraic essentially self-dual cuspidal `π` over totally real `F`; `n ≥ 2` under the premise | normalisation through §AG2.6.10 |
| §11.2 (same sentence) | ModularityAndLanglandsExtensions §2.43 | yes, on `main` and at this head (the pull request's 11 changed lines there do not touch it) | yes: proves `ExtremelyRegularIrreducibility n` for every `n ≥ 2` | unchanged text |
| §11.2 (same sentence) | AutomorphicGaloisRepresentationsPartII Layer AG2.5 | yes, on `main` | yes: §AG2.5.3 full away-prime comparison | unchanged text |
| §11.2 (first proof sketch) | ArithmeticGaloisRepresentations §2.7 | yes, on `main` | no: character constants only; Weil–Deligne constants are ArtinRepresentations §2.4's | untouched text; C04 |
| §11.2 (*Needs*, remaining items) | ArithmeticGaloisRepresentations §§2.5–2.6, 3.3, 5.3; PadicHodgeTheory §§3.2, 5.3; NoncommutativeAndEquivariantIwasawa §F.6.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.2–R07.3.3 | yes, on `main` | yes, as the previous review read them; these READMEs are unchanged on `main` since `66d1f26` | untouched text |

- Previous review (this pull request at `233ef48`, accepted, no finding): the folder is byte-identical at this head, so its C01–C04 and N01 are not repaired and are C01–C04 and N01 here. C02–C04 lie in untouched text.
- Merge base against head: 12 layers at both; no heading, layer, item or Lean declaration removed, added or renamed; one line changed. `main` has moved since the merge base, but neither this folder nor any README cited by §11.2 changed there.
- Source locators checked against the text: 2 in the passage the change stands in, FSY Lemma 5.40, p. 58 (FSY line 2629) and Remark 5.41, p. 59 (FSY lines 2659–2679, running head "59"); both support the statements. None of the fifteen seeded targets is changed or affected by the change (the change is in §11.2), so they were not re-read.
- Cross-roadmap citations resolved: the rows above, plus the scope bullet (line 2673) and the contract bullets (lines 3019, 3025, 3031) against §§AG2.6.6, AG2.6.27, AG2.5.3.
- Elaboration with `lake env lean`: five "declaration uses `sorry`" warnings and nothing else. `Suggested.lean` and the pins are unchanged since the merge base, so the one-tactic probe and the binder comparison were not repeated. Every automatic check passed (one note on form, the bare `import Mathlib`; six inherited gaps, C02).
- Dependency check: `depcheck: 29 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: pull request #5417 (open) also changes this folder and is reported to merge cleanly with this one. No id cited here is dropped by an open pull request, and this pull request drops none.

Overlap check: read KloostermanSheavesAndBesselIsocrystals, MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change. Coefficient-prime local–global compatibility is owned by AutomorphicGaloisRepresentationsPartII (scope bullet, line 2673).

Source independence: changed passages only. 2 passages (the changed sentence and the proof sketch it stands in) compared with 1 source (FSY Lemma 5.40 and Remark 5.41, which argue through strict compatibility, not a coefficient-prime descent); none shared. Largest share FSY (62 of 70 parenthesised locators, as counted in the previous review of the same text). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap proves the theorems of Fresán–Sabbah–Yu (2018) on the motives, Hodge numbers and functional equations of the `L`-functions of symmetric-power moments of Kloosterman sums, by potential automorphy, after Yun (2013). The changed citation supplies the coefficient-prime comparison behind FSY Remark 5.41. Rests on the README summary and on FSY.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
