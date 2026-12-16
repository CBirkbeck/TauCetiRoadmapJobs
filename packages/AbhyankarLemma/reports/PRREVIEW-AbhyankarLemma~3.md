# Review of AbhyankarLemma (pull request #6636 at b8ec3cd)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `6f70bdc`. The route of §3.3 and the supplier-contracts entry on regularity of prime localizations now name the Tau Ceti instance `TauCeti.isRegularRing_of_isRegularLocalRing` in place of the retired PurityOfBranchLocus §0.3, so the route, its `*Needs:*` line and the contracts list the same input; the instance exists at the pin and is the second sentence of Stacks 0AFS. Accepted, with no finding; one small correction (a consumer line in PurityOfBranchLocus that the change leaves out of date) and two format notes, none blocking. Nothing is left for a human to decide beyond the note on the regenerated goal lists.

## C01 — The consumer line of PurityOfBranchLocus still says that AbhyankarLemma §3.3 cites its former §0.3

With this change AbhyankarLemma cites PurityOfBranchLocus only for purity itself (the summary and the scope section), and no longer for 0AFS. The first entry under "Downstream consumers" in `TauCetiRoadmap/PurityOfBranchLocus/README.md` (line 348) still reads "§3.3 cites this roadmap's former §0.3 for 0AFS", which the head of this pull request contradicts: §3.3 (README line 316, and its `*Needs:*` line) and the contracts entry (lines 451–452) name the Tau Ceti instance directly. A reader of PurityOfBranchLocus is told of a citation that is not there. Nothing stated in either roadmap becomes false.

The smallest change, in whichever pull request next touches PurityOfBranchLocus: drop that entry, or reword it to say that AbhyankarLemma §3.3 uses the Tau Ceti instance that realises the former §0.3. This pull request does not change that folder, and it need not for this.

## N01 — Untouched text: eight names in code font are declared nowhere

Untouched text: README, Layers 0–3 (for example the Kummer characterisation of tameness in §0.4 and the regular-sequence form of §2.2). Eight names in code font, among them `isTamelyRamifiedWRT_iff_exists_kummer`, `standardTameCover_isIntegralClosure` and `IsRegularLocalRing.of_quotient_isRegular`, are declared neither in `TauCetiRoadmap/AbhyankarLemma/Suggested.lean` nor in the pinned libraries, so a reader cannot tell a proposed name from an existing one. Say they are proposed names, or state the facts in prose. For a separate pull request.

## N02 — The two changed sentences use a typographic apostrophe, and the one in §3.3 runs to 147 characters

"Tau Ceti’s" at README lines 316 and 451 has a curly apostrophe where the rest of the file writes a straight one (the `*Needs:*` line writes "Tau Ceti `…`" with none), and line 316 is not wrapped at the file's width of about 100 characters. Wording and wrapping only.

## Previous findings

