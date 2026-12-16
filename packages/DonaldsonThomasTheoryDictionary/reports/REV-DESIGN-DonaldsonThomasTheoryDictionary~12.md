<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7781509029 -->
Review (claude) of 40c3f6c

Verdict: needs_changes

**Source independence:** 17 passages compared with 14 sources (BEH09, JS12, BUS19, BBDJS15, TV07, LIE06, DAV24, GRO19, PAD23, KS08, PT09, LW15, MR24, JOY06), none shared beyond formulas, standard names and lists of data that can be written in one way (the longest common run is seven words, the name of the bundles of KS08 Definition 8); largest share KS08, 40 of 353 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

**Research link:** the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) with Bojko–Lim–Moreira (2024) the vertex algebras; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In the Check of 3.2 on `z₁² + ⋯ + z_n²`, the monodromy does not act on `H^(n−1)` of the Milnor fibre by `(−1)ⁿ` when n = 1

   A reader who takes the second Check of 3.2 (line 538) as the computation behind the headline statement of the overview gets a false intermediate statement in the first case, and an implementer who formalises the Check as written proves something untrue for n = 1. The Check says, with no restriction on n: "the Milnor fibre is homotopy equivalent to `S^(n−1)` and the monodromy acts on `H^(n−1)` by `(−1)ⁿ`. So PV = ℚ at the origin, `M = (−1)ⁿ` and τ = id."

   For n = 1, `f = z²`, the Milnor fibre is the two points `±√δ`, `H⁰ = ℚ²`, and the monodromy exchanges the two points: on `H⁰` it is the swap, with eigenvalues 1 and −1, not multiplication by `(−1)¹`. What is true is the statement on reduced cohomology: `H̃⁰(S⁰) = ℚ`, spanned by the difference of the two points, on which the swap is −1; and for n ≥ 2, `H̃^(n−1) = H^(n−1)`. The conclusion of the Check (PV = ℚ, `M = (−1)ⁿ`, τ = id) is correct for every n ≥ 1, since the stalk of PV is the reduced cohomology, as the next Check of the same section says for `x³` ("the reduced cohomology `H̃⁰`, of rank 2"). The source makes the same distinction: BBDJS15 Example 2.14 (pp. 13–14; BBDJS15 lines 576–603) takes n > 1 for the identification (2.11) with `H^(n−1)` of the Milnor fibre and then says that (2.12)–(2.13) hold for n = 0, 1 "though (2.11) does not".

   The smallest change: read "acts on the reduced cohomology `H̃^(n−1)` by `(−1)ⁿ`" in that Check, and in the test of the plan's entry for 3.2 that carries the same sentence. Tested on the instance: n = 1 gives −1 on `H̃⁰(S⁰)`, as `M = (−1)¹` requires; n = 2 gives +1 on `H¹(S¹)`; the headline of the overview and the first Example of Layer 3 state only the conclusion and need no change.

**Summary.** The two findings and the small correction of the eleventh round are repaired, and the repaired passages survive recomputation. Changes are still needed for one finding (P2), in a section this round's sample read against its source: the Check of 3.2 on quadratic forms asserts, for every n, a monodromy statement on `H^(n−1)` of the Milnor fibre that is false for n = 1, a case the cited source excludes at exactly that step. One word repairs it. There are four small corrections and no format note; none of them blocks.

## C01 — The Milnor-fibre formula of 1.1 is stated for a complex manifold, where the Behrend function is not defined by this roadmap

The bullet "Properties (cited)" of 1.1 (lines 226–228) states `ν_(Crit(f))(x) = (−1)^(dim U)(1 − χ(MF_f(x)))` "for f holomorphic on a complex manifold U", and the last Check of 3.2 uses it in that generality. But 0.2 defines Eu, and 1.1 defines ν, only for K-schemes, algebraic spaces and Artin stacks: for a complex manifold that is not algebraic, `ν_(Crit(f))` names nothing the roadmap defines. BEH09 eq. (4) (pp. 8–9; BEH09 lines 336–342) is stated for a regular function on a smooth scheme; JS12 Theorem 4.7 (p. 38) is stated for complex manifolds, with the analytic Behrend function of JS12 Proposition 4.2 (b) (p. 37; JS12 lines 1764–1772), defined through MacPherson's analytic Euler obstruction.

