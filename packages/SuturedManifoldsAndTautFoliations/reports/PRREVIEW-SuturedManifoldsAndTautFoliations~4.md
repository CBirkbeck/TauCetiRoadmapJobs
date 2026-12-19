# Review of SuturedManifoldsAndTautFoliations (pull request #7152 at a3e2894)
**Verdict:** accepted

**Summary.** Accepted: this roadmap folder is ready for a human's final approval. The two findings of the previous review are repaired: the Euler class inequalities of §6.3 now assume that no leaf is a sphere or a disc, and the realization theorem of §6.4 excludes the solid torus, in the layers and in the Summary, each with a Check that computes the excluded instance; the route of §7.1 and the alternating-link clause of §3.2 are repaired as well. The repairs introduce no new problem. There are no small corrections and no format notes; one question on §2.3 is carried over, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Questions for the author

- Carried over, the text being unchanged: the first direction of §2.3 excludes only spheres and discs with boundary in `R(γ)`, while Gabai's hierarchy theorem (§3.1) restricts each surface to meet every component of `R(γ)` in parallel coherently oriented nonseparating curves or arcs. Does Gabai I, Lemma 3.5, carry the same restriction for this direction? I could not read Gabai I or Scharlemann.

## Previous findings

- R01 — repaired: "Both inequalities assume that no leaf of the foliation is a sphere or a disc; when the boundary is transverse to the foliation, this excludes exactly the product foliations of `S² × S¹` and `D² × S¹`" (§6.3; Summary; §7.1's route).
- R02 — repaired: "for compact orientable irreducible `M`, not a solid torus, with empty or toral boundary and `H₂(M, ∂M; ℝ) ≠ 0`" (§6.4), and "other than the solid torus" in the Summary, with the Check on `D² × S¹`.
- D01 — not repaired: deferred (D01).
- C01 — repaired: the clause on the Alexander polynomial is gone from §3.2; the Check now says that half the span "bounds the genus from below, so both surfaces are of minimal genus".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.3 inequalities, with the new hypothesis | `D² × S¹` by discs; `S² × S¹` by spheres; any other taut foliation of `D² × S¹` transverse to `∂M`; `S² × I` with boundary leaves | `1 > 0 = χ_s₋(D)`; `2 > 0`; a meridian is a null-homotopic transversal unless a boundary leaf is one, so only the disc foliation exists; sphere leaves | both failures now excluded; no instance left | none |
| 6.3, "excludes exactly" | Yazdi Theorem 2.5 | sphere leaf gives `S² × S¹`, disc leaf `D² × S¹`, each with the product foliation, for boundary transverse | matches | none |
| 6.3, "inequality (3) … `\|χ_s(S)\|`" | Yazdi §1.1 | inequality (3) has the absolute value of `χ_s(S)` on the right; on `D`: `1 ≤ 1` | matches | none |
| 6.3 Check | `D`; `S²` | `χ(D) = 1`, `χ_s₋(D) = 0 = x([D])`; `⟨e, [S²]⟩ = 2`, `x([S²]) = 0` | true; each of the two inequalities fails on each of the two | none |
| 6.4 realization (sample, headline) | `D² × S¹`; `T² × I`; `Σ_g × S¹`; irreducible `M` with compressible boundary torus | excluded; ball `{0}`, annulus fibration has `e = 0`; `±(2g − 2)` realized; compressing a boundary torus of an irreducible `M` gives the solid torus | true; route has `⟨e, [S]⟩ = χ(S) = −x([S])` | none |
| 6.4 Check, solid torus | `D² × S¹`, boundary transverse | `H₂(M, ∂M; ℝ) = ℝ[D]`, `x([D]) = 0`, dual ball `{0}`; index sum on `D` ≡ `χ(D) = 1` mod 2, so the pairing is odd, not `0` | true | none |
| 7.1 route, `x ≤ x_sg` (headline) | solid torus; `z = 0`; closed irreducible `M`; `S'` a sphere | `x = 0 ≤ x_sg`; `0 ≤ 0`; taut `S` has no sphere or disc component, `χ(S) = −χ₋(S)`; `π₂ = 0` gives pairing `0` | true | none |
| 3.2 alternating clause and Check | trefoil, figure-eight; Kinoshita–Terasaka | spans `2`, so `g ≥ 1`, surfaces of genus `1` minimal; no claim on the span remains (`Δ = 1`, genus `2`, no longer contradicts anything) | true | none |

The rows of the previous review, of `380ae0a`, stand for every statement the change does not touch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | GeometricTopology §§4.3, 4.3.2 | yes, main | yes: Seifert surfaces, genus, Seifert form, canonical Seifert surfaces | |
| 6.3 | GeometricTopologyPartII §11.3 | yes, open head | yes: the closed irreducible smooth case, with its own Check on `S² × S¹` | |
| 6.4 | GeometricTopologyPartII §11.1 | yes, open head | yes: the norm, the dual norm, its ball the hull of finitely many integral points | |
| 7.1 | GeometricTopologyPartII §11.3 | yes, open head | yes | |
| 7.1 | GeometricTopology §§7.2, 8.2 | yes, main | yes: `SSet.homologyL1Seminorm`; prime decomposition | |

- Source locators checked against the text: Yazdi 4 (inequality (3) of §1.1; Theorems 1.2, 2.5 and 3.1), in the arXiv version 4.
- Library declarations opened at the pin: none new; `Suggested.lean` is unchanged since `380ae0a`.
- Cross-roadmap citations resolved: 5, as in the table above (GeometricTopology on main; GeometricTopologyPartII at its open head).
- Dependency check: `depcheck: 48 roadmaps, 161 edges, 0 problem(s)`. The worker's automatic checks all passed; nothing outside the folder is changed.
- Elaboration: `Suggested.lean` elaborates with six `sorry` warnings and nothing else.
- The pull request's title and description were read against this head: no sentence is contradicted (they state neither §6.3's nor §6.4's hypotheses, and "the genus of alternating links" still describes §3.2).
- The internal `*Needs:*` lines of §§6.3 and 6.4 now list §4.2, which the new clauses use; §4.2 lies in an earlier layer, so no cycle arises.

Overlap check: read VirtualFibering and GeometricTopologyPartII (open) and GeometricTopology (main); the change adds no object, and ownership is as in the previous review: nothing shared without a single owner.

Source independence: changed passages only: 6 passages compared with 1 source (Yazdi), none shared; largest share Yazdi, as in the previous review (47 of about 125 locators); no layer is added, removed or reordered, so the contents were not compared again.

Research link: Layers 2–5 are Gabai's construction of taut foliations from sutured hierarchies (Gabai, 1983), which Agol (2008) combines with Layer 8's guts in his criterion for virtual fibering; Layer 9 is Yazdi's and Gabai–Yazdi's 2020 refutation of Thurston's Euler class one conjecture. This rests on the README and on Agol §§3–5, Yazdi §1 and Gabai–Yazdi §1, which I read.

Scope: mainstream mathematics — Gabai, J. Differential Geom. 18 (1983) and 26 (1987); Agol, J. Topol. 1 (2008); Yazdi and Gabai–Yazdi, Acta Math. 225 (2020). Venues verified in Kitayama's bibliography (Gabai, Agol) and through Crossref (the two Acta papers); the arXiv texts were read. The author's name matches no cited source.

## Not verifiable

- Gabai I (J. Differential Geom. 18, 1983), §6, cited in the changed bullet of §7.1: no readable copy; the bullet was checked by computation and through Yazdi.
- Gabai, *Genera of the alternating links* (§3.2): paywalled; the changed sentence now claims only minimal genus, which is that paper's title result, not read.
- Gabai, *Problems in foliations and laminations*, Remark 7.3 (§6.4): not read; the statement was checked through Yazdi, Theorem 1.2, and by computation.

Automatic checks set aside as false positives: the listing of elaborated signatures reads the word "that" in the module docstring, after a line ending in "theorem", as a declaration; and it reports the binder `[Orientable (𝓡 3) M]` as dropped from four theorems, where it is present in each elaborated type, printed as `TauCeti.Orientable`.

## Source issues

- none

## For the human reviewers

- none
