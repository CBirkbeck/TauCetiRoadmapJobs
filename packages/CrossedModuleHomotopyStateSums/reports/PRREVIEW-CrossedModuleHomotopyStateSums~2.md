# Review of CrossedModuleHomotopyStateSums (pull request #6715 at 0d8b1f1)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The closed-invariant section asserts `Z_C(S¹×S²,g) = 1` for every map class, which the roadmap's own χ-vect formula refutes; the standing hypotheses (finite `E`, `H`, a field) are narrower than the source supports, and this already makes another open roadmap rebuild the arbitrary-`G` state sum; and the classifying space of the crossed module's 2-group is built both here and in HigherGroupoidClassifyingSpaces. There are three small corrections and three format notes, none blocking. Nothing beyond a credit line is left for a human to decide.

## R01 (P1) — `Z_C(S¹×S²,g) = 1` does not hold for every target map class

Section 1.2 (lines 259–260) asks to prove "Z_C(S¹×S²,g) = 1 for every target map class g under the stated input hypotheses". An implementer would be asked to prove a false statement, and the roadmap's own Layer 3 contradicts it.

Take `χ = (C₂ → 1)` and `C = χ-vect` over ℚ (section 3.1; [SV] Example 4.15): a spherical χ-fusion category with `D = |E| = 2 ≠ 0`. Here `Bχ = K(C₂,2)`, `BH` is a point, and `[S¹×S²,Bχ] = H²(S¹×S²;C₂) = C₂`. For the nonzero class `g` the lift set `{l ∈ [M,BH]_* : i∘l = g}` in the formula of section 3.1 (lines 372–373) is empty, so `Z_{χ-vect}(S¹×S²,g) = 0`; this is [SV] formula (31). For the null class the same formula gives `|H¹(S¹×S²;C₂)|·|E|⁻¹·1 = 2·½·1 = 1`. The source does not claim more: [SV] Example 7.2 computes the value 1 only for the classes `g_ℓ` represented by a χ-labeling of its one-vertex skeleton, which has an annulus region, and Lemma 6.1 gives surjectivity onto map classes only for disk regions (the Check of 0.3 says the same).

The smallest change: replace "for every target map class g" by "for every class represented by a χ-labeling of the one-vertex skeleton of [SV] Example 7.2", and add the instance above as a negative-control Check (value 0 on the nonzero class of `H²(S¹×S²;C₂)` for `(C₂ → 1)`-vect).

## R02 (P2) — The standing hypotheses are narrower than the source: finite `E` and `H` everywhere, and a field where a commutative ring suffices

The Conventions (lines 25–26) fix "finite groups E,H" for every layer, and Scope (line 425) puts "general infinite crossed modules" outside. [SV] assumes no finiteness for anything in Layers 0–2: §3 takes any group `E`, §4 any crossed module, and Lemmas 6.1 and 6.4, Theorem 7.1 and Theorem 9.5 are for an arbitrary crossed module with each `I_h` finite (all sums are over colourings of finitely many regions by the finite sets `I_h`). Finiteness enters only in section 3.1's material: `ker ϕ` and `ker χ'` finite for the push-forward and Theorem 7.2 ([SV] §§4.14, 7.9), `E` finite for χ-vect (§4.15), the crossed module finite for Example 7.11. As written, the `χ = (1 → G)` specialisation gives the `G`-fusion state-sum HQFT for finite `G` only, whereas the remark after [SV] Theorem 7.1 recovers it for every group `G`. The cost is visible already: GradedCentresAndHQFTComparison §3.3 (open, #6725, `TauCetiRoadmap/GradedCentresAndHQFTComparison/README.md` lines 358–394) constructs the `G`-skeleton state sum and its cylinder-image spaces a second time for arbitrary `G`, giving as its reason that this roadmap's "finiteness hypotheses do not supply this arbitrary-G extension".

The same holds for the coefficients in Layer 0. [SV] §§3–4 work over a commutative ring with Hom modules free of finite rank and `dim(C¹₁)` invertible; PivotalSpherical §§2.1 and 3.1–3.3, cited by 0.2, are stated over a commutative ring; and `HomGrading` in `Suggested.lean` elaborates unchanged with `[CommRing k]` in place of `[Field k]` (tried on a copy). Nothing in 0.1 or 0.2 divides.

The smallest change: delete "finite groups E,H" from the Conventions and state finiteness where it is used (in 3.1: `ker ϕ` and `ker χ'` finite with cardinalities nonzero in `k`, `E` finite for χ-vect, `E` and `H` finite for the Example 7.11 formula); drop "general infinite crossed modules" from the exclusions; state Layer 0 over a commutative ring (free finite-rank Hom modules, `D` invertible) with `[CommRing k]` in the two Lean declarations; and say in one sentence that Layers 1–2 take a field because TuraevViroStateSum does. Then say in Scope which of this roadmap and GradedCentresAndHQFTComparison §3.3 owns the graph-free `G`-state sum.

