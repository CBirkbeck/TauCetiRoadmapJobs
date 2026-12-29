# Review of DeligneWeightsAndPurity (pull request #9893 at 622e470)
**Verdict:** accepted

**Summary.** Accepted: since the head of the previous review this folder changed only by a merge of `main`, which brought in `main`'s own `PROGRESS.md` and `STATUS.md`; the README and `Suggested.lean` are identical to those reviewed at `0c284aa`. The pull request's one addition, §4.8, still resolves against its suppliers, the file still elaborates at the new Tau Ceti pin, and the description still describes the change. There are no findings, small corrections or format notes, and nothing is left for a human to decide.

## Previous findings

- The previous report (of `0c284aa`) had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| §4.8, alternating trace of `g^*` (cited by the merged progress text's layer and by FunctionFieldLeadingTermsPartIV §3.8) | ℙ¹ over 𝔽₂, d = 1 | trace 1 + 1/2 = 3/2; #ℙ¹(𝔽₂)/2 = 3/2 | pass | none |
| §4.8, elliptic curve | E₀ over 𝔽₅ with a = 2, αβ = 5 | 1/α + 1/β = a/p = 2/5; 1 − 2/5 + 1/5 = 4/5; #E₀(𝔽₅)/5 = 4/5; modulus of 1/α is 5^(−1/2) | pass | none |
| §4.8, disconnected and d = 0 | Spec 𝔽₄ over 𝔽₂ | `g^*` swaps two factors, trace 0; #X₀(𝔽₂) = 0 (a single line with scalar 1 would give 1) | pass | none |
| §4.8, duality step tr(g^* on Hⁱ) = q^(−d)·tr(Φ^* on H^(2d−i)) | ℙ² over 𝔽₃, i = 2, d = 2 | left 1/3; right 3^(−2)·3 = 1/3 | pass | none |

The diff since `0c284aa` changes no statement; rows for all other statements stand as in the previous review, of `0c284aa`.

All supplier locations below refer to `TauCetiRoadmap/<name>/README.md` at this head (unchanged in both supplier folders since `0c284aa`).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.8 | EtaleCohomologyFoundations §F.2.2 | yes | yes | Invariance under extension of separably closed fields. |
| 4.8 | EtaleCohomologyFoundations §F.4.5 | yes | yes | Rational realization, finite-dimensional cohomology. |
| 4.8 | EtaleCohomologyFoundations §F.5 | yes | yes | Duality. |
| 4.8 | EtaleCohomologyFoundations §F.6 | yes | yes | Smooth purity, trace compatible with base change. |
| 4.8 | EtaleCohomologyFoundations §F.10.2 | yes | yes | Frobenius comparison, finite coefficients. |
| 4.8 | EtaleCohomologyFoundations §F.10.2b | yes | yes | Its adic extension. |
| 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes | Rational trace formula; constant coefficients give the point count. |
| DWP.4 Dependencies, for 4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes | yes | Matches the needs line of §4.8. |

- Change read: 60 lines, all in `PROGRESS.md` and `STATUS.md`, both identical to `main`'s copies at this head (not the pull request's text); README and `Suggested.lean` byte-identical to `0c284aa`. No section, target, source, layer or Lean declaration added or changed.
- Citations: the 7 supplier citations of §4.8 and the layer-summary citation re-resolved at this head; both supplier folders are unchanged since `0c284aa`. FunctionFieldLeadingTermsPartIV still cites §4.8 for the same statement.
- Source sample: no sampled target lies in a changed passage; no locator changed.
- Fingerprints: the record is unchanged since `0c284aa`; its 6 `editorial` entries (the layer and §§4.3–4.7) are read as editorial by the check, and the README text they classify is unchanged since the previous review confirmed them.
- Automatic checks: all passed at this head, including the targeted build, the dependency check, the section check and the supplier-gap check. Run again here: `depcheck: 170 roadmaps, 1180 edges, 0 problem(s)`; `sections: 0 finding(s) against 429f7c8926e5 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: the merge moved the library pin; `Suggested.lean` elaborates at the new pin with 5 `sorry` warnings and nothing else. No signature changed.
- Outside the folder: nothing beyond the two folders and the fingerprint record the pull request owns; `core = true` is present. Pull request text: its sentences on §4.8, the supplier additions and the three outside files agree with this head.
- Filed text: none found.

Overlap check: read LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves, WeightsInEtaleCohomology; nothing shared. The merge adds no object; no id this README cites is dropped by an open pull request, and this pull request drops none. SchemeAndStackFoundations §2.27 is added by several open pull requests (the second to merge renumbers its addition and its citations); that addition has a review of its own.

Source independence: changed passages only; the diff adds no text of the pull request's own, so 0 passages were compared with 0 sources. WII retains the largest share of the locators, 147 of 222 as counted in the previous review. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: Deligne's Weil I (1974), §§1–2, and Weil II (1980), (3.3.9), supply purity and the duality relation underlying §4.8. The consumer README uses its arithmetic form for FunctionFieldLeadingTermsPartIV §3.8's two main terms on the route to the function-field Birch–Swinnerton-Dyer formula. This rests on the sources and consumer text read here.

Scope: mainstream mathematics — §4.8 is the arithmetic-Frobenius form of Weil I (2.4)–(2.6) with §4.3 (Weil I (1.7), Weil II (3.3.9)); Weil I is Publ. Math. IHÉS 43 (1974), Weil II Publ. Math. IHÉS 52 (1980), verified from the Numdam texts; the pull request's author wrote neither.

## Filed text

Filed text: none found.

## Not verifiable

- none within the changed or affected passages.

## Source issues

- none

## For the human reviewers

- none
