# Review of AffineConformalEmbeddings (pull request #7705 at 2cdb694)
**Verdict:** needs changes

**Summary.** Changes are needed. The Lean statement `existsUnique_tensorProduct_lift` is false as stated: over a commutative ring, a target vertex algebra with torsion admits no lift. The Check of §1.1 fails for a vertex operator algebra concentrated in weight 0. One `*Needs:*` line lists another roadmap's sections in a form the repository's citation reader drops. The braided equivalence of §4.2, and the inheritance of regularity by tensor products in §1.1, are also claimed by the open revision of VertexOperatorAlgebrasAndTensorCategories. The rest of the mathematics holds: all three restriction tables satisfy `S^V b = b S^U` numerically, and the Casimir identity in `Suggested.lean` holds exactly. There are seven small corrections and four format notes, and nothing is left for a human to decide.

## R01 (P1) — `existsUnique_tensorProduct_lift` is false over a commutative ring: a target with torsion admits no lift

As stated, an implementer is asked to prove a false theorem. The declaration allows any `CommRing R` and requires only `[HasUniqueDiv (V ⊗[R] W)]`. Nothing constrains the target `Z`. Here is a counterexample over `R = ℤ`:

- Let `V = ℤ[s]` and `W = ℤ[t]` be commutative vertex algebras with `T = 0` and `Y(a,z)b = ab`.
- Let `Z = 𝔽_p[x,y]/(x², y²)` with vacuum `1`, `T = 0` and `Y(c,z)d = cd + E(c)d·z^p`, where `E` is linear with `E(xy) = 1` and `E(1) = E(x) = E(y) = 0`.

`Z` satisfies every field of `FormalVertexAxioms` (`TauCeti/Algebra/Vertex/Axioms.lean`). Its fields are commuting multiplication operators, so locality holds with order 0. `coeff_derivative` (`TauCeti/Algebra/Vertex/Derivative.lean`) multiplies the `z^p` coefficient by `p = 0`, so both translation axioms hold with `T = 0`. Both `s ↦ x` and `t ↦ y` are morphisms, because `E` vanishes on `span{1, x}` and on `span{1, y}`. Their modes commute.

A lift `h` must send `s⊗t = (s⊗𝟙)₍₋₁₎(𝟙⊗t)` to `xy`. In the torsion-free tensor product, `T = 0` forces `(s⊗t)₍₋ₚ₋₁₎𝟙 = 0`. But `(xy)₍₋ₚ₋₁₎1 = E(xy) = 1`, so no lift exists.

Repair: add `[HasUniqueDiv Z]`, so that the target's creation series is determined by its translation and the usual argument applies. Alternatively, state the theorem over a field of characteristic zero, as §1.1 (over ℂ) and AffineLieAlgebras §A6.1 do. The form with `[HasUniqueDiv Z]` elaborates at the pins.

## R02 (P2) — The `*Needs:*` line of §2.2 lists another roadmap's sections after a bare opener, so the repository's reader may drop A6.1–A6.2

The line (line 167) reads `AffineLieAlgebras A2.1, A6.1–A6.2`. The content repository's citation reader reports that it is not sure the second item belongs to AffineLieAlgebras. It drops that item whenever this roadmap has, or later gains, a section of that number. That would lose the supplier edge to the vacuum vertex algebras, which are the input of §2.2. Repair: `AffineLieAlgebras §§A2.1, A6.1–A6.2`.

## R03 (P2) — The Check of §1.1 is false for a vertex operator algebra concentrated in weight 0

The Check says that `ω₁ ⊗ 𝟙` "does not give a vertex operator algebra structure on `V₁ ⊗ V₂` when `V₂ ≠ ℂ𝟙`" (lines 102–103). Counterexample: take `V₂ = ℂ × ℂ` with `ω = 0`. It is a vertex operator algebra with `c = 0`, concentrated in weight 0 and with constant fields. Its translation is 0, so the translation of `V₁ ⊗ V₂` is `L₋₁ ⊗ 1`. That is exactly the `L₋₁` of `ω₁ ⊗ 𝟙`, and `L₀ ⊗ 1` gives the total grading.

