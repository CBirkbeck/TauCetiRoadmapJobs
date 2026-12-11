# Review of ModularDataClassificationCertificates (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `eb02585`. This head is accepted. The change adds a paragraph break in the *Needs:* paragraph of 2.1. Below the break now stand the ownership sentence on the model constructions, the remark that §3.2 supplies the application tuples, and the source lists. None of their words change. This removes a false need of 2.1 on §3.2: 2.1 uses nothing of §3.2, while §3.2 needs 2.1. With the edge gone, the README has no section-level cycle and no other need changes. There are no findings, no small corrections and no format notes. One point is left for the human reviewers: the source cited most was not reread.

## Previous findings

- none: the previous review of this roadmap (of its addition, at `d2107b7`) had no findings, small corrections or format notes, so nothing was due for repair.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 symmetric-sum lemma ("the lemma" of the changed paragraph) | n = 1; n = 2; a constituent outside the family | n=1: ρ=1⊕1, family {((1),(1))}, U=I₂. n=2 (SL₂(ℤ/2)≅S₃): s=[[−½,√3/2],[√3/2,½]], t=diag(1,−1), s²=t²=I, st rotation by 2π/3, (st)³=I=s² | holds; with sign rep ρ(t)=−1 and family {trivial}, no U exists, so membership hypothesis is needed | none |
| 2.1 lift relations, on BraidedFusionAndModularData §3.2's presentation | rank 1 (c=0); semion (D=√2, c=1), α arbitrary | rank 1: ρ(s)²=(−1)^α, (ρ(s)ρ(t))³=ζ₁₂^(−6α)=(−1)^α. Semion: (S/√2)²=I, (S′T)³=e^(2πi/8)I, so (ρ(s)ρ(t))³=(−1)^α I=ρ(s)²; ρ(s)⁴=1 | relations hold | none |
| BraidedFusionAndModularData §3.2: SL₂(ℤ)=⟨s,t ∣ (st)³=s², s⁴=1⟩ | s=[[0,−1],[1,0]], t=[[1,1],[0,1]] | st=[[0,−1],[1,1]], (st)²=[[−1,−1],[1,0]], (st)³=−I=s², s⁴=I | supplier states what 2.1 uses | none |
| Changed paragraph: "§3.2 supplies and verifies the finite application tuples before using the lemma" | §3.2's *Needs:*; 2.1's body | §3.2 needs "1.2,2.1"; 2.1 says its model construction "consumes no §3.2 list-completeness theorem" | 3.2→2.1 real, 2.1→3.2 a consumer remark | none |
| Description: §2.1's remark on §3.2 leaves the *Needs:* paragraph | repository needs reader on base and head | base: cycle {2.1, 3.2}, 2.1→3.2 dropped; head: no cycle in this roadmap; all other edges identical | agrees | none |
| Description: "no statement, hypothesis, source locator or Check changes" | diff of the folder | 1 line split into 3: one sentence end, one blank line, "The separate"; no word added or removed; `Suggested.lean` identical to main | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | BraidedFusionAndModularData §3.2 (main) | yes, "3.2 Projective modular action" | yes: it proves the presentation ⟨s,t ∣ (st)³=s², s⁴=1⟩ that 2.1's lift relations instantiate | README identical at the head of the open meta revision that touches that folder |

- Source locators: 7 Ng–Wang–Wilson v1 locators in the changed paragraph of 2.1 checked against arXiv v1, with printed pages equal to page positions: Definition 2.1 and Remark 2.2(ii) (p. 2), Lemma 2.9 (p. 4), Theorem 2.10 and Proposition 2.11 (p. 5), Proposition 3.2 (p. 6), Propositions 4.9–4.11 (pp. 10, 10, 12); the Hauptsatz 2 route via §4.5 (p. 12) agrees with 2.1's prose. All agree.
- Record: README at the merge base equals main's; no heading, layer, item, Check or Lean declaration removed or renumbered; ids unchanged.
- Cross-roadmap citations resolved: BraidedFusionAndModularData §3.2 (main, and at the head of the open meta revision, identical); QuantumGroupModularData (open) cites this roadmap's §2.1 three times, each for hypotheses that §2.1 still carries unchanged.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Repository needs reader run read-only on base and head with a goal rooted at this roadmap: base component {2.1, 3.2}; head none.
- Automatic checks: all passed; the one form note (a bare `import Mathlib`) is never a remark.
- Elaboration of `Suggested.lean` (unchanged): nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else.
- No file changed outside the pull request's own nine roadmap folders.

Overlap check: read QuantumGroupModularData (open), BraidedFusionAndModularData (main; the open meta revision leaves its README unchanged); the third list is empty. The trace S-matrix, Verlinde formula, Gauss sums and SL₂(ℤ) presentation are owned by BraidedFusionAndModularData and cited; QuantumGroupModularData consumes this roadmap's §2.1 lift/Galois hypotheses and owns only the quantum specialisation; nothing owned twice.

Source independence: changed passages only: 1 changed passage (a paragraph break, no new wording) compared with Ng–Wang–Wilson v1 at its seven locators, none shared; largest share Ng–Rowell–Wen v2 (not recounted: no locator changed); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the rank ≤ 12 lists of Ng–Rowell–Wen (2023); 2.2 the integral reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 2.1 uses the symmetric congruence representations of Ng–Wang–Wilson (2022); 3.3.5 transfers the S-unit argument of Bruillard–Ng–Rowell–Wang (2016) with Evertse (1984). Rests on the README and the ABPP and NWW texts read.

## Not verifiable

- Ng–Rowell–Wen v2 locators of the changed paragraph (Proposition II.4 items 1–13, equations (16)–(17)/(39), Definition II.5, equation (41), §III): not in the sources cache, and fetching would add a manifest entry; not reread. Their wording and locators are unchanged from main.
- The other targets of the seeded sample (1.1–1.3, 2.2, 3.1–3.3) lie in untouched text the change does not affect; not reread.

## Source issues

- none

## For the human reviewers

- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the locators, was not reread this round; the changed paragraph's locators into it are unchanged from main.
