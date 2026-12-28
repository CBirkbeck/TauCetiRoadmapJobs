# Review of ArithmeticTensorPrices (pull request #7654 at 7a4321a)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 79 lines changed since `031ad26`, with no finding, no small correction and no format note. The one finding of the previous review is repaired by the merge of `main` into the branch: SpectralPointsOfPlacedTensors is now on main, so §9.4 no longer rests on a supplier that main lacks, and the five sections it cites state there what §9.4 uses. The 79 lines are the generated `STATUS.md` and `PROGRESS.md` that the merge brought in from main; the README and `Suggested.lean` are unchanged. Nothing is left for a human to decide beyond the final approval.

## Previous findings

- R01 — repaired: line 676 still reads “*Needs:* 8.1–8.4, 9.3; SpectralPointsOfPlacedTensors §§1.3, 1.4, 4.1, 4.2 and 5.1”; the supplier's folder is now on main (`3dc85c4`), and the dependency check reports 0 problems.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| R01: supplier of 9.4 on main | `TauCetiRoadmap/SpectralPointsOfPlacedTensors` at main `3dc85c4` and at this head | README, `Suggested.lean`, `metadata.toml` present on main; this head's copy identical to main's; headings 1.3, 1.4, 4.1, 4.2, 5.1 present | edge points to a roadmap on main | none |
| 9.4 direct-sum law (touched by R01) | two points at distance g>0, family E_ab(2), 0; cut price on {a,b,c}, family of two members of value 0 | soft_g(g,−∞)=g·log₂(2+0)=g=F(E_ab(2)); with 0 at zero: g·log₂3≈1.585g≠g; soft_g(0,0)=g·log₂2=g=δ(S) | holds; Checks 1 and 3 true | none |
| 9.4 step 4 against supplier 4.2 on main | δ(S)>0; δ(S)=0 | 4.2 on main: δ>0 gives F=2^(H/δ) a spectral point, 0 at zero tensors; δ=0 gives H=0 on nonzero tensors, so the law is the maximum | supplier states both cases used | none |
| 1.2, non-spanning step (cited by the progress log the merge added) | Γ=0 in ℝ, radius H, tolerance ε<1/2 | if H·abs(x)≤1/2, y=±H gives distance H·abs(x) to ℤ, so abs(x)≤ε/H; if H·abs(x)>1/2, y=1/(2x) gives distance 1/2>ε | bound ε/H holds | none |

The rows for the untouched statements stand as in the previous review, of `031ad26`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.4 | SpectralPointsOfPlacedTensors §1.3 | yes, on main | yes | API: the product of placed tensors groups to the Kronecker product of the grouped tensors up to ≈ |
| 9.4 | SpectralPointsOfPlacedTensors §1.4 | yes, on main | yes | (c): on a nonempty party type an ordinary sum is a restriction of the direct sum |
| 9.4 | SpectralPointsOfPlacedTensors §4.1 | yes, on main | yes | monotone and ⊗-additive on nonzero tensors; H ≥ 0 on nonzero tensors; constant on ≈-classes |
| 9.4 | SpectralPointsOfPlacedTensors §4.2 | yes, on main | yes | δ>0: H=δ·log₂F for a spectral point F, 0 at zero tensors; δ=0: H vanishes on nonzero tensors |
| 9.4 | SpectralPointsOfPlacedTensors §5.1 | yes, on main | yes | conditions (i), (ii); zero function on single points; 0 when X has fewer than two points; a two-point space at distance 0 carries only the zero system |

- Change since `031ad26`: 79 inserted lines, all in `STATUS.md` (38) and `PROGRESS.md` (41), both identical to main's copies and generated; `README.md` and `Suggested.lean` unchanged since the head the previous review read. The diff adds no section, no target and no source.
- Against main the folder still differs by the 30 lines of the README alone (25 insertions, 5 deletions: §9.4 and its list lines); 12 layers, none removed, retitled or added; ids 9.1–9.3 unchanged.
- Cross-roadmap citations resolved: 5 supplier sections, read on main; the consumer sentence (README line 908) against PlanarPricesInPositiveCharacteristic at this head, which cites §§5.1, 8.4, 8.5, 9.2(b), 9.3(b)–(d) and 9.4.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and no error.
- Fingerprints: 4 transitions, read as recorded and unchanged in substance: Layer 9 strengthened (the new section), 9.1–9.3 editorial (their text is main's; only the layer's Dependencies paragraph grew). The check reports no problem with the record file.
- Automatic checks: all passed at this head, the dependency check included. Outside the folder the pull request changes only PlanarPricesInPositiveCharacteristic and its fingerprint record. `core = true` is present.
- The pull request's text: the title and the prose of the description agree with this head (a new roadmap, one supplier section §9.4 with its list lines, the fingerprint record, two files outside the new folder). No seeded-sample target lies in the changed passages.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and PlanarPricesInPositiveCharacteristic; price systems are owned by SpectralPointsOfPlacedTensors §5.1, local prices by ArithmeticTensorPrices §8.4, their conversion by §9.4; nothing else shared. The other open pull requests that change this folder merge cleanly with this one in `TauCetiRoadmap/ArithmeticTensorPrices`, and the description gives their order.

Dependency check output:

    depcheck: 158 roadmaps, 1018 edges, 0 problem(s)

Section check output:

    sections: 0 finding(s) against 313d6b98f063 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only: the change since `031ad26` adds no prose of the roadmap's own and no locator (two generated files from main), so 0 passages were compared; the comparison of §9.4 with ACT in the previous review stands. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The README develops the tensor prices and arithmetic comparison questions of OpenAI's ATG and ACT (2026). Section 9.4 supplies the general price-system version of ACT Theorem A.1 (1)'s direct-sum law, used by PlanarPricesInPositiveCharacteristic. This rests on the README, the consumer and ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance. Here it does so for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). The added 9.4 generalises ACT Theorem A.1 (1) and is used by PlanarPricesInPositiveCharacteristic. Field: number theory and tensor rank. The author matches no cited author.

## Filed text

Filed text: none found.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 remain settled as uncertified; no changed passage depends on them.

## Source issues

- none

## For the human reviewers

- none
