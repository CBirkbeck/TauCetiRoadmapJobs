# Review of BiserialAlgebras (pull request #9357 at f71ca02)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: the 38-line update introduces no mathematical defect, and the revised auxiliary descriptions accurately distinguish their hypotheses from the constructions still required. One small correction remains, with no findings or format notes; the build and dependency checks pass. The earlier source-access and unsourced-deduction observations remain for human review.

## C01 — The supplier table still names two declarations absent from the pinned library

A reader still cannot resolve the implementations named in `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/README.md`, line 725: “The area-sequence bijection of §1.1 is realised by `TauCeti.DyckArea.equivDyckWord`.” Neither that declaration nor `TauCeti.DyckArea.card_eq_catalan` occurs in Tau Ceti at the unchanged pin `f98bd9c`. Section 1.2, line 75, now correctly consumes MacdonaldParkingFunctions §1.1, whose statement on main supplies the required bijection, so no mathematical prerequisite is missing.

In that table row, say “MacdonaldParkingFunctions §1.1 supplies the area-sequence bijection; Mathlib `DyckWord.card_dyckWord_semilength_eq_catalan` supplies the count.” The pull request description's sentence about its realisation in `TauCeti.DyckArea` should use the same wording.

## Previous findings

- R01 (carried from the earlier review) — repaired: §4.3, line 296, still cites QuiverRepresentations §§1.1 and 3.2 for the module equivalence and admissible presentations.
- C01 — partly repaired: §1.2 and the module docstring now cite MacdonaldParkingFunctions §1.1; the supplier table retains the unavailable declaration names. Repeated as C01 above.
- C02 — repaired: the three docstrings identify auxiliary steps; §7.3 explicitly retains leaf removal and says `incidenceGram_det_tree` assumes the resulting minor identities.
- N01 — repaired: the reference now gives JPAA 225 (2021), no. 3, 106520 and explicitly retains arXiv v2 numbering; the publisher's indexed metadata confirms the publication.
- N02 — repaired: all five marked subscript expressions now appear inside code spans.
- Earlier fingerprint correction — repaired: all 72 transitions remain classified, with eight strengthened and 64 editorial; the updated §1.2 fingerprint is classified as strengthened.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.2 bijection; revised supplier and module-docstring references | (1); (2,2,1); (3,2,1) | Areas: empty; (0,0); (0,1). Words: empty; UDUD; UUDD. Counts: 1=C₀; 2=C₂. | Supplier convention agrees | C01 concerns implementation names only |
| §1.4 successor and projective-length inequality, lines 118 and 126 | k(1→2→3), c=(3,2,1) | σ(1)=2; JP₁/J²P₁=S₂; c₂=2=c₁−1; τM(1,2)=M(2,2), both length 2. | Formatting preserves the statement | none |
| §1.4 dual radical block, line 149 | R=𝔽₂[ε]/(ε²), S=R/(ε) | B=𝔽₂; Hom(B,𝔽₂)=𝔽₂; Ext¹(S,S)=𝔽₂: both dimensions 1 and cardinalities 2. | Dual and endpoint conventions agree | none |
| §1.5 composition factors, line 161 | k(1→2→3), M(1,3) | Radical layers S₁,S₂,S₃; successor iterates 1,2,3. | Same factors in the same order | none |
| §4.9 intersection notation, line 397 | Kronecker tube, r=s=1 | End(X₁)=k; rad(X₁,X₁)=0; intersection=0; O(1,1)=0. | Unchanged identity on the instance | none |
| §4.9 auxiliary polynomial estimate | f=X, t=(2,1,1,2), n=3; n=0,t₀=0 | Step exponents (0,1,1); p=(1,X,X), product=X², target divisor=X². Empty product: 1 divides 1. | Docstring matches the actual implication | none |
| §7.3 auxiliary kernel comparison | N=(1,1), weight 2; x=(1,−1),(1,0) | Nx=0,1; Cx=(0,0),(2,2). Dropping positivity: N=(1), weight 0 gives C·1=0 but N·1=1. | Both directions; positivity matters | none |
| §7.3 auxiliary determinant calculation and leaf-removal prerequisite | Two-edge path, endpoint weight 3; empty edge set | N rows (1,0),(1,1),(0,1); absolute minors all 1; C=[[4,1],[1,2]], det=7=3·2+1. Empty determinant=1=0+1. | Revised attribution is exact | none |

