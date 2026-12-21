# Review of LogVolumesOfLabelledMatricesAndTheirModelsPartII (pull request #7647 at b59f7bc)
**Verdict:** accepted

**Summary.** Possibly out of scope: every headline and central notion is located only in the unrefereed repository lsernau/abc-lean, which the maintainers' decision 1 does not name. A maintainer has decided that this pull request is in scope, so the whole folder was reviewed, and it is accepted with no finding: every statement, Check and route of Layers 9–13 was recomputed and holds, the 15 source locators and the 87 supplier citations of the `*Needs:*` lines resolve, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and one format note, none blocking; the scope and one licence question are left to the human reviewers.

## C01 — The line lemma that 9.2 uses is item (a) of LogVolumesOfLabelledMatricesAndTheirModels §6.2, not item (b)

A reader who follows the route of 9.2(a) to "§6.2(b)" (line 80) finds the raising of shifts of a convex log volume, f(v, p + c) = f(v, p) + #ρ·c, which says nothing about a convex function on E⁴. The statement used, that a convex F with F(t·w) ≤ t·γ for every real t satisfies F(b + w) = F(b) + γ, is §6.2(a) there; that roadmap's own list of consumers names "6.2(a)" for this use. The same letter is wrong in "the line lemma (§6.2(b))" under Scope and ownership (line 511) and in the supplier contract "§6.2(b): a convex function F with F(t·w) ≤ t·γ …" (line 551). Write §6.2(a) in the three places. The `*Needs:*` line of 9.2 cites the section and is right as it stands.

## C02 — The source proves the "only if" half of 10.4(a), not the "if" half

The source note of 10.4 (line 210) says that `smul_mem_hom` is "the 'if' direction for e ∈ ℕ" and that the converse is this roadmap's. As 10.4(a) is worded ("a has order ≥ e for f if and only if (a) ∈ hom(o, U(zero, −e))"), the "if" direction is: inclusion implies order. The source proves the other one: from `HasOrderGE a e` it concludes that `a • 1` maps the ball of depth 0 into the ball of depth e (LSABC26, Realization.lean, `smul_mem_hom`; line 253 of its text). So the note credits the source with the half the roadmap adds. Write "the 'only if' direction (order ≥ e gives the inclusion) for e ∈ ℕ".

## C03 — The description's list of pull requests that merge first leaves out the base roadmap

The description says "The open pull requests that must merge first are in the merge order below", and its `depends-on` and `merge-order` blocks end the chain with LatticeSystemsAtAPlaceAndIntegralStructures. LogVolumesOfLabelledMatricesAndTheirModels, which the README cites in every layer (§§3.1, 3.4, 4.1, 4.2, 6.1–6.4, 7.1, 8.1 and 8.3) and whose realisation is where this part starts, is not on main: it is the open pull request #7653, and neither block lists it. The right text adds it to both blocks, directly before this pull request.

## N01 — Sections of two suppliers are cited without the section sign

