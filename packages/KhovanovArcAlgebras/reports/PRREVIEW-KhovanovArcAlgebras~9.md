# Review of KhovanovArcAlgebras (pull request #3776 at 59e09e5)

**Verdict:** accepted

**Summary.** Accepted: the six small corrections of the previous review are all repaired, the repairs introduce no new problem, and the title and description agree with this head. Two format notes of the previous review are carried over unchanged; there are no findings and no small corrections. Nothing is left for a human to decide beyond the final approval.

## N01 — Loday is cited without a section or theorem number

§6.2 (line 824) and §6.5 (line 928) cite Loday's *Cyclic homology* for the relative normalized complex over a separable subalgebra and for Morita invariance by topic only, and the References say so. A section or theorem number would let a reader find the two statements.

## N02 — The overview's sentence on infinite global dimension omits the field

Line 24, "For `n > 0`, `Hⁿ` itself has infinite global dimension", is stated in §2.5 over a field (and in the source over `ℤ`); the overview sentence could say "over a field".

## Previous findings

The previous review had no findings (R); its small corrections and format notes are accounted for here.

- C01 — repaired: `circleCount_comm` is no longer in `Suggested.lean`; the module docstring no longer lists symmetry; the README bullet of §1.1 keeps `c(a,b) = c(b,a)` in prose.
- C02 — repaired: §7.5, its *Needs:* line, the "Owned elsewhere" paragraph and the supplier table cite EquivariantGlNLinkHomology §1.5 for `Mat(b)` and its complexes; GlNLinkHomologyFunctoriality is cited for §§7.1–7.2 only.
- C03 — repaired: the overview sentence ends "Morita invariant under change of generating webs." with no attribution; §7.2 keeps the attributions over `ℂ`.
- C04 — repaired: the description now reads "a finite-dimensional nonpositively graded algebra over a field, of finite global dimension and with separable degree-zero part".
- C05 — repaired: "its vertices are the circles of every stage of the sequence, each saddle joins the circles it consumes to the circles it produces, and each circle a saddle leaves untouched is joined to its copy at the next stage".
- C06 — repaired: §2.5 says "the source takes the degree-zero part to be a finite product of copies of `ℤ`, and its argument is the same over `k`"; §2.5 and §5.5 mark Propositions 33 and 20–24 as over `ℤ`.
- N01 — not repaired: written again above as N01.
- N02 — not repaired: written again above as N02.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §2.2 cobordism graph and genus (reworded) | split then merge; one untouched circle; one merge; one split | 4 vertices, 4 edges, one component, p=q=1, s=2, g=1; untouched: p=q=1, s=0, g=0, value identity; merge: (2+1−2−1)/2=0; split: 0 | ✓ |
| §2.2 "same grouping, same genera" corollary | merge-then-split against the identity on two circles | first: one component, p=q=2, s=2, g=(2+2−4)/2=0, value Δ∘m; second: two components, g=0, value identity; groupings differ, so no claim | ✓ |
| §2.5 graded projectives (citation reworded) | Khovanov 2002, Proposition 2 and Lemma 1 | source: `R₀ ≅ ℤ^j`, modules `R1_i{m}`; README: `k^j`, `P_a{s}`; base ring difference now stated | ✓ |
| §2.5 infinite global dimension (citation reworded) | Khovanov 2002, Proposition 33; n = 0 | source: `Hⁿ` over `ℤ`, n > 0; n=0 excluded on both sides (`H⁰` is the base ring) | ✓ |
| §5.5 Grothendieck groups (sampled; citation reworded) | Khovanov 2002, Propositions 20–24 | Prop. 20 over `ℤ`, proved by base change to `ℚ`; Props 22–24 split Grothendieck group and bracket; README over a field, says so | ✓ |
| §7.5 `Mat(∂_{m,n})` (supplier changed) | EquivariantGlNLinkHomology §1.5 at its head; GlNLinkHomologyFunctoriality §1.1 at its head | §1.5 constructs `Mat(b)`, shifts, insertion, bounded complexes; §1.1 of the other says "as constructed in EquivariantGlNLinkHomology §1.5" | ✓ |
| `Suggested.lean` after the removal | whole file | 11 declarations with `sorry` (6 circle-count, 5 Hochschild), 2 definitions; no statement changed | ✓ |

The rows for the untouched statements stand as in the previous review, of `edc333d`.

- Source locators checked against the text: 4 (Khovanov 2002: Lemma 1 and Proposition 2, khovanov-tangles lines 627–633; Proposition 20, line 1490; Propositions 22–24, lines 1554–1576; Proposition 33, line 2433).
- Cross-roadmap citations resolved at the open heads: EquivariantGlNLinkHomology §§1.5, 2.3, 3.2; GlNLinkHomologyFunctoriality §§1.1, 7.1, 7.2.
- Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed, the targeted build included. Elaboration of `Suggested.lean`: eleven `sorry` warnings and nothing else. No change outside the folder.
- Pull request text: title (adds the roadmap) and description read against the head; the supplier sentence (EquivariantGlNLinkHomology for complexes over the disk categories, GlNLinkHomologyFunctoriality for the gl(2) to Bar-Natan comparison) and the Keller sentence agree with §7.5 and §6.5; no sentence contradicted, no change left unstated.
- Overlap check: read EquivariantKhovanovHomology, GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology, AnnularKhovanovHomology, TensorProductAlgebrasAndKnotHomology, Foams, KhovanovHomology, TemperleyLieb (the third list is empty); owners as in the previous review, with `Mat(b)` now cited directly from its owner EquivariantGlNLinkHomology §1.5; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (Khovanov 2002, Lemma 1, Propositions 20 and 33), none shared; largest share Brundan–Stroppel I, 26 of about 60 locators, as in the previous review; no layer added, removed or reordered, so the contents were not compared again (previous result: independent). Loday's text was not read.

Research link: Layers 2–5 are Khovanov's arc algebras, centre and tangle invariant (Khovanov 2002, 2004) and the Brundan–Stroppel covers with their Koszulity (2010, 2011); Layer 6 applies Keller (1998) and feeds Rozansky's `S¹ × S²` homology in AnnularKhovanovHomology; Layer 7 follows Mackaay (2014) and Mackaay–Pan–Tubbenhauer (2014). Rests on the README and the texts read.

## Not verifiable

- J.-L. Loday, *Cyclic homology* (§§6.2, 6.5): no legal open copy, and no section number is given; not read.
- K. Igusa, *Notes on the no loops conjecture*, Corollary 5.7 (§6.5): paywalled; only Keller's citation of it at §2.5 was read.
- Ágoston–Dlab–Lukács, Theorem 1 (§4.3): paywalled; only its use in Brundan–Stroppel II, proof of Theorem 5.6, was read.

## Source issues

- **Gap** in khovanov-tangles at Proposition 8, printed page 689: the source says the indecomposability of the flat-tangle bimodules is left to the reader; it should give the argument (degree-zero bimodule endomorphisms are scalars); affects the proof.

## For the human reviewers

- none
