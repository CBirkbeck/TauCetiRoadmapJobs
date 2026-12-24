# Review of ClassicalSerreModularity (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** An incremental re-review of 10 changed lines since `7bbc75a`. Accepted: no finding, no small correction and no format note. All ten lines come from the merge of `main` into the branch (the abelian-tower construction and Waldschmidt's bound in `I.1/residually-reducible-ordinary-lifting`, the IntegralIwasawaTheory supplier citation, the [Wal] reference, and `core = true`); none is this pull request's own text, and each was checked against its source and its supplier and holds. One licence question is left for the human reviewers.

## Previous findings

- The previous report (of `7bbc75a`) had no finding (no R01), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Waldschmidt's bound `δ_L ≤ (d_L + 1)/2` in `I.1/residually-reducible-ordinary-lifting` (line 334) | `d = 1` (ℚ); `d = 2`; `d = 3`; `d = 4` | `p`-adic rank ≥ ⌈(d−1)/2⌉, defect ≤ ⌊(d−1)/2⌋, `δ ≤ ⌊(d+1)/2⌋`: 1, 1, 2, 2. `d/2`: 0.5, 1, 1.5, 2 | bound true for all; `δ ≤ d/2` only for even `d`, and ℚ (`δ = 1 > 1/2`) is the stated negative control |
| [Wal] Theorem 1.1, p. 1620 | the theorem at its locator (Wal lines 91–107) | the `p`-adic logarithm matrix has rank at least half that of the real one; printed page 1620 | supports the route as written |
| Abelian-tower construction (a), (b) against [SW99] §4.6 | (4.12)–(4.20) and (4.21) (SW99 lines 2509–2612) | (i)–(iii) and good pair at SW99 line 2522; `E = F·E′`, `ℓ ∤ #k^×`: lines 2525–2531; (4.13) from Washington; (4.17) non-unit value; (4.21) for arbitrary totally real `F` | statement and route agree with the source; (a) needs no abelian hypothesis, (b) does |
| Source line of the target: Theorem p. 6; Theorem A p. 74; proof pp. 75–78; (4.12)–(4.20) pp. 76–78; (4.21) p. 78 | printed running heads | Theorem on the page headed 6; Theorem A on 74; §4.6 opens on 75; (4.12) on 76, (4.20) on 78; (4.21) on 78 | every locator correct |
| `metadata.toml`: `core = true` | topic and subject | `math.NT`, number theory | correct |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| `I.1/residually-reducible-ordinary-lifting` | IntegralIwasawaTheory §2.7a | yes, on main | yes | rank `r₂ + 1 + δ` of the maximal abelian pro-`p` extension unramified outside `p` |
| `I.1/residually-reducible-ordinary-lifting` | IntegralIwasawaTheory §4.1 | yes, on main | yes | the Leopoldt defect as the kernel dimension of the logarithm map on units |
| `I.1/residually-reducible-ordinary-lifting` | IntegralIwasawaTheory §6.0 | yes, on main | yes | Deligne–Ribet pseudomeasure and distribution congruences at every totally real base |
| `I.1/residually-reducible-ordinary-lifting` | IntegralIwasawaTheory §6.3 | yes, on main | yes | interpolation `L_S(1−r, ψ)`, `r ≥ 1`; the value at `−1` is `r = 2` |
| `I.1/residually-reducible-ordinary-lifting` | AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12 | yes, on main | yes | unchanged citation; headings 1.5, 4.10, 4.11, 4.12 present |
| `I.1/residually-reducible-ordinary-lifting` | GL2AutomorphicRepresentationsAndTransfer R17.4 | yes, on main | yes | unchanged citation; Layer R17.4, cyclic and solvable base change |
| I.1 | IntegralIwasawaTheory §§2.7a, 4.1, 6.0 and 6.3 | yes, on main | yes | the one citation the change adds; headings 2.7a, 4.1, 6.0 and 6.3 present; rank `r₂ + 1 + δ`, the defect, the Deligne–Ribet congruences and interpolation |
| I.1 | AlgebraicModularFormsAndSerreWeights §6.2 | yes, on main | yes | unchanged; heading 6.2, classical eigenforms of weight at least two |
| I.1 | ArithmeticGaloisDuality §§R02.4.4 and R02.5 | yes, on main | yes | unchanged; heading R02.4.4 and Layer R02.5 (Selmer duality and dimension formulas) present |
| I.1 | Chebotarev, Layer 10 | yes, on main | yes | unchanged; completed roadmap, Layer 10, Dirichlet-density Chebotarev |
| I.1 | ClassFieldTheory, Layer 13 | yes, on main | yes | unchanged; Layer 13, norm theorems and class fields |
| I.1 | DeformationAndDerivedPatchingAlgebra §§3.1–3.2, 4.3 and 5.2–5.6 | yes, on main | yes | unchanged; headings 3.1, 3.2, 4.3, 5.2 and 5.6 present |
| I.1 | GlobalGaloisDeformations R04.3–R04.4 | yes, on main | yes | unchanged; Layers R04.3 and R04.4 present |
| I.1 | HilbertModularVarietiesAndShimuraCurves §§R18.3.1–R18.3.9 and R18.3.22 | yes, on main | yes | unchanged; headings R18.3.1, R18.3.9 and R18.3.22 present |
| I.1 | IntegralHeckeAndGaloisDeterminants §0.5 | yes, on main | yes | unchanged; heading 0.5, characteristic coefficients and trace comparisons |
| I.1 | LocalGaloisDeformationRings §§F.2.11, 0.3 and 6.2–6.3 | yes, on main | yes | unchanged; headings F.2.11, 0.3, 6.2 and 6.3 present |
| I.1 | PadicHodgeTheory §6.4 | yes, on main | yes | unchanged; heading 6.4, rank two and the Barsotti–Tate branch |
| I.1 | SerreWeightAndLevelOptimisation §§3.1–3.6 and 4.7–4.8 | yes, on main | yes | unchanged; headings 3.1, 3.6, 4.7 and 4.8 present |
| I.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0e | yes, on main | yes | unchanged; heading 5.0e, ordinary modularity and exact level |
| I.1 | GL2AutomorphicRepresentationsAndTransfer R17.3, R17.4 and R17.6 | yes, on main | yes | unchanged; Layers R17.3, R17.4 and R17.6 present |
| I.1 | AutomorphicGaloisRepresentations §§1.5 and 4.10–4.12 | yes, on main | yes | unchanged; headings 1.5, 4.10, 4.11 and 4.12 present |
| Layer I Dependencies (line 484) | IntegralIwasawaTheory §§2.7a, 4.1, 6.0 and 6.3 | yes, on main | yes | the layer-level copy of the I.1 edge; the other edits on the line only repeat a roadmap's name before `Layers` or `§§`, and every id on it has its heading on main |

