# Review of AutomorphicCongruences (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `79dc593`, whose review accepted it, so this round re-resolved the citations the pull request narrows against the suppliers as they are at this head and read the pull request's title and description against the head. The four sections of AutomorphicLFunctionsAndLocalFactors cited in place of Layer AL.3 still exist and state what §§2.4 and 2.12 use, and the title and description describe this folder's change. Accepted: no findings; one small correction and one format note, both about text this pull request does not touch, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: `TauCetiRoadmap/AutomorphicCongruences/README.md`, the supplier contracts, still carries nineteen statements that suppliers "must provide"

The roadmap has these on `main`, and this pull request neither adds nor alters one, so the remark is for a separate pull request. The *Needs:* lines of §§2.4 and 2.12 and Layer 2's Dependencies (lines 679, 850, 1099), which this pull request edits for another reason, cite two of them as `PadicFamilies (gap:hecke-l-values-mod-p)` and `PadicFamilies (gap:anticyclotomic-nonvanishing-mod-p)`: a reader of those lines is sent to a statement no section of PadicFamilies makes. The repair is the same for each of the nineteen: state it in the named supplier as a new section at the end of the layer the contract names and cite that section, or state it in this roadmap where it is special to it.

## N01 — Untouched text: §3.5's hypothesis paragraph names PadicLocalLanglandsForGL2Qp §5.9, its *Needs:* line does not

Line 1212 takes the projective envelope and its removal from `Hom` from PadicLocalLanglandsForGL2Qp §§5.8–5.9; the *Needs:* line (line 1224) lists §§5.5 and 5.8 only. Add §5.9 there, or say that the removal from `Hom` is used in §3.7 only.

## Previous findings

The previous review, of `79dc593`, had no findings (no R-numbered remark). Its small correction C01 and its format note N01 concern text this pull request does not touch and that is unchanged at this head: not repaired, written again above under the same numbers.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| AutomorphicLFunctionsAndLocalFactors §AL.3.2.3, unramified factor, as cited by §§2.4 and 2.12 | GL₂×GL₂ at q = 2, s = 1, Satake roots (i, −i) on both sides | products −1, 1, 1, −1; L = ((1−1/2)(1+1/2))⁻² = (3/4)⁻² = 16/9 | the section states the factor; value equals ζ₂(2)² = (4/3)² of §2.4's Check | none |
| §2.4 Check, enlarging Σ by the prime 2 (section whose *Needs:* line the pull request narrows) | Satake (i, −i) for all three representations | L₂(1/2) = (1+1/2)⁻⁴ = 16/81; L₂(1,Ad) = ((1−1/2)(1+1/2)²)⁻¹ = 8/9, cubed 512/729; J₂ = (16/9)(16/81)(729/512) = 186624/373248 = 1/2 | agrees with the text | none |
| AutomorphicLFunctionsAndLocalFactors §AL.3.2.1, as cited | n = 2, m = 1, W = 2, W′ = 3, det = 4, s = 1 | exponent s − (n−m)/2 = 1/2: 2·3·4^(1/2) = 12; with exponent s: 24 | the section states both integrals with these exponents | none |

The diff since `79dc593` changes no statement; the rows of the previous review for untouched statements stand as in that review, of `79dc593`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.1.2 | yes, "The Whittaker realization" | yes | Whittaker model with its equivariance; text unchanged since `79dc593` |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.1 | yes, "The local Rankin–Selberg integrals" | yes | unequal- and equal-rank integrals |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.2 | yes, "Local convergence and continuity" | yes | convergence in a right half-plane |
| §2.4 | AutomorphicLFunctionsAndLocalFactors §AL.3.2.3 | yes, "The Rankin–Selberg local L-factor" | yes | unramified Euler factor; triple-product factors are §2.4's own, as the contract says |
| §2.4 | MetaplecticAutomorphicForms §§3.3, 6.12, 6.13, 6.17, 6.19 and 6.20 | yes, all six headings at this head | yes | citation not changed by this pull request; headings re-resolved after the pull request's later edits to that README |
| §2.12 | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.1, AL.3.2.2, AL.3.2.3 | yes | yes | same use, through §2.4 |
| §2.12 | MetaplecticAutomorphicForms §§6.13, 6.17, 6.19 and 6.20 | yes | yes | same use, through §2.4 |
| Layer 2 Dependencies | AutomorphicLFunctionsAndLocalFactors §§AL.3.1.2, AL.3.2.1, AL.3.2.2, AL.3.2.3 | yes | yes | the union of the two lines above |

