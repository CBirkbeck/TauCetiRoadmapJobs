<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48322#issuecomment-8146659540 -->
Red team round 2 pass b (claude) of 12da7f1

Verdict: needs_changes

**Source independence:** 11 passages compared with 3 sources (the module texts of Theory.lean, Point.lean, Response.lean, Package.lean, Q.lean and Summand.lean of OAI26lib against 3.4(g), the three-term complex of 3.4(e), 1.1(e), the laws modulo `p` of 3.4(e), 1.1(g) and 2.3(a); Lau14 Section 2.1 against the display paragraph of 3.4(d) and against 3.7(b); the proof of Lau14 Lemma 2.3 against the sentence on `V♯`; OAI26TCD Definition 13.10 against 3.4(i); the Summary against Theory.lean), none shared beyond formulas and standard names; largest share OAI26lib, 22 of 26 locator groups; contents compared with the file list of OAI26lib's folder CrystallineCohomology: independent (the order 1.1, 2.2, 2.3, 3.4 is forced by the needs lines of 2.2, 2.3 and 3.4; three layers stand against 35 files, and 1.5, 3.6, 3.7 have no file). 21 of the 35 files the locators name were opened.

**Research link:** Layer 3 builds the crystal and the class of crystal theories used at the characteristic in OpenAI's 2026 formal proof that the Birch and Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; its display is a window over a frame in the sense of Lau (2014). Rests on the README's Summary, OAI26lib Theory.lean and Lau14 Section 2.1.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of importance: OAI26lib (github.com/openai/math, not refereed; 21 files read at the manifest's commit) carries shells, initial shells, packages and crystal theories. Field: arithmetic algebraic geometry. Lau14 (Algebra Number Theory 8, 2014, venue as the manifest gives it) is background for frames. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) 3.7(b) uses the base change of a display along a strict map of frames, which FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.9 and 0.12 state on main, and cites only Lau for it

   3.7(b) says that the base change of `Δ_X(s, σ)` along the strict map `F_σ → F_σ′` is
   `Δ_X(φ∘s, σ′)` (line 1016). The roadmap never says what the base change of a display over a frame is:
   3.4(d) builds the display, and 3.7 defines morphisms "as for the displays of
   FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11", but for base change the only reference is
   "Lau14, Section 2.1" (line 1019). A paper is not a supplier, so an implementer of 3.7(b) has no
   section to build on, and the tools see no edge to the section that owns the notion.

   The owner exists. On main, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.12 ("Base change of
   displays") states that a strict frame map sends `(M, M₁, Ψ)` to the base-changed pair with the `Ψ′`
   obtained through the base-change isomorphism of tilde modules, functorially, and its §0.9 ("Strict
   base change of tilde modules") states that isomorphism for every strict frame map and normal pair.
   Both cite the same passage of Lau14 that 3.7(b) cites. Neither id occurs anywhere in this README: the
   *Needs:* line of 3.7 (line 1039), the Dependencies of Layer 3 (lines 1065–1066), the Scope bullet on
   frames (lines 1109–1112) and the contract list (lines 1218–1223) give §§0.3, 0.6 and 0.11 only.

   The statement itself is right. In a normal decomposition the base change along a strict map applies
   `φ` to the matrix of `Ψ` (Lau14 line 538–541, with unit `u = 1`), `Ψ` has matrix `P` by 3.4(d), and
   `φ(P_(s,σ)) = P_(φ∘s,σ′)` by 3.4(d)(iv); for `n = 1`, `T = T′`, `φ = id` it reads `P = P`.

   Smallest repair: in 3.7(b) write "the base change of `Δ_X(s, σ)` along it
   (FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.12, read over `F_σ` as §0.11 is)", keeping the
   Lau locator as the source of the matrix formula; then add §§0.9 and 0.12 to the *Needs:* line of 3.7,
   to the Dependencies paragraph for 3.7, to the Scope bullet on frames and to the contract entry for
   that roadmap (one line each: the tilde module of the base-changed pair; a strict frame map carries a
   display to a display, functorially).

**Summary.** One finding (S01, P2): 3.7(b) uses the base change of a display along a strict map of
frames, which a roadmap on main states, and cites only a paper for it. The repair is a citation in
four places. Every finding of round 1 that was applied is repaired at this head, and no repair
introduced an error. The mathematics of all seven sections was recomputed and no stated result, Check
or Example was found false. One small correction and two format notes, none blocking.

Source independence: 11 passages compared with 3 sources (the module texts of Theory.lean, Point.lean, Response.lean, Package.lean, Q.lean and Summand.lean of OAI26lib against 3.4(g), the three-term complex of 3.4(e), 1.1(e), the laws modulo `p` of 3.4(e), 1.1(g) and 2.3(a); Lau14 Section 2.1 against the display paragraph of 3.4(d) and against 3.7(b); the proof of Lau14 Lemma 2.3 against the sentence on `V♯`; OAI26TCD Definition 13.10 against 3.4(i); the Summary against Theory.lean), none shared beyond formulas and standard names; largest share OAI26lib, 22 of 26 locator groups; contents compared with the file list of OAI26lib's folder CrystallineCohomology: independent (the order 1.1, 2.2, 2.3, 3.4 is forced by the needs lines of 2.2, 2.3 and 3.4; three layers stand against 35 files, and 1.5, 3.6, 3.7 have no file). 21 of the 35 files the locators name were opened.

Research link: Layer 3 builds the crystal and the class of crystal theories used at the characteristic in OpenAI's 2026 formal proof that the Birch and Swinnerton-Dyer formula over global function fields follows from finiteness of one primary part of Ш; its display is a window over a frame in the sense of Lau (2014). Rests on the README's Summary, OAI26lib Theory.lean and Lau14 Section 2.1.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of importance: OAI26lib (github.com/openai/math, not refereed; 21 files read at the manifest's commit) carries shells, initial shells, packages and crystal theories. Field: arithmetic algebraic geometry. Lau14 (Algebra Number Theory 8, 2014, venue as the manifest gives it) is background for frames. No cited author matches the pull request's author.

## C01 — The second Check of 2.2(b) needs `T` to be a good test ring, and says only that `p` is regular on `T`

The Check (lines 440–442) says that the kernel of `κ` contains every point `x` trivial modulo `p`
with `p·x = 0` "when `p` is regular on `T`", and argues from "its weak logarithm `v`" by additivity
and uniqueness. Existence and uniqueness of the weak logarithm are given over test rings only
(CrystalsAndSyntomicWindowsPartIII §4.4(f)), and `H_Λ(s)` is defined at every ring, so a reader may
take the Check at a ring that is not weakly complete, where the argument does not run. At a good test
ring it holds: `p·v` is the weak logarithm of `p·x = 0`, hence `0`, and `p` is regular, so `v = 0`
and `κ(x) = vec(0) = 0`. Write "when `T` is a good test ring".

## N01 — At the port, the signed ids of the Dependencies paragraphs belong on the six *Needs:* lines

The *Needs:* lines of 1.1, 2.2, 2.3, 3.4, 3.6 and 3.7 name the four family suppliers without
sections and point to the layer's Dependencies paragraph. Round 1 raised this in both passes and the
repair kept it, for a reason that still holds at this head: the four suppliers are not yet roadmaps
the tools can read. It is listed here once so that the port does not lose it.

## N02 — The comparison sections of AbelianSchemesAndArithmeticModuli stand in the filed needs of §4 and not on the *Needs:* line of 3.4

The filed text (§4, board issue 45404) lists AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and
A4.CR.7.2 on the needs line of §4, marked "comparison only". The README carries all four in 3.4(i)
and in Scope, so the citation is carried; the *Needs:* line and the Dependencies of 3.4 omit them. A
clause "and, for the comparison of (i) only, AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and
A4.CR.7.2" would carry the filed line in its own form.

## The findings of round 1, at this head

| round 1 | status | witness at this head |
|---|---|---|
| pass a F01 and pass b F01 (P1), status of 3.4(h) hedged | repaired | 3.4(h), line 897: "this definition is closed."; Conventions, lines 58–59: "This roadmap reads the collection's proofs as text and does not build them." No "account" remains in the README or the Lean file. The filed status is borne out as text: the assembly file declares both `WeakUniversality.functionBSD` and `Crystal.Theory.functionBSD` (opened this round). |
| pass b C01, Check of 3.4(g) on the direction of (C4) | repaired | lines 884–888: "`c_(x,y)(V)` is defined only when `r_y = r_x`"; recomputed below. |
| pass b C03, the tilde module | repaired | lines 123–125, 769–772, 1152–1157 and the docstring of `Suggested.lean`; `TauCeti.DisplayFrame.Tilde`, `Tilde.lift` and `tildeBasis` opened at the pin; the new sentence recomputed below. |
| pass b C04, Check of 1.1(a) at `p = 1` | repaired | lines 148–150: "for `p ≠ 1` … `(ℤ/p)[x]` … for `p = 1`, `pR = R` and every surjection qualifies"; recomputed at `p = 0, 1, 2, 4`. |
| pass a N01, board vocabulary | repaired | no "filed" and no "are new" in the README; lines 102–113 explain the short ids. |
| pass a N02, dependencies of 2.2 | repaired | lines 600–603 list CrystalsAndSyntomicWindowsPartII §1.1(c) and AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b). |
| pass b N01, Lau's word | repaired | line 764: "as the laws of his windows". |
| pass b N02, the letter `j` | repaired | line 1214: "`j`, `r` with `r∘j = id` (written `i`, `r` there)"; the supplier's 3.5(e) writes `i`. |
| pass a C01 and pass b C02, ids on the *Needs:* lines | not changed, reason holds | N01 above. |
| pass a C02, "is planned to use" | not changed, reason holds | each consumer named is a package on the board; the sentences are true as written. |
| pass a N03, a contract entry for the comparison sections | not changed | N02 above gives the filed form of the same point. |
| pass a N04, a sentence on the absence of a source in 1.5 and 3.6 | not changed, reason holds | both say "Route, written here" and name their inputs. |

No repair introduced an error: each changed sentence was recomputed (rows marked "round 1" in the
table of the adversarial pass).

## Supplier citations

The four family suppliers are earlier in the merge order and were read at
`packages/<Name>/design/README.md` on the board; FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and
AbelianSchemesAndArithmeticModuli on main. The ids are those the Dependencies paragraphs give for
each section.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e), 2.3(g) | yes | yes | (l) and 1.2(a) are stated for every natural `p`; 2.3(e) asks both extensions to be universal for all rings, which a base gives; 2.3(g) gives `(0, v)` for `i(εv)` |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | yes | yes | its paragraph *Dual numbers* |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c), 1.2(b), 1.2(c) | yes | yes | 1.1(a)(i) states `1 − pa` a unit and `p` in the Jacobson radical; a sum is taken modulo every `pⁿ`, as the route of 1.1(f) uses it |
| 2.2 | CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e), 2.3(g) | yes | yes | 2.3(d) takes the class of test rings as a parameter and gives one solution, linear on vectors |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.1(c) | yes | yes | edges |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c), 4.4(d), 4.4(e), 4.4(f), 4.4(g) | yes | yes | arcs and existence for `p` prime; uniqueness over test rings; (g)(ii) and (g)(iii) as (S12) and (S3) use them; 2.2(f) asks `δ∘s = 0`, which Step 4 has |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.2(b), 1.2(c) | yes | yes | universality over `s` for a class: the cocycles are defined on the class only, so the class of test rings is not implied by all rings |
| 2.3 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(e), 2.3(g) | yes | yes | |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §§1.1, 3.3(c) | yes | yes | 1.1 is stated for every natural `p` and `K` dagger-finite, as 2.3(c) quotes it |
| 2.3 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | `k` a domain and a principal ideal ring; `i` over `(id_k, π)`, `r` over `(π, id_k)` |
| 3.4 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e), 2.3(g), 2.3(h), 2.3(i) | yes | yes | 2.3(b): `V∘Fr = p`, `Fr∘V = p`, tangent map of `Fr` zero; 2.3(h): `i(pc x) = E(Frob)x − F̃r(x)`; 2.3(i): `Ṽ` kills vector points |
| 3.4 | CrystalsAndSyntomicWindowsPartII §§1.1(c), 1.1(d), 1.1(e) | yes | yes | |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | |
| 3.4 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11 | yes (main) | yes | 0.3 has the constant `2 − [4]` at `p = 2`; 0.11 states the laws over `D_R`; the display of a `p`-divisible group is 0.13, as the README cites it |
| 3.6 | CrystalsAndSyntomicWindows §1.1(c) (Checks only) | yes | yes | `GW`, `σ(T) = T^p`, `δ = T d/dT`, `δσ = pσδ`, `p` regular |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | yes | yes | `Fr_B∘f = f^(p)∘Fr_A`, `V_B∘f^(p) = f∘V_A` |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.11 | yes (main) | for morphisms, yes; for base change, no | S01: base change is §§0.9 and 0.12 there |

