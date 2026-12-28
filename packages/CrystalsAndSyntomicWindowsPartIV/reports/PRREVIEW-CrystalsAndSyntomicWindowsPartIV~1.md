# Review of CrystalsAndSyntomicWindowsPartIV (pull request #9807 at c26df87)
**Verdict:** needs changes

**Summary.** I found no mathematical error. Every Check, worked example and route I recomputed holds, the sampled OAI26lib, Lau14 and manuscript locators are right, and `Suggested.lean` elaborates. The one finding is about the *Needs:* lines: they leave out every section used from three suppliers that are not yet in the repository, and the section check passes only because of that omission (R01). R01 re-raises a deferral from the red-team rounds, which said the change belonged to the port; this pull request is the port. There are two small corrections and no format notes: a sentence of the description that is false about which named roadmaps are prerequisites, and a pair of library declarations that make 1.1(f)(i) immediate. Nothing else is left for a human to decide.

## R01 (P2) — The *Needs:* lines of 1.1, 2.2, 2.3, 3.4, 3.6 and 3.7 leave out every section they use from CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII, so those supplier edges are hidden from the tools, and the passing section check depends on that omission

The project schedules work from the *Needs:* lines and checks their citations mechanically. A scheduler reading the *Needs:* line of 1.1 (lines 342–345) sees Mathlib, Tau Ceti and "the sections … that the Dependencies of this layer list for this section". It does not see that 1.1 rests on CrystalsAndSyntomicWindows §2.3 and AbelianDualityAndLiftingPartII §§1.1–1.2. The same holds at lines 514–517, 589–591, 946–954, 1009–1010 and 1053–1055. The Conventions call for this (lines 107–109): the *Needs:* lines "name the other three of these roadmaps without ids".

These three roadmaps are not on main and are not in any open roadmap pull request. They exist only as packages on the board, and their accepted designs contain every clause the Dependencies paragraphs cite (I opened each one). I ran the section check on a copy of the README whose 1.1 *Needs:* line carries the ids that the Layer 1 Dependencies paragraph already lists (lines 390–392). It reports six blocking lines, each saying "no roadmap has that name": CrystalsAndSyntomicWindows §§1.1, 1.2 and 2.3, CrystalsAndSyntomicWindowsPartII §1.2, and AbelianDualityAndLiftingPartII §§1.1 and 1.2. On the text as it stands it reports none. As written, the roadmap would merge citing three roadmaps the repository does not contain, and no check would notice.

The repair: on each *Needs:* line, replace the deferral with the signed ids that its layer's Dependencies paragraph gives for that section. For 1.1 that is "CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e) and 2.3(g); CrystalsAndSyntomicWindowsPartII §1.2; AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c), 1.2(b) and 1.2(c)". Then delete the sentence of the Conventions that calls for the omission. The section check will then hold the pull request until those three roadmaps reach the repository, which is the real state of the dependency.

Re-raised: N01

The last repair declined this as not actionable in the package. Its reason was that the signed ids are refused while the suppliers are not readable roadmaps, and that "the change belongs to the port". This pull request is the port, and the six lines are unchanged. The refusal is also not an obstacle to work around: it correctly reports that the cited roadmaps are absent. Leaving out the ids hides the dependency; it does not resolve it.

## C01 — The description says every named roadmap not on main is a consumer, but three of the suppliers are neither on main nor in an open pull request

A reader of the description would conclude that every supplier is already on main. The sentence is "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." But CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII are prerequisites: they have supplier contracts at lines 1180–1235 of the README, and none of them is on main. The Dependencies paragraph of the description also announces a list that it never gives. It would be right as: "CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII, which the README cites as suppliers, are not yet in the repository (neither on main nor in an open pull request); this pull request merges after them and after CrystalsAndSyntomicWindowsPartIII."

## C02 — 1.1(f)(i) follows at once from two pinned declarations that its route does not name

