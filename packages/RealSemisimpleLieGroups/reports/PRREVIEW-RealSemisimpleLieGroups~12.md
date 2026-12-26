# Review of RealSemisimpleLieGroups (pull request #8513 at e035924)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 44 lines changed since `ee76a09` finds no finding. The one blocking point of the previous review is repaired: the unique Jordan decomposition of §2.6 is now a target of `Suggested.lean`, it elaborates, and it says what the README and Kostant's Proposition 2.1 say. The citation and list corrections are made as well. One small correction remains, on text this pull request did not write, and no format note; the section-number collision with the other open revision of this roadmap is on record as deferred. Nothing new is left for a human beyond the uncertified background source already reported.

## C01 — Untouched text: the overview and the Layer 5 Examples of `TauCetiRoadmap/RealSemisimpleLieGroups/README.md` still stop before the added sections

The guide to the layers (line 53) says Layer 5 is “ending with complex hyperbolic space”, and the Layer 5 Examples (line 1222) say the examples “are worked through §§5.2–5.7”, while the layer now ends with §5.8 and Layer 2 with §2.6; the ordering paragraph and the ownership inventory do not name the two sections either. A reader of the overview does not learn that the roadmap owns the Jordan projection. These are old lines that a supplier addition leaves as they stand, so this is for a separate revision of the roadmap, not for this pull request.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: `existsUnique_jordanDecomposition` is stated at the end of the Layer 2 section of `Suggested.lean` (line 214) and named in §2.6 (README line 590); it elaborates with `sorry` as the only warning.
- C01 — repaired: §2.6 now cites “Kostant, … Proposition 2.1, p. 419, for the decomposition” before Quint (README lines 618–621).
- C02 — repaired: the Quint entry closes the References, the consumer sentence closes Downstream consumers, and `Module.End.exists_isNilpotent_isSemisimple` is listed under From Mathlib.
- C03 — not repaired: deferred (D01)
- C04 — not repaired: “Layer 5 is the geometry of G/K, ending with complex hyperbolic space”; written again as C01 (untouched text).
- N01 — repaired: the module docstring lists §5.8 as not statable, lacking “the general symmetric-space construction and its vector-valued distance from §5.5”.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `existsUnique_jordanDecomposition` (§2.6), existence | `g = [[−2,−2,0],[0,−2,0],[0,0,¼]] ∈ SL₃(ℝ)` | `det = 1`; `p = (diag(−1,−1,1), diag(2,2,¼), I+E₁₂)`; product `g`; `Ad(e)` eigenvalues `±1`; `ad X`: `0, ±3 log 2`; `(ad E₁₂)³ = 0`. | all seven clauses hold | none |
| same, commutation clauses exclude a wrong triple | `g = [[2,1],[0,½]]`, candidate `(1, diag(2,½), [[1,½],[0,1]])` | product is `g`, but `(hu)₁₂ = 1`, `(uh)₁₂ = ¼`; the true triple is `(1, g, 1)`, `ad(log g)`: `0, ±2 log 2`. | candidate rejected; unique | none |
| same, uniqueness with nontrivial centre | `−I ∈ SL₂(ℝ)`; central `z` in the universal cover of `SL₂(ℝ)` | `Ad = 1` in both; `exp(ad X) = 1` with real eigenvalues forces `X = 0`, likewise `N = 0`; triples `(−I,1,1)`, `(z,1,1)` only. | holds, no finite centre used | none |
| same, degenerate | trivial group; rotation by `π/2` | zero Lie algebra: `⨆` of eigenspaces `= ⊥ = ⊤`, triple `(1,1,1)`; rotation: `Ad` eigenvalues `1, −1, −1`, triple `(g,1,1)`. | holds | none |
| same, README against Lean | definitions of §2.4 and §2.6 | elliptic: complexified `Ad` diagonalizable, eigenvalue moduli `1`; hyperbolic: `lieExp X`, `ad X` diagonalizable over `ℝ`; unipotent: `lieExp N`, `ad N` nilpotent; connected, semisimple, no finite centre on both sides. | same generality | none |
| §2.6 citation of Kostant | Kostant1973 line 259 (printed p. 419) | Proposition 2.1 there: unique `g = e h u`, commuting, with the adjoint definition of elliptic and `exp` of real semisimple and of nilpotent elements; proof runs to p. 420. | supports the statement as written | none |
| §§2.6, 5.8 citations of Quint | Qui02 lines 509–550 (author's copy, printed pp. 14–15) | §II.2.4: elliptic as semisimple in a compact subgroup, Jordan decomposition over `ℝ`, `λ(g⁻¹) = ι(λ(g))`; §II.2.5: `μ(gⁿ)/n → λ(g)`. | locators right | none |

The rows of the previous review for the statements this change does not touch stand as in that review, of `ee76a09`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | LieGroups Layer 9 | yes, on main, §§9.2 and 9.5 | yes: the Cartan datum and the restricted Weyl group representatives | the `*Needs:*` line is unchanged since `ee76a09` |
| §5.8 | LieGroups Layer 9 | yes, on main, §§9.2 and 9.5 | yes: the `CartanInvolution` datum and `KAK` | the `*Needs:*` line is unchanged since `ee76a09` |

- Source locators checked against the text: 3 (Kostant1973 Proposition 2.1, p. 419; Qui02 §II.2.4 and §II.2.5); both seeded targets that the change touches (§2.6, §5.8) fall among them.
- Library declarations opened at the pin: `Module.End.exists_isNilpotent_isSemisimple` (`Mathlib/LinearAlgebra/JordanChevalley.lean`) and `LieDerivation.IsKilling.exists_eq_ad` (`Mathlib/Algebra/Lie/Derivation/Killing.lean`); both exist under the names the README gives. No library statement matches the new target.
- Cross-roadmap citations resolved: LieGroups Layer 9 on main; the new consumer sentence against NonpositiveCurvatureAndDiscreteGroupsDictionary §§3.1–3.2 at this head, whose `*Needs:*` lines cite §2.6 (3.1) and §§2.6, 5.8 (3.2).
- Elaboration: `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else. The `#check` signature of the new theorem keeps finite dimension, Hausdorffness, boundarylessness, connectedness and semisimplicity. One-tactic probe on the new theorem (`rfl`, `simp`, `infer_instance`): none closes it.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 158 roadmaps, 827 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3842257c70d2 (CYCLE, UNRESOLVED and HELD block)`.
- Record: no heading, layer or declaration removed against the merge base; no fingerprint changes; no change outside the two folders of the pull request; `core = true` present.
- Pull request text: title and description read against this head; they state the two added sections, the acceptance-test target, the list entries, the Kostant and Quint locators and the order with the other revision of this roadmap. No sentence is contradicted.
- Filed text: none found.

Overlap check: read LieGroupsPartII, LieGroups and BallQuotientsAndComplexHyperbolicLattices; nothing shared by what this change adds. The other open revision's section of the same number is D01.

Source independence: changed passages only. 4 passages compared with 2 sources (Kostant1973, Qui02), none shared; largest share Knapp2002, text uncertified; no layer added, removed or reordered, so the contents were not compared again.

Research link: The Jordan projection and asymptotic displacement formula are inputs to Benoist's limit-cone theory and Quint's growth indicator (Quint 2002, Comment. Math. Helv.). NonpositiveCurvatureAndDiscreteGroupsDictionary §§3.1–3.2 uses them for proximality and limit cones. This follows from the consumer's README and Qui02 §§II.2.4–II.2.7.

Scope: mainstream mathematics — §2.6's decomposition is Kostant, Ann. Sci. ÉNS (4) 6 (1973), Prop. 2.1 (read on Numdam). §§2.6 and 5.8 are stated in Quint, Comment. Math. Helv. 77 (2002) 563–608, §§II.2.4–II.2.5 (venue on EMS Press; text from the author's page). Neither author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The published text and numbering of Qui02 were not compared with the author's copy; the README now says its locators are those of the author's copy.
- Knapp2002 is uncertified; no changed passage cites it.

## Source issues

- **Error** in Qui02 at §II.2.4, author's copy, printed p. 15: the source says the Jordan projection is real analytic over ℝ or ℂ; it should be continuous only, since `λ(diag(eᵗ,e⁻ᵗ)) = diag(|t|,−|t|)` is not differentiable at `t = 0`; affects nothing.
- **Error** in Qui02 at §II.2.5, author's copy, printed p. 15: the source says the Cartan projection is real analytic over ℝ or ℂ; it should be continuous only, since `μ(diag(eᵗ,e⁻ᵗ)) = diag(|t|,−|t|)` is not differentiable at `t = 0`; affects nothing.

## For the human reviewers

- **Not tested:** Knapp2002 supplies the largest share of background citations; its text remains uncertified. Wording of the changed passages was checked against Kostant1973 and Qui02, and no layer arrangement changed.
