<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35735#issuecomment-7780244109 -->
Review (claude) of ce8d946

Verdict: needs_changes

**Source independence:** 16 passages compared with 11 sources (JOY06, JOY15, BBBJ15, BBDJS15, DM20, REI05, BM14, JOY07A, DHSMB, JOY21, BLM24; and JS12 for 0.2 and 0.3), none shared beyond formulas, standard names and lists of data that can be written in one way (the longest common run is the Serre relations of DHSMB §3.5.2, which are formulas); largest share KS08, 40 of 350 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

**Research link:** the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) with Bojko–Lim–Moreira (2024) the vertex algebras; rests on the README and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 4.3 the space of framed representations is empty for some of the admitted (m, n, d), so it is not "a smooth irreducible variety of dimension nd + (m − 1)d²" there

   An implementer who states the bullet "Moduli" of 4.3 as written (line 772) proves a false statement: the section opens with "Let m, n, d ≥ 0" (line 766) and then asserts, for all of them, that `H^(m)_(d,n)` is a smooth irreducible variety of dimension `nd + (m − 1)d²`. The second Check (line 789) repeats the dimension without restriction.

   Take `(m, n, d) = (1, 0, 1)`. Then `X_(d,n) = End(k)`, and a tuple is stable when `k⟨φ⟩·f(k⁰) = k`; but `f(k⁰) = 0`, so no tuple is stable, `H^(1)_(1,0)` is empty, and the bullet gives it dimension `0·1 + 0·1 = 0` and calls it irreducible. Take `(m, n, d) = (0, 1, 2)`: `A = k`, stability says that `f : k → k²` is surjective, which never holds, and the formula gives `2 − 4 = −2`. In general the stable locus is nonempty exactly when `d = 0`, or `n ≥ 1` and (`m ≥ 1` or `d ≤ n`): for `m, n ≥ 1` a cyclic vector of a nilpotent Jordan block is a stable point; for `m = 0` stability is surjectivity of `f`, and `H^(0)_(d,n)` is the Grassmannian of d-dimensional quotients of `kⁿ`, of dimension `d(n − d)`, in agreement with the formula when `d ≤ n`. REI05 (p. 2; REI05 lines 52–67) fixes the two spaces and states smoothness, irreducibility and the dimension without discussing these cases; the hypothesis "≥ 0" is the roadmap's.

   The smallest change: in the bullet "Moduli", say that the stable locus is nonempty exactly when `d = 0`, or `n ≥ 1` and (`m ≥ 1` or `d ≤ n`), and assert smoothness, irreducibility and the dimension in that case (the quotient is empty otherwise). The two instances above are the negative-control Check; `(0, n, d)` with `d ≤ n`, the Grassmannian of dimension `d(n − d)`, is a positive one. The entry of the plan for 4.3 carries the same sentences in its statement and in the statement of its first API item. The noncommutative Hilbert scheme `NHilb_(m,d) = H^(m)_(d,1)` is affected only for `m = 0` and `d ≥ 2`, where it is empty, as it should be (`k` has no left ideal of codimension ≥ 2).

