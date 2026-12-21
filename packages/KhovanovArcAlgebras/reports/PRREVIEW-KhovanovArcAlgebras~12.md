# Review of KhovanovArcAlgebras (pull request #3776 at 9ad59f9)

**Verdict:** accepted

**Summary.** Accepted: since the previous review the README changed only in the line breaks of three `*Needs:*` lines (§§2.2, 7.3, 7.5), whose citations are word for word what they were and still resolve, and the description's out-of-date supplier sentence is repaired. There are no findings and no small corrections; two format notes are carried over, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — Loday is cited without a section or theorem number

§6.2 (line 824) and §6.5 (line 928) cite Loday's *Cyclic homology* for the relative normalized complex over a separable subalgebra and for Morita invariance by topic only, and the References say so. A section or theorem number would let a reader find the two statements.

## N02 — The overview's sentence on infinite global dimension omits the field

Line 24, "For `n > 0`, `Hⁿ` itself has infinite global dimension", is stated in §2.5 over a field (and in the source over `ℤ`); the overview sentence could say "over a field".

## Previous findings

The previous review had no findings (R); its small correction and two format notes are accounted for here.

- C01 — repaired: the description now reads "EquivariantGlNLinkHomology (complexes over the disk categories and gl(N) tangle complexes)", and only EquivariantKhovanovHomology and GlNLinkHomologyFunctoriality are called open.
- N01 — not repaired: lines 824 and 928 are unchanged; written again above as N01.
- N02 — not repaired: line 24 is unchanged; written again above as N02.

## Verified sound

The change alters no statement; the row is for the statement of §2.2 whose `*Needs:*` line was re-wrapped, with the Check of §2.1 it uses.

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §2.2 normal form, split then merge of the same circles (`p = q = 1`, `s = 2`); handle element of §2.1 | `R[ε]`; `A_{h,t}` with `X² = hX + t` (EquivariantKhovanovHomology §1.1) | `g = (2+2−1−1)/2 = 1`. `R[ε]`: `1 ↦ 2X`, `X ↦ X² = 0`. `A_{h,t}`: `m(Δ(1)) = 2X − h`; `m(Δ(X)) = X² + t = hX + 2t = X·(2X − h)`; `(ε⊗id)Δ(1) = 1`; Gram `[[0,1],[1,h]]`, det `−1` | ✓ |

The rows for the untouched statements stand as in the previous review, of `83291e3`.

- Change since `83291e3`: 10 lines of `TauCetiRoadmap/KhovanovArcAlgebras/README.md`, all on the `*Needs:*` lines of §2.2 (line 304), §7.3 (line 1118) and §7.5 (line 1188); the two commits changed the citation form and changed it back, so the net change is line breaks only. Each line names the other roadmap in full with `§` or `§§`. No file outside the folder differs from main.
- Cross-roadmap citations resolved again, 19 section ids: EquivariantKhovanovHomology §§1.1–1.4, 2.1, 3.1 and Conventions 5 at its open head `3948207`; GlNLinkHomologyFunctoriality §§7.1, 7.2 at its open head `06b9950`; EquivariantGlNLinkHomology §§1.5, 2.3, 3.2, Foams §§1.1, 1.2, 1.4, 2.9–2.11, 4.1, 7.2 and KhovanovHomology §3.7 on main.
- Dependency check: `depcheck: 54 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check, run at this head: 8 UNRESOLVED lines, no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; the eight are set aside below.
- Elaboration of `Suggested.lean` at this head: eleven `sorry` warnings and nothing else; no `set_option`; the file is unchanged since `83291e3`.
- Fingerprints: no unit of the folder changes fingerprint (the roadmap is new to main).
- Pull request text: title (adds the roadmap) and description read against the head; the sentence on the `*Needs:*` lines of §§2.1, 2.2, 7.3, 7.4 and 7.5 agrees with lines 270, 304, 1118, 1145 and 1188; the task list marks the two open suppliers and ticks the two on main. Nothing out of date.
- Overlap check: read EquivariantKhovanovHomology, GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, EquivariantGlNLinkHomology, KnottedSurfaceMovies, KhovanovHomology (the third list is empty); owners as in the previous review (`Mat(b)` and gl(N) tangle complexes: EquivariantGlNLinkHomology §§1.5, 2.3; `A_{h,t}` and circle tensors: EquivariantKhovanovHomology); nothing else shared.

Source independence: changed passages only; the change adds no prose, so 0 passages compared; largest share Brundan–Stroppel I, 26 of about 60 locators, as in the previous review; no layer added, removed or reordered, so the contents were not compared again (previous result: independent). Loday's text was not read.

Research link: Layers 2–5 are Khovanov's arc algebras, centre and tangle invariant (Khovanov 2002, 2004) and the Brundan–Stroppel covers with their Koszulity (2010, 2011); Layer 6 applies Keller (1998) and feeds Rozansky's `S¹ × S²` homology in AnnularKhovanovHomology; Layer 7 follows Mackaay (2014) and Mackaay–Pan–Tubbenhauer (2014). Rests on the README and the texts read.

Scope: mainstream mathematics — Khovanov, Algebr. Geom. Topol. 2 (2002); Brundan–Stroppel, Mosc. Math. J. 11 (2011) and Transform. Groups 15 (2010); Keller, J. Pure Appl. Algebra 123 (1998); Mackaay, J. Algebra 409 (2014). Venues verified from arXiv journal references and Crossref; no cited author matches the pull request's author; lowest rung is Tau Ceti's planar matchings.

## Not verifiable

- J.-L. Loday, *Cyclic homology* (§§6.2, 6.5): no legal open copy, and no section number is given; not read.
- K. Igusa, *Notes on the no loops conjecture*, Corollary 5.7 (§6.5): paywalled; only Keller's citation of it at §2.5 was read.
- Ágoston–Dlab–Lukács, Theorem 1 (§4.3): paywalled; only its use in Brundan–Stroppel II, proof of Theorem 5.6, was read.
- The venues of Khovanov 2004, Khovanov 2006 and Mackaay–Pan–Tubbenhauer 2014 were not verified this round; they are as the README's References give them.

Automatic checks set aside as false positives: the check that every cited section of another roadmap exists reported eight citations (of EquivariantKhovanovHomology §§1.1, 1.3, 1.4, 2.1, 3.1 and GlNLinkHomologyFunctoriality §§7.1, 7.2) as naming no roadmap, because those two roadmaps are not on main yet; each cited section exists under its number at the head of the open pull request that adds it, both are earlier in the merge order, and the description names them as suppliers that merge first.

## Source issues

- **Gap** in khovanov-tangles at Proposition 8, printed page 689: the source says the indecomposability of the flat-tangle bimodules is left to the reader; it should give the argument (degree-zero bimodule endomorphisms are scalars); affects the proof.

## For the human reviewers

- none