- none: the previous report (of `6f70bdc`) had no finding. Its small correction C01 is repaired: the route reads "Apply Tau Ceti’s `TauCeti.isRegularRing_of_isRegularLocalRing` (Stacks 0AFS, second sentence)", and the contracts entry names the same instance. Its format note N01 stands (N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `TauCeti.isRegularRing_of_isRegularLocalRing` (named by both changed passages): `[IsRegularLocalRing R]` gives `IsRegularRing R` | `R = k`; `R = k[[x,y]]`, `p = (x)`, `p = 0`; `R = k[[x,y]]/(xy)` | `k`: prime `0`, localization `k`, dim 0, 0 generators. `k[[x,y]]_(x)`: DVR, dim 1, 1 generator; at `0`: a field. Third ring: dim 1, 2 generators, not regular, instance does not apply | true; `IsRegularRing` at the pin = Noetherian with every `Localization.AtPrime p` regular local, which is what the route uses | none |
| §3.3 route step as reworded: root algebra `B = A[y]/(yⁿ − f)` regular at every prime, for every `n ≥ 1` | `A = k[[f,t]]`, char `k = p`, `n = p`; `n = 1` | `n = p`: `B = k[[y,t]]`, local since `B/𝔪B = k[y]/(yᵖ)`; `B/yB = k[[t]]` regular, so `B` regular local, instance gives all `B_q`. `n = 1`: `B = A` | consistent: the instance applies to each maximal localization (regular by §2.2), no unit hypothesis on `n` needed | none |
| Stacks 10.110.6 (0AFS) against the instance and the words "second sentence" | the lemma's two sentences | source: first sentence regular iff finite global dimension; second: then `R_p` regular local for all primes `p` (stacks-0AFS lines 12576–12577). Instance carries `@[stacks 0AFS "second sentence"]` | same statement, locator exact | none |

The rows of the previous review for untouched statements stand as in that review, of `6f70bdc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | SchemeAndStackFoundations §4.13 | yes, "4.13 Regular schemes, resolution of curves, Serre's criterion, Bertini" | yes: regular implies normal, Lemma 10.157.5 (0567) | same sentence as the changed one; the section is unchanged since `6f70bdc` |
| 3.3 | SchemeAndStackFoundations §0.14 | yes | yes: finite algebras over a henselian local ring (04GG) | |
| 3.3 | ModularCurves §0.9 | yes, "0.9 Henselisation, regularity, and flatness" | yes: strict henselisation; the route's "§4D" resolves to §0.9 by that roadmap's table of former labels | |

- Source locators checked against the text: 1 (Stacks 0AFS, both sentences); the seeded sample falls in the changed passages only at §3.3, whose statement (0EYG) is untouched and stands as in the previous review.
- Library declarations opened at the pin: `TauCeti.isRegularRing_of_isRegularLocalRing` (`TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`, an instance with the stacks attribute above); Mathlib `IsRegularRing` (`Mathlib/RingTheory/RegularLocalRing/Defs.lean`).
- Cross-roadmap citations resolved: 3 (table above), each at this head; the README now cites PurityOfBranchLocus only as the owner of purity (summary and scope), with no section number.
- Record: README at the merge base against the head: 4 layers, none removed, retitled or added; no heading and no Lean declaration removed, added or restated (8 changed lines in all against the base, README only).
- Dependency check: `depcheck: 37 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line (one edge fewer than at `6f70bdc`).
- Elaboration of `TauCetiRoadmap/AbhyankarLemma/Suggested.lean`: succeeds, `sorry` the only warning (5 declarations); the file is unchanged.
- Pull request text: title and description read against the head; "cite the native declarations directly where the old sections have been retired" describes this folder's change, the 20 roadmaps it counts are the 20 folders changed, and it states that no target or statement is added, which holds here.

Overlap check: read LocalPurity, PurityOfBranchLocus, PurityForFlatCohomology; nothing shared. PurityOfBranchLocus names AbhyankarLemma as the owner of Abhyankar's lemma; its consumer line about §3.3 is C01. The other open pull request that changes this roadmap (the marking of core roadmaps) merges cleanly with this head.

Source independence: changed passages only: 2 passages compared with 1 source (Stacks 0AFS), none shared (each is a declaration name and a tag); largest share the Stacks Project, all tag locators of the README; contents not compared, since the diff adds, removes and reorders no layer.

Research link: The roadmap states Abhyankar's lemma for a regular divisor as in the Stacks Project, Chapter 58 (0EYG, 0EYH), with the discrete valuation ring case of SGA 1, Exposé X, Lemme 3.6; it underlies tame fundamental groups and the normal crossings form of SGA 1, Exposé XIII, §5. Rests on the README's summary and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that mathematics is not written in TeX-only syntax outside code flagged `K[π^{1/n}]` in §0.2, which stands inside a code span that runs over a line break; and the check that a pull request changes nothing beyond its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`, which are lists generated from the READMEs and whose change mentions no section of AbhyankarLemma.

## Source issues

- none

## For the human reviewers

- Scope of the change: besides its 20 roadmap folders the pull request commits three generated lists under `goals/` (`DIAGNOSTICS.md`, `GRH-items.md`, `LMFDB-items.md`); their diff names no AbhyankarLemma item, and `main` regenerates them itself after a merge.