2. **F02** (P2) In 9.2 the complex E• for the stack of perfect complexes is the dual of the Ext complex, not the Ext complex; with the Ext complex every odd Chern class in the state-field map changes sign and the cited theorems do not apply

   A reader who builds Joyce's vertex algebra of `M_X` from 9.2 and 4.4 gets another state-field map than the one JOY21 and BLM24 define, and no cited theorem says that it satisfies the axioms. The bullet "Instances and pairs" of 9.2 (line 1715) says that "the construction applies to the stack M_X of 4.4 with E• the Ext complex", and 4.4 (line 822) defines `Ext = (π₁₂)_*(𝒢₁₃^∨ ⊗ 𝒢₂₃)`, with fibre `RHom(E, F)`.

   Both sources take the dual. JOY21 Remark 1.7 (p. 10; JOY21 lines 416–418) says that with an Ext complex of fibre `Ext^*(E, F)` the natural choice is `E• = (Ext•)^∨`, and for derived categories it defines `E• = (Ext•)^∨` in (7.38) (p. 143; JOY21 lines 6547–6560). BLM24 Definition 4.1 (2) (p. 43; BLM24 lines 2029–2038) uses `Θ = Ext^∨ ⊕ σ^*Ext`, which is `E• ⊕ σ^*(E•)^∨` of the formula of 9.2 for `E• = Ext^∨`. The dual is forced by the data 9.2 itself invokes: JOY21 Assumption 4.4 (f), (4.5), requires `(Ψ × id)^*(E•) ≅ L ⊠ E•` with L of weight 1, and by 4.4 of this roadmap `(ρ × id)^*𝒢 ≅ 𝒬 ⊠ 𝒢`, so `(ρ × id)^*Ext ≅ 𝒬^∨ ⊠ Ext`: the Ext complex has weight −1 in the first variable and its dual has weight 1.

   The two choices give different maps. With `E• = Ext` the formula uses `c_i(Ext ⊕ σ^*Ext^∨) = c_i((Ext^∨ ⊕ σ^*Ext)^∨) = (−1)^i c_i(Ext^∨ ⊕ σ^*Ext)`. For X a point, on `B𝔾_m × B𝔾_m` inside the components of class 1, `Ext = L₁^∨ ⊗ L₂`, so `Ext^∨ ⊕ σ^*Ext` is two copies of `L₁ ⊗ L₂^∨` with `c₁ = 2(t₁ − t₂)`, while `Ext ⊕ σ^*Ext^∨` has `c₁ = −2(t₁ − t₂)`: the coefficient of `z^(χ(α,β)+χ(β,α)−1+j)` changes sign on every `u ⊠ v` that this class does not kill. None of the four Checks of 9.2 sees the difference: both complexes have rank `χ(α, β)` and vanish on the zero object.

   The smallest change: in "Instances and pairs" read "with E• the dual `Ext^∨` of the Ext complex of 4.4 (JOY21 (7.38), p. 143; BLM24 Definition 4.1 (2))", and for the pair variant "the dual of the pair Ext complex"; name the weight isomorphism `(Ψ × id)^*(E•) ≅ L ⊠ E•` (JOY21 (4.5)) beside the additivity isomorphisms in the opening list of data, since it is the law that excludes the wrong variant; and add the computation above as a Check (on `B𝔾_m × B𝔾_m` for X a point, `E• ⊕ σ^*(E•)^∨` has `c₁ = 2(t₁ − t₂)`; the Ext complex in place of its dual would give `−2(t₁ − t₂)`). The entry of the plan for 9.2 carries the same sentence twice.

**Summary.** The finding and the small correction of the tenth round are repaired, and the repair of 2.5 goes further than was asked, correctly. Changes are still needed for two findings (both P2) in sections this round's sample read against the sources for the first time: 4.3 states smoothness, irreducibility and a dimension for a moduli space that is empty for some of the parameters it allows, and 9.2 instantiates Joyce's vertex algebra with the Ext complex where both cited sources use its dual. There is one small correction and no format note.

## C01 — 5.3 takes a K3 surface over any algebraically closed field and cites only a source that works over ℂ

5.3 (line 1029) lets S be a K3 surface over an algebraically closed field K, in the sense of K3Surfaces §0.1, and cites BM14 §5, p. 18, for the Mukai lattice and the Mukai vector. BM14 works over the complex numbers throughout (its conventions; BM14 line 307). The statements of 5.3 hold at the generality written: the pairing is defined on `ℤ ⊕ NS(S) ⊕ ℤ`, `√td(S) = (1, 0, 1)` uses `χ(O_S) = 2`, which K3Surfaces §0.1 proves, the identity `(v(E), v(F)) = −χ(E, F)` is Hirzebruch–Riemann–Roch of SchemeAndStackFoundations §5.8, and `c₁²` is even by Riemann–Roch on S. So the citation is short and nothing is false. Adding "over ℂ" after the locator, as 0.2 now does for BEH09, with a clause that the general case follows from the two supplier sections, makes the citation cover the statement.

## Questions for the author

