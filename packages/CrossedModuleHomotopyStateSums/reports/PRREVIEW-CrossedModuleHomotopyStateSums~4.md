# Review of CrossedModuleHomotopyStateSums (pull request #6715 at 83f442f)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings, neither about a stated theorem. The last commit adds eight compiled Python cache files under `.github/scripts/__pycache__/`, outside the roadmap folder; and the `χ = (1 → G)` specialisation (the comparison `Bχ ≃ BG`, the equivalence of bordism categories, the identification of the graded input) is a target both of §3.1 here and of GradedCentresAndHQFTComparison §3.3, each claiming it. The three findings of the previous review are repaired and the mathematics of this head was found sound. There are three small corrections and one format note, none blocking; two credit lines are left for a human to decide.

## R01 (P2) — The pull request commits eight compiled Python cache files outside the roadmap folder

The last commit (83f442f, "Remove the reverse dependency on GradedCentresAndHQFTComparison") adds `.github/scripts/__pycache__/gen_goals.cpython-312.pyc`, `gen_goals.cpython-39.pyc`, `gen_umbrella.cpython-312.pyc`, `gen_umbrella.cpython-39.pyc`, `roadmap_ids.cpython-312.pyc`, `roadmap_ids.cpython-39.pyc`, `section_fingerprints.cpython-312.pyc` and `section_fingerprints.cpython-39.pyc`. They are tracked at the head (`git ls-tree -r HEAD .github/scripts/__pycache__` lists all eight; `origin/main` has none) and `git diff --stat origin/main...HEAD` shows them as the only change outside `TauCetiRoadmap/CrossedModuleHomotopyStateSums/`. They are by-products of running the repository's scripts locally, belong to no roadmap, and would be merged into the shared tooling directory.

The smallest change: `git rm --cached -r .github/scripts/__pycache__` and commit, so that the pull request changes only its own folder.

## R02 (P2) — The `χ = (1 → G)` specialisation has two owners: §3.1 here and GradedCentresAndHQFTComparison §3.3

