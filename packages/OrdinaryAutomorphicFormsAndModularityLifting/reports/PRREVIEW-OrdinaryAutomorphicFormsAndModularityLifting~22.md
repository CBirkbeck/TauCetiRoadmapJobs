# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** An incremental re-review: this folder has not changed since `6dc83a9`, so the round reads the pull request's title and description against the head. Every sentence they make about this roadmap holds at this head (§6.16 and its three list lines, the use of §§2.13–2.14 by IntegralIwasawaTheoryPartII, the conflict with #4856), and the counts they give (45 closed declarations, 24 README files, eight Lean files) were recomputed and agree. There is no finding and no small correction; four format notes are carried, none blocking, and nothing is left for a human to decide.

## N01 — The ClassFieldTheory supplier entry could name §6.16

Carried. The ClassFieldTheory entry under "From roadmaps on main" (line 961) says those layers are "used in §§3.38, 4.6a, 5.1a, 5.9 and 6.15"; the needs line of §6.16 cites ClassFieldTheory Layers 7, 11 and 12 too, so "and 6.16" could be appended.

## N02 — The second reducedness hypothesis of §6.16 holds automatically

Carried. The opening sentence of §6.16 (line 899) lists as a hypothesis "the prime-to-`p` part of the conductor of `χ` equal to the tame level `𝔫`", which holds by the choice of `χ` of conductor `𝔫𝔣_p`. PadicFamilies §5.15 says so as a remark; §6.16's parenthesis could say the same.

## N03 — Untouched text: §6.15 (line 883) writes `geometricArtinMap` without its namespace

Carried. The pinned declaration is `TauCeti.ClassFieldTheory.geometricArtinMap`, in `TauCeti/NumberTheory/ClassFieldTheory/Local/GeometricArtinMap.lean`.

## N04 — The guide to the layers still describes Layer 6 "for odd p" only

Carried. The last sentence of the guide (line 17) says the sixth layer "states, for odd p, the Galois representation of a Hilbert Hida eigenfamily congruent to an Eisenstein series". With §6.16 the layer states it at every prime and for characters ramified above `p`; "for odd p, and in §6.16 for every prime" would describe the head.

<details><summary>What was checked</summary>

The worker's automatic checks all passed at this head; their only note is the bare `import Mathlib`, a point of form. `Suggested.lean` is the file on `main` and elaborates with four `sorry` warnings and no error. The check of the direction of supply found no upward citation and no cycle.

The folder is byte for byte what the previous review read: against `main` it still differs only by §6.16 (21 added lines) and the three list lines it extends. Since `6dc83a9` the pull request has merged `main` and repaired AnticyclotomicLocalUnits; neither touches this folder, PadicFamilies §5.15, IntegralIwasawaTheoryPartII or the README of ClassFieldTheory, and the head merges with the present `main` without conflict.

The title and the whole description (the live text, including the part after the Notes for review heading) were read against this head. For this roadmap they say: §6.16 is the one new unit, added for IntegralIwasawaTheoryPartII and resting on PadicFamilies §5.15; it is a target resting on Dasgupta–Kakde–Ventullo's Theorem 4.1 and not derived in the unit; §§2.13–2.14 are `main`'s and state the weight-one Hilbert spaces with their operators and the two-character Eisenstein series in every weight, with no product of forms and no Λ-adic family; NoncommutativeAndEquivariantIwasawa precedes this roadmap in the merge order; #4856 adds §2.16 here and conflicts in the two lines on §6.15 to which both append a sentence. Each holds. The counts were recomputed from the READMEs at the merge base and at the head: 45 declarations closed in 8 consumer roadmaps and none added, 24 README files and eight Lean files (the eighth, `AnticyclotomicLocalUnits/Suggested.lean`, is the one the description's new sentence describes), and no file changed outside those 24 folders.

The previous review's question on Wiles 1988 (whether that paper covers `p = 2` and characters ramified above `p`) stands as asked; that paper is behind a paywall.

</details>

## Previous findings

- The previous report (at `6dc83a9`) has no finding R01, R02, … and no small correction: nothing to account for.
- N01–N04 — not repaired (the folder is unchanged); carried above under the same numbers.

