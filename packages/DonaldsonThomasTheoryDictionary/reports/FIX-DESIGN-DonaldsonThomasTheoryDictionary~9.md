# FIX-DESIGN-DonaldsonThomasTheoryDictionary~9

This round repairs review REV-DESIGN-DonaldsonThomasTheoryDictionary~8: F01 and C01. It also
settles the review's question for the author on 8.2. That question turned out to point at a
false definition, which is repaired here. Files changed, relative to
`packages/DonaldsonThomasTheoryDictionary/`: `design/README.md` and `design/plan.json`.
`sources.toml` needed no change.

## F01 (P2) — applied

2.5 "L-charts" now fixes ω_L = −dλ_L on T^*L, with λ_L the holomorphic Liouville form, so
ω_L = Σ dx_i ∧ dy_i (BUS19 Definition 1.15, p. 12). It notes that Definition 1.14's Darboux sign is
opposite and unused, and names both forms in the symplectomorphism. A new Check gives the review's
ℂ² instance: x³/3, or −x³/3 under the other sign.

## C01 (small correction) — applied

6.3, fourth Check: "ε̄^(2) = … = ½(1 − 𝕃)δ₂" is now stated "in K(St/𝔐)". A sentence adds the SF(𝔐)
form, [BGL₂ → 𝔐] − ½[BB → 𝔐], and shows that Π^vi_1 fixes it. The Layer 6 Examples line takes the
same words.

## Question for the author (8.2, Generators) — applied

8.2 "Generators" followed DHSMB §1.2, which works at the level of K(A). It now follows DHSMB §6.4.3:
G_(A,a) is defined per component a ∈ Φ⁺_A and summed over cl⁻¹(m). A clause says the §1.2 form
agrees when cl is injective. A new Check (two loops, cl(i, j) = i + 2j) separates the two forms.

## Evidence

**F01.**
- BUS19 Definition 1.14 (p. 12; BUS19 line 583) writes Darboux coordinates with ω = Σ dy_i ∧ dx_i.
  Definition 1.15 (p. 12; lines 591–592) writes the canonical form on T^*N as Σ dx_i ∧ dy_i = −dα,
  with α = Σ y_i dx_i.
- §2 (a) (p. 14; lines 706–713) identifies (S, ω) with T^*U for L-charts. §2 (b) (p. 15; line 719)
  uses (S, −ω) = T^*V for M-charts. The paper never says which form T^*U carries, so the review is
  right that 2.5 left the sign open.
- **The review's instance.** Take ω = dx ∧ dy on ℂ², L = {y = 0} and M = {y = x²}.
  - Under Σ dx_i ∧ dy_i the identity is a symplectomorphism, M is the graph of x² dx = d(x³/3), and
    s = x³/3 + (x⁴).
  - Under dy ∧ dx the map is (x, y) ↦ (x, −y): its pullback of dy ∧ dx is d(−y) ∧ dx = dx ∧ dy. M
    goes to the graph of d(−x³/3).
  - S⁰_X(X) = ℂ·x³ by the first Check of 2.1, so the two sections differ.
- **Why this sign.** It is the one of BUS19 Definition 1.15, which the review proposed. It is also
  the sign of the pinned Tau Ceti (f98bd9c) and of the real cotangent bundles on main:
  - `TauCeti/Geometry/Symplectic/Cotangent/Basic.lean` docstring: "ω = −dλ, where … λ_(q,p)(δq,δp)
    = p(δq)".
  - `TauCeti.strongDualCotangentSymplecticForm_real_dq_dp`
    (`TauCeti/Geometry/Symplectic/Cotangent/SignConvention.lean` line 135): ω(∂_q, ∂_p) = 1.
  - SymplecticGeometry/CotangentLagrangian, Conventions item 4: "ω = −dλ, equal to Σ dqᵢ ∧ dpᵢ".
