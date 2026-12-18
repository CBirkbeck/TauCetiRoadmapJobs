# Review of LocallyCompactGroupsAndGleasonYamabe (pull request #7210 at 5e144d1)
**Verdict:** needs changes

**Summary.** Changes are needed for two findings. First, one identity in §2.1 is false for the Mathlib commutator that the Conventions fix. A counterexample in S₄ is checked in Lean, and the route to Theorem 1.5.5 leans on that identity. Second, §3.1 plans to reprove three results that the pinned Tau Ceti already proves, instead of citing them. There are also eight small corrections and two format notes, none blocking. Nothing is left for a human to decide.

## R01 (P1) — The commutator identity of §2.1 is false for Mathlib's `⁅g, h⁆`; it holds only for Tao's `[g, h] = g⁻¹h⁻¹gh = ⁅g⁻¹, h⁻¹⁆`

The test-function-metrics item (line 420) asks an implementer to prove `‖⁅g, h⁆‖_ψ = sup_x |∂_g ∂_h ψ x - ∂_h ∂_g ψ x|`. That cannot be done. Step 4 of the route for Theorem 1.5.5 (line 443) then uses it to bound `‖⁅g, h⁆‖_φ`.

From the README's own definitions, `∂_g ∂_h ψ - ∂_h ∂_g ψ = τ_(g*h) ψ - τ_(h*g) ψ`. Its sup norm is `‖g⁻¹ * h⁻¹ * g * h‖_ψ`. The element `⁅g, h⁆ = g * h * g⁻¹ * h⁻¹` is the conjugate of that element by `g * h`, and `‖·‖_ψ` is not conjugation-invariant. Concrete instance: work in S₄ (discrete) with `g = (0 1 2)`, `h = (0 1)(2 3)`, and `ψ` the indicator of the subgroup `{1, ⁅g, h⁆}`. Then `∂_(⁅g,h⁆) ψ` vanishes identically, so the left side is 0. But `(∂_g ∂_h ψ - ∂_h ∂_g ψ)(g * h) = 1`. Both facts were checked by `decide` in Lean. The source's identity (Tao, preliminary version, proof of Theorem 1.5.5, printed p. 97) is written for its own `[g, h] = g⁻¹h⁻¹gh`.

Repair:
- At line 420, put `‖⁅g⁻¹, h⁻¹⁆‖_ψ` on the left (equivalently `‖g⁻¹ * h⁻¹ * g * h‖_ψ`).
- In step 4, add that applying the bound to `g⁻¹, h⁻¹`, with `‖g⁻¹‖ = ‖g‖`, gives it for `⁅g, h⁆`.

## R02 (P2) — §3.1 restates, instead of citing, three results that the pinned Tau Ceti already proves

§3.1 plans to prove its two items again through RepresentationTheory/CompactGroups §§0.1 and 5.2 and RepresentationTheory/LieGroups §2.2. Neither the Summary's list of what Tau Ceti supplies nor "From Tau Ceti" names these results, so an implementer would duplicate finished library work.

What the pin already has:
- `TauCeti.exists_isUnitary_ker_subset` (`TauCeti/RepresentationTheory/Compact/Faithful.lean`) is the Peter–Weyl small-kernel theorem. Every neighbourhood of `1` in a compact Hausdorff group contains the kernel of a continuous unitary representation on `EuclideanSpace 𝕜 (Fin n)`. This is the core of the first item, proved by the route the README describes.
- `TauCeti.HasNoSmallSubgroups.exists_isClosedEmbedding_matrixUnitaryGroup` (same file) is exactly the second item.
- `TauCeti.Lie.hasNoSmallSubgroups_iff_exists_lieGroup` (`TauCeti/Geometry/Lie/CompactUnitary.lean`) is the compact case of the theorem of §2.3. It is stated in the same existential form as `IsLieTopologicalGroup`.

Two Lean checks confirm the match:
- Under `[CompactSpace G] [T2Space G]`, the term `TauCeti.Lie.hasNoSmallSubgroups_iff_exists_lieGroup.symm` proves `IsLieTopologicalGroup G ↔ HasNoSmallSubgroups G`.
- The term `h.exists_isClosedEmbedding_matrixUnitaryGroup ℂ` proves the second item.

