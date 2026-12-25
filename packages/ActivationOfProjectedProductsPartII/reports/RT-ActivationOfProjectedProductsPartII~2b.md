<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45189#issuecomment-8067045576 -->
Red team round 2 pass b (claude) of 4b06598

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (OAI26TSF at ten places: the opening of §8.3, the copying paragraph of §8.3.1, Definitions 8.26, 8.27, 8.28, 8.41, 8.42, 8.61, Proposition 8.43, Assumption 8.62; OAI26lib AX/Spirit.lean at three), none shared beyond formulas, declaration names and four-word standard phrases; largest share OAI26lib, 17 of 18 locator lines; contents compared with OAI26TSF §8.3: independent (the manuscript treats splices before deducibility and has no run matching Layer 2, 3.10 or Layer 4); the file list of OAI26lib beyond AX/Spirit.lean could not be read, so the arrangement was not compared with it.

**Research link:** 4.15(c) is the inequality that OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", assumes as Assumption 8.62 and reduces by Proposition 8.43; Layers 1–3 formalise the calculus of its §§8.3.1–8.3.3, and the sandwich rests on Fourier–Motzkin elimination (Ziegler 1995, Lecture 1). Rests on the README Summary and OAI26TSF pp. 184–222 (read).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (repository openai/math, unrefereed; venue read from the manuscript's running heads and the library file). Field: mathematics (convex geometry, entropy inequalities over number fields). Authors: OpenAI, not the pull request's author. Fit: only 3.10(e) is statable at the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and three format notes, none blocking. The one finding of round 1 (the choice of origin in 3.12(b) against 3.13(d)) is repaired, and no repair introduced an error. The whole README (714 lines), the whole `Suggested.lean`, the two supplier units with their declarations and the filed text (board issue 41536, §§1–17 and the preamble) were read line by line; every statement with a value was recomputed; the supplier sections were opened at the heads that add them and the library names at the pins. No statement, Check or route sentence was found false.

Source independence: 13 passages compared with 2 sources (OAI26TSF at ten places: the opening of §8.3, the copying paragraph of §8.3.1, Definitions 8.26, 8.27, 8.28, 8.41, 8.42, 8.61, Proposition 8.43, Assumption 8.62; OAI26lib AX/Spirit.lean at three), none shared beyond formulas, declaration names and four-word standard phrases; largest share OAI26lib, 17 of 18 locator lines; contents compared with OAI26TSF §8.3: independent (the manuscript treats splices before deducibility and has no run matching Layer 2, 3.10 or Layer 4); the file list of OAI26lib beyond AX/Spirit.lean could not be read, so the arrangement was not compared with it.

Research link: 4.15(c) is the inequality that OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", assumes as Assumption 8.62 and reduces by Proposition 8.43; Layers 1–3 formalise the calculus of its §§8.3.1–8.3.3, and the sandwich rests on Fourier–Motzkin elimination (Ziegler 1995, Lecture 1). Rests on the README Summary and OAI26TSF pp. 184–222 (read).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26TSF and OAI26lib (repository openai/math, unrefereed; venue read from the manuscript's running heads and the library file). Field: mathematics (convex geometry, entropy inequalities over number fields). Authors: OpenAI, not the pull request's author. Fit: only 3.10(e) is statable at the pins.

## Earlier findings, checked at this head

