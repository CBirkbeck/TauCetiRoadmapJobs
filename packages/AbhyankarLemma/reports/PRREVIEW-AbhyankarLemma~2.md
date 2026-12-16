# Review of AbhyankarLemma (pull request #6636 at 6f70bdc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `36dba3e`. The one changed line, the `*Needs:*` line of §3.3, replaces the citation of the retired PurityOfBranchLocus §0.3 by the Tau Ceti instance `TauCeti.isRegularRing_of_isRegularLocalRing`; the instance exists at the pin, is the second sentence of Stacks 0AFS, and gives exactly what the route of §3.3 uses, and the other citations of that line resolve. Accepted, with no finding; one small correction (the route and the supplier contracts still cite the retired section) and one format note on untouched text, neither blocking. Nothing is left for a human to decide beyond the note on the regenerated goal lists.

## C01 — The route of §3.3 and the supplier contracts still cite PurityOfBranchLocus §0.3, which the `*Needs:*` line no longer names

A reader who follows the route of §3.3 is sent to a section that has no heading in PurityOfBranchLocus, while the needs line directly below names a Tau Ceti declaration the route never mentions, so the two no longer list the same input. The route says "Apply PurityOfBranchLocus §0.3 (0AFS) to pass regularity to every prime localization" (README line 316), and the entry *Regularity of prime localizations* under "Owned elsewhere and consumed here" (lines 451–452) cites the same section. PurityOfBranchLocus has no §0.3 at this head: its Scope table lists §0.3 as a former section and resolves "0AFS, second sentence" to the instance `TauCeti.isRegularRing_of_isRegularLocalRing` (`RingTheory/RegularLocalRing/ProjectiveDimension.lean`), so both citations still resolve and nothing stated is false.

The smallest change: in the route write "Apply Tau Ceti's instance `TauCeti.isRegularRing_of_isRegularLocalRing` (0AFS, second sentence)", and in the contracts entry name that instance in place of the section. The consumer line of PurityOfBranchLocus that says AbhyankarLemma §3.3 cites its former §0.3 would then want the same update, in that roadmap's own change.

## N01 — Untouched text: eight names in code font are declared nowhere

Untouched text: README, Layers 0–3 (for example the Kummer characterisation of tameness in §0.4 and the regular-sequence form of §2.2). Eight names in code font, among them `isTamelyRamifiedWRT_iff_exists_kummer`, `standardTameCover_isIntegralClosure` and `IsRegularLocalRing.of_quotient_isRegular`, are declared neither in `TauCetiRoadmap/AbhyankarLemma/Suggested.lean` nor in the pinned libraries, so a reader cannot tell a proposed name from an existing one. Say they are proposed names, or state the facts in prose. For a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `TauCeti.isRegularRing_of_isRegularLocalRing` (cited by the changed line): `[IsRegularLocalRing R]` gives `IsRegularRing R` | `R = k`; `R = k[[x,y]]`, `p = (x)`; `R = k[[x,y]]/(xy)`, `p = (x)` | `k`: only prime `0`, localization `k`, dim 0 = 0 generators. `k[[x,y]]_(x)`: DVR, dim 1 = 1. Third: `R` not regular (dim 1, 2 generators), instance does not apply; `R_(x)` a field, so no converse | true; forward direction only, which is what §3.3 uses | none |
| §3.3 route step: root algebra `B = A[y]/(yⁿ − f)` regular at every prime, for every `n ≥ 1` | `A = k[[f,t]]`, `k` separably closed of characteristic `p`, `n = p` | `B = k[[y,t]]`: local (`B/𝔪B = k[y]/(yⁿ)`), `B/yB = A/fA = k[[t]]` regular, so `B` regular local; instance gives all `B_q` regular. Derivative `n·yⁿ⁻¹ = 0`: not étale over `A_f` | consistent: regularity holds without `n` a unit; étaleness is what forces `n ∈ Aˣ` | none |
| §3.3 `abhyankar_regularDivisor` against Stacks 58.31.5 (0EYG) (seeded sample) | `x ∉ D`; `x ∈ D` | source: off `D` take `e = 1`, `f = 1`; on `D` étale neighbourhood `Spec A`, `B ≅ ∏ A_f[x]/(x^{e_i} − f)`, `e_i` invertible. README: same hypotheses (locally Noetherian, regular divisor, tame in codimension one) and conclusion | supported as written (stacks-0EYG lines 3334–3402) | none |
| Stacks 10.110.6 (0AFS) against the instance | second sentence | source: for `R` regular local, `R_p` regular local for all primes `p` (stacks-0AFS lines 12566–12567); Mathlib `IsRegularRing` = Noetherian with every `Localization.AtPrime p` regular local | same statement | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | ModularCurves §0.9 | yes, "0.9 Henselisation, regularity, and flatness" | yes: strict henselisation, paragraph *Strict henselisation* | the route's "§4D" resolves to §0.9 through that roadmap's table of former labels |
| 3.3 | SchemeAndStackFoundations §0.14 | yes | yes: finite algebras over a henselian local ring are products of local rings (04GG) | section not changed by this pull request |
| 3.3 | SchemeAndStackFoundations §4.13 | yes | yes: regular implies normal (0567) | |
| 3.3 (route, contracts) | PurityOfBranchLocus §0.3 | as a former section, resolved by its Scope table | yes: 0AFS second sentence, the Tau Ceti instance | C01 |