Repair:
- In §3.1, cite the three declarations and drop the second item as a target (list it under "From Tau Ceti").
- Reduce the first item's route to the deduction from `exists_isUnitary_ker_subset`: `G ⧸ ker π` is isomorphic to the closed image, which is compact with no small subgroups, hence Lie by `hasNoSmallSubgroups_iff_exists_lieGroup`.
- Add the three declarations to the Summary's Tau Ceti sentence and to the supplier contracts.
- Say in §2.3 that the compact case is Tau Ceti's.

## C01 — Two declarations of Suggested.lean, and two items of §0.1, follow in a few lines from the pinned Tau Ceti

- `IsLieTopologicalGroup.hasNoSmallSubgroups` (line 39) closes by `obtain ⟨d, _, _⟩ := h` followed by `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup`.
- `IsLieTopologicalGroup.subgroup_of_isClosed` (line 49) closes by unfolding, then `TauCeti.Lie.EmbeddedLieSubgroupData.ofIsClosed` and `TauCeti.exists_chartedSpace_euclideanSpace_lieGroup`. That is five lines, which elaborate.
- The invariance of the predicate under isomorphisms of topological groups (first item of §0.1) is a one-liner from `ContinuousMulEquiv.lieGroup_pullbackChartedSpace`.

Tau Ceti's closed-subgroup theorem has no countability hypothesis, so the detour "applied to `G⁰` and the local criterion" (line 99) is not needed. As targets, these two theorems ask an implementer for nothing new. Would you mark them as sanity checks, or move them to the README? And would you cite the three declarations in §0.1?

## C02 — `expOne` and `escapeNorm` in Suggested.lean are used by no statement of the file

`expOne` (line 54) and `escapeNorm` (line 123) are not needed to state any headline. Options:
- Drop them from the Lean file, and write the two names in prose in §§0.2 and 2.2.
- Keep them, together with a statement that needs them, for instance the local-homeomorphism theorem of §1.2 for `expOne`.

## C03 — Two clauses of headline theorems are absent from Suggested.lean and from its docstring

**The dimension clause of §4.1.** §4.1 states `lieDim G = n`, but `isLieTopologicalGroup_of_chartedSpace` concludes only `IsLieTopologicalGroup G`. The clause is statable at the pins as `∃ c : ChartedSpace (EuclideanSpace ℝ (Fin n)) G, letI := c; LieGroup 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ G`, which elaborates. Would you state it that way?

**The inverse-limit clause of Gleason–Yamabe.** The Summary's Gleason–Yamabe headline ends with "`G` is the inverse limit of the Lie groups `G ⧸ K`" (§3.4, item 4). Nothing in the file states it, and the module docstring does not name it as not statable. Either state it, for instance as a closed embedding of `G` into the product of the `G ⧸ K` whose range is the compatible families, or name it in the docstring with what is missing.

## C04 — The title of §3.3 covers every locally compact group; its theorem covers only the first countable ones

Line 633 promises all locally compact groups, but the theorem at lines 643–645 assumes first countability. The general statement is true: it is Tao's Exercise 1.5.15, and it also follows from §3.4, item 1. Would you either retitle the section ("… every metrizable locally compact group …") or add the general case as a consequence after §3.4?

## C05 — In the route for Proposition 1.5.9, bound (1.56) does not follow for the left-invariant pseudometric chosen there

The route sets `dist_*(g, h) = ‖g⁻¹ * h‖_*` (line 495). With that choice, `|ψ x - ψ (g⁻¹ * x)| ≤ M * dist_*(x, g⁻¹ * x) = M * ‖x⁻¹ * g * x‖_*`. That is the norm of a conjugate, not `M * escapeNorm U₀ g`. The source takes the same step (see Source issues).

With the right-invariant `(g, h) ↦ ‖g * h⁻¹‖_*`, one has `dist_*(x, g⁻¹ * x) = ‖g‖_* ≤ escapeNorm U₀ g`, so (1.56) holds exactly. The support of `ψ` stays in `U₀ * U₀`, by (1.55). Use that pseudometric in the definition of `ψ`; the metric of Theorem 1.5.7 stays left-invariant.

