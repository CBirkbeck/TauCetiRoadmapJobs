# Review of InstantonFloerTheory (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines that changed in the folder since `22651bd`. All of them arrived by merging `main`: the deck generator's `+8` index contribution moved from §0.4 to §3.3, which removes the §0.4 ↔ §3.3 cycle, and five supplier citations now use layer ids. The index arithmetic, the new needs lines and every supplier citation in the changed lines check out, and the pull request's own change to this folder is still the one sentence of §9.4 that says "momentum map". There are no findings and no small corrections; one format note, not blocking, and one point of terminology policy is left for the human reviewers.

## N01 — The needs line of §4.3 says "Layer 3" twice

In the needs line of §4.3 (line 638) the citation reads "HeegaardFloer F0.0 (…) and Layer 3 (Layer 3 there, the Cauchy–Riemann elliptic package; …": the parenthesis once glossed the label F1 and now repeats the id it follows. The sentence came with the merge of `main`, not with this pull request's rename, so nothing is asked of this pull request; "and Layer 3 (the Cauchy–Riemann elliptic package; …" would read cleanly when the roadmap is next revised.

## Previous findings

- The previous review, of `22651bd`, had no finding, small correction or format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.3 (changed): the deck generator of §0.4 contributes +8 to the ASD path index | Closed formula on `S¹×Y`, any closed `Y`; `κ=1`; half-period `κ=1/2` | `b₁(X)=1+b₁(Y)`, `b₂=2b₁(Y)`, `σ=0`, so `b⁺=b₁(Y)` and `1−b₁+b⁺=0`; index `8κ=8`; half-period `8·(1/2)=4` | True; agrees with the §3.3 Check on `S¹×S³` (index `8κ`) | none |
| §0.4 (changed): the deck lowers the CS lift by 1; index clause removed | `E_flow=CS(A_−)−CS(A_+)=κ` at `κ=1`; needs line without §3.3 | Drop `=κ=1`; half-period `1/2`; the statement and its Checks now use no index, so §0.4 needs nothing of §3.3 | True; §3.3 needs §0.4, §0.4 no longer needs §3.3: no cycle | none |
| §9.3 Check (changed): "§§0.4 and 3.3, a charge-one instanton has index 8 and action drop 1, twice both numbers" | Sphere class of Chern number 2 with `c₁=4[Ω]` | Maslov `2·2=4`, area `2/4=1/2`; doubled: `8` and `1`; index 8 from §3.3, drop 1 from §0.4 | True; each number is cited to the section that now proves it | none |
| §10.3 (changed): deck `T` of charge 1 and path index +8 (index from §3.3), `J` of charge 1/2 and index 4, `U=J⁻¹`, `U²=T⁻¹` | `U:(i,A_h)↦(i+4,A_h+1/2)`; `T:(i,A_h)↦(i−8,A_h−1)` | `U²:(i,A_h)↦(i+8,A_h+1)`; `T⁻¹:(i,A_h)↦(i+8,A_h+1)`. Equal. Source: `U` raises the I-grading by 1/2 and the Floer grading by 4 | True; `dfl07032` lines 3292–3294 and 3351–3355 | none |
| §9.4, the sentence the pull request itself changes ("momentum map") | Wording only | The supplier's §1.1 and R5.1 at this head use the same name for the curvature map | Consistent | none |

The rows for all other statements stand as in the previous review, of `22651bd`.

