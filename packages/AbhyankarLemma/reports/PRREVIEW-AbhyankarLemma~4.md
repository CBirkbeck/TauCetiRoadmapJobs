# Review of AbhyankarLemma (pull request #6636 at 56bcacd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `b8ec3cd`. The change is wording and wrapping only: the sentence of the §3.3 route that passes regularity to prime localizations is rewrapped, and it and the supplier-contracts entry now name `TauCeti.isRegularRing_of_isRegularLocalRing` without the typographic apostrophe; no statement, citation or locator changes, and the instance exists at the pin as the second sentence of Stacks 0AFS. Accepted, with no finding; one small correction carried over (a consumer line in PurityOfBranchLocus that is out of date) and one format note, none blocking. Nothing is left for a human to decide beyond the note on the regenerated goal lists.

## C01 — The consumer line of PurityOfBranchLocus still says that AbhyankarLemma §3.3 cites its former §0.3

AbhyankarLemma cites PurityOfBranchLocus only as the owner of purity (the summary and the scope section); §3.3 (README lines 316–318 and its `*Needs:*` line) and the contracts entry (lines 452–453) name the Tau Ceti instance directly. The first entry under "Downstream consumers" in `TauCetiRoadmap/PurityOfBranchLocus/README.md` (line 348) still reads "§3.3 cites this roadmap's former §0.3 for 0AFS", so a reader of that roadmap is told of a citation that is not there. Nothing stated in either roadmap becomes false, and this pull request does not change that folder.

The smallest change, in whichever pull request next touches PurityOfBranchLocus: reword that entry to say that AbhyankarLemma §3.3 uses the Tau Ceti instance realising the former §0.3, or drop it.

## N01 — Untouched text: eight names in code font are declared nowhere

Untouched text: README, Layers 0–3 (for example the Kummer characterisation of tameness in §0.4 and the regular-sequence form of §2.2). Eight names in code font, among them `isTamelyRamifiedWRT_iff_exists_kummer`, `standardTameCover_isIntegralClosure` and `IsRegularLocalRing.of_quotient_isRegular`, are declared neither in `TauCetiRoadmap/AbhyankarLemma/Suggested.lean` nor in the pinned libraries, so a reader cannot tell a proposed name from an existing one. Say they are proposed names, or state the facts in prose. For a separate pull request.

## Previous findings

- none: the previous report (of `b8ec3cd`) had no finding. Its format note N02 is repaired: the route reads "Apply `TauCeti.isRegularRing_of_isRegularLocalRing` (Stacks 0AFS, second sentence) to pass regularity to every prime localization", wrapped, and the contracts entry reads "Tau Ceti `…`"; no curly apostrophe remains in the file. Its C01 and N01 stand (C01 and N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `TauCeti.isRegularRing_of_isRegularLocalRing`, named by both changed passages: `[IsRegularLocalRing R]` gives `IsRegularRing R` | `R = k`; `R = ℤ_(p)`, primes `0`, `(p)`; `R = k[[x,y]]/(x²)` | `k`: one prime, localization `k`, dim 0, 0 generators. `ℤ_(p)`: at `0` gives `ℚ` (dim 0), at `(p)` itself (dim 1, 1 generator). Third: dim 1, 2 generators, instance not applicable | true; signature at the pin is exactly `[CommRing R] [IsRegularLocalRing R] : IsRegularRing R` | none |
| §3.3 route sentence as rewrapped: root algebra `B = A[y]/(yⁿ − f)` regular at every prime for every `n ≥ 1` | `A = ℤ_p[[t]]`, `f = p`, `n = p`; `n = 1` | `n = p`: `B = ℤ_p[p^{1/p}][[t]]`, local, `B/yB = 𝔽_p[[t]] = A/fA` regular of dim 1, so `B` regular of dim 2 although `n ∉ Aˣ`; instance gives all `B_q`. `n = 1`: `B = A` | consistent; same words as at `b8ec3cd`, only line breaks and "Tau Ceti’s" removed | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `b8ec3cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | SchemeAndStackFoundations §4.13 | yes, "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini" at this head | yes: regular implies normal, Lemma 10.157.5 (0567) | that folder is unchanged since `b8ec3cd` |
| 3.3 | SchemeAndStackFoundations §0.14 | yes, "0.14 Henselian pairs: …" | yes: finite algebras over a henselian local ring (04GG) | |
| 3.3 | ModularCurves §0.9 | yes, "0.9 Henselisation, regularity, and flatness" on main | yes: strict henselisation | |

- Source locators checked against the text: 1 (Stacks 0AFS "second sentence", through the instance's `@[stacks 0AFS "second sentence"]` attribute and docstring at the pin; the tag text itself was read in the previous review). The seeded sample meets the changed passages only at §3.3, whose statement (0EYG) is untouched.
- Library declarations opened at the pin: `TauCeti.isRegularRing_of_isRegularLocalRing` (`TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`).
- Cross-roadmap citations resolved: 3 (table above).
- Record: README at the merge base against the head: 4 layers, none removed, retitled or added; no heading and no Lean declaration removed, added or restated (15 changed lines against the base, README only).
- Dependency check: `depcheck: 36 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AbhyankarLemma/Suggested.lean`: succeeds, `sorry` the only warning (5 declarations); the file is unchanged.
- Pull request text: title and description read against the head; "replace retired citations with native declarations" describes this folder's change, the 20 roadmaps it counts are the 20 folders changed, the generated GRH and LMFDB lists are named, and "adds no roadmap targets and introduces no new mathematical statements" holds here. No correction.

Overlap check: read LocalPurity, PurityOfBranchLocus, PurityForFlatCohomology; nothing shared. PurityOfBranchLocus names AbhyankarLemma as the owner of Abhyankar's lemma; its consumer line about §3.3 is C01. The other open pull request that changes this roadmap (the marking of core roadmaps) merges cleanly with this head.

Source independence: changed passages only: 2 passages compared with 1 source (Stacks 0AFS), none shared (each is a declaration name and a tag); largest share the Stacks Project, all tag locators of the README; contents not compared, since the diff adds, removes and reorders no layer.

Research link: The roadmap states Abhyankar's lemma for a regular divisor as in the Stacks Project, Chapter 58 (0EYG, 0EYH), with the discrete valuation ring case of SGA 1, Exposé X, Lemme 3.6; it underlies tame fundamental groups and the normal crossings form of SGA 1, Exposé XIII, §5. Rests on the README's summary and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that mathematics is not written in TeX-only syntax outside code flagged `K[π^{1/n}]` in §0.2, which stands inside a code span that runs over a line break; and the check that a pull request changes nothing beyond its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`, which are lists generated from the READMEs, which the description names, and whose change concerns no section of AbhyankarLemma.

## Source issues

- none

## For the human reviewers

- Scope of the change: besides its 20 roadmap folders the pull request commits three generated lists under `goals/` (`DIAGNOSTICS.md`, `GRH-items.md`, `LMFDB-items.md`); the description says so for two of them, and `main` regenerates them itself after a merge.