- 4.5, bullet "Atlases" (line 849), asked last round and still open: the planned EtaleHomotopyTypes §5.4 states descent for a smooth surjection `U → V` of schemes, and the bullet uses that Blanc's colimit over affines mapping to the stack 𝔛 is the realisation of the Čech nerve of an atlas. Is the passage from schemes to 𝔛 meant to be part of §5.4 or a step of 4.5? I did not derive it and raise no remark.
- R02: I did not decide whether the map built from the Ext complex itself fails an axiom of 9.1 (I expect translation covariance to fail, since (4.5) enters its proof); the finding rests on the two sources and on the computed sign.

## Verified sound

**The tenth round's remarks, one by one.**

- F01 (2.5, L-charts), repaired: "for V ⊆ S open and f a holomorphic function on L ∩ V vanishing at every point of X ∩ V, with a symplectomorphism of (V, ω|_V) onto an open subset of (T^*L, ω_L) that restricts on L ∩ V to the zero-section embedding of L ∩ V ⊆ L (the identity of L ∩ V followed by the zero section) and carries M ∩ V to the graph of df". The vanishing clause was not in the review's repair and is needed: I recomputed the repair report's witness `x³/3 − x` (table). With both clauses the charts are BUS19's: the composite with `T^*L → L` is a polarization transverse to L and M, and `Crit(f) = X ∩ V`, since the zero section over `L ∩ V` lies in the image of V.
- C01 (0.2, base field), repaired: "(BEH09 §1.2, eq. (3), p. 8, over ℂ; JS12 Definition 4.1, p. 36, over every such K, by Kennedy's algebraic definition)". JS12 Definition 4.1 read (JS12 lines 1715–1741): algebraically closed of characteristic zero, Eu a group isomorphism, the Nash blow-up formula with T̃ the dual of the universal quotient bundle. The manifest records 0.2 for JS12.
- The repaired patterns elsewhere. A chart function fixed only up to a constant: every other chart of the README carries `f|_(Crit(f)_red) = 0` (2.2, 2.3, 2.4, the Checks of 2.5). A statement over a general field citing a source over ℂ: 5.3 (C01); 1.1 and 0.2 cite JS12; 6.1 and 6.2 say "stated over ℂ" of BRI12. An identification left unmarked: none found in 3.3, 3.4, 8.2. A convention fixed by no Check: R02.

**Dependency check** (output): `candidate: DonaldsonThomasTheoryDictionary is not in the merge order yet; checked as if placed after MinimalModelProgramDictionary (the intake inserts it when its design is accepted)`; `depcheck: 37 roadmaps, 155 edges, 0 problem(s)`. No UPWARD or CYCLE line. No open pull request changes this roadmap or drops an id it cites. The five planned supplier sections keep free ids on main: SchemeAndStackFoundations Layer 1 ends at §1.32 and Layer 5 at §5.13, MixedHodgeModulesAndIrregularHodgeTheory Layer 1 at §1.5, EtaleHomotopyTypes Layer 5 at §5.3b, and none of these READMEs names §1.33, §5.14, §1.6, §1.7 or §5.4 as a section id.

**Counts and form.** 12 layers, 39 sections, 39 sources, all certified in the manifest; no locator is flagged unverified. No machine path, LaTeX delimiter, gap token, extraction line number, pull-request number or algorithm in the README. There is no Lean file at the design stage: this lane does not elaborate, nothing was elaborated, and the padding probe does not apply yet.

**Headline statements** (overview): 1.1, 2.1, 3.2, 5.2, recomputed (table).

**Sampled locators, read at the text this round** (15 sections and the two repaired ones).