## The adversarial pass

`Suggested.lean` declares nothing (an empty namespace after its docstring), so there is no Lean
declaration to tabulate and no elaborated signature to compare; the rows are the README's targets.
Blocks are (Lie, vector); `D = diag(p, 1)`, `E = diag(1, p)`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a) clause and its Check (round 1) | `p = 0, 1, 2, 4`; `ℤ → ℤ/p²`; `ℤ[x] → ℤ`; `π = id` | `ker π ⊆ pR` iff every map killing `p` factors (test on `R/pR`); `p = 0`: `(x) ⊄ 0`; `p = 1`: `pR = R`; `p = 4`: `x ≠ 0` in `(ℤ/4)[x]` | holds | none |
| 1.1(b) bijection | `p = 0` in `T`, `ρ = id` | every `j` killing `p` factors uniquely through `ρ`; `e₀∘c = id`, `m_a∘c = c` | holds | none |
| 1.1(c) Checks | `H = M`, `vec = id`; `ρ = id` with `p = 0` | (S8) forces `q = 0` against `q` onto; `ker H(ρ) = vec(p·M(T))`, which is `0` while `vec(M(T)) ≠ 0` | hold | none |
| 1.1(d)(iii)–(v) | `p = 0`; `p` regular | `(0, u) = εw` gives `w₁ = 0`, `u = εw₂`; `pv = pw`; `u = p(a + εb)`, `vec(pa) = 0` | hold | none |
| 1.1(e) Checks | zero shell at `n = 0`; `f = p·id`; nonzero (Lie, vector) block | zero maps satisfy (R1)–(R4) and are the only ones; `L = p·1 ≡ 0`; `q f̃(i(εw)) = f(q(i(εw))) = 0` | hold | none |
| 1.1(f)(i), (ii) | `ℤ → 𝔽_p`, `1 + p`; `e = [[1,0],[c,0]]`, `a = (1, c̄)ᵀ`, `b = (1, 0)` | `1 + p` not a unit of `ℤ`; `i₀ = e·a₀ = (1, c)ᵀ`, `d = 1`, `j₀ = (1, 0)`, `i₀j₀ = e`, `j₀i₀ = 1`; in general `ug = g − g + g = g`, `ue = e − e + g = g` | hold | none |
| 1.1(g) and Checks | `p = 0` in `T`; matrix `E` for `D` | `ins(u, v₂) = vec(pu, v₂)`; `ins(1, 0) = vec(p, 0) = 0`; `vec(1, 0)` has first block `1` modulo `p` | hold | none |
| 1.5(a)–(c) and Check | `H′ = H`; `vec′ = vec∘A`, `A = s(1 + pN₀)` | `u = id`, `U = 1`; (S2), (S5), (S7), (S9)–(S13) for `H′`; `id(vec v) = vec′(A⁻¹v)`, so `U_s = A⁻¹`; `j(U_s) = 1` | hold | none |
| 2.2(b) (S3), (S5), Checks | `vec(w) = 0`; `p = 0`; pushout over `ℤ_p`, `n ≥ 1`; `p·x = 0` | `x = i(−u)`, `p ∣ u`, logarithm `(0, −u)`, `w = 0`; `Rel = {(i(u), −(0, u))}`; `κ°(y) = vec°(w)` forces `q(y) = 0`; `p·v = 0` gives `v = 0` at a good test ring | hold; one hypothesis unstated | C01 |
| 2.2(d) Steps 2–5 | arc `(S, i₁, left, right, δ, ℓ)` | `w(x) + εδ(w x) = w(x) + w(τ(pu′)) = w(x)`; `right(w y) − left(w y) = p·ℓ(δ(w y)) = 0`; `p·w(x) = 0` | holds | none |
| 2.3(a), (b), (c) | `ι = r = id`; rank `0`; `j`, `r` inverse | `e = 1`; `tr(e) = tr(JI) = 2n_X`; `(B, π)` is the fibre of `X_Λ` at `π`; `H_m = 0` at every ring | hold | none |
| 3.4(b) and Check | block shapes; `n = 1`, `Tan V = b = 1`, `a = M = 0` | `VΦ ≡ 0`; `ΦV ≡ [[0,0],[b·Tan V + M·a, 0]] = [[0,0],[1,0]]` | holds | none |
| 3.4(c)(ii)–(v) | `L(1_(u,u′)) = 1 + εΛ₁`; `δ′(φa) = a₀φ(δa)` | `p∇(av) = Λ₁av + pδ(a)v + paδ(v)`; `(1 + εpδ′)∘φ = m_(a₀)∘φ[ε]∘(1 + εpδ)`; `ρ[ε]∘(1 + εδ)∘s = c∘s_ρ∘π` when `δ′` kills `s_ρ(K)` | hold | none |
| 3.4(d)(i)–(xii) | general; `σ₁(a + bε) = σ(a)` | `pΦu = ΦV·Dv = pDv`; `ΦVv = DEv = ΦPEv`; `Φ·d(ins v) = Φ(Dv − P(σ∘v))`; `Φ∇(dq) = Φθ(q) − ΦV(σ∘θ q)`; `p·d(q) = ε·pv`; `σ₁(x) − x^p = p(t − a^(p−1)bε)` | hold | none |
| 3.4(d) display and tilde sentence (round 1) | `n = 1`, `p = 3`, `P = [[0,1],[1,0]]`, `σ = id` | `F(Dx) = p·F₁(Dx)`; `F₁(pa·x) = σ(a)F(x)`; `[e_vec]₁ ↦ Pe_vec`, `[e_Lie] ↦ PEe_Lie = Pe_Lie`; `F₁(3, 1) = (1, 1)` against `P(3, 1) = (1, 3)`; `Φ(F₁(Dx)) = σ∘(Dx)`; the relation of `Tilde.lift` is `g₁(a·y) = φ₁(a)·g(y)` for `a ∈ I` | holds | none |
| 3.4(e) complex and (f) | composite at `x`; `(d, θ)(ins x)`; law by law | `−∇(P(σ∘x)) + V(σ∘∇(Dx)) = 0`; `(Dx − P(σ∘x), ∇(Dx))`; eight laws to (d)(ii), (vii), (x), (x), (v), (ix), (xi), (xii) | holds | none |
| 3.4(g) Check on (C4) (round 1) | `r_y ≠ r_x`; `ℤ_p`, `𝔽_p`, `σ = id` | `V ∈ Hom((A, r_y), (A, r_x))`; `c_(x,y)` takes `Hom((A, r_x), (A, r_y))`, so needs `r_x = r_y`; at `σ = id`, `y = x` | holds | none |
| 3.4(h) | (C4) for `C_m = c_(H_m)` | `c_(y,x)(V) = L(Ver_s) = V = PE` by (b)(v), (d)(iii) | holds | none |
| 3.6(a)–(e) and Checks | `U = u·1`, `u = 1 + pT` on `GW`; swapped `Φ″` | `G′U = UG − δ(U)`; `D(1 + END) = (1 + pN)D`; `Φ′UPW = D`; `WE = Eσ(U)⁻¹`; `V′Φ″ = p(u/σ(u))²`, and `2T + pT² ≠ 2T^p + pT^(2p)`; `R[1/p]` not weakly complete | hold | none |
| 3.7(a), (b) | `n = 1`, `C = [[a,b],[c,d]]`; `g = Fr`; `φ = id` | `D⁻¹CD = [[a, b/p],[pc, d]]`; `Φ_YP_Yσ(D⁻¹CD) = σ(C)D = Φ_YCP_X`; `Φ_(σ∘s)Φ_s = σ(Φ_s)Φ_s`; `φ(P) = P′` | holds; base change uncited | S01 |
| Layer 3 Examples | `ℤ_p`, `σ = id`; `n = 0`; a field of characteristic `p` | `F = V`; `Q(s) = 0` by (L1), (D3), (D4) at good test rings; `p = 0` is not regular in a nonzero ring | hold | none |

