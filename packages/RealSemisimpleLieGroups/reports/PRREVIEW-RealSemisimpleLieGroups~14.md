# Review of RealSemisimpleLieGroups (pull request #8513 at 9309b7a)
**Verdict:** accepted

**Summary.** Accepted: the disconnected-group Jordan decomposition and the corrected explanation for the missing asymptotic-displacement signature introduce no blocking defect. The title and description accurately describe this folder's additions and their generality. Two small corrections remain in inherited text, for a separate revision; there are no format notes. The earlier limitation concerning the uncertified background source remains for human reviewers.

## C01 — Untouched text: Suggested.lean's module docstring still says the quotient has no smooth structure

The explanation in `TauCetiRoadmap/RealSemisimpleLieGroups/Suggested.lean`, lines 40–41, directs implementers to a missing carrier that exists: “the pins have no smooth structure on `G ⧸ K`”. The pinned `TauCeti.Lie.CartanInvolution.instIsManifoldQuotient` in `TauCeti/Geometry/Lie/RealReductive/Quotient.lean`, line 85, constructs it; `killingMetric` and `isRiemannianSymmetricSpace_killingMetric` in `TauCeti/Geometry/Manifold/Riemannian/SymmetricSpace/Killing.lean`, lines 68 and 126, supply the metric and symmetry. This is unchanged text from `main`. A separate revision should update the explanation and reassess which of §§5.2–5.3 can now be stated.

## C02 — Untouched text: the README's layer guide still ends Layer 5 at complex hyperbolic space

The overview in `TauCetiRoadmap/RealSemisimpleLieGroups/README.md`, line 53, says Layer 5 is “ending with complex hyperbolic space”, although §§5.8 and 5.9 treat quaternionic hyperbolic space and asymptotic displacement. In a separate revision, that sentence would read correctly as “Layer 5 develops the geometry of G/K, including complex and quaternionic hyperbolic spaces and the Jordan projection as asymptotic displacement.” The Examples sentence at line 1301 correctly locates the particular examples it lists in §§5.2–5.7 and needs no correction.

## Previous findings

- C01 — repaired: the §5.9 docstring now identifies the absent chamber-valued KAK factor and vector-valued distance, without claiming that the symmetric-space carrier is missing.
- C02 — repaired: §2.6 and `existsUnique_jordanDecomposition` allow disconnected groups; connectedness starts at the Jordan projection.
- C03 — not repaired: the inherited §§5.2–5.7 docstring still says “the pins have no smooth structure on `G ⧸ K`”; carried as C01.
- C04 — not repaired: the inherited overview still ends Layer 5 at complex hyperbolic space; carried as C02. The Examples sentence itself is accurate.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.6 and Lean: disconnected Jordan decomposition | `G = {det = ±1} ⊂ GL₂(ℝ)`, `g = diag(2,−½)` | `e = diag(1,−1)`, `h = diag(2,½)`, `u = 1`; `ehu = g`; adjoint spectra: `e: 1,−1,−1`; `h: 1,4,¼`. | Commuting factors satisfy the definitions. | Connectedness removed correctly. |
| Same: zero Lie algebra and arbitrary components | Discrete `C₂`, `S₃`, and trivial group | `Lie(G) = 0`; eigenspace supremum `⊥ = ⊤`; no eigenvalues; `exp 0 = 1`; unique triple `(g,1,1)`. | No compactness or connectedness needed. | None. |
| Same: outer adjoint action; Kostant proof | Factor swap `σ` in `(SL₂ × SL₂) ⋊ C₂` | `Ad(σ)(X,Y) = (Y,X)`; eigenvalues `1³, (−1)³`; triple `(σ,1,1)`; inner automorphisms preserve each factor. | Target holds; source's innerness step fails. | Source issue below. |
| §2.6: connectedness retained for the chamber projection | `SL₂(ℝ)`, `g = diag(2,½)`; product group with factor swap | Connected case: `λ = diag(log 2,−log 2)`; swap sends chamber point `(1,2)` to distinct chamber point `(2,1)`. | Disconnected chamber uniqueness is correctly excluded. | Connected qualifier preserved. |
| §5.9 docstring: §5.5 distance needs the Cartan factor | `g = [[2,1],[0,½]]` | `σ² = (21+√377)/8`; `μ₁ = log σ ≈ 0.809898`; `λ₁ = log 2 ≈ 0.693147`. | Jordan factors cannot replace the missing general KAK factor. | Explanation repaired. |
| C01: smooth quotient carrier | `SL₂(ℝ)/SO(2)` | `dim G − dim K = 3−1 = 2`; pinned quotient instance supplies a smooth manifold, contrary to the missing-carrier description. | Inherited explanation stale. | Separate revision. |
| C02: endpoint of Layer 5 | README headings | Complex hyperbolic space: `5.7`; quaternionic space: `5.8`; final section: `5.9`. | Overview stops two sections early. | Separate revision. |

