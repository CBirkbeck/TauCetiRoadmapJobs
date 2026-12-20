# Review of ContinuousRankLatticesAndFiltrationsPartIII (pull request #7443 at 941929c)
**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review: the folder is unchanged since the previous review of the same head, and the round read the pull request's title and description against it; every sentence of both agrees with the head, and the one earlier small correction (a list of results announced and missing) is repaired. Two points remain for the human reviewers: the unrefereed source that carries Layers 1 and 5–7, and the licence of the Lean development the statements follow.

## Previous findings

- The previous report had no finding (no R-numbered remark).
- C01 (small correction) — repaired: the sentence "For these the roadmap proves the following:" is now followed by four bullets (metric lattices, completeness, closed sublattices and extension, outer parts) that state the README overview's headline statements with the same hypotheses.

## Verified sound

The description against the head, sentence by sentence: the summary block's four claims (isotone valuations give a pseudometric with the sorting inequality; positive valuations are, among modular functions, those giving a metric, and force modularity; real-valued lattices are the metric lattices with complete metric; closed sublattices, unique extension, the bound c·λ(U)) are 2.2(b),(e), 3.1, 3.2, 4.1, 5.3, 6.2, 7.2 of the README; the four names in code font are declared in `Suggested.lean`; the motivation (square-integrable filtrations, exponent 2, no greatest element; ContinuousRankLatticesAndFiltrationsPartII as consumer) is the README's `## Downstream consumers` and `## Scope and ownership`; the approach (every exponent p > 0, `SeparationQuotient`, uniformly continuous extension, Besicovitch) is 1.1, 3.3, 6.2 and 7.2 with the supplier contracts; the four prose bullets carry the hypotheses of the overview (val′(⊤) ≤ val(⊤) in the extension; (M), (S) with c ≥ 0 and ℓ_k → 0 in the bound); the folder holds the three files named; nothing changes outside it; the one supplier that is still an open pull request, ContinuousRankLatticesAndFiltrations, is the one the description lists, and VonNeumannAlgebras, named in the README as a related roadmap, is on main. The title says the pull request adds the roadmap, which it does (896 lines added, none removed, the folder absent from main).

Adversarial table (the diff changes no statement; rows for two statements the description states):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Sorting inequality of exponent 1 for rd (description, first bullet; README 2.2(e)) | ℝ with val = id at a=0, a′=2, b=1, b′=1; lines of K² with val = dim at a=ℓ₁, a′=ℓ₂, b=ℓ₃, b′=ℓ₁ | ℝ: rd(0,1)+rd(2,1)=2 against rd(0,1)+rd(2,1)=2, equality; K²: 0+0 against 2+2=4 | holds, sharp on ℝ | none |
| Unique extension (description, third bullet; README 6.2) | L=S={0<1}, val=id; L′={0<1<2}, val′=id, g the inclusion; then L′={0<1} | first: val′(⊤)=2 > 1=val(⊤), the only candidate f=g has f(⊤)=1≠2, no extension; second: 1 ≤ 1, f=id the only one | the hypothesis val′(⊤) ≤ val(⊤), which the description states, is needed | none |

The rows of the other statements stand as in the previous review, of `941929c`.

- Automatic checks at this head: all passed. Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `TauCetiRoadmap/ContinuousRankLatticesAndFiltrationsPartIII/Suggested.lean`: 12 `sorry` warnings and nothing else.
- No file changes outside the folder; no fingerprint of an existing unit changes (the roadmap is new).
- README passages opened for the comparison with the description: the overview, the Conventions, 1.1, 6.2, 7.1, 7.2, `## Downstream consumers`, `## Scope and ownership`, `## Exact supplier contracts`; `Suggested.lean` in full; `metadata.toml` (`math.RA`, `core = true`).
- Cross-roadmap citations: none found nowhere; no open pull request drops an id this README cites, and none changes this roadmap.

Overlap check: read ContinuousRankLatticesAndFiltrations, ContinuousRankLatticesAndFiltrationsPartII, VonNeumannAlgebras (as in the previous review; the folder is unchanged and no new overlap is listed); the maps with val′∘f = val and f(⊤) = ⊤ are used in the first two and the class and its facts are owned here; modularity of projection lattices stays with VonNeumannAlgebras; nothing else shared.

Source independence: changed passages only — the folder has no changed passage, so no new comparison; the previous review's result stands (9 passages compared with 2 sources, none shared; largest share LSABC26, 22 of 29 locators; contents compared with LSABC26: independent).

Research link: Layers 2–4 are Birkhoff's metric lattices and von Neumann's continuous geometries (Loc10, Definition 3 and Lemma 4, crediting Birkhoff's Lattice Theory); Layers 1 and 5–7 are the lattice lemmas the Lean development LSABC26 (Sernau, after Alpöge et al., 2026) uses for filtrations and subbundles. Rests on the README's sources.

Scope: in scope by a maintainers' decision — a maintainer's decision that this pull request is in scope meets the test of published mathematics, which fails on its own: Layers 1 and 5–7 are located only in LSABC26 (GitHub lsernau/abc-lean, commit 6b1a33c, unrefereed). Field: lattice theory. Loc10 is arXiv 1005.5155v1, no journal. Sernau, Alpöge et al., Lochmann: none is the author of the pull request.

## Not verifiable

- The description's sentence on how many review rounds preceded the port: it concerns the process and not the change, and nothing in the repository shows it.
- Ownership against ContinuousRankLatticesAndFiltrationsPartIV: a design on the board without a README.

## Source issues

- none

## For the human reviewers

- Scope: 1.1, 1.2, 5.3, 6.2, 7.1 and 7.2 are located only in LSABC26, an unrefereed Lean repository; the uniqueness in 6.2, the general rate in 7.2 and sections 3.3 and 4.1 are the roadmap's own formulations.
- Licence: the Lean statements follow lsernau/abc-lean, src/Lib/ValuedLattice (Basic.lean, Closure.lean, OuterMeasure.lean), with other names and binders; its NOTICE says Apache 2.0, its README "Copyright 2026 Anthropic PBC".