## Dependency and section checks

Dependency check: `depcheck: 155 roadmaps, 1004 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line
for this roadmap. Section check: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED, HELD, NO-NEEDS or
UNSECTIONED line.

## Verified sound

- Declarations read: 0 (the file declares none). Its docstring names the four headlines of the
  Summary with the carriers each lacks. None is statable: the pinned libraries have no shells, no
  homomorphisms of fibres, no universal vector extension in cocycle form, and no display structure
  (the pinned Tau Ceti has the frame, normal pairs and the tilde module only; searched by object).
  The matrix lemmas of 1.1(f) are statable and rightly not stated as headlines. No padding, no
  `set_option`, no sorry'd data.
- Targets read: all 7 sections with every clause, 50 Check bullets and 9 Examples; 21 rows recomputed
  above. No Check is false or vacuous; one states too little (C01).
- Library names opened at the pins, 16: Mathlib `RingHom.map_det`, `Ring.mem_jacobson_iff`,
  `Ideal.isUnit_of_sub_one_mem_jacobson`, `Matrix.isUnit_iff_isUnit_det`,
  `Matrix.mulVec_surjective_iff_isUnit`; Tau Ceti `TauCeti.DeltaRing.IsFrobeniusLift`,
  `TauCeti.DisplayFrame.ofFrobeniusLift` (hypotheses `p` regular and in the Jacobson radical),
  `isPFrame_ofFrobeniusLift`, `Hom.ofFrobeniusLift`, `TauCeti.NormalPair`,
  `Submodule.NormalDecomposition`, `TauCeti.DisplayFrame.Tilde`, `Tilde.lift`, `Tilde.mk_coe`,
  `tildeBasis`, `Tilde.toMatrix_map`.
- Locators verified: Lau14 Section 2.1 (frames, windows, normal representations, base change; Lau14
  lines 508–541) and Lemma 2.3 with `V♯` in its proof (Lau14 lines 558–563); OAI26TCD Section 13.3.1
  and Definition 13.10 on printed page 68, (13.2) and (13.4) on page 69 (OAI26TCD lines 3399–3445);
  OAI26lib: all 223 declaration names that the locators of 18 files give were found in those files
  (Arrow, Response, Tangent, MatrixLift, Q, LiftQuot, LiftArc, LiftInitial, Summand, SummandInitial,
  Model, ModelInitial, FAction, Theta, Point, Package, TheoryProof, Assembly/BirchSwinnertonDyer),
  and the definitions of `Model`, `QCData`, `LocalLaw`, `RedLaw`, `MapLaw`, `ModLaw`, `Package`,
  `Response`, `Initial`, `Q`, `Summand`, `Comparison` and `Theory` were read against 2.3(c), 3.4(e),
  1.1(e), 1.1(g), 2.3(a) and 3.4(g): same fields, same hypotheses, same direction of `V` in (C4).
- Sibling citations checked: 18 rows above, and the comparison sections
  AbelianSchemesAndArithmeticModuli §§A4.2, A4.6 (with its Check on `ℤ/4`), A4.7, A4.CR.7.2 and
  FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.9, 0.12, 0.13 on main.
- Ownership: no roadmap on main or open pull request states shells, initial shells, crystal theories
  or a display over the frame of a Frobenius lift (searched by object). The package adds nothing to
  a supplier and the pull request changes nothing outside the package's folder.
- Policy: no `lemma`, no pull-request number, no machine path, no source line number in the README,
  the Lean file or the manifest; every section has a needs line.
- Filed text: 4 sections compared; departures: none. The status of §4(h) is as filed. The filed "§0.11 there" for the display of a `p`-divisible group is cited at §0.13, where main states it, a plain slip followed correctly; the filed `P_s` is written `pr_s`; 1.5, 3.6, 3.7, the reading through Lau14 and the tilde module are additions, each recomputed above.

## Not verifiable

- The 14 files of OAI26lib that the locators name and this pass did not open (ArrowJet, LinearBasics,
  LiftShell, LiftProblem, LiftSolution, LiftLinear, SummandPoints, SummandShell, Faint, HasLog, Arc,
  Scalar, Coord, WeakCompletion/WeakUniversality): their declaration names and the T2 routes that
  rest on them were not compared with the text.
- Nothing of the formal library was built; the filed text says the same of itself.
- That the published version of Lau14 numbers Lemma 2.3 as arXiv v4 does: the published text was not
  opened. The roadmap on main cites lemmas of the same paper by these numbers with printed pages.
- CrystalsAndSyntomicWindows §1.2(i), used for (S4) in 2.2(b), rests in that roadmap's present text
  on a statement another roadmap plans; that is the supplier's to settle.

## Source issues

- none

## For the human reviewers

- Licence: OAI26lib is machine-written and under Apache-2.0 by the manifest's note (`sources.toml`, `version_note`); the filed text says the copyright placeholder of that licence file is not filled in.
- Not tested: OAI26lib has the largest share of the locators (22 of 26 groups); 21 of its 35 named files were read, so wording and routes were not compared for the other 14.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "12da7f1c368fc28b098d785f60393d6af75b97b9", "job": "RT-CrystalsAndSyntomicWindowsPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