## R03 (P2) — The classifying space of the crossed module's 2-group and its homotopy groups have two owners

Section 0.3 (lines 139–144) constructs `Bχ` "from the crossed module's strict 2-group nerve" and proves `π₁ ≅ coker χ`, `π₂ ≅ ker χ`, `π_n = 0` for `n ≥ 3`; Scope (lines 413–414) claims "the finite crossed-module classifying-space comparison". HigherGroupoidClassifyingSpaces (open, #6817, `TauCetiRoadmap/HigherGroupoidClassifyingSpaces/README.md`) owns the geometric nerve of a monoidal bigroupoid, its realization and normalized `π₁`–`π₃` (§§1.1–1.3, lines 101–152), the categorical-group truncation (§1.4, lines 153–167), and states that "The discrete group, K(A,3) and ordinary categorical-group cases are constructed in the layers" (lines 234–235). Applied to the monoidal groupoid of GrCategoriesAndCrossedModules §2.1, whose components and unit automorphisms that section identifies with `coker ∂` and `ker ∂`, this is the same space with the same three statements. Neither roadmap cites the other, so two constructions of one object would be formalised.

What is special to this roadmap is the rest of 0.3: the subcomplex `BH` containing all 1-cells, the filtration `{∗} ⊂ BH ⊂ Bχ`, and the identification of `π₂(Bχ,BH) → π₁(BH)` with `χ`. The smallest change: cite HigherGroupoidClassifyingSpaces §§1.1–1.3 on the `*Needs:*` line of 0.3 for the nerve, its realization and the absolute homotopy groups (it is an open new roadmap with no dependence on this one, so it becomes a third open supplier named in the description), keep the filtration and the relative comparison as this section's targets, and adjust the Scope sentence. If the author prefers this roadmap as owner of the categorical-group case, the citation goes the other way; one of the two must be chosen.

## C01 — EGNO §8.27.4 does not contain the state-sum HQFT it is cited for

Scope (line 423) says the target "covers the state-sum direction of EGNO §8.27.4", and the reference list (lines 509–510) cites that section "for homotopy TQFTs as an application of tensor categories"; the pull request description repeats it. EGNO §8.27.4 (printed pp. 265–266) discusses `G`-extensions of fusion categories as maps `BG → BBrPic(C)` and fully dualizable objects and local field theories; it states no state sum and no homotopy quantum field theory. The `G`-fusion state-sum HQFT is in Turaev–Virelizier 2012 as restated after [SV] Theorem 7.1 and in [SV] §8.8, which the README already cites. Cite those for the `χ = (1 → G)` target and keep EGNO §8.27.4, if wanted, for the classifying-space view of `G`-extensions only.

## C02 — `Suggested.lean` states an API fact rather than a headline, and its docstring names one of the three headlines

The headlines are the closed invariant of 1.2 ([SV] Theorem 7.1), the HQFT of 2.2 (Theorem 9.5) and the transfer formula of 3.1 (Theorem 7.2). None is statable at the pins (no realized skeletons, no `Bχ`, no bordism category), and the docstring (lines 15–21) says so for the HQFT only. `degree_unique` (lines 45–51) is the first consequence of the `direct` field of `HomGrading` (apply it to `single e f − single d f`); it mentions none of the roadmap's deeper objects. It does not close with one tactic (`simp_all` and `aesop` fail on a copy), so it is a fair sanity check of the definition: mark it as one in its docstring, and name the closed invariant and the transfer formula in the module docstring with the carriers each lacks.

## C03 — Two locators point at the wrong item of [SV]

In 0.1 (line 83) the "nonempty homogeneous Hom criterion" is attributed to [SV] Lemma 3.2; Lemma 3.2 is the criterion by a unique `e`-isomorphic representative (equivalently a left `E`-action on `I`), and the statement that `Hom^e(i,j)` is nonzero exactly when `i ≅_e j` is Lemma 3.1(ii). In the Source line of 3.1 (line 403) and in the references (line 504), "Remarks 4.11, 8.8": 4.11 is a Remark, 8.8 is the subsection on aspherical targets. Write "Lemmas 3.1(ii) and 3.2" and "Remark 4.11 and §8.8".

## N01 — TeX-style sub- and superscripts stand outside code spans

Thirteen places (for example `Σ_{i∈I₁} d_i²` at line 45, `N_X^{i,e}` at line 80, the displays at lines 189, 252, 372–373 and 395–396) use `_{…}` and `^{…}` in running text, and the displayed formulas are plain paragraphs. Put each in a code span or an indented code block.

## N02 — Pull-request numbers, commit hashes and inspection notes in the README

Lines 436–437 and 446–447 name pull requests, a head commit and a "contribution receipt"; lines 489–490 a library commit; lines 496–497 and 505 say how the sources were read ("read as actual HTML mathematical text", "not claimed independently inspected"). Name the supplier roadmaps and their sections only, and move the rest to the pull request description.

## N03 — Names in `Suggested.lean` and the README do not meet

The namespace is `CrossedModuleHomotopyStateSums` rather than `TauCetiRoadmap.CrossedModuleHomotopyStateSums`; the README never names `HomGrading` or `degree_unique`; the Tau Ceti names at lines 487–489 lack the `TauCeti.` prefix. The two fields `decomposition` and `direct` of `HomGrading` say that the pieces form an internal direct sum; Mathlib's `DirectSum.IsInternal` (or `DirectSum.Decomposition`) on `piece X Y` would say it with the library's notion, if the author prefers.

## Questions for the author

- After R01: are the classes represented by χ-labelings of the Example 7.2 skeleton exactly those whose restriction to the `S²` factor is null-homotopic? I checked one direction only (the sphere `{q}×S²` meets the skeleton in a circle of the annulus region, so its image lies in `BH`); the converse I did not verify.
- In 0.3 the gauge group is made to act on pre-labelings; [SV] §6.3 defines the action on χ-labelings. Is it intended that formulas (23)–(24) preserve (20)–(22) without 1-sphericity? I expect so (homotopies on the dual 1-skeleton) but did not check the formulas.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 Hom grading, composition degree | [SV] §3.2(b) vs Lean `comp_mem` | source: `Hom^f(Y,Z)×Hom^e(X,Y) → Hom^{fe}`; Lean: `f ≫ g ∈ piece (d*e)` | agree | none |
| 0.1 degree uniqueness | zero map; `f ≠ 0` in two pieces | `single e f − single d f` sums to 0, so `f = 0` by `direct`; zero lies in every piece | true | C02 |
| 0.1 `e`-direct sum, multiplicities | [SV] §3.4(a)–(d), §3.6 | `p_a` degree `e⁻¹`, `q_a` degree `e`; `N = rank Hom^e(i,X) = rank Hom^{e⁻¹}(X,i)` | agree | C03 (Lemma number) |
| 0.2 tensor degree law | `S₃ → S₃` conjugation, `x=1`, `e=(12)`, `f=(123)` | source rule `e(x▷f) = (12)(123)`; target rule `e(χ(e)x▷f) = (123)(12)`; differ | Check true | none |
| 0.2 target degree of `f⊗g` | homogeneous `X,Z` | `|Y||T| = χ(e)|X|χ(d)|Z|`; equals `χ(e(|X|▷d))|X||Z|` by equivariance | consistent | none |
| 0.2 linearized 2-group, `D = 1` | [SV] 4.4, 4.12 | `I_h = {h}`, `d_h = 1`, `I₁ = {1}`, `D = 1`; `End(x) = k[ker χ]` | agree | none |
| 0.2 component dimension | [SV] (8) | `Σ_{I_h} d_i² = D` for every `h` | agree | none |
| 0.3 `Bχ` homotopy groups | [SV] §2.4(i)–(ii); HigherGroupoidClassifyingSpaces §§1.3–1.4 | `π₁ = coker χ`, `π₂ = ker χ`, higher zero; same space in both roadmaps | true, two owners | R03 |
| 0.3 lens-space Check | `H=C₂` acting on `E=C₃` by inversion, trivial `χ`, `p=2` | `χ(e)=1=h²` holds, `h▷e = e⁻¹ ≠ e`; pre-labeling, not full | Check true | none |
| 0.3 labeling equations | [SV] (20)–(22) | README three displayed equations equal (20), (21), (22) | agree | none |
| 1.1 χ-cyclic sets | [SV] (16), (17) | same two equations | agree | none |
| 1.1 opposite label | cyclic set `s₁<…<s_n` | `χ(β(succ s)⁻¹) = α(s₁)^{−ε₁}α(s_n)^{−ε_n}⋯α(s₂)^{−ε₂}`: reversed order from `s₁`; pointwise inverse starts at `s_n` | Check true | none |
| 1.2 state sum (27), Theorem 7.1 | [SV] §7.1; `D` invertible | `D^{−b(P)} Σ_c ∏ d^{Eul} Contr`; README `D ≠ 0` over a field | agree | R02 (generality) |
| 1.2 `S³` | `[S³,Bχ] = π₃ = 0` | constant class only; `TV(S³) = D⁻¹` (TuraevViroStateSum §1.2) | true | none |
| 1.2 `S¹×S²` for every class | `(C₂→1)`-vect over ℚ, `M=S¹×S²` | null class: `2·½·1 = 1`; nonzero class of `H² = C₂`: lift set empty, value 0 | false | R01 |
| 1.2 linearized model gives 1 | [SV] (28) | 1 for all `(M,g)` | agree | none |
| 1.2 moves on labelings | [SV] §6.8 | `T₀`: free `D₊` label and edge label, `D₋` determined; `T₁`: label 1; `T₂`: none; `T₃`: free edge label | agree | none |
| 2.1 filtered maps, bordisms | [SV] §§8.1–8.4 | homotopies with `H(σ₀,t)=x`, `H(σ,t)⊂BH`; gluing well defined by 2-type | agree | none |
| 2.2 normalization (38) | [SV] (38) | `D^{v(Σ₁)} dim(d₁)⁻¹ Υ(…)` | agree | none |
| 2.2 gluing formula | [SV] Lemma 9.4 | README first factor `A(ξ₁;d,d₁)`; printed `(d,d₀)` does not type-check into `H(Σ₁,d₁)` | README correct | source issue |
| 2.2 HQFT, Theorem 9.5 | [SV] §9.7 | `p_Σ` idempotent by (39); `V(Σ) = im p_Σ`; closed scalars equal §7 invariant | agree | R02 (generality) |
| 3.1 push-forward | [SV] §§4.14, 7.9 | `d_φ = |ker ϕ|/|ker ψ|`, `D_{φ_*C} = d_φ D_C`; hypotheses as README | agree | none |
| 3.1 χ-vect | [SV] 4.15 | `ϕ((x,e)(y,f)) = χ(e)xχ(f)y`; `ker ϕ ≅ E`; `D = |E|` | agree | none |
| 3.1 Theorem 7.2 formula | [SV] Theorem 7.2 | same sum, over `g ∈ [M,Bχ]_*` with `Bφ∘g = g'` | agree | none |
| 3.1 Example 7.11 formula | Theorem 7.2 with `d_φ = |E|`, `π₁(Map_*(M,Bι)) = 1`, value 1 on `Bι` | `|π₁(Map_*(M,Bχ),g)|·|E|⁻¹·#lifts` | agree | none |
| 3.1 `RP³` example | `A=C₂`, `G=C₃`, `d_φ = 6` | null class: `|H¹(RP³;C₃)|·|H¹(RP³;C₂)|/6 = 1·2/6 = 1/3`; other class 0 | agree | none |
| Scope: EGNO §8.27.4 | EGNO pp. 265–266 | `G`-extensions via `BG → BBrPic`, local field theories; no state sum | not supported | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | GrCategoriesAndCrossedModules §2.1 | yes (open, new roadmap) | yes | tensor `(h,g)⊗(k,g') = (h(g·k),gg')` |
| 0.2 | PivotalSpherical §§2.1, 3.1–3.4 | yes (main) | yes | stated over a commutative ring (R02) |
| 0.3 | TuraevViroStateSum §0.2 | yes (open, new roadmap) | yes | realized skeletons, four moves, relative completeness |
| 0.3 | AlgebraicTopology §§4.7, 8.1–8.2 | yes (main) | yes | realization CW structure, relative groups, Kan comparison |
| 1.1 | DiagrammaticCoherence §§4.1, 5.1 | yes (main) | yes | planar duality, pivotal reduction |
| 1.1 | TuraevViroStateSum §0.1 | yes | yes | ungraded cyclic spaces and pairings |
| 1.1 | PivotalSpherical §§2.1, 3.1–3.4 | yes | yes | applied to `C¹` |
| 1.2 | TuraevViroStateSum §§1.1–1.2 | yes | yes | ungraded contraction, move identities |
| 2.1 | TuraevViroStateSum §2.1 | yes | yes | bordism category and gluing |
| 2.1 | GeometricTopology §§1.1, 1.3, 11.2–11.3 | yes (main) | yes | collars, gluing, triangulation and PL in dimension three |
| 2.1 | AlgebraicTopology §4.5 | yes | yes | homotopy extension |
| 2.2 | TuraevViroStateSum §§2.2–2.3 | yes | yes | cylinder projectors, image spaces |
| 3.1 | ClassifyingSpaces §§1.1–1.3, 2.2 | yes (main) | yes | pointed aspherical comparison, `Hⁿ(BG;M) ≅ Hⁿ(G,M)` |
| 3.1 | AlgebraicTopology §§4.1–4.3, 8.8, 8.10–8.11 | yes | yes | cellular chains, `BG`, representability, mapping-space CW type and EM loops |
| 3.1 | TuraevViroStateSum §§2.1–2.3 | yes | yes | constant-map comparison |
| 3.1 | CohomologyOfGroups §6.1 | yes (main) | yes | normalized cochains; the `H²(C₃,C₂)` value uses Mathlib's finite cyclic file |

- Source locators checked against the text: 46 in [SV] (arXiv v3), EGNO §8.27.4, and §7.3 of the second Sözer–Virelizier survey.
- Library declarations opened at the pin: `TauCeti.CrossedModule` with `boundary`, `act`, `boundary_act`, `act_boundary`, `ker_le_center`, `normal_range_boundary`, `Hom` (`TauCeti/Algebra/Group/CrossedModule/Basic.lean`), `QuotientCategory` (`…/CrossedModule/QuotientCategory.lean`); Mathlib `DirectSum.Decomposition`, `Mat_`, `GroupCohomology/FiniteCyclic.lean`. No Hom-graded category in either library.
- Cross-roadmap citations resolved: 34 section citations in 8 roadmaps (6 on main, 2 open), all found.
- Dependency check output: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: one warning, the `sorry` of `degree_unique`. Elaborated types of both declarations compared with 0.1; no binder lost.
- Probes on a copy: `HomGrading` with `[CommRing k]` elaborates; `simp_all` and `aesop` do not close `degree_unique`.
- Automatic checks: the two that failed (TeX-style syntax, pull-request numbers) are real and are N01 and N02.
- Downstream use: [SV] Theorem 9.5 (HQFT with target `Bχ`), 6 clauses: crossed module → `TauCeti.CrossedModule`; spherical χ-fusion `C`, `D ≠ 0` → 0.1–0.2; `Bχ` with its filtration → 0.3 (shared, R03); χ-bordism category → 2.1 with TuraevViroStateSum §2.1, GeometricTopology §§1.1, 1.3; state spaces as projector images → 2.2 with TuraevViroStateSum §§2.2–2.3; symmetric strong monoidal functor to `ModuleCat k` → Mathlib.
- Downstream use: [SV] Theorem 7.1 (closed invariant), 4 clauses: `(M,g)` with `g ∈ [M,Bχ]` → 0.3; χ-skeleton of `(M,g)` → 1.2 with TuraevViroStateSum §0.2; state sum → 1.1–1.2; independence of skeleton and of `I` → 1.2.
- Downstream use: [SV] Theorem 7.2 (transfer), 4 clauses: morphism `φ` with its kernel hypotheses → `TauCeti.CrossedModule.Hom` and 3.1; push-forward `φ_*C` → 3.1; finite groups `π₁(Map_*(M,Bχ),g)` → 3.1 with AlgebraicTopology §8.11; the sum over lifts → 3.1. In Lean only the Hom grading of the first clause of each is written; the rest is not statable at the pins.

Overlap check: read TuraevViroStateSum, GradedCentresAndHQFTComparison, TuraevViroCentreComparison, GrCategoriesAndCrossedModules, HigherGroupoidClassifyingSpaces; the classifying space of a categorical group is shared with HigherGroupoidClassifyingSpaces (owner to be HigherGroupoidClassifyingSpaces §§1.1–1.3, R03); the graph-free `G`-state sum is shared with GradedCentresAndHQFTComparison §3.3 (owner this roadmap once R02 lifts the finiteness; that roadmap keeps the graph-coloured and surgery theory); the ungraded skeleton, contraction and cylinder theory is TuraevViroStateSum's and is cited, not restated; the monoidal quotient groupoid is GrCategoriesAndCrossedModules §2.1's and is cited.

Source independence: 12 passages compared with 1 source ([SV]), none shared; largest share [SV], 46 of 48 locators; contents compared with [SV]: independent (its §6 is split between 0.3 and 1.2, its §8 and §§9.1–9.5 are merged in 2.1, the push-forward material of §§4.14–4.15, 7.9–7.12 and 8.8 is gathered in Layer 3; the order of Layers 0–2 is forced by the `*Needs:*` lines of 1.1, 1.2, 2.1 and 2.2).

Research link: The headline targets are Theorems 7.1, 7.2 and 9.5 of Sözer–Virelizier (2023), which extend the state-sum HQFT of Turaev–Virelizier (2012) from aspherical targets to homotopy 2-types and recover Yetter's invariant; rests on [SV] §§7.1, 7.5, 9.7 as read.

Scope: mainstream mathematics — Sözer–Virelizier, Advances in Mathematics 428 (2023), article 109155 (Crossref record of DOI 10.1016/j.aim.2023.109155; text read on arXiv, v3) carries all headline targets; Turaev–Virelizier, Internat. J. Math. 23 (2012), as listed in its bibliography. The pull request's author is not an author of either.

## Not verifiable

- Turaev–Virelizier, *On 3-dimensional homotopy quantum field theory, I* (Internat. J. Math. 23, 2012): not read (no open copy sought beyond the publisher's page); its Lemma 4.1 and Example 8.6 are used here only through their restatement in [SV] (8) and Example 7.11, which were read.

## Source issues

- **Misprint** in [SV] (arXiv:2207.06534v3) at Lemma 9.4, printed p. 68: the source says the first factor of the gluing sum carries the colourings `(d, d₀)`, in the statement and twice in the proof; it should be `(d, d₁)`, the outgoing colouring of `Σ₁`, as the stated codomain `H(Σ₁,d₁)` requires; affects nothing.

## For the human reviewers

- The README ends with the line "Prepared aided by Muse Spark and Codex." (line 512) and the module docstring of `Suggested.lean` carries an author line with an e-mail address (line 23); whether such lines belong in roadmap files is a maintainer's decision.