Either restrict the sentence to a regular function on a smooth ℂ-scheme (BEH09's statement, which is all the algebraic Checks use), or add one sentence to 1.1 defining the analytic Behrend function with the locator JS12 Proposition 4.2 (b)–(c), which also says that the two agree on analytifications.

## C02 — Local regularity in 10.1 identifies Ob(C) with the "k-points" of the schemes `S_i`; the source means points over the algebraic closure

10.1 (line 1797) says that "Ob(C) is identified with the disjoint union of the k-points of countably many schemes `S_i` of finite type over k". For k not algebraically closed this is not KS08's axiom: in KS08 Definition 6 (p. 45; KS08 lines 1715–1721) a constructible set is a set of points over the algebraic closure, with its `k′`-points cut out for each intermediate field, and axiom A3 of Definition 8 (p. 47; KS08 lines 1784–1789) identifies the set of objects with the points of the `S_i` in that sense. Over ℝ, `S = Spec ℂ` has no ℝ-point and two points over the closure. The same section defines a constructible set as a reduced scheme up to constructible bijection, and its next bullet correctly speaks of the objects over every extension `k′`, so the intent is clear and nothing downstream uses the slip.

Read "with the disjoint union of the constructible sets of countably many schemes `S_i`" (or "of their points over an algebraic closure"); the plan's entry for 10.1 carries the phrase twice. (The text extraction of KS08 drops the overlines; I rely on the sentence of Definition 6 that distinguishes the two sets of points.)

## C03 — PT09's definition of a stable pair on p. 3 is in §0, not §1

5.1 (line 962) and 11.1 (line 2049) cite "PT09 §1, p. 3". Page 3 of PT09 belongs to §0, the introduction, where the two stability conditions are first stated (PT09 lines 105–113); §1, "Definitions", begins on p. 6 with §1.1 (PT09 lines 30–31 and 239). Cite "PT09 §0, p. 3" or "PT09 §1.1, p. 6"; the plan carries the locator three times.

## C04 — The bullet "Atlases" of 4.5 cites a section about schemes for a statement about stacks

4.5 (line 867) says that, for an Artin stack with a smooth atlas `U → 𝔛` whose Čech nerve consists of schemes, `𝔛^top` is the realisation of that Čech nerve, and cites EtaleHomotopyTypes §5.4, which the contracts state for a smooth surjection of schemes. The passage from schemes to 𝔛 is a step of 4.5 that the text does not name; the two earlier reviews asked about it. I checked that it goes through with the cited input: the realisation is a left Kan extension, so it commutes with colimits of prestacks and sends the colimit P of the Čech nerve to the realisation of the nerve; a point `Spec A → 𝔛` lifts to U after an étale cover `Spec A′ → Spec A`, over which `U ×_𝔛 Spec A′ = (U ×_𝔛 U) ×_U Spec A′` is a scheme; and §5.4, applied to `Spec A′ → Spec A` and to `U ×_𝔛 Spec A′ → Spec A′`, shows that `P → 𝔛` becomes an equivalence after realisation. A sentence to that effect after the citation would let a reader see what §5.4 is used for; the Check that a variety S has the realisation `S^an` uses the same argument for a Zariski cover.

## Questions for the author

- MixedHodgeModulesAndIrregularHodgeTheory §1.2 constructs `D^b_c(X, Λ)` "for a separated complex variety X", while Layer 3, 4.5 and 11.3 apply it to separated complex schemes of finite type, possibly non-reduced (the fat point of 3.3). The sheaves live on `X^an` and do not see nilpotents, so I expect no difficulty, but I did not check how that roadmap uses the word "variety". Is a clause in the Conventions wanted?

## Verified sound

**The eleventh round's remarks, one by one.**

- F01 (4.3, empty moduli), repaired: "The stable locus is nonempty exactly when d = 0, or n ≥ 1 and (m ≥ 1 or d ≤ n) […] In that case `H^(m)_(d,n)` is a smooth irreducible variety of dimension `nd + (m − 1)d²` […]; otherwise it is empty", with the new Check on (1, 0, 1), (0, 1, 2) and the Grassmannian. Recomputed (table). REI05 Definition 1.1 and Lemma 1.2 are on pp. 2–3 as cited (REI05 lines 64 and 73).
- F02 (9.2, the complex), repaired: "with `E• = Ext^∨`, the dual of the Ext complex of 4.4 […] The weight isomorphisms hold for the dual and not for Ext itself", the two weight isomorphisms now in the opening list of data, and the new Check with `c₁ = ±2(h₁ − h₂)`. JOY21 (4.3)–(4.6) are on p. 70 (JOY21 lines 3103–3106), (7.35)–(7.36) on p. 142 and (7.37)–(7.38) on p. 143 (lines 6527, 6549, 6558–6563), as cited; (4.5) has the weight-one line bundle and (4.6) its dual, as the README writes them. Recomputed (table).
- C01 (5.3, base field), repaired: "(BM14 §5, p. 18, over ℂ; over every such K the statements below follow from `χ(O_S) = 2` of K3Surfaces §0.1 and Riemann–Roch, SchemeAndStackFoundations §§5.8, 5.10)". K3Surfaces §0.1 on main proves `χ(O) = 2` and `c₂ = 24`; §5.8 and §5.10 are the Hirzebruch–Riemann–Roch and surface Riemann–Roch sections.
- The repaired patterns elsewhere. A moduli space asserted nonempty for all parameters: `NHilb_(m,d)`, `H^(m)_(0,n)` and the Examples of Layer 4 are true as written; 8.2 states its BPS sheaf "when `M^(ζ-ss)_d` has a ζ-stable point, and 0 otherwise". A dual taken or not taken: 4.4 defines Ext with fibre `RHom(E, F)` and only 9.2 instantiates `E•`; 10.3 uses `sdet Ext^•` with no duality convention at stake. A source over ℂ cited for a general field: 0.2, 1.1, 5.3, 6.1 and 6.2 each say which source covers which field. An intermediate step true only in the generic case: R01.

**Dependency check** (output):

    candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 155 edges, 0 problem(s)

No UPWARD or CYCLE line. No open pull request changes this roadmap or drops an id it cites. The five planned supplier sections keep free ids on main: SchemeAndStackFoundations Layer 1 ends at §1.32 and Layer 5 at §5.13; MixedHodgeModulesAndIrregularHodgeTheory Layer 1 at §1.5; EtaleHomotopyTypes Layer 5 at §5.3b. An open revision of SchemeAndStackFoundations adds §§1.26–1.27 inside Layer 1 and does not take §1.33. None of the five statements is already made: SchemeAndStackFoundations names good moduli spaces only in its references and defines Segre classes of vector bundles (§5.4), not of cones; AlgebraicModuliForArithmeticGeometry uses "a good moduli space in Alper's sense" in a proof without defining it; WeightedBlowUps proves the diagonalizable affine case and says the general notion is not needed there.

**Counts and form.** 12 layers, 39 sections, 39 sources, all certified in the manifest; no locator is flagged unverified. No machine path, LaTeX delimiter, gap token, extraction line number, pull-request number or algorithm in the README or the plan. There is no Lean file at the design stage: this lane does not elaborate, nothing was elaborated, and the padding probe does not apply yet.

**Headline statements** (overview): 1.1, 2.1, 3.2, 5.2, recomputed (table). The headline on 3.2 states only the conclusion and is true for every n.

**Sampled locators, read at the text this round** (15 sections).

- 0.3: JS12 Definition 4.6 (p. 38: fibre of the Milnor fibration, independent of the choices up to homeomorphism); JOY15 conventions (p. 6: characteristic ≠ 2).
- 1.1: BEH09 §1.1 with the cycle `c_(X/M)` and Proposition 1.1 (p. 7), §1.2 with eq. (3), Definition 1.4 and Proposition 1.5 (p. 8), eq. (4) (pp. 8–9, for a regular function on a smooth scheme: C01); JS12 Definition 4.1 (p. 36), Theorem 4.3 and Proposition 4.4 (p. 37, with the uniqueness property as stated), Theorem 4.7 (p. 38).
- 2.5: BUS19 Definition 1.14 (pp. 11–12, Darboux coordinates with `Σ dy_i ∧ dx_i`), Definition 1.15 (p. 12, `ω = Σ dx_i ∧ dy_i = −dα`), Definition 1.16 (p. 12), §2 with the L-charts (a) (pp. 14–15), Theorem 3.1 (p. 25), §3.2 (pp. 27–28, uniqueness by the sheaf property); GS26 Definition 1.17 (p. 14, a square root of `K_L`).
- 3.2: BBDJS15 Theorem 2.11 (iii)–(iv) with (2.5) (p. 11), Definition 2.12 with (2.6)–(2.7) (p. 12), Theorem 2.13 (p. 13), Example 2.14 with (2.11)–(2.13) (pp. 13–14): R01.
- 3.3: unchanged since the eleventh round, whose locators I did not reopen beyond (2.12) and Definition 2.9 (p. 10).
- 3.4: BBBJ15 (3.13) and Lemma 3.17 (pp. 27–28), Theorem 4.2 and Proposition 4.3 (pp. 34–35), Proposition 4.5 (p. 36), §4.3 with Definition 4.6 (pp. 39–40), Theorem 4.8 (pp. 41–42).
- 4.1: TV07 Theorem 0.2 (pp. 6–7: finite type, locally geometric and locally of finite presentation), Corollary 0.5 (p. 7), Definition 2.4 (pp. 17–18), Definition 2.7 (p. 21), Definition 3.2 (p. 38), Theorem 3.6 (p. 41); LIE06 Lemma 2.1.4 (p. 4), Definition 2.1.8 (p. 5), Proposition 2.1.9 (p. 6), Theorem 4.2.1 (p. 25).
- 4.5: JOY21 Definition 2.2 (p. 29); DAV24 §2.3 with Definition 2.3 (p. 14) and §2.3.2 (p. 15: `G ⊆ GL_r`, the surjections `A′`, the twist by `−rM`, `H^BM_n` as the dual of `H^n_c`); DM20 Assumption 2.14 (p. 19), §2.2 (p. 20), Propositions 2.16 and 2.17 (pp. 21–22); GRO19 Definition 4.8 (p. 15: isomorphisms for i ≥ 1, injective for i = 0).
- 5.1, 5.3, 6.3: locators as verified in the eleventh round; of 5.1 I reopened PT09 (C03).
- 7.2: PAD23 §1.13 (p. 12), §2.1 (p. 13: "0 is the only critical value" assumed throughout), §2.8 (p. 17), §2.10 (p. 20), Theorem 2.13 and §2.13 (p. 24), §3.1 with Definition 3.1 (pp. 28–29); PT24C3 (1.6) (p. 3), (2.1) (p. 9), §2.10 with Definition 2.6 (p. 19).
- 10.1: KS08 Example 1 (p. 5), Definitions 6 and 7 (p. 45), Definition 8 with A1–A3 (pp. 46–47), axiom A4 (p. 50, covered by the README's "subdivision in which isomorphic objects lie in one piece"), §3.2 (pp. 51–52: the `Y_i` with `GL(N_i)`, stabilisers the units of `Ext⁰`, the bijection for every extension), §3.3 (p. 53), Proposition 7 (p. 54), Corollary 2 (p. 55): C02.
- 11.1: PT09 p. 3 (C03), Lemma 1.3 (p. 7), Lemma 1.6 (p. 8), §1.4 (p. 10); LW15 Definition 2.1 (p. 5), Definitions 2.4–2.5 (p. 8), Definition 3.1 (p. 15), Definitions 3.9 and 3.11 (p. 17), Definitions 4.8 and 4.11 (p. 23); NES25 §6.3 (p. 41) with Proposition 6.4 (p. 42).
- 11.3: MR24 Theorem A (p. 2), §5.4 (pp. 54–55: the sign `(−1)^(k+1)`, `ch_(k+2)` of the ideal sheaf, flat pullback, properness on the universal subscheme); BLM24 §1.3 (p. 7), §2.2 (pp. 16–18), Definition 4.1 (p. 43), Theorem 4.3 (p. 44), Definition 4.4 (pp. 44–45).

**Adversarial table** (values computed by me).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 3.2 Check, monodromy on `H^(n−1)` | n = 1; n = 2; n = 3 | `H⁰(S⁰) = ℚ²`, swap, eigenvalues 1, −1; `H¹(S¹)`: +1; `H²(S²)`: −1 | false for n = 1 | R01 |
| 3.2 with "reduced" | n = 1 | `H̃⁰(S⁰) = ℚ·([+] − [−])`, swap = −1 = `(−1)¹`; τ = `(−1)¹·(−1)` = 1 | ok | R01 |
| 3.2 (headline) | n = 0; `x³` | point, `f = 0`: PV = ℚ, `M = 1`; rank 2, `χ = (−1)(1 − 3) = 2` | ok | none |
| 3.2 `f = 0` | U smooth | `pφ_0 = id`, PV = `ℚ_U[dim U]`, `τ = (−1)^(dim U)` | ok | none |
| 4.3 repaired | (1,0,1); (0,1,2); (0,4,2); (2,1,2); (m,n,0) | empty; empty; `Gr`, 4 = 8 − 4; 10 − 4 = 6 = 2 + 4; point, formula 0 | ok | none |
| 9.2 repaired | X a point, `BGL₁ × BGL₁` | `Ext = L₁^∨⊗L₂`; `Ext^∨ ⊕ σ^*(Ext^∨)^∨ = (L₁⊗L₂^∨)^⊕2`, `c₁ = 2(h₁−h₂)`; `(u⊠v) ∩ (h₁−h₂) = 0 − [pt⊠pt]` | ok | none |
| 9.2 grading | `vect_ℂ` | point class of `BGL_n` in degree `2χ(n,n) = 2n²` | ok | none |
| 5.3 repaired | `O_S`, `k(x)`, char p | `td = 1 + 2[pt]`, `√td = (1,0,1)`; −2, −1, 0; `χ(L) = L²/2 + 2 ∈ ℤ` | ok | none |
| 0.3 | `x³` char 3; `x^p`; `x^k` | `Crit = 𝔸¹`; not locally constant; k points | ok | none |
| 1.1 (headline) | fat point; node; `B𝔾_m`; product | `2[0]`, `(−1)(1−3) = 2`; `−[L₁]−[L₂]`, −2; `(−1)¹·1`; 4 | ok | none |
| 1.1 Milnor formula | U a non-algebraic complex manifold | `ν_(Crit f)` not defined by 0.2, 1.1 | unclear referent | C01 |
| 2.1 (headline) | `K[x]/(x²)`; `𝔸¹` char p | `(b + 2cx)dx`: `b = c = 0`; `d(x^p) = 0`, `S⁰ = 0` | ok | none |
| 2.5 | `M` = graph of `(x²−1)dx`; `Ψ = (2x, y/2)` | `f(±1) = ∓2/3`, excluded; `u³/24 ↦ x³/3` only through `Ψ` | ok | none |
| 3.4 | `B𝔾_m`, `K^(1/2) = 𝔤` | pt: `𝔤⊗𝔤^∨ = O`; `𝔾_m`: `𝔤⊗K_(𝔾_m)⊗𝔤^∨ = K_(𝔾_m)` | ok | none |
| 4.1 | `T = k`; `T = k[x]` | perfect R-modules; `k[x]` not perfect over k, `k[x]/(x−a)` is | ok | none |
| 4.2 | `1 → 2`; signs of θ; char 2 | `−χ_Q(e,d) = 1`, `dim p = χ_Q(d,e)`; `Ξ(e) ≤ Ξ(d) ⇔ θ(e) ≤ 0`; `β = 1`, `α = 1`, `α = β = 0` | ok | none |
| 4.4 zero object | DVR, generic fibre 0 | `t^(n−1)·id ≠ 0` killed by t lifts to a nonzero element of `Ext^(−1)(E₀, E₀)` | nonzero locus open and closed in the gluable complexes | none |
| 4.5 | `BG`; `B𝔾_m`; `pt → B𝔾_m`; `[𝔸¹/𝔾_m]` | `H^BM_n = H^(−n−2 dim G)`; degrees −2, −4, …; `[ℙ^(M−1)] ↦ [ℂ^M∖0]`, `H^BM_k(ℂ^M∖0) = 0` for even k < 2M; `ℋ^(2j+1) = ℚ[1]` | ok | none |
| 4.5 codimension | `r × M` matrices of rank < r | `(r−(r−1))(M−(r−1)) = M − r + 1` | ok | none |
| 5.1 | `O_C ⊕ O_p`; `O_X^⊕2` | `τ(O_p)` of degree 0 above degree 1; equal reduced polynomials | ok | none |
| 5.2 (headline) | `ω = αH`, `B = bH` | coefficient of `ch₀H³`: `b² − w = b²/2 − α²/6` | one w | none |
| 6.3 | `ε̄^(2)` | `½(1−𝕃)δ₂`; `(1−𝕃)[BGL₂] = −1/(𝕃(𝕃−1)(𝕃+1))` | ok | none |
| 6.4 | point class | `ν_𝔐 = −ν_X = 1`, `DT̄ = −χ(X)` | ok | none |
| 7.1 | one vertex; regrading; `1 → 2` | `1·1 ∈ H^(−2)(BGL₂) = 0`; `k = k₁+k₂+χ(γ₂,γ₁)−χ(γ₁,γ₂)`; shift +1 | ok | none |
| 7.2 | `L_1 * L_(−1)`; `O * O`; `W = x³/3 − x` | weight `t₁t₂⁻¹`, `O(−2)`, `ℂ[−1]`; `RΓ(Gr, O) = ℂ`; zero fibre `{0, ±√3}` reduced, `(1,−1)` a node of `W(x)+W(y) = 0` | ok | none |
| 7.2 acyclicity | coinduced module `a_*pr^*J` | `R^j p̃_*(a_*pr^*J) = a′_*pr^*R^j p̃_*J = 0` | ok | none |
| 8.1 | A₂; `−2mn`; zero form | 2 at three vectors, `(2,1)`: 6; `2−2s+4Σm_im_j ≥ 2(s−1)²`; `2 ≯ 2s` | ok | none |
| 8.2 | three-vertex quiver | `(e₃−e₁−e₂, e_i) = 0`; `(f₁+f₂)² = −6`; `8 ≯ 4 + 4` | ok | none |
| 9.1 | `k[x]`, `D(xⁿ) = x^(n+1)` | `D(x²) − x·Dx = 0`, `Dx·x = x³` | covariance fails | none |
| 10.1 | `x yⁿ x`; `m₁(x) = y` | no word of `𝔫I + I𝔫` has two letters x only; `W_E(tx) = t²/2`, `W^min = 0` | ok | none |
| 10.1 local regularity | `k = ℝ`, `S = Spec ℂ` | no ℝ-point, two points over ℂ | wording | C02 |
| 10.4 | `xy`; `(1−[μ₂])²` | `(n−1)(𝕃−1)𝕃^(−n)`, limit `𝕃−1`, `MF₀ = 1−𝕃`; fibre product gives 1, convolution 𝕃 | ok | none |
| 11.1 | `(O_C(D), s_D)` | `χ = deg D + 1 − g`, `Sym^(n+g−1)C` | ok | none |
| 11.3 | `τ₀(D)`; `τ₀(1)`; pairs | `(−1)¹(−D·β) = D·β`; `H^(−2) = 0`; `ch(I•) = 1 − ch(F)`, factor `(−1)^k` | ok | none |

For the sections outside this round's sample (0.1, 0.2, 2.1–2.4, 3.1, 5.4, 6.1, 6.2, 10.2, 10.3, 11.2) I read the whole text, recomputed the Checks that carry numbers, found no disagreement with the earlier rounds' rows, which carry computed values, and rely on them. I reopened JOY06 Definition 5.1 with (12) (p. 19) for the formula of `m_φ` in 0.1.

**Library declarations opened at the pin.** `twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`), `TauCeti.PathAlgebra.cyclicDerivative` (`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`), `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective` (`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Flasque.lean`), `isFinitePresentation_higherDirectImage_of_isProper` (`TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.lean`), the two `fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean`, in the namespace `AlgebraicGeometry.Scheme.Modules`; `TauCeti/RingTheory/FittingIdeal/Basic.lean`), `ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`), `FreeLieAlgebra` (`Mathlib/Algebra/Lie/Free.lean`), `KaehlerDifferential` (`Mathlib/RingTheory/Kaehler/Basic.lean`), `DerivedCategory` (`Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`), `TopCat.toSSet` (`Mathlib/AlgebraicTopology/SingularSet.lean`). All exist.

