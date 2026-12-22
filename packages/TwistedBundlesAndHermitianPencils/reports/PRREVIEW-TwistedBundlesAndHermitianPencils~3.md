# Review of TwistedBundlesAndHermitianPencils (pull request #7673 at 2c3f882)
**Verdict:** accepted

**Summary.** Accepted for human final approval: no finding. The folder is unchanged since the review of `825b153`; the two supplier sections it cites (GroupSchemesOverABase §4.10, SchemeAndStackFoundations §2.26) changed only in their routes and by one added Lean statement, and still state what §§0.1 and 1.1–1.3 use. The earlier correction to the description is applied. One small correction to the description remains (its validation sentence says nothing changes outside the folder), no format notes, and nothing new for a human to decide; the deferred finding D01 stands.

## Deferred findings

- D01 — stands

## C01 — The description's validation sentence says the diff touches nothing outside the roadmap folder

A reader of the Validation paragraph is told that the diff outside the roadmap folder “has 0 path(s)”, while the paragraph two above it lists supplier additions, so the description contradicts itself and the head. Against the base, the pull request changes three files outside `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/`: `TauCetiRoadmap/GroupSchemesOverABase/README.md` (74 lines, §4.10), `TauCetiRoadmap/GroupSchemesOverABase/Suggested.lean` (37 lines: the three declarations of §4.10, `surjective_zsmul_id`, `etale_zsmul_id` and `exists_comp_zsmul_id_eq`) and `TauCetiRoadmap/SchemeAndStackFoundations/README.md` (101 lines, §2.26).

Replace the clause by: “outside the roadmap folder the diff changes only `TauCetiRoadmap/GroupSchemesOverABase/README.md` and `Suggested.lean`, where it adds §4.10 and its three declarations, and `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, where it adds §2.26”. The “Supplier additions” paragraph would then also be exact if “new sections at the end of a layer” read “new sections at the end of a layer, with the Lean statements of §4.10”.

## Previous findings

- R01 — not repaired: deferred (D01)
- Earlier C01 — repaired: the description now reads “whose kernel, when H²(X, ℤ_ℓ(1)) is finitely generated, is the saturated ℤ_ℓ-span of Chern classes (stated in a new section, SchemeAndStackFoundations §2.26)”.

## Verified sound

| statement | instances tried | left side computed | right side computed | result | change |
|---|---|---|---|---|---|
| 0.1, use of GroupSchemesOverABase §4.10 (`exists_comp_zsmul_id_eq`, added since `825b153`) | 𝔾_m over ℂ, n = 2, x = −1 | y = i, y² = −1 | x = −1 | every point an n-th multiple; G⁰(k) n-divisible as 0.1 uses | none |
| same, invertibility of n | 𝔾_a over F̄_p, n = p, x = 1 | [p]y = 0 for all y | x = 1 ≠ 0 | fails; excluded by (n : k) ≠ 0 in the statement | none |
| same, algebraic closedness | 𝔾_m over ℝ, n = 2, x = −1 | y² > 0 | −1 | fails; excluded by `IsAlgClosed k` | none |
| 1.2, use of SchemeAndStackFoundations §2.26 (plain versus derived limit, sentence added since `825b153`) | Spec ℝ, ℓ = 2, i = 2 | H¹(ℝ, μ_(2ⁿ)) = ℝ×/(ℝ×)^(2ⁿ) = ℤ/2, transitions the identity, lim¹ = 0 | plain lim H²(μ_(2ⁿ)): each ℤ/2, transitions 0, limit 0 | derived and plain limits agree; 1.2 is about the plain limit throughout | none |
| 0.1 Lean target `exists_pow_eq_pow_of_numericallyTrivial` | elaborated unchanged | file identical to `825b153` | `sorry` the only warning | agrees | none |

The rows for the untouched statements stand as in the previous review, of `825b153`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | GroupSchemesOverABase §§4.6, 4.10 | yes | yes | §4.10 at this head: G(k) n-divisible for G connected, commutative, locally of finite type over algebraically closed k, n invertible; now also a Lean statement |
| 0.1 | SchemeAndStackFoundations §§2.11, 2.26 | yes | yes | §2.26 at this head: `kummer_transition`; added sentence concerns only the derived limit |
| 1.1 | SchemeAndStackFoundations §§2.1, 2.11, 2.22, 2.26 | yes | yes | unchanged statements |
| 1.2 | SchemeAndStackFoundations §2.26 | yes | yes | limit sequence, strictness, finiteness: statements unchanged |
| 1.3 | SchemeAndStackFoundations §2.26 | yes | yes | kernel of κ under finite generation: unchanged |

- Change since `825b153`: 0 lines in the folder; outside it, 39 insertions and 13 deletions in the two supplier folders (route of GroupSchemesOverABase §4.10, one Lean declaration there, one sentence of SchemeAndStackFoundations §2.26), all read.
- Description checked sentence by sentence against the head: the nine supplier roadmaps are all on main and are the ones the README cites; the three further roadmaps named are the README's (lines 7, 146, 1036–1037); §2.26 is cited in the Conventions, §§0.1, 1.1–1.3, 4.3, the Dependencies of Layers 0 and 1, Scope and ownership and the supplier contracts, as stated; the other two open pull requests add a §2.26 on the subjects stated (étale direct images along integral morphisms with §§2.27–2.29; the two-lattice sequence); the manuscript is the one dated 19 December 2026; the summary block opens with the end goal as the README's Summary gives it.
- Automatic checks: all passed at this head; none set aside. Rerun here: `depcheck: 77 roadmaps, 276 edges, 0 problem(s)`; `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration of `TauCetiRoadmap/TwistedBundlesAndHermitianPencils/Suggested.lean`: succeeds, `sorry` at line 65 the only warning.
- No change outside the three folders named as this pull request's own; `metadata.toml` has `topic = "math.AG"` and `core = true`; no unit of this folder changes a fingerprint.
- Overlap check: read AlgebraicModuliForArithmeticGeometryPartII, PurityForFlatCohomology, DynamicalDegreesOfRationalMaps, RankGapsOnThickCrosses and RankGapsOnThickCrossesPartII (their additions to SchemeAndStackFoundations); nothing shared beyond the id 2.26, which three open pull requests add to SchemeAndStackFoundations: the second to merge renumbers its addition and its citations, as the description already says.
- Filed text: none found.

Source independence: changed passages only; the folder has none, so no new comparison was due. The previous review's result stands: 20 passages compared with 3 sources (KLE05, OAI26TCD, OAI26lib), none shared; largest share OAI26lib, 14 of 22 locators; contents compared with OAI26lib and OAI26TCD §3: independent.

Research link: OpenAI (2026), Lemma 3.1 and Theorem 3.11 of OAI26TCD, and OAI26lib's `strong_of_bound` connect these reductions to the divisor Tate conjecture. The README names the planned function-field BSD continuation. Kleiman (2005), §§5–6, supplies the Picard-scheme background. This records the sources and motivation, not an unconditional proof of Excl(p).

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the publication, personal-mathematics and fit tests for OAI26lib's surface targets and notions. The field is arithmetic algebraic geometry; the Picard background is KLE05, arXiv math/0504020v1. OpenAI and Kleiman do not match CBirkbeck. Native proper schemes, Picard classes and numerical triviality supply the lowest rung.

## Filed text

Filed text: none found.

## Not verifiable

- OAI26lib was not rebuilt against these pins (as in the previous review).
- DivisorClassesOnSurfacesOverFiniteFields is described as planned; no text of it exists to check the later deduction the description names.

## Source issues

- none

## For the human reviewers

- none
