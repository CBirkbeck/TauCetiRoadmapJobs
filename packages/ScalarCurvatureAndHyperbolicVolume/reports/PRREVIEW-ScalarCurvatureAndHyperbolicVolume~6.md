# Review of ScalarCurvatureAndHyperbolicVolume (pull request #7237 at 25eeacc)
**Verdict:** accepted

**Summary.** Accepted: the missing surface-parallelism and isotopy inputs are now stated, and the changed applications introduce no verified blocking defect. There are no small corrections and one remaining format note. Waldhausen’s §5 remains uncertified because its text is unavailable; no new question requires a human decision beyond final approval.

## Deferred findings

- D01 — stands

## N01 — Some source citations still lack a numbered result locator

The previous locator note remains for Miyamoto in README §7.3, Manning in §9.1, and Besson–Courtois–Gallot in §§9.2–9.4. Numbered results would help readers locate these statements; Soma’s citation in §4.5 now supplies Lemma 2(i), its proof and printed page 448.

## Previous findings

- R01 — repaired: README §0.1, lines 187–201, states boundary parallelism and isotopy with boundary-pattern hypotheses; §§0.2 and 0.4 cite it and explain their applications. Waldhausen §5 is referenced but remains uncertified.
- C01 — repaired: the module and definition docstrings now point to “README, Conventions”, where Perelman’s volume is defined.
- N01 — partly repaired: §4.5 supplies Soma’s numbered locator; the remaining locator note is retained above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §0.1 boundary parallelism | `F = T² × {1/2}` in `T² × [0,1]` | `h_t(x) = (x,(1−t)/2)` ends at height `0`; the same formula embeds the product collar; `π₁(F) → π₁(M) = id_ℤ²` | Homotopy and product conclusion agree | R01 repaired; source uncertified |
| §0.1 isotopy | Coordinate tori in `T³` | Parallel tori both induce `(a,b) ↦ (0,a,b)`; translation by `t/2` gives isotopy. Transverse coordinate tori represent distinct `e₂₃`, `e₁₂` | Positive and negative controls agree | R01 repaired; source uncertified |
| §0.2 boundary-pattern application | `F_g × I`, `g ≥ 2`, `P = ∅`; solid torus | Product boundary maps induce `id_π₁(F_g)`; no arc lies in `B′ = ∅`. Solid-torus boundary has kernel `ℤ` in `ℤ² → ℤ` | Product satisfies hypotheses; solid torus cannot satisfy the pared torus-boundary condition | No new defect |
| §0.4 annulus and torus parallelism | Annulus and torus in boundary collars | `π₁(A) = ℤ`, `π₁(T) = ℤ²`; collar inclusions induce identities and collars have width `1/2` | Both uses now have the §0.1 statement | R01 repaired |
| §0.4 isotopy after cusp truncation | Once-punctured torus component; torus boundary | `χ(F) = −1`, `π₁(F) = F₂`; annuli and tori have `χ = 0`, and `F₂` cannot inject into abelian `ℤ²` | Hatcher excludes boundary compression; boundary parallelism into a torus is excluded | R01 repaired |
| §4.5 Soma locator | Figure-eight exterior; `T³` | Exterior: `v₃·2 = 2v₃`; `T³`: `v₃·0 = 0`, with no hyperbolic pieces | Lemma 2(i), proof, p. 448 supports the stated sufficiently-large case | Locator repaired |
| §8.4 cusp barrier | `y−b = sΨ(z)`, `s = 1`; `s = 0` | For `Ψ=z`, `H=2s/√(1+s²)=√2`; for constant `Ψ`, `H=0`. At `s=0`, both give `0` | A positive maximum cannot persist through the flat region into the strictly mean-convex region | Cited barrier replaces unique continuation |
| Perelman-volume docstrings | Hyperbolic metric of volume `V`, rescaled by `4`; empty carrier | Rescaled `R_min=−3/2`, volume `8V`; `V_R=8V·(1/4)^(3/2)=V`. Empty volume gives `V_R=0` | Corrected pointers reach the same definition | C01 repaired |
| GeometricTopology §7.5, consumed by §4.1 | Pair homotopy equivalence of a point and an interval, empty subspaces | `2[point]` has seminorm `2`; both induced composites act as `id` on `H₀=ℝ`, so `2 ≤ 2 ≤ 2` | Explicit pair homotopies justify preservation | Supplier clarification checked |

The rows for untouched statements stand as in the previous review of `cfd6db8`.

