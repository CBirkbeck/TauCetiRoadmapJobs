# Review of AbhyankarLemma (pull request #6636 at b8ec068)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `56bcacd` (0 lines), and this round read the pull request's title and description against the head. They describe this folder's change correctly: against the base the README replaces its two citations of the retired PurityOfBranchLocus §0.3 by the Tau Ceti instance `TauCeti.isRegularRing_of_isRegularLocalRing`, and nothing else changes. Accepted, with no finding; one small correction and one format note are carried over, neither blocking. Nothing is left for a human to decide.

## C01 — The consumer line of PurityOfBranchLocus still says that AbhyankarLemma §3.3 cites its former §0.3

AbhyankarLemma cites PurityOfBranchLocus only as the owner of purity; §3.3 (README lines 316–318 and its `*Needs:*` line) and the contracts entry (lines 452–453) name the Tau Ceti instance directly. The first entry under "Downstream consumers" in `TauCetiRoadmap/PurityOfBranchLocus/README.md` (line 348) still reads "§3.3 cites this roadmap's former §0.3 for 0AFS", so a reader of that roadmap is told of a citation that is not there. Nothing stated in either roadmap becomes false, and this pull request does not change that folder.

The smallest change, in whichever pull request next touches PurityOfBranchLocus: reword that entry to say that AbhyankarLemma §3.3 uses the Tau Ceti instance realising the former §0.3, or drop it.

## N01 — Untouched text: eight names in code font are declared nowhere

Untouched text: README, Layers 0–3 (for example the Kummer characterisation of tameness in §0.4 and the regular-sequence form of §2.2). Eight names in code font, among them `isTamelyRamifiedWRT_iff_exists_kummer`, `standardTameCover_isIntegralClosure` and `IsRegularLocalRing.of_quotient_isRegular`, are declared neither in `TauCetiRoadmap/AbhyankarLemma/Suggested.lean` nor in the pinned libraries, so a reader cannot tell a proposed name from an existing one. Say they are proposed names, or state the facts in prose. For a separate pull request.

## Previous findings

- none: the previous report (of `56bcacd`) had no finding. Its C01 and N01 stand (above); the folder is byte for byte the one it read.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `TauCeti.isRegularRing_of_isRegularLocalRing`, cited by §3.3 and the contracts entry (the folder's whole change against the base) | `R = k`; `R = ℤ_(p)` at `0`, `(p)`; `R = k[[x,y]]/(x²)` | `k`: localization `k`, dim 0, 0 generators. `ℤ_(p)`: `ℚ` (dim 0, 0 gens) and itself (dim 1, 1 gen). Third: dim 1, 2 generators, hypothesis fails | true; at the pin `[CommRing R] [IsRegularLocalRing R] : IsRegularRing R`, tagged 0AFS "second sentence" | none |
| §3.3 route: root algebra `A[y]/(yⁿ − f)` regular at every prime, any `n ≥ 1` | `A = ℤ_p[[t]]`, `f = p`, `n = p`; `n = 1` | `n = p`: `B/yB = 𝔽_p[[t]]` regular of dim 1, `y` a nonzerodivisor, so `B` regular of dim 2 with `n ∉ Aˣ`. `n = 1`: `B = A` | consistent with the README | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `56bcacd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | SchemeAndStackFoundations §4.13 | yes, "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini" at this head | yes: regular implies normal, Lemma 10.157.5 (0567) | |
| 3.3 | SchemeAndStackFoundations §0.14 | yes, "0.14 Henselian pairs: …" at this head | yes: finite algebras over a henselian local ring (04GG) | |
| 3.3 | ModularCurves §0.9 | yes, "0.9 Henselisation, regularity, and flatness" | yes: strict henselisation | |

- Source locators checked against the text: 1 (Stacks 0AFS "second sentence", through the instance's attribute and docstring at the pin). The seeded sample meets the change only at §3.3, whose statement (0EYG) is untouched.
- Library declarations opened at the pin: `TauCeti.isRegularRing_of_isRegularLocalRing` (`TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`).
- Cross-roadmap citations resolved: 3 (table above); `Algebra.abhyankar_standardCover`, which a tool reported as found nowhere, is declared in `TauCetiRoadmap/AbhyankarLemma/Suggested.lean`.
- Record: README at the merge base against the head: 4 layers, none removed, retitled or added; no heading and no Lean declaration removed, added or restated (15 changed lines, README only).
- Dependency check: `depcheck: 38 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AbhyankarLemma/Suggested.lean`: succeeds, `sorry` the only warning (5 declarations).
- Changes outside the pull request's 20 roadmap folders: none at this head (the generated goal lists the previous head carried are gone).
- Pull request text, read in full against the head: "replace retired citations with native declarations" is this folder's change (PurityOfBranchLocus §0.3 → the Tau Ceti instance, twice); "20 roadmaps" equals the 20 READMEs changed; "The goal lists are generated by the main-branch sync" agrees with the head, which changes no file under `goals/`; "adds no roadmap targets and introduces no new mathematical statements" holds here (no heading, declaration or statement changed). No correction.

Overlap check: read LocalPurity, PurityOfBranchLocus, PurityForFlatCohomology; nothing shared. PurityOfBranchLocus names AbhyankarLemma as the owner of Abhyankar's lemma; its consumer line about §3.3 is C01. The other open pull request that changes this roadmap (the marking of core roadmaps) merges cleanly with this head.

Source independence: changed passages only: 2 passages compared with 1 source (Stacks 0AFS), none shared (each is a declaration name and a tag); largest share the Stacks Project, all tag locators of the README; contents not compared, since the change adds, removes and reorders no layer.

Research link: The roadmap states Abhyankar's lemma for a regular divisor as in the Stacks Project, Chapter 58 (0EYG, 0EYH), with the discrete valuation ring case of SGA 1, Exposé X, Lemme 3.6; it underlies tame fundamental groups and the normal crossings form of SGA 1, Exposé XIII, §5. Rests on the README's summary and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that mathematics is not written in TeX-only syntax outside code flagged `K[π^{1/n}]` in §0.2, which stands inside a code span that runs over a line break.

## Source issues

- none

## For the human reviewers

- none