The claim holds exactly when `V₂` has a nonzero vector of nonzero weight, because `L₋₁b = 0` forces `wt b = 0`. Repair: replace the condition with "when `V₂` is of CFT type and `V₂ ≠ ℂ𝟙`".

## R04 (P2) — The braided equivalence of §4.2 and the regularity of tensor products in §1.1 have a second owner in the open revision of VertexOperatorAlgebrasAndTensorCategories

At the head of #6778, VertexOperatorAlgebrasAndTensorCategories §10.5 (its README, line 3170) constructs "the braided equivalence between actual extension modules whose restrictions lie in C and local A-modules in C". Its sources are Huang–Kirillov–Lepowsky Theorems 3.2 and 3.4 and Creutzig–Kanade–McRae. Its §10.6 (line 3211) asks for "the corresponding tensor-product preservation theorem" for regular, simple, self-contragredient, `C₂`-cofinite bases.

This roadmap states the same equivalence for every conformal extension (§4.2, for the hypotheses of the first paragraph of §4.1), and its Scope owns it. Its §1.1 owns the inheritance of simplicity, self-duality, `C₂`-cofiniteness and regularity by tensor products. So both objects have two owners. The description's merge-order block already places #6778 before this pull request.

Repair, either way round:

- cite VertexOperatorAlgebrasAndTensorCategories §§10.5–10.6, as that revision numbers them, for the general statements, and keep here their application to `Ord(L_k(𝔤))`; or
- agree with that revision that this roadmap owns them, and have the revision cite them.

## C01 — The locator of §3.1 carries an equal-rank hypothesis that the roadmap drops

Adamović–Kac–Möseneder Frajria–Papi–Perše, Theorem 2.1 and Corollary 2.2, are stated under the standing assumption of their §2.1 that 𝔥 is a reductive equal-rank subalgebra. §3.1 is applied to `sp₆ ⊂ so₂₁` (rank 3 in rank 10) and to `so₇³ ⊂ so₂₁` (rank 9 in rank 10).

Adamović–Perše (arXiv:1101.4484v2, Theorem 1.1, proved as Theorem 2.2) state the criterion for any reductive `𝔤₀` with `𝔤 = 𝔤₀ ⊕ W` and `W` orthogonal to `𝔤₀`. Cite that numbering, or say that the rank hypothesis is not used. The route given in §3.1 is complete and unaffected.

## C02 — Lin–Zheng's Lemma 4.1 states only part of the tables of §§5.1–5.2

Its statement and proof give:

- the vacuum restriction for `sp₆`, `𝟙 ↦ 000 ⊕ 310 ⊕ 431 ⊕ 444`;
- `σ ↦ 321 ⊕ 321`;
- for `g₂`, `s± ↦ (1,1)`.

For the vacuum and vector modules of `g₂` it says only that each restricts to two distinct simples, and it gives no labels. It does not state the vector row of §5.1. Say that the remaining rows follow from the route given. All three tables satisfy `S^V b = b S^U` when checked numerically.

## C03 — §4.1 asks again for the A-bimodule section of `μ`, which TensorGroupActionsAndEquivariantization §0.3 already constructs

TensorGroupActionsAndEquivariantization §0.3 constructs the explicit A-bimodule splitting of multiplication under the Kirillov–Ostrik Definition 1.11 hypotheses. §4.1 verifies exactly those hypotheses. Would read: "TensorGroupActionsAndEquivariantization §0.3 then gives a section of `μ` as a map of A-bimodules". In Scope, this roadmap's ownership would then be the verification of those hypotheses for the extension algebra.

## C04 — In the Summary, "Its main application" (line 28) reads as an application of TensorGroupActionsAndEquivariantization

The sentence before it is about TensorGroupActionsAndEquivariantization. Also, Lin–Zheng use §§5.1–5.2 only; §5.3 is used by Lin–Wang–Zheng. Would read: "This roadmap's main application is the Lin–Zheng construction …, which uses the algebras and multiplicities of §§5.1 and 5.2."

## C05 — The docstring of `Suggested.lean` omits §§3.3–3.4 from the headlines not statable at the pins

