# Review of CohomologyOfFunctorsOnTestRings (pull request #3298 at 9e43b4f)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `7660caf` and of the pull request's title and description as they now stand. The one changed sentence, in the method paragraph of 5.5, is a rewording that keeps the mathematics, and the description now agrees with this head for this roadmap: both small corrections of the previous review are repaired. No finding, no small correction, one format note carried over, not blocking. The merge order the description states is left to the humans.

## N01 — The route of 8.1 (a) re-argues that `A_𝔭` is strictly henselian; ArcTopologyAndDescent §6.1 states it

Carried from the previous review, unchanged at this head. ArcTopologyAndDescent §6.1 gives strict henselianity of an aic valuation domain and its localisations; the route of 8.1 (a) could cite it for that step and keep its own argument for the passage from the local rings to a section over `Spec A`.

## Previous findings

The previous review, of `7660caf`, had no finding; its remarks are accounted for here.

- C01 — repaired: the description now reads "CohomologyOfFunctorsOnTestRings gains six suppliers, all on main and named on *Needs:* lines only in its Layer 8", with ArcTopologyAndDescent §3.10 named as one more section of an existing supplier.
- C02 — repaired: the description now reads "the umbrella generated from this branch merged with #3225 has the counts of main".
- N01 — not repaired: the route of 8.1 (a) still proves "It is henselian, since a monic polynomial over `A_𝔭` splits into linear factors" without citing ArcTopologyAndDescent §6.1. Written again above as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.5, method paragraph (changed sentence) and 5.5 (b), (c) | `A = k` algebraically closed, `ℓ ∈ k^×`, `S` the point; control `ℓ = char k` | `H*(ℙ¹_k, ℤ/ℓ) = ℤ/ℓ ⊕ ℤ/ℓ·η` (degrees 0, 2), point `ℤ/ℓ`: `2 = 1 + 1`, `a`, `b` unique. Control: `H² = 0`, `η·1 = 0`, hypothesis of (b) fails | holds; rewording keeps the meaning |
| 5.5 reduction to fields | 2.1 (b), 5.2 (b), (c), 2.3 (d) as cited | 5.2 (b): a Leray–Hirsch basis is tested at residue fields, only the zero class vanishes at all primes; 5.2 (c) supplies the family once `η·1 ≠ 0` | citations resolve and say this |
| Description, suppliers of this roadmap | *Needs:* lines of 8.1–8.9 at head; of Layers 1–7 at head and at `30bd232` | Layer 8: PrismaticCohomology, SchemeAndStackFoundations, EtaleCohomologyFoundations, IndexTheory, ComplexKahlerGeometry, ComplexComparisonPartII (6 new), ArcTopologyAndDescent §3.10. Layers 1–7: 2 + 9 lines, same both sides | matches |
| Description, example for Layer 8 | 8.2, 8.3, 8.4 statements | 8.2: qcqs, torsion; 8.3: `Hⁿ(ℤ/ℓ)` finite; 8.4: `k` a field, `X` separated, finite type, smooth, Čech route | matches |

The rows of the previous review, of `7660caf`, stand for the untouched statements.

- The diff since `7660caf`: one sentence of 5.5 ("(b) has only to be checked over" became "it suffices to prove (b) over"); sections 2.1 (b), 2.3 (d), 5.2 (a)–(c) and 5.5 (a)–(c) read against it. Of the seeded sample, only 5.5 falls in the change.
- Description against the head: the diff against `main` touches 26 files, the 22 READMEs and 4 `Suggested.lean` files (docstrings), no `metadata.toml`, nothing outside `TauCetiRoadmap/ShortGRH/<roadmap>/`; this folder: 0 headings removed, 10 added, 7 layers of `30bd232` kept, Layer 8 added, `Suggested.lean` unchanged. Title: 22 roadmaps, as the head has.
- Cross-roadmap citations resolved: none new; the six suppliers and ArcTopologyAndDescent §3.10 of the description are those of the Layer 8 *Needs:* lines.
- Library declarations opened at the pin: none new (the change names none).
- Automatic checks: all passed at this head. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` is silent, exit 0; the file declares nothing and is unchanged, so no one-tactic probe and no `#check` comparison applies.
- Overlap check: read PadicComparisonForFunctorCohomology, ArcTopologyAndDescent, ClassicalAdicEtaleCohomology (scopes as in the previous review; the change touches no owned object); shared: the identification of `Vⁿ` with `ℓ`-adic étale cohomology, owned here (8.3) and consumed by PadicComparisonForFunctorCohomology §8.1; strict henselianity of aic valuation rings, owned by ArcTopologyAndDescent §6.1 (N01). No other open pull request changes this roadmap and none drops an id it cites.

Source independence: changed passages only; 1 passage compared (the reworded sentence of 5.5, a method line in the roadmap's own words, citing only its own sections), with 0 sources reopened, nothing shared; largest share [ShortProof], as in the previous review; no layer added, removed or reordered since `7660caf`, so the arrangement was not compared again. The contents of [ShortProof] were not opened this round.

Research link: Layer 8 identifies the roadmap's cohomology with torsion étale cohomology through the v- and arc-descent of Bhatt–Mathew (2021, Proposition 5.2, Theorem 5.4), and reads Layers 4–7 as proper and smooth base change (SGA 4) and the holomorphic Lefschetz formula (Atiyah–Bott 1968), used in the ShortGRH route to Galois representations. Rests on the README's purpose and BM21 pp. 37–38.

## Not verifiable

- The end of the description: the quoted text is cut in the paragraph on ThetaFunctionsAndUnitsOfCMLattices; what follows was not read. It concerns another roadmap.
- The pull request the description names as a prerequisite (#3225): not read; no file of it is in this head or on `main`.
- Stacks Project, Tag 09YQ, and Atiyah–Bott II Theorem 4.12: as in the previous review, not reopened; untouched by the change.

## Source issues

- none

## For the human reviewers

- The description states a merge order, "#3225 → this pull request", for an `exclude_layers` key that neither this head nor `main` contains (`umbrellas/`, `.github/scripts/`). Whether to hold this merge for that change is a maintainer's decision.
- The source with the largest share of locators is [ShortProof], a public formal-proof repository (`grh` of `lsernau/grh-lean` at `72fead1`), not a refereed text; it was not reopened this round.
