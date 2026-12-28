# Review of CrystalsAndSyntomicWindowsPartIV (pull request #9807 at 50f0c0d)
**Verdict:** accepted

**Summary.** Accepted: I found no mathematical error and nothing else that must change. Every Check, worked example and written route I recomputed holds, the sampled locators into the formal library, Lau's paper and the manuscript are right, the cited supplier sections exist and state what is used, and `Suggested.lean` elaborates. Both small corrections of the previous review are repaired; its one finding, on the *Needs:* lines, is deferred to the pull requests that add the three absent suppliers and is not raised again. There are no small corrections and no format notes, and nothing is left for a human to decide beyond the final approval.

## Deferred findings

- D01 — stands

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 — repaired. The description now says that CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII "are not yet in the repository (neither on main nor in an open pull request)" and that this pull request merges after them and after CrystalsAndSyntomicWindowsPartIII.
- C02 — repaired. The route of 1.1(f)(i) (line 285) now opens "`ρ` is onto with kernel in the Jacobson radical, so it is a local homomorphism (Mathlib `RingHom.isLocalHom_iff_ker_le_jacobson`)" and applies Tau Ceti `Matrix.isUnit_map_iff`; both are on the *Needs:* line of 1.1 and in the contracts, and the determinant route is kept as the alternative.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a) factorisation ⇔ `ker π ⊆ pR` | `ℤ→ℤ/p²`; `ℤ[x]→ℤ`; `p=1`; `p=0` | `p²ℤ⊆pℤ`; `(x)⊄pℤ[x]`; `pR=R`; for `p=0` the identity of `ℤ[x]` kills `0`, not `x` | both directions hold | none |
| 1.1(c) (S5) is an inclusion | `T=𝔽_p`, `n=1`, `ρ=id` | `ker H(id)=0`; `vec(M(T))≅𝔽_p²`; kernel `= vec(pM(T)) = 0` | Check true | none |
| 1.1(e) shape modulo `p` | `f=p·id` | `L(p·id)=p·1`; first block `Tan(p·id)=0`; column `(0,w)↦(0,L_f w)` | consistent | none |
| 1.1(f) weakly complete ⇒ `1−pa` unit | sum `b` of `(aⁿ)` | `(1−pa)·Σ_{k<n}(pa)^k = 1−(pa)ⁿ ≡ 1` mod `pⁿ` | holds; `ℤ→𝔽_p`, `1+p` not a unit without it | none |
| 1.1(f)(i) new route | `ρ` onto, kernel in Jacobson radical | `IsLocalHom ρ`; `IsUnit (A.map ρ) ↔ IsUnit A`; `ρ(A)=1` a unit | both declarations at the pins say this | none |
| 1.1(f)(ii) Check | `e=[[1,0],[c,0]]`, `a₀=(1,c+p)ᵀ`, `b₀=(1,0)` over `ℤ_p` | `a₀b₀=[[1,0],[c+p,0]]≠e`; `i₀=e·a₀=(1,c)ᵀ`, `d=1`, `j₀=(1,0)`: `i₀j₀=e`, `j₀i₀=1` | true | none |
| 1.1(g) `D` against `E` | `v=(1,0)` | `vec(Dv)=vec(p,0)`, reduces to `sp(i(0))`; `vec(Ev)=vec(1,0)`, Lie block `1≠0` | `D` right, `E` excluded | none |
| 1.5 rescaled shell, `U_s≠1` | `vec′=vec∘s(1+pN₀)` | (S12): `jet′(pv)=vec(ε·p·s(1+pN₀)v)=vec′(ε·pv)`; (R2): `vec v=vec′(s(1+pN₀)⁻¹v)` | initial, `u=id`, `U_s=s(1+pN₀)⁻¹` | none |
| 1.5(c) | `f∘1_s=1_t∘f` | two responses of `H̄′` to `f` from `H`: `f′_*∘u_s`, `ū_t∘f_*`; matrices `L′(f)U_s`, `Ū_tL(f)` | equal by uniqueness | none |
| 2.2(b) without points trivial mod `p` | `T=ℤ_p`, `n≥1`, pushout `H°` | `κ°(y)↦0` under `ρ`; `κ°(y)=vec°(w)` iff `y=i(u)`, then `q(y)=0≠a` | (S5) fails; Check true | none |
| 2.2(d) Step 5 (headline) | arc `(S,i₁,left,right,δ,ℓ)` | `δw(y)=0` ⇒ `right∘w(y)−left∘w(y)=p·ℓ(0)=0`; `left`: `w(0)=0`; `right`: `p·w(x)` | `w(x)=0`, `p` regular; matches the library's `vanishes` | none |
| 2.3(a) trace Check | `JI=1`, `IJ=e` | `tr e=tr(IJ)=tr(JI)=2n_X` | true | none |
| 2.3(b) (S5) | fixed `x` with `H(ρ)x=0` | `x=vec v=pr_s(vec v)=vec(s(IJ)v)=vec_X(s(J)v)` | true | none |
| 2.3(c) rank 0 (headline) | `A=Spec k`, `B=Spec R`, `j=r=id` | `E=0`, `M=0`, `H_Λ=0` at every ring, so `H_m=0` | true; model fields match the library's `Model` | none |
| 3.4(b) shapes modulo `p` | `n=1`, `Tan V=b=1`, `a=M=0` | `VΦ≡0`; `ΦV≡[[0,0],[b·Tan V+M·a,0]]=[[0,0],[1,0]]` | shapes alone do not give `ΦV≡0`; Check true | none |
| 3.4(c)(iv) | `m_p∘(1+εδ)=1+εpδ`, `m_p∘c=c` | `H(m_p)jet(v)=jet(pv)=diff_(pδ)(q)=jet(pθ(q))` | `v=θ(q)` | none |
| 3.4(d)(i)–(iii) (headline) | general `v` | `ρ(V·Dv)=0` ⇒ `V·Dv=pu`, `pΦu=pDv`; `ΦVv=pv=DEv=ΦPEv` | `ΦP=D`, `V=PE` | none |
| 3.4(d) display laws (headline) | general `x`, `a` | `F(Dx)=PED(σx)=p·F₁(Dx)`; `F₁(pa·x)=PE(σ(a)σx)=σ(a)F(x)`; `F(x₁,0)+F₁(0,x₂)=P(σx)` | Lau14 §2.1 window laws | none |
| 3.4(d) `V♯`, `F♯` | Lau14 Lemma 2.3 | `V♯·P·σ(x)=D·σ(x)` ⇒ `V♯=DP⁻¹=Φ`; `F♯=V`; `V♯F♯=ΦV=p=θ` | true | none |
| 3.4(d)(x) (headline) | `φ=σ`, `a₀=p` | `Φ∇(dq)=Φθ(q)−p·σθ(q)=Φθ(q)−ΦVσθ(q)` | `∇(dq)=θ(q)−V(σθ(q))` | none |
| 3.4(d)(xii) | `σ₁(a+bε)=σ(a)` | `σ₁(a+bε)−(a+bε)^p=p(t−a^(p−1)bε)`; `vec(p·d(q))=p·q=vec(ε·pv)` | not vacuous; `d(q)=εv` | none |
| 3.4(d) Check `p=2` | `D_(ℤ₂)` against `F_σ` | `θ(F_σ)=2`; `θ(D)=2−[4]`, ghosts `2−4,2−16,2−256=−2,−14,−254` | true; agrees with the supplier's Check | none |
| 3.4(e) three-term complex | (L4)–(L7) | `∇(Dx−Pσx)−∇(Dx)+PEσ∇(Dx)=−∇(Pσx)+Vσ∇(Dx)=0` | composite `0` | none |
| 3.4(g),(h) (C4) (headline) | library `map_versch`; `T=ℤ_p`, `σ=id` | library: `map y x (versch) = V x.s σ` with `σ∘s_x=s_y`, `Frob∘r_x=r_y`; `σ=id`: `y=x` | direction as stated | none |
| 3.6(a) `G′` | `U=u·1` | `δ(U)v+Uδv+G′Uv=Uδv+UGv` ⇒ `G′=G−u⁻¹δ(u)`; `u=1+pT`: `pT/(1+pT)` | true | none |
| 3.6(b) swapped formula | `U=(1+pT)·1` on `GW` | `V′Φ′=UVσ(U)⁻¹σ(U)ΦU⁻¹=p`; swapped: `p((1+pT)/(1+pT^p))²≠p` | Check true | none |
| 3.6(c),(d) | `σ(U)⁻¹=1+pN`, `U=1+pN′` | `D(1+END)=(1+pN)D`; `Φ′UPW=σ(U)DW=D`; `WE=E(1+pN)`; `D⁻¹UD=1+EN′D` | true | none |
| 3.6 outside test rings | rank 0, `R[1/p]` | `1−p·(1/p)=0` not a unit, `R[1/p]≠0`; orders `1` and `2` | Check true | none |
| 3.7(a) | `n=1`, `C=[[a,b],[c,d]]` | `D⁻¹CD=[[a,b/p],[pc,d]]`, `p∣b`; `Φ_YP_Yσ(D⁻¹CD)=σ(C)D=Φ_YCP_X` | integral; `F`, `F₁` compatible | none |
| 3.7(b) | strict `φ`, `u=1` | Lau14 §2.1: `Ψ′(s′⊗l)=σ′(s′)⊗Ψ(l)`, matrix `φ(P)` | true | none |
| Layer 3 example | `n=1`, `p=3`, `P=[[0,1],[1,0]]` | `Φ=DP⁻¹=[[0,3],[1,0]]=V=PE`, `VΦ=3`; `F₁(3,1)=(1,1)`, `P(3,1)=(1,3)` | consistent | none |
| Conventions witness | `n=1`, `p=3`, `v=(1,1)` | `Dv=(3,1)`, `Ev=(1,3)`, `DE=3`; mod 3 `Dv=(0,1)` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e), 2.3(g) | board design only | yes | named without ids on the *Needs:* line (D01) |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | board package only | yes | paragraph *Dual numbers* |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c), 1.2(b), 1.2(c) | board design only | yes | 1.1(a)(i) there states `1 − pa` a unit |
| 2.2 | CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e), 2.3(g) | board design only | yes | |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.1(c) | board package only | yes | edge map |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c), 4.4(d), 4.4(e), 4.4(f), 4.4(g) | open head a0af173 | yes | existence of arcs and of weak logarithms asks `p` prime, as used |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.2(b), 1.2(c) | board design only | yes | |
| 2.3 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(e), 2.3(g) | board design only | yes | |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §§1.1, 3.3(c) | open head a0af173 | yes | the class for every natural `p`; coordinates of `U` and `U_B` |
| 2.3 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | board design only | yes | model fields as in 2.3(c) |
| 3.4 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e), 2.3(g), 2.3(h), 2.3(i) | board design only | yes | |
| 3.4 | CrystalsAndSyntomicWindowsPartII §§1.1(c), 1.1(d), 1.1(e) | board package only | yes | |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | open head a0af173 | yes | |
| 3.4 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | board design only | yes | |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.8, 0.11 | main | yes | §0.11 is over `D_R`; read over `F_σ`, as the text says |
| 3.4 | AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7, A4.CR.7.2 | main | yes | comparison of (i) only |
| 3.6 | CrystalsAndSyntomicWindows §1.1(c) | board design only | yes | `GW`, Checks only |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | board design only | yes | naturality of `Fr`, `V` |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.9, 0.11, 0.12 | main | yes | |