Supplier citations of the changed lines:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | CharacteristicClasses C3.3, C4.1–C4.2 | yes: §3.3 (C3.3), §4.1 (C4.1), §4.2 (C4.2) | yes: integral Pontryagin classes; Chern–Weil forms and their integral comparison | citations unchanged, the line lost its §3.3 clause |
| §0.4 | DifferentialGeometry Layers 5 and 6 | yes | yes: integration and Stokes; the de Rham complex and cohomology | |
| §3.3 | SpinGeometry Layer 2 (was G2), G6.1, G6.4 | yes: "Layer 2: Volume, chirality and exterior-form comparisons", §6.1, §6.4 | yes | the supplier still carries the labels G2.1–G2.3, so both forms resolve |
| §3.3 | PseudodifferentialOperators P1, P5–P7 | yes: Layers 1, 5, 6, 7 | yes: symbols, mapping estimates, parametrices and Fredholm theory | |
| §3.3 | IndexTheory I1–I2, I7 (§7.1, §7.2) | yes | yes: de Rham and signature operators | |
| §3.3 | HeegaardFloer F0.2 (§2.4) | yes | yes: asymptotically hyperbolic Fredholm theory on path charts | |
| §4.3 | HeegaardFloer F0.0 (§2.2), Layer 3 (was F1), F1.4 | yes: §2.2, "Layer 3: the Cauchy–Riemann elliptic package", §3.4 (F1.4) | yes: §3.4 takes F0.0's determinant line and exact-sequence interfaces | N01 |
| §4.3 | GeometricTopology §1.1, §1.3 | yes: "1.1 Smooth collars", "1.3 Gluing along the boundary and handle attachment" | yes: collars as data; the glued manifold `M ∪_f N` with its smooth structure from the two collars | citation unchanged |
| §9.2 | GaugeQuiltFieldTheory Layer 1 (was GQ1) | yes: §§1.1–1.6 | yes: `M(P,δ)`, tangent space, `Ω`, line tensoring (§1.5), the `H¹(Σ;ℤ/2)` action (§1.6) | that roadmap's Convention 8 keeps GQk as the label of Layer k |
| §9.2 | HamiltonianReduction R5 (in the SymplecticGeometry family) | yes: "R5: gauge actions over a surface", R5.1–R5.10 | yes: R5.4 defines the flat quotients and their holonomy description | |
| §9.3 | SmoothBundlesConnections B4.2, B5.2 | yes: "B4.2 The gauge group", "B5.2 Holonomy and flat connections" | yes: the gauge group with its left action on connections and curvature; based holonomy and the flat-connection dictionary | needs line unchanged; the section's Check changed |
| §9.3 | ComplexKahlerGeometry K5a §5.1 | yes: "5.1 Pointwise algebra, densities, bundle tests and distributions (K5a)" | yes: the form bundle with its metric and Tau Ceti's pointwise Hodge star, which is all the surface `*` uses | |
| §9.3 | DifferentialGeometry Layer 5 | yes: "Layer 5: integration and Stokes' theorem" | yes: Stokes on a compact manifold with boundary, used for the boundary one-form | |
| §9.3 | GeometricTopology §1.1 | yes: "1.1 Smooth collars" | yes: smooth collars of a manifold with boundary as data | |
| §9.3 | HeegaardFloer F0.0, F0.3 (§§2.2, 2.5) | yes: "2.2 Generic Fredholm maps, sections and determinant lines (F0.0)", "2.5 Universal zero sets and the regular-parameter projection (F0.3)" | yes: sharp Sard–Smale and the regular-parameter projection of a universal zero set | |
| §9.5 (needs line of the general-pair target) | SpinGeometry Layer 4 (was G4), G4.2, G4.3 | yes: §4.2, §4.3 | yes: principal spin lifts, the spin obstruction | |
| §9.5 | FukayaTheory FK1.1, FK1.2b, FK6, FK8.0 | yes: §1.1, §1.2b, Layer 6, §8.0 | yes | |

- Source locators checked against the text: 3, all in `dfl07032` — §7.1 on printed pp. 83–84 (lines 3283–3340), Definition 7.4 on p. 85 (lines 3351–3355), §2.2 on pp. 7–8 (lines 224–260, dimension `−3χ(Σ)` and Remark 2.2). The other sampled targets lie in no changed passage.
- Library declarations opened at the pin: `LaurentPolynomial.C`, `LaurentPolynomial.T`, `LaurentPolynomial.eval₂`, `LaurentPolynomial.isLocalization` in `Mathlib/Algebra/Polynomial/Laurent.lean`, named in the changed needs line of §10.3; all present.
- Cross-roadmap citations resolved at this head: 17 (the table above).
- Record: against the merge base `e8d110d` the folder differs by one line of README §9.4; the folder's files on `main` and at this head differ by that line only; 11 layers, none removed, retitled or added.
- Pull request text against the head: the 13 roadmaps listed plus the SymplecticGeometry family are exactly the folders the diff changes (24 files); nothing else changes; no file under `Completed/`; the three changed Lean files change docstrings and comments only; 11 renamed headings, 11 added anchor lines; no "momentum-map" with a hyphen. No sentence is contradicted, and the 54 lines are `main`'s, which the description need not state.
- Dependency check: `depcheck: 24 roadmaps, 106 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/InstantonFloerTheory/Suggested.lean` with `lake env lean`: exit 0, no output (the file states no declaration, so there is nothing for a `#check @name` comparison or a one-tactic probe).

Overlap check: read GaugeQuiltFieldTheory, HeegaardFloer, FourManifolds; the odd-bundle surface moduli space is shared with GaugeQuiltFieldTheory and owned there (its Layer 1), cited here; cylindrical ASD analysis is owned here (Layers 3–4); the compact four-dimensional SU(2) core is owned by FourManifolds Layer 5, cited here. Nothing moved. The one other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only: 3 passages compared with 1 source (`dfl07032`, at §7.1, Definition 7.4 and §2.2), none shared; largest share Donaldson, *Floer Homology Groups in Yang–Mills Theory*, about 53 of 159 page locators by mention; contents not compared (the diff adds, removes and reorders no layer; that book is not in an open repository and was not read).

Research link: Layers 9–10 state the admissible Atiyah–Floer isomorphism of Daemi–Fukaya–Lipyanskiy (2021); Layers 7–8 state Frøyshov's reduced groups (1999), Scaduto's framed decomposition (2014), Kronheimer–Mrowka excision (2008) and Chen–Scaduto nilpotency (2016); rests on the README's overview and references and on `dfl07032` §1.

## Not verifiable

- Donaldson, *Floer Homology Groups in Yang–Mills Theory*, §§2.5.2–2.5.3 (pp. 16–23) and §3.3.2 (p. 64), cited in the changed §0.4 and §3.3: not in an open repository; the locators themselves did not change, and the index value was recomputed from the closed formula instead.

Automatic checks set aside as false positives: a rerun of the checks without the list of the pull request's other roadmap folders reports the rename's lines in those folders as changes outside this folder; they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- Terminology: the pull request replaces the name "moment map" by "momentum map" across roadmaps while the Tau Ceti declarations keep `IsMomentMap`, `momentCocycle`, `CotangentBundle.momentMap`; whether prose and library names may differ is a project choice.