- 0.1: JOY06 Definitions 4.1 and 4.3 (p. 12), Proposition 4.6 and 4.7 (p. 14), Definition 4.8 (pp. 14–15), Theorem 4.9 (p. 15), Definition 5.1 with (12)–(13) (pp. 19–20), Definition 5.5 (p. 22).
- 0.3: JS12 Definition 4.6 (p. 38: the Milnor fibre, independent of the choices up to homeomorphism; the roadmap claims the homotopy type only); JOY15 Definition 2.5 (p. 11).
- 2.1: JOY15 Theorem 2.1 (pp. 7–9), with (a) the splitting stated for schemes over a field as well.
- 2.3: JOY15 Proposition 2.49 (p. 29), Corollary 2.52 and Definition 2.53 (p. 32), Example 2.55 (p. 33); BBBJ15 Definition 3.12 (p. 25), Theorem 3.15 (pp. 26–27).
- 3.3: BBDJS15 Example 2.14 with (2.12) (pp. 13–14), Theorem 3.1 (p. 26), Definition 5.2 (pp. 49–50), Theorem 5.4 (a)–(c) (p. 51), (5.17) (p. 52), Theorem 6.9 with (6.6) (p. 62), (6.9)–(6.10) (p. 63). The direction of `Θ_Φ` and of `Λ_Φ`, and the square (6.10), are as stated.
- 3.4: BBBJ15 Definition 3.16 and (3.13) (p. 27), Lemma 3.17 (p. 28), Theorem 4.2 (p. 34), Proposition 4.5 (p. 36), Definition 4.6 (p. 39), Theorem 4.8 (pp. 41–42).
- 4.2: DM20 §3.1 (p. 26: central charge, slope `−Re Z/Im Z`, semistability, the two pairings), Definition 3.1 and King stability conditions (p. 27), Remarks 3.2–3.3 (p. 27), the descended function `Tr(W)^ζ_d` (p. 33).
- 4.3: REI05 p. 2 (stability, trivial stabilisers), Definition 1.1 (p. 2), Lemma 1.2 (pp. 2–3) and the remark on left ideals (p. 3). What they leave open is R01.
- 5.1: JS12 Example 3.8 (pp. 27–28); JOY07C Definitions 4.1 (p. 15) and 4.7 (p. 19), Example 4.16 (p. 22), Theorem 4.20 (p. 24); PT09 Lemma 1.3 (p. 7) and Lemma 1.6 (p. 8) for 11.1.
- 5.3: BM14 §5 (p. 18: the algebraic Mukai lattice, `v(E) = ch(E)√td`, primitive vectors); see C01.
- 6.1: JOY07B Definition 3.1 (p. 8), Definition 3.4 (p. 10), Definition 5.13 (p. 33), Definitions 6.7–6.8 (pp. 44–45); JS12 Definition 2.5 (p. 18), Definition 2.10 (p. 20), Theorem 2.11, Definition 2.13 and Proposition 2.14 (p. 21), Definitions 2.15–2.16 (p. 22), Proposition 2.17 (p. 23); BRI12 Definition 3.6 (p. 11), Lemma 3.9 (p. 12), Definition 3.10 (p. 14).
- 6.2: JOY07A Assumption 3.4, Theorem 3.6 (p. 13), Definition 5.1 with (38) (p. 31: stated under Assumption 3.4 alone, the product on SF by representability of the middle-term map), Theorem 5.2 (p. 32); BRI12 Theorem 4.3 (p. 19), Lemma 4.4 (p. 20).
- 6.3: JS12 Proposition 3.4 (p. 26), Definition 3.10 (p. 28), Theorem 3.11 (p. 29); JOY07C Definition 8.1 (p. 57) with (112) (p. 58), Theorem 8.7 (p. 63); JOY07A Definition 5.5 (p. 33), Definition 5.13 (p. 37), Theorem 5.17 (p. 45).
- 8.1: DHSMB §3.1.1 with (3.1) (p. 14), §3.2 (p. 14), §3.5.1 (p. 16), §3.5.2 (p. 17), Proposition 3.5 and Definition 3.6 (p. 18). The roadmap's "m ≠ n" in the second Serre relation is its own and is needed (`ad^(−1)` otherwise).
- 9.2: JOY21 Assumption 4.4 (pp. 69–70), Definition 4.5 with (4.10)–(4.11) and Theorem 4.6 (p. 71), Remark 4.10 (p. 74), Remark 1.7 (p. 10), (7.36)–(7.38) (pp. 142–143); BLM24 Definition 4.1 (p. 43), Theorem 4.3 (p. 44), Definition 4.4 (pp. 44–45). The sign `(−1)^(χ(α,β))`, the exponent and the grading are as stated; the complex is R02.