- **What the sign does not affect.** BUS19 Theorem 3.1 is cited for existence and the canonical
  bundle, and it holds under either sign. A fibrewise negation turns an L-chart for one sign into an
  L-chart with function −f for the other, so the structures for the two signs are s and −s. The
  canonical bundle K_L|_(X_red) ⊗ K_M|_(X_red) and the orientations are the same for both.
- **Ownership.** The holomorphic Liouville form is defined inline in 2.5. `roadmaps grep -i
  --readme-only 'Liouville form'` (main and open heads) finds only real cotangent bundles:
  SymplecticGeometry/CotangentLagrangian §1.2, DGFloer, ContactGeometry, IntegrableSystems and
  HamiltonianReduction. ComplexManifolds §7.5 constructs the holomorphic cotangent bundle, and its
  Milestone 7 takes the total-space manifold from Mathlib. No roadmap owns the holomorphic form.

**C01.**
- In SF(𝔐) (6.1) the only relations are the cutting relations, so the identity
  [BB → BGL₂] = (1 + 𝕃)δ₂, a Zariski-fibration relation of K(St/𝔐), is not available there. The
  6.2 Check already says "in K(St/𝔐)".
- **The added SF(𝔐) sentence, computed by 6.1's formula.** Take B ⊆ GL₂ upper triangular with
  T = diag and Δ the scalars.
  - N_B(T) = T, so W = 1. Off Δ, C_B(t) = T (from qb = aq with a ≠ b); on Δ, C_B(t) = B.
  - μ₁(Δ) = 1 and μ₁(T ∖ Δ) = 0 − 1 = −1, so Π^vi_1[BB] = [BB] − [BT]. Also Π^vi_2[BB] = [BT].
  - With Π^vi_1[BGL₂] = [BGL₂] − ½[BT] (6.1 Check):
    Π^vi_1([BGL₂] − ½[BB]) = [BGL₂] − ½[BT] − ½[BB] + ½[BT] = [BGL₂] − ½[BB].
- I did not add the review's claim [BB → 𝔐] ≠ (1 + 𝕃)δ₂ in SF(𝔐). It is not needed for the
  correction, and a rigorous separating functional needs a constructibility statement for
  stabiliser-type loci that I did not verify.

**8.2 question.**
- DHSMB §1.2 (p. 4; DHSMB lines 177–190) defines G_m for m ∈ Φ⁺_(K(A)) on M_(A,m) =
  ⊔_(a ∈ cl⁻¹(m)) M_(A,a) (lines 985–986). DHSMB §6.4.3 (p. 30; lines 1451–1466) defines G_(A,a)
  per component a ∈ Φ⁺_A, then G_(A,m) = ⊕_(a ∈ cl⁻¹(m)) G_(A,a) and G = ⊕_(m ∈ Φ⁺_(K(A))) G_(A,m).
- DHSMB allows any surjective monoid map cl with finite fibres onto a monoid inside a lattice,
  through which the Euler form factors (§4.4, pp. 21–22, lines 1020–1030; §6.3.1, line 1362). 8.2
  makes the same assumptions.
- **Counterexample.** Take Q with two vertices, a loop at each, and A = Rep Π_Q. Then π₀ = ℕ², the
  Euler form is 2d_v e_v − 2d_v e_v = 0 at each vertex with no cross terms, and Σ_A = {(1,0), (0,1)}.
  Take cl(i, j) = i + 2j.
  - §6.4.3 gives G_(A,2) = G_(A,(2,0)) ⊕ G_(A,(0,1)).
  - §1.2 gives (u₂)_*IC(M_(A,1)) with M_(A,1) = M_(A,(1,0)). This lands on the component (2, 0)
    only, and no generator of any degree meets (0, 1).
  - DHSMB Lemma 6.5 (p. 28; line 1381) embeds IC(M_(A,(0,1))) = ℚ_(𝔸²)[2] in the BPS algebra sheaf.
    So the §1.2 form would contradict Theorem 1.1 (p. 5), while the §6.4.3 form does not.
