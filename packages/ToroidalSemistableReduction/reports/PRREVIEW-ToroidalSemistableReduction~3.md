# Review of ToroidalSemistableReduction (pull request #4807 at a683525)

**Verdict:** accepted

**Summary.** Nothing needs changing before human approval. This is an incremental re-review of the eight lines changed since 4040771: the consumers line on Kollár–Nicaise–Xu now names the sections their paragraph 16 actually uses, Scope and ownership now says in so many words that the general combinatorial semistable reduction is stated by neither roadmap, and one Tau Ceti import follows the library's module move. Both small corrections of the previous review are repaired, the file elaborates, and there are no findings, no small corrections and no format notes; nothing is left for a human beyond the approval itself.

## Previous findings

The previous review had no findings (R-numbered remarks); its two small corrections are accounted for here.

- C01 — repaired: the consumers line now reads "Compactifications of moduli of higher-dimensional varieties (Kollár–Nicaise–Xu) use 5.4, 6.1 and 6.2", which matches their paragraph 16 (strict normal crossings log resolution, ramified base change with normalization, then Kempf–Knudsen–Mumford–Saint-Donat IV §3).
- C02 — repaired: Scope and ownership now says "the general statement (Abramovich–Karu, Conjecture 8.4; Adiprasito–Liu–Temkin, Theorem 2.7) is stated by neither roadmap". The sentence in ConeComplexesAndSubdivisions that still assigns it here is that roadmap's text to adjust, not this one's.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Source or library side | Result |
|---|---|---|---|---|
| Consumers line, Kollár–Nicaise–Xu "use 5.4, 6.1 and 6.2" | `y² = π`, residue characteristic 0 | special fibre multiplicity 2, so e = 2; `y² = s²` splits as `(y−s)(y+s)`; normalization two copies of `Spec R′`, reduced fibre (Check of 6.2) | knx2018 ¶16 (lines 295–311): snc log resolution; n a common multiple of multiplicities (here 2); normalized base change reduced and toroidal; then KKMS IV §3 | agree: 5.4 ↔ snc input, 6.1 ↔ base change, 6.2 ↔ KKMS |
| Scope sentence on 2.3 versus the general combinatorial statement | relative dimension 0; relative dimension 4 over a base of dimension 2 | 2.3 assumes relative dimension ≤ 3 (max of `dim σ − dim f(σ)`); dimension 0 is covered, dimension 4 is not a target anywhere in Layers 1–2 | Karu T1.6 (relative dimension ≤ 3, line 120); Abramovich–Karu Conj 8.4 (no dimension bound, lines 956–959); Adiprasito–Liu–Temkin T2.7 (all maps of conical complexes, lines 176–180) | sentence true; locators right |
| `semistableReduction_relDim_le_three` after the import change | elaboration at the pins | type unchanged; `IsProjectiveOver` binders resolve | Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver`, a class in `ProjectiveSpectrum/ProjectiveOver/Basic` at the pin | elaborates |

The rows for all other statements stand as in the previous review, of `4040771`.

- Source locators read at the text: 4 in 4 sources (Kollár–Nicaise–Xu paragraph 16; Abramovich–Karu Conjecture 8.4; Adiprasito–Liu–Temkin Theorem 2.7; Karu Theorem 1.6 and Conjecture 1.5).
- Library declarations opened at the pin: Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver` in `TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Basic.lean`; the former module path is now a directory, so the new import is the right one.
- Cross-roadmap citations resolved: ConeComplexesAndSubdivisions §11.2 and its Scope and ownership at its open head (its lines 1497–1501 still read "(for ToroidalSemistableReduction)"); README 2.3, 5.4, 6.1 and 6.2 reread for the changed lines that cite them.
- Automatic checks: all passed on this head. Dependency check rerun: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the roadmap folder against its merge base.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (the two theorems) and nothing else. The three elaborated signatures were compared with README 4.4, 6.4 and 8.5; no binder is lost, and the diff changes no statement.
- Pull request text: title and description read against this head; no sentence is contradicted (the description's mention of Kollár–Nicaise–Xu names no sections) and the change of this round needs no mention.
- Seeded sample: none of the sampled targets falls in the changed passages; the changed scope sentence cites 2.3, whose hypothesis was reread.

Overlap check: read ToroidalEmbeddings, ConeComplexesAndSubdivisions, WeakFactorizationOfBirationalMaps, NormalizedLinksAndModelFunctions, ToricWeakFactorization (open), AdicCoefficientsAndComparisonsPartII, LefschetzPencilsAndVanishingCycles, SchemeAndStackFoundations (main), as in the previous review; this round reread only the ConeComplexesAndSubdivisions scope. Owners unchanged: cone complexes, subdivisions, lattice alterations → ConeComplexesAndSubdivisions; toroidal schemes and blow-ups → ToroidalEmbeddings; toroidalization → AdicCoefficientsAndComparisonsPartII §6.1; strict semistability → SchemeAndStackFoundations §4.20. The general combinatorial theorem is stated by no roadmap, and this README now says so.

Source independence: changed passages only: 2 passages compared with 3 sources (Kollár–Nicaise–Xu, Abramovich–Karu, Adiprasito–Liu–Temkin), none shared; largest share abramovich-karu2000, 33 of about 112 locators as counted in the previous review, plus one each for Abramovich–Karu and Adiprasito–Liu–Temkin added by this change (not recounted); the diff adds, removes and reorders no layer, so the arrangement stands as compared in the previous review: independent.

Research link: Layers 6 and 8 state the semistable reduction theorems of Kempf–Knudsen–Mumford–Saint-Donat (1973), T. Saito (2004), Abramovich–Karu (2000), Karu (2000) and Illusie–Temkin (2014); Kollár–Nicaise–Xu (2018, paragraph 16) use the one-dimensional case. Rests on the README's references and on the cached texts of those papers.

## Not verifiable

- kkms1973 (uncertified): Chapter IV §3 was checked only through its use in Kollár–Nicaise–Xu, paragraph 16, which agrees with the README.
- tsuji2019 and yoshioka1995 (uncertified): not touched by the change; as in the previous review.

## Source issues

- **Error** in saito2004 at the characterization after Definition 1.6, printed p. 7 (UTMS 2001-27): the source says that over a perfect residue field semi-stability is equivalent to regularity, flatness, a normal crossings complement of U and smooth generic fibre with relative normal crossings boundary; it should also require a reduced special fibre, since `O_K[x]/(x² − π)` in residue characteristic ≠ 2 meets every listed condition and is not semi-stable; affects nothing.

## For the human reviewers

- none
