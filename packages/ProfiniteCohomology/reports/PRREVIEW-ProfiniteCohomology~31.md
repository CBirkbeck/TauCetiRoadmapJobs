# Review of ProfiniteCohomology (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** Accepted: the roadmap folder is unchanged since the previous review of the same head, which had no finding, and this round read the pull request's title and description against the head. They describe the change as it is: §11.9 is the one section added here, nothing is removed or renumbered, and no supplier is added or dropped. There is no finding, small correction or format note; one source that could not be read is left to the human reviewers.

## Previous findings

The previous report (of `ec5c0ab`) had no finding, no small correction, no format note and no open question, so nothing is carried over.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 11.9, `cd_p G_K ≤ 1` for `char K = p`, as the description states it | `K = 𝔽_p`; `K` separably closed; `K = 𝔽_p((t))` at `ℓ ≠ p`; `K = ℚ_p` | `cd_p Ẑ = 1`; `cd_p 1 = 0`; `cd_ℓ = 2`, so the bound is at `p` only; `cd_p G_{ℚ_p} = 2`, so `char K = p` is needed | true; description, README and Lean carry the same hypotheses | none |
| 11.9 as used in HigherLocalClassFieldTheoryFoundations §2.2 (`k_{n+1}(F) ≠ 0`, `μ_p ⊂ F`) | `F = ℚ_2`, `n = 1`, `p = 2`, `k = 𝔽_2` | `𝔽_2/{x² − x} = 𝔽_2 ≠ 0`; `k_2(ℚ_2) = Br(ℚ_2)[2] = ℤ/2 ≠ 0` | both sides nonzero; the use has `char k = p`, which 11.9 assumes | none |

The rows for the statements of the folder stand as in the previous review, of `ec5c0ab`.

- Description against the head, this folder: one heading added (11.9), one Lean declaration added, 0 removed or restated, 0 of 14 layers changed; statement, locator (II §2.2, Proposition 3) and three-step route agree with 11.9.
- Description against the head, the other folders: the supplier lists of the three new roadmaps, the Lean paragraphs, ClassFieldTheory §7.3 and the `p = 2` boundary agree with the files. `gap:char-p-galois-h2-vanishing` occurs nowhere at this head; LocalFieldsRamificationPartII §3.5 and its supplier contract cite §11.9.
- Description's Checks paragraph: the five `Suggested.lean` files it names were elaborated, `sorry` the only warning seen (three declarations here); the repository's topic check passes.
- Dependency check: `depcheck: 71 roadmaps, 260 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 76eb366d317c (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprint record: 156 units of this folder, all through the opening material, all `editorial`; the change there is the overview's count of open theorem families and the Serre entry, so no existing unit requires more.
- Source locators checked against the text: 0 (no changed passage; none of the seeded sample falls in one). Library declarations newly opened: 0.
- Overlap check: read ProfiniteProPGroups, LocalGaloisGroups, QuadraticFormInvariants, ArithmeticGaloisDuality, ClassFieldTheory in the previous review of this same text; nothing shared. The other open pull request changing this roadmap (StableSetsOfPrimes) merges cleanly.
- Filed text: none found.

Source independence: changed passages only; 0 passages compared, as no line of the folder changed since `ec5c0ab`; no layer added, removed or reordered, so the arrangement was not compared again.
Research link: Layers 9 to 12 are the Galois cohomology used by local class field theory and duality (Serre 1997; Neukirch–Schmidt–Wingberg 2008), per the README's summary; 11.9 is the input of Serre's section theorem in LocalFieldsRamificationPartII §3.5 and of Bloch–Kato's computation in HigherLocalClassFieldTheoryFoundations §2.2.
Scope: mainstream mathematics — the added statement is Serre, *Galois Cohomology* (Springer, 1997), II §2.2, a refereed monograph; publisher and year as the README's References and the sources manifest record them, the text itself not read; no notion of the contributor's own; one step above pinned Tau Ceti declarations.

## Not verifiable

- Serre, *Galois Cohomology*, II §2.2, Proposition 3 (11.9): the book is recorded as uncertified and no legal copy was read.
- The description's account of which sources its author read, and the series plan it links in the author's own repository: neither can be checked from the files.

## Source issues

- none

## For the human reviewers

- **Not tested.** Serre's *Galois Cohomology* (source id `SerreGC`) could not be read: the wording of 11.9 and its locator (II §2.2, Proposition 3) were not compared with it. The description says its author checked the French edition.