**Supplier citations of the sections the last repair changed** (4.3, 5.3, 9.2), resolved on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.3 | SchemeAndStackFoundations §1.17 | yes | yes, heading (categorical and geometric quotients) | — |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | yes, heading (Hilbert and Quot schemes) | — |
| 5.3 | SchemeAndStackFoundations §5.8 | yes | yes, read: Grothendieck– and Hirzebruch–Riemann–Roch | — |
| 5.3 | SchemeAndStackFoundations §5.10 | yes | yes, read: Riemann–Roch on surfaces over an algebraically closed field | — |
| 5.3 | K3Surfaces §0.1 | yes | yes, read: `χ(O) = 2`, `c₂ = 24` | — |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.2 | yes | yes, heading (numerical Néron–Severi theorem) | — |
| 9.2 | CharacteristicClasses C3.2 | yes | yes, heading (Stiefel–Whitney and Chern classes) | — |

The supplier sections of the sampled targets, read or resolved by heading on main or at the open head: SchemeAndStackFoundations §1.22 (read: `Stacks.QCoh X` is abelian, `QCoh.pullback`, `QCoh.pushforward`, `QCoh.presentationEquiv`), §1.22a (read: `QCoh.flatBaseChange`), §2.6 (read: flat base change of `R^p f_*`, `proper_fibreDimension_vanishing`), §2.18 (read: `totalDirectImage`); QuasicoherentSheavesOnPrestacks §§1.1, 1.2, 1.4, 2.1 and §7.4 (read at its open head: (b) the heart is `Stacks.QCoh([X/G])`, (d) the bounded-below comparison for X affine); EtaleHomotopyTypes §5.2 (read) and §5.3a (read: smooth quasi-projective varieties only, which is why §5.4 is added); MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4 (read: `pφ_f = Rφ_f[−1]`); MinimalModelProgramDictionary §7.3 (open head); EnhancedDerivedSheaves E1.3, E1.8, E5:animation.1–4, E5:presentability.3; DGAInfinity §§1.2, 1.3, 2.3, 3.4, 5.5, 9.2; DerivedModuleAlgebra Layer 4; StablePeriodicCurved §2.4 and Layer 7; TopologicalKTheory T2, T3; CharacteristicClasses C5.2, C6.2; AlgebraicTopology Layers 2 and 6, §8.8; ComplexManifolds §§7.1–7.5; ComplexKahlerGeometry §§1.3, 2.5; ComplexComparisonPartII §§C-1.1, C3.2c; NashBlowups §§2.1–2.2; VirtualFundamentalClass §§1.5, 5.3; JetSchemesAndArcSpaces §4.1; AlgebraicModuliForArithmeticGeometry §§5.1, 7.3; SchemeKTheoryOperations §1.3; MotivesAndAlgebraicCycles §§1.7, 2.3, 4.20; ScatteringDiagrams §§0.3, 4.3; BridgelandStability §§0.1, 1.2, 2.2, 3.1, 7.1, 7.2; EtaleDualityAndPerverseSheaves §2.3; AffineLieAlgebras §A6.1; QuiverRepresentations §§0.1, 1.1, 4.1; ZigzagPreprojective §6.1; GrothendieckEulerForms §§5.4, 5.8, 7.2; ReductiveGroups §7.1; GroupSchemesOverABase §3.5; AlgebraicVectorBundles §§3.1–3.2; EtaleCohomologyFoundations F.2.5, F.3; CountingBundlesAndHallAlgebrasOfCurves §11.5. All exist.