On the `*Needs:*` lines and in the Dependencies paragraphs, sections of LogVolumesOfLabelledMatricesAndTheirModels and of LatticeSystemsAtAPlaceAndIntegralStructures are written bare (`LogVolumesOfLabelledMatricesAndTheirModels 6.2`, `LatticeSystemsAtAPlaceAndIntegralStructures 2.1`), while those of the other three suppliers carry the sign. Each id follows its roadmap's full name, so the content repository's reader takes each of them as a citation and drops none; `§` before each would make the lines uniform.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.1 equality on a segment | L = ℝ², u(a) = (a, −a), p = −1, q = 1, r = 0; L = ℝ, u = abs | (0,1) ⊓ (1,0) = (0,0) = u(0); abs: 1 ⊓ 1 = 1 ≠ u(0) = 0 | holds; concavity needed | none |
| 9.1 route | general | val(X ⊓ Y) ≤ θ·val u(p) + θ′·val u(q) + (θ + θ′ − 1)·V ≤ val u(r) | holds | none |
| 9.2(a), (b) | ℝ², b = 2, p = −1, q = 1, r = 0; ℝ, u = abs, b = 0 | (2,1) ⊓ (2,−1) = (2,−1) < (2,0); (0,−2) < (1,−2); abs: left 1, right 0 | holds; affinity needed | none |
| 9.2 affine reduction | val − c | (val − c)(a ⊔ b) + (val − c)(a ⊓ b) = val a + val b − 2c; F − c convex | holds | none |
| 9.2 line lemma | W = E⁴, w = (a,a,a,a), b₀ = (b − r, 0, b − r, 0) | F(t·w) = t·h(a); F(b₀ + w) = val w(a); F(b₀) = val w(0) | holds; item (a) of §6.2 | C01 |
| 10.1(a) | κ = ∅; ι = ∅ | f([v ∣ 1], q) = f(1_ρ, q) = Σγ_j by (V1) both ways, (C1); empty box value 0 | holds | none |
| 10.1 clause on Φ | X = o^ι | val Φ(c, φ)(o^ι) = val U(zero, c)^ι = #ι·c; val o^ι = 0; exactness | derivable, as said | none |
| 10.1(b) | β ≤ γ same path; x versus zero | 2·max(β, γ) − β − γ = abs(β − γ); 2·pair_f((x, β), β) − 2β | holds | none |
| 10.1(e) | J₀, Δ_ℓ | pair((y, γ), γ) = max(γ, γ) = γ, so d = 0 | holds | none |
| 10.1 Check Δ_ℓ | a ≠ 0, labels 0, −e | max(0 − ord_ℓ a, −e − 0) | holds | none |
| 10.2 (A3)–(A5), direction of π | s = 1; Φ(s, 1) instead | π¹o = U(zero, −1), value −1 ≤ 0; box value −s·#ι; opposite: value 1, not ≤ o | holds | none |
| 10.2 Checks | Φ(c, ψ), c ≠ 0; β real | val Φ(c, ψ)o = c ≠ 0; val U(zero, β) = β ∉ (1/d)ℤ in general | holds | none |
| 10.3(a), (c), (d) | general | (f([[1; v] ∣ 1]) − Σβ − Σγ) − (f([1 ∣ 1]) − Σβ) | holds | none |
| 10.3 Check J₀ | v of rank r, depth n | −n·(#ρ − r) + n·#ρ = n·r | holds | none |
| 10.3 Check Δ_ℓ image | minors of [v ∣ diag ℓ^d] | Σd − min(ord det v_(R′,S) + Σ_(j∉R′) d_j) = max(Σ_(j∈R′) d_j − ord det v_(R′,S)) on both sides | holds | none |
| 10.3 Check chain rule | κ = ρ = 1, labels 0, −1, −3 | left −1 − (−3) = 2; minors: −1, −3, −4, max −1; (−1 + 4) − (0 + 1) = 2 | holds | none |
| 10.4(a) | e real; e ∈ ℤ | val((a)o + U(zero, −e)) ≥ −e, equality ⟺ (a)o + U ≤ U ⟺ (a) ∈ hom | holds, both directions | C02 (note only) |
| 10.4(b) | Δ_2: e = e′ = 1/2; e = −1, e′ = 2 | I_(1/2) = 2ℤ, product 4ℤ ⊊ I_1 = 2ℤ; I_(−1)·I_2 = I_2 ⊆ I_1 | holds | none |
| 10.4 Checks | ℓ = 2, a = 12; J₀ | ord 2: in I_2, not I_3; I_(3/2) = I_2 = 4ℤ; I_e = 0 for e > 0 | holds | none |
| 10.4(c) | a ∈ 𝔭^e | (O) of §7.1 gives order ≥ e for Δ_𝔭; (a) gives o → U(zero, −e) = π^e o | holds | none |
| 11.1 | κ = 3, ρ = 1 and κ = 1, ρ = 3 | join of four = (1 1 1)P + U[a_0]; meet value = Σβ_i − val(cU[a_0] + P) | holds | none |
| 11.2(a) | s = 0 in the window | val(U(p) ⊔ B_n) − val(U(p) ⊔ B_0) = pair(p, −n) − pair(p, 0) | holds | none |
| 11.2(c), (d) | b = (0, −n) and b = (0, 0); 0 ≤ s ≤ t | o ⊓ (…) cut; win_n(0) = o ≥ win_n(t·p) | holds | none |
| 11.2 Checks | β ≥ 0, −n ≤ β < 0, β < −n; a′ = (0,−1), c = (0,−2), n = 2 | max(min(β, 0), −n) = max(β, −n) − max(β, 0) in the three cases; B_2 ≱ B_1 | holds | none |
| 12.1(a)–(d) | (zero, −1/2), n = 1; β = −1/4, n = 1 | win_1 value −1/2, Λ_1 = B_1 value −1; −t/4 for t ≤ 4, −1/2 at t = 2, −1 from t = 4 | holds | none |
| 12.2 | λ = s + s′; a = b = (0, −1), c = 0 | c/λ on the segment; Λ(0) = o ≰ B_1 | holds; s + s′ > 0 needed | none |
| 12.3 | (y, γ), q = (s, l) | win_(s,n)(win_(0,s+n+l)U) = win_(s,n)U = (o ⊓ U(y, γ + s)) ⊔ B_n | holds | none |
| 12.3 Check | win(zero, −1/2) | value −1/2 at n = 1, 2; a ray needs −n/2 | holds | none |
| 13.1(b), (d) | β ≥ 0, β < 0; rays of F·(1,0), F·(1,ϖ) | windows o; B_n once t ≥ n/(−β); depthwise join value −1, ray join value 0 | holds | none |
| 13.2(a)–(d) | J₀, β ≥ 0, β < 0, β ≤ −n; n = 0 | 1 + lim(max(tβ, −1) − max(tβ, 0)) = 1 or 0; (c): 0 ≤ 0, n = n; val Λ_0 = 0 | holds | none |
| 13.3(b), (c) | J₀, v = (1), p = (zero, −1), n = 1, D = B_2 | limit of counts 0; cond(B_1; (1), B_2) = 1 | holds; B_n(ρ) ≤ D needed | none |
| 13.4(a), (b) | J₀, v = (1 1); Δ_ℓ, v = (ℓ); n = 0 | N(n) = n = n·1; Δ_ℓ: N(n) = n − 1, limit ray of ℓ·o + B_n is ⊤, dim 1; N(0) = 0 | holds; (H) needed | none |
| `Realisation` against the base's existence statement | clause by clause | the eight clauses agree with `exists_realisation` of LogVolumesOfLabelledMatricesAndTheirModels | same | none |
| restated definitions | 29 bodies | each identical, after whitespace, to the supplier's declaration of that name | same | none |

- Source locators: 15 of 15 sections checked against LSABC26 at commit 6b1a33c (Convexity.lean, Realization.lean, Model/Steps.lean, LogVolume/Basic.lean); every named declaration exists and states what the section says it states, with the one mislabel of C02.
- Library declarations opened at the pin: 19 Mathlib names of the supplier contract found in the files it gives (`segment`, `OrderDual`, `AffineMap`, `Multiplicative`, `Ideal`; `ConvexOn.translate_right`, `ConvexOn.comp_linearMap`, `neg_convexOn_iff`, `LinearMap.concaveOn`, `ConcaveOn.sub` in `Analysis/Convex/Function.lean`; `Filter.Tendsto.const_mul_atTop` in `Order/Filter/AtTopBot/Field.lean`; `Filter.Tendsto.eventually_ge_atTop`; `le_of_tendsto_of_tendsto` and its primed form; `tendsto_nhds_unique`; `tendsto_pi_nhds`; `Matrix.fromCols`, `Matrix.fromRows`; `NNReal` in `Basic/NNReal/Defs.lean`); the pinned Tau Ceti has no file naming metric lattices, calculi, lattice systems or log volumes.
- Cross-roadmap citations resolved: 87 on the `*Needs:*` lines (table below), each at the head of the open pull request that adds the cited roadmap; none missing.
- Automatic checks: all passed. Dependency check: `depcheck: 62 roadmaps, 224 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: 13 warnings, all `declaration uses 'sorry'`; no error. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) on a copy of the file: 0 of 13 theorems close. No padding.
- Headline theorems (README summary): orders as inclusions and the ideals (10.4(a), (b)); inclusions from convex values (9.2) and along segments (11.1); steps: existence and greatest lower bound (12.1(a)), cones (12.2), ray (12.3), dimensions (13.2(a), (b)); counts (13.3(c), 13.4(b)). All stated in the Lean file; 13.1(d) is named in the docstring as not formalised.
- Downstream use: counts for a homogeneous f (13.4(b)), 9 clauses: f convex → base §6.1; (H) → base §6.4, `IsHomogeneous`; realisation → 10.1; steps → 12.1, 13.1; product A, A_n → 13.3(a); cond → LatticeSystemsAtAPlaceAndIntegralStructures §2.2; B_n(ρ) → 10.2(b); v·A → its §4.1(c), `IsLimitRayOf`; dim → its §4.1.
- Downstream use: orders with local coefficients (10.4(c)), 5 clauses: family and (O) → base §7.1; a ∈ 𝔭^e → Mathlib ideals; realisation of Δ_𝔭 → 10.1; inclusion → 10.4(a); π^e o = U(zero, −e) → 10.2(a).

Overlap check: read LogVolumesOfLabelledMatricesAndTheirModels, LatticeSystemsAtAPlaceAndIntegralStructures, DimensionModulesAndDefinableSubspacesPartII, DimensionModulesAndDefinableSubspaces; the lattice system of a convex log volume and the steps of labels are handed to this roadmap by the first two (their scope sections), the realisation Ĉ_f stays with the first; 10.1(b), (c) restate its §§8.1 and 8.2 for every realisation, as the README says; nothing has two owners.

Source independence: 21 passages compared with 1 source (the 15 locators and 6 further: the routes of 9.1 and 12.3, the direction of π, and the docstrings of `join_inclusion_of_convexOn`, `isRayOf`, `labelWindow`), none shared beyond phrases the mathematics forces (at most 8 consecutive words); largest share LSABC26, 15 of 15 locators; contents compared with LSABC26's three files: independent (Layer 10 leaves out the frame section of Realization.lean and Layer 11 joins it to the head of Steps.lean; Layer 13 merges three of its sections; the order is forced by 9.2 → 11.1 → 11.2 → 12.1 → 13.1).

Research link: Layers 12 and 13 are the steps, their dimensions and counts from which LSABC26 (Sernau, with Claude, 2026, a rewriting of the release of Alpöge et al.) builds its Gaussian model, and 10.4(c) the orders used by its adelic lattices; README, Downstream consumers, and LSABC26 Steps.lean, module docstring.

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails: every headline and central notion is located only in LSABC26, the GitHub repository lsernau/abc-lean (2026, unrefereed, read at commit 6b1a33c); 10.4(b), 13.2(a) and 13.3(c) are the roadmap's own. Decision 1 names the alpoge-anon-claude release and openai/math, not this rewriting, and the release's files searched hold none of these notions. Field: mathematics. Authors: Sernau, Alpöge et al., Claude; none is the pull request's author. A maintainer has decided that it is in scope.

Citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | (a), (c) order dual |
| 9.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.2 | yes | yes | the line lemma is item (a) there; the README says (b) (C01) |
| 9.2 | ContinuousRankLatticesAndFiltrationsPartIII §3.1 | yes | yes | (a), (c) order dual |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes | yes | (a) symmetries fix zero, commute with dilations |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, order, actions, t·(c·p) = (tc)·p |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) frames, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.1 | yes | yes | (C1)–(C3); (b) zero ring |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values (a), orders (b) |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes | yes | existence of the lattices with the value formula |
| 10.1 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes | yes | Φ with (a), (b) |
| 10.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) continuity; completeness |
| 10.1 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strict calculi |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) ⊔, ⊓; (b) empty arity |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (c) boxes, powers; (d) direct sums |
| 10.1 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | (a), (b) |
| 10.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) modular, strictly increasing; (c) metric |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | (b) lax maps keep boxes |
| 10.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (a) lax, (b) isometry, (c) monoid |
| 10.1 | DimensionModulesAndDefinableSubspacesPartII §13.1 | yes | yes | (V1) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.1 | yes | yes | (A1)–(A5) |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes | yes | (a) balls, (b), (c) absorption |
| 10.2 | LatticeSystemsAtAPlaceAndIntegralStructures §1.4 | yes | yes | symmetries: exact, fix o, commute with π^s |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §3.4 | yes | yes | (a) symmetries fix zero, commute with dilations |
| 10.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, order, actions, t·(c·p) = (tc)·p |
| 10.2 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (c) boxes, powers; (d) direct sums |
| 10.2 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (a) lax, (b) isometry, (c) monoid |
| 10.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes | yes | cond and chain rule (c) |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.1 | yes | yes | (a) ⊔, ⊓; (b) empty arity |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (c) boxes, powers; (d) direct sums |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values (a), orders (b) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §7.1 | yes | yes | families with local coefficients, (O) |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.1 | yes | yes | existence of the lattices with the value formula |
| 10.4 | LogVolumesOfLabelledMatricesAndTheirModels §8.3 | yes | yes | Φ with (a), (b) |
| 10.4 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (P2), (P3), (P6), rules (a) |
| 10.4 | DimensionModulesAndDefinableSubspaces §2.1 | yes | yes | strict calculi |
| 10.4 | DimensionModulesAndDefinableSubspaces §3.3 | yes | yes | (a), (b) |
| 10.4 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (a) lax, (b) isometry, (c) monoid |
| 11.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) frames, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 11.1 | DimensionModulesAndDefinableSubspaces §1.1 | yes | yes | (P2), (P3), (P6), rules (a) |
| 11.1 | DimensionModulesAndDefinableSubspaces §2.4 | yes | yes | points: (b), (d), (e) |
| 11.1 | DimensionModulesAndDefinableSubspaces §3.2 | yes | yes | (c) boxes, powers; (d) direct sums |
| 11.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) modular, strictly increasing; (c) metric |
| 11.2 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | windows (a)–(d), (f), (g) |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, order, actions, t·(c·p) = (tc)·p |
| 11.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) frames, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 12.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, order, actions, t·(c·p) = (tc)·p |
| 12.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) frames, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 12.1 | LatticeSystemsAtAPlaceAndIntegralStructures §3.2 | yes | yes | monotone bounded nets converge to glb/lub |
| 12.1 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) continuity; completeness |
| 12.1 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) modular, strictly increasing; (c) metric |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (b), (c) closed order |
| 12.1 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e) sorting inequality, exponent 1 |
| 12.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) frames, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 12.2 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) continuity; completeness |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (b), (c) closed order |
| 12.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e) sorting inequality, exponent 1 |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | windows (a)–(d), (f), (g) |
| 12.3 | LatticeSystemsAtAPlaceAndIntegralStructures §3.1 | yes | yes | depth shifts, rays, (a)–(c) |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §1.1 | yes | yes | (b), (c) closed order |
| 12.3 | ContinuousRankLatticesAndFiltrationsPartIII §2.2 | yes | yes | (e) sorting inequality, exponent 1 |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | windows (a)–(d), (f), (g) |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | module of rays, (b), (c) |
| 13.1 | LatticeSystemsAtAPlaceAndIntegralStructures §4.3 | yes | yes | symmetries act on rays |
| 13.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, order, actions, t·(c·p) = (tc)·p |
| 13.1 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) frames, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 13.1 | DimensionModulesAndDefinableSubspaces §7.3 | yes | yes | (a) lax, (b) isometry, (c) monoid |
| 13.2 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | module of rays, (b), (c) |
| 13.2 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) frames, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 13.2 | LogVolumesOfLabelledMatricesAndTheirModels §6.3 | yes | yes | pair values (a), orders (b) |
| 13.2 | DimensionModulesAndDefinableSubspaces §4.1 | yes | yes | (a) modular, strictly increasing; (c) metric |
| 13.2 | ContinuousRankLatticesAndFiltrationsPartIII §2.3 | yes | yes | (b) subadditivity with val(⊥) = 0 |
| 13.3 | LogVolumesOfLabelledMatricesAndTheirModels §4.2 | yes | yes | (a) frames, frame_g(c·v) = c·frame_g(v), frame_g(0, β) = (zero, β) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes | yes | (a) balls, (b), (c) absorption |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.1 | yes | yes | windows (a)–(d), (f), (g) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §2.2 | yes | yes | cond and chain rule (c) |
| 13.3 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | module of rays, (b), (c) |
| 13.3 | DimensionModulesAndDefinableSubspaces §1.2 | yes | yes | (c) continuity; completeness |
| 13.3 | DimensionModulesAndDefinableSubspaces §4.4 | yes | yes | (b) boxes continuous in their sides |
| 13.3 | DimensionModulesAndDefinableSubspaces §7.1 | yes | yes | (b) lax maps keep boxes |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §1.3 | yes | yes | (a) balls, (b), (c) absorption |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §3.3 | yes | yes | limit rays (a) |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.1 | yes | yes | module of rays, (b), (c) |
| 13.4 | LatticeSystemsAtAPlaceAndIntegralStructures §4.2 | yes | yes | cond(A_m; t, B_m)/m → dim tA |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §3.1 | yes | yes | (c) c·zero = zero, dilations |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §4.1 | yes | yes | labels, order, actions, t·(c·p) = (tc)·p |
| 13.4 | LogVolumesOfLabelledMatricesAndTheirModels §6.4 | yes | yes | (H) |
| 13.4 | DimensionModulesAndDefinableSubspaces §3.4 | yes | yes | (b) images with ⊥ |

## Not verifiable

- Whether the release of Alpöge et al. carries convex log volumes and steps under other names: only the cached files of the release were searched, by identifier.

## Source issues

- none

## For the human reviewers

- Scope: all headline notions come from lsernau/abc-lean alone (unrefereed; a rewriting of the release that decision 1 names, which does not hold them by name). A maintainer has decided that this pull request is in scope.
- Licence: the two theorems of 9.2 in `Suggested.lean` agree in statement and in the binders u, p, q, r, b with `sup_inf_sup_le_of_convexOn` and its dual in lsernau/abc-lean, src/New/Model/Gaussian/LogVolume/Convexity.lean; the names differ.
