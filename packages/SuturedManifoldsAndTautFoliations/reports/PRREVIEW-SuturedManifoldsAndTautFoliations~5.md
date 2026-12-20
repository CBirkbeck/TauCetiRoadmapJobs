# Review of SuturedManifoldsAndTautFoliations (pull request #7152 at 0ba78bd)
**Verdict:** accepted

**Summary.** Accepted: this roadmap folder is ready for a human's final approval. The 14 changed lines name VirtualFibering and TamenessAndTheCoveringTheorem as consumers and record that the singular norm relative to subsurfaces and half-open annuli is owned by TamenessAndTheCoveringTheorem §7.1; each sentence agrees with those roadmaps at their open heads, and no statement of this roadmap changes. There are three small corrections (the owner of Tischler's theorem, the `core` key, the description) and no format notes; one question on §2.3 is carried over, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## C01 — Tischler's theorem is VirtualFibering §3.3's, not GeometricTopologyPartII §11.1's

The consumer bullet now names VirtualFibering and closes with "Fibred faces and Tischler's theorem, also used there, are GeometricTopologyPartII §11.1's" (line 1046), and the list of what the roadmap does not own gives "fibred faces and Tischler's theorem" to GeometricTopologyPartII Layer 11 (line 1082). A reader who looks for Tischler's theorem in GeometricTopologyPartII §11.1 finds only the fibred face theorem, whose route mentions Tischler's correspondence; the theorem itself is stated and proved in VirtualFibering §3.3 ("Tischler's theorem and real fibred classes"), and VirtualFibering's scope section lists it among what it owns. No `*Needs:*` line of this roadmap uses the theorem, so no stated result is touched.

The smallest change: in line 1046, "Fibred faces, also used there, are GeometricTopologyPartII §11.1's; Tischler's theorem is VirtualFibering §3.3's own"; in the list, move "Tischler's theorem" from the GeometricTopologyPartII bullet to the VirtualFibering bullet beside Stallings' fibration theorem.

## C02 — `metadata.toml` lacks `core = true`

The roadmap's `metadata.toml` holds only `topic = "math.GT"`. The repository's README asks for `core = true` after the topic of a roadmap in topology, and GeometricTopology on main, with the same topic, has it; workers that choose a roadmap for themselves choose among the core ones only, so this one would be passed over. Add the line `core = true`.

## C03 — The description still speaks of a hypothetical consumer and omits the second one

The description says "A roadmap proving Agol's RFRS criterion for virtual fibering would consume its sutured decompositions, depth-one foliations, normal-surface theory and guts." The head now names that roadmap, and a second consumer the description does not mention. Text that would be right: "VirtualFibering consumes its sutured decompositions, depth-one foliations, relative Euler classes, normal-surface theory and guts for Agol's RFRS criterion, and TamenessAndTheCoveringTheorem consumes its double-curve sums, the norm on `H₂(M, K)` and the equality of the singular and embedded norms."

## Questions for the author

- Carried over, the text being unchanged: the first direction of §2.3 excludes only spheres and discs with boundary in `R(γ)`, while Gabai's hierarchy theorem (§3.1) restricts each surface to meet every component of `R(γ)` in parallel coherently oriented nonseparating curves or arcs. Does Gabai I, Lemma 3.5, carry the same restriction for this direction? I could not read Gabai I or Scharlemann.

## Previous findings

- The previous report, of `a3e2894`, has no finding and no small correction of its own to account for.
- D01 — not repaired: deferred (D01).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1, `x = x_sg` for empty or toral boundary, as the new lines cite it for the double `DX` | `X = F × [0, 1]`, `F` a once-punctured torus, `R = ∂F × [0, 1]`; `DX = F × S¹`; reducible `DX` | `∂DX = ∂F × S¹`, one torus; fibre class: `x = −χ(F) = 1`; a map of `S` onto the fibre class `n` times has degree `n` over `F`, `χ₋(S) ≥ n`, so `x_sg = 1`; §7.1 has a bullet for reducible `M` | equal, hypotheses of §7.1 cover the use | none |
| 1.3, the norm on `H₂(M, K)`, as the new lines cite it for `K` a union of annuli | `F × [0, 1]` with `K = ∂F × [0, 1]`; with `K = ∂M` | `H₂(M, K) ≅ ℤ`, generator of norm `χ₋(F) = 1`; with `K = ∂M`, `x = 0` on vertical annuli and discs | §1.3 is stated for every compact subsurface `K`; covers the use | none |
| Scope line on the relative singular norm (new) | TamenessAndTheCoveringTheorem §7.1 and its scope section, at its open head | it defines `x_R`, `x_{R, sg}` for `R` of tori, annuli and half-open annuli and says it owns them; here §7.1 has `K = ∂M` toral only | one owner; no object stated twice | none |
| Consumer bullet for VirtualFibering (changed) | its supplier list at its open head | it cites §§1.3, 1.4, 2.1, 2.3–2.5, 4.2, 4.4, 5.2, 6.1–6.3, 7.2, 8.1–8.4; the bullet names exactly these | agrees, except the closing sentence (C01) | C01 |