**Adversarial table** (values computed by me).

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| 4.3 dimension and irreducibility | `(m,n,d) = (1,0,1)`; `(0,1,2)`; `(0,n,d)`, `d ≤ n`; `(1,1,d)` | stable locus empty, formula 0; empty, formula −2; Grassmannian, `d(n−d) = nd − d²`; `𝔸^d`, formula d | false in the first two | R01 |
| 4.3 with the repair | same | first two excluded; last two kept | ok | R01 |
| 9.2 complex E• | X a point, `B𝔾_m × B𝔾_m` | `Ext = L₁^∨⊗L₂`, weight −1 under ρ; `Ext^∨ ⊕ σ^*Ext`: `c₁ = 2(t₁−t₂)`; `Ext ⊕ σ^*Ext^∨`: `c₁ = −2(t₁−t₂)` | two different maps; sources use the dual | R02 |
| 9.2 Checks against both variants | rank; zero object | `χ(α,β)` both; 0 both | Checks do not separate | R02 |
| 9.2 sign for BLM24 | `ε = (−1)^(χ(α,β))` | `ε_(α,β)ε_(β,α) = (−1)^(χ(α,β)+χ(β,α))`, rank of Θ on `(β,β)` even | consistent | none |
| 2.5 L-chart, vanishing clause | `M` = graph of `(x²−1)dx` | `X = {±1}`, `S⁰_X = 0`; `f(±1) = ∓2/3`; `f + 2/3 = (x−1)²(x+2)/3`, `f − 2/3 = (x+1)²(x−2)/3` | excluded without shift, `s = 0` with it | none |
| 2.5 L-chart, embedding clause | `Ψ(x,y) = (2x, y/2)` | `Ψ^*(du∧dv) = dx∧dy`; `Ψ|_L = (x ↦ 2x)`; `u³/24` pulls back to `x³/3` | excluded; consistent | none |
| 2.5 first Check | `f = 1`; `f = x³/3` | `M = L`, `s = 0 ≠ 1 + I²`: excluded by the hypothesis; `x³/3 + (x⁴)` | ok | none |
| 0.2 | cusp; node; K | `(t², t³) = (t²)`: 2; `1 + 1`; JS12 Definition 4.1 over K | ok | none |
| 0.1 | `[Spec K/μ₂] → pt`; `B𝔾_m → pt`; `⊔_ℕ pt` | `m_φ = 1/2`; `χ(𝔾_m) = 0`: undefined; 1 locally constructible only | ok | none |
| 0.3 | `x³`, char 3; `x^p`; `x^k` | `Crit = 𝔸¹`; not locally constant; k points | ok | none |
| 1.1 (headline) | fat point; node; `B𝔾_m` | `2[0]`, `(−1)(1−3) = 2`; `−[L₁]−[L₂]`, `−2`; `(−1)¹·1` | ok | none |
| 2.1 (headline) | `K[x]/(x²)`; `𝔸¹`, char p | `(b + 2cx)dx`: `b = c = 0`; `d(x^p) = 0`, `S⁰ = 0` | ok | none |
| 2.2 | `K[x,y]/(x,y)²` | `dim U − 2 + 3 = dim U + 1` generators against `dim U` | no structure | none |
| 2.3, 3.4 | `B𝔾_m`, `K^(1/2) = 𝔤` | `(𝔤^∨)^⊗(−2) = 𝔤^⊗2`; `𝔤 ⊗ 𝔤^∨ = O`; on `𝔾_m`: `𝔤⊗𝔤^∨⊗K = K_(𝔾_m)` | ok | none |
| 3.2 (headline) | `Σz_i²`, n = 1; `x³` | two points swapped, `H̃⁰`: −1 = `(−1)¹`, `τ = 1`; rank 2, `χ = 2` | ok | none |
| 3.3 | `(pt, ℂ, z²)`, `z ↦ −z` | det −1 on PV (BBDJS15 Theorem 3.1), `dz ↦ −dz`: product +1 | one `Θ_Φ` | none |
| 4.2 | `1 → 2`; signs of θ; char 2 | `−χ_Q(e,d) = 1`, `dim p = χ_Q(d,e)`; `Ξ(e) ≤ Ξ(d) ⇔ θ(e) ≤ 0`; `x₂ ≥ x₁`; `β = 1`, `α = 1`, `α = β = 0` | ok | none |
| 5.1 | `O_X^⊕2`, X integral; `ℙ¹ ⊔ pt` | rank 1: `P_F = P_O − P_Q`; rank 2: `2P_O − P_Q`; degree 0 above degree 1 | ok | none |
| 5.2 (headline) | `ω = αH`, `B = bH` | coefficient of `ch₀H³`: `b² − w = b²/2 − α²/6` | one w | none |
| 5.3 | `O_S`, `k(x)` | `−2 = −χ`, `−1 = −χ`, `0`; `−∫v^∨w = cc′ − rs′ − r′s` | ok | C01 (citation) |
| 6.1 | `BGL₂`; `BB` | `μ₂(T∖Δ) = 1`: `½[BT]`; `μ₁(Δ) = 1`, `μ₁(T∖Δ) = −1`; for B, `W = 1`: `[BB] − [BT]` | ok | none |
| 6.2 | `Vect_K`; quiver `1 → 2` | `δ₁*δ₁ = (1+𝕃)δ₂`; `Ext¹(S₁,S₂) = K`, `Ext¹(S₂,S₁) = 0` | subobject first | none |
| 6.3 | `ε̄^(2)` | `½(1−𝕃)δ₂`, `−1/(𝕃(𝕃−1)(𝕃+1))`; `Π^vi_1([BGL₂] − ½[BB]) =` itself | ok | none |
| 8.1 | A₂; `−2mn`; zero form; Serre | `(m,m) = 2(m₁²−m₁m₂+m₂²)`: 2 at three vectors, `(2,1)`: 6; `2−2s+4Σm_im_j ≥ 2(s−1)²`; `2 ≯ 2s`; `m = n`, `a = 2` excluded by `m ≠ n` | ok | none |
| 10.2, 10.4 | `x²`; quantum torus | `χ([μ₂] − 1) = 1`; `𝕃^(1/2)/𝕃^(−1/2) = 𝕃` | ok | none |

