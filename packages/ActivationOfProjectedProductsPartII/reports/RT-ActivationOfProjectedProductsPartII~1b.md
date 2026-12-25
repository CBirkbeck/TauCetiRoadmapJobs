<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45189#issuecomment-8064752580 -->
Red team round 1 pass b (claude) of 3da26b7

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 sources (OAI26TSF at twelve locators, OAI26lib AX/Spirit.lean at two), none shared; largest share OAI26lib, 16 of 18 locator lines; contents compared with OAI26TSF §8.3 (independent: Layers 2 and 3 have no subsection of their own there, Layer 4 draws on §§8.6, 8.7 and 14); the file list of OAI26lib could not be read beyond one file, so the arrangement was not compared with it.

**Research link:** The activation inequality of 4.15 is Assumption 8.62 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", which that collection's formal assemblies use for its statements on zeros and ranks of elliptic L-functions; the sandwich rests on Fourier–Motzkin elimination (Ziegler 1995). Rests on the README and on OAI26TSF §8.3, Definition 8.61.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection) meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib, both unrefereed (venue read from the manuscript and the repository path). Field: mathematics (convex geometry and entropy inequalities for number theory). No cited author matches the pull request's author. The sandwich also rests on Ziegler, Springer GTM 152, 1995 (not opened).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The equality proj_J(x)∘π = proj_J(x∘π) of 3.13(d) does not hold "for every choice" of origin, as the Conventions claim

   An implementer who takes the Conventions at their word (the paragraph "Choices", line 44: "every statement holds for every choice") and defines origin by any choice function cannot prove 3.13(d), and the route's last step ("origin is invariant", line 459) has nothing behind it.

   How I know. 3.12(b) (line 409) fixes origin(x) only as "a fixed choice of a sector on which x is typed". A signal typed on K is typed on every larger sector (2.6(b), monotone in K), and x∘π is typed on exactly the sectors x is (2.6(b), last sentence). So a choice function may take origin(x) = K and origin(x∘π) = K′ with K ⊊ K′, both legitimate. Take d = 1, K = J = [0, 1], K′ = [−1, 1], x typed on K and π with x∘π ≠ x. Every face of J is "all" on K, so proj_J(x) = trim(t_J, K, x) = x and the left side is x∘π. On the right, proj_J(x∘π) = trim(t_J, K′, x∘π): the face m ↦ −m₁ splits K′ (the second Check of 3.12 computes exactly this), so the right side is the pad coordinate L(x∘π) of a split declaration. 3.12(e) gives L(x∘π) ≡ x∘π, and no statement gives equality of the two maps on Ω_E. The equality is true when origin depends only on the set {K : Typed(K, x)}, which is π-invariant; a choice operator applied to that predicate has this property, an arbitrary choice signal by signal has not.

   Smallest repair. In 3.12(b): "origin(x) is a choice depending only on the set of sectors on which x is typed (so origin(x∘π) = origin(x) for every permutation π of the roots, by 2.6(b))". In the Conventions: "every statement holds for every such choice". On the instance above both sides are then trimmed from the same sector, and the induction of the route goes through. The filed statement §13(d) (board issue 41536) stays as filed; this makes the hypothesis it uses explicit. Alternatively keep an arbitrary choice and weaken (d) to ≡, but that changes a filed statement and is not the smaller repair.

One finding (P2), one small correction and two format notes. The whole README (714 lines), the whole `Suggested.lean`, both supplier units with their Lean declarations, and the filed text (board issue 41536, §§1–17) were read line by line.

## C01 — The route of the new ConvexAnalysisAndDuality §1.5 applies a Tau Ceti lemma whose hypotheses the unit's own generality does not meet as stated