The rows of the previous review, of `a3e2894`, stand for every statement of the roadmap: the change touches none.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | VirtualFibering (its use of §§4.2, 5.2, 6.1, 6.2 and items 1–11) | yes, open head | yes: its Layers 3, 5 and 6 and its supplier list cite these sections | consumer, not a supplier edge |
| Downstream consumers | TamenessAndTheCoveringTheorem (its use of §§1.2, 1.3, 7.1) | yes, open head | yes: its §7.1 has "*Needs:* … SuturedManifoldsAndTautFoliations §§1.2–1.3, 7.1" and reduces by doubling | consumer, not a supplier edge |
| Scope and ownership | TamenessAndTheCoveringTheorem §7.1 | yes, open head | yes: "Norm minimality of the facing boundary" defines the relative singular norm and proves the equality | |
| Scope and ownership | VirtualFibering | yes, open head | yes: owns Stallings' theorem, `Σ¹`, Agol's criterion, virtual depth one; RFRS itself it takes from RightAngledArtinGroupsAndSpecialCubeComplexes | |
| Downstream consumers | GeometricTopologyPartII §11.1 | yes, open head | fibred faces yes; Tischler's theorem no | C01 |

- Source locators checked against the text: none; the change adds no locator (Agol's Theorems 3.7, 5.1 and 6.1 stood in the bullet before).
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged since `380ae0a`.
- Cross-roadmap citations resolved: 5, as in the table above; the supplier sections GeometricTopologyPartII §§11.1–11.3 and SeifertFiberedSpaces §§2.2 and 3.2 were found again as headings at the open heads.
- Dependency check: `depcheck: 53 roadmaps, 179 edges, 0 problem(s)`; the two consumers named in prose create no edge. The check of citation forms on supplier lines reports 0 problems. Nothing outside the folder is changed.
- Section check: 12 lines `UNRESOLVED: … no roadmap has that name`, ten for GeometricTopologyPartII §§11.1–11.3 and two for SeifertFiberedSpaces §§2.2 and 3.2; set aside below.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else.
- The pull request's title and description were read against this head: C03.

Overlap check: read VirtualFibering, TamenessAndTheCoveringTheorem and GeometricTopologyPartII (open) and GeometricTopology (main); the relative singular norm on `H₂(Z, ∂_p Z)` is TamenessAndTheCoveringTheorem's, the norm on `H₂(M, K)`, double-curve sums and `x = x_sg` for empty or toral boundary are this roadmap's, Tischler's theorem is VirtualFibering's (C01); nothing shared without a single owner.

Source independence: changed passages only: 3 passages compared with 1 source (Agol, whose theorem numbers alone are named), none shared; largest share Yazdi, as in the previous review (47 of about 125 locators); no layer is added, removed or reordered, so the contents were not compared again.

Research link: Layers 2–5 are Gabai's construction of taut foliations from sutured hierarchies (Gabai, 1983), which Agol (2008) combines with Layer 8's guts in his criterion for virtual fibering; Layer 9 is Yazdi's and Gabai–Yazdi's 2020 refutation of Thurston's Euler class one conjecture. This rests on the README and on Agol §§3–5, Yazdi §1 and Gabai–Yazdi §1, which I read.

Scope: mainstream mathematics — Gabai, J. Differential Geom. 18 (1983) and 26 (1987); Agol, J. Topol. 1 (2008); Yazdi and Gabai–Yazdi, Acta Math. 225 (2020). Venues verified in Kitayama's bibliography (Gabai, Agol) and through Crossref (the two Acta papers); the arXiv texts were read. The author's name matches no cited source.

## Not verifiable

- Nothing in the changed lines. The items of the previous review stand: Gabai I §6, Gabai's *Genera of the alternating links* and Gabai's *Problems in foliations and laminations*, Remark 7.3, were not read.

Automatic checks set aside as false positives: the check that every section cited on a needs line exists reports twelve citations of GeometricTopologyPartII and SeifertFiberedSpaces as naming no roadmap, because it reads only main and this folder; both are new roadmaps in open pull requests that the description lists as suppliers merging first, and the five cited sections exist as headings at their heads. The listing of elaborated signatures reads the word "that" in the module docstring as a declaration, and reports the binder `[Orientable (𝓡 3) M]` as dropped from four theorems, where it is present in each elaborated type.

## Source issues

- none

## For the human reviewers

- none