## C06 — "The exposition followed throughout is Tao" misdescribes the plan

This is the sentence at lines 41–42; the description's "following Tao's book" says the same. The project's planning principles say a roadmap does not say it follows a source. Here it is also inaccurate:
- The order of Layers 1–4 is forced by their *Needs:* lines.
- Layer 1's route, through the adjoint representation and central extensions (Tao's Ch. 16), is not the route of Tao's Ch. 3.

Would you drop the sentence, or write "Most locators are to Tao, …"?

## C07 — The ℤ_p Check of §1.1 (lines 230–232) states its inequality for all `k`, `m`, and it fails for `m = 0`

At `m = 0` with `C ≥ 1`, `‖g‖ = p^(-k)` is not smaller than `p^(-k)/C`. Add the range "for `m` with `p^(2m) > C` and `k ≥ m + log_p C`". The second condition makes the escape hypothesis `n * ‖g‖ ≤ 1 / C` hold.

## C08 — The locator of §1.1 misses two of its items

The locator at line 205 is Ch. 3, §3.3. That covers the approximate-homomorphism item (Lemma 1.3.23 of the preliminary version). It does not cover:
- the definition of a Gleason metric, which is Definition 1.3.8, in the introduction of Ch. 3, printed p. 50;
- the no-small-subgroups item, which is Exercise 1.5.7, Ch. 5, §5.3.

Add these two locators.

## N01 — Ten code-font names are proposals that Suggested.lean does not declare

The names are `IsLieTopologicalGroup.of_local`, `IsLieTopologicalGroup.of_discrete_normal`, `IsLieTopologicalGroup.of_injective_linear`, `exists_oneParameterSubgroup_of_tendsto`, `exists_isOpenEmbedding_expOne`, `exists_normal_quotient_linear_of_compact`, `exists_finite_trapping`, `exists_openSubgroup_almostConnected`, `lieDim` and `groupConv`. Write them in prose as proposed names, or declare them.

## N02 — Namespaces and one file path in the supplier contracts