The docstring lists the headlines that cannot be stated at the pins but leaves out the adjoint and block conformal embeddings of §§3.3–3.4. These are headline results of the Summary, and they need `L_k(𝔤)` with its conformal vector just as §3.1 does. Add them to the list.

## C06 — Several targets give no locator

- §§2.1–2.4, 3.2–3.4 and 5.3 cite no source.
- §1.1 cites Frenkel–Huang–Lepowsky without a section.
- The last bullet of §4.3, `dim Res M_μ = dim A · dim M_μ`, is Kirillov–Ostrik Theorem 1.18, not Theorem 4.1 or 4.5.

The routes given are complete, so no result is unsupported, but a reader cannot check these statements against the literature.

## C07 — The description says §§1.1–1.2 and §4.2 are general statements that no other roadmap has

The sentence is "Two general statements that no other roadmap has are targets here". VertexOperatorAlgebrasAndTensorCategories §10.5, at the head of its open revision, states §4.2's equivalence (R04). After the repair of R04, the description would say which of the two statements this roadmap keeps.

## N01 — The README never names the four declarations of `Suggested.lean`

Naming them in §§1.1, 2.2 and 3.3 would let a reader match each prose statement with its Lean form.

## N02 — "TensorGroupActionsAndEquivariantization §0.3, Layer 4" names the roadmap only once (§§4.1 and 4.2, lines 321 and 351)

The house rule names the roadmap again before the second kind of citation: "TensorGroupActionsAndEquivariantization §0.3 and TensorGroupActionsAndEquivariantization Layer 4".

## N03 — `⊠` has two meanings

It is the Deligne product in §§1.2 and 4.2, and the fusion product in "`A ⊠ A → A`" of §4.1. A different symbol for one of them would avoid ambiguity.

## N04 — One sentence of §5.2's route follows the wording of Lin–Zheng's proof of Lemma 4.1 closely