The statement (line 280) is that a square matrix `A` over `T` with `ρ(A) = 1` is invertible, where `ρ` is onto with kernel in the Jacobson radical. Mathlib's `RingHom.isLocalHom_iff_ker_le_jacobson` (Mathlib/RingTheory/Jacobson/Ideal.lean) makes such a `ρ` a local homomorphism. Tau Ceti's `Matrix.isUnit_map_iff` (LinearAlgebra/Matrix/Nonsingular/Inverse.lean) says that applying a local homomorphism entrywise reflects invertibility of square matrices. Since `ρ(A) = 1` is a unit, `A` is one. So (i) asks an implementer for nothing beyond these two declarations. The route of (i) and the Mathlib and Tau Ceti contracts would cite them, with (i) kept as the step that (ii) uses; the determinant route can stay as an alternative.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(a) factorisation ⇔ `ker π ⊆ pR` | `ℤ→ℤ/p²`; `ℤ[x]→ℤ`, `x↦0`, `p=2`; `p=1`; `p=0` | `p²ℤ⊆pℤ`; `(x)⊄2ℤ[x]`; `pR=R`, all qualify; `p=0`: `π` injective | holds both directions | none |
| 1.1(c) Check on (S5) | `T=𝔽_p`, `n=1`, `ρ=id` | `ker H(id)=0`; `vec(pM(T))=0`, while `vec(M(T))≅𝔽_p²` | kernel is `vec(pM(T))`; Check true | none |
| 1.1(e) shape modulo `p` | `f=p·id`, `n=1` | `j(L(p·id))=p·1≡0`; `Tan(p·id)=0`, `L_(p·id)=0` | consistent | none |
| 1.1(f)(i) kernel hypothesis | `ℤ→𝔽_p`, `A=(1+p)` | `ρ(A)=1`; `1+p∉ℤˣ` (`J(ℤ)=0`); a unit in `ℤ_p` | hypothesis needed | C02 (citation) |
| 1.1(f)(ii) Check | `e=[[1,0],[c,0]]`, `a=(1,c̄)ᵀ`, `b=(1,0)` over `ℤ_p→𝔽_p` | `e²=e`; `a₀b₀=[[1,0],[c+p,0]]≠e`; `i₀=(1,c)ᵀ`, `j₀=(1,0)`: `i₀j₀=e`, `j₀i₀=1` | true | none |
| 1.1(g) `D` against `E` | `v=(1,0)` over `T/pT` | `vec(D v)=vec(p,0)∈Q`; `vec(E v)=vec(1,0)`, first block `1≠0` | `D` correct, `E` excluded | none |
| 1.5 `U_s≠1` | rescaled shell `N₀`, `p` regular | `u_s=id`, `U_s=s(1+pN₀)⁻¹`; (S12): `jet′(pv)=vec(ε·p·s(1+pN₀)v)=vec′(ε·pv)` | initial; `U≠1` iff `p·s(N₀)≠0` | none |
| 2.2(b) kernel of `κ` | good `T`, `x` trivial mod `p`, `px=0` | `pv` weak log of `0` ⇒ `pv=0` ⇒ `v=0` ⇒ `κ(x)=0` | Check true | none |
| 2.2(b) without points trivial mod `p` | `T=ℤ_p`, `n≥1` | `y` dies mod `p`, `q(y)≠0`; `κ°(y)=vec°(w)` forces `y=i(u)`, `q(y)=0` | (S5) fails; Check true | none |
| 2.2(d) Step 5 (headline) | arc `(S,i₁,left,right,δ,ℓ)` of PartIII §4.4(c) | `δ w(y)=0` ⇒ `right∘w(y)=left∘w(y)` ⇒ `p·w(x)=w(0)=0` ⇒ `w(x)=0` | route matches PartIII §§4.4(c),(e) | none |
| 2.3(a) trace Check | `JI=1`, `IJ=e` | `tr e=tr(IJ)=tr(JI)=2n_X` | true | none |
| 2.3(c) model of rank 0 (headline) | `A=Spec k`, `B=Spec R`, `j=r=id` | `E=0`, `M=0`; `H_Λ=0` at every ring, so `H_m=0` | true; matches OAI Model fields | none |
| 3.4(b) shapes modulo `p` | `n=1`, `Tan V=b=1`, `a=M=0` | `VΦ≡0`; `ΦV≡[[0,0],[b·TanV+M·a,0]]=[[0,0],[1,0]]` | shapes alone insufficient; Check true | none |
| 3.4(d) display laws (headline) | general `x`, `a` | `F(Dx)=PED(σx)=p·F₁(Dx)`; `F₁(pa·x)=PE(σ(a)σx)=σ(a)F(x)`; `Ψ(x)=P(σ∘x)` | Lau14 §2.1 window laws | none |
| 3.4(d) `V♯`, `F♯` | Lau14 Lemma 2.3 | `Φ(F₁(Dx))=ΦP(σx)=σ∘(Dx)`; `F♯` has matrix `V`; `V♯F♯=ΦV=p` | true | none |
| 3.4(d) Check `p=2` | `F_σ` over `ℤ₂`, `σ=id`; `D_(ℤ₂)` | `θ(F_σ)=2`; `θ(D)=2−[4]` (Lau14 line 634), ghosts `−2, −14, −254` | true | none |
| 3.4(d)(xii) `σ₁` exists | `σ₁(a+bε)=σ(a)` | `σ₁(a+bε)−(a+bε)^p=p(t−a^(p−1)bε)` | Frobenius lift with `σ₁(ε)=0` | none |
| 3.4(e) three-term complex | (L4)–(L7) | `∇(Dx−P(σx))−∇(Dx)+PE(σ∇(Dx))=−∇(P(σx))+V(σ∇(Dx))=0` | composite `0` | none |
| 3.4(g),(h) (C4) direction (headline) | `T=ℤ_p`, `S=𝔽_p`, `σ=id` | `r_y=Frob∘r_x=r_x`, `y=x`; `c_(x,y)(V)` typed only if `r_y=r_x` | direction pinned; OAI `map_versch` agrees | none |
| 3.6(a) sign of `G′` | `U=u·1`, `u=1+pT`, `δ=T d/dT` on `GW` | `G′=G−u⁻¹δ(u)`, `u⁻¹δ(u)=pT/(1+pT)`; wrong sign leaves `2δ(u)eᵢ` | true | none |
| 3.6(b) swapped formula | `U=(1+pT)·1`, `σ(U)=(1+pT^p)·1` | `V′Φ′=p`; `V′Φ″=p((1+pT)/(1+pT^p))²≠p` | Check true | none |
| 3.6(c) `W` | `σ(U)⁻¹=1+pN` | `D(1+END)=(1+pN)D`; `WE=E(1+pN)`; `P′E=UPEσ(U)⁻¹=V′` | true | none |
| 3.6 outside test rings | rank 0, `T=R[1/p]` | `1−p·(1/p)=0` not a unit; `|Q(s)|=1`, `|Q′(s)|=2` | Check true | none |
| 3.7(a) integrality | `n=1`, `C=[[a,b],[c,d]]` | `D⁻¹CD=[[a,b/p],[pc,d]]`; `b≡0` mod `p` by 1.1(e) | integral | none |
| 3.7(a) `F₁`-compatibility | general | `Φ_Y P_Y σ(D⁻¹CD)=σ(C)D=σ(C)Φ_X P_X=Φ_Y C P_X` | true (`Φ_Y` injective) | none |
| 3.7(b) base change | strict `φ` | Lau14 §2.1: `Ψ′(s′⊗l)=uσ′(s′)⊗Ψ(l)`, `u=1` ⇒ matrix `φ(P)` | true | none |
| Layer 3 example | `n=1`, `p=3`, `P=[[0,1],[1,0]]` | `Φ=DP⁻¹=[[0,3],[1,0]]`, `V=PE=[[0,3],[1,0]]`, `VΦ=3`; `F₁(3,1)=(1,1)≠P(3,1)=(1,3)` | consistent | none |
| Conventions witness | `n=1`, `p=3`, `v=(1,1)` | `Dv=(3,1)`, `Ev=(1,3)`, `DE=3`; mod 3 `Dv=(0,1)` | true | none |
| *Needs:* of 1.1–3.7 | 1.1 with its Dependencies ids | section check: 0 findings as written, 6 UNRESOLVED with ids | edges hidden | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e), 2.3(g) | board design only | yes | `D`, `E`; dual numbers; tangent maps; lifting problem; lifts; coordinates; absent from the *Needs:* line (R01) |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | board design only | yes | paragraph *Dual numbers* |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1(a)–(c), 1.2(b), 1.2(c) | board design only | yes | 1.1(a)(i) there also states that `1 − pa` is a unit |
| 2.2 | CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e), 2.3(g) | board design only | yes | 1.2(i) covers `E` of a universal vector extension of an abelian scheme |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.1(c) | board design only | yes | edge map |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c)–(g) | open head bf267df | yes | arcs need `p` prime and a good test ring, as used |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.2(b), 1.2(c) | board design only | yes | |
| 2.3 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(e), 2.3(g) | board design only | yes | |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §§1.1, 3.3(c) | open head bf267df | yes | the class for every `p`; coordinates of a model |
| 2.3 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | board design only | yes | model fields match 2.3(c) |
| 3.4 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e), 2.3(g), 2.3(h), 2.3(i) | board design only | yes | `i(pc x)=E(Frob)x−F̃r(x)`; `Ṽ` kills vector points |
| 3.4 | CrystalsAndSyntomicWindowsPartII §§1.1(c)–(e) | board design only | yes | |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | open head bf267df | yes | |
| 3.4 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | board design only | yes | |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.8, 0.11 | main | yes | §0.11 is over `D_R`, read over `F_σ` as the text says |
| 3.4 | AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7, A4.CR.7.2 | main | yes | comparison only; the `ℤ/4` Check is in A4.6 |
| 3.6 | CrystalsAndSyntomicWindows §1.1(c) | board design only | yes | `GW`, for the Checks only |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | board design only | yes | `Fr∘f=f^(p)∘Fr`, `V∘f^(p)=f∘V` |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.9, 0.11, 0.12 | main | yes | |