- Locators: 18 OAI26lib files read at commit 25d68c0 against 1.1(a)–(c), (e), (f), (g), 2.2(a), (b), (d), 2.3(a), (c), 3.4(a), (b), (d), (e), (g), (h) (Arrow, Shell, Response, MatrixLift, Q, LiftQuot, LiftArc, Summand, Model, ModelInitial, WeakUniversality, FAction, Display, Point, Package, Theory, TheoryProof, Assembly/BirchSwinnertonDyer); every structure field and lemma compared agrees. Lau14 §2.1 and Lemma 2.3 (Lau14 lines 508–572, 634). OAI26TCD §13.3.1, Definition 13.10 on printed p. 68, (13.2) and (13.4) on printed p. 69 (OAI26TCD lines 3399–3445). 1.5 and 3.6 carry no locator; their routes were recomputed.
- Library, opened at the pins: Mathlib `RingHom.isLocalHom_iff_ker_le_jacobson`, `Ring.mem_jacobson_iff`, `Ideal.isUnit_of_sub_one_mem_jacobson` (RingTheory/Jacobson/Ideal.lean), `RingHom.map_det`, `Matrix.isUnit_iff_isUnit_det`, `Matrix.mulVec_surjective_iff_isUnit`; Tau Ceti `Matrix.isUnit_map_iff`, `Matrix.isUnit_det_one_add_smul`, `TauCeti.DeltaRing.IsFrobeniusLift`, `TauCeti.DisplayFrame.ofFrobeniusLift`, `isPFrame_ofFrobeniusLift`, `Hom.ofFrobeniusLift`, `TauCeti.NormalPair`, `Submodule.NormalDecomposition`, `TauCeti.DisplayFrame.Tilde`, `tildeBasis`. Neither library has a display over a frame, a universal vector extension or a shell, so "not statable" holds for all four headlines.
- Cross-roadmap citations: 19 rows above (6 on main, 3 at the open head of CrystalsAndSyntomicWindowsPartIII, 10 in board texts). CrystalsAndSyntomicWindowsPartVI at its open head cites §§2.3(c), 3.4(d) and 3.4(e) of this roadmap, as the Downstream consumers say.
- Automatic checks: all passed at this head, and on my rerun. `lake env lean` on `Suggested.lean` prints nothing; the file has no declaration, so there is no `#check` comparison and no one-tactic probe to make. The diff outside the folder is empty. `metadata.toml` has `math.AG` and `core = true`, as it should.
- Filed text: 4 sections compared (board issue 45404, §§1–4 with Owned elsewhere, Notation and Why it matters); departures: none. Short-form citations follow the board's ids. 1.5, 3.6, 3.7, the reading of the display through Lau14 and Tau Ceti's tilde module, and the local-homomorphism route of 1.1(f)(i) are additions, reviewed above.
- Headlines: the lifted case 2.2(d), models 2.3(c), the crystal 3.4(b)–(d), crystal theories 3.4(g), (h). None is statable at the pins; the module docstring names each with its missing carriers, and nothing stands in their place.
- Downstream use: the crystal theory of 3.4(h), 8 clauses: weak universality → CrystalsAndSyntomicWindowsPartIII §1.1; model → 2.3(c), AbelianDualityAndLiftingPartII §3.5(e); `H_m` → 2.3(c) via 2.2(d), 2.3(b); package → 3.4(f); good test ring and reduction → CrystalsAndSyntomicWindowsPartIII conventions, AbelianDualityAndLiftingPartII §1.1(b); comparison → 3.4(a); (C1)–(C3) → 3.4(a); (C4) → 3.4(b)(v), (d)(iii). In Lean: not statable.
- Downstream use: the crystal of 3.4(b)–(d), 8 clauses: initial shell → 1.1(e); good test ring → CrystalsAndSyntomicWindowsPartIII conventions; Frobenius lift → `TauCeti.DeltaRing.IsFrobeniusLift`; `Φ`, `V` → 3.4(b); `VΦ=ΦV=p` → 3.4(b)(i); `P`, invertible, `V=PE` → 3.4(d)(i)–(iii); frame → `TauCeti.DisplayFrame.ofFrobeniusLift`; display laws → FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.6, 0.8, 0.11 and Lau14 §2.1. In Lean: not statable.

