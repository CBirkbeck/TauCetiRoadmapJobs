# Review of StableHomotopyKTheory (pull request #7227 at c1cf3f7)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `e432348`: accepted. The one finding of the previous review is repaired: the needs line of §7.36 and the Layer 7 Dependencies sentence now cite TangentialBordism, BordismFormalGroups and GeneralizedCohomology with section signs, and this roadmap's own §7.1 stands first, so the citation reader takes every supplier edge and no false one. No finding remains; there are two small corrections (the older unsigned citation lists in untouched text, and the unclassified fingerprint changes of Layer 7) and no format note. One point of ownership is left for the human reviewers.

## C01 — Untouched text: 39 older needs and Dependencies lines of `README.md` write supplier sections as bare lists

The form the repair removed from §7.36 still stands in text the pull request did not write, for example the `*Needs:*` line of §7.35 (line 2758, "GeneralizedCohomology G2.3–G2.6 and G3.4", where the citation reader drops G3.4) and line 2627 ("GeneralizedCohomology G3.4 and G3.7"). The sign check on this head lists 39 such places, none on a line this pull request changes. This is for a separate pull request (`GeneralizedCohomology §§G2.3–G2.6 and G3.4`, and so on); nothing is asked of this one.

## C02 — The fingerprint changes of Layer 7 are unclassified

The sentence the pull request appends to Layer 7's Dependencies paragraph enters the fingerprint of the layer and of each of its sections, so the fingerprints of Layer 7 and of §§7.1–7.35 change (36 units), and the pull request carries no record under `goals/fingerprint-changes/` that says of which kind the change is. The appended sentence concerns §7.36 alone: no statement, hypothesis or conclusion of §§7.1–7.35 changes (their text at this head is line for line that of the merge base `1089c02`), so the kind is `editorial` for all 36. The record is produced by `tauceti-roadmap fingerprints --pr 7227 --kinds FILE`.

## Previous findings

- R01 — repaired: "*Needs:* §7.1, TangentialBordism §B4.2, BordismFormalGroups §§F3.1, F4.3 and F4.4, GeneralizedCohomology §G3.9." and "Section 7.36 uses §7.1, TangentialBordism §B4.2's … and GeneralizedCohomology §G3.9." The sign check reports neither line.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §7.36 needs line (line 2775), cited by the changed text | sign check on this head; each cited heading on `main` (`1871f3a`) | 39 reports, none at lines 2775 or 2783 (41 at `e432348`, 2 of them here); headings B4.2, F3.1, F4.3, F4.4, G3.9 present; own §7.1 at line 2266 | repaired |
| Layer 7 Dependencies sentence for §7.36 (line 2783) | against the needs line of §7.36 | same six items in both: §7.1, B4.2, F3.1, F4.3, F4.4, G3.9; §7.1 now before any roadmap's name | agrees |
| §7.36: π₄S=0, π₅S=0, π₆S≅ℤ/2 (statement untouched; cited by both changed lines) | the diff since `e432348` | 2 lines changed, both citation form; statement, argument and Checks unchanged | stands |

The rows of the previous review for untouched statements stand as in the previous review, of `e432348`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.36 | TangentialBordism §B4.2 | yes, `### 4.2 Steenrod algebra, transgression and Adams convergence (B4.2)` on `main` | yes | mod-2 Adams spectral sequence, convergence for S; content read in the previous review, section unchanged |
| §7.36 | BordismFormalGroups §F3.1 | yes, `### 3.1 p-typicalization and Brown–Peterson theory (F3.1)` | yes | BP_*, BP_*BP, η_R(v₁)=v₁+pt₁ |
| §7.36 | BordismFormalGroups §F4.3 | yes, `### 4.3 Comodules and the Adams–Novikov spectral sequence (F4.3)` | yes | cobar complex, E₂ page |
| §7.36 | BordismFormalGroups §F4.4 | yes, `### 4.4 Convergence and the BP-homology Atiyah–Hirzebruch spectral sequence (F4.4)` | yes | convergence to X_(p) |
| §7.36 | GeneralizedCohomology §G3.9 | yes, `### 3.9 Integral localization and derived prime completion (G3.9)` | yes | π_n E_(p)=π_n E⊗ℤ_(p) |
| §7.36 | §7.1 (own) | yes, `### 7.1 Moore spectra S/m` | yes | π₂S=ℤ/2 for the second Check |