- Locators: all 22 OAI26lib locator groups. Every named declaration was found in 28 files read at commit 25d68c0, and `Base`, `Shell`, `Response`, `Initial`, `Lifting`, `Model`, `QCData`/`LocalLaw`, `Comparison`/`Theory` were read against 1.1(a),(c),(e), 2.2(a), 2.3(c), 3.4(e),(g). Also Lau14 §2.1 and Lemma 2.3 (Lau14 lines 508–567, 634), and OAI26TCD §13.3.1 with Definition 13.10 (p. 68) and (13.2), (13.4) (p. 69) (OAI26TCD lines 3399–3445). 1.5, 3.6 and 3.7 carry no locator; their routes were recomputed.
- Library, opened at the pins. Mathlib: `RingHom.map_det`, `Ring.mem_jacobson_iff`, `Ideal.isUnit_of_sub_one_mem_jacobson`, `RingHom.isLocalHom_iff_ker_le_jacobson`, `Matrix.isUnit_iff_isUnit_det`, `Matrix.mulVec_surjective_iff_isUnit`. Tau Ceti: `Matrix.isUnit_det_one_add_smul`, `Matrix.isUnit_map_iff`, `TauCeti.DeltaRing.IsFrobeniusLift`, `TauCeti.DisplayFrame.ofFrobeniusLift`, `isPFrame_ofFrobeniusLift`, `Hom.ofFrobeniusLift`, `TauCeti.NormalPair`, `Submodule.NormalDecomposition`, `TauCeti.DisplayFrame.Tilde` (whose only relation is `[a·y]₁ = φ₁(a)[y]`) and `tildeBasis`. Neither library has a display or window structure or a universal vector extension, so the docstring's "not statable" holds.
- Cross-roadmap citations, 19 rows above: 6 on main, 3 at the PartIII head, 10 in board designs. The consumers' texts on the board (the designs of PartV–VII and FunctionFieldLeadingTermsPartIV, the filed text of FunctionFieldLeadingTermsPartIII) cite 3.4(d), (e), (g), (h) as the Downstream consumers say. DivisorClassesOnSurfacesOverFiniteFields (#8015) states the BSD formula given SurfaceTate(p).
- Automatic checks: all passed at this head. My reruns: dependency check 0 problems; section check 0 findings (6 UNRESOLVED on the probe copy, R01); the diff outside the folder is empty. `lake env lean` on `Suggested.lean` gives no output and the file has no declarations, so there was no `#check` comparison to make. metadata `math.AG`, `core = true`, as it should be.
- Filed text: 4 sections compared (board issue 45404, §§1–4 with Owned elsewhere, Notation and Why it matters); departures: none. Short-form citations were followed to the board's ids (Part I §3(e) → CrystalsAndSyntomicWindows §2.3(e), AbelianDualityAndLiftingPartII §5(e) → §3.5(e)). 1.5, 3.6, 3.7 and the Lau14 and Tau Ceti reading of the display are additions, reviewed above.
- Downstream use: the crystal theory of 3.4(h), 8 clauses. Weak universality → PartIII §1.1; model → 2.3(c), AbelianDualityAndLiftingPartII §3.5(e); `H_m` → 2.3(c) via 2.2(d), 2.3(b); package → 3.4(f); good test ring and reduction → PartIII conventions, AbelianDualityAndLiftingPartII §1.1(a),(b); comparison → 3.4(a); (C1)–(C3) → 3.4(a), CrystalsAndSyntomicWindows §§2.3(e),(g); (C4) → 3.4(b)(v), (d)(iii). In Lean: not statable.
- Downstream use: the crystal of 3.4(b)–(d), 8 clauses. Initial shell → 1.1(e); good test ring → PartIII conventions; Frobenius lift → `TauCeti.DeltaRing.IsFrobeniusLift`; `Φ`, `V` → 3.4(b), CrystalsAndSyntomicWindows §2.3(b); `VΦ=ΦV=p` → 3.4(b)(i); `P`, invertible, `V=PE` → 3.4(d)(i)–(iii); frame → `TauCeti.DisplayFrame.ofFrobeniusLift`; display laws → FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.6, 0.8, 0.11 and Lau14 §2.1. In Lean: not statable.