**Duplication.** Searched main and the open heads by object: the Behrend function, Mukai vectors, BPS sheaves, motivic Milnor fibres and descendent insertions (no hit); d-critical loci (the hits are critical points in dynamics and Morse theory); stack functions (one hit, Hall algebras of finite abelian p-groups, another notion); cohomological and motivic Hall algebras (reference entries); the local Euler obstruction (the hits are obstruction classes of bundles); stable pairs (the hits are stable pairs of the minimal model programme and stable curves); orientation data (orientations in Floer theory and K-theory); good moduli spaces and Segre classes of cones (above); tilt stability (below). No roadmap states this roadmap's objects.

Overlap check: read WeakStabilityConditions, BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory; tilts of a heart at a torsion pair and slicings are owned by BridgelandStability (§§7.1–7.2, §0.1) and cited by 5.2, 5.4 and 10.4; the intrinsic normal cone by VirtualFundamentalClass §5.3 and cited by 1.1; WeakStabilityConditions, an open roadmap that is not among this roadmap's possible suppliers, owns weak stability conditions and their abstract tilt and leaves tilt stability on varieties to a roadmap it only plans, so the tilt slope of 5.2 has no second owner; nothing else shared.

**Organisation.** The layers are the roadmap's own and none is named after a source. KS08 has the largest share of the locators; its chapters 3–6 and the sections 10.1–10.4 come in the same order inside one layer with different scope (10.2 rests on DL01 and takes from KS08 §4.3 the formal germs only; the motivic functions of KS08 §§4.1, 4.2 and 4.5 are in 10.4, with §§2.2, 3.4, 5.1, 6.2 and 6.4), and the Needs lines force 10.1 first and 10.4 last.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3; first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4; perverse sheaf and duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3 (§1.6 for analytic spaces); `PV`, `σ`, `τ` → 3.2; `Q_(R,U,f,i)` → 2.4; twist → 3.1; `ω` → 3.3; compatibility → `P_Φ`, `Λ_Φ` of 2.4 and `Θ_Φ` of 3.3.