- Change since `7bbc75a`: 10 lines in the folder (7 insertions, 3 deletions), all brought in by the merge of `main`; against the merge base `b25317f` the pull request's own change is unchanged at 18 insertions and 4 deletions in `README.md`, and the head differs from `main`'s folder by exactly those lines.
- Source locators checked against the text: 6 in [SW99], 1 in [Wal]. Cross-roadmap citations resolved: 22 (table above). IntegralIwasawaTheory is on main and earlier in the merge order.
- Dependency check: `depcheck: 110 roadmaps, 522 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all pass on this head; the one note, on the bare `import Mathlib`, is about form and no remark. The citation resolver's lead on AlgebraicModularFormsAndSerreWeights R15.3 (line 484) is not a defect: that roadmap's Scope and ownership maps R15.1–R15.5 to its Layers 1–5.
- Elaboration: `Suggested.lean` gives two `sorry` warnings (lines 81 and 120) and nothing else; 9 declarations, untouched since `7bbc75a`.
- Changes outside roadmap folders: one, the pull request's own fingerprint record `goals/fingerprint-changes/section-remaining-layers.toml`; the other 106 changed files are a `README.md` or a `Suggested.lean` of the pull request's roadmap folders.
- Pull request's text: the title and the entry for this folder ("R27.1 → 4, R33.1 → 3", and the corrected sentence on Lemma 2.2 of Skinner–Wiles (2001)) agree with the head: 7 headings added, 0 removed, citations of §R27.1.3 at lines 31, 254 and 673.

Overlap check: read SerreModularityByCompatibleSystems, GL2ModularityLifting and PotentialModularityAndCompatibleSystems; nothing shared.

Filed text: none found.

Source independence: changed passages only; 2 passages (the abelian-tower construction and Waldschmidt's bound) compared with 2 sources, [SW99] and [Wal], none shared beyond formulas and hypotheses the mathematics forces. Largest share of the README's locators: [KW-II]. No layer added, removed or reordered, so the contents were not compared.

Research link: R27.1 states Khare–Wintenberger's good-dihedral primes and Lemmas 6.1–6.3 and 8.2 (2009), used in their proof of Serre's conjecture and by Dieulefait–Pacetti (2022); R33.1 supplies the twist-two vanishing used by Pan (2022) and the unitary-tower input of Tung. Rests on the README's summary and the sources read.

Scope: mainstream mathematics — number theory; the pull request adds no target here, only section headings. Headlines: Khare–Wintenberger, Invent. Math. 178 (2009) and Ann. of Math. 169 (2009); Skinner–Wiles, Publ. Math. IHÉS 89 (1999); Clozel–Harris–Taylor, Publ. Math. IHÉS 108 (2008). Venues read on the DOI record, the journal's page, Numdam and the article. No cited author is the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record file gives for this roadmap's units were not checked.
- [Ri], proof of Proposition 2.2 (cited in §R27.1.4): no copy on a host in a configured licence class.
- The description's counts for the whole tree (thirty-nine layers, 2468 sections in 86 roadmaps, 2420 editorial and 48 strengthened) were not recomputed: they concern the other folders.
- The downstream-use check is not run in an incremental re-review.

## Source issues

- none

## For the human reviewers

- Licence: the README links [KW-I] to a preprint on a co-author's UCLA web page and [Ri] to the publisher's site `msp.org` (References). The sources service gives `msp.org` no licence class, so [Ri] was not read.