The sentence on the column sums of `bᵀb` shares seven consecutive words with the source. Rewording it would make it plainly the roadmap's own.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 Lean lift | `R=ℤ`, `V=ℤ[s]`, `W=ℤ[t]`, `Z=𝔽_p[x,y]/(x²,y²)`, `Y(c,z)=c+E(c)z^p` | `h(s⊗t)=xy` forced; `(s⊗t)₍₋ₚ₋₁₎𝟙=0` vs `E(xy)·1=1` | no lift: false | R01 |
| 1.1 Check | `V₂=ℂ×ℂ`, `ω=0`; `V₂` of CFT type | weight 0: `L₋₁⊗1 = T₁⊗1+1⊗0` (equal); CFT type: `1⊗L₋₁b≠0` | false in weight 0 | R03 |
| 1.1 `C₂` and regularity | `(a⊗𝟙)₋₂(b⊗c)`; DLM Prop 3.3 | `=a₋₂b⊗c ∈ C₂(V₁⊗V₂)`; regularity of tensor products stated by the source | holds | R04 (owner) |
| 1.2 Check | `L₁(so₇)^⊗2` | `3×3=9` simples; `h(σ,σ)=7/16+7/16=7/8`; `h(v,v)=1`, twist `1` vs factor twists `−1` | holds | none |
| 2.1 index | `sp₆⊂sl₆`; `sp₆⊂so₂₁`; `so_m⊂so_n` | `tr θ∨²=2`, `d=1`; eigenvalues `±2`, `±1` (×4), `tr=16`, `d=4=h∨`; `so_m`: `tr=4`, `d=1` | holds | none |
| 2.2 map and Check | central terms; `S²(𝔭)` part | `m·d_iΨ(x,y)·k = m·Ψ(x,y)·k_i`; `ω_U` has `Σ p_b p^b/2(k+h∨) ≠ 0` in `S²(𝔭)` | holds | R02 (citation form) |
| 2.3 local nilpotence | `x` in a Cartan subalgebra; `e_θ` | Cartan: `x₋₁` injective on Fock summands (`k≠0`); span of `(e_γ)_{sn}` nilpotent, no central term since `(e_γ,e_δ)=0` | holds | none |
| 2.4 | `EF^{n+1}𝟙`; diagonal `sl₂` | `Σ_{j=0}^{n}(k−2(n−j))=(n+1)(k−n)`; `F²𝟙=2e₋₁𝟙⊗e₋₁𝟙≠0`, `F³𝟙=0`, level 2 | holds | none |
| 3.1 criterion | `sp₆⊂sl₆`, `k=1`; one block `so₇⊂so₂₁` | Casimir on `ϖ₂`: `½(7+5)=6`, `6/10≠1`, `c=21/5` vs `5`; `so₁₄` part: `0≠1` | holds | C01 |
| 3.2 | one block `so₇⊂so₂₁` | `c=7/2` vs `21/2` | holds | none |
| 3.3 adjoint (headline) | `Ω` identity; `sl₃` | Jacobi gives `⟨Ω(x∧y),z∧w⟩=([x,y],[z,w])`; `sl₃`: `10, 10̄` have Casimir `12=4h∨`; `c=4` | holds | C05 |
| 3.3 Lean Casimir | `sl₃`, `sl₂⊕sl₂`, exact rational arithmetic | complement dims 20 and 9; `Σ[ad b_i,[ad b_i^*,X]]=2X` on both; `=X` on `ad(L)` | holds (also semisimple) | none |
| 3.4 blocks (headline) | `n_i≥5` | `(n_i−1)/(2(n_i−1))=½`, `½+½=1`; `c=Σ n_i/2` | holds | none |
| 4.1 algebra | `so₇³⊂so₂₁` | `dim A=4·1=4`; `S₀₀^U/S₀₀^V=(1/2)/(1/8)=4` | holds | C03 |
| 4.2 equivalence (headline) | `U=V` | `A=𝟙`, identity functor | holds | R04 |
| 4.3 branching (headline) | three tables | `S^V b=b S^U` numerically (Kac–Peterson for `C₃`, `G₂`); `S₀₀^V·dim A=0.5=S₀₀^U` | holds | none |
| 4.3 controls | `431→430`; `(3,0)→(0,2)` | `S^V b ≠ b S^U` | relation detects errors | none |
| 5.1 | 35 labels, `a(a+6)+b(b+4)+c(c+2)` over 32 | integral `000,310,431,444` (0,1,2,3); `½+ℤ` `200,330,411,442`; `21/16`: only `321`; `dim V(310)=189` | holds | C02 |
| 5.2 | 9 labels | weights `0,1/4,7/12,1,3/2,1/2,7/8,4/3,5/4` (Kac–Peterson matches formula); `(3,0)` and `(0,2)` both 77-dim | holds | C02 |
| 5.3 | 27 labels | integral `ooo,vvo,vov,ovv`; `½+ℤ` `voo,ovo,oov,vvv`; `21/16`: `sss`; `1024=2·8³` | holds | none |
| 2.2 Lean `existsUnique_vacuumHom` | `d=0`; general `d,k` | source central term `mΨ(x,y)·dk` = target `mΦ(jx,jy)·k`; vacuum module generated by currents | holds | none |