- Source locators checked against the text: 0. The folder has no changed line since `79dc593`, so none of the fifteen seeded targets falls in a changed passage; the README flags no locator as unverified.
- Library declarations opened at the pin: 0; the change names none.
- Cross-roadmap citations resolved at this head: 4 headings of AutomorphicLFunctionsAndLocalFactors (§§AL.3.1.2, AL.3.2.1, AL.3.2.2, AL.3.2.3), 9 of MetaplecticAutomorphicForms (§§3.3, 6.2, 6.10a, 6.11, 6.12, 6.13, 6.17, 6.19, 6.20), 3 of AutomorphicSpectralTheory (§§1.2, 2.4, 4.3). The pull request's edits to those READMEs since `79dc593` lie outside the four AL.3 sections. No `Layer AL.` citation remains in this folder.
- Dependency check: `depcheck: 154 roadmaps, 826 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed at this head, the targeted build, the section check and the supplier-gap check included (19 supplier gaps inherited from `main`, none new: C01).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no message. The file declares nothing (its docstring names each headline and the carrier it lacks), so there is no signature to compare and no one-tactic probe to run.
- The record: 0 headings removed or added from the merge base to this head, 9 layers at both, no id dropped. `metadata.toml` unchanged (`math.NT`, `core = true`).
- Changes outside the folder: 34 READMEs in roadmap folders that are this pull request's own, each with its own review, and the pull request's fingerprint-change record; nothing else.
- Pull request text: the title and the first bullet ("Narrow prerequisite citations to `AL.0`–`AL.5` to the sections used by each proof … Some supplier summaries still cite whole layers") describe this folder's change, five lines that replace Layer AL.3 by four section ids; the added lines of the pull request still hold 7 whole-layer AL citations in other folders, as that sentence says. The sections the description names exist at this head (§3.17a of ModularityAndLanglandsExtensions, §§AL.3.9.7, AL.3.10.7, AL.3.10.8, AL.3.10.13). No section, headline or declaration of this folder is removed and no supplier is added or dropped. Overlap: of the two open pull requests that also change this roadmap, one conflicts in another folder's README only, and the description's merge-order paragraph names it; the other merges cleanly.
- Filed text: none found.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; shared objects are the Skinner–Urban and Fouquet–Wan divisibilities and Nakamura's zeta morphism (owner: this roadmap, §§1.11, 2.21, 3.7–3.9) and the general Beilinson–Flach classes (owner: BeilinsonFlach; §§2.15–2.16 here are the CM specialization). The change touches none of them.

Source independence: changed passages only; 0 passages compared with 0 sources, since no line of the folder changed since `79dc593` and the pull request's five changed lines are lists of section ids with no prose; largest share FW, 44 of 178 linked locators (as counted by an earlier review); contents not compared, since no layer is added, removed or reordered.

Research link: Layers 1–3 carry the Eisenstein-congruence divisibilities of Skinner–Urban (2014), Castella–Liu–Wan (2021) and Fouquet–Wan (2021) towards the Iwasawa main conjectures for GL₂; Layers 5–7 those of Wan (2015) and Burungale–Castella–Skinner (2024). Rests on the README's statement of purpose and its sources.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Number theory (Iwasawa main conjectures for GL₂): Skinner–Urban, Invent. Math. 195 (2014); Kato, Astérisque 295 (2004); Wan, Forum Math. Sigma 3 (2015), as the README gives them; venues not re-verified this round.

## Filed text

Filed text: none found.

## Not verifiable

- The section check, run again for this review, did not finish within its time limit and checked nothing; the worker's own run of it at this head passed, and this review relies on that run.
- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- What §§2.4 and 2.12 take from the four cited sections is not spelled out in their text beyond the parenthetical on the *Needs:* line; the narrowing was checked against that parenthetical and the supplier's headings, not against a step of the proofs.

## Source issues

- none

## For the human reviewers

- none
