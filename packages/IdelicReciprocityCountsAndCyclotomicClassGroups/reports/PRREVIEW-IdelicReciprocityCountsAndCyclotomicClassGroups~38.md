# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #6714 at abaf36a)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `4600424`. The change adds one sentence to §7.2, identifying the quadratic idele character `η` of `E/E⁺` with `η_{E/E⁺}` of ClassFieldTheory §11.3, and adds §11.3 to the `*Needs:*` line. I recomputed the identification on the kernel and on four ideles and resolved every supplier citation of §7.2 at this head; the previous review raised no finding, so there was nothing to repair. Accepted: no finding, no small correction and one format note, carried over from the previous review. One question about untouched text remains, and nothing is left for a human to decide.

## N01 — The supplier list does not name the new section that §7.2 now cites

In "Results taken from other roadmaps", the entry "Global class field theory: ClassFieldTheory Layers 10–13 (…)" (line 2730) lists what is taken from those layers but not the quadratic character of §11.3. The layer range covers §11.3, so nothing in the entry is false. Adding "the quadratic character of a quadratic extension, §11.3" to its parenthesis would show a reader what §7.2 takes from ClassFieldTheory.

## Questions for the author

- Untouched text, the *Origin* of §7.2 (line 1529): does Weil (1956) treat Hecke characters of a CM field with a prescribed restriction to the ideles of `E⁺`? Raghuram, arXiv:2207.03399, §4 was read in an earlier round and gives only the prescribed infinity type (Proposition 25, §4.3.2). I could not read Weil's paper, so the other half of the attribution is unchecked.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.2 new sentence: `η` (1 on `a·z·z̄`, `a = ā ∈ Eˣ`; −1 on the other conjugation-fixed ideles) is `η_{E/E⁺}` of ClassFieldTheory §11.3, kernel item 2 | kernel on `𝔸_{E⁺}^×`: §7.2's set against the preimage of `N(C_E)` | both `E⁺ˣ·N(𝔸_Eˣ)`, index 2 | agree | none |
| same, `E = ℚ(i)`, idele −1 at ∞ and 1 at finite places | §7.2: needs `a < 0` a local norm at every prime, against `∏_v (a,−1)_v = 1`; §11.3 item 5: sign at ∞ | −1 and −1 | agree | none |
| same, `E = ℚ(i)`, `ϖ_5` (split) and `ϖ_3` (inert) | §7.2: `5 = N(2+i)`, `a = 1`; `v_3(a)` odd, `a > 0`, norm at 2: Hilbert product −1, impossible; §11.3 item 3 | (1, −1) and (1, −1) | agree | none |
| same, `E = ℚ(ζ₁₂)`, `E⁺ = ℚ(√3)`: principal idele −1; idele −1 at one real place only | §7.2: `a = −1` gives 1; second needs `a` negative at one real place only, norm at all finite places: impossible; §11.3 items 1, 5 | (1, −1) and (1, −1) | agree | none |
| §7.2 (b) (affected: uses `η`): `υ(ι_w(ϖ)) = −1` at finite `w = w̄` | 5040 condition: `E = E⁺(i) = E⁺(ζ₃)`, unramified at finite places, so `w = w̄` is inert; §11.3 item 3 | −1 and −1 | agree | none |
| §7.3 (affected: cites `η` of 7.2): rank-`k` character restricts to `η^k` | `k = 1`: idele with finite part 1, one negative real component; `k = 0` | `υ = −1 = η`; trivial `= η⁰` | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.2 | ClassFieldTheory §11.3 | yes, at this head and on `main` | yes: idele class character (item 1), kernel `N(C_E)` of index two (item 2), sign at real places (item 5) | §11.3 names §7.2 in its closing prose only; no `*Needs:*` edge back |
| 7.2 | ClassFieldTheory §6.1 | yes | yes: local reciprocity | unchanged citation |
| 7.2 | ClassFieldTheory §7.1 | yes | yes: absolute local Artin map | unchanged citation |
| 7.2 | ClassFieldTheory §10.1 | yes | yes: `infiniteArtinAt_eq_one_iff_of_isReal` | unchanged citation |
| 7.2 | ClassFieldTheory §11.1 | yes | yes: `globalArtinMap`, `globalArtinMap_local` | unchanged citation |
| 7.2 | ClassFieldTheory §12.1 | yes | yes: `card_ideleClassNormQuotient` | unchanged citation |
| 7.2 | AdelicUnitaryGroupsAndAlgebraicModularForms §3.4 (a) | yes | yes: a conjugation-fixed unit of `Ô` is `ȳy` under the 5040 condition | unchanged citation |
| 7.2 | WeilRepresentationsOnBanachSpacesOfData §3.1 | yes | yes: the definition of a splitting character | unchanged citation |

- Source locators checked against the text this round: none. The change cites no source, and the fifteen sampled targets lie in text the change neither touches nor affects.
- Cross-roadmap citations resolved: 8 (table above), each opened at this head.
- README at the merge base against the head: 11 layers, none removed, retitled or added, no item removed. The folder's README at this head is byte-identical to the one on `main` (`10e0092`), which already carries these 10 lines.
- Dependency check: `depcheck: 39 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with exit 0 and no warning; it is unchanged and declares nothing, so the one-tactic probe and the `#check` comparison do not apply.
- Pull request text: the sentences about this folder ("IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 cite ClassFieldTheory §11.3"; "`main` has every hunk this branch carries from it"; "cites nothing outside `main` and itself") match the head. Its sentences on the ClassFieldTheory corrections describe text this head does not carry; that is for the ClassFieldTheory review.
- The other open revision listed as changing this roadmap conflicts only in a folder this pull request does not change; no order is needed for this folder.
- Downstream use: not rerun; a review of a change, and no statement of the roadmap changed.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, CongruencesOfTwistedThetaLifts, GaloisRepresentationsOfUnitaryEigenforms and ClassFieldTheory. The quadratic character of `E/E⁺` is owned by ClassFieldTheory §11.3; §7.2 keeps the CM case by its kernel and cites §11.3. The splitting character is defined in WeilRepresentationsOnBanachSpacesOfData §3.1; its existence and restriction are §7.2 here. Nothing else shared.

Source independence: changed passages only. 2 passages compared (the new sentence and the new clause of the `*Needs:*` line) with the supplier's text and 0 sources, since the change cites none; no wording shared. Arrangement not compared: the diff adds, removes and reorders no layer. Largest share of locators: [ShortProof], not recounted.

Research link: the roadmap sets out the class field theory, Selmer-group counts and cyclotomic class-group bounds that the formal proof [ShortProof] of its family's goal uses, after Greenberg–Wiles, Kolyvagin, Rubin (1991) and Weil (1956), as the README's own origins give them. This line rests on the README.

## Not verifiable

- A. Weil, *On a certain type of characters of the idèle-class group* (1956), cited in the *Origin* of §7.2 (untouched text): no legal copy was found in earlier rounds, so the attribution is unchecked.

## Source issues

- none

## For the human reviewers

- none