Section 3.1 (lines 408–416) asks to "construct the comparison Bχ ≃ BG and the equivalence of χ-surfaces/bordisms with pointed surfaces/bordisms carrying pointed maps to BG", to compare the filtered homotopy relation with pointed homotopy, and to compare the graded input with spherical `G`-fusion categories. GradedCentresAndHQFTComparison §3.3 (open, #6725 at 274c0d9, `TauCetiRoadmap/GradedCentresAndHQFTComparison/README.md` lines 512–518) states the same three targets, `[Σ,B(1→G)]_σ ≅ [Σ,BG]_*` with "the compatible bordism-category equivalence" and the identification of the χ-fusion input with the spherical `G`-fusion input, and opens with "This section owns the entire χ-specialization/K(G,1) comparison". Its supplier contract (lines 732–733) still says that the aspherical-comparison section of this roadmap "consumes this result", which this head no longer does. An implementer of either roadmap would build the same equivalence of bordism categories, and neither text cites the other for it. The Scope paragraph here (lines 501–504) hands that roadmap only the separately constructed `G`-skeleton state sum and its comparison with §3.1, so the two texts disagree on who owns the specialisation itself.

One owner is needed, and this roadmap is the supplier (that roadmap needs §§1.2 and 2.2 of this one), so the natural owner is §3.1. The smallest change: add to the Scope paragraph one sentence saying that §3.1 owns `Bχ ≃ BG`, the equivalence of χ-bordisms with pointed `BG`-bordisms and the identification of the input for `χ = (1 → G)`, and in #6725 replace the restatement in §3.3 by the citation `CrossedModuleHomotopyStateSums §3.1`, keeping there only the comparison with the `G`-skeleton state sum; this is possible now that §3.1 does not depend on that roadmap. If the author prefers the other direction, the first paragraph of §3.1 and the last sentence of the Summary go, and Scope says so; one of the two must be chosen in both pull requests.

## C01 — The description counts four open suppliers and names three

The description says the section check "reports only unresolved references to the four open suppliers", while its dependency paragraph and its depends-on block name three (GrCategoriesAndCrossedModules, HigherGroupoidClassifyingSpaces, TuraevViroStateSum), which is what the README's `*Needs:*` lines cite at this head. Write "the three open suppliers".

## C02 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.GT"`. The roadmap is topology (state-sum invariants of 3-manifolds with maps to a 2-type), and its nearest neighbours, TuraevViroStateSum (open, #6681) and KhovanovHomology on main, both carry `core = true` after the same topic. Without the key, workers that choose core roadmaps pass this one over. Add the line `core = true`.

## C03 — The `RP³` example does not say which category the value 1/3 belongs to

In §3.1 (lines 460–463) the example is given by the crossed modules and "the push-forward to χ' : C₂ → 1", with value 1/3 on the null class. The value depends on the category pushed forward: [SV] Example 7.10 takes the linearized model `kG_χ` (§0.2 here, `D = 1`, invariant 1 on every class), for which Theorem 7.2 gives `6⁻¹ · |H¹(RP³;C₂)| / 1 · 1 = 2/6 = 1/3`. Say "the push-forward of the linearized model of §0.2", so that the example can be stated without the source open.

## N01 — The tuple `(x,y,z,e)` of the `S¹×S²` skeleton is tied to conventions the text does not give

In §1.2 (lines 302–304) the relation `χ(e) = z⁻¹xzy` holds for one choice of the oriented edge, its ball branch and the region orientations ([SV] Example 7.2 fixes them by a picture). The stated result, value 1 for every labeling, does not depend on the choice; a clause such as "for a fixed orientation of the edge and choice of adjacent ball" would make the relation checkable.

## Verified sound

Findings of the previous review (at 0d8b1f1):

- R01 (value 1 on `S¹×S²` for every class): repaired. §1.2 now reads "Prove `Z_C(S¹×S²,g_ℓ) = 1` for every such ℓ … no value is asserted for other classes", and the Check of §3.1 computes 0 on the nonzero class for `(C₂ → 1)`-vect.
- R02 (finite `E`, `H`; a field in Layer 0): repaired. Conventions: "arbitrary groups E and H … Finiteness is imposed only where it is used", "Layer 0 works over a nonzero commutative ring k"; both Lean declarations take `[CommRing k]`. The ownership question it raised is partly answered and is R02 above.
- R03 (two owners of `Bχ`): repaired. §0.3 takes `Bχ` from HigherGroupoidClassifyingSpaces §§1.1–1.4 and keeps `BH`, the filtration and the relative boundary comparison.
- C01 (EGNO §8.27.4): repaired, the citation is gone. C02: repaired, the docstring names the three headlines and marks `degree_unique` as a sanity check. C03: repaired ("Lemmas 3.1(ii) and 3.2", "Remark 4.11, §8.8").
- N01, N02, N03: repaired (formulas in code spans, no pull-request numbers or hashes in the README, namespace `TauCetiRoadmap.CrossedModuleHomotopyStateSums`, `TauCeti.` prefixes, README names both declarations).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 Hom grading, composition degree | [SV] §3.2 vs `comp_mem` | `f ≫ g ∈ piece (d*e)` for `f` of degree `e`, `g` of degree `d`; README "degree de" | agree | none |
| 0.1 degree uniqueness (`degree_unique`) | zero map; nonzero `f` in two pieces | `single e f − single d f` sums to 0, `direct` gives `f = 0`; zero lies in every piece | true; not closed by `simp_all`, `aesop`, `rfl` | none |
| 0.1 simple objects, Lemma 3.1(ii), 3.2 | [SV] §3.1, Lemmas 3.1, 3.2 | simple: End free of rank 1 on the identity; `Hom^e(i,j)` free of rank 1 iff `i ≅_e j`, else 0; action of `E` on `I` | agree | none |
| 0.1 `e`-direct sum | [SV] §3.4(a)–(d) | `p_a` degree `e⁻¹`, `q_a` degree `e`, `Σ q_a p_a = id`, `p_a q_b = δ` | agree | none |
| 0.2 tensor degree law | `S₃ → S₃`, `x = 1`, `e = (12)`, `f = (123)` | source object: `(12)(123)`; target object: `(12)·((12)(123)(12)) = (123)(12)`; differ | Check true | none |
| 0.2 linearized model | [SV] §2.4, 4.12; GrCategoriesAndCrossedModules §2.1 | composition `fe`, tensor `e(x ▷ f)` on both sides; `D = 1` | agree | none |
| 0.3 `Bχ` and its homotopy groups | HigherGroupoidClassifyingSpaces §§1.1–1.4 with GrCategoriesAndCrossedModules §2.1 | `π₁` = iso classes = coker χ, `π₂` = Aut(unit) = ker χ, `π₃ = 0` (§1.4), `π_n = 0`, `n ≥ 4` (§1.3) | supplied | none |
| 0.3 gauge group, action | [SV] §6.3, (23)–(24) | set `Map(Ball(P),H) × Map(Reg(P),E)`; action defined on χ-labelings only, as README says | agree | none |
| 0.3 lens-space Check | `H = C₂` acting on `E = C₃` by inversion, trivial χ, `p = 2` | `χ(e) = 1 = h²` holds, `h ▷ e = e⁻¹ ≠ e` | Check true | none |
| 1.1 opposite cyclic set | cyclic set `s₁ < … < s_n` | `χ(β(succ s)⁻¹)` is the reversed product starting at `s₁`; pointwise inverse starts at `s_n` | Check true | none |
| 1.2 closed invariant, Theorem 7.1 | [SV] (27), §7.1 | `D^(−b(P)) Σ_c ∏ d^Euler Contr`; `I_h` finite, `D` invertible, any `E`, `H` | agree | none |
| 1.2 `S¹×S²` on the classes `g_ℓ` | [SV] Example 7.2; edge equation of 0.3 on the four branches | `D⁻² Σ d_i d_j N = D⁻¹ Σ_{k∈I_z} d_k² = 1` by Lemma 4.1 and (8); branches `x, z, y, z⁻¹` give `χ(e) = z⁻¹xzy` | true | N01 |
| 1.2 vs 3.1 Check, `(C₂ → 1)`-vect over ℚ | both classes of `H²(S¹×S²;C₂) = C₂` | null: `2 · 2⁻¹ · 1 = 1`; nonzero: lift set empty, 0; every `g_ℓ` is null on `{q}×S²` (image in `BH`), so is the null class | consistent | none |
| 1.2 `S³` | `[S³,Bχ]`, `π₃(Bχ) = 0` | constant class only; `TV_{C¹₁}(S³) = D⁻¹` | true | none |
| 2.2 normalization and gluing | [SV] (38), Lemma 9.4 | `D^v(σ₁) d(d₁)⁻¹ Υ(…)`; first factor `A(ξ₁;d,d₁)` has codomain `H(Σ₁,d₁)` | README correct | source issue |
| 2.2 HQFT, Theorem 9.5 | [SV] §9.7 | `V(Σ) = im p_Σ`; independent of `I`; closed scalars equal §1.2 | agree | none |
| 3.1 `χ = (1 → G)` | [SV] §8.8, remark after Theorem 7.1 | `B(1→G) = BG`, `[Σ,B(1→G)]_σ = [Σ,BG]_*`, equivalent bordism categories, any `G` | true; two owners | R02 |
| 3.1 constant maps | trivial labeling `α = 1`, `β = 1` | colours in `I₁`, spaces `Hom¹`, same `D`: the state sum of `C¹₁` term by term | true | none |
| 3.1 push-forward, `d_φ` | χ injective on ker ψ, image in ker ϕ | `|ker ψ|` divides `|ker ϕ|`, so `d_φ ∈ ℤ₊`; `D_{φ_*C} = d_φ D_C` ([SV] §7.9) | agree | none |
| 3.1 Theorem 7.2 | [SV] §7.9, Theorem 7.2 | ψ, ϕ onto, ker ψ ∩ ker χ = 1, ker ϕ, ker χ' finite, cardinalities and `D_C` invertible; pointed classes, connected `M` | agree | none |
| 3.1 χ-vect, Example 7.11 | [SV] 4.15, 7.11; `E` finite, `H` arbitrary, characteristic 0 | product `(xy, e(x ▷ f))`, ker ϕ ≅ `E`, `d_φ = |E|`; value `|π₁(Map_*)| · |E|⁻¹ · #lifts` | agree | none |
| 3.1 `RP³` | `A = C₂`, `G = C₃`, `C = kG_χ` | `d_φ = 6`; null class `|H¹(RP³;C₂)| · |H¹(RP³;C₃)| / 6 = 2/6 = 1/3`; other class 0 | agree | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | GrCategoriesAndCrossedModules §2.1 | yes (open, #6630) | yes | tensor `(h,g)⊗(k,g') = (h(g·k),gg')`, coker and kernel identifications, induced monoidal functors |
| 0.2 | PivotalSpherical §§2.1, 3.1–3.3 | yes (main) | yes | traces over a commutative ring, pairings, split-simple families |
| 0.3 | HigherGroupoidClassifyingSpaces §§1.1–1.4 | yes (open, #6817) | yes | nerve, one vertex, functoriality (1.1); realization and `π_n`, `n ≥ 4` (1.2–1.3); categorical-group case with `π₃ = 0` (1.4) |
| 0.3 | GrCategoriesAndCrossedModules §2.1 | yes | yes | the monoidal groupoid the nerve is applied to |
| 0.3 | TuraevViroStateSum §0.2 | yes (open, #6681) | yes | realized skeletons and primary moves |
| 0.3 | AlgebraicTopology §§4.7, 8.1–8.2 | yes (main) | yes | realization, relative homotopy groups |
| 1.1 | DiagrammaticCoherence §§4.1, 5.1 | yes (main) | yes | pivotal evaluation, planar isotopy |
| 1.1 | TuraevViroStateSum §0.1 | yes | yes | ungraded cyclic spaces and pairings |
| 1.1 | PivotalSpherical §§2.1, 3.1–3.3 | yes | yes | applied to `C¹` |
| 1.2 | TuraevViroStateSum §§1.1–1.2 | yes | yes | contraction, move identities, sphere value |
| 2.1 | TuraevViroStateSum §2.1 | yes | yes | boundary tensors and bordism gluing |
| 2.1 | GeometricTopology §§1.1, 1.3, 11.2–11.3 | yes (main) | yes | collars, gluing, PL and smooth comparison |
| 2.1 | AlgebraicTopology §4.5 | yes | yes | homotopy extension |
| 2.2 | TuraevViroStateSum §§2.2–2.3 | yes | yes | cylinder projectors and their images, TQFT |
| 3.1 | ClassifyingSpaces §§1.1–1.3, 2.2 | yes (main) | yes | pointed aspherical comparison, `Hⁿ(BG;M) ≅ Hⁿ(G,M)` |
| 3.1 | AlgebraicTopology §§4.1–4.3, 8.8, 8.10–8.11 | yes | yes | cellular chains, representability, mapping spaces |
| 3.1 | TuraevViroStateSum §§2.1–2.3 | yes | yes | target of the constant-map comparison |
| 3.1 | CohomologyOfGroups §6.1 | yes (main) | yes | normalized cochains |

- Source locators checked against the text at this head: 24 in [SV] arXiv v3 (§§2.4, 3.1, 3.4, Lemmas 3.1, 3.2, Examples 4.13, 4.15, §6.3 with (23)–(24), Lemma 6.1, Theorem 7.1 and the remark after it, Examples 7.2, 7.3, 7.10, 7.11, §§7.8–7.9, Theorem 7.2, (28), §8.8, Lemma 9.4, Theorem 9.5, §9.8); the other locators stand as checked at the previous head, whose passages are unchanged.
- Cross-roadmap citations resolved: 35 section citations in 9 roadmaps (6 on main, 3 open at their heads), all found.
- Dependency check: `depcheck: 103 roadmaps, 446 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line), the three open suppliers read at their heads.
- Elaboration of `Suggested.lean`: one warning, the `sorry` of `degree_unique`. Elaborated types of both declarations compared with §0.1: `[CommRing k]`, no binder lost. Probe on a copy: `first | simp_all | aesop | rfl` leaves `degree_unique` open.
- Headlines: closed invariant (§1.2, Theorem 7.1), HQFT (§2.2, Theorem 9.5), transfer formula (§3.1, Theorem 7.2); none statable at the pins (no realized skeletons, `Bχ`, bordism category), each named in the module docstring with what it lacks.
- Downstream use: [SV] Theorem 9.5, 6 clauses: crossed module → `TauCeti.CrossedModule`; spherical χ-fusion `C`, `D` invertible → §§0.1–0.2; `Bχ` → HigherGroupoidClassifyingSpaces §§1.1–1.4, its filtration → §0.3; χ-bordism category → §2.1 with TuraevViroStateSum §2.1; state spaces → §2.2 with TuraevViroStateSum §2.2; symmetric strong monoidal functor to `ModuleCat k` → Mathlib.
- Downstream use: [SV] Theorem 7.1, 4 clauses: `(M,g)`, `g ∈ [M,Bχ]` → §0.3; χ-skeleton of `(M,g)` → §1.2 with TuraevViroStateSum §0.2; state sum → §§1.1–1.2; independence → §1.2. [SV] Theorem 7.2, 4 clauses: `φ` with kernel hypotheses → `TauCeti.CrossedModule.Hom`, §3.1; `φ_*C` → §3.1; finite `π₁(Map_*)` → §3.1 with AlgebraicTopology §8.11; sum over lifts → §3.1.
- Filed text: none found.

Overlap check: read TuraevViroStateSum, GradedCentresAndHQFTComparison, TuraevViroCentreComparison, GrCategoriesAndCrossedModules, HigherGroupoidClassifyingSpaces; the classifying space of a categorical group is HigherGroupoidClassifyingSpaces' and is cited; the monoidal quotient groupoid is GrCategoriesAndCrossedModules §2.1's and is cited; the ungraded skeleton, contraction and cylinder theory is TuraevViroStateSum's and is cited; the `χ = (1 → G)` specialisation is shared with GradedCentresAndHQFTComparison §3.3 (owner to be this roadmap's §3.1, R02), which keeps the `G`-skeleton and graph-coloured state sums.

Source independence: 9 passages compared with 1 source ([SV]), none shared beyond what the mathematics forces (the description of the `S¹×S²` skeleton); largest share [SV], 46 of 47 locators; contents compared with [SV]: independent (its §6 is split between 0.3 and 1.2, its §8 and §§9.1–9.5 are merged in 2.1, §§4.14–4.15, 7.9–7.12 and 8.8 are gathered in Layer 3; the order of Layers 0–2 is forced by the `*Needs:*` lines of 1.1, 1.2, 2.1 and 2.2).

Research link: The headline targets are Theorems 7.1, 7.2 and 9.5 of Sözer–Virelizier (2023), which extend the state-sum HQFT of Turaev–Virelizier (2012) from aspherical targets to homotopy 2-types; rests on [SV] §§7.1, 7.9, 8.8 and 9.7 as read.

Scope: mainstream mathematics — Sözer–Virelizier, Advances in Mathematics 428 (2023), article 109155 (Crossref record of DOI 10.1016/j.aim.2023.109155; text read on arXiv, v3) carries all headline targets; Turaev–Virelizier, Internat. J. Math. 23 (2012), as listed in its bibliography. The pull request's author is not an author of either.

## Filed text

Filed text: none found.

## Not verifiable

- Turaev–Virelizier, *On 3-dimensional homotopy quantum field theory, I* (Internat. J. Math. 23, 2012): not read; it is used here only through its restatement in [SV] (the remark after Theorem 7.1, §8.8, Example 7.11), which was read.

## Source issues

- **Misprint** in [SV] (arXiv:2207.06534v3) at Lemma 9.4, printed p. 68: the source says the first factor of the gluing sum carries the colourings `(d, d₀)`; it should be `(d, d₁)`, the outgoing colouring of `Σ₁`, as the stated codomain `H(Σ₁,d₁)` requires; affects nothing.

## For the human reviewers

- The README ends with "Prepared aided by Muse Spark and Codex." (line 607) and the module docstring of `Suggested.lean` carries an author line with an e-mail address (line 34); whether such lines belong in roadmap files is a maintainer's decision.
