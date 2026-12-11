# Review of EulerSystemsAndKolyvaginSystems (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `eb02585`. The one change splits §8.41's *Needs:* paragraph. Its closing sentence, which says that BeilinsonFlach Layer 6 is a consumer, now stands as a paragraph of its own, word for word as before. BeilinsonFlach §§6.1–6.2 on `main` need §§8.40–8.41 and §8.41 needs nothing from BeilinsonFlach, so the change removes a misread edge and no statement, hypothesis, locator or Check changes. Accepted with no finding, no small correction and no format note. The description's account of this folder is correct, and nothing is left for a human to decide.

## Previous findings

The previous review of this folder had no finding, small correction or format note, so nothing needed repairing.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §8.41 Euler characteristic `χ(T,Δ⁺) = rank T^(c=−1) − rank T⁻` and its Check (KLZ17 §12.3, p. 65) | rank 4, `d₋=2`; `rank T⁺ = 3, 2, 4` | `T⁻` rank 1, 2, 0 give `χ = 1, 0, 2`; `T⁺=T` gives `d₋`, the canonical core rank | matches the Check and KLZ17's formula; BeilinsonFlach §6.1's `T^(∅)`→1, `T^(f)`→0 agree | none |
| §8.41 corrected divisibility (KLZ17 Theorem 12.3.4) | `T⁺=T`; `T⁺=0`; local image `Λ/(X)` against `Λ/(ϖ,X)` | `T⁺=T`: the condition becomes `F_can` (KLZ17 p. 63 says so); `Λ/(X)` has divisor `(X)`; `Λ/(ϖ,X)` is pseudo-null, divisor 0 | hypotheses `(H.0)–(H.5)`, `κ₁≠0` and the kernel term match Theorem 12.3.4 | none |
| §8.41 exceptional set (KLZ17 Definition 12.3.2, Lemma 12.3.3) | the three conditions; `Q_k=(X^k+ϖ)` | infinite `H²(ℤ[1/S],𝐓)[Q]`, infinite `H²(ℚ_p,𝐓⁺)[Q]`, `Q=ϖΛ`; the cokernel for `Q_k` is `O/ϖ`, uniform in `k` | README lists the same three, with the separate `Q_n` bound | none |
| Moved sentence: BeilinsonFlach Layer 6 is a consumer, not a prerequisite | BeilinsonFlach on `main`, §6.1 and §6.2 *Needs:*; §8.41 *Needs:* | §6.1 and §6.2 both cite §§8.40–8.41; §8.41 cites no BeilinsonFlach section; Downstream consumers says the same | true; depcheck `0 problem(s)` | none |
| Description: "no statement, hypothesis, source locator or Check changes" (this folder) | README at `eb02585` against head, as word sequences; headings; Lean diff | identical word sequence (one paragraph break added); 224 headings both sides; `Suggested.lean` diff empty | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.41 | SelmerIwasawaCohomology §2.22a | yes, on `main` | yes: simple local conditions and classical Selmer structures | unchanged citation |
| 8.41 | SelmerIwasawaCohomology §2.23a | yes | yes: `H²` of simple structures and change of conditions | unchanged |
| 8.41 | SelmerIwasawaCohomology §2A.8 | yes | yes: base change of simple conditions | unchanged |
| 8.41 | SelmerIwasawaCohomology §3.12 | yes | yes: Iwasawa duality with involution and local errors | unchanged |
| 8.41 | ArithmeticGaloisDuality §R02.4.4 | yes | yes: Tate's global Euler characteristic formula stated there | unchanged |
| 8.41 | PadicMeasuresIwasawaAlgebras §4.6 | yes | yes: characteristic ideals, pseudo-null criterion | unchanged |

- Source locators checked against the text: 1 (KLZ17 §§12.3.1–12.3.5, the source of the changed *Needs:* line: Hypothesis 12.3.1, Definition 12.3.2, Lemma 12.3.3, Theorem 12.3.4 and Corollary 12.3.5, printed pp. 63–65 of arXiv v6). None of the fifteen seeded targets lies in the changed or an affected passage, and the README flags no locator as unverified.
- Cross-roadmap citations resolved: 6 supplier sections (table above), plus BeilinsonFlach §§6.1–6.2 and the Downstream consumers paragraph, all on `main`.
- Record: at the merge base and at this head there are 9 layers each, none removed or retitled, 224 headings each, and 0 Lean declarations changed. No other folder changes beyond those the pull request names as its own.
- Open pull requests changing this roadmap (8): each keeps §8.41's *Needs:* line as on `main`, and none conflicts with this one in this folder. No id this README cites is dropped and none of its ids is dropped.
- Dependency check: `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all pass. Elaboration of `Suggested.lean` (unchanged) gives two warnings, both `declaration uses sorry` (lines 102 and 120).
- Title and description read against this head: the §8.41 bullet and "BeilinsonFlach §6.1 needs §8.41, not the reverse" are confirmed (§6.2 needs it too); no sentence about this folder is contradicted.

Overlap check: read SelmerIwasawaCohomology (on `main`; the open revision is not cited), HeegnerPointEulerSystems, EulerSystemsCyclotomicMainConjecture and ModularIwasawaMainConjecturesPartII. None of them states the KLZ17 §12.3 Greenberg Kolyvagin bound, which is owned by §8.41 here and consumed by BeilinsonFlach Layer 6. Nothing is shared that the change touches.

Source independence: changed passages only. 1 passage (the moved sentence, the roadmap's own wording and unchanged) was compared with 1 source (KLZ17 §12.3), and no wording is shared. The largest share of locators is Rubin, *Euler Systems*: about 98 of some 180 locators counted by pattern. The arrangement was not compared, since no layer was added, removed or reordered.

Research link: §8.41 is the Kolyvagin-system bound with Greenberg local conditions of Kings–Loeffler–Zerbes (KLZ17 §12.3, after Mazur–Rubin 2004 §5.3). BeilinsonFlach Layer 6 uses it for the Rankin–Selberg Iwasawa divisibilities (KLZ17 Theorems 11.4.3 and 11.6.4). This rests on the README's §8.41, Downstream consumers and References, and on the KLZ17 text.

## Not verifiable

- none: the one locator in the changed passage was read in the arXiv text of KLZ17.

## Source issues

- none

## For the human reviewers

- none