- **Round 1, pass b, F01 (P2): repaired.** 3.12(b) now reads "origin(x) is a fixed choice of a sector on which x is typed when one exists, and an arbitrary sector otherwise, made as a function of the set {K : Typed(K, x)} alone: signals typed on the same sectors have the same origin, and all signals that are not colorful have one common origin. So origin(x∘π) = origin(x)"; the Conventions say "every statement holds for every such choice"; the route of 3.13(d) cites 3.12(b). Recomputed on the refuting instance (d = 1, J = [0, 1], x typed on [0, 1]): x and x∘π are typed on the same sectors (2.6(b)), so both sides of 3.13(d) are trimmed from one sector along one list; with origin [0, 1] both are x∘π, with origin [−1, 1] they are L(x)∘π and L(x∘π). No new error: the two Checks of 3.12 assume origin(x) = K, a value an admissible choice can take at the set of sectors of x, and 3.12(e) covers every type sector.
- **Round 1, pass a, C01 (cite §1.5 and §1.6 on the `*Needs:*` lines of 3.10 and 3.11): disputed, and the reason holds.** The two units are not in ConvexAnalysisAndDuality until the port; the routes (lines 356, 388), the Dependencies paragraph of Layer 3 (line 479) and the contracts (lines 703–704) carry the ids. Not raised again.
- **Round 1, pass a C02 and pass b C01 (the route of the elimination unit): repaired.** The unit's route now reads "each Tau Ceti's scalar step `TauCeti.exists_nonneg_mul_le_iff` applied at each point `z` to the rows `aᵢ * t ≤ dᵢ` … it asks for no topology on `A`", and its `*Needs:*` line cites that declaration. At the pin (`TauCeti/Analysis/Convex/FourierMotzkin.lean`) it is stated over a linearly ordered field with `[Finite ι]` and no topology. Recomputed: F_i(z + t·b) ≤ 0 is a_i·t ≤ −F_i(z), so d_i = −F_i(z) as the route says, and a free parameter is t₁ − t₂ with two successive nonnegative eliminations.
- **Round 1, pass a, C03 (the word "rig"): repaired.** Conventions: "The *rig* of a context c of a kit's flow is this roadmap's name for the product of the reels of the desks of c, with port to Ω_c … ready, hence a station, by the clause of the API of that section that products of ready reels are ready". PressureLawsAndTaggedPacketsPartIV §2.2 has both the setup paragraph and that API clause (Ready.prod).
- **Round 1, pass a, N02: repaired** (`TauCeti.IsConvexPolyhedron` in the cuts unit; the definition is in `namespace TauCeti`). **Pass b, N01: repaired** (the Check of 4.15 now says "which this Check alone uses and which take from 4.15 only the definitions of its clause (a)"). **Pass a N01 = pass b N02** (two adders of §1.5): settled as a renumbering at merge time; kept below as N01, one line.

## C01 — "Apart" in 3.13(c) is defined by "distinct members", and with members read as sectors rather than indices the resolution is false

An implementer who formalises "distinct members have disjoint interiors" as pairwise disjointness over the set of sectors of the family admits a family that lists one sector twice, and then cannot prove the first clause of (c). For K = [−1, 1], S = {1, 2}, R₁ = R₂ = K and x typed on K, the cover condition holds and proj_(R_i)(x) ≡ x for both i (3.12(d)), so the clause would read x ≡ 2x, that is, x transparent, which fails for the identity of a fresh station. The route (line 458, "one term remains, the others transparent by disjoint interiors") uses disjointness for every pair of distinct indices. In the definition (line 449) write "R_i and R_j have disjoint interiors whenever i ≠ j"; on the instance above the family is then not apart. The filed wording (board issue 41536, §13(c)) is the same and is made precise by this, not changed.

## C02 — The `*Needs:*` line of 1.1 omits two sections of PressureLawsAndTaggedPackets that its statement uses

1.1 takes "S a scene (PressureLawsAndTaggedPackets §1.1)" in its first sentence (line 56) and a mode's ports, which the Conventions take from PressureLawsAndTaggedPackets §1.9, in the definition of a booth; its `*Needs:*` line (line 79) and the Dependencies paragraph of Layer 1 (line 231) list §1.6 only, while the supplier contracts list §§1.1 and 1.9. No edge is lost (the roadmap is already a supplier through §1.6), but a reader of the line is not sent to the two definitions. Write `PressureLawsAndTaggedPackets §§1.1, 1.6 and 1.9` in both places.

## C03 — 2.6(b) drops the filed remark that, for a root, the clause on spots needs no condition

The filed §6(b) (board issue 41536) ends its clause on functions of the symbol of a spot with "(for a root with no condition)"; 2.6(b) (line 241) carries the clause for "a spot lying in all large sound charts" and not the remark. The clause is carried, so this is no departure; the remark tells a reader that the hypothesis is automatic for roots, which the README otherwise leaves to Part I. Restore the six words, or say after the clause that a root lies in every chart.