```text
depcheck: 156 roadmaps, 1024 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartIII (#9802 at bf267df)
sections: 0 finding(s) against 3114d0804d68 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read CrystalsAndSyntomicWindowsPartIII and AbelianDualityOnToriPartII, the open list; the lists for main and for results are empty. Nothing is shared: PartIII owns weak universality, tiny points, coordinates and the weak logarithm, which are cited here, and AbelianDualityOnToriPartII owns duality on the torus. Searches by object (initial shells, crystal theories, display matrices, the frame of a Frobenius lift) find no other owner.

Source independence: 13 passages compared with 3 sources (9 OAI26lib module docstrings, Lau14 §2.1 and Lemma 2.3, OAI26TCD §13.3.1); nothing is shared beyond forced formulas. Largest share: OAI26lib, 22 of 26 locator groups. Contents compared with its CrystallineCohomology file organisation: independent. The order is forced (2.2 needs 1.1, 2.3 needs 2.2, 3.4(h) needs 2.3(c)), and 1.5, 3.6 and 3.7 have no counterpart.

Research link: 3.4(g),(h) is the crystal of a model in OpenAI's 2026 formal function-field BSD assembly (OAI26lib, Assembly/BirchSwinnertonDyer.lean: `Crystal.Theory.functionBSD` from `WeakUniversality.functionBSD`, used for the term `GmKT.functionBSD`); the display language is Lau (2014), §2.1. Rests on the README and on the source files read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and fit: OAI26lib's FunctionFieldBSD/CrystallineCohomology files (28 read at commit 25d68c0) carry all four headlines. Field: arithmetic algebraic geometry. Lau14 (Algebra Number Theory 8, 2014, as the manifest's DOI gives it) carries only frames. No cited author matches the pull request's author.

## Not verifiable

- I checked the clauses cited from CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII against their accepted designs on the board. I did not read them on the heads of the board's pull requests, which this review cannot open, so their final numbering may differ.
- I did not open the published version of Lau14 at the publisher. I read arXiv v4, and the correspondence of Section 2.1 to Section 2A is taken from the manifest's version note and Tau Ceti's citation of p. 2214.
- I did not open the licence file of the OpenAI repository (lean/LICENSE).
- FunctionFieldLeadingTermsPartIII has only a filed target on the board, so its use of 3.4(g),(h) was checked against that text only.

## Source issues

- none

## For the human reviewers

- none