- Source locators checked against the text: 2 (Stacks 0EYG, 0AFS); the seeded sample falls in the changed passage only at §3.3.
- Library declarations opened at the pin: `TauCeti.isRegularRing_of_isRegularLocalRing` (`TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`), Mathlib `IsRegularRing` (`Mathlib/RingTheory/RegularLocalRing/Defs.lean`), `CommRingCat.isFinitelyPresentable_under` (`Mathlib/Algebra/Category/Ring/FinitePresentation.lean`).
- Cross-roadmap citations resolved: 4 (table above), each at this head.
- Record: README at the merge base against the head: 4 layers, none removed, retitled or added; no heading and no Lean declaration removed or changed.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change removes a roadmap edge and adds none.
- Elaboration of `TauCetiRoadmap/AbhyankarLemma/Suggested.lean`: succeeds, `sorry` the only warning (5 declarations); the file is unchanged, so the one-tactic probe and the downstream-use check, which belong to a full review, were not repeated.
- Pull request text: title and description read against the head; the 20 roadmaps it names are the 20 folders changed, and "cite the native declarations directly where the old sections have been retired" describes this folder's change; nothing contradicted.
- Generated goal lists: regenerating them at this head reports them in sync (GRH 4206 items, LMFDB 1181 items).

Overlap check: read LocalPurity, PurityOfBranchLocus, PurityForFlatCohomology; nothing shared. LocalPurity and PurityOfBranchLocus each name AbhyankarLemma as the owner of Abhyankar's lemma and of ramification in codimension one; PurityForFlatCohomology does not mention it. The other open pull request that changes this roadmap (the marking of core roadmaps) merges cleanly with this head.

Source independence: changed passages only: 1 passage compared with 2 sources (Stacks 0EYG, 0AFS), none shared; largest share the Stacks Project, all 64 tag locators of the README; contents not compared, since the diff adds, removes and reorders no layer.

Research link: The roadmap states Abhyankar's lemma for a regular divisor as in the Stacks Project, Chapter 58 (0EYG, 0EYH), with the discrete valuation ring case of SGA 1, Exposé X, Lemme 3.6; it underlies tame fundamental groups and the normal crossings form of SGA 1, Exposé XIII, §5. Rests on the README's summary and references.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that mathematics is not written in TeX-only syntax outside code flagged `K[π^{1/n}]` in §0.2, which stands inside a code span that runs over a line break; and the check that a pull request changes nothing beyond its roadmap folders named `goals/DIAGNOSTICS.md`, `goals/GRH-items.md` and `goals/LMFDB-items.md`, which are lists generated from the READMEs, mention no section of AbhyankarLemma, and equal the generator's output at this head.

## Source issues

- none

## For the human reviewers

- Scope of the change: besides its 20 roadmap folders the pull request commits three generated lists under `goals/`; the generator reports them in sync at this head, and `main` regenerates them itself after a merge.
