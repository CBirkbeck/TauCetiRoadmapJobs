# Review of KhovanovArcAlgebras (pull request #3776 at 1d34a38)

**Verdict:** accepted

**Summary.** Accepted: the added field hypothesis agrees with §2.5 and Brundan–Stroppel I, Remark 3.5, and repairs the previous overview note. There are no findings or small corrections; one unchanged format note remains, without blocking acceptance. Nothing further requires a human decision beyond final approval.

## N01 — Loday is cited without a section or theorem number

In `TauCetiRoadmap/KhovanovArcAlgebras/README.md`, §6.2 (line 824) and §6.5 (line 928) cite Loday's *Cyclic homology* for relative normalized complexes and Morita invariance by topic only. A section or theorem number would let a reader find the statements.

## Previous findings

The previous report had no findings (R).

- N01 — not repaired: §§6.2 and 6.5 still cite Loday by topic; retained above as a format note.
- N02 — repaired: the overview, lines 24–25, now says “For `n > 0`, `Hⁿ` over a field itself has infinite global dimension,” agreeing with the field hypothesis in §2.5.

## Verified sound

| Statement | Instances | Values computed | Claimed value / result | Change |
| --- | --- | --- | --- | --- |
| Overview and §2.5: infinite global dimension | `n = 1`, `k = 𝔽₂, 𝔽₃`; `A = k[X]/(X²)` | Multiplication by `X` has matrix `[[0,0],[1,0]]`; kernel = image = `kX`. Tensoring the periodic resolution with `k` gives zero differentials. | `Tor_i^A(k,k) = k` for every `i ≥ 0`; global dimension `∞`, as claimed. | Field hypothesis correct in both characteristics. |
| Same assertion: boundary hypotheses | `n = 0`, field `k`; `n = 1`, zero coefficient ring | `H⁰(k) = k`: global dimension `0`. `H¹(0) = 0`: Tau Ceti global dimension `⊥`. | Both are excluded by `n > 0` and the field hypothesis. | No boundary counterexample remains. |

The rows for untouched statements stand as in the previous review, of `9ad59f9`.

- Sources: two supporting locators read, Khovanov, *A functor-valued invariant of tangles*, Proposition 33, printed p. 737, and Brundan–Stroppel I, Remark 3.5, p. 19 of arXiv:0806.1532v3; its ground-field convention is on p. 7. The integral proposition and the field remark are correctly distinguished in §2.5. No seeded-sample target changed.
- Library: three declarations opened at the pin in `TauCeti/RingTheory/GlobalDimension.lean`, lines 99, 104 and 198: `globalDimension`, `globalDimension_eq_bot_iff`, `globalDimension_eq_zero_of_isSemisimpleRing`.
- Automatic checks at this head: all passed, including the targeted build. No failures were set aside.
- Dependency check rerun: `depcheck: 59 roadmaps, 212 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Section check rerun: `sections: 0 finding(s) against bd002b44524b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; it resolves EquivariantKhovanovHomology at `3948207` and GlNLinkHomologyFunctoriality at `06b9950`.
- Elaboration rerun: `Suggested.lean` succeeds with eleven `sorry` warnings only; no Lean declaration or signature changed.
- PR title and description agree with the addition at this head; no removed target, supplier or section is left unstated. No changes outside the folder; no fingerprint classification required; `core = true` is present.

Overlap check: no ownership or supplier change; the previous scope comparison of EquivariantKhovanovHomology, GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, EquivariantGlNLinkHomology, KnottedSurfaceMovies and KhovanovHomology stands. Circle tensors belong to EquivariantKhovanovHomology; disk-category complexes to EquivariantGlNLinkHomology; arc-algebra homological dimension remains here. The field qualification creates no new object or target.

Source independence: changed passages only; one sentence compared with two sources, with no copied expression beyond standard mathematical terminology. Largest share remains Brundan–Stroppel I, 26 of about 60 locators, as recorded previously. No layer was added, removed or reordered; the previous independent-arrangement assessment stands.

Research link: Layers 2–5 are Khovanov's arc algebras, centre and tangle invariant (Khovanov 2002, 2004) and the Brundan–Stroppel covers with their Koszulity (2010, 2011); Layer 6 applies Keller (1998) and feeds Rozansky's `S¹ × S²` homology in AnnularKhovanovHomology; Layer 7 follows Mackaay (2014) and Mackaay–Pan–Tubbenhauer (2014). Rests on the README and the texts read.

Scope: mainstream mathematics — Khovanov, Algebr. Geom. Topol. 2 (2002); Brundan–Stroppel, Mosc. Math. J. 11 (2011) and Transform. Groups 15 (2010); Keller, J. Pure Appl. Algebra 123 (1998); Mackaay, J. Algebra 409 (2014). Venues verified from arXiv journal references and Crossref; no cited author matches the pull request's author; lowest rung is Tau Ceti's planar matchings.

## Not verifiable

- Unchanged limitations from the previous review stand: Loday's text was unavailable legally; Igusa, Corollary 5.7, and Ágoston–Dlab–Lukács, Theorem 1, were checked only through their cited uses; the previously unverified publication venues were not rechecked. None is needed for the changed sentence.

## Source issues

- none

## For the human reviewers

- none
