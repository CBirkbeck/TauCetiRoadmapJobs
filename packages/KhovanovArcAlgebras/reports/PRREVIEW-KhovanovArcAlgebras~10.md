# Review of KhovanovArcAlgebras (pull request #3776 at 83291e3)

**Verdict:** accepted

**Summary.** Accepted: the only change since the previous review is the line `core = true` in `metadata.toml`, which is right for a roadmap in representation theory and topology, and no statement changed. There are no findings; one small correction (the description still calls a supplier that is now on main an open pull request) and two format notes carried over, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The description calls EquivariantGlNLinkHomology an open pull request, but it is on main

The description's supplier sentence reads "EquivariantGlNLinkHomology (open PR 3924: complexes over the disk categories and gl(N) tangle complexes)". That pull request merged on 2026-12-13 and the roadmap is on main, with the cited §§1.5, 2.3 and 3.2 under those numbers; the description's own task list already ticks it. A reader is told to wait for a supplier that has arrived. The sentence would be right as "EquivariantGlNLinkHomology (complexes over the disk categories and gl(N) tangle complexes)", leaving only EquivariantKhovanovHomology and GlNLinkHomologyFunctoriality marked as open.

## N01 — Loday is cited without a section or theorem number

§6.2 (line 824) and §6.5 (line 928) cite Loday's *Cyclic homology* for the relative normalized complex over a separable subalgebra and for Morita invariance by topic only, and the References say so. A section or theorem number would let a reader find the two statements.

## N02 — The overview's sentence on infinite global dimension omits the field

Line 24, "For `n > 0`, `Hⁿ` itself has infinite global dimension", is stated in §2.5 over a field (and in the source over `ℤ`); the overview sentence could say "over a field".

## Previous findings

The previous review had no findings (R) and no small corrections; its two format notes are accounted for here.

- N01 — not repaired: the README is unchanged; written again above as N01.
- N02 — not repaired: the README is unchanged; written again above as N02.

## Verified sound

The change touches no statement; the row is for the statements of §§1.1–1.2 that `Suggested.lean` carries.

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §§1.1–1.2 circle count: `c(a,a) = n`, `c ≤ n` with equality iff `a = b`, triangle inequality, parity rule | n = 0; n = 1; n = 2 with a = {01, 23}, b = {03, 12} | n=0: 0=0. n=1: c=1. n=2: c(a,a)=c(b,b)=2, c(a,b)=1<2; (a,b,a): 1+1 ≤ 2+2, 2 ≡ 4; (a,a,b): 2+1 = 2+1, 3 ≡ 3 (mod 2) | ✓ |

The rows for the untouched statements stand as in the previous review, of `59e09e5`.

- Change since `59e09e5`: one line, `core = true` after `topic = "math.RT"` in `TauCetiRoadmap/KhovanovArcAlgebras/metadata.toml`; the roadmap builds algebra and low-dimensional topology (arc algebras, cellular and quasi-hereditary algebras, Hochschild homology, tangle invariants), so the key is right. No change outside the folder.
- Cross-roadmap citations resolved again, 17 section ids: EquivariantKhovanovHomology §§1.1–1.4, 2.1, 3.1 and GlNLinkHomologyFunctoriality §§7.1, 7.2 at their open heads (`3948207`, `06b9950`); EquivariantGlNLinkHomology §§1.5, 2.3, 3.2, StratifiedAlgebras Layer 2, Foams §§4.1, 7.2 and KhovanovHomology §3.7 on main.
- Dependency check: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at this head: eleven `sorry` warnings and nothing else; the targeted build passed in the worker's run.
- Section check: unavailable in this checkout when run from here; the worker's run reported 13 unresolved citations, each checked by hand (below).
- Venues verified for the scope line, 5: arXiv journal-reference fields of math/0103190, 0806.1532, 0806.3472; Crossref records 10.1016/j.jalgebra.2014.02.036 and 10.1016/s0022-4049(96)00085-0.
- Pull request text: title (adds the roadmap) and description read against the head; one sentence out of date (C01); the summary block, the Keller sentence and the remaining supplier clauses agree with the head.
- Overlap check: read EquivariantKhovanovHomology, GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, EquivariantGlNLinkHomology, KnottedSurfaceMovies, KhovanovHomology (the third list is empty); owners as in the previous review (`Mat(b)` and gl(N) tangle complexes: EquivariantGlNLinkHomology §§1.5, 2.3; `A_{h,t}` and circle tensors: EquivariantKhovanovHomology); nothing else shared.

Source independence: changed passages only; the change adds no prose, so 0 passages compared; largest share Brundan–Stroppel I, 26 of about 60 locators, as in the previous review; no layer added, removed or reordered, so the contents were not compared again (previous result: independent). Loday's text was not read.

Research link: Layers 2–5 are Khovanov's arc algebras, centre and tangle invariant (Khovanov 2002, 2004) and the Brundan–Stroppel covers with their Koszulity (2010, 2011); Layer 6 applies Keller (1998) and feeds Rozansky's `S¹ × S²` homology in AnnularKhovanovHomology; Layer 7 follows Mackaay (2014) and Mackaay–Pan–Tubbenhauer (2014). Rests on the README and the texts read.

Scope: mainstream mathematics — Khovanov, Algebr. Geom. Topol. 2 (2002); Brundan–Stroppel, Mosc. Math. J. 11 (2011) and Transform. Groups 15 (2010); Keller, J. Pure Appl. Algebra 123 (1998); Mackaay, J. Algebra 409 (2014). Venues verified from arXiv journal references and Crossref; no cited author matches the pull request's author; lowest rung is Tau Ceti's planar matchings.

## Not verifiable

- J.-L. Loday, *Cyclic homology* (§§6.2, 6.5): no legal open copy, and no section number is given; not read.
- K. Igusa, *Notes on the no loops conjecture*, Corollary 5.7 (§6.5): paywalled; only Keller's citation of it at §2.5 was read.
- Ágoston–Dlab–Lukács, Theorem 1 (§4.3): paywalled; only its use in Brundan–Stroppel II, proof of Theorem 5.6, was read.
- The venues of Khovanov 2004, Khovanov 2006 and Mackaay–Pan–Tubbenhauer 2014 were not verified this round; they are as the README's References give them.

Automatic checks set aside as false positives: the check that every cited section of another roadmap exists reported thirteen citations (of EquivariantKhovanovHomology, GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology and StratifiedAlgebras) as naming no roadmap, because the branch's tree predates or lacks those folders; each cited section exists under its number, on main for the last two and at the open heads of the first two, which the description names as suppliers that merge first.

## Source issues

- **Gap** in khovanov-tangles at Proposition 8, printed page 689: the source says the indecomposability of the flat-tangle bimodules is left to the reader; it should give the argument (degree-zero bimodule endomorphisms are scalars); affects the proof.

## For the human reviewers

- none