For the sections outside this round's sample (4.1, 4.4, 4.5, 5.4, 6.4, 7.1, 7.2, 8.2, 9.1, 10.1–10.4, 11.1–11.3) I read the whole text, found no disagreement with the tenth round's rows, which carry computed values, and rely on them.

**Library declarations opened at the pin.** `TauCeti.twistedMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`, line 303), `TauCeti.PathAlgebra.cyclicDerivative` (`TauCeti/RepresentationTheory/Quiver/PathAlgebra/Cyclic/Derivative.lean`, line 310), `TauCeti.AlgebraicGeometry.isFlasque_tilde_of_injective` (`TauCeti/AlgebraicGeometry/Modules/Quasicoherent/Flasque.lean`, line 167), `AlgebraicGeometry.Scheme.Hom.isFinitePresentation_higherDirectImage_of_isProper` (`TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Proper.lean`, line 39), the two `fittingIdeal` (`TauCeti/AlgebraicGeometry/Modules/FittingIdeal/Basic.lean`, line 80; `TauCeti/RingTheory/FittingIdeal/Basic.lean`, line 378), `TauCeti.ComplexAnalyticSpace` (`TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean`, line 432), `FreeLieAlgebra` (`Mathlib/Algebra/Lie/Free.lean`, line 121), `KaehlerDifferential` (`Mathlib/RingTheory/Kaehler/Basic.lean`, line 149), `DerivedCategory` (`Mathlib/Algebra/Homology/DerivedCategory/Basic.lean`, line 88), `TopCat.toSSet` (`Mathlib/AlgebraicTopology/SingularSet.lean`). All exist.