- In "From Tau Ceti", `HasNoSmallSubgroups.of_injective`, `HasNoSmallSubgroups.subgroup` and `hasNoSmallSubgroups_prod_iff` lack their `TauCeti.` namespace.
- In "From Mathlib", `Subgroup.connectedComponentOfOne` is in `Mathlib/Topology/Algebra/Group/Subgroup.lean`, not in `…/Group/Basic.lean`.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.1 `IsLieTopologicalGroup` | discrete ℝ; usual ℝ; ℚ; ℤ_p | discrete ℝ: chart to ℝ⁰, `d = 0`; ℝ: `d = 1`; ℚ not locally compact; `p^nℤ_p` in every neighbourhood, so not NSS | Checks agree | none |
| 0.1 Cartan, isomorphism invariance | closed `H ≤ G`, no countability | probe: `EmbeddedLieSubgroupData.ofIsClosed` + Euclidean model transport gives `IsLieTopologicalGroup H`; pullback lemma gives invariance | true; in library | C01 |
| 0.2 `L(G)`, `expOne` | Circle; ℤ_p; dual of discrete ℚ | `expOne(2π) = expOne(0) = 1`; `L(ℤ_p) = 0`; `L = Hom(ℚ, ℝ) ≅ ℝ`, image dense, not open | true | none |
| 0.3 Birkhoff–Kakutani route | ℝ, `V_n = (−4^(−n), 4^(−n))` | `ψ ∈ (√|x|, 2√|x|]`, norm in `(√|x|/2, 2√|x|]`; escape fails once `n > 16C²` | Check true | none |
| 1.1 Gleason metric definitions | discrete metric, `C = 2` and `C = 1`; Circle arc length; ℤ_p | discrete: only `g = 1` has `‖g‖ ≤ 1/2`; Circle `‖gⁿ‖ = n‖g‖`; ℤ_p fails iff `p^(2m) > C` | true; ℤ_p Check needs range | C07 |
| 1.1 NSS radius | subgroup inside ball of radius `r` | `n = ⌊1/(C‖g‖)⌋` gives `‖gⁿ‖ ≥ (1/C − r)/C ≥ r` for `r = 1/(C(C+1))` | true | none |
| 1.1 products | max metric, `C = max C_G C_H` | escape per coordinate `≥ n‖g‖/C_G ≥ n‖g‖/C`; commutator `≤ C·max·max` | true | none |
| 1.2 finite dimension | infinite-dimensional Banach `E` | norm metric is Gleason with `C = 1`; `L = E` is infinite-dimensional | Check true | none |
| 1.3 cocycle averaging | integrate cocycle identity against `η(h₃)dμ` | `c̃ = F h₁ + F h₂ − F(h₁h₂) + Ψ`, `Ψ = ∫ c̃(h₁,k)(η(h₂⁻¹k) − η k)`; matches source §2.6.2 | true | none |
| 1.3 local section | `F₁(gk) = ρ(k)F₁(g)` | `s(q(gk)) = gk(kρ⁻¹F₂g)⁻¹ = s(qg)`; `s 1 = 1` | well defined | none |
| 1.3 Thm 1.3.9 (headline 1) | reduced Heisenberg; discrete `G` | kernel of Ad = centre; `G⁰/Z` linear; `Z` abelian NSS; discrete: `L = 0`, `G⁰` open | route consistent | none |
| 2.1 commutator identity | S₄, `g = (0 1 2)`, `h = (0 1)(2 3)`, `ψ = 1_{1,⁅g,h⁆}` | left 0; right 1 at `x = gh` (kernel `decide`) | FALSE | R01 |
| 2.1 (1.51) | direct expansion | `(∂_(y⁻¹gy) ψ)(y⁻¹x) = ψ(y⁻¹x) − ψ(y⁻¹g⁻¹x)`, equal to `∂_g(F ⋆ ψ)` integrand | true | none |
| 2.1 route, step 1 | `‖g‖ ≤ ε`, `‖y‖ ≤ 2ε` | `k = y⁻¹gy`, `‖kⁱ‖ ≤ 5ε` for `i ≤ ⌊ε/‖g‖⌋`, so `‖k‖ ≤ 10C‖g‖` | `A` depends on `C` only | none |
| 2.2 `escapeNorm` | ℝ with `U = [−1,1]`; ℤ_p with `U = pℤ_p` | `1/(⌊1/|x|⌋+1) ∈ [|x|/2, |x|]`; 0 on `U`, 1 off it | Checks true | none |
| 2.2 comparability | `n`, `N` | `1/(⌊n/N⌋+1) ≤ N/(n+1)` since `(⌊n/N⌋+1)N ≥ n+1` | true | none |
| 2.2 telescoping | `∂_(gⁿ)` | `(1−τ)Σ_(i<n) τⁱ = 1 − τⁿ`; README minus sign right, source has plus | README correct | none |
| 2.2 (1.56) | left-invariant `dist_*` | bound `M‖x⁻¹gx‖_*` (conjugate); right-invariant gives `M‖g‖_*` | step unjustified | C05 |
| 2.2 Thm 1.5.7 escape | `gᵐ ∉ U₀`, `k = ⌈m/n⌉` | `g^(kn) ∉ U₁`, else `gᵐ ∈ U₁U₁ ⊆ U₀`; `k ≤ 2m/n` | true | none |
| 2.3 NSS ⇔ Lie (headline 2) | ℚ; Banach `E`; compact `G` | ℚ, `E` NSS, not locally compact, not Lie; compact case is Tau Ceti's lemma (probe) | true; duplicated | R02 |
| 2.3 von Neumann, extensions (headline 3) | discrete ℝ → ℝ; local compactness of extensions | discrete ℝ: Lie, `d = 0`; `N`, `G/N` locally compact ⇒ `G` locally compact | true | none |
| 3.1 compact case | compact NSS `G` | `exists_isClosedEmbedding_matrixUnitaryGroup ℂ` closes item 2 (probe) | duplicate | R02 |
| 3.2 trapping, Prop 1.5.12 | `ℕ → Circle`; ℤ_p; Lie group | coordinates `i < k` trivial; `G' = G`, `N = pⁿℤ_p`; `N = ⊥` | true | none |
| 3.3 finite trapping route | `φ 1 ≥ μ(U ∩ U⁻¹)` | `k = Mn` in telescoping: `‖q‖_φ ≤ 3μ(U²)/(Mn)`; lands in `U⁴ ⊆ U⁸` | true | none |
| 3.3 title vs theorem | non-metrizable `ι → Circle` | theorem needs first countable; title claims all locally compact groups | title overstates | C04 |
| 3.4 Gleason–Yamabe (headline 4) | `A ⋊ ℤ` shift, `A = ℤ → ZMod 2` | shift-invariant `K ⊆ {x 0 = 0}` is trivial; `G' = A`, `K = {x = 0 on [−m,m]}` | Check true | none |
| 3.4 almost connected encoding | compact `C` with `c⁻¹g ∈ G⁰` | equivalent to `G/G⁰` compact (compact sets lift for locally compact `G`) | true | none |
| 3.4 inverse-limit clause | Lean file | absent; docstring silent | omission | C03 |
| 4.1 Hilbert's fifth problem (headline 5) | `n = 0`; chart `x ↦ x³` on ℝ | `n = 0`: discrete, Lie; cube chart: addition not smooth | true; Lean lacks dimension clause | C03 |
| 4.2 transitive actions (headline 6) | `n = 0`; `ℤ_p × ℝ` on ℝ; discrete ℝ | point ⇒ `G` trivial; not faithful, not Lie; discrete ℝ: Lie, orbit map not homeomorphism | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 0.3, 1.1, 2.2 | LocallyCompactAbelianGroups §0.4 | yes (main; unchanged here) | yes: NSS permanence, extensions, Lie ⇒ NSS | Tau Ceti has the predicate |
| 1.3, 2.3 | LocallyCompactAbelianGroups §2.5 | yes | yes: (1) ⇔ (5), identity component `ℝ^m × 𝕋^n` | — |
| 0.1 | LieGroups §2.2 (RepresentationTheory/LieGroups) | yes (main) | yes: closed subgroup theorem, no countability | G⁰ detour unneeded (C01) |
| 0.1 | LieGroups §6.2 (RepresentationTheory/LieGroups) | yes (main) | yes: smooth quotient by closed Lie subgroup, for the `lieDim` of `G ⧸ N` | via SmoothBundlesConnections B1.4 |
| 0.2 | LieGroups §0.3 (RepresentationTheory/LieGroups) | yes (main) | yes: one-parameter subgroups ↔ Lie algebra (bijection) | homeomorphism proved here |
| 1.3 | LieGroups §0.3 (RepresentationTheory/LieGroups) | yes (main) | yes: the same bijection, for limits of one-parameter subgroups in `ρ H` | — |
| 1.3 | LieGroups §0.4 (RepresentationTheory/LieGroups) | yes (main) | yes: `lieExp` on `GL_n` is `NormedSpace.exp` | — |
| 3.1 | CompactGroups §0.1 (RepresentationTheory/CompactGroups) | yes (main) | yes: Haar probability measure of a compact group | Tau Ceti already proves §3.1 (R02) |
| 3.1 | CompactGroups §5.2 (RepresentationTheory/CompactGroups) | yes (main) | yes: density of representative functions; separation of points for `T1` `G`, which covers Hausdorff `G` | R02 |
| 3.1 | LieGroups §2.2 (RepresentationTheory/LieGroups) | yes (main) | yes: closed subgroups of a finite-dimensional real Lie group, so of `U(n)`, are Lie | R02 |
| 4.1 | LieGroups §0.3 (RepresentationTheory/LieGroups) | yes (main) | yes: one-parameter subgroups ↔ Lie algebra (bijection) | — |
| 4.1 | LieGroups §3.1 (RepresentationTheory/LieGroups) | yes (main) | yes: Lie map of continuous homomorphism | — |
| 4.1 | LieGroups §6.2 (RepresentationTheory/LieGroups) | yes (main) | yes: smooth quotient by closed Lie subgroup | via SmoothBundlesConnections B1.4 |