- Source locators opened: six across four sources—Soma Lemma 2(i) and proof, p. 448; Hatcher Lemma 1.11; CFW Remark 5.2 and the text after Theorem 5.5; AST Theorem 8.2 and §3.
- Supplier citations resolved: eleven section citations in the five changed sections, listed below; the GeometricTopology §7.5 clarification also matches its pinned homotopy-invariance input.
- Pinned declaration opened: `TopPair.Homotopy.congr_singularHomologyMap`, `TauCeti/AlgebraicTopology/Singular/Homotopy/Invariance.lean:123`; it equates the induced relative homology maps of homotopic maps of pairs.
- Lean checks: `lake env lean` succeeds with nine `sorry` warnings only; a separate `#check @name` probe succeeds for all sixteen actual declarations (seven definitions, nine theorems). No signatures changed; the harmless omitted `T2Space` binder of `totalVolume` is unchanged. Earlier one-tactic probes stand.
- Automatic checks: all passed at this head, including the targeted build, dependency check, section check and supplier-gap check; none set aside.
- Independently rerun dependency output: `depcheck: 59 roadmaps, 209 edges, 0 problem(s)`.
- Independently rerun section output: `sections: 0 finding(s) against 992c940595bd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Scope and PR text: changes repair prior review points; title and description still describe the new roadmap, Layer 0 and GeometricTopology §7.5. No changes outside the two named roadmap folders; no Lean statement or layer removed or reordered.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | GeometricTopology §8.1 | yes, main | yes | Loop theorem; irreducibility and asphericity inputs |
| 0.2 | GeometricTopology §8.2 | yes, main | yes | Kneser–Haken finiteness |
| 0.2 | GeometricTopology §8.3 | yes, main | yes | Incompressible surfaces and hierarchies |
| 0.2 | GeometricTopology §8.3.1 | yes, main | yes | Hierarchies with boundary patterns |
| 0.2 | GeometricTopology §8.4 | yes, main | yes | Seifert fibred spaces |
| 0.4 | GeometricTopology §7.1 | yes, main | yes | Hyperbolic space and isometries |
| 0.4 | GeometricTopology §7.3 | yes, main | yes | Cusps and Mostow–Prasad rigidity |
| 0.4 | GeometricTopology §8.4 | yes, main | yes | Horizontal and vertical essential surfaces |
| 4.5 | GeometricTopology §8.2 | yes, main | yes | Prime decomposition |
| 8.4 | MinimalSurfacesInThreeManifolds §1.2 | yes, #7158 | yes | Explicit weak-boundary barrier principle, including the `H ≡ 0` alternative |
| 8.4 | MinimalSurfacesInThreeManifolds §8.5 | yes, #7158 | yes | Stable-surface curvature estimate; its cited local estimate is unchanged |

Overlap check: read the scopes of GeometrizationAndItsConsequences, CharacteristicSubmanifoldsOfThreeManifolds, HyperbolizationOfHakenManifolds, MinimalSurfacesInThreeManifolds, TamenessAndTheCoveringTheorem, SingularRicciFlows, GeometricTopology and RicciFlow. The new surface-isotopy input belongs to CharacteristicSubmanifoldsOfThreeManifolds Layer 2, as the changed ownership paragraph states; its local statement follows the rule for an owner still in a pull request. Barriers and stable minimal surfaces belong to MinimalSurfacesInThreeManifolds; hierarchies and finite-volume rigidity to GeometricTopology. The broader unchanged ownership conclusions stand. Object searches of main, open roadmaps and the pinned libraries found no additional earlier owner of the added input.

Source independence: changed passages only—five passages compared with four readable sources (Soma, Hatcher, CFW and AST), with no copied expression identified. Waldhausen’s wording could not be compared. AST retains the largest locator share (the earlier estimate was about 40 of about 130); no layer was added, removed or reordered, so the previous independent-arrangement assessment stands.

Research link: Layers 5–8 are Perelman's volume inequality and the volume bounds of Agol–Storm–Thurston (2007); their cusped gluing form is the volume term of the hyperbolic complexity in Calegari–Freedman–Walker (2010, Theorem 5.23). Rests on the README and on both papers as read.

Scope: mainstream mathematics — headline targets stated in Agol–Storm–Thurston, J. Amer. Math. Soc. 20 (2007); Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010); Miao, Adv. Theor. Math. Phys. 6 (2002), read in the paper's own header; Besson–Courtois–Gallot, Geom. Funct. Anal. 5 (1995); the others as verified in earlier rounds. No cited work is the author's.

## Not verifiable

- Wal68, §5: settled uncertified, JSTOR only; the precise parallelism and boundary-pattern isotopy statements could not be checked against its text. No renewed request was made.
- JS79, characteristic pair theorem and Chapter V §4: remains settled uncertified; the changed uniqueness route was checked against its stated local inputs, not against this source’s proof.
- Earlier source-access limitations for untouched passages stand; Soma’s Lemma 2(i) and its proof are now readable and were checked.

## Source issues

- **Error** in CFW10 at Theorem 5.1, p. 28, and Theorem 5.5 (arXiv v3): the source says either the inequality is strict or the three volumes agree and `S` is totally geodesic; it should be that equality holds exactly when `S` is totally geodesic, the three volumes agreeing only if `vol(A) = vol(B)`; affects a stated result.

## For the human reviewers

- none
