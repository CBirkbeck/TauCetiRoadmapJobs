<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7761100235 -->
Review (claude) of 3c10e36

Verdict: needs_changes

**Source independence:** 22 passages compared with 18 sources, none shared beyond formulas, standard names and one definition of a dozen words (principal ℤ/2-bundles, BBDJS15 Definition 2.9); largest share JS12, 26 of 228 citations; contents compared with JS12 (§§2–5): independent, its material is spread over Layers 0, 1, 5 and 6 in another order, with Behrend functions before stack functions.

**Research link:** the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song (JS12) and Kontsevich–Soibelman (KS08, KS11) their invariants, Davison–Meinhardt (DM20) the BPS sheaves, and Joyce (JOY21) and Bojko–Lim–Moreira (BLM24) the vertex algebras; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The good moduli space of 4.2 is asserted over a field of any characteristic, and it does not exist in characteristic p

   A reader who takes 4.2 at its word will state the semistable moduli, and the Checks on them, over every field. Section 4.2 never says what `k` is (line 626); Layer 4 introduces it as "a field" in 4.1, and 4.2 is deliberately characteristic-free for the critical-locus formula. The bullet on semistable moduli (lines 649–655) then says that the good moduli space `JH : 𝔐^(ζ-ss)_d → M^(ζ-ss)_d` "exists and is King's GIT quotient", and the last Check (lines 678–679) that for one vertex and no arrows "`M_d` is a point for every `d`".

   Take that quiver with `d = 2` over an algebraically closed field of characteristic `p`. Every representation is semistable, so `𝔐^(ζ-ss)_2 = BGL₂`. By ALP13 Remarks 12.2–12.3 (ALP13 lines 1868–1873), `BG → Spec k` is a good moduli space exactly when `G` is linearly reductive, and `GL₂` is not linearly reductive in characteristic `p`. So `BGL₂` has no good moduli space there, although the GIT quotient is a point. ALP13 Theorem 11.5 does not help: its semistable locus is defined through cohomologically affine loci and is empty in this case. DM20 works over `ℂ` throughout.

   Smallest change: open the two bullets on King stability and semistable moduli with "Let `k` be algebraically closed of characteristic 0", and say so in the Checks that use `M_d`. On the instance above the claim then reads as intended: `GL₂` is linearly reductive and `BGL₂ → pt` is a good moduli space. The first four bullets of 4.2 keep their generality.

2. **F02** (P2) The critical and relative Hall algebras of 7.1 use cohomology of a stack with coefficients in a complex, and pushforward of complexes from a stack, which no section or supplier provides

   This is the defect the first round found in 11.3, in a section it did not open. The bullet "Critical CoHA" (lines 1161–1163) takes `H_γ^W` to be "the cohomology of `𝔐_γ` with coefficients in the vanishing cycles of `Tr(W_γ)`, as in 3.2 and 3.4", and "Relative CoHA" (lines 1164–1167) takes "the pushforward of the vanishing-cycle complexes along the good moduli space `JH`". Section 3.4 gives perverse sheaves on a stack as compatible families and nothing else. Section 4.5 gives `H^*(𝔛)` and `H^BM_*(𝔛)` with constant coefficients `ℚ` only. MixedHodgeModulesAndIrregularHodgeTheory §1.2 has the six operations for separated schemes of finite type. So neither underlying space can be written.

   Both sources say that this needs a construction. DM20 §2.2 opens by declining to set up a six-functor formalism on stacks and defines `ℋ(p_*φ_f IC)` for `p : X/G → Y` as a limit over the approximations `X ×_G U_i`, with Proposition 2.16 for stabilisation (DM20 lines 1079–1124). KS11 §7.6 defines `H_γ` as the dual of compactly supported critical cohomology of a chosen locus, "as the inductive limit, using finite-dimensional approximations" (KS11 lines 3771–3776). The README's "cohomology with coefficients in the vanishing cycles" is neither of these as stated.

   Smallest change: one more bullet in 4.5, beside "Operations on approximations". For `𝔛` exhausted by global quotient stacks, a perverse sheaf `P` on `𝔛` in the sense of 3.4, and `p : 𝔛 → Y` to a separated scheme of finite type, define `H^n(𝔛, P)` and `ℋ^n(p_*P)` on the approximations `B_N` for `M ≫ 0`, with independence of the choices cited (DM20 §2.2, Proposition 2.16). Then 7.1 cites 4.5 for both, and says which of KS11's and DM20's spaces `H_γ^W` is. Tested on the README's own example: for the Jordan quiver with `W = 0` and `d = 1`, `𝔐_1 = 𝔸¹ × B𝔾_m`, the approximations are `𝔸¹ × ℙ^(M−1)`, and `ℋ(JH_*ℚ)` on `𝔸¹` is `ℚ_(𝔸¹) ⊗ H^*(B𝔾_m)`, whose lowest piece is the `BPS_1 = ℚ_(𝔸¹)[1]` of 8.2 up to shift.

