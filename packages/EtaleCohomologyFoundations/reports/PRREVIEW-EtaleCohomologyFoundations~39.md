# Review of EtaleCohomologyFoundations (pull request #9832 at 149600b)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `0baf534`, the head the previous review accepted, so this round checked the pull request's title and description against the head, the one file changed elsewhere since then (the ArithmeticGaloisDuality README, where it bears on this folder's §F.9 and §F.2.5), the automatic checks and the elaboration. No finding; the folder is accepted. There are two small corrections, neither blocking (one on the description, one on untouched text), and no format note; nothing is left for a human to decide.

## C01 — The description does not say that the pull request adds a fingerprint-change record

The pull request now adds `goals/fingerprint-changes/ArithmeticGaloisDuality-c52afb79.toml`, which classifies 16 changes of ArithmeticGaloisDuality fingerprints as `editorial` (each because of the two Dependencies bullets added to Layer R02.4). The description lists the three roadmap folders and says "nothing else in those folders changes", and its Validation line reports that the diff has no path outside the roadmap folders (the rule that a pull request changes nothing beyond the folders it declares, which matters here because this file lies beyond them), but it names no fourth file, so a reader of the description does not learn that the classification is there to be read. One sentence after the supplier-additions paragraph would do: "The pull request also adds `goals/fingerprint-changes/ArithmeticGaloisDuality-c52afb79.toml`, which records as editorial the 16 fingerprint changes that the new Dependencies bullets of ArithmeticGaloisDuality Layer R02.4 cause; no fingerprint of EtaleCohomologyFoundations changes." Everything else the description says of this folder (§F.0.A3 and §F.9 with their subjects, the one References entry for Milne's book, the other §F.9 of the TwistedBundlesAndHermitianPencilsPartIV pull request) agrees with the head.

## C02 — Untouched text: `README.md`, the *Needs:* line of §F.0.1 (line 152), lists SchemeAndStackFoundations sections after a singular sign

The line reads "SchemeAndStackFoundations §1.1 (`sheaf_stack`, for étale descent of sheaves), §§2.1, 2.9". The tools that read these lines could take `2.9` for this roadmap's own id if the roadmap ever gains a section of that number, and the supplier edge would be lost. The line is the same at the merge base, so this pull request did not write it; it belongs in a separate pull request. "SchemeAndStackFoundations §§1.1 (`sheaf_stack`, for étale descent of sheaves), 2.1, 2.9" would do.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `0baf534`) has no finding. Its one small correction:

- C01 — not repaired: untouched text, line 152 still reads "SchemeAndStackFoundations §1.1 (`sheaf_stack`, for étale descent of sheaves), §§2.1, 2.9"; carried as C02 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| §F.9 against ArithmeticGaloisDuality §R02.4.9 (which the changed README cites §F.2.5 for) | `U = 𝔾_m ⊂ ℙ¹` over `𝔽_3`, `F = μ_2`, ends `0`, `∞` | `H²(U, μ_2) = Br(U)[2] = ℤ/2` (`Pic U = 0`), `⊕ H²(K^h_i, μ_2) = (ℤ/2)²`, `H³(U) = 0`; cokernel `ℤ/2`; §R02.4.9 says `ℓ = 2` elements | agree | none |
| §F.9 torsion hypothesis against §R02.4.10's remark that §F.2.5 does not apply to `𝔾_m` | `F = 𝔾_m` on `𝔾_m`, geometric generic stalk | `T` has infinite order in the stalk: not torsion; §F.9 does not cover it, and §R02.4.10 defines its own fibre over the completions | consistent | none |

The rows for the other statements stand as in the previous review, of `0baf534`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.9 | SchemeAndStackFoundations §2.11 | yes, on main | yes: `finite_pushforward_exact`, used for the finite `i : Z → X` | unchanged since `0baf534` |
| §F.9 | SchemeAndStackFoundations §2.15 | yes, on main | yes: `gabber_affine_proper_base_change` (henselian pair) and `etale_cohomology_limits` (cofiltered limit of qcqs schemes) | unchanged since `0baf534` |

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves, LefschetzPencilsAndVanishingCycles; nothing shared. The one shared id is D01 (§F.9, added also by the TwistedBundlesAndHermitianPencilsPartIV pull request). No id this README cites is dropped by an open pull request, and this pull request drops none.

- Changed lines in the folder since `0baf534`: 0. Against the merge base the folder still gains 100 lines (§F.0.A3, §F.9, one References entry), no deletion; all 8 layers keep their ids and titles; `Suggested.lean` and `metadata.toml` (`core = true`) are unchanged.
- Changed outside the folder since `0baf534`: `TauCetiRoadmap/ArithmeticGaloisDuality/README.md` and the pull request's fingerprint-change record. At this head ArithmeticGaloisDuality cites this roadmap's §§0.11, F.0.1, F.2.5, F.3 and F.3.0 (all present) and no longer cites §F.9; AbelianDualityOnTori cites §§F.0.A3 and F.9 as before. Nothing changes outside the pull request's three folders and its record file.
- Cross-roadmap citations resolved this round: SchemeAndStackFoundations §§2.11 and 2.15 on main (headings and the three named statements read).
- Automatic checks: every check passed. `depcheck: 168 roadmaps, 1147 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; no fingerprint of a unit of this folder changes.
- Elaboration: `Suggested.lean` elaborates with 6 `sorry` warnings and nothing else.
- Pull request text: title and description read against the head; one omission (C01). The counts the description gives for ArithmeticGaloisDuality (two Dependencies bullets, three supplier-contract entries, one under Tau Ceti and two under further roadmaps) agree with the diff against `main`.
- Filed text: none found.

Source independence: changed passages only: none changed since `0baf534`, so no passage was compared this round; the previous review compared 8 passages with 2 sources (Stacks Section 59.75, Milne ADT II §2), none shared. No layer is added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds the étale cohomology of SGA 4 (Artin, Grothendieck, Verdier, 1972–73) and SGA 4½ (Deligne, 1977) behind the Weil conjectures. The added §F.9 puts Milne's compact support (*Arithmetic Duality Theorems*, 1986; 2006, II §2) in scheme form, which AbelianDualityOnTori uses toward the Birch–Swinnerton-Dyer formula over function fields. This rests on the README and Milne II §2.

Scope: mainstream mathematics — headline targets in SGA 1 (Springer LNM 224, 1971; SMF re-edition) and SGA 4; the added sections rest on Milne, *Arithmetic Duality Theorems* (Academic Press 1986; BookSurge 2006) and Stacks 0GJ7/0GKC. Venues of SGA 1 and Milne read on cached title pages; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Milne's pages 166–167 were read (in the previous round) in the author's electronic second edition; the printed BookSurge volume was not opened.

## Source issues

- none

## For the human reviewers

- none