```text
depcheck: 161 roadmaps, 1075 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartIII (#9802 at bf267df)
sections: 0 finding(s) against 3114d0804d68 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read CrystalsAndSyntomicWindowsPartIII, AbelianDualityOnToriPartII, AbelianDualityAndLifting and AbelianDualityOnTori, the open list; the lists for main and for results are empty. Nothing is shared: CrystalsAndSyntomicWindowsPartIII owns weak universality, tiny points, coordinates and the weak logarithm, which are cited here; the other three cite the family and own duality and lifting. Searches by object (initial shells, crystal theories, display matrices) find only this roadmap and its consumer CrystalsAndSyntomicWindowsPartVI.

Source independence: 12 passages compared with 3 sources (8 OAI26lib module and declaration docstrings, Lau14 §2.1 and Lemma 2.3, OAI26TCD §13.3.1); nothing is shared beyond forced formulas. Largest share: OAI26lib, 22 of 26 locator groups. Contents compared with its CrystallineCohomology file organisation: independent. Seven sections bundle some thirty files, the order is forced (2.2 needs 1.1, 2.3 needs 2.2, 3.4(h) needs 2.3), and 1.5, 3.6 and 3.7 have no counterpart.

Research link: 3.4(g),(h) is the crystal of a model in OpenAI's 2026 formal function-field BSD assembly (OAI26lib, Assembly/BirchSwinnertonDyer.lean: `Crystal.Theory.functionBSD` from `WeakUniversality.functionBSD`); the display language is Lau (2014), §2.1. Rests on the README and on the source files read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and fit: OAI26lib's FunctionFieldBSD/CrystallineCohomology files (read at commit 25d68c0) carry all four headlines. Field: arithmetic algebraic geometry. Lau14 (Algebra Number Theory 8, 2014, as the manifest's DOI gives it) carries only frames. No cited author matches the pull request's author.

## Not verifiable

- CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII are in the repository neither on main nor in an open pull request; I read their cited clauses in the texts on the board, so their final numbering may differ.
- The consumers CrystalsAndSyntomicWindowsPartV, CrystalsAndSyntomicWindowsPartVII, FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV were not opened this round; only CrystalsAndSyntomicWindowsPartVI was read at its open head.
- The published version of Lau14 was not opened; I read arXiv v4, and the correspondence of Section 2.1 to Section 2A rests on the manifest's version note and on Tau Ceti's citation of §2A, p. 2214.
- The licence file of the OpenAI repository (lean/LICENSE) was not opened.

## Source issues

- none

## For the human reviewers

- none