3. **F03** (P2) 5.4 cites openness and good moduli spaces for every Bridgeland stability condition and for tilt stability, and the cited examples prove them under hypotheses that 5.4 drops and say nothing of tilt stability

   The bullet "Cited properties" (lines 930–932) says that for `σ` "a Bridgeland stability condition with a fixed phase interval, a tilt stability (5.2), or Gieseker stability" on any smooth projective `X` over `ℂ`, openness of the semistable substack and the good moduli space with S-equivalence classes as points "are cited (AHLH23 Examples 7.25–7.29; PTK3 §8.2)". A consumer would cite 5.4 for a good moduli space of tilt-semistable objects on a threefold, and no source behind 5.4 gives one.

   AHLH23 Theorem 7.27 (lines 3470–3477) gives a good moduli space when the semistable substack is open and quasi-compact. Example 7.28 checks this for Gieseker stability. Example 7.29 (lines 3498–3523) checks it for stability conditions with the support property in a connected component that contains an algebraic stability condition whose heart satisfies generic flatness and is bounded, with bounded semistable loci. Tilt stability is a weak stability condition and appears in none of the five examples. PTK3 §8.2 is about K3 surfaces.

   Smallest change: attach the hypotheses to the sentence. Gieseker stability: AHLH23 Examples 7.25 and 7.28. Bridgeland stability: for `σ` in a component as in AHLH23 Example 7.29, with those three conditions named. Tilt stability: the substack is defined, and openness and a good moduli space are not asserted. The three Checks of 5.4 are unaffected: curves and skyscrapers on a K3 surface are Gieseker cases.

4. **F04** (P2) The half Kac–Moody object of 8.1 and the general BPS Lie algebra sheaf of 8.2 are defined by reference only: the roots, the conditions on the form, the Serre relations and the generators `G_A` appear nowhere

   Section 8.1 says (lines 1238–1239): "For a bilinear form on the monoid of components satisfying DHSMB's Cartan-matrix conditions, `n⁺_(M,G) = Free_⊡-Lie(G)/I`, with `I` the Serre ideal". Section 8.2 says (lines 1265–1268) that for `A` "satisfying DHSMB's Assumptions", with "`Σ_A` the primitive positive roots", the sheaf is a free Lie algebra on `⊕_(a∈Σ_A) IC(M_(A,a))`, and "In general `BPS_(A,Lie) = n⁺_(M_A,G_A)`". None of `Σ_A`, the simple positive roots, the conditions, the relations generating `I`, "totally negative" or `G_A` is stated, and the locator for `G_A` (DHSMB §6.4.3) is not given. This is the first round's finding on undefined objects, in the part of 8.2 it did not open. The third Check of 8.1 ("a Serre relation with `a_(m,n) = 0`") tests a relation the text does not contain.

   In the source these are short. The primitive positive roots `Σ` are the `m` with `2 − (m, m) ≥ 0` and `2 − (m, m) > Σ_j (2 − (m_j, m_j))` for every nontrivial decomposition, and the simple positive roots `Φ⁺` add the multiples of isotropic ones (DHSMB §3.1, lines 636–649). The Cartan matrix `a_(m,n) = (m, n)` is symmetric with `a_(m,m) ∈ 2ℤ_(≤1)` and `a_(m,n) ≤ 0` when `a_(m,m) = 2` (§3.5.1, lines 755–768). The relations are `ad(G_m)(G_n)` when `a_(m,n) = 0` and `ad(G_m)^(1−a_(m,n))(G_n)` when `a_(m,m) = 2` (§3.5.2, lines 803–822). `G_(A,m)` is `IC(M_(A,m))` for `m ∈ Σ_A` and the pushforward of `IC(M_(A,m′))` along the `l`-fold sum for `m = l·m′` isotropic (§6.4.3, lines 1451–1462). The same passage carries a hypothesis 8.1 omits: `G` vanishes on the unit component (DHSMB Proposition 3.5, line 861). Without it the free algebra of 8.1 is not a perverse sheaf: for `M = ℕ` and `G = ℚ` at the point 0, every `⊕_*(G^⊠r)` is `ℚ_0`, and `⊕_(r≥0)` has infinite rank there.

   Smallest change: state these five items in 8.1 and 8.2 in the roadmap's own words with the locators above, and add "`G` vanishes on the unit component" to 8.1. Alternatively keep only the totally negative case, with `Σ_A` and "totally negative" defined, and say that the general half Kac–Moody case is outside this roadmap. Either way the Check on `M = ℕ` with `V` in degree 1 is unchanged, and the third Check gains its relation.