**Supplier citations**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | VertexOperatorAlgebrasAndTensorCategories Layers 0–1, 4 | main | yes | conformal VOA, modules, contragredient, `C₂` |
| 1.2 | VertexOperatorAlgebrasAndTensorCategories Layers 1, 4, 6, 9–10 | main | yes | intertwiners, fusion, braiding |
| 1.2 | FiniteTensorAndExactModuleCategories §0.4 | main | yes | finite Deligne product |
| 1.2 | PivotalSpherical §6.4 | main | yes | semisimple Deligne product |
| 1.2 | BraidedFusionAndModularData §0.2 | main | yes | braided Deligne product |
| 2.1, 3.3 | AffineLieAlgebras A2.2 | main | yes | `Killing = 2h∨κ0` |
| 2.1, 2.3 | LieHighestWeight Layer 3 | main | yes | `L(λ)`, PBW |
| 2.2 | AffineLieAlgebras A2.1, A6.1–A6.2 | main | yes | form of the list: R02 |
| 2.3, 5.1–5.3 | AffineLieAlgebraTensorCategories §0.3 | head of #7192 | yes | integrability, local nilpotence, labels |
| 2.4, 3.1, 4.1 | AffineLieAlgebraTensorCategories §1.2 | head of #7192 | yes | maximal ideal generated by `(e_θ)₋₁^{k+1}𝟙`; simplicity |
| 3.2, 4.1 | AffineLieAlgebraTensorCategories §1.3 | head of #7192 | yes | regularity, headline hypotheses |
| 4.1 | AffineLieAlgebraTensorCategories §2.2 | head of #7192 | yes | MTC, twists |
| 4.1, 4.3, 5.x | AffineLieAlgebraTensorCategories §§3.3–3.4 | head of #7192 | yes | Kac–Peterson, normalized `S`, positive dimensions |
| 3.1 | AffineLieAlgebras A6.1–A6.2 | main | yes | skew symmetry, Sugawara |
| 3.2, 4.1, 4.2 | VertexOperatorAlgebrasAndTensorCategories Layers 1, 6, 8–10 | main | yes | ordinary modules, tensor structure |
| 4.1, 4.2 | TensorGroupActionsAndEquivariantization §0.3 | main | yes | local modules, rigid endpoint, bimodule splitting (C03) |
| 4.1, 4.2 | TensorGroupActionsAndEquivariantization Layer 4 | main | yes | HKL 3.2/3.4 correspondence (as categories) |
| 4.3 | BraidedFusionAndModularData §§1.1, 2.1 | main | yes | `S` identities, `S²` |
| 5.1, 5.2 | LieHighestWeight Layers 6 and 8 | main | yes | Weyl dimension formula, `g₂` |

- Source locators checked against the text: 17 locators in 9 sources (AKMPP Thm 2.1, Cor 2.2; Adamović–Perše arXiv Thms 1.1/2.2; HKL Thms 3.2, 3.4; CKM Thm 3.65; KO Def 1.11, Thms 1.18, 3.3, 4.1, 4.5; DLM Def 3.1, Prop 3.3; McRae Thms 4.11, 5.1; LZ Lemma 4.1 with proof; LWZ Thm 2.1).
- Library declarations opened at the pin:
  - `FormalVertexAxioms` (`TauCeti/Algebra/Vertex/Axioms.lean`);
  - `FormalVertexAxioms.Hom` (`TauCeti/Algebra/Vertex/Hom.lean`);
  - `tensorProduct` and `tensorProductHomLeft` (`TauCeti/Algebra/Vertex/TensorProduct/`);
  - `coeff_derivative` and `IsLocalOfOrder` (`TauCeti/Algebra/Vertex/`);
  - `sugawaraVacuum` (`TauCeti/Algebra/Lie/Current/Sugawara/Vacuum/Basic.lean`);
  - `kostantSpinRep_isotypic` and `kostantSpinRep_multiplicity` (`TauCeti/RepresentationTheory/Spin/Kostant.lean`);
  - `RootPairing.Base.killingForm_coroot_highestRoot` (`TauCeti/Algebra/Lie/Killing/DualCoxeterNumber.lean`);
  - `killingDualBasis` and `casimir_smul_of_isHighestWeightVector`;
  - Mathlib `HasUniqueDiv`.
