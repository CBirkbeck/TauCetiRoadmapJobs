# Review of HorosphericalHomogeneousSpaces (pull request #3141 at 2367f96)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding and all four small corrections of the previous review, and I found no false or unsupported statement in the README or in `Suggested.lean`. The Lean file elaborates with `sorry` as its only warning, its nine statements hold on every instance I computed (`SL₂`, `GL₂`, `PGL₂`, a torus, disconnected `H`), and all locators into [Pas06] and [MT26] are in the texts where cited. There are two small corrections, neither blocking; the restriction to characteristic zero and the textbook locators I could not read are left to the human reviewers.

## C01 — `exists_standard_conjugate` follows from monotonicity of conjugation and asks an implementer for nothing

The statement (`Suggested.lean`, line 101) unfolds to: if `H ≤ U.conjugate g` for some `g`, then `H.conjugate g' ≤ U` for some `g'`. Taking `g' = g⁻¹`, it closes with the pinned `TauCeti.HopfIdeal.conjugate_mono` and the simp lemma `conjugate_inv_conjugate` (`TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Conjugation.lean`, lines 126 and 115); I elaborated that two-line proof on a copy of the file. It uses neither `IsAlgClosed`, `CharZero`, reductivity nor that `B` is a Borel subgroup. The content of "exactly one standard subgroup in each class" is the uniqueness statement `eq_of_conjugate_of_isStandardHorospherical`, which is stated.

The smallest change: say in its docstring that it is a sanity check on the two predicates of §0.2 (it confirms that `conjugate g` means `gKg⁻¹` on both sides), or leave it to the README, where §0.2 already lists the existence of a standard conjugate.

## C02 — Two statements carry hypotheses they do not need

`exists_isNormalizer` (line 75) assumes `[IsAlgClosed k] [CharZero k]`, but the normalizer of a closed subgroup exists over every field: Milne's 2015 preprint of the cited book proves it for an algebraic subgroup of an algebraic group over an arbitrary field (Proposition 1.59 there), and the route of §0.1 (conjugation coaction, `Submodule.stabilizerHopfIdeal`, flat scalar extension) uses the two hypotheses only for the comparison of rational points. `Submodule.stabilizerHopfIdeal` at the pin asks only `[Field k]` (`Representation/Stabilizer.lean`, lines 70–71 and 193).

`characterKernelOf_injective` (line 188) assumes `G` reductive, `B` Borel, `P` parabolic and `P ⊇ B`, but `M ↦ ⋂_(χ∈M) ker χ` is injective for every affine group `P` over a field: distinct group-like elements are linearly independent (Mathlib `linearIndepOn_isGroupLikeElem`), so `k[M] → O(P)` is injective, `P → D(M)` is a quotient map, and `M` is recovered as the characters of `P` trivial on the kernel.