- The diff since `e432348` in this folder: 2 lines of `README.md` replaced, nothing else; `Suggested.lean` unchanged. Outside the folder the pull request changes only `TauCetiRoadmap/SurgeryTheory/README.md` (its own second folder).
- Cross-roadmap citations resolved on `main`: 5 (table above); the cross-roadmap citation scan of the whole README finds none unresolved.
- Dependency check: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 1089c0262fd1 (CYCLE, UNRESOLVED and HELD block)`.
- Sign check: 39 places, all in untouched text (C01); none on the two changed lines.
- Elaboration: `lake env lean` on `TauCetiRoadmap/StableHomotopyKTheory/Suggested.lean` gives 11 `sorry` warnings and nothing else. The worker's automatic checks all passed on this head.
- Record: against `1089c02` no layer or heading removed or retitled; one heading added (§7.36).
- Pull request text: the paragraph on this roadmap agrees with the head (§7.36 at the end of Layer 7, its suppliers, Ravenel as source, SurgeryTheory §3.4 as consumer, one sentence each in Dependencies and consumers, the supplier paragraph, the reference, no existing section changed). Overlaps: #2772 merges cleanly; #3027's conflicts lie in other folders; no other adder of id 7.36.

Overlap check: read GeneralizedCohomology, GeneralAlgebraicKTheory, AlgebraicTopology; nothing shared. For §7.36's object the owner by the order is StableHomotopyKTheory (HomotopySpheres §§9.2–9.3 and ArithmeticKTheory §7.5, later, also state it).

Source independence: changed passages only; the 2 changed lines are citation lists with no prose of a source (0 passages to compare, 0 sources); largest share WeibelKbookIV, not recounted; contents not compared, since the change adds, removes or reorders no layer.

Research link: §7.36 supplies the stems π₄ˢ=π₅ˢ=0, π₆ˢ=ℤ/2 (Ravenel 2004, p. 3 and Cor. 3.2.12) to SurgeryTheory §3.4's π_i(G/O) and π_i(G/PL), input to the surgery classification; the roadmap itself builds the homotopy theory of Quillen's and Waldhausen's K-theory. Rests on the README's consumers line and Ravenel's text.

Scope: mainstream mathematics — the one addition, §7.36, is the classical computation of stems four to six, stated in Ravenel, *Complex cobordism and stable homotopy groups of spheres*, 2nd ed., AMS Chelsea Publishing 2004 (p. 3; Cor. 3.2.12), read in the author's online edition; Ravenel is not the pull request's author.

## Not verifiable

- The seeded sample (1.21, 1.27, 1.34, 2.20, 2.33, 3.8, 3.9, 3.21, 3.37, 4.16, 4.22, 4.23, 5.8, 5.13, 7.22) lies wholly in text the change since `e432348` neither touches nor affects; its locators were not checked in this incremental re-review.

Automatic checks set aside as false positives: the elaborated-signature scan reports that 4 declarations of the unchanged `Suggested.lean` lost section binders; the file is untouched by this pull request and the instances are present in the elaborated types under renamed universe variables.

## Source issues

- none

## For the human reviewers

- After this merges, π₄ˢ=π₅ˢ=0 and π₆ˢ=ℤ/2 are stated on `main` by StableHomotopyKTheory §7.36 and by HomotopySpheres §§9.2–9.3 (odd-primary π₄ also by ArithmeticKTheory §7.5); the merge order makes §7.36 the owner, the later two would cite it.