- Cross-roadmap citations resolved: every `*Needs:*` citation of 15 sections, in 20 rows (table above); all found and stating what is used.
- Automatic checks: none failed at this head. My reruns:
  - the dependency check: `depcheck: 74 roadmaps, 261 edges, 0 problem(s)`;
  - the section check: "0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)", with AffineLieAlgebraTensorCategories read at the #7192 head;
  - the repository's citation-sign reader: 1 problem, line 167 (R02).
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings only. `#check @` of all four declarations was elaborated in one file; types match the README except R01. The repaired lift with `[HasUniqueDiv Z]` also elaborates. No section binder is lost: `currentState` does not need `CharZero`, and `IsKilling` is present in `sum_lie_ad_lie_ad_eq_two_smul`.
- One-tactic probe: decided by reading. None of the three theorems closes in one tactic: the lift needs a construction, the vacuum map needs induction plus reconstruction, and the Casimir identity needs the Jacobi computation.
- Downstream use, three statements:
  - Lin–Zheng input for `L₄(sp₆)⊂L₁(so₂₁)`, 6 clauses: MTC `Ord(L₄(sp₆))` → AffineLieAlgebraTensorCategories §2.2; conformal embedding → §3.3 (§§2.1, 2.4, 3.1); commutative haploid algebra with `θ=1` → §4.1 / TensorGroupActionsAndEquivariantization Layer 4; separable → TensorGroupActionsAndEquivariantization §0.3; braided local modules → §4.2 (second owner, R04); multiplicities → §§4.3, 5.1 and Tau Ceti `kostantSpinRep_multiplicity`.
  - §3.1 criterion, 5 clauses: index → §2.1; `j_*` → §2.4; Sugawara vectors → AffineLieAlgebras A6.2; Casimir eigenvalue `(λ,λ+2ρ)` → Tau Ceti `casimir_smul_of_isHighestWeightVector` (uncited); simplicity of `L_k` → AffineLieAlgebraTensorCategories §1.2.
  - Adjoint embedding, 4 clauses: orthogonality of `ad` → AffineLieAlgebras A2.2; index `h∨` → §2.1 with `killingForm_coroot_highestRoot`; Casimir on `𝔭` → §3.3 / `sum_lie_ad_lie_ad_eq_two_smul`; criterion → §3.1.
  - In Lean, none of the three is statable: no simple quotient `L_k(𝔤)` and no ideal of a formal vertex algebra exists at the pins, and no roadmap's `Suggested.lean` declares one.
- Filed text: none found.

Overlap check: read AffineLieAlgebraTensorCategories (head of #7192), FiniteTypeAVOARealization and VertexOperatorAlgebrasAndTensorCategories (head of #6778), AffineLieAlgebras, VertexOperatorAlgebrasAndTensorCategories and TensorGroupActionsAndEquivariantization (main), and BraidedFusionWittAndCores (head of #6418). Shared objects and their owners:
- the braided extension/local-module equivalence and the tensor-product preservation: VertexOperatorAlgebrasAndTensorCategories §§10.5–10.6 at #6778 versus this roadmap (R04);
- the A-bimodule section of `μ`: TensorGroupActionsAndEquivariantization §0.3 (C03).

Nothing else is shared; conformal embeddings and the Dynkin index are stated by no other roadmap.

Source independence: 26 passages compared with 9 sources: the 17 locators, plus the Summary, Conventions, the routes of §§2.4, 3.1, 3.3, 4.1, 5.1 and 5.2, and the Check of 4.3. One sentence of §5.2's route shares seven consecutive words with Lin–Zheng's proof of Lemma 4.1; I judged it forced by the mathematics (N04). The largest share of locators is Kirillov–Ostrik's, 4 of 17. Contents compared with Kirillov–Ostrik §§1–7: independent.

Research link: §§4.1–4.3 and Layer 5 are the connected étale algebras and branching rules that Lin–Zheng (2026, Lemma 4.1, Theorem 1.1) use to build a fusion category without pivotal structure, and that Lin–Wang–Zheng (2026, Theorem 2.1) use for Witt classes. §3.1 is the criterion of Adamović–Perše (2013). This rests on the sources I read.

Scope: mainstream mathematics — the headlines rest on Adamović–Perše, Algebr. Represent. Theory 16 (2013); AKMPP, Comm. Math. Phys. 348 (2016); HKL, Comm. Math. Phys. 337 (2015); Kirillov–Ostrik, Adv. Math. 171 (2002); CKM, Mem. AMS 295 (2024). Venues were verified from the arXiv journal reference and cited bibliographies. Layer 5's tables rest only on the Lin–Zheng arXiv preprint (2026), whose notions those refereed papers state.

## Filed text

Filed text: none found.

## Not verifiable

- The published numbering of Adamović–Perše (Algebr. Represent. Theory 16, 2013), "Theorem 1": the publisher's copy is paywalled, so I read arXiv:1101.4484v2 instead (Theorem 1.1, proved as Theorem 2.2).
- Frenkel–Huang–Lepowsky (Mem. Amer. Math. Soc. 104, 1993): I did not fetch it, and the README gives no locator to check.

## Source issues

- none

## For the human reviewers

- none
