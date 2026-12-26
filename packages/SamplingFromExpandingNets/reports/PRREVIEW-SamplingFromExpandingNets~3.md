# Review of SamplingFromExpandingNets (pull request #9158 at afc263f)
**Verdict:** accepted

**Summary.** Accepted: the incremental review found no blocking defect, and the description now repairs both earlier small corrections. There are no small corrections and one carried format note. Human reviewers still need to decide how to hold the merge for the five HyperfiniteLengthCategories prerequisites, now explicitly disclosed in the description.

## N01 — The HyperfiniteLengthCategories citations still omit section signs on needs lines

In `TauCetiRoadmap/SamplingFromExpandingNets/README.md`, lines 53–55 explain the bare-id convention, used from line 147 onward. The previous format note remains: when these suppliers become available to the citation checker, write the section signs and remove the sentence prescribing their omission.

## Previous findings

- No P1 or P2 findings were present in the review of `095dbb5`.
- C01 — repaired: the description names HyperfiniteLengthCategories and Parts II, III, IV and VI as prerequisites that must land first, and distinguishes consumers from vocabulary comparisons.
- C02 — repaired: the description says `Suggested.lean` declares nothing and elaborates without warnings, and identifies the Fourier supplier additions as related changes permitted beyond this roadmap.
- N01 — not repaired: the bare-id convention and needs lines are unchanged; retained above as a nonblocking format note.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| SamplingAndDiscreteFourierAnalysis §1.3(ii), cited by the new dependency note and this roadmap §4.19 | N = 2, A = ℤ, ζ = −1, x = (2, 3) | F(x) = (5, −1); F²(x) = (4, 6) = 2x; F² matrix = diag(2, 2) | inversion agrees | none |
| SamplingAndDiscreteFourierAnalysis §2.5(i), (iv), cited by the new dependency note and this roadmap §4.20 | K = ℚ, A(s) = 1 + s, T = 2, N = 3; λ = 1; points 0, 1, 2 | C(x,y) = (x,x+y,y), rank 2; lower bound 2 ≤ 2; evaluation upper bound 2 ≤ 3 | both bounds hold | none |

The adversarial rows for untouched statements stand as in the previous review of `095dbb5`.

- Change coverage: 0 changed lines in this folder; both added supplier dependency notes read against §§1.3 and 2.5 and their routes. Each repeats exactly its needs clause's seven library identifiers; §2.5 also names §1.3.
- Description: title and full quoted prose checked against the addition of this new folder, its Summary and consumers, and the supplier diff: two sections, two definitions, three admitted theorems and two dependency sentences; no other supplier content changed.
- Library declarations opened at the pins: four, `ZMod.dft` and `ZMod.dft_dft` (Mathlib/Analysis/Fourier/ZMod.lean:87,176), and the cyclotomic divisibility and divisor-product identities (Mathlib/RingTheory/Polynomial/Cyclotomic/Basic.lean:345,393).
- Source locators: 0 newly checked; no source or mathematical statement changed. The seeded-source sample remains covered by the review of `095dbb5`.
- Automatic checks: the supplied checks all passed; the combined gate rerun returned OK with every counter 0, including supplier gaps. The targeted build succeeded (4504 jobs). Dependency and section outputs are below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SamplingFromExpandingNets/Suggested.lean` exited 0 with no output; 0 declarations, so signature comparisons and one-tactic probes are inapplicable.
- Filed text: 0 changed sections compared; departures: none in this incremental change; the preceding review's comparison of all 21 sections stands.
- Outside-folder check: no change beyond the two named roadmap folders and the declared fingerprint record; this folder has no fingerprint transition. Its metadata retains `core = true`.

Dependency check output:

```text
depcheck: 163 roadmaps, 884 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels (#7653 at 384ed7d)
sections: 0 finding(s) against 85cdec696334 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read the current scopes of SamplingFromExpandingNetsPartII, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlags, ObstructionToMixingPartIII and ExtractionOfGaussianFlagsPartIV; the other two closest-roadmap lists are empty. Part II owns the sampling theorem; this roadmap owns the clocks, nets, ports, synchrony and internal balancing tools those consumers cite. ExtractionOfGaussianFlagsPartII compares its different consensus statement with this roadmap's. No changed ownership conflicts found.

Source independence: changed passages only; 0 source passages added or altered in this folder, and the supplier edits are two dependency lists. No layers changed, so the prior arrangement comparison stands; prior largest share OAI26lib, 21 of 33 locators. No new source expression or reused material found.

Research link: supply, synchrony and the tile inequality are tools of the sampling theorem (OAI26TSF Theorem 11.6; OpenAI, 2026), which the collection's formal proofs of the finiteness of Tate–Shafarevich groups and of its rank and zero statements for elliptic curves use; rests on the README's Summary and on OAI26TSF §11.1 and Theorem 12.9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: supply, synchrony and the tile inequality are `Port.supply`, `synchrony` and `Zig.bound` of openai/math (commit 25d68c0, no `sorry`). Field: mathematics (combinatorics over hyperfinite types). Sources' author OpenAI; pull request author CBirkbeck: no match.

## Not verifiable

- The five HyperfiniteLengthCategories suppliers remain absent from main and the supplied open-pull-request index; their previously reviewed board designs may change before they land. The checks do not establish these prerequisites' availability.
- No source proofs or settled mathematical statements were re-reviewed in this zero-line incremental round; the Fourier supplier's separate review covers its full additions.

## Source issues

- none

## For the human reviewers

- Merge order: HyperfiniteLengthCategories and Parts II, III, IV, VI remain prerequisites absent from main and open pull requests. The description now discloses them; N01 remains. Hold this pull request until they land?
