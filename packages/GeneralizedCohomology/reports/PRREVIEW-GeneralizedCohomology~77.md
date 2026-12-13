# Review of GeneralizedCohomology (pull request #5314 at c153c4a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `d8eca89`: the *Needs:* line of §5.5 and the G5.5 sentence of Layer 5's *Dependencies* now cite "HilbertModules Layer 2, Layers 4–6" and "CStarAlgebras Layer 5" where they had "H2, H4–H6" and "C5". Both lines arrived with the merge of main and are main's own text; the cited layers exist under those ids and state what §5.5 uses, and no statement, hypothesis or supplier changes. Accepted with no finding and no small correction; one format note carried from the previous review, not blocking, and one ownership fact left for the human reviewers, as before.

## N01 — Two citations of §4.0 in *Dependencies* lines do not say that only its topological block is used

In the *Dependencies* of Layer 4 ("G4.6 uses G2.9, §4.0 and …") and of Layer 5 (line 4730, "G5.0 uses G2.9, G3.10, §4.0, …"), "§4.0" also covers the smooth block G4.0b, while §4.0 itself says classifier consumers need only G4.0a and G5.0 that it uses no G4.0b diffeomorphism. "§4.0 (its block G4.0a)" would read exactly. These lines are main's text, not this pull request's change: an offer for whichever change next touches them.

## Previous findings

- The previous review (of `d8eca89`) had no finding (no R01) and no small correction. Its format note N01 concerns main's text, which this head leaves as it was; it is written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §5.5 *Needs:* "HilbertModules Layer 2, Layers 4–6" for "H2, H4–H6" | HilbertModules headings and its own table of ids | Layers 2, 4, 5, 6 at HilbertModules README lines 282, 626, 693, 1135; its table (lines 1484–1488) and "How to read the build" (line 53) give Hk = Layer k. | Same objects, id of the heading |
| §5.5 *Needs:* "CStarAlgebras Layer 5" for "C5" | CStarAlgebras heading and units | `## Layer 5: C*-tensor products and operator-space tensor products` (line 972), units 5.1–5.5 tagged C5.1–C5.5; C5.5 holds cones, suspensions, mapping cones. | Same object |
| §5.5 complex Clifford matrix model `Cl₂ → M₂(ℂ)`, `e₁ ↦ [[0,1],[1,0]]`, `e₂ ↦ [[0,i],[−i,0]]`, graded by `diag(1,−1)` (the text the changed *Needs:* line serves) | squares, anticommutator, adjoints, parity | `e₁² = I`; `e₂² = [[i·(−i),0],[0,(−i)·i]] = I`; `e₁e₂ = [[−i,0],[0,i]]`, `e₂e₁ = [[i,0],[0,−i]]`, sum 0; `e₂* = e₂`; both off-diagonal, so odd. | Conventions consistent |
| Layer 5 *Dependencies*, G5.5 sentence | against §5.5's *Needs:* line | Both list G4.3–4.5, HilbertModules Layer 2 and Layers 4–6, CStarAlgebras Layer 5, SpinGeometry G1.3, OperatorTheory SelfAdjointSpectralTheory Parts C–D; the sentence "G5.8 uses G2.4, G3.4, G3.7, G3.9 and G5.1" still closes the line. | Agree; the pull request's addition kept |

The rows for untouched statements stand as in the previous review, of `d8eca89`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.5 (G5.5) | HilbertModules Layer 2 | yes | yes | "Layer 2: adjointable maps and module compact operators", line 282 |
| §5.5 (G5.5) | HilbertModules Layers 4–6 | yes | yes | countable generation and stabilization (626); continuous fields, Dixmier–Douady (693); closed module operators and regularity (1135) |
| §5.5 (G5.5) | CStarAlgebras Layer 5 | yes | yes | minimal and maximal tensor products, direct sums and inductive limits, cones and suspensions (units 5.1–5.5, lines 974–1092) |
| §5.5 (G5.5) | SpinGeometry G1.3 | yes | yes | "1.3 Adjoints, Morita evaluation and scalar trace (G1.3)", line 327 |
| §5.5 (G5.5) | OperatorTheory SelfAdjointSpectralTheory Parts C–D | yes | yes | Part C closed operators on `LinearPMap` (line 885); Part D resolvents of self-adjoint operators (line 1268) |
| Layer 5 Dependencies (G5.6) | AlgebraicTopology Stages 4.10, 5.5, 8.8d | yes | yes | headings at lines 1220, 1527, 3786 of its README at this head |

- Changed lines read: both (README lines 4246 and 4730); they are identical to main's text at the merge base, and the folder's change against main is still 156 insertions and 4 deletions, two headings added (§2.12, §5.8), none removed or retitled.
- Source locators: the changed lines carry none; of the seeded sample, no target lies in them.
- Library declarations opened at the pin: none is named on the changed lines; `Suggested.lean` is unchanged since `d8eca89`.
- Cross-roadmap citations resolved: 6 rows above, each at this head; none missing. The older forms "H2, H4–H6" and "C5" that remain in §5.5's body and in the supplier contracts are untouched and still resolve, since HilbertModules defines Hk as Layer k and CStarAlgebras tags its units C5.n.
- Automatic checks: all pass. Dependency check: `depcheck: 35 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the ten folders the pull request names (the three-dot diff against main is empty there; the files listed as changed since `d8eca89` are main's, brought by the merge).
- Elaboration of `Suggested.lean`: seven `sorry` warnings (lines 80, 96, 134, 155, 173, 189, 204), nothing else.
- Pull request text against this head: the table row for this folder (§2.12, §5.8), the sentence on "How to read the build" closing with G2.12 (README line 67) and the sentence on G2.12's right properness all hold; no sentence contradicted, no change of this folder left unstated.

Overlap check: read StableHomotopyKTheory, TangentialBordism and AlgebraicTopology; nothing shared beyond what the earlier reviews recorded (properness of §G2.1's Kan–Quillen model: owner GeneralizedCohomology G2.12; finite p-local spectra and p-local duality: owner GeneralizedCohomology G5.8). No dropped, revision-only or doubly added id; the two other open pull requests that change this roadmap merge cleanly with this one.

Source independence: changed passages only; 2 passages compared with 0 sources (the changed lines are lists of supplier layers and cite no text, so there is no source wording to set beside them); largest share LurieHTT, 28 of about 103 locators (count of the earlier review; the change adds no locator); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 give Quillen's (1967) Kan–Quillen model and the stable homotopy category of Hovey, Shipley and Smith (2000); G5.8 is the input of ChromaticHomotopyTheory's Layer 0 and G2.12 that of EtaleHomotopyTypes' pro-simplicial model structure (Isaksen). Rests on the README's Summary, §§G2.1, G2.4 and Downstream consumers.

## Not verifiable

- QuillenHA, ABSClifford, McDuffSegal, SegalCategories and JoachimKO are recorded as uncertified and were not read; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Scope.** The open pull request #4663 (ModelCategoryTheory, Part KanQuillen, README §§1.2 and 2.3.1) states left and right properness for its combinatorial Kan–Quillen structure and, in §6.1.1, identifies it with §G2.1's; G2.12 states properness for §G2.1's.