Since the normalizer and the character-kernel construction are general tools that later roadmaps will want, dropping the unused hypotheses from these two statements (and saying in §0.1 that the construction is over any field, with the rational-points comparison alone needing the Conventions) would give the library the general form at no cost.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1 `IsNormalizer`, `exists_isNormalizer` | `H=1`, `H=G`; `G=N(T)⊂SL₂`, `H=⟨w⟩`; uniqueness of `N` | `N=G`, `N=G`; `N=C(w)` finite; `N` fixed by its points on `A=O(G)/N` | holds; determines `N`; any field | C02 |
| §0.2 predicates, `unipotentRadicalOf` | `B` Borel; `g=1`; conjugation direction | `R_u(B)=U`; standard ⇒ horospherical; `conjugate g` cuts out `gKg⁻¹` (pin, `Conjugation.lean:75`) | agrees with Pas06 Def. 1.1 | none |
| `exists_standard_conjugate` | `g' = g⁻¹` | `H ≤ U^g ⇒ H^(g⁻¹) ≤ U` by `conjugate_mono`; elaborated | true, trivially | C01 |
| §0.3 `le_of_lieSubalgebra_le` | `A=1`; `K=1`; `α_p` in char `p` | `0≤Lie K`, `K≤aug` true; `Lie A=0`, `A` smooth connected ⇒ `A=1`; `α_p` shows char 0 needed | holds; hypotheses used | none |
| §0.3 curve extension | `R[t]→R[t,t⁻¹]` | ideal of `H_R` dies in `R[t,t⁻¹]`, map injective, so dies in `R[t]` | holds | none |
| Layer 1 `X(P_I)` and its Check | `GL₂`, `PGL₂`, `SL₂`; `I=∅,S` | `GL₂,S`: `ℤ(1,1)`; `PGL₂,S`: `2m=0`; `SL₂,S`: `0`; `I=∅`: `X(T)` | holds, incl. adjoint type | none |
| §2.1 step 1 | `SL₂`, `GL₂`: `𝔥=𝔫+⟨t+f⟩` | `[e,t+f]=h−α(t)e`, `[h,t+f]=−2f`: `𝔥` contains `h,f`; constants `±1,±2,±3` | `T`-stable | none |
| §2.1 step 3 curve | `SL₂` | product `=[[1−tx,t²],[−x²,1+tx]]`; at `t=0`: `u_−(−x²)`; MT26 lines 754–761 | holds | none |
| §2.1 step 4, `normalizer_isParabolic` | `SL₂`, `H=μ₂U`; disconnected `G=N(T)`, `H=⟨w⟩` | `N(H)=B=HT`; disconnected `G`: `N=C(w)⊉T`, excluded since pinned reductive includes connected (`Reductive/Basic.lean:71`) | holds | none |
| `normalizer_quotient_isTorus` | `H=P`; `G_m`, `H=μ_n`; `SL₂`, `H=U` | coinvariants `k` = rank-0 torus; `G_m/μ_n≅G_m`; `B/U≅T` | holds | none |
| §2.2 characters, torsor | `G_m`,`μ_n`; `H=P` | `M_H=nℤ`, rank 1; `M=0`, rank 0; `(gH)(pH)=gpH` well defined as `H⊲P` | holds | none |
| `characterKernelOf` and the two Layer 3 statements | `SL₂`: `(G,0)`,`(B,X(B))`,`(B,0)`; `GL₂`: `(G,⟨det⟩)`,`(B,⟨det⟩)`; torus | `G`, `U`, `B`; `SL₂` with `N=GL₂`; `B∩SL₂` with `N=B`; `ker M` with `N=T`; body is ideal `(χ−1)` (`Kernel/Basic.lean:61`) | bijection `(P,M)↔H` on instances | none |
| `characterKernelOf_injective` | any `P`; `G_m`, `nℤ` vs `mℤ` | `k[M]↪O(P)`; `μ_n≠μ_m` for `n≠m`, `n,m≥0` | holds for every affine `P` | C02 |
| Layer 3 Check (`SL₂`) | `I=S`; `I=∅`, `M=nℤϖ` | `M=0`, `H=SL₂`; `n=0`: `B`; `n≥1`: `μ_n⋉U`; `n=1`: `U` | exhaustive | none |
| Layer 4 `eq_of_conjugate…` | `H'=gHg⁻¹` both standard | `P'=gPg⁻¹` both `⊇B` ⇒ `P=P'`, `g∈P(k)`, `H⊲P` ⇒ `H'=H` | holds | none |
| Layer 5 open orbit, dimension | `G_m/μ_n`; `H=P`; general | `Bn₀P=Bn₀TH=Bn₀H`; `1=0+1`; `dim G/P + 0` | holds | none |