## N01 — Two texts add a section 1.5 to ConvexAnalysisAndDuality

The open pull request that adds SimultaneousFeasibilityOfPricesPartII adds a different §1.5 (alternatives for convex sets) at the end of the same layer; the second to merge renumbers its addition and its citations (here lines 356, 388, 479, 614, 637, 662, 703–704 and the docstring of `polyhedralCone_sandwich`).

## N02 — Two Checks point forward without saying that only the Check does

The Checks of 1.2 (line 115) and 1.5 (line 200) use 1.3(d) and 1.18, and 1.18 needs 1.2 and 1.3. The Check of 4.15 now says "which this Check alone uses"; the same clause in these two would keep a reader from seeing a cycle.

## N03 — A suggested Check for C01

After the two-piece partition in the Checks of 3.13: "the family (K, K) is not apart, and for it the resolution would read x ≡ 2x".

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, ω for d = 1 | [−1, 1]; [0, 1]; ℝ | (1/2)[s/√(1+s²)]: 0.707107; 0.353553; 1; density c₁(1+s²)^(−3/2), c₁ = 1/2 as PressureLawsAndTaggedPacketsPartIV §5.10 | holds | none |
| Conventions, sides and vertical faces | e_∗, −e_∗, p₁ − p_∗; d·e_∗ | e_∗(dir s) = 1: side ∅; all slopes; {s ≤ 1}; Riesz vector d·(1, 0), site core(d) | holds | none |
| 1.1 offers | z = 0; chain Offer(u; w; c), Offer(u + w; w′; c′); cold booth at 0 | q(u) ≤ q(u + w) ≤ q(u) + c so c ≥ 0; q(u+z+w′) ≤ q(u+z+w+w′) ≤ q(u+z) + c + c′; q(0) = 0 | holds; Checks true | none |
| 1.1(b) booth inequality | s ∈ (0, 1), s → 0 | (1−s)p + s(p + r/s) = p + r; s·solo(f, r/s) = solo(f, r); bound (1−s)q + s·c₀ + solo | holds | none |
| 1.2 sign of types | fresh station of [−1, 1], two labels | solo(id, e_∗) = 0.707107·0.693147 = 0.490129 > 0 with e_∗ ≥ 0 on K | opposite sign excluded | none |
| 1.3(a)–(d) | U = {0}, V = {0, p}; U = V; p ≤ 0 on K; e_∗, −e_∗, m₁ on [−1, 1]; ι = ∅ | h_V − h_U = p⁺; 0; rise 0; mass 0.707107, 0, (1/2)(1 − 1/√2) = 0.146447; rise(c·e_∗) = max(c, 0) | holds | none |
| 1.3 route, width limit | t → ∞ on camp_t | on {⟨g, n⟩ < 0 for every normal} = interior of cone(K) the t-rows drop out: √(2π)∫_(cone K)(h_V − h_U)dγ, equal to the displayed integral by §5.10(d) | agrees with §5.10(e) | none |
| 1.4(a), (b) | E\|N(0, σ²)\| ; A ≤ 0 with A + B ≤ 0 and > 0; f = 0; f = −e_∗, g = 0; f = m₁ − m_∗, g = e_∗; f = c·e_∗, c > 0; ι = ∅, c = −1, b = 2 | √(2π)·σ√(2/π) = 2σ; right side ≥ \|2A\| + 2A = 0, resp. 2(A+B); 0 ≤ 2‖ĝ‖²; 0 ≤ 0; √2·0.146447 = 0.207107 ≤ 2; c²·mass(K) > 0 (control); 1 ≤ 8 | holds; control fails as claimed | none |
| 1.5(b) | offered prices [5, ∞) with c = 3 and c = 5 | hypothesis fails at e = 5; holds and 5 is offered | holds | none |
| 1.5(c) | Step 1, Step 2; r = 0 with f = g = id in ℤ/2 | r + sp = (p + r) − (1 − s)p; price (1−s)e + 2s²‖p̂‖²rangeLog f/‖r̂‖ < e; p ≤ p + r on L; w, w + r ≤ 0 on K and L; p − P_s = s(p − w); control: f + g = 0 known, solo(id, e_∗) = 0.490129 | holds; r ≠ 0 needed | none |
| 1.18 | ι = ∅; [−1, 1] with two labels; a redundant form | e = log #A, height 0 (the fresh desk of PressureLawsAndTaggedPackets §2.3: e = log#α, ht = 0); 0.490129, as §5.11 Checks; faces exclude 0 (§5.10), chamber unchanged | holds | none |
| 2.6(c), 2.7(a) | split of [−1, 1] at 0; m = 1; d = 0, d = 1 | 2·0.353553 = 0.707107; e = 0; solo(f, 0) = 0, solo(id, e_∗) = e(x) > 0 | holds | none |
| 2.8 | ground in the realm of 2.9; vert(c) from ground by move; constants | D·(P(−2w) + 2w·e_∗) = 0 at P(t) = t·e_∗; needs c ≤ t for all t, so not derivable (the rules do not make typed signals transparent); read on the empty family | consistent | none |
| 3.10(b) | [−2, −1], [1, 2] | slope (r₁s₁ + r₂s₂)/(r₁ + r₂) fills [−2, 2]; r = (p + t·dir x) + (q + t·dir y) for interior r | holds | none |
| 3.10(c), (d) | ι = ∅; disjoint X, Y | hypothesis ⇔ c ≤ min(a, b), f = min(a, b)·e_∗; level-1 sums of cone(X) have slope in X, hypothesis vacuous | holds | none |
| 3.10(e), `polyhedralCone_sandwich` | route; V = 0; X = V ≠ 0; V = ℝ, X = Z = ℝ, Y = 0, ℓ = a = id, b = c = 0 | (p, a p), (q, b q), (−r, −c r) ∈ bad; ℓ(p+q) = 0 forces p = q = 0, else scaling gives a p + b q − c(p+q) ≥ 0 > −1/ℓ; f = 0; positivity fails, statement vacuous; control: f = id and f = 0 both forced, (0, −1) ∈ bad through p = −1 | true as typed; Lean = README | none |
| 3.11(a) | f = 0; ±c·e_∗; ι = ∅; m₁ − 2m_∗, 2m_∗ − m₁, m₁ on [−1, 1] | all only; all, none; never a split; s − 2 < 0, 2 − s > 0, [−1, 0] and [0, 1]; exclusivity since f∘dir affine and zero on an open set forces f = 0 | exactly one | none |
| 3.11(b), (c) | constant x; d(t) ≥ max_K P(t)(dir s) | residual constant, held by read; P(t) ≤ d(t)·e_∗ on K, rule move | holds | none |
| 3.12(a), (d), (e) | two pieces of one signal; x typed on J; proj_J(0) | (y − w) + (z₁ − z₂) transparent, pivot gives y ≡ w; constant path, J ⊆ side of each face; a constant, transparent | holds | none |
| 3.12 Checks | K = [−1, −1/2], J = [1/2, 1]; K = [−1, 1], J = [0, 1], both orders | 1/2 − s ≥ 1: none, trim 0; −m₁ splits into [0, 1], [−1, 0], the rest all: L(x) | holds | none |
| 3.13(a), (b) | a face of L_i that is none on K′; transparent x with L ∩ J = ∅; vertical form | f > 0 on the interior of cone(K′), ≤ 0 on cone(L_i); g ≤ t·e_∗ on L and ≥ Q(t) on J by 3.10(d); Q = vert(c) gives c ≤ a·p_∗ + b·q_∗ | holds | none |
| 3.13(c) | R₁ = [−1, 0], R₂ = [0, 1]; a cell inside R_i; a cell missing every R_i; M ⊆ N; R₁ = R₂ = K | one term survives; none exists under the first cover condition, both sides transparent under the others; family {N}; x ≡ 2x | holds for families apart by index | C01, N03 |
| 3.13(d), (e) | origin [0, 1] and [−1, 1] with J = [0, 1]; cells inside J or with cone interior off cone(J) | x∘π both sides; L(x)∘π = L(x∘π); both trims ≡ y′, resp. 0 | holds | none |
| 4.14(e) | w = 2, n = 2, z = 0.3; u = n; w = 0 | knots ∓1/2, tangents 0.05 and −0.55; i = n − 1, \|u − (i + 1/2)\| = 1/2; knots coincide, 0 ≥ 0 | holds | none |
| 4.14 Checks | I = ∅; a valid block without edges; n = 0; ι = ∅ | claim 0, load 0; nonempty I, R, J would give an edge, and J ≠ ∅ with R = ∅ forces #I = 0: claim 0; no x-slots, payoff 0 (ActivationOfProjectedProductsPartIII §2.18); exponents 2 and 1 | holds | none |
| 4.15(c) | no edges; a = b = 1/4, k = 2; b − a = 1/(2k); R = ∅; I = ∅ | every claim 0 so c ≤ 0, left ≤ 0 ≤ right; factor 1, coefficient 8; factor 0; 0 ≤ 0; 0 ≤ (2k + 1/a)(yCap − H(g)) | consistent; equals `Spirit` of OAI26lib (lines 53–84) | none |
| 4.16 | ι = ∅, k = 3; δ = 0; (f) at m = 2^k, B = ℤ/2; (e) | xCap = log 8·D/Z; fee 0; (d) recovered; p_∗ = 1 − q_∗, q_∗ ∈ [a, b] | holds | none |
| unit 1.5 (elimination) | A = B = ℝ, F₁ = y − x, F₂ = −y; n = 0; B = 0; affine rows y ≤ −1, −y ≤ 0 | resultant −x, projection [0, ∞); both sides A; G = F; pair (0, −1), empty set | true as typed | none |
| unit 1.6 (cuts) | P = [−1, 1], g = x, x − 5, 0; m = 0; P open | (−1, 0), (0, 1); P and ∅; formula gives ∅ (control); the one piece P; conclusion still true (closedness is used by the route only) | true as typed | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes (head that adds it) | yes: reads, exact and probe, tests | C02 |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes: sites, core, Mix_t; records, holding, Good, scale_t, Mix_t; costs with mono, free, convex | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: horizon, reels, prices, stations, labs with the ten laws, the lab's price, the simple lab, API (Roll.tendsto, Roll.cold_zero, Roll.fin_le, Stock.price_push, Stock.scale); charts in 5.10(f) | |
| 1.1 | ArithmeticTensorProductFormulaPartX §2.4 | yes | yes: sites, core and site maps, recalled from PressureLawsAndTaggedPacketsPartII §1.1 | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes: setup of a kit, products of ready reels | |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: copy at the nonarchimedean flavours (cold among them), s ⊆ r finite, s nonempty | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: desk_H; 5.10(e) for U ⊆ V finite, U nonempty | |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes | yes: w(S) = √(2π)∫max⟨g, x⟩dγ | |
| 1.3 | PressureLawsAndTaggedPackets §§1.7 and 1.9 | yes | yes: ent_c; H_x, e_x | |
| 1.4 | ArithmeticTensorProductFormula §§1.1 and 1.3 | yes | yes: 1.3(a) has w({x, y}) = ‖x − y‖ | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (d) for H ≥ 0 continuous, homogeneous of degree 1 | |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: the fresh sector station; (a) under WAPI, (b) without, both for a kit with an estate; 5.10(f) | |
| 2.6 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: ht_nonneg, ht_prod; mass | |
| 2.7 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes: 1.1(c) Q(v, s + x, t shifted by x) = Q(v, s, t); 2.3(a) "the flow of the setup of every kit satisfies the flow laws" | |
| 3.10 | ConvexAnalysisAndDuality Layer 1 (Fourier–Motzkin elimination) | the unit this package adds as §1.5 | yes: projection along a finite-dimensional factor, continuity of the G_j | N01 |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (a) cone(K) = {f ≤ 0 for every face} | |
| 3.11 | ConvexAnalysisAndDuality Layer 1 (cuts of a convex body) | the unit this package adds as §1.6 | yes, with m = 1, P = K | |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: sectors, mass, density of Λ in (c) | |
| 4.14 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes: chunks, Wet (scalar and matrix cases), payoff, fleets, as the filed §14(d); its `*Needs:*` is "nothing beyond the libraries" | earlier in the merge order |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11 | yes | yes | |