The unit (`additions/fourier-motzkin-elimination.md`) states elimination for a bare real vector space `A` and arbitrary linear forms on `A × B`. Its route and `*Needs:*` line rest on `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, which at the pin (`TauCeti/Analysis/Convex/Polyhedron/Projection.lean`) is stated for `[TopologicalSpace V]` and rows `g : ι → (V →ᴬ[ℝ] ℝ)`, continuous affine maps. A linear form on a vector space with no topology is not such a row, so an implementer has to invent a topology (the discrete one works, the lemma asks for no compatibility) or go one level down.

The scalar lemma underneath it, `TauCeti.exists_nonneg_mul_le_iff` (`TauCeti/Analysis/Convex/FourierMotzkin.lean`), has no topology and gives the same step for linear forms directly. Naming it in the route and on the `*Needs:*` line, beside or in place of the continuous one, makes the citation cover the use. The statement of the unit is true either way; I checked it on `F₁ = y − x`, `F₂ = −y` (resultant `−x`, projection `[0, ∞)`), on `n = 0` (both sides `A`) and on `B = 0`.

## N01 — The Check of 4.15 uses 4.16(a), (c), a later section, without saying that only the Check does

The filed text says in §15 that the Check also uses §16(a), (c), which take from §15 only the definitions of its clause (a); the README's Check (line 542) cites 4.16(a), (c) and drops that sentence, so a reader sees 4.16 needing 4.15 and 4.15 pointing forward. One clause ("used by this Check only; 4.16(a), (c) take from 4.15 only the definitions of (a)") restores it.

## N02 — Two adders of ConvexAnalysisAndDuality §1.5

This package adds §1.5 (Fourier–Motzkin elimination) and §1.6 (cuts) to ConvexAnalysisAndDuality; the open pull request #8496 (SimultaneousFeasibilityOfPricesPartII) adds a different §1.5 (alternatives for convex sets) at the end of the same layer. The second to merge renumbers its addition and its citations.

## Adversarial table

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| `polyhedralCone_sandwich` / 3.10(e) | proof recomputed; V = 0; V = ℝ, X = Z = ℝ, Y = 0, ℓ = id, a = id, b = c = 0 (ℓ not positive) | bad ∋ (p, a p), (q, b q), (−r, −c r); (0, −1) ∉ bad since ℓ(p+q) = 0 forces p = q = 0; f = g(·, 0)/g(0, −1) ≤ h on bad. Control: hypothesis reads 0 ≤ 1, f ≤ id on ℝ forces f = id, 0 ≤ f on ℝ forces f = 0 | true; Check true |
| Lean vs README for (e) | `DualFG` at the pin: `∃ s : Finset M, dual p s = C`, here `p = LinearMap.id` on `Module.Dual ℝ V` | cone `{x | ∀ φ ∈ s, 0 ≤ φ x}` = README cone with T = −s; `[FiniteDimensional ℝ V]`, both positivity hypotheses and ℓ(p+q) = 1 present in the elaborated type | agrees |
| 3.10(c), (d) | ι = ∅: p, q ≥ 0, p + q = 1 | hypothesis ⇔ c ≤ min(a, b); f = min(a, b)·e_∗. (d): slopes of sums in X, disjoint from Y, hypothesis vacuous | true |
| 3.10(b) hull | [−2, −1], [1, 2] | slope (r₁s₁ + r₂s₂)/(r₁ + r₂) ranges over [−2, 2] | true |
| 1.3 rise, mass | K = [−1, 1], p = e_∗, −e_∗, m₁ | mass = ½[s/√(1+s²)]₋₁¹ = 1/√2; rise(m₁) = ½(1 − 1/√2) = 0.146447; rise(−e_∗) = 0; total mass of ℝ = 1 = √(2π)∫_{p_∗>0} p_∗ dγ | Checks true |
| 1.4(a) | √(2π)·E|N(0, ‖m‖²)| | √(2π)·‖m‖·√(2/π) = 2‖m‖ | true |
| 1.4(b) | A ≤ 0, B real, both signs of A + B; f = m₁ − m_∗, g = e_∗; f = c·e_∗ (c > 0), g = 0 | max(A+B, 0) ≤ |A+B| + |A−B| + 2A in both cases; n(x + y − 2n) ≤ ‖ĝ‖² from the two squares and the parallelogram law; √2·0.146447 = 0.207107 ≤ 2; control gives c²·mass(K) > 0 | true; control fails as claimed |
| 1.1(b) booth inequality | s ∈ (0, 1), s → 0 | (1−s)p + s(p + r/s) = p + r; s·solo(f, r/s) = solo(f, r) | true |
| 1.1 Check (sign of Offer) | z = 0; ≥ in place of ≤ | 0 ≤ c from monotonicity; with ≥ every c ≤ 0 is a price | true |
| 1.5(b), (c) | Step 1 and Step 2 recomputed; r = 0 with f = g = id in ℤ/2 on the fresh station of [−1, 1] | solo(f, r + sp) ≤ 2s²‖p̂‖²·rangeLog f/‖r̂‖ < s·e; (1−s)e + that < e; w, w + r ≤ 0 on K and L; s·solo(f, p − w) → 0. Control: f + g = 0 known, solo(id, e_∗) = 0.490129 > 0; and no r ≠ 0 vanishes on an interval | true; r ≠ 0 needed |
| 1.18 / PressureLawsAndTaggedPacketsPartIV §5.11 | ι = ∅; K = [−1, 1], two labels; a redundant cutting form | e = log #A; e = (1/√2)·log 2 = 0.490129; chamber unchanged since a nonzero form ≤ 0 on a cone is < 0 on its interior, and §5.10 excludes the zero form from the faces | Checks true |
| 2.6(c) | split of [−1, 1] at 0 | 2·1/(2√2) = 1/√2 | equality, true |
| 2.8 rules | ground at P(t) = t·e_∗ in the realm of 2.9; constants; x ≡ x + c | D·(P(−2w) + 2w·e_∗) = 0, known at the face 0; constants by read on the empty family | consistent |
| 3.11(a) | f = 0; f = ±c·e_∗; f = m₁ − 2m_∗, 2m_∗ − m₁, m₁ on [−1, 1]; ι = ∅ | 0 is all and not none; c > 0 none, c < 0 all; s − 2 < 0, 2 − s > 0, split at 0; no split when d = 0. Exclusivity: f∘dir affine, zero on an open set forces f = 0 | exactly one, true |
| 3.12 pieces and paths | all, none, split; uniqueness of pieces through the pivot rule; f = 0 | all: z = 0; none: y = 0, z = x, f ≠ 0; two pieces y, y′: (y − y′) + (z − z′) transparent, hull inside side(f), pivot gives y ≡ y′ | true |
| 3.12 Checks | K = [−1, −½], J = [½, 1]; K = [−1, 1], J = [0, 1] | ½ − s ≥ 1 on K: none, trim 0; −m₁ splits into [0, 1], [−1, 0], then all | true |
| 3.12(e), 3.13(e) | routes recomputed (cells inside J, cells whose cone interior misses cone(J)) | constant path; a trim with no "none" would end on a sector inside K″ ∩ J | true |
| 3.13(a), (b), (c) | facing: [0, 1] vs [−1, 1], [−3, −2]; [−1, 1] vs [0, 2]; products through 3.10(c), (d); cells inside or missing R_i | as the Checks say; int(cone K + cone L) = int cone K + int cone L | true |
| 3.13(d) | origin(x) = [0, 1], origin(x∘π) = [−1, 1], J = [0, 1] | left side x∘π, right side L(x∘π) | R01 |
| 4.14(e) | w = 2, n = 2, z = 0.3; w ≤ 0 | knots ∓½; tangent(½, 0.3) = 0.05, tangent(−½, 0.3) = −0.55; strict clauses vacuous for w ≤ 0, |w|/n ≥ w/n | true |
| 4.14(b), (c) degenerate | I = ∅; blocks with I, R or J empty | claim 0; the load and row conditions force #J·M ≤ 0 or #I = 0, so no positive claim without edges | Check true |
| 4.15(c) | no edges; a = b = ¼, k = 2; R = ∅ | left side ≤ 0 ≤ right side; factor 1, loss 2k + 1/a = 8; 0 ≤ 0 | consistent; matches OAI26lib lines 53–84 |
| 4.16 | ι = ∅, k = 3; δ = 0; (f) at m = 2^k, B = ℤ/2 | xCap = log 8·D/Z; fee 0; (d) recovered | true |
| ConvexAnalysisAndDuality §1.5 (unit) | `F₁ = y − x`, `F₂ = −y`; n = 0; B = 0; affine form with `y ≤ −1`, `−y ≤ 0` | resultant `−x`; both sides `A`; `0 ≤ −1` gives ∅ | true |
| ConvexAnalysisAndDuality §1.6 (unit) | P = [−1, 1], g = x, x − 5, 0; m = 0 | pieces [−1, 0], [0, 1]; P and ∅; for g = 0 the formula fails (control); one piece P | true |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes: reads, tests, exact tests | heading and use in PartIV §2.2 read |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes: sites and mixes; configurations; costs with mono, free, convex | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: labs with the ten laws and the anchor, reels, stations, prices as limits, fin ≤ cold; charts in 5.10(f) | the word "rig" is not in §2.2, which describes the object (the product of the reels of the desks of a context) |
| 1.1 | ArithmeticTensorProductFormulaPartX §2.4 | yes | yes: sites, core, site maps | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | product and isomorphism laws are library steps, as the Boundaries say |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: copy at the nonarchimedean flavours, cold among them | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: 5.10(e) is the width limit used in (a) | |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes | yes: the Gaussian width | |
| 1.3 | PressureLawsAndTaggedPackets §§1.7 and 1.9 | yes | yes: ent_c; H_x and e_x of a desk | |
| 1.4 | ArithmeticTensorProductFormula §§1.1 and 1.3 | yes | yes: 1.3(a) has w({x, y}) = ‖x − y‖ | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: clause (d) | |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: the fresh sector station; weight = mass in 5.10(f) | |
| 2.6 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: ht ≥ 0, ht of a product | |
| 2.7 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes | yes | headings read |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes: 1.1(c) translation invariance; 2.3(a) flow laws for every kit | |
| 3.10 | ConvexAnalysisAndDuality Layer 1 (Fourier–Motzkin elimination) | the unit this package adds as §1.5 | yes | C01, N02 |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: clause (a) | |
| 3.11 | ConvexAnalysisAndDuality Layer 1 (cuts of a convex body) | the unit this package adds as §1.6 | yes, with m = 1 | |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass, Λ and its density | |
| 4.14 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes: chunks, Wet, payoffs, fleets, word for word the filed §14(d) | earlier in the merge order |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11 | yes | yes | |

The citations of ActivationOfProjectedProducts (Part I) stand in the Dependencies paragraphs and the contracts, not on the `*Needs:*` lines; that roadmap has no README anywhere I can read (see Not verifiable). The earlier repair report settled this as not actionable in this package, and its reason holds: there is no text to cite against.

Dependency check output: `depcheck: 131 roadmaps, 627 edges, 0 problem(s)`.

Section check output: `sections: 0 finding(s)` (citations of roadmaps not on main read against the open heads of ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPackets, its Parts II and IV, ArithmeticTensorProductFormula and ActivationOfProjectedProductsPartIII).

## Verified sound

- Declarations read: 3 (the headline `polyhedralCone_sandwich` and the two supplier declarations). Targets read: 18 sections (1.1–1.5, 1.18, 2.6–2.9, 3.10–3.13, 4.14–4.17) and 2 supplier units.
- Headline theorems: capacity (1.3), the pivot (1.5), the sandwich (3.10), the angular projection (3.12, 3.13), the activation inequality (4.15). The sandwich is stated; the module docstring names each of the others with the carriers it lacks, and none of those carriers is in the pinned libraries. No padding: the file has one theorem, no definition, no `set_option`, no example.
- Library declarations opened at the pins: `PointedCone.DualFG`, `PointedCone.fg_iff_dualFG`, `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep`, `TauCeti.IsConvexPolyhedron`, `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`, `TauCeti.Convex.signCell` with its four lemmas, `TauCeti.exists_forall_dual_pos_iff`, `Convex.closure_interior_eq_closure_of_nonempty_interior`, `parallelogram_law_with_norm`, `le_of_tendsto_of_tendsto`, `ProbabilityTheory.stdGaussian`, `InnerProductSpace.toDual`; the three imports of `Suggested.lean` exist at the pin. Neither supplier unit is stated in Mathlib, Tau Ceti, or a roadmap on main or at an open head (TensorProductCombinatorics §1.3 asks for elimination for rational polyhedra only; ScatteringDiagrams §1.1 states Minkowski–Weyl).
- Supplier units: ConvexAnalysisAndDuality Layer 1 on main ends at 1.4, and its README names neither 1.5 nor 1.6; both units have a title, statement, route, needs line and Checks in that roadmap's style, no source line, no record line, no gap wording. The Lean declarations match the prose (sign sets for ε, nonconstancy as `(g i).linear ≠ 0`).
- Locators verified: 19 in OAI26TSF (§8.3 and §§8.3.1–8.3.5, Definitions 8.24–8.28, the triple crossing lemma, Definitions 8.41, 8.42, Proposition 8.43, Definition 8.61, Assumption 8.62, §14.2, Theorem 14.1, each on the printed page given), and the seven declarations of 4.15 in OAI26lib AX/Spirit.lean (lines 27–84). The twelve comparisons of 4.17 say what the manuscript says at those places.
- Checks tested: 37 in the README and 6 in the two units, all true; none vacuous.
- Sibling citations checked: 23 rows above, plus ConvexAnalysisAndDuality §§1.3, 1.4, 2.4, ScatteringDiagrams §1.1, TensorProductCombinatorics §1.3 on main, LowRankRandomizedAndTensorApproximation §3.6 (defined at the open head of PressureLawsAndTaggedPacketsPartIV, which cites it in 5.10(e)), ArithmeticTensorProductFormulaPartX §2.5, ActivationOfProjectedProductsPartIII §§1.3, 3.16 and ActivationOfProjectedProductsPartV §§1.4, 1.5, 2.9, 3.14 by heading.
- Policy: no pull-request number, process narrative, `lemma`, machine path or gap wording in the README, the Lean file or the units; the change touches only the package folder and its reports.
- Filed text: 17 sections compared; departures: none. §6(c) (fresh stations for all costs) is carried in 1.18; §14(d) is carried as the citation of ActivationOfProjectedProductsPartIII §2.18, which states it identically; the two additions of §10 are the units §1.5 and §1.6; the filed LowRankRandomizedAndTensorApproximation §3.1 is followed to §3.6, where that text now is. R01 concerns a sentence the package adds, not a filed statement.

## Not verifiable

- ActivationOfProjectedProducts (Part I): no README on main, at an open head or on the board, so none of its cited ids (§§1.1, 1.2, 2.4, 2.5, 3.6–3.8, 4.9, 4.11, 5.12 and their clauses) could be opened. Everything in Layers 2–4 that rests on split pads, charts, traces and feet was checked only for internal consistency.
- OAI26lib beyond AX/Spirit.lean: the worker's text holds that one file. The declaration names under ANG, GD, DT and the other AX files, and the statuses "proved in the collection's Lean development", are carried as filed and were not opened.
- ActivationOfProjectedProductsPartIV, InterpolationAtRetainedPlaces, ObstructionToMixing, SamplingFromExpandingNets and SimultaneousArithmeticRealization Parts I–III: board packages without a README I can read; the sentences about them (Conventions, Downstream consumers) were not checked.
- Zie95: uncertified; Lecture 1 was not opened.
- No Lean was run; the elaborated type of the headline was read from the worker's record and compared with 3.10(e).

## Source issues

- none

Source independence: 14 passages compared with 2 sources (OAI26TSF at twelve locators, OAI26lib AX/Spirit.lean at two), none shared; largest share OAI26lib, 16 of 18 locator lines; contents compared with OAI26TSF §8.3 (independent: Layers 2 and 3 have no subsection of their own there, Layer 4 draws on §§8.6, 8.7 and 14); the file list of OAI26lib could not be read beyond one file, so the arrangement was not compared with it.

Research link: The activation inequality of 4.15 is Assumption 8.62 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", which that collection's formal assemblies use for its statements on zeros and ranks of elliptic L-functions; the sandwich rests on Fourier–Motzkin elimination (Ziegler 1995). Rests on the README and on OAI26TSF §8.3, Definition 8.61.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps whose headline targets are carried by the OpenAI mathematics collection) meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib, both unrefereed (venue read from the manuscript and the repository path). Field: mathematics (convex geometry and entropy inequalities for number theory). No cited author matches the pull request's author. The sandwich also rests on Ziegler, Springer GTM 152, 1995 (not opened).

## For the human reviewers

- Not tested: OAI26lib carries 16 of 18 locator lines, and only AX/Spirit.lean of it was readable here; wording and arrangement were not compared with its other files.
- Supplier absent: ActivationOfProjectedProducts (Part I) has no README on main, at an open head or on the board; its section ids in this README are the expected ones, and the `*Needs:*` lines omit it by an earlier settled decision.
- Licence: the README states that OAI26TSF and OAI26lib are machine-written, unrefereed and under Apache-2.0 (References, `sources.toml`); the licence text itself was not opened here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3da26b7e75abcd811b38e7068ec12138afd6b9e5", "job": "RT-ActivationOfProjectedProductsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