- Source locators checked against the text: 11 of [Pas06] (Def. 1.1, Ex. 1.2, Prop. 1.3, Def. 1.4, (1.4.1), Rem. 1.5, Prop. 1.6 and its proof, the paragraph after Def. 1.7; printed pp. 12–14 correct, Pas06 lines 247–316) and 9 of [MT26] (Prop. 3.8 line 469, Lemma 4.1 line 739, Lemma 4.2 line 762, Rem. 4.3 line 774, Prop. 4.4(1) line 779, Prop. 4.7 line 808, Cor. 4.9 line 836, Prop. 5.4(2) line 913, Cor. 5.5 line 954), each supporting the use made of it.
- Library declarations opened at the pin: 24, all present as named (among them `reductiveCommHopfAlgProperty` `Reductive/Basic.lean:71`, `IsBorelOverAlgClosed` `Borel/Basic.lean:148`, `IsParabolicOverAlgClosed` `Parabolic/Basic.lean:82`, `torusCommHopfAlgProperty` `Torus/Basic.lean:105`, `unipotentRadicalDefiningIdeal` `Unipotent/Radical/Construction.lean:69`, `kernelHopfIdeal` `HopfIdeal/Quotient/Kernel/Basic.lean:61`, `lieSubalgebra` `HopfIdeal/Tangent.lean:141`, `conjugationAlgHom` `Hopf/Conjugation.lean:66`, `stabilizerHopfIdeal` `Representation/Stabilizer.lean:193`, `exists_subcomodule_iff_forall_differential_mem` `Representation/LieStable.lean:85`); no pinned declaration states the normalizer of an arbitrary closed subgroup, the Lie-inclusion criterion or a horospherical notion.
- Cross-roadmap citations resolved on main: 13 ReductiveGroups labels (Layers 2, 3, 3A.2, 3A.3, 4, 6, 7 "Root datum", "Parabolic subgroup schemes and Levi decompositions", "Borel subgroups and maximal tori", "Bruhat decomposition", 7C, 7C.2, 7C.5) and FlagVarieties §§2.1, 2.2, 3.1, 3.2, 4.1 with its three `gap:` contracts; all exist with the cited titles.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both suppliers are on main.
- Previous review: R01 repaired (the Lean file exists and builds); C01 repaired (`conjugationAlgHom`, the stabilizer path and the quotient files are now the pinned ones); C02 repaired (nine [MT26] locators, "heights" reworded); C03 repaired (labels are the suppliers' titles); C04 repaired ("Build order" lists every supplier per layer); N01–N03 taken up.
- Elaboration: `lake env lean` on `Suggested.lean`, nine `sorry` warnings and nothing else; no `set_option`, no sorry'd data. `#check` types of all 14 declarations compared with the README: no binder lost, generality equal to the README's (algebraically closed, characteristic zero, connected reductive via the pinned property).
- One-tactic probe on a copy: only `exists_standard_conjugate` closes from the library (C01).
- Pull request text read against the head: title and description agree with it (new roadmap, the listed Lean statements, suppliers in "Build order").

Overlap check: read FlagVarieties, GroupSchemesOverABase, ReductiveGroups, AdelicAlgebraicGroups (scope and the cited sections, on main); nothing shared. ClassicalGroupsPartII and the open heads of ReductiveGroups and AdelicAlgebraicGroups were searched for the objects (horospherical subgroups, normalizer of a closed subgroup), not read in full. FlagVarieties excludes horospherical spaces by name (its scope section) and needs no normalizer scheme (§3.2); GroupSchemesOverABase §3.5 owns normalizers of multiplicative-type subgroups only; "horospherical" in AdelicAlgebraicGroups is the real-group decomposition, a different object.

Source independence: 12 passages compared with 2 sources ([Pas06], [MT26]), none shared beyond formulas; largest share Pas06, 11 of 26 locators; contents compared with Pas06 (the seven numbered items of its §1.1 against six layers: Def. 1.1 ↔ Layer 0, Prop. 1.3 and Rem. 1.5 ↔ Layer 2, Prop. 1.6 ↔ Layers 3–4, Def. 1.4 and the paragraph after Def. 1.7 ↔ Layer 5, out of order) and with MT26 §§3–5 (used in the order 3.8, 4.2, 5.4, 5.5, 4.1, 4.3, 4.4): independent. Milne (published book), Humphreys and Borel were not read.

Research link: The headline is Pasquier's classification of horospherical homogeneous spaces (2006, Prop. 1.6), the base of the theory of horospherical varieties; the structure theorem follows the route of Maccan–Terpereau (2026), who classify for `p ≥ 3` and announce Picard-number-one classifications. Rests on the README and both texts.

## Not verifiable

- Milne, *Algebraic Groups* (2017), §1.j pp. 31–33, §2.j p. 60, §§5.b–5.c pp. 99–106, §13.b p. 258: the published book is not legally readable here; the author's 2015 preprint has other numbering (normalizers are its §1.i, Proposition 1.59), so only the mathematics of §0.1 was confirmed, not the locators.
- Humphreys, *Linear Algebraic Groups*, §13, and Borel, *Linear Algebraic Groups*, 11.16: not read, same reason.
- [MT26] was read from its HAL deposit; that the published Canad. Math. Bull. version keeps the same numbering was not checked.

## Source issues

- **Misprint** in MT26 at Lemma 4.1, p. 14 (MT26 line 741): the source says the conclusion is that `u_{−γ}(x²)` lies in `H(R)`; it should be `u_{−γ}(−x²)`, as its own proof computes (MT26 line 761); affects nothing.

## For the human reviewers

- Scope: the roadmap fixes an algebraically closed field of characteristic zero and excludes positive characteristic (README lines 12, 37, 273–274), although [MT26] classifies for `p ≥ 3`; whether that fits the general-library principle is yours to decide.
- Licence: [MT26] was read from HAL (hal-05711865) and [Pas06] from the HAL thesis archive (tel-00111912); the pull request's author is a coauthor of [MT26].
- Not tested: six locators rest on three textbooks (Milne 2017, Humphreys, Borel) whose published texts were not read.