Downstream use: Joyce's vertex algebra of a smooth projective X (9.2; first consumer line, Virasoro constraints), 7 clauses: `M_X`, Σ, ρ → 4.4; components and class D → 4.5; homology and Chern classes → 4.5 with CharacteristicClasses C3.2; graded vertex algebra → 9.1; the form χ → 4.4 (rank of Ext); the complex `E• = Ext^∨` → 4.4 with 9.2; `Y`, the vacuum and `e^(zD)` → 9.2.

Downstream use: motivic DT invariant `A^mot_V` (10.4; third consumer line), 9 clauses: category and `W^min_E` → 10.1; `MF(E)` → 10.2; orientation data and `Q_E` → 10.3; motivic functions, integral, `D̄^μ` and `C_(V,Log)` → 10.4; `Mot^coh` → MotivesAndAlgebraicCycles §§1.7, 2.3; quantum torus → `twistedMonoidAlgebra` with ScatteringDiagrams §4.3; stability structure and phases → BridgelandStability §§0.1, 3.1.

Source independence: 17 passages compared with 14 sources (BEH09, JS12, BUS19, BBDJS15, TV07, LIE06, DAV24, GRO19, PAD23, KS08, PT09, LW15, MR24, JOY06), none shared beyond formulas, standard names and lists of data that can be written in one way (the longest common run is seven words, the name of the bundles of KS08 Definition 8); largest share KS08, 40 of 353 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

