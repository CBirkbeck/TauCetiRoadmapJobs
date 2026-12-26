# Review of CrossedModuleHomotopyStateSums (pull request #6715 at 4982587)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the 65 changed lines introduce no new defect. The compiled Python caches are no longer tracked, and the `χ = (1 → G)` specialisation now has one owner, GradedCentresAndHQFTComparison §3.3, stated consistently here and at that roadmap's open head. There is one small correction (two source locators of §3.1 now point at material the section no longer states) and no format note; the two credit lines remain for a human to decide.

## C01 — The source line of §3.1 still cites [SV] Remark 4.11 and §8.8, which belong to the specialisation the section no longer states

The source line of §3.1 (lines 461–462) ends "Remark 4.11, §8.8 and the remark after Theorem 7.1". Remark 4.11 of [SV] is the statement that for injective χ a χ-fusion category is a coker(χ)-fusion category, and §8.8 is the section on aspherical targets: both were the locators of the `χ = (1 → G)` paragraph that this head removes from §3.1 and hands to GradedCentresAndHQFTComparison §3.3 (which cites them on its own source line). A reader who looks them up finds nothing that §3.1 uses. Only the remark after Theorem 7.1, on constant maps, still supports the section's first paragraph. Drop "Remark 4.11, §8.8" from that line; the Scope paragraph and the Turaev–Virelizier reference entry already carry the two locators where they are relevant.

## Previous findings

- R01 — repaired: `.github/scripts/__pycache__/` holds no tracked file at this head, and the pull request's change against main is confined to `TauCetiRoadmap/CrossedModuleHomotopyStateSums/` (three files).
- R02 — repaired: §3.1 no longer states the specialisation; Scope reads "The χ = (1 → G) specialization is owned by GradedCentresAndHQFTComparison §3.3, which consumes §§1.2 and 2.2 here"; that roadmap's §3.3 at its open head says the same and no longer says §3.1 consumes it.

The small corrections and the format note of the previous review are also repaired: the description names three open suppliers, `metadata.toml` has `core = true`, the `RP³` example names the linearized model of §0.2, and the `S¹×S²` tuple is tied to a fixed orientation and ball branch.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 `S¹×S²` labeling relation (reworded) | the four branches at the edge, labels `x, z, y, z⁻¹` in cyclic order | product from the branch `z⁻¹`: `z⁻¹xzy`; another start or orientation gives a conjugate or inverse, value 1 unaffected | consistent with the edge equation of 0.3 | none |
| 3.1 `RP³` example, linearized model of §0.2 pushed to `C₂ → 1` | `E = C₂`, `H = C₂×C₃`, `ψ = id`, `ϕ` trivial | `ker ψ ∩ ker χ = 1`; `d_φ = 6/1 = 6`; `Bχ ≃ BC₃`, one pointed class, `π₁(Map_*(RP³,BC₃)) = 1`; null class: `6⁻¹ · |H¹(RP³;C₂)| / 1 · 1 = 2/6 = 1/3`; other class: no lift, 0 | agrees | none |
| 3.1 χ-vect formula, lift set `[M,BH]_*` | `H = C₂×C₃`, `M = RP³`; ClassifyingSpaces §§1.1–1.3 | `[M,BH]_* ≅ Hom(π₁M,H)`: `Hom(C₂,C₂×C₃)` has 2 elements; supplier proves existence (1.1) and pointed uniqueness (1.2–1.3) for aspherical targets, any group | supplier covers the new stated use | none |
| 3.1 Check vs 1.2 after the removal | `(C₂ → 1)`-vect over ℚ, `S¹×S²` | null class `2·2⁻¹·1 = 1`, nonzero class 0; does not use the removed paragraph | consistent | none |
| Scope: `χ = (1 → G)` ownership | this head vs GradedCentresAndHQFTComparison §3.3 at its open head | here: no target; there: `[Σ,B(1→G)]_σ ≅ [Σ,BG]_*`, bordism equivalence, input identification, needs `§§1.2, 2.2` only | one owner, no cycle | none |