**Summary.** All five findings and all eight small corrections of the first round are repaired, and the repaired passages survive recomputation and comparison with their sources. Changes are still needed for four findings (all P2). One is in a repaired passage: the semistable quiver moduli of 4.2 are asserted over a field of any characteristic, where the good moduli space does not exist. Three are the repaired patterns found again in sections the first round did not open: the critical and relative Hall algebras of 7.1 use cohomology and pushforward of complexes on stacks that nothing provides, 5.4 cites good moduli spaces at a generality its source does not reach, and the general BPS Lie algebra sheaf of 8.1–8.2 rests on objects the roadmap never defines. There are six small corrections and no format notes.

## C01 — 4.2 calls every `ζ ∈ ℍ^(Q₀)` a King stability condition; DM20 reserves the name for `Im ζ_i = 1`, `Re ζ_i ∈ ℚ`

In the bullet "King stability" (line 643). DM20 calls a general `ζ` a Bridgeland stability condition and defines King stability conditions after Definition 3.1 (DM20 line 1501); only for those is `M^(ζ-ss)_d` a GIT quotient by a character. For other `ζ` DM20 Remark 3.2 passes to a King condition with the same semistable representations, for `μ`-generic `ζ`. The statement of 4.2 is true for every `ζ` in characteristic 0, since for fixed `d` the semistable locus is that of a rational character. Use DM20's two names, or say that the name is used more widely here, and say in one clause how the general case reduces to King's.

## C02 — "No destabilising subobject" in 5.2 means stable in FT24's vocabulary, where semistable is meant

In the bullet "The (b, w)-form" (line 875). FT24 Definition 1.1 calls `F` destabilising when `ν(F) ≥ ν(E/F)` and strictly destabilising when `>` holds, and defines semistable as having no strictly destabilising subobject. A reader holding FT24 reads the README's sentence as the definition of stable. Write the inequality: no subobject `F` with `ν_(b,w)(F) > ν_(b,w)(E/F)`.

## C03 — 5.2 takes `ω` and `B` real and cites BMT14 §3, which takes them rational; its twisted slope is BMT14's divided by `ω³`

In the opening of 5.2 and the bullet "Twisted slope" (lines 859–865). BMT14 §3.1 has `B, ω ∈ NS_ℚ(X)` and `μ_(ω,B) = ω²ch₁^B/ch₀^B`; the factor `1/ω³` is FT24's rescaling (FT24 p. 4). The torsion pair is the same and nothing stated is affected. Say that the normalisation is FT24's, and that BMT14's statements are cited for rational classes, with FT24 (6)–(8) for real `b`.

## C04 — 4.4 and 4.5 use each other and neither Needs line says so

The bullet "Components" of 4.4 (line 720) uses the topological realisation of 4.5, and the bullet "Class D" of 4.5 (lines 776–780) uses `M_X` and `K⁰_sst(X)` of 4.4. An implementer cannot place either section first. Moving "Components" into 4.5 beside "Class D" leaves 4.5 depending on 4.4 only; then list 4.4 in the Needs line of 4.5.

## C05 — 2.4 puts line bundles on `X_red` for a stack `X`, and no cited section defines the reduced substack

The Needs line of 2.4 cites SchemeAndStackFoundations §1.22 for "line bundles on the stack `X_red`". That section defines quasi-coherent modules on a stack; the reduced substack is not in §§1.18–1.22. One sentence in 2.3 suffices: `X_red` is the closed substack whose pullback along each smooth `t : T → X` is `T_red` (smooth pullback preserves reducedness).

## C06 — The "Related roadmaps" paragraph assigns King's GIT construction to Layer 7 of CountingBundlesAndHallAlgebrasOfCurves, "later in the merge order"; that roadmap is on main and its Layer 7 is about Higgs sheaves

On main, Layer 7 of CountingBundlesAndHallAlgebrasOfCurves is "canonical Higgs sheaves and stable Higgs moduli", and character-linearised GIT for products of general linear groups appears there only as something another roadmap is asked for. A reader who follows the pointer finds no such section. Say instead that no roadmap on main states King's GIT quotient and that 4.2 does not use it.

## Questions for the author

- none

## Verified sound

**The first round's remarks, one by one.**