Research link: the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) with Bojko–Lim–Moreira (2024) the vertex algebras; rests on the README and the sources read.

## Not verifiable

- The elaboration of a Lean file: there is none at the design stage, and this lane does not elaborate.
- The overlines of KS08 are lost in the text I read; C02 rests on the wording of its Definition 6, not on the symbol.
- The planned supplier sections are written at the package stage and were reviewed here only as the contracts state them.
- Ownership against open pull requests was checked through the search of their READMEs at the indexed heads and by reading the four open roadmaps named above, not by reading each folder.

## Source issues

- **Error** in JOY15 at Theorem 2.1 (a), pp. 7–9, with the conventions of p. 6: the source says the sheaf splits as constants plus the reduced-zero part over every field of characteristic ≠ 2; it should require characteristic 0 or the analytic case (a p-th power is a counterexample); affects a stated result.
- **Gap** in REI05 at Definition 1.1 and the sentence after it, p. 2: the source says the quotient is smooth and irreducible of dimension nd + (m − 1)d² with no condition on m, n, d; it should require a nonempty stable locus (d = 0, or n ≥ 1 and m ≥ 1 or d ≤ n); affects a stated result.
- **Misprint** in KS08 at Proposition 7, p. 54: the source says the quadratic form is given by the second composition applied to (α, α), halved; it should be the pairing of the differential of α with α, halved; affects nothing.
- **Error** in DHSMB at §6.4.3, p. 30 (recorded in an earlier round, still the basis of 8.2): the source says the generators sum over the simple positive roots of A, then over those of K(A); it should be the first sum throughout, or cl should preserve simple positive roots; affects a stated result.

## For the human reviewers

- Scope: the roadmap states definitions from 39 arXiv texts, most published in refereed journals (the README's references), and proves only the pushforward statement of 7.2. Whether a dictionary of this breadth is one roadmap is a human's call.
- Scope: the four headline statements of the overview are computed values of the definitions; at the package stage such statements count as padding in a Lean file, so that file may state little.
- Licence: DHSM, DHSMB (arXiv:2212.07668, arXiv:2303.12592) and JOY21 (arXiv:2111.04694) are cited in their arXiv versions with no journal reference in the README; 8.1, 8.2 and 9.2 rest on them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "40c3f6ca8609506e3afe894eb4bed1324d7629b5", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary~12", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