The sections of ActivationOfProjectedProducts stand in the statements, the Dependencies paragraphs and the contracts, not on `*Needs:*` lines, by the earlier settled decision; see "Not verifiable".

## Dependency and section checks

    depcheck: 131 roadmaps, 627 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ArithmeticTensorProductFormula (#7719 at ad5954d); ActivationOfProjectedProductsPartIII (#8480 at 872a870)
    sections: 0 finding(s) against 85186981ea72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line.

## Verified sound

- Declarations read: 1 of `Suggested.lean` and 2 of the supplier units. `polyhedralCone_sandwich` against its elaborated type: `[FiniteDimensional ℝ V]`, three `PointedCone.DualFG LinearMap.id` hypotheses (Mathlib `PointedCone.DualFG`: `∃ s : Finset M, dual p s = C`, the pairing Tau Ceti's `PointedCone.fg_iff_dualFG` uses), positivity of ℓ on the nonzero points of X and of Y, the level-1 inequality; it is README 3.10(e). One theorem, no definition, no `set_option`, no sorry'd data; the three imports exist at the pin.
- Headline theorems: capacity (1.3), the pivot (1.5), the sandwich (3.10), the angular projection with the resolution (3.12, 3.13), the activation inequality (4.15). The sandwich for cones is stated; the docstring names the others with the carriers each lacks, none of which the pins have. Nothing is padding: the pins have the scalar and one-parameter elimination steps, Minkowski–Weyl and Farkas, not the sandwich.
- Targets read: 18 sections (1.1–1.5, 1.18, 2.6–2.9, 3.10–3.13, 4.14–4.17) with every clause, and 2 supplier units. Checks tested: 37 of the README and 6 of the units; none false, vacuous or a restatement.
- Library names opened at the pins: Mathlib `Filter.limUnder`, `le_of_tendsto_of_tendsto`, `MeasureTheory.integral_mono_of_nonneg`, `parallelogram_law_with_norm`, `ProbabilityTheory.stdGaussian`, `Module.finBasis`, `PointedCone.DualFG`, `Submodule.FG.map`, `Convex.closure_interior_eq_closure_of_nonempty_interior`, `InnerProductSpace.toDual`, `Nat.floor`, `abs_sub_abs_le_abs_sub`; Tau Ceti `TauCeti.exists_nonneg_mul_le_iff`, `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron`, `TauCeti.IsConvexPolyhedron.sweep`, `PointedCone.fg_iff_dualFG`, `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`, `TauCeti.Convex.signCell` with `isOpen_signCell`, `closure_signCell`, `iUnion_signCell`, `signCell_disjoint`. The README's account of each (rows of the one-parameter elimination, a_j·g_i − a_i·g_j for a_i < 0 < a_j; the scalar conditions) agrees with the statement at the pin.
- Supplier units: ConvexAnalysisAndDuality Layer 1 on main ends at 1.4 and its README names neither 1.5 nor 1.6; both units have the form of 1.4 (heading, bold headline with its Lean name, proof route, needs line, Checks), no source line, no record line, no gap wording; neither is stated in Mathlib, Tau Ceti (which has preimages and sweeps of polyhedra and the sign cells of an arrangement on the whole space, not projections along a factor or cuts of a body) or another roadmap. Their declarations match the prose (index sets for ε, `(g i).linear ≠ 0`, nonnegative μ, vanishing on `{0} × B`). 1.18 is the third planned statement, a section of this roadmap that says where it belongs.
- Ownership: `polyhedralCone_sandwich` and the two unit names are declared in no roadmap on main or at an open head; no other roadmap states the sandwich.
- Sibling citations checked: the 23 rows above; in prose ConvexAnalysisAndDuality §§1.3, 1.4, 2.4, ScatteringDiagrams §1.1 and TensorProductCombinatorics §1.3 on main; LowRankRandomizedAndTensorApproximation §3.6 (the width increment along a polyhedral cone, at the head that adds it, cited there by PressureLawsAndTaggedPacketsPartIV §5.10(e)); ArithmeticTensorProductFormulaPartX §2.5; PressureLawsAndTaggedPackets §§1.1, 2.1, 2.3; the contract of ActivationOfProjectedProductsPartV for this roadmap (the sections the Downstream paragraph lists) and SimultaneousArithmeticRealizationPartIV. ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmaps and TateShafarevichFiniteness is on main.
- Locators verified: in OAI26TSF, §8.3 (p. 184), §8.3.3 (p. 189), Definitions 8.24 (p. 186), 8.25 (p. 187), 8.26–8.28 (p. 189), the triple crossing lemma (ends p. 191), Definitions 8.41–8.42 and Proposition 8.43 (p. 203), Definition 8.61 and Assumption 8.62 (p. 222), Theorem 14.1 (p. 387), each on the printed page given, with items 4, 5, 8, 9 and 10 of 4.17 against the text; in OAI26lib, the seven declarations of AX/Spirit.lean for 4.15.
- Policy: the pull request changes only the package folder, its reports and the two units; no pull-request number, machine path, process narrative or `lemma` in the README, the Lean file or the units; every section has locators and a `*Needs:*` line. The T2 routes name the library's steps as filed; the laws of PressureLawsAndTaggedPacketsPartIV §2.2 they cite (Roll.cold_zero, Roll.fin_le, Stock.scale, Stock.price_push, Ready.prod, ht_nonneg, ht_prod, desk_H) are in that section's API.
- Filed text: 17 sections and the preamble compared (board issue 41536); departures: none. §6(c), first sentence, is 1.18; §14(d) is cited from ActivationOfProjectedProductsPartIII §2.18, which states it identically; the two additions of §10 are the units 1.5 and 1.6; §12(b) is carried as corrected by the finding of round 1; the filed LowRankRandomizedAndTensorApproximation §3.1 follows that text to §3.6; statuses agree section by section. C01 and C03 make a filed wording precise and restore a filed remark.

## Not verifiable

- ActivationOfProjectedProducts (Part I): no README on main, at an open head or on the board (the board holds its filed text and reports). Its cited sections (§§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.11, 5.12 with their clauses) could not be opened; what Layers 2–4 take from them was checked for internal consistency only.
- OAI26lib beyond AX/Spirit.lean: the declaration names under ANG, GD, DT and the other AX files, and the statuses "proved in the collection's Lean development", are carried as filed.
- ActivationOfProjectedProductsPartIV, InterpolationAtRetainedPlaces, ObstructionToMixing, SamplingFromExpandingNets and SimultaneousArithmeticRealization Parts I–III: no README readable here; the sentences naming them (Conventions, Downstream consumers, 4.17 item 10) were not checked. None is a supplier.
- Zie95, Lecture 1: uncertified, not opened.
- No Lean was run in this pass; the elaborated type of the headline is the one recorded for this head, and the units' declarations were read against the pinned definitions.

## Source issues

- none

## For the human reviewers

- **Not tested.** OAI26lib carries 17 of 18 locator lines and only `EllipticRank/Apex/Spirit.lean` of it was readable; wording and arrangement were not compared with its other files, nor `polyhedralCone_sandwich` with ANG/Balance.lean.
- **Supplier absent.** ActivationOfProjectedProducts (Part I) has no README anywhere; this README cites its expected ids and keeps them off the `*Needs:*` lines. Before the port, Part I must precede this roadmap and those lines be restored.
- **Licence.** OAI26TSF and OAI26lib: repository openai/math, recorded as Apache-2.0 with the copyright placeholder unfilled (`sources.toml`, filed licence paragraph); the licence text was not opened here.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4b065982a808b472bba97d96a246c14c9040c156", "job": "RT-ActivationOfProjectedProductsPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