- **Totally negative bullet, unchanged.** In the totally negative case it agrees with the new
  definition. Every component is non-isotropic, and a component a with cl(a) = m ∈ Σ_(K(A)) lies in
  Σ_A: a decomposition a = Σ a_j has cl(a_j) ≠ 0, since (a_j, a_j) < 0. Hence
  p(a) = p(m) > Σ p(cl a_j) = Σ p(a_j).
- **ℂ[x, y] Check, unchanged.** With cl = id it gives G_(A,l) = (u_l)_*ℚ_(𝔸²)[2] under both
  forms.

## Checks

- **Dependency check.** Run after the last edit:

  ```
  candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
  depcheck: 38 roadmaps, 156 edges, 0 problem(s)
  ```

  There is no UPWARD or CYCLE line. The counts equal the review's, so the edits add no edge.
- **Citations.** `roadmaps resolve` on the README reports no cross-roadmap citation and no Lean name
  that it cannot find. The edits add no backticked name.
- **plan.json.** A scratch sync script regenerated from the README:
  - the statements of 2.5 and 8.2, and the API statements `lCharts` (2.5) and `generators` (8.2);
  - the test `vect_k_constant_2_1` (6.3);
  - two new tests, `sign_of_omega_l_matters` (2.5, computation) and `generators_read_on_components`
    (8.2, non-example).

  A diff of the regenerated statements against the old ones shows only the edited bullets changed.
  `validate_plan` returns `[]`. The summary counts 12 layers, 39 targets, 178 tests and 5 gaps, all 5
  for suppliers.
- **sources.toml.** No source was added. BUS19 Definition 1.15 and DHSMB Lemma 6.5 are new locators
  for keys already recorded, and both keys keep their `cited_for` (2.5; 8.1 and 8.2). Both texts
  carry their own printed page numbers: BUS19 p. 12, and DHSMB p. 28 (its p. 30 running head
  matches the cache page). Nothing was fetched.
- **Lean.** There is no `Suggested.lean` at the design stage, so nothing was elaborated.
- **Form.**
  - The added lines have no LaTeX, machine path, extraction line number, gap token or process
    wording.
  - No section id, layer id or heading changed.
  - No added line is longer than 100 characters.

## Adversarial pass on the new text