Rows for untouched statements stand as in the previous review, of `4c26f82`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | LieGroups Layer 9 | Yes, on main: §§9.2, 9.5 | Yes: Cartan data, restricted roots and chamber-valued KAK decomposition | Used for the connected projection; the general decomposition uses automorphisms of the Lie algebra. |
| §5.9 | LieGroups Layer 9 | Yes, on main: §§9.2, 9.5 | Yes: Cartan data and KAK decomposition | Unchanged connected hypotheses still cover this use. |

- Sources: 2 locators reopened in Kostant1973, Proposition 2.1, pp. 419–420, and Proposition 2.4, pp. 422–423; the seeded sample intersects §2.6, whose changed hypothesis and dependent projection were checked.
- Pinned declarations: 5 opened—`Module.End.exists_isNilpotent_isSemisimple` (`Mathlib/LinearAlgebra/JordanChevalley.lean:76`), `LieDerivation.IsKilling.exists_eq_ad` (`Mathlib/Algebra/Lie/Derivation/Killing.lean:108`), and the 3 quotient/metric declarations in C01; searches found no general chamber-valued KAK construction.
- Elaboration: the original file and the scratch probe succeed with 13 `sorry` warnings each; `#check @name` was run for every named declaration, and the changed signature retains finite dimension, Hausdorffness, boundarylessness and semisimplicity, with no connectedness binder.
- Padding: none of `rfl`, `simp` or `infer_instance` closes the changed theorem in the scratch probe.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; independent dependency output: `depcheck: 160 roadmaps, 1126 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against 4ced384b1b9b (CYCLE, UNRESOLVED and HELD block)`.
- Record and scope: no changes outside the two declared PR folders, no removed layer or declaration against the base, no fingerprint transition requiring classification, and `core = true` present.
- PR text and consumers: the description names §§2.6 and 5.9, the disconnected decomposition, connected projection and missing KAK factor accurately; NonpositiveCurvatureAndDiscreteGroupsDictionary §§3.1–3.2 still use the connected specialization; its changed Busemann file pointer resolves.
- Filed text: none found.

Overlap check: read LieGroups, LieGroupsPartII and BallQuotientsAndComplexHyperbolicLattices scopes on main; LieGroups owns KAK, LieGroupsPartII the reductive extensions, and BallQuotientsAndComplexHyperbolicLattices the ball-specific theory. None duplicates this change's Jordan decomposition. The open/main search for the Jordan projection finds this roadmap as owner and NonpositiveCurvatureAndDiscreteGroupsDictionary as consumer; no ownership changes since the previous review.

Source independence: changed passages only. 3 mathematical passages compared with 1 source, Kostant1973; no copied expression or reused material found. Largest share remains Knapp2002, 19 of 63 named citations, text uncertified. No layer was added, removed or reordered, so the arrangement comparison was not repeated.

Research link: The Jordan projection and the spectral radius formula are inputs to Benoist's limit cone and Quint's growth indicator (Quint 2002); NonpositiveCurvatureAndDiscreteGroupsDictionary §§3.1–3.2 uses them for proximality and limit cones. Rests on the consumer's README and Qui02 §§II.2.4–II.2.5.

Scope: mainstream mathematics — §2.6's decomposition is Kostant, Ann. Sci. ÉNS (4) 6 (1973), Prop. 2.1 (text read, running head of the journal). §§2.6 and 5.9 are stated in Quint, Comment. Math. Helv. 77 (2002) 563–608, §§II.2.4–II.2.5 (text from the author's page; venue as the README gives it). Neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Knapp2002 remains uncertified; no changed passage cites it.
- As in the previous review, Qui02's published numbering has not been compared with the author's copy; no Quint locator changed.

## Source issues

- **Error** in Kostant1973 at Proposition 2.1, proof, printed p. 419: the source says the adjoint image of an arbitrary Lie group lies in the complex adjoint group; it should be allowed in the full automorphism group, since factor-swapping in `(SL₂(ℝ) × SL₂(ℝ)) ⋊ C₂` is outer; affects the proof.

## For the human reviewers

- **Not tested:** Knapp2002 supplies the largest share of the README's background citations and its text is uncertified. The changed mathematical statement cites Kostant1973, read; no layer arrangement changed.