**Supplier citations of the sections the last repair changed** (0.2, 2.5), resolved on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NashBlowups §2.1 | yes | yes, read: the Nash blow-up and the Nash cotangent bundle L, locally free of rank d | — |
| 0.2 | NashBlowups §2.2 | yes | yes, heading (properness) | — |
| 0.2 | SchemeAndStackFoundations §5.2 | yes | yes, read: `deg : CH_0(X) → ℤ` for X proper | — |
| 0.2 | SchemeAndStackFoundations §5.4 | yes | yes, heading and opening (Chern classes) | — |
| 0.2 | SchemeAndStackFoundations §5.14 | planned section, id free | as the contract states it | — |
| 2.5 | ComplexManifolds §§7.1–7.5 | yes | yes, headings (holomorphic bundles; cotangent and canonical bundles) | — |
| 2.5 | ComplexKahlerGeometry §1.3 | yes | yes, read: type calculus, d by bidegree, pullback along pseudoholomorphic maps | — |
| 2.5 | ComplexKahlerGeometry §2.5 | yes | yes, read: the sheaves `Ω^p` | — |
| 2.5 | ComplexComparisonPartII §C-1.1 | yes | yes, heading (analytic local models) | — |

The other cited sections of the sampled targets were resolved by heading on main: SchemeAndStackFoundations §§1.17–1.22a, 2.6, 2.11, 2.18, 4.14, 5.5, 5.8, 5.10; MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.4; EtaleHomotopyTypes §§5.2, 5.3a; K3Surfaces §0.1 (read: the predicate keeps the algebraically closed field and proves `χ(O) = 2`); QuiverRepresentations §§0.1, 1.1, 4.1; ZigzagPreprojective §6.1; CharacteristicClasses C3.2, C5.2, C6.2; AlgebraicModuliForArithmeticGeometry §§5.1, 7.3 and its Part II §§1.1, 1.2, 1.7; VirtualFundamentalClass §§1.5, 5.3; AffineLieAlgebras §A6.1; GrothendieckEulerForms §§5.4, 5.8, 7.2; ReductiveGroups §7.1; GroupSchemesOverABase §3.5; MotivesAndAlgebraicCycles §§1.7, 2.3, 4.20; ComplexComparisonPartII §C3.2c; EtaleCohomologyFoundations F.2.5, F.3. All exist.

**Duplication.** Searched main and the open heads by object: Mukai vectors and lattices, the Behrend function, the local Euler obstruction of a variety (the hits are obstruction classes of bundles, another notion), d-critical loci (the hits are critical points in dynamics and Morse theory), noncommutative Hilbert schemes, stack functions, BPS sheaves, cohomological Hall algebras (one hit, a reference entry), vertex algebras on the homology of moduli stacks. No roadmap states this roadmap's objects. VirtualFundamentalClass leaves Donaldson–Thomas invariants to later roadmaps in so many words; the descendants of AlgebraicGromovWittenTheory are cotangent-line classes on stable maps, not the Chern-character operators of 11.3.

Overlap check: read BridgelandStability, VirtualFundamentalClass, VirtualFundamentalClassPartII, AlgebraicGromovWittenTheory, Modality; tilts of a heart at a torsion pair and slicings are owned by BridgelandStability (§§7.1–7.2, §0.1) and cited by 5.2, 5.4 and 10.4; the intrinsic normal cone by VirtualFundamentalClass §5.3 and cited by 1.1; nothing else shared.

**Organisation.** The layers are the roadmap's own and none is named after a source. KS08 has the largest share of the locators; its chapters 3–6 and the sections 10.1–10.4 come in the same order inside one layer with different scope (10.2 rests on DL01 and takes from KS08 §4.3 the formal germs only; 10.4 draws on KS08 §§2.2, 3.4, 4.1–4.5, 5.1, 6.2 and 6.4), and the Needs lines force 10.1 first and 10.4 last.

Downstream use: DT perverse sheaf of an oriented d-critical locus (3.3; first consumer line), 7 clauses: oriented d-critical locus → 2.2, 2.4 (for a Lagrangian intersection 2.5, now determined); perverse sheaf and duality → MixedHodgeModulesAndIrregularHodgeTheory §§1.2–1.3; `PV`, `σ`, `τ` → 3.2; `Q_(R,U,f,i)` → 2.4; twist → 3.1; `ω` → 3.3; compatibility → `P_Φ`, `Λ_Φ` of 2.4 and `Θ_Φ` of 3.3.