| statement | instances | computed values | result | change |
|---|---|---|---|---|
| 2.5 ω_L = −dλ_L | T^*ℂ, λ = y dx | dλ = dy ∧ dx, so −dλ = dx ∧ dy = Σ dx_i ∧ dy_i | coordinate formula right | F01 |
| 2.5 λ_L tautological | covector ξ = Σ y_i dx_i, v = (δx, δy) | ξ(dπ v) = Σ y_i δx_i | λ_L = Σ y_i dx_i | none |
| 2.5 graphs Lagrangian | section s_α of a 1-form α | s_α^*λ_L = α, so s_α^*ω_L = −dα; zero for α = df | both signs | none |
| 2.5 sign Check | ℂ², ω = dx ∧ dy, L = {y = 0}, M = {y = x²} | identity: f = x³/3; for dy ∧ dx, (x, y) ↦ (x, −y): f = −x³/3; S⁰_X(X) = ℂ·x³ | distinct s | new Check |
| 2.5 old Checks | S = T^*U; L = M; L ⋔ M | identity chart f; f = 0, K = K_L^⊗2; f Morse | sign-free | none |
| 2.5 existence (cited) | negate fibres ν(x, y) = (x, −y) | ν^*(Σ dx ∧ dy) = −Σ dx ∧ dy; L-chart f ↔ −f | BUS19 3.1 holds for either sign | none |
| 6.3 K(St) identity | Vect_K, τ constant | ε̄^(2) = δ₂ − ½(1 + 𝕃)δ₂ = ½(1 − 𝕃)δ₂; (1 − 𝕃)/(𝕃(𝕃 − 1)²(𝕃 + 1)) = −1/(𝕃(𝕃 − 1)(𝕃 + 1)) | true in K(St/𝔐) | C01 |
| 6.3 SF form | B, T, Δ in GL₂ | W_B = 1; μ₁(Δ) = 1, μ₁(T ∖ Δ) = −1; Π^vi_1[BB] = [BB] − [BT]; Π^vi_1(ε̄^(2)) = ε̄^(2) | virtually indecomposable | new sentence |
| 6.3 algebra stabilisers | [BB → 𝔐] | B = units of upper-triangular matrices | in SF_al | none |
| 8.2 new definition, cl injective | π₀ ≅ K(A) | Φ⁺_A = Φ⁺_(K(A)); m ∈ Σ gives IC; m = l·m′ gives (u_m)_*IC, u = id at l = 1 | equals §1.2 form | none |
| 8.2 counterexample | two loops, cl(i, j) = i + 2j | cl⁻¹(2) = {(2,0), (0,1)}; §1.2 puts (u₂)_*ℚ[2] on (2, 0) only; §6.4.3 adds ℚ_(𝔸²)[2] on (0, 1) | forms differ | new Check |
| 8.2 cl hypotheses | same | surjective (cl(i, 0) = i), finite fibres, ℕ ⊂ ℤ, zero form factors, a_(m,m) = 0 | admissible | none |
| 8.2 totally negative | a ∈ cl⁻¹(m), m ∈ Σ_(K(A)) | (a_j, a_j) < 0 so cl(a_j) ≠ 0; p(a) = p(m) > Σ p(a_j) | a ∈ Σ_A; bullet unchanged | none |
| 8.2 ℂ[x, y] Check | cl = id, a = l | l = l·1, 1 isotropic; G = (u_l)_*ℚ_(𝔸²)[2] | unchanged | none |
| 8.2 real components | a real | M_(A,a) = pt (DHSMB Proposition 5.4 (1)) | G_(A,a) = ℚ | none |

## Supplier citations of the changed sections

The changed sections are 2.5, 6.3, the Layer 6 Examples and 8.2. No *Needs:* line changed. Headings
were checked on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | ComplexManifolds §§7.1–7.5 | yes ("Holomorphic trivializations" … "The holomorphic cotangent and canonical bundles") | yes | holomorphic T^*L; Milestone 7 takes the total-space manifold from Mathlib; λ_L, ω_L are defined in 2.5 |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes ("Analytic local models and scheme analytification") | yes | unchanged |
| 6.3 | 5.1, 6.1, 6.2 (this roadmap) | yes | yes | 6.1 formula for Π^vi_n used in the new sentence |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes ("Middle perverse sheaves") | yes | intersection complexes, unchanged |
| 8.2 | SchemeAndStackFoundations §1.33 | planned addition (good moduli spaces) | as contracted | unchanged |

## Notes for the maintainer

- **No names change for other roadmaps.** No section id, layer id, supplier addition, plan API name
  or Lean name changed. Two test names were added to plan.json.
- **Convention for consumers.** 2.5 now fixes ω_L = Σ dx_i ∧ dy_i on T^*L, the sign of Tau Ceti
  and of SymplecticGeometry/CotangentLagrangian. A consumer that reads BUS19 Theorem 2.1 in the
  Darboux coordinates of its Definition 1.14 gets the opposite sign there. 2.5 does not cite that
  theorem.
- **The 8.2 repair was a review question, not a finding.** It settles that question, which asked
  whether DHSMB §1.2 and §6.4.3 agree. They do not when cl is not injective, and the Check shows the
  case. This changes one bullet and adds one Check.
- **Source issue.** DHSMB §1.2 states the generators at the K(A) level only, which is correct when
  cl is injective. §6.4.3 is the general definition. This adds to the review's list of source
  issues.
- **Human-review questions.** Nothing was changed for the scope and licence questions in the
  review's section for human reviewers.