- Downstream use: Gleason–Yamabe, 6 clauses: locally compact T2 group → Mathlib classes; `U ∈ 𝓝 1` → Mathlib; open `G'` → `Subgroup`, `IsOpen`; compact normal `K ≤ G'` → `Subgroup.Normal`, `IsCompact`; `K ⊆ U` → coercion; `G' ⧸ K` Lie → §0.1 with Mathlib quotient topology.
- Downstream use: NSS ⇔ Lie, 3 clauses: locally compact T2 group → Mathlib; NSS → Tau Ceti `TauCeti.HasNoSmallSubgroups`; Lie → §0.1.
- Downstream use: Hilbert's fifth problem, 3 clauses: topological group → Mathlib; locally Euclidean → Mathlib `ChartedSpace (EuclideanSpace ℝ (Fin n))`; Lie of dimension `n` → §0.1, statable as an existential atlas over `Fin n` (probe), missing in Lean (C03).
- Source locators: all 15 sampled sections checked against Tao's preliminary version. 36 numbered results located (Definitions 1.3.8, 1.5.1, 1.5.10; Theorems 1.1.13, 1.1.17, 1.3.4, 1.3.9, 1.3.16, 1.4.14, 1.5.5, 1.5.7, 1.6.1, 1.6.2, 2.6.1; Lemmas 1.2.34, 1.3.14, 1.3.23, 2.6.5; Propositions 1.3.28–1.3.30, 1.5.9, 1.5.12–1.5.14, 1.6.5; Exercises 1.1.6, 1.2.17, 1.3.4, 1.5.1, 1.5.7, 1.5.11–1.5.13, 1.6.2, 1.6.5, 1.6.8). Chapter and section locators match its subsection titles under the stated correspondence.
- Library declarations opened at the pin: 31.
  - Tau Ceti: `TauCeti.HasNoSmallSubgroups` and its API; `TauCeti.Lie.hasNoSmallSubgroups_of_lieGroup`; `TauCeti.Lie.contMDiff_of_continuous_monoidHom`; `ContinuousMulEquiv.toDiffeomorph`; `Homeomorph.finrank_eq_of_chartedSpace`; `IsTopologicalGroup.metrizableSpace`; Kakutani–Kodaira; van Dantzig; invariance of domain; Trotter; convolution support; `Lp` translation; `Lp.convolutionL`; the Faithful and CompactUnitary results.
  - Mathlib: the 17 contract files, plus Riesz's theorem, Tietze, `Closeds` compactness, `normalCore` and `isOpenQuotientMap_mk`.