The rows for the untouched statements stand as in the previous review, of `83f442f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | TuraevViroStateSum §§1.1–1.2 | yes (open, at its head) | yes | ungraded contraction, move identities, sphere value; unchanged use |
| 3.1 | ClassifyingSpaces §§1.1–1.3, 2.2 | yes (main) | yes | 1.1 existence, 1.2–1.3 pointed uniqueness of maps into an aspherical space: the lift set `[M,BH]_*`; 2.2 cohomology of `BG` |
| 3.1 | AlgebraicTopology §§4.1–4.3, 8.8, 8.10–8.11 | yes (main) | yes | cellular chains, classifying spaces, representability, mapping spaces |
| 3.1 | TuraevViroStateSum §§2.1–2.3 | yes (open, at its head) | yes | target of the constant-map comparison |
| 3.1 | CohomologyOfGroups §6.1 | yes (main) | yes | normalized cochains |

- Source locators checked against the text this round: 2 in [SV] arXiv v3 (Remark 4.11, the heading of §8.8), for C01; the others stand as checked at the previous head.
- Cross-roadmap text opened this round: GradedCentresAndHQFTComparison (Summary, §3.3, Scope, supplier contract) at its open head; ClassifyingSpaces §§1.1–1.3 and the headings of AlgebraicTopology §§8.8, 8.10, 8.11 on main.
- Automatic checks: all passed. Dependency check: `depcheck: 144 roadmaps, 717 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the three open suppliers (GrCategoriesAndCrossedModules, HigherGroupoidClassifyingSpaces, TuraevViroStateSum) read at their heads.
- Elaboration of `Suggested.lean` (unchanged since the previous head): one warning, the `sorry` of `degree_unique`.
- Pull request text read against this head: the title and description agree with it (new roadmap, three open suppliers, the specialisation owned by GradedCentresAndHQFTComparison §3.3).
- Filed text: none found.

Overlap check: read TuraevViroStateSum, GradedCentresAndHQFTComparison, TuraevViroCentreComparison, GrCategoriesAndCrossedModules, HigherGroupoidClassifyingSpaces; the `χ = (1 → G)` specialisation and the `G`-skeleton state sum are GradedCentresAndHQFTComparison §3.3's, and this roadmap states neither; the classifying space of a categorical group is HigherGroupoidClassifyingSpaces'; the monoidal quotient groupoid is GrCategoriesAndCrossedModules §2.1's; the ungraded skeleton, contraction and cylinder theory is TuraevViroStateSum's; each is cited, none shared.

Source independence: changed passages only: 3 passages compared with 1 source ([SV]), none shared; largest share [SV], as in the previous review; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: The headline targets are Theorems 7.1, 7.2 and 9.5 of Sözer–Virelizier (2023), which extend the state-sum HQFT of Turaev–Virelizier (2012) from aspherical targets to homotopy 2-types; rests on [SV] §§7.1, 7.9, 8.8 and 9.7 as read.

Scope: mainstream mathematics — Sözer–Virelizier, Advances in Mathematics 428 (2023), article 109155 (Crossref record of DOI 10.1016/j.aim.2023.109155; text read on arXiv, v3) carries all headline targets; Turaev–Virelizier, Internat. J. Math. 23 (2012), as listed in its bibliography. The pull request's author is not an author of either.

## Filed text

Filed text: none found.

## Not verifiable

- Turaev–Virelizier, *On 3-dimensional homotopy quantum field theory, I* (Internat. J. Math. 23, 2012): not read; it is used here only through its restatement in [SV].
- The body of [SV] §8.8 was not reread this round (its heading and Remark 4.11 were); the previous review read it.

## Source issues

- **Misprint** in [SV] (arXiv:2207.06534v3) at Lemma 9.4, printed p. 68: the source says the first factor of the gluing sum carries the colourings `(d, d₀)`; it should be `(d, d₁)`, the outgoing colouring of `Σ₁`, as the stated codomain `H(Σ₁,d₁)` requires; affects nothing.

## For the human reviewers

- The README ends with "Prepared aided by Muse Spark and Codex." (line 607) and the module docstring of `Suggested.lean` carries an author line with an e-mail address (line 33); whether such lines belong in roadmap files is a maintainer's decision.