Untouched statements and their adversarial rows stand as in the previous review of `ad099e2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | MacdonaldParkingFunctions §1.1 | yes | yes | Main, lines 133–141: area sequence, U/D convention and reconstruction bijection. |
| 1.4 | ArtinAlgebras §§0.3, 0.6, 3.1, 3.3 | yes | yes | Decomposition uniqueness, radical ideal, Ext¹ and almost-split uniqueness; categorical generality covers the use. |
| 1.4 | ArtinAlgebras §§4.1–4.3 | yes | yes | Used for the Artin-algebra identification with translates, not existence over arbitrary Artinian rings. |
| 1.4 | ArtinAlgebras §§5.1–5.3 | yes | yes | Residue actions, valuations and translation quivers; the ring-level finiteness is proved here. |
| 1.5 | ArtinAlgebras §7.2 | yes | yes | Semiprimary global dimension formula. |
| 4.9 | ArtinAlgebras §§0.6 and 5.1–5.3 | yes | yes | Ambient categorical radical powers, irreducible spaces and valuation convention. |
| 7.3 | QuiverRepresentations §3.3 | yes | yes | Cartan multiplicities and row/column convention; the incidence Gram matrix is symmetric. |

- Sources: compared six changed passages with three cached texts: MRS20 Proposition 2.8, pp. 6–7; EG71 Criterion 4.2, p. 397; Kl24 Proposition 4.7 and proof, pp. 12–13. MRS20's publication details agree with the [publisher's indexed metadata](https://www.sciencedirect.com/science/article/abs/pii/S0022404920302218).
- Pinned library: opened Mathlib `Combinatorics/Enumerative/DyckWord.lean:545`; searched the full pinned Tau Ceti tree for both DyckArea names, with no declaration found. `TreeOverlap.componentCoordinates` is this roadmap's own declaration, `Suggested.lean:470`.
- Elaboration: targeted build and direct `lake env lean` both pass, with 21 `sorry` warnings only; all 51 named declarations also elaborate under `#check @name`. The four declarations whose documentation changed retain their intended binders; no signature or proof changed. Earlier one-tactic probes stand.
- Automatic checks: `depcheck: 164 roadmaps, 1137 edges, 0 problem(s)`; `sections: 0 finding(s) against 83b55e7459fb (CYCLE, UNRESOLVED and HELD block)`. The worker's targeted build and supplier-gap check did not fail; the sole failed scan is addressed below.
- Fingerprints: 72 classified transitions, eight strengthened and 64 editorial, zero record errors; this update changes only §1.2's recorded destination fingerprint. The new wording changes no mathematical requirement or layer order.
- Pull request and scope: title and description match the update except the implementation attribution in C01; no change outside the authorised folder and fingerprint record. The family retains `core = true`. No section, target or source was added in this re-review.
- Filed text: none found.

Overlap check: read QuiverRepresentations, ArtinAlgebras, SpeciesAndHereditaryArtinianRings and MacdonaldParkingFunctions on main; QuiverRepresentations owns the Cartan convention, ArtinAlgebras the categorical radical and valuation interfaces, MacdonaldParkingFunctions the area adapter. No ownership moves in this update; the open-roadmap search found no new competing owner. The reported pin-update pull request #10191 merges cleanly, so it introduces no ordering correction.

Source independence: changed passages only; six passages compared with three sources (MRS20, EG71, Kl24), no copied expression found. BR87 has the largest share, six of 86 source-citation groups before the bibliography; its text remains unavailable. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: §1.2 counts Nakayama algebras as Marczinzik–Rubey–Stump (2020) do; §1.4 extends the simple-orbit criterion of Auslander–Reiten–Smalø as used by Klapproth (2024); §7.3 restates the brick-finiteness criterion for Brauer graph algebras of Schroll–Treffinger–Valdivieso (2021). Rests on the README's references and the four texts read.

Scope: mainstream mathematics — Eisenbud–Griffith, J. Algebra 17 (1971), from the paper's running head; Klapproth, J. Pure Appl. Algebra 228 (2024) and Schroll–Treffinger–Valdivieso, Math. Z. 299 (2021), as the README gives them; Marczinzik–Rubey–Stump, arXiv 2020, J. Pure Appl. Algebra 225 (2021) by a later paper's citation only.

## Filed text

Filed text: none found.

## Not verifiable

- BR87, pp. 162–173: the preceding review could not retrieve the Bielefeld deposit; no fresh source claim is made by this update, and its text and contents were not rechecked.
- Earlier limitations remain for untouched citations: CB25 §2.5, pp. 66–67 (author-host access unresolved); Kr91 pp. 187–193 and CB89M pp. 259–263 (paywalled); Auslander–Reiten–Smalø IV.2.10 and IV.2.6(c) (read only through Kl24).

Automatic checks set aside as false positives: the process-residue scan flags README line 246; this is the preserved old Layer 4 heading anchor immediately before its renamed heading, as required for existing links.

## Source issues

- none

## For the human reviewers

- Licence: Kr91 links a Paderborn University Library record and PDF, and BR87 a Bielefeld deposit and German National Library scan; the previous review could not classify these hosts. Those references are unchanged.
- Sources: own deductions lack exact locators: separate τ/τ⁻¹ criteria and ring meshes (§1.4), elementary comparison (§§1.4–1.5), infinite radical (§4.9), socle-quotient transfer (§6.3), and Cartan comparison/nonsingularity (§7.3). The earlier review tested instances; this update changes no result.
