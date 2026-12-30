# Review of BiserialAlgebras (pull request #9357 at 91e44d3)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: the one changed line, the supplier-table row for the Dyck area bijection, now names only what exists (MacdonaldParkingFunctions §1.1 for the bijection, Mathlib's Catalan count for the cardinality), and the pull request description agrees with it. There are no findings, no small corrections and no format notes. The source-access and unsourced-deduction observations of the earlier reviews remain for the human reviewers.

## Previous findings

- C01 — repaired: the supplier-table row (README line 725) reads “MacdonaldParkingFunctions §1.1 supplies the area-sequence bijection. Mathlib’s `DyckWord.card_dyckWord_semilength_eq_catalan` supplies the count.” The description uses the same wording; no `TauCeti.DyckArea` name remains in the folder.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.2 linear Kupisch series ↔ Dyck words, as the changed supplier row cites it | (1); (2,2,1); (3,2,1) | Areas: empty; (0,0); (0,1). Words: empty; UDUD; UUDD. Counts 1 = C₀, 2 = C₂. MacdonaldParkingFunctions §1.1 constraint a₁=0, a_(j+1) ≤ a_j+1 holds for both. | Row matches §1.2 and the supplier | none |
| `exists_linearKupisch_equiv_dyckWord` prefix condition | c=(3,2,1), m=2, j=0 and j=1 | j=0: l empty, #U=0, #D+c(1)=0+2=0+2. j=1: l=U, #U=1, #D+c(0)=0+3=1+2. | Lean statement encodes the same area sequence | none |

The rows for untouched statements stand as in the previous review, of `f71ca02`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | MacdonaldParkingFunctions §1.1 | yes | yes | On main: area sequences with a₁=0 and 0≤a_(j+1)≤a_j+1, and the reconstruction bijection with Mathlib `DyckWord` of semilength n, North/East as U/D. The linked heading anchor exists. |

- Changed passage: one table row in the supplier contracts (README line 725); no section, target, source, layer or Lean declaration changed, and nothing changed outside the folder since `f71ca02`.
- Pinned library: `DyckWord.card_dyckWord_semilength_eq_catalan` is in Mathlib `Combinatorics/Enumerative/DyckWord.lean` at the pin and is the lemma `card_linearKupisch` rewrites with in `Suggested.lean`; a search of the pinned Tau Ceti tree for `DyckArea` finds nothing, consistent with the row no longer naming it.
- Cross-roadmap citations resolved: one (MacdonaldParkingFunctions §1.1, on main).
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 21 `sorry` warnings and no other message; the file is unchanged since the previous review, so its signature and one-tactic probes stand.
- Automatic checks: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`; `sections: 0 finding(s) against 83b55e7459fb (CYCLE, UNRESOLVED and HELD block)`. The targeted build and the supplier-gap check did not fail.
- Fingerprints: 72 transitions, 64 editorial and 8 strengthened, none unclassified and no problem with the record; the changed row lies in the supplier contracts and alters no unit's requirement.
- Pull request text: the title and description agree with this head, including the sentences on the Dyck supplier and the 64/8 fingerprint split; other changes outside the folder and its record: none. The family's `core = true` is unchanged.
- Filed text: none found.

Overlap check: read QuiverRepresentations, ArtinAlgebras, SpeciesAndHereditaryArtinianRings and MacdonaldParkingFunctions on main; QuiverRepresentations owns the Cartan convention, ArtinAlgebras the categorical radical and valuation interfaces, MacdonaldParkingFunctions the area-sequence adapter. The change moves no ownership. The open pin-update pull request that also touches this roadmap merges cleanly with this head.

Source independence: changed passages only; one passage (a supplier-table cell) compared, which cites no source and shares no wording with one. BR87 has the largest share, six of 86 source-citation groups before the bibliography; its text remains unavailable. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: §1.2 counts Nakayama algebras as Marczinzik–Rubey–Stump (2020) do; §1.4 extends the simple-orbit criterion of Auslander–Reiten–Smalø as used by Klapproth (2024); §7.3 restates the brick-finiteness criterion for Brauer graph algebras of Schroll–Treffinger–Valdivieso (2021). Rests on the README's references and the four texts read.

Scope: mainstream mathematics — Eisenbud–Griffith, J. Algebra 17 (1971), from the paper's running head; Klapproth, J. Pure Appl. Algebra 228 (2024) and Schroll–Treffinger–Valdivieso, Math. Z. 299 (2021), as the README gives them; Marczinzik–Rubey–Stump, arXiv 2020, J. Pure Appl. Algebra 225 (2021) by a later paper's citation only.

## Filed text

Filed text: none found.

## Not verifiable

- BR87, pp. 162–173: earlier reviews could not retrieve the Bielefeld deposit; this change makes no source claim, and its text and contents were not rechecked.
- Earlier limitations remain for untouched citations: CB25 §2.5, pp. 66–67 (author-host access unresolved); Kr91 pp. 187–193 and CB89M pp. 259–263 (paywalled); Auslander–Reiten–Smalø IV.2.10 and IV.2.6(c) (read only through Kl24).

Automatic checks set aside as false positives: the scan for leftover anchor tags flags README line 246; it is the kept anchor of the former Layer 4 heading, placed before the renamed heading so that existing links to it still resolve.

## Source issues

- none

## For the human reviewers

- Licence: Kr91 links a Paderborn University Library record and PDF, and BR87 a Bielefeld deposit and German National Library scan; earlier reviews could not classify these hosts. Those references are unchanged.
- Sources: own deductions lack exact locators: separate τ/τ⁻¹ criteria and ring meshes (§1.4), elementary comparison (§§1.4–1.5), infinite radical (§4.9), socle-quotient transfer (§6.3), and Cartan comparison/nonsingularity (§7.3). Earlier reviews tested instances; this change alters no result.