Downstream use: Joyce's vertex algebra of a smooth projective X (9.2; first consumer line, Virasoro constraints), 7 clauses: `M_X`, Σ, ρ → 4.4; components and class D → 4.5; homology and Chern classes → 4.5 with CharacteristicClasses C3.2; graded vertex algebra → 9.1; the form χ → 4.4 (rank of Ext); the complex E• → 4.4 names Ext, and 9.2 must take its dual (R02); `Y`, the vacuum and `e^(zD)` → 9.2.

Downstream use: motivic DT invariant `A^mot_V` (10.4; third consumer line), 9 clauses, providers as in the tenth round's line, reread and unchanged: 10.1 (category, `W^min_E`), 10.2 (`MF(E)`), 10.3 (orientation data), 10.4 (functions, integral, `D̄^μ`, `C_(V,Log)`), MotivesAndAlgebraicCycles §§1.7, 2.3, `TauCeti.twistedMonoidAlgebra` with ScatteringDiagrams §4.3, BridgelandStability §§0.1, 3.1.

Source independence: 16 passages compared with 11 sources (JOY06, JOY15, BBBJ15, BBDJS15, DM20, REI05, BM14, JOY07A, DHSMB, JOY21, BLM24; and JS12 for 0.2 and 0.3), none shared beyond formulas, standard names and lists of data that can be written in one way (the longest common run is the Serre relations of DHSMB §3.5.2, which are formulas); largest share KS08, 40 of 350 locators; contents compared with KS08 (chapters 3–6 against 10.1–10.4): independent.

Research link: the definitions are those in which Brav–Bussi–Dupont–Joyce–Szendrői (2015) state the DT perverse sheaf, Joyce–Song and Kontsevich–Soibelman (2008) their invariants, Davison–Meinhardt (2016) and Davison–Hennecart–Schlegel Mejia (2023) the BPS sheaves, and Joyce (2021) with Bojko–Lim–Moreira (2024) the vertex algebras; rests on the README and the sources read.

## Not verifiable

- The elaboration of a Lean file: there is none at the design stage, and this lane does not elaborate.
- Whether the state-field map built from the Ext complex instead of its dual fails an axiom (second question above).
- That every L-chart of the repaired 2.5 is one of BUS19 §2 rests on my reading of that section and on the argument recorded above; I did not check the proof of BUS19 Theorem 3.1.
- The planned supplier sections are written at the package stage and were reviewed here only as the contracts state them.
- Ownership against open pull requests was checked through the search of their READMEs at the indexed heads, not by reading each folder.

## Source issues

- **Gap** in REI05 at Definition 1.1 and the sentence after it, p. 2: the source says the quotient is smooth and irreducible of dimension nd + (m − 1)d² with no condition on m, n, d; it should require a nonempty stable locus (d = 0, or n ≥ 1 and m ≥ 1 or d ≤ n); affects a stated result.
- **Error** in DHSMB at §6.4.3, p. 30 (recorded last round, still the basis of 8.2): the source says the generators sum over the simple positive roots of A, then over those of K(A); it should be the first sum throughout, or cl should preserve simple positive roots; affects a stated result.

## For the human reviewers

- Scope: the roadmap states definitions from 39 arXiv texts, most published in refereed journals (the README's references), and proves only the pushforward statement of 7.2. Whether a dictionary of this breadth is one roadmap is a human's call.
- Scope: the four headline statements of the overview are computed values of the definitions; at the package stage such statements count as padding in a Lean file, so that file may state little.
- Licence: DHSM, DHSMB (arXiv:2212.07668, arXiv:2303.12592) and JOY21 (arXiv:2111.04694) are cited in their arXiv versions with no journal reference in the README; 8.1, 8.2 and 9.2 rest on them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ce8d946a14baad4cd7922aa299487c5f15f894d9", "job": "REV-DESIGN-DonaldsonThomasTheoryDictionary~11", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
