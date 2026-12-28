# Review of EllipticCohomology (pull request #4629 at 5ec944d)
**Verdict:** accepted

**Summary.** The folder is unchanged since the head the previous review accepted, and the pull request's title and description, read against this head for the first time, describe the folder's change correctly. There are no findings, one carried small correction and no format notes. The source-access and licence questions of the earlier rounds remain for the human reviewers.

## C01 — E5.6 cites the wrong layer of BordismFormalGroups for BP and the idempotent

The third *Needs:* paragraph of E5.6 (`TauCetiRoadmap/EllipticCohomology/README.md`, line 2004) names “BordismFormalGroups Layer 4's BP and idempotent machinery”. An implementer who opens Layer 4 for it finds comodules, Toda brackets and the Adams–Novikov spectral sequence, which use BP but do not construct it: the splitting of idempotents, the p-typicalization idempotent on MU_(p) and BP itself are BordismFormalGroups §3.1 (lines 1075–1118 of that README, the same on main), and the word “idempotent” does not occur in Layer 4 (lines 1244–1551). Writing `BordismFormalGroups §3.1's BP and idempotent machinery` makes the citation true; if the attaching systems of Layer 4 are also meant, name them as a separate item. The pull request rewrapped this paragraph, so the line is in its own change and the one-word repair can be made here.

## Previous findings

- C01 — not repaired: E5.6 still reads “BordismFormalGroups Layer 4's BP and idempotent machinery”; the machinery is §3.1. Carried above as a small correction; it does not block.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| E5.5, Witten genus logarithm at q=0 (cited by StringOrientation S5.5, whose citation changed from Layer 5 to E5.5) | x⁴ coefficient | x/(e^(x/2)−e^(−x/2)) = 1−x²/24+7x⁴/5760; log has 7/5760−1/1152 = 1/2880; ×4! = 1/120 = −B₄/4 = 2G₄(0), G₄(0)=1/240 | equal | none |
| E5.5, smoothed weight-4 Eisenstein moment | (p,c)=(2,3), (3,2) | (1−81)(1−8)/240 = 7/3 ∈ ℤ₂, q-coefficient −80; (1−16)(1−27)/240 = 13/8 ∈ ℤ₃, q-coefficient −15; unsmoothed −7/240, −13/120 not integral | Check true | none |
| E5.5, Hecke eigenvalue condition at k=4 | p=2, 3 | q-coefficient of T(2)G₄ = σ₃(2) = 9 = 1+2³; T(3): 28 = 1+3³; constants 9/240, 28/240 | equal | none |
| E5.6 BP/idempotent citation | headings and text of the supplier | §3.1: idempotent splitting, p-typicalization idempotent, BP; Layer 4: 0 occurrences of “idempotent”, no construction of BP | wrong layer | C01 |
| Description: “1 → 6, 2 → 8, 5 → 6” | section headings at head | Layer 1: 1.1–1.6 (6); Layer 2: 2.1–2.8 (8); Layer 5: 5.1–5.6 (6) | equal | none |
| Description: “Layers 3 and 6” unsectioned and long | characters, numbered headings | Layer 3: 9,216 characters, 0 numbered sections; Layer 6: 10,645, 0 | both above 8,000 | none |

The rows for untouched statements stand as in the previous review, of `a634f00`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.6 | BordismFormalGroups Layer 4 | yes | no for BP and the idempotent (§3.1 states them) | C01; no section changed in this round |

- Change since `a634f00`: 0 lines in the folder (`git diff` of the folder between the two heads is empty); no section, target, source or Lean declaration added, removed or altered.
- Title and description against the head, sentence by sentence for this folder: section counts 6, 8, 6 hold; the merge base already cites E2.6 and E5.1–E5.3 (added by the commit of 2026-12-17 the description names) and the head numbers E2.7–E2.8 and E5.4–E5.6 around them; E2.2's *Needs:* names E2.3 and E5.1's names E5.4's units spectrum; the coherent trace and ℤ[1/6] duality stand at the end of E1.4 with their own *Needs:* paragraph; no other new section needs a later section; StringOrientation cites E5.4, E5.5, E5.6 and E4.S, and its `Suggested.lean` docstring E4.S and E5.6. Tree-wide counts recomputed: 91 READMEs, 15 `Suggested.lean` files and the classification file. No sentence contradicted; no change of this folder left unstated.
- Record: 6 layers at the merge base, 6 at the head, none removed or retitled; 20 headings added, 0 removed; 0 Lean declarations removed. `core = true` present.
- Dependency check: `depcheck: 158 roadmaps, 1016 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every check passed, the targeted build and the supplier-gap check included. Elaboration with `lake env lean` of `TauCetiRoadmap/EllipticCohomology/Suggested.lean`: two `sorry` warnings (lines 52 and 63), nothing else.
- Library declarations and sources: none newly opened (no changed statement); supplier README opened: BordismFormalGroups, identical to main.
- Overlaps: no cited id dropped by an open pull request; #6810 also changes this folder and merges cleanly with this head; the colliding new supplier ids (AdicSpacesPartII R0.23, ReductiveGroups 3A.8, SchemeAndStackFoundations §§0.32–0.34) are cited nowhere in this folder.
- Filed text: none found.

Overlap check: read BordismFormalGroups, StringOrientation and GeneralAlgebraicKTheoryPartII; formal-group deformation and chromatic infrastructure belong to BordismFormalGroups, geometric String structures to StringOrientation, and K-theoretic applications to GeneralAlgebraicKTheoryPartII; nothing shared without a single owner.

Source independence: changed passages only; none changed since `a634f00`, so 0 passages compared with 0 sources in this round; largest share remains Carrick–Davies–van Nigtevecht, 32 of about 120 source mentions as recorded previously; arrangement unchanged, contents comparison not repeated.

Research link: Layer 1 is Deligne's computation of integral modular forms (Bauer 2008 §3; Goerss 2009 §1.3) with the Serre-type duality of Goerss §4.6; Layer 2 realizes Goerss–Hopkins–Miller; Layer 4 is the Carrick–Davies–van Nigtevecht Gap Theorem (2024); Layer 5 is the Ando–Hopkins–Rezk orientation. Rests on the README and the texts read.

Scope: mainstream mathematics — algebraic topology; Douglas–Francis–Henriques–Hill, Topological Modular Forms (AMS Surveys 201, 2014) and Bauer (Geometry & Topology Monographs 13, 2008) state the headline targets; Goerss and Carrick–Davies–van Nigtevecht read as arXiv texts; venues as the README and arXiv headers give them, publisher pages not opened; no author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made, because this head conflicts with main in other folders (PadicHodgeTheory and SchemeAndStackFoundations; this folder merges cleanly); the kinds given in `goals/fingerprint-changes/section-remaining-layers.toml`, and the description's counts of them, were not checked.
- DFHH Chapters 6–8 and 12 remain unavailable as a readable legal copy; their unchanged locators were not re-certified.
- The description's sentences about other roadmap folders were not checked here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- The References entry for Douglas–Francis–Henriques–Hill links an AMS volume with many chapter authors to a copy on one editor's university page; the sources service classes that host in no licence class (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
- The Ando–Hopkins–Rezk orientation of Layer 5 is cited to a 2010 preprint on an author's page; the refereed texts beside it are the AMS volume and Ando–Blumberg–Gepner–Hopkins–Rezk (`TauCetiRoadmap/EllipticCohomology/README.md`, References).