- Cross-roadmap citations resolved: 13, on main and at this head, all found.
- Build: `lake env lean` on Suggested.lean gives 18 `sorry` warnings and no error. Dependency check: "depcheck: 42 roadmaps, 137 edges, 0 problem(s)".
- Section binders: the elaborated types of all 25 declarations were compared with the README. The five definitions drop only `[IsTopologicalGroup G]`, which their bodies do not use, and no theorem lost a hypothesis. Six Lean probes elaborate: Lie ⇒ NSS, Cartan, isomorphism invariance, compact NSS ⇔ Lie, compact unitary embedding, and the dimension clause. The S₄ counterexample was checked by kernel `decide`.

Overlap check: read LocallyCompactAbelianGroups (main and this head), RepresentationTheory/LieGroups and RepresentationTheory/SmoothBanachRepresentations.
- `HasNoSmallSubgroups` and the commutative NSS ⇔ Lie theorem are owned by LocallyCompactAbelianGroups §§0.4 and 2.5 (cited here; the predicate is Tau Ceti's `TauCeti.HasNoSmallSubgroups`).
- One-parameter subgroups and Cartan's theorem for Lie groups are owned by RepresentationTheory/LieGroups §§0.3 and 2.2 (cited here).
- A search of all open heads and main finds no other roadmap stating Gleason metrics, escape norms, subgroup trapping, Gleason–Yamabe or Hilbert's fifth problem.

Source independence: 22 passages compared with 1 source: the 15 sampled locators, plus the routes of §§0.3, 1.3 (von Neumann and central extensions), 2.1, 2.2, 3.2, 3.3 and 4.1 against the source's proofs. No wording is shared beyond formulas and standard terms. The routes of §§3.2 and 4.1 follow the source's short proofs step by step, but in the roadmap's own symbols and words; the source's misprints are corrected. Largest share: Tao14, about 99 of 104 locators. Contents compared with Tao14: independent. The layer order is forced by the *Needs:* lines (2.1 → 1.1; 2.2 → 2.1; 2.3 → 2.2, 1.3; 3.2 → 3.1, 2.3; 3.4 → 3.2, 3.3; 4.1 → 3.4). Layer 1 uses a different route from Ch. 3, and the source's Ch. 2, §4.1, §4.3 and §5.6 are not mapped.

Research link: the Gleason–Yamabe theorem of Layer 3 is the input of Breuillard–Green–Tao's structure theorem for approximate groups (2011) and of the proof of Gromov's polynomial-growth theorem (1981). Layer 4 gives the solved cases of the Hilbert–Smith conjecture (Montgomery–Zippin). This rests on the source (Tao14 preface, §§1.10, 2.7), not on the README.

Scope: mainstream mathematics — headline targets are Gleason (Ann. of Math. 56, 1952), Montgomery–Zippin (Ann. of Math. 56, 1952) and Yamabe (Ann. of Math. 58, 1953), presented in Tao, Hilbert's Fifth Problem and Related Topics (AMS, GSM 153, 2014); venues read from that book's front matter and bibliography; no cited author matches the pull request's author.

## Not verifiable

- The published book's chapter and section numbering (`Ch. k`, `§k.j`). The publisher's contents pages refused access. Checked only through the preliminary version's contents and the README's stated correspondence, which match.
- Gleason (Proc. Amer. Math. Soc. 1950; Ann. of Math. 1952), Kuranishi (1950), Montgomery–Zippin (1952, 1955) and Yamabe (1953) were not read. They are cited for attribution only, with no locator; their venues come from the book's bibliography.

Automatic checks set aside as false positives: the scanner for undeclared names counted the Tau Ceti product criterion for no small subgroups, which the supplier contracts list without its namespace, as a claim of this roadmap's own.

## Source issues

- **Gap** in Tao14 at the proof of Proposition 1.5.9, (1.56), p. 100: the source says the bump built from the left-invariant modified escape distance is Lipschitz under left translation with constant `M`; it should use the right-invariant distance `‖g h⁻¹‖_*`, since the left-invariant one controls conjugates only; affects the proof.
- **Misprint** in Tao14 at the proof of Proposition 1.5.9, p. 101: the source says `∂_(gⁿ)` equals `n∂_g` plus the sum of `∂_g∂_(gⁱ)`; it should be minus that sum; affects nothing.
- **Misprint** in Tao14 at the proof of Theorem 1.5.7, p. 103: the source says to take the first multiple of `n` larger than `n`; it should be larger than `m`; affects the proof.
- **Gap** in Tao14 at the proof of Proposition 1.5.12, p. 104: the source says the subgroup generated by `Q(U₂)` is compact; only its closure, inside the compact `U₁`, is; affects the proof.
- **Misprint** in Tao14 at the proof of Proposition 1.5.14, pp. 106–107: the source states (1.62) for `∂_g ψ` and writes `∂_(qⁱ)∂_(qⁱ)`; it should be `∂_g η` and `∂_(qⁱ)∂_q`; affects nothing.
- **Gap** in Tao14 at the proof of Proposition 1.5.13, pp. 107–108: the source says the sets `Q[V_i]^(n_i)` are closed and that `⟨E⟩` is compact; closures are needed in both places; affects the proof.
- **Misprint** in Tao14 at Subsection 1.6.3, p. 123: the source says each `K_(n+1)` is a finite extension of `K_n`; it should be `K_n` a finite extension of `K_(n+1)`; affects nothing.

## For the human reviewers

- none
