# Review of EtaleDualityAndPerverseSheaves (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction, and the two format notes of the previous review carried. Since the review of `5ec944d` the folder changed only through a merge of `main`, which brought the generated progress and status files; the pull request's own change to this roadmap is still the one citation in §6.5, which resolves. The build, the dependency check and the section check pass; the fingerprint classification could not be verified. Nothing is left for a human to decide beyond the final approval.

## N01 — The slug after §AG2.1a.6 names no heading, anchor or declaration

In `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md`, §6.5, line 7019, “§AG2.1a.6 / contracting-hecke-trace-formula” sends a reader to search for an identifier that exists nowhere. `TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/README.md`, line 1098, titles the section “Contracting Hecke-correspondence trace formula”. The slug could be dropped or replaced by that title.

## N02 — The consumer sentence is labelled as a Check

The same bullet under **Checks.** at line 7019 reports which roadmaps use the formula; it computes no value and tests no property. It would fit in the prose of §6.5.

## Previous findings

The review of `5ec944d` had no P1 or P2 finding. Its two format notes:

- N01 — not repaired: §6.5 still writes “§AG2.1a.6 / contracting-hecke-trace-formula” at line 7019; carried as N01.
- N02 — not repaired: the consumer sentence remains under **Checks.** at line 7019; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on the left | Values computed on the right | Result; change |
| --- | --- | --- | --- | --- |
| §6.5 trace formula, cited by the pull request's one changed sentence | Identity correspondence on P¹ over F₃, constant Q₅ coefficients, n = 2, U = X | Trace of Fr² on H⁰ ⊕ H²: 1 + 3² = 10 | Points of P¹ over F₉, each with stalk trace 1: 9 + 1 = 10 | Equal; ram = 1 ≤ any n ≥ 1. No change. |
| Same, negative control | Identity, n = 0 on P¹ | Trace of the identity: 1 + 1 = 2 | Fixed locus is all of P¹, not a finite set; no stalk sum | Excluded by n ≥ 1, as the Check of §6.5 states. No change. |

The diff changes no statement; the rows of the untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.5 consumer sentence | AutomorphicGaloisRepresentationsPartII §AG2.1a.6 | Yes, on main and at this head, line 1098; unchanged since `5ec944d` | Yes: proper `c₁`, quasi-finite `c₂`, coefficient bounds, a common Frobenius bound, §6.5 applied with `U = X` | Consumer citation; no supplier edge. |
| §6.5 consumer sentence | EndoscopicTransferAndUnitaryTraceComparison §§7.10a, 8.5 | Yes, lines 3133 and 3281 | Yes: Igusa correspondence inputs and the fixed-point trace | Not changed by the pull request; consumer citation. |

- Changes since `5ec944d`: 41 lines, all in `PROGRESS.md` and `STATUS.md`, brought by the merge of `main`; `README.md` and `Suggested.lean` are byte-identical to the head read before. Against the merge base `47be388` the folder differs by one citation, with no heading, layer, declaration or supplier changed. `metadata.toml` keeps `core = true`.
- Source locators newly checked: 0; the diff adds or changes none, and none of the 15 seeded targets lies in a changed passage.
- Cross-roadmap citations resolved: 2 (the table above). Outside-folder changes: only the folders and the fingerprint record the pull request owns.
- Automatic checks: all passed, the supplier-gap check included; none set aside. Elaboration of `Suggested.lean` gave two `sorry` warnings (lines 62 and 91) and nothing else.
- Dependency check: `depcheck: 169 roadmaps, 1180 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Signatures: no declaration changed; the four elaborated types stand as compared in the previous review (the two apparent lost binders are the `Category` instances, present).
- Pull request text: “In the other changed READMEs only citations change, or names and numbers that belong to one” describes this folder's change; the totals “91 READMEs and 15 `Suggested.lean` files” were recounted at this head and hold. No correction for this folder.
- Filed text: none found.

Overlap check: read the scope of EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles and FourierDeligneTransform as in the previous review; the diff changes no ownership; nothing newly shared. The general trace formula stays with EtaleDualityAndPerverseSheaves §6.5 and is applied by the cited consumers.

Source independence: changed passages only; 0 changed roadmap passages, 0 new source comparisons. The earlier wording comparison stands; largest source as recorded before, BBD-1982, share not recounted. No layer is added, removed or reordered, so the arrangement was not compared again.

Research link: §6.5's Fujiwara–Varshavsky formula (Varshavsky 2007, Theorem 2.3.2, generalising Fujiwara's proof of Deligne's conjecture) is what AutomorphicGaloisRepresentationsPartII §AG2.1a.6 and EndoscopicTransferAndUnitaryTraceComparison §7.10a apply to PEL and Igusa Hecke correspondences. Rests on the README and those consumers' text.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. Headlines rest on Beilinson–Bernstein–Deligne, Astérisque 100 (SMF, 1982), and Varshavsky, Geom. Funct. Anal. 17 (2007); venues as the README's reference list gives them, not re-verified at the publishers in this round.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint-change classification: no fingerprint report was available for this head, so the kinds the pull request's record under `goals/fingerprint-changes/` gives were not checked and are not guessed here.

## Source issues

- none

## For the human reviewers

- none