## Verified sound

| Statement | Instance | Computed on each side | Result |
|---|---|---|---|
| §6.16, determinant at `p = 2` (Check 1), which the description cites as the new unit | `F = ℚ`, `χ = χ₋₇`, `𝔩 = 3`, `k = 2` | `χ₋₇(3) = (2/3) = −1`; `ω(3) = −1`, `⟨3⟩ = −3 ≡ 1 mod 4`; `(−1)(−3) = 3`; `χ₂₈(3) = χ₋₇(3)χ₋₄(3) = (−1)(−1) = 1`, so `χ₂₈(3)·3 = 3` | ✓ |
| Title, "Close 45 declared supplier gaps" | gap tokens of the 24 READMEs at the merge base `72435ad` and at the head | removed: 12 + 13 + 8 + 4 + 3 + 2 + 2 + 1 = 45 in 8 roadmaps; added: 0 | ✓ |
| Description, "README files (24) and eight Lean files" | files changed against the merge base | 24 `README.md`, 8 `Suggested.lean`, 0 other files | ✓ |
| Description, conflict with #4856 in this README | trial merge of this head with #4856 at `05a3627` | conflicts in this README and in SmoothRepresentationsOfLocalGroups; here two hunks, the Downstream consumers line and the PadicFamilies contract line on §6.15; #4856's §2.16 does not collide | ✓ |

The rows of the previous review for the untouched statements stand as in that review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.16 | PadicFamilies §5.15 | yes, at this head (this pull request's addition) | yes: data, families, reducedness, eigenfamilies and congruences at every `p` | unchanged since `6dc83a9` |
| 6.16 | ClassFieldTheory Layers 7, 11, 12 | yes, on `main` | yes: local Artin map, global reciprocity | as §6.15 |
| Downstream consumers | IntegralIwasawaTheoryPartII §4.1 | yes, at this head | consumer; its needs line cites §6.15 and §6.16 | |

- Source locators checked against the text: none this round (no changed passage; the sampled targets are untouched text the previous reviews read).
- Library declarations opened at the pin: 1, `TauCeti.ClassFieldTheory.geometricArtinMap` (for N03).
- Cross-roadmap citations resolved: 3 (table above).
- Automatic checks: all passed. Elaboration: `declaration uses sorry` at lines 39, 50, 75, 105 of `Suggested.lean`, no error; the file is `main`'s, so no signature comparison or one-tactic probe was due.
- Dependency check output: `depcheck: 30 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The record: six layers at the merge base and at this head, none removed or retitled; one heading added (§6.16).
- Changes outside this folder against `main` lie only in the pull request's own roadmap folders (24 folders, each with a review of its own).
- Overlap check: read ClassicalSerreModularity, GL2ModularityLifting, PadicFamilies; the Hilbert Hida families and eigenfamilies are PadicFamilies' (§§5.10–5.15), their Galois representations this roadmap's (§§6.15–6.16); nothing else shared. No id cited here is dropped by an open pull request; #4856 conflicts in this README and adds a §SR.5.4 to SmoothRepresentationsOfLocalGroups as this pull request does (the second to merge renumbers its addition and its citations), both as the description states; #5417 merges cleanly.

Source independence: changed passages only; none changed, so 0 passages compared with 0 sources this round; the earlier comparison (5 passages with DKV16, none shared) stands; contents not compared, since the diff adds, removes or reorders no layer.

Research link: §§6.15–6.16 are the Hida–Wiles Λ-adic representations of Hilbert Hida eigenfamilies that Dasgupta–Kakde–Ventullo (Ann. of Math. 2018, Theorem 4.1) use for the Gross–Stark conjecture; Layers 4–5 are Skinner–Wiles's residually reducible and nearly ordinary lifting theorems (1999, 2001). Rests on the README and DKV16 §§1, 4.

## Not verifiable

- Wiles, *On ordinary λ-adic representations associated to modular forms*, Invent. Math. 94 (1988), Theorems 2 and 4, which DKV cite for Theorem 4.1: only a paywalled copy.

## Source issues

- none

## For the human reviewers

- none