- F01, repaired. 9.1 now lists "translation covariance `[D, Y(u, z)] = (d/dz)Y(u, z)`, that is `D(u_n v) − u_n(Dv) = −n·u_(n−1)v`" among the axioms, with the `k[x]` example as a negative control. Recomputed: the `z⁰` coefficients are `0` and `x³`; the mode form follows from the coefficient of `z^(−n−1)`. The new first Check (the derivative identity follows from vacuum, creation and locality by Goddard's argument) is true: set `w = 0` in `(z − w)^N A(z)Y(b, w)1 = (z − w)^N Y(a, z)Y(b, w)1`.
- F02, repaired. 2.4 defines `P_Φ` ("local isomorphisms `γ` … with `γ⊗γ = J_Φ`") and `Λ_Φ` ("exactly when `β = γ∘α`"); 3.3 gives `Θ_Φ` its source, target and normal form and writes the square `(Θ_Φ ⊗ id)∘ω_(R,U,f,i) = (id ⊗ Λ_Φ)∘ω_(S,V,g,j)|_R`. Both sides map `P|_R` to `j^*(PV_(V,g))|_R ⊗ P_Φ ⊗ Q_(R,U,f,i)`. Matches JOY15 Definition 2.34 with (2.37) and BBDJS15 Theorem 5.4, (5.17).
- F03, repaired. 6.1 has `S̲F̲ ⊇ SF`, `Π^vi_n` and `S̄F(F, χ, ℚ)`; 6.3 has `SF_al`, `SF^ind_al`; 6.4 writes `Π^CF∘Π̄^(χ,ℚ)_𝔐`. Matches JS12 Definitions 2.10, 2.13, 2.15–2.16, Proposition 2.17, §3.1, Proposition 3.4, Definitions 5.13 and 5.15.
- F04, repaired, with R01 and C01 on the new text. 4.2 defines the slope `Ξ_ζ`, semistability, `μ`-genericity, `𝔐^(ζ-ss)_d`, `M^(ζ-ss)_d` and `Tr(W)^ζ_d`. Matches DM20 §3.1, Definition 3.1, Remark 3.3 and p. 33.
- F05, repaired for 11.3; the pattern remains in 7.1 (R02). 4.5 has "Operations on approximations" and 11.3 computes `τ_k` on them.
- C01–C08, each repaired as the repair report says; I read each new passage. N02 and N03 repaired. N01 and N04 were set aside for the package stage with a reason that holds, and are not raised again.

**Dependency check** (output): `candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)`; `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Counts.** 12 layers, 39 sections, 228 source citations over 39 sources, all 39 in the manifest. No Lean file at the design stage: nothing was elaborated, and the headline, padding and one-tactic checks do not apply yet. The five planned supplier additions (two to SchemeAndStackFoundations, two to MixedHodgeModulesAndIrregularHodgeTheory, one to EtaleHomotopyTypes) all go to roadmaps on main. No machine path, LaTeX delimiter or algorithm in the README.

**Sampled locators, read at the text this round.** 0.3: JOY15 Definition 2.5 (p. 11), JS12 Definition 4.6 (p. 38). 2.3: JOY15 Propositions 2.49, Corollary 2.52, Definition 2.53 (p. 32), Example 2.55; BBBJ15 Definition 3.12 (p. 25), Theorem 3.15 (pp. 26–27). 2.4: JOY15 Proposition 2.27 (p. 21), Definition 2.34 with (2.37) (pp. 23–24); BBBJ15 Definition 3.16 (p. 27); BBDJS15 Definition 5.2. 2.5: BUS19 Definitions 1.14, 1.16 (pp. 11–12), Theorem 3.1 (p. 25); GS26 Definition 1.17 (p. 14). 3.1: BBDJS15 §§2.1–2.2 (pp. 6–10), Definition 2.9 (p. 10). 3.3: BBDJS15 Theorem 3.1 (p. 26), Theorem 5.4 (p. 51), (5.17) (p. 52), (2.12). 4.1: TV07 Theorem 0.2, Corollary 0.5 (pp. 6–7), Definition 2.4 (pp. 17–18), Definition 2.7 (p. 21); LIE06 Lemma 2.1.4 (p. 4). 4.2: DM20 §3.1, Definition 3.1, Remark 3.3 (pp. 26–27), p. 33; ALP13 Theorem 6.6 (p. 2375), Theorem 11.5 (p. 2388); KS11 §§2.1–2.2 (pp. 8–10); PAD23 §§2.1–2.2 (pp. 13–14). 5.2: BMT14 §3 (p. 9), Definition 3.1.2 (p. 10), (7) and Definition 3.2.3 (p. 12); FT24 (6)–(8) (p. 4), Definition 1.1 (p. 5). 5.3: BM14 §5 (p. 18). 5.4: LIE06 Definitions 2.1.1, 2.1.8, Theorem 4.2.1 (p. 25); AHLH23 Examples 7.25–7.29 (pp. 66–69). 7.1: KS11 §2.2, Theorem 1 (pp. 9–10), §§2.5–2.7, §7.6 (p. 101); DM20 Definition 5.2 (p. 46), §2.2. 7.2: PAD23 §2.10 (p. 20), Theorem 2.13 (p. 24), Definition 3.1 (p. 29). 8.1: DHSMB §§3.5.1–3.5.2, Proposition 3.5 (pp. 16–18); DHSM §1.2.5 (p. 8). 8.2: DHSMB Definition 7.15 (p. 37), Assumptions 1–5 and 7; PTK3 §8.2.1 (p. 58); DM20 Theorem A (pp. 5–6). 9.2: JOY21 Definition 4.5 with (4.10)–(4.11), Theorem 4.6 (p. 71). 11.1: PT09 Lemmas 1.3, 1.6 (pp. 7–8), §1.4 (p. 10); LW15 Definitions 2.1, 2.4, 2.5, 3.1, 3.9, 3.11, 4.8, 4.11; NES25 §6.3, Proposition 6.4 (p. 42). 11.2: MSY25 §0.3.3 (p. 6), §5.3.1 (p. 48). 6.1, 6.3, 6.4 (repaired): JS12 pp. 18–26 and 61–62; JOY07A Definitions 5.1, 5.5, 5.13, Theorem 5.17. Every locator is where the README says. The author flagged no locator as unverified; the README's remark that BMT14 Definition 3.2.3 prints `μ` for `ν`, which the first round could not check, is correct.

**Adversarial table** (values computed by me).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 0.3 critical locus, Milnor fibre | `x³`, char ≠ 3 and char 3; `x^p`; `x^k` over `ℂ` | ideal `(x²)`; `d(x³) = 0`, `Crit = 𝔸¹`; `Crit = 𝔸¹`, `f` not constant; `k` points | ok | none |
| 1.1 headline, fat point and node | `K[x]/(x²)`; `V(xy)` | `c_X = 2[0]`, `ν = 2 = (−1)(1 − 3)`; `c_X = −[L₁] − [L₂]`, `ν(0) = −2` | ok | none |
| 2.1 headline, `S_X` | fat point; `𝔸¹` in char `p > 2` | kernel of `a + bx + cx² + ex³ ↦ (b + 2cx)dx` is `K ⊕ Kx³`; `d(x^p) = 0` with `S⁰ = 0` | ok | none |
| 2.3 d-critical stacks | `B𝔾_m`, `s = 0`; `[Crit(f)/G]` | pullback to `pt` is `(pt, 0)`; invariant `f + I²` descends by JOY15 Example 2.55 | ok | C05 |
| 2.4 `P_Φ`, `Λ_Φ`, `κ` | stabilisation by `z²`; `B𝔾_m` | `J_Φ(ξ⊗ξ) = (ξ∧dz)^⊗2`, `γ = ±ξ∧dz`; `(γ∘α)^⊗2 = J_Φ∘ι_R = ι_S`; `(𝔤^∨)^⊗(−2) = 𝔤^⊗2` both ways | ok | none |
| 2.5 Bussi's structure | `T^*ℂ`, graph of `d(x³/3)`; `L = M` | `X = Spec ℂ[x]/(x²)`, `s = x³/3 + (x⁴)`; `s = 0`, `K = K_L^⊗2` | ok | none |
| 3.1 twist | `ℂ^×`, connected double cover | `H⁰(ℂ^×, L_Q) = 0` against `ℚ` | ok | none |
| 3.2 headline, quadratic form | `z²`; `z₁² + z₂²` | swap on `H̃⁰` of two points is `−1`, `τ = (−1)(−1) = 1`; `M = 1`, `τ = 1` | ok | none |
| 3.3 `Θ_Φ` independent of the coordinate | `(pt, pt, 0) ↪ (pt, ℂ, z²)`, `z ↦ −z` | `−1` on `H̃⁰` of `{±√δ}` and `dz ↦ −dz`; product `+1` | ok | none |
| 4.1 pseudo-perfect | `T = k`; `T = k[x]` | perfect `R`-modules, heart `⊔ BGL_n`; `k[x]` perfect, not pseudo-perfect; `k[x]/(x − a)` pseudo-perfect | ok | none |
| 4.2 dimensions of `q`, `p` | `1 → 2`, `d = (0, 1)`, `e = (1, 0)`; general | `−χ_Q(e, d) = 1`; `dim 𝔐_(d,e) − dim 𝔐_(d+e) = χ_Q(d, e)` | ok | none |
| 4.2 King stability | `1 → 2`, `d = (1, 1)`, `ζ_j = x_j + i` | `Ξ(S₂) = −x₂`, `Ξ(ρ) = −(x₁ + x₂)/2`: semistable iff `x₂ ≥ x₁`; `S₁ ⊕ S₂` unstable for `x₂ > x₁`; `χ_Q(e₁, e₂) = −1`, `χ_Q(e₂, e₁) = 0` | ok | C01 |
| 4.2 good moduli space | one vertex, `d = 2`, char 0 and char `p` | `BGL₂ → pt` good in char 0; `GL₂` not linearly reductive in char `p` | fails in char `p` | R01 |
| 4.5 Borel–Moore homology and pullback | `B𝔾_m`; `pt → B𝔾_m` | `H^BM_n = H^(−n−2)`, degrees `−2, −4, …`; `[ℙ^(M−1)] ↦ [ℂ^M ∖ 0]`, and `H^BM_k(ℂ^M ∖ 0) = H^(2M−k)(S^(2M−1)) = 0` for even `k < 2M`; rank `< r` locus has codimension `M − r + 1` | ok | R02 adds coefficients |
| 5.2 headline, tilt slopes | `ω = αH`, `B = bH` | both sides `(ch₂H − b·ch₁H² + (b²/2 − α²/6)ch₀H³)/(α(ch₁H² − b·ch₀H³))` iff `w = b²/2 + α²/6`; `ν_(b,w)(O(nH)) = (n²/2 − w)/(n − b)` | ok | C02, C03 |
| 5.3 Mukai pairing | `O_S`, `k(x)` | `(1,0,1)`, `(0,0,1)`; pairings `−2, −1, 0` against `−χ = −2, −1, 0` | ok | none |
| 5.4 cited properties | Gieseker; Bridgeland; tilt | Example 7.28; Example 7.29 under three conditions; no example | overclaim | R03 |
| 6.1 `Π^vi_n` | `BGL₂`; `BB` | `μ₂(T ∖ Δ) = 1`, `μ₁(Δ) = 1`, `μ₁(T ∖ Δ) = −1`: `Π^vi_2 = ½[BT]`, `Π^vi_1 = [BGL₂] − ½[BT]`; `Π^vi_1[BB] = [BB] − [BT]` | ok | none |
| 6.3 `ε̄^(2)` virtually indecomposable | Vect, class 2, in `SF` | `Π^vi_1(δ₂ − ½[BB]) = δ₂ − ½[BT] − ½([BB] − [BT]) = δ₂ − ½[BB]` | ok | none |
| 6.4 `DT̄` | `M × B𝔾_m`; point class | `−χ(M, −ν_M) = χ(M, ν_M)`; `ν_X = −1`, `DT̄ = −χ(X)` | ok | none |
| 7.1 degrees | one vertex; `1 → 2` | `2(c₁ + c₂) = −2χ_Q(γ₁, γ₂)`; `1·1 ∈ H^(−2)(BGL₂) = 0`; residual shift `χ_Q(e₂, e₁) − χ_Q(e₁, e₂) = +1` | ok | none |
| 7.1 critical and relative CoHA | Jordan quiver, `W = 0` | no provider for `H(𝔐, φ)` or `JH_*`; on approximations `𝔸¹ × ℙ^(M−1)` | not writable | R02 |
| 7.2 categorical product | `BGL_d`, `BGL_e`; `W = 0` | `RΓ(Gr, O) = K`, product `O_(BGL_(d+e))`; classical zero fibre smooth, `D_sg = 0` (PAD23 §2.10) | ok | none |
| 8.1 free Lie object | `M = ℕ`, `V` in degree 1; `G = ℚ` at 0 | degree 2 part `Λ²V`, dimension `n(n − 1)/2`; infinite rank at 0 | second fails | R04 |
| 8.2 BPS sheaves | Jordan quiver `d = 1`; one vertex | `ℚ_(𝔸¹)[1]`; `ℚ_pt` and 0 for `d ≥ 2` | ok in char 0 | R01, R04 |
| 9.1 axioms | `k[x]`, `D(xⁿ) = x^(n+1)`; derivation case | `0` against `x³`; `(De^(zD)u)·v` both sides | ok | none |
| 9.2 grading and `Y` | `α = 0`; vect | only `i = j = 0`; point class in degree `2n²`; formula equals JOY21 (4.10) | ok | none |
| 11.1 stable pairs | `(O_C(D), s_D)`; `(O_C ⊕ O_p, s)` | cokernel `O_D`, `deg D = n + g − 1`; not pure | ok | none |
| 11.2 Fitting support | `O_C`; `O_C^(⊕2)`; lines in `ℙ²` | `I_C`; `(f²)` with annihilator `(f)`; `O_L(χ − 1)`, `χ(O_L(k)) = k + 1` | ok | none |
| 11.3 on stacks | `M = B𝔾_m`, `I` from `X` | `(−1)^(k+1)∫_X ch_(k+2)(F)·γ` on every `ℙ × X` | ok | none |

**Library declarations opened at the pins.** Mathlib `KaehlerDifferential` (`Mathlib/RingTheory/Kaehler/Basic.lean`), `FreeLieAlgebra` (`Mathlib/Algebra/Lie/Free.lean`), `TopCat.toSSet` (`Mathlib/AlgebraicTopology/SingularSet.lean`). Tau Ceti `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`), `TauCeti.PathAlgebra.cyclicDerivative` (`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`), `AlgebraicGeometry.Scheme.Modules.fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean`), `TauCeti.fittingIdeal` (`TauCeti/RingTheory/FittingIdeal/Basic.lean`), `TauCeti.twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`). All exist.

**Supplier citations of the sections the repairs changed.** Resolved on main, or at the open head for QuasicoherentSheavesOnPrestacks and MinimalModelProgramDictionary. "Read" means I read the statement; "heading" that I confirmed the section and its title.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1, 2.3, 3.4, 6.1 | SchemeAndStackFoundations §§1.18–1.21 | yes | yes, headings: stacks, algebraic stacks, inertia, quotient stacks | — |
| 2.4 | SchemeAndStackFoundations §1.22, §2.11 | yes | read §1.22: `QCoh` of a stack; §2.11 heading | reduced substack not there (C05) |
| 2.4 | AlgebraicVectorBundles §§3.1–3.2; ComplexManifolds §7.5 | yes | yes, headings | — |
| 3.1, 3.3 | MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4; SchemeAndStackFoundations §2.11 | yes | yes, headings | analytic case is the planned addition |
| 4.2 | QuiverRepresentations §0.1, §1.1; SchemeAndStackFoundations §1.17, §1.21; ZigzagPreprojective §6.1 | yes | yes, headings | good moduli spaces are the planned addition; §1.22a (cohomologically affine) exists for it |
| 4.5 | QuasicoherentSheavesOnPrestacks §2.1; EtaleHomotopyTypes §5.2; AlgebraicTopology Layers 2 and 6, §8.8; CharacteristicClasses C3.2, C5.2; TopologicalKTheory T2; MixedHodgeModulesAndIrregularHodgeTheory §1.2 | yes | yes, headings | no coefficients other than `ℚ` (R02) |
| 5.1 | SchemeAndStackFoundations §2.6, §4.14; MinimalModelProgramDictionary §7.3 | yes | yes, headings | — |
| 5.4, 10.4 | BridgelandStability §0.1, §1.2, §2.2, §3.1 | yes | yes, headings: slicings, t-structures of a slicing, pre-stability conditions, support property | replaces "Layer 3" |
| 6.1 | ReductiveGroups §7.1 | yes | read: maximal tori of a finite-type affine group over an algebraically closed field, conjugacy | — |
| 6.1 | GroupSchemesOverABase §3.5 | yes | read: centralisers and normalisers of multiplicative-type subgroups, Weyl group | `C_G(t)` is the centraliser of the closure of `⟨t⟩` |
| 6.1, 10.2 | MotivesAndAlgebraicCycles §4.20 | yes | yes, heading: the scissor ring | — |
| 6.2, 6.4 | ComplexComparisonPartII §C3.2c; SchemeAndStackFoundations §4.14; GrothendieckEulerForms §5.4, §7.2 | yes | yes, headings | — |
| 7.1 | QuiverRepresentations §4.1; GrothendieckEulerForms §5.8; AlgebraicTopology Layer 6 | yes | yes, headings | — |
| 7.2 | SchemeAndStackFoundations §1.22, §2.18; EnhancedDerivedSheaves E5:presentability.3; StablePeriodicCurved §2.4, Layer 7 | yes | yes, headings | — |
| 8.2 | MixedHodgeModulesAndIrregularHodgeTheory §1.3 | yes | yes, heading: middle perverse sheaves | — |
| 9.1 | AffineLieAlgebras §A6.1 | yes | yes, heading; read in the first round: covariance an axiom of its own | — |
| 11.3 | TopologicalKTheory T3; CharacteristicClasses C6.2; MixedHodgeModulesAndIrregularHodgeTheory §1.2; AlgebraicTopology Layer 6 | yes | yes, headings | — |

**Duplication.** Searched main by object for the Behrend function, d-critical loci, stack functions, cohomological Hall algebras, Mukai vectors, tilt stability, motivic Milnor fibres, Fitting supports, BPS sheaves, good moduli spaces and graded vertex algebras: no other owner. VertexOperatorAlgebrasAndTensorCategories owns conformal vertex operator algebras on AffineLieAlgebras and not the ℤ-graded super form of 9.1. Good moduli spaces are mentioned, not defined, in AlgebraicModuliForArithmeticGeometry and SchemeAndStackFoundations. Open pull requests were searched through the roadmaps search for good moduli spaces and character quotients; nothing this roadmap cites is dropped by one, and no other pull request changes it.

Overlap check: read BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory, MinimalModelProgramDictionary; Gieseker stability of torsion-free sheaves is owned by MinimalModelProgramDictionary §7.3 and cited by 5.1; tilts and slicings by BridgelandStability and cited by 5.2 and 5.4; the intrinsic normal cone by VirtualFundamentalClass §5.3 and cited by 1.1; the stable pairs of MinimalModelProgramDictionary Layer 9 are pairs of a variety and a divisor, a different object from the stable pairs of 11.1; nothing else shared.

**Organisation.** The layers are the roadmap's own; no layer is named after a source, and the Needs lines force the order of Layers 0–3 and 4–8.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3; first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4; perverse sheaf and duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3; `PV`, `σ`, `τ` → 3.2; `Q_(R,U,f,i)` → 2.4; twist → 3.1; chart isomorphisms → 3.3; compatibility → `P_Φ`, `Λ_Φ` of 2.4 and `Θ_Φ` of 3.3.

Downstream use: `DT̄^α(τ)` (6.4), 8 clauses: Calabi–Yau threefold → 6.4; `τ` → 5.1; stack → ComplexComparisonPartII §C3.2c; `δ_ss`, `*` → 6.2; `ε̄` → 6.3; `Π̄`, `Π^vi_1` → 6.1; `Π^CF`, `χ^na` → 6.4, 0.1; `ν_𝔐` → 1.1.

Downstream use: BPS sheaf of a quiver with potential (8.2; PBW and purity theorems for Hall algebras in the consumer line), 6 clauses: stability and slope → 4.2; `M^(ζ-ss)_d` → 4.2 and the planned good-moduli-space addition, in characteristic 0 only (R01); `Tr(W)^ζ_d` → 4.2; `IC` → MixedHodgeModulesAndIrregularHodgeTheory §1.3; `pφ` → §1.4; the relative Hall algebra whose PBW theorem it enters → no provider (R02).

Source independence: 22 passages compared with 18 sources, none shared beyond formulas, standard names and one definition of a dozen words (principal ℤ/2-bundles, BBDJS15 Definition 2.9); largest share JS12, 26 of 228 citations; contents compared with JS12 (§§2–5): independent, its material is spread over Layers 0, 1, 5 and 6 in another order, with Behrend functions before stack functions.

Research link: the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song (JS12) and Kontsevich–Soibelman (KS08, KS11) their invariants, Davison–Meinhardt (DM20) the BPS sheaves, and Joyce (JOY21) and Bojko–Lim–Moreira (BLM24) the vertex algebras; rests on the README and the sources read.

## Not verifiable

- Elaboration: not available in this lane, and the design has no Lean file.
- Locators not opened this round, in sections outside the sample: REI05 (4.3), PT24C3 (4.2, 4.3, 7.2), GRO19 and BLM24 (4.4, 4.5; BLM24 was read in the first round), JOY07B Definitions 6.7–6.8 and JOY07C Example 4.16 with Theorem 4.20 (6.1, 5.1), MR24 Theorem A (11.3), HAI24, KS08 and DL01 (Layer 10; read in the first round).
- Supplier sections marked "heading" in the table: existence and title confirmed, statements not read.

## Source issues

- **Misprint** in BMT14 at Definition 3.2.3, p. 12: the source says a subobject's tilt slope is compared with the twisted slope `μ` of the quotient; it should be the tilt slope `ν` of the quotient, as in (7); affects nothing.

## For the human reviewers

- Scope: a dictionary roadmap. It proves no theorem of its sources and its four headline statements are computed examples, so a later `Suggested.lean` may state little (design README, Summary).
- Licence: none; all 39 sources are in the manifest and were read from the cache.
- Not tested: wording and locators of the sources listed under "Not verifiable" were not compared this round.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3c10e3618bd6852b99af2e289c74116e0c65e7b7", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
