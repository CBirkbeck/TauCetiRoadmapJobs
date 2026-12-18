# Review of SemisimpleCentralDoubleQuotients (pull request #6849 at 4a01ded)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, all P2. Two are mathematical: the Gauss sum of 2.4 is off by a factor `pq` (it contradicts `|τ|² = dim`), and the map of 2.2 is not a coalgebra map into the double it names (its target is the source-coordinate double of `k^G`, equivalently `D_s(kG)` with the inverse-flip R). The other four: `Suggested.lean` states no headline although the obstruction theorem of 3.2 elaborates at the pins; 2.3–2.4 cite supplier sections that do not state the centralizer theorems they use; 2.4 uses a supplier stated over ℂ at general `k`; and 0.1 constructs a group its supplier already constructs. There are four small corrections and no format notes. One question on the published version of the source is left for the human reviewers.

## R01 (P2) — The Gauss sum of 2.4 is `pq·Σ_l ω^(∓l²)`, not `p²q²·Σ_l ω^(∓l²)`

An implementer who proves the stated formula proves something false, and the value contradicts the identity `τ+τ− = dim` that the cited BraidedFusionAndModularData §3.1 states. In 2.4 (line 95): "Over ℂ compute source τ±(A)=p²q²Σ_l ω^(∓l²)".

Gauss sums are multiplicative on the product `E⊠Rep(D(kG))`. The factor `E` gives `Σ_l ω^(∓l²)` from the twists `ω^(−l²)` of 2.3. The double factor gives `τ±(Rep D(kG)) = |G| = pq`, not `dim D(kG) = p²q²`: the Gauss sum of a Drinfeld centre is the dimension of the category it is the centre of, and FiniteGroupDoubleSubcategories §3.3 at `(K,H,B)=(G,1,1)` gives the same `|G|`. Check with `(p,q)=(7,3)`: `|21·Σ_l ω^(−l²)|² = 441·3 = 1323 = dim A`, while `|441·Σ_l ω^(−l²)|² = 583443`. Replace `p²q²` by `pq`.

## R02 (P2) — The map of 2.2 is not a coalgebra map into `D_s(kG)`; the quotient is the source-coordinate double of `k^G`

2.2 (line 83) reads "Construct A/AB⁺≃D_s(kG) by y↦a, x↦b⁻¹, e_g↦δ_g" and asks for "every algebra, coproduct and antipode law". With the Conventions' double (`H∨cop⊗H`, `R_s=Σh_i⊗h^i`) at `H=kG`, the function `δ_g` lies in `(kG)∨cop`, so `Δδ_g = Σ_(uv=g) δ_v⊗δ_u`, whereas `e_g` lies in the uncoopposed factor `H₀` and `Δe_g = Σ_(uv=g) e_u⊗e_v` (Conventions, line 13). The term `e_a⊗e_b` of `Δe_(ab)` is sent to `δ_a⊗δ_b`, which occurs in `Δδ_(ba)` and not in `Δδ_(ab)`; `ab≠ba`. The R-matrices disagree in the same way: the image of `R_s` is `Σ_g δ_g⊗g`, and `R_s` of `D_s(kG)` is `Σ_g g⊗δ_g`.

The algebra relations do hold (`e_g a = a e_(a⁻¹ga)`, `e_g b⁻¹ = b⁻¹ e_(bgb⁻¹)`, `ab⁻¹=b⁻¹a^r`), so two true statements are available. Either the stated map is a Hopf isomorphism onto `D_s(k^G)` (function algebra in the `H` slot), carrying `R_s` to its canonical `Σ_g δ_g⊗g`; or `e_g↦δ_(g⁻¹)`, `y↦a`, `x↦b⁻¹` is a Hopf isomorphism onto `D_s(kG)` carrying `R_s` to `Σ_g δ_g⊗g⁻¹ = (R_s)₂₁⁻¹`, which is the native `R_n` of the Conventions. State one of them; the second fixes which of the source and native twist conventions 2.4 and FiniteGroupDoubleSubcategories §0.1 must be read in for this factor. The description's sentence "it gives the actual canonical R on D(kG)" needs the same change.

## R03 (P2) — `Suggested.lean` states no headline theorem, and the tensor-factor obstruction of 3.2 is statable at the pins

The file's two theorems are identities in `ZMod q` about free variables; none mentions a Hopf algebra, so the acceptance test does not test the roadmap. The theorem of 3.2 needs only Mathlib's `GroupLike`, the Hopf structures on `MonoidAlgebra` and on a tensor product, and `BialgEquiv`. The following elaborates against the pinned Mathlib with `sorry` as the only warning:

```lean
theorem not_tensor_groupAlgebra {k H K F : Type*} [Field k] [IsAlgClosed k] [CharZero k]
    [Ring H] [HopfAlgebra k H] [FiniteDimensional k H] [Ring K] [HopfAlgebra k K]
    [Group F] [Finite F] [Nontrivial F]
    (hcomm : ∀ a b : GroupLike k H, a * b = b * a)
    (hpair : ∀ (g : GroupLike k H) (α : H →ₐ[k] k), (∀ h : H, (g : H) * h = h * g) →
      (∀ h : H, TensorProduct.rid k H (LinearMap.lTensor H α.toLinearMap (Coalgebra.comul h)) =
        TensorProduct.lid k H (LinearMap.rTensor H α.toLinearMap (Coalgebra.comul h))) →
      α g = 1) :
    IsEmpty (H ≃ₐc[k] K ⊗[k] MonoidAlgebra k F) := by
  sorry
```

State it (in this or a better form). The headlines on `A(p,q)` itself (ribbon factorizability with dimension `p²q³`, the product `E⊠Rep(D(kG))`, the nonproduct theorem of 3.3) are not statable: neither pinned library has a Drinfeld double, an R-matrix or a ribbon element. The module docstring should name them and that missing carrier, instead of "README.md specifies all Hopf/category targets".

## R04 (P2) — 2.3 and 2.4 cite BraidedFusionAndModularData §§0.1–0.2, 1.2 for two centralizer theorems those sections do not state

2.3 identifies `E` with the centralizer of the `D(kG)` image by "dimension saturation", which needs `FPdim(E)·FPdim(E′) = FPdim(C)` in a nondegenerate `C`. 2.4 constructs `E⊠Rep(D_s(kG))≃Rep(A)` "using the categorical nondegenerate-centralizer theorem". On main, §0.1 gives the centralizer and its closure properties, §0.2 the functor `C⊠C^rev→Z(C)` and the functor from two centralizing images as targets, §1.2 the transparent-centre criterion; none states the dimension identity or the equivalence `E⊠E′≃C`. Both are §§5.5–5.6 of the layer that the HopfCentralQuotients pull request, which the description already lists as a dependency, adds to BraidedFusionAndModularData. Cite §§5.5–5.6 in the `*Needs:*` lines of 2.3 and 2.4 and in the supplier contract, or state the two theorems here. The contract's "PivotalSpherical §6.4 supplies componentwise ribbon products" has the same defect: §6.4 gives the Deligne product as a fusion category, with no braiding or twist; the ribbon comparison is §5.6.

## R05 (P2) — 2.4 proves primality of the `D(kG)` factor over general `k` from a supplier that works over ℂ

The Summary fixes "an algebraically closed characteristic-zero field k", and 2.4 restricts only the Gauss sum to ℂ. Its primality step rests on FiniteGroupDoubleSubcategories §§3.2, 4.1–4.3, whose Summary says "Work over ℂ with finite groups and normalized unitary 3-cocycles throughout". So "both explicit prime ribbon factors" is supplied only for `k=ℂ`. Either state the primality of `Rep(D_s(kG))` in 2.4 over ℂ (and say so in the Summary), or prove the `Ω=1` case here over `k`: for `G=C_p⋊C_q` it needs only the normal-subgroup pairs `(K,H)` with `KH=G` commuting, of which there are two, once the classification of fusion subcategories of `Rep(D(kG))` is available over `k`.

## R06 (P2) — 0.1 constructs the group that FiniteGroupDoubleSubcategories §4.3 already constructs

0.1 (line 31): "Construct G, its normal form a^i b^j, order pq, trivial centre". FiniteGroupDoubleSubcategories §4.3, a supplier of this roadmap, has "Construct G=C_p⋊_r C_q, its normal form, order pq, trivial centre and direct indecomposability" for the same `p`, `q`, `r`. Two roadmaps then own one object, and 2.4 must compare the two copies before it can apply §4.3. Cite §4.3 in 0.1 for `G`, its normal form, order and centre, and keep as targets of 0.1 what is new here: the right `F`-action, its comparison with the left module-algebra action, and the Hopf structure on `k^G`.

## C01 — The source is cited by TeX labels that a reader of the PDF cannot find

`thm2.x`, `lem3.2.x`, `pro4.2.x` and the other eleven labels occur nowhere in the arXiv PDF. By content they are: `def2.1.2` Definition 2.7; `ex2.1.5` Example 2.8; `lem3.0.0.x` Lemma 3.1; `coro3.1` Corollary 3.3; `pro4.3` Proposition 4.18; `pro3.1.x` Proposition 4.19; `thm2.x` Proposition 4.21; `eqr` equation (4.2); the "central-B remark" Remark 4.22; `lem3.2.x` Lemma 4.23; `lem3.3.x` Corollary 4.24; `pro4.2.x` Theorem 4.25; `lem4.1` Lemma 4.26; `coro4.1` Corollary 4.27. Use the printed numbers.

## C02 — The reference list gives only the preprint

Crossref records K. Zhou, "Modular tensor categories arising from central extensions and related applications", Journal of Algebra 662 (2025) 832–851, DOI 10.1016/j.jalgebra.2024.08.028, which search listings identify with arXiv:2403.02643. Add it to [Z], with a note on whether its numbering agrees with v2, which is the version read.

## C03 — `characterPhase_double` and `centralizer_phase_iff` ask an implementer for nothing

The first closes by `unfold characterPhase; ring`; the second by taking `j = −1` in one direction and substituting in the other. Both mirror the second worked example. If they are kept, mark them as sanity checks of the phase bookkeeping of 2.3 in their docstrings; the README already carries the statements.

## C04 — The description names supplier heads that are no longer the heads

"#6845 (head e4a43d43…) and #6847 (head 8acedeae…)": the two pull requests are now at 6603bb8 and 277de91. Drop the hashes or update them; the sections cited (HopfCentralQuotients §§0.1–0.4, 1.1–1.4, 2.1; FiniteGroupDoubleSubcategories §§3.2, 4.1–4.3) exist at the present heads.

## Questions for the author

- Does the Journal of Algebra version contain the `A(p,q)` subsection with the numbering of v2, and does it correct (4.2)? The publisher's page is not open, so I could not compare.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 group, action, `k^G` | `g◁x = bgb⁻¹`; r of exact order q | `φ(b)φ(a)φ(b)⁻¹ = a^(r²) = φ(a)^r`; `x·e_h=e_(h◁x⁻¹)` gives `δ_(g◁x^k,h)` | matches Z Def 2.7, Ex 2.8 (l=0) | R06 |
| 0.2 `H₀`, `S²=id`, dim | antipode twice | `S²(e_g x^k) = e_g x^k`; dim `pq·q` = 63 at (7,3) | true | none |
| 0.3 dual, Fourier generators | product, coproduct, `χY`, `ΔY`, `S(Y)` | `E_(g;i)E_(h;j)=δ_ij E_(gh;i)`; `Y^iχ^jZ_k=ω^(jk)E`; `ΔY=ΣYZ_j⊗Y^(r^j)`; `S(Y)=ΣY^(−r^(−i))Z_i` | matches Z Lemma 4.23, Cor 4.24 | none |
| 1.1 central pair | `χ⇀e_g↼χ⁻¹` vs `x⁻¹e_gx` | both `e_(bgb⁻¹)`; `χ` multiplicative since `b◁x^k=b` | matches Z Prop 4.19, Cor 3.3 | none |
| 1.2 basis, presentation | cross relation on `E_(a;i)` | `e_g y = yΣ_k z_k e_((a⁻¹◁x^k)ga)`; `yx=xy^r`; dim `p²q³`=1323 | matches Z Prop 4.21 | none |
| 1.3 R-matrix | dual-basis sum with `χ=x⁻¹` | `Σω^(−jk)e_(a^ib^j)x^k⊗y^ix^(−j)z_k`; Z (4.2) has `ω^(jk)`, `x^j` | README right, source display wrong | source issue |
| 1.4 factorizability, ribbon | matrix on `⟨χx⟩`; `u` on `L_l` | `χ^s(x^t)χ^t(x^s)=ω^(2st)`, singular iff q=2; `u|L_l=ω^(l²)`, twist `ω^(−l²)` | true | none |
| 2.1 `B`, `s₀` | `Δs₀`, dimension | `Δs₀=s₀⊗s₀`; `p²q³/q=p²q²`=441 | true | none |
| 2.2 quotient ≅ double | `Δe_(ab)` vs `Δδ_(ab)`; image of `R_s` | `e_a⊗e_b ↦ δ_a⊗δ_b ∉ Δ^cop δ_(ab)`; `Σδ_g⊗g` vs `Σg⊗δ_g` | false as stated | R02 |
| 2.3 lines `L_l` | relations on `α_(l,m)`; R on two characters; braiding with `z₀=1` modules | `e`-label forced `b^l`; phase `−lL+mL−Ml`; double braiding `Σ_jω^(−j(l+m))P_j`, trivial iff `m=−l` | true | R04 (citation) |
| 2.4 prime factors, product, Gauss sum | normal pairs of `C_p⋊C_q`; `τ±` | only `(G,1)`, `(1,G)`; `τ±=pq·Σω^(∓l²)`, modulus² 1323 | product true; Gauss sum false | R01, R04, R05 |
| 3.1 grouplikes, characters | coalgebra `H₀∨cop⊗k^G`; central characters | `|G(A)|=q²·q`; characters `α_(l,m)`, `q²` of them; central iff `l=0`; `α_(0,m)(s₀)=α_(0,m)(s₂)=1` | matches Z Cor 4.27 | none |
| 3.2 obstruction | `H=K⊗kF`, `ε⊗α` | `ε⊗α` central character, value `α(f)≠1` on central `1⊗f` | true; elaborates at the pins | R03 |
| 3.3 nonproduct, examples | (7,3,2) | `2³=8≡1`; 63, 1323, 441, 3; `ba=a²b↦a²b⁻¹`, `b⁻¹a=a⁴b⁻¹`; 1323 not a square | true | none |
| `characterPhase_double` | q=0,1,2,3 | sum `−2lL` by `ring` | true, one tactic | C03 |
| `centralizer_phase_iff` | q=1 (both sides true), q=2, j=−1 | `l+m=0 ⟺ m=−l` | true | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | HopfologicalAlgebra §3.1 | yes, main | yes | left module algebras, smash product |
| 0.2 | HopfologicalAlgebra §§2.1, 3.1 | yes, main | yes | |
| 0.2 | PivotalSpherical §§2.1, 6.2–6.3 | yes, main | yes | traces, global dimension, pseudo-unitarity |
| 0.3 | HopfologicalAlgebra §3.3 | yes, main | yes | finite dual comparison |
| 0.3 | HopfBraidingAndDoubles §0.2 | yes, main | yes | pairings, `H*cop` adapter |
| 1.1 | HopfBraidingAndDoubles §§3.1–3.2 | yes, main | yes | double, cross relation |
| 1.1 | HopfCentralQuotients §§0.1, 1.3–1.4 | yes, open head | yes | central pairs in `D_s(H)` |
| 1.2 | HopfBraidingAndDoubles §3.1; HopfCentralQuotients §0.1 | yes | yes | |
| 1.3 | HopfBraidingAndDoubles §§1.1–1.2, 3.1–3.2; HopfCentralQuotients §0.2 | yes | yes | `R_E↦(R_E)₂₁⁻¹` in §3.1 |
| 1.4 | HopfCentralQuotients §§0.2–0.4, 1.1–1.2, 2.1 | yes, open head | yes | matrix theorem §1.2 |
| 1.4 | HopfBraidingAndDoubles §2.2; PivotalSpherical §§11.3, 11.5 | yes, main | yes | ribbon centre |
| 2.1 | HopfCentralQuotients §0.1 | yes | yes | |
| 2.2 | HopfBraidingAndDoubles §§3.1–3.2; HopfCentralQuotients §0.2 | yes | yes | target misnamed, R02 |
| 2.3 | HopfCentralQuotients §§0.3–0.4, 1.1–1.2 | yes | yes | |
| 2.3 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes, main | no | centralizer dimension identity absent, R04 |
| 2.3 | ConcreteFusionCategories §§2.1–2.2 | yes, main | yes | quadratic form, twist `q` |
| 2.4 | FiniteGroupDoubleSubcategories §§3.2, 4.1–4.3 | yes, open head | over ℂ only | R05 |
| 2.4 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 3.1 | yes, main | §3.1 yes; decomposition no | R04 |
| 2.4 | PivotalSpherical §6.4 | yes, main | no ribbon product | R04 |
| 3.1 | HopfologicalAlgebra §3.3 | yes | yes | |
| 3.2 | HopfologicalAlgebra §3.3; HopfBraidingAndDoubles §0.2 | yes | yes | |
| 3.3 | HopfCentralQuotients §2.1; HopfBraidingAndDoubles §3.1 | yes | yes | square-root pivot dictionary |

- Source locators checked against the text: 14 (Z Def 2.7, Ex 2.8, Lemma 3.1, Cor 3.3, Props 4.18, 4.19, 4.21, (4.2), Remark 4.22, Lemma 4.23, Cor 4.24, Thm 4.25, Lemma 4.26, Cor 4.27; Z lines 236–1097).
- Library declarations opened at the pin: Mathlib `GroupLike` (RingTheory/Coalgebra/GroupLike.lean), its group structure (RingTheory/HopfAlgebra/GroupLike.lean), the Hopf instances of RingTheory/HopfAlgebra/TensorProduct.lean and MonoidAlgebra.lean; Tau Ceti `SmashProduct` (Algebra/Bialgebra/ModuleAlgebra/SmashProduct.lean), `groupLikeMulEquivAlgHom` (Algebra/HopfAlgebra/FiniteDual/Characters.lean). No Drinfeld double, R-matrix or ribbon element in either library.
- Cross-roadmap citations resolved: 7 roadmaps, 22 rows above; 5 on main, 2 at open heads.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with two `sorry` warnings and nothing else; `#check` of the three signatures agrees with the file (no section variables).
- No change outside the folder.
- Downstream use: `A(p,q)` is ribbon factorizable of dimension `p²q³` (Summary; Z Prop 4.19), 5 clauses: `H₀` → 0.1–0.2; `D_s(H₀)` → HopfBraidingAndDoubles §3.1; central pair and quotient → 1.1, HopfCentralQuotients §§1.3–1.4; factorizable → 1.4, HopfCentralQuotients §1.2; ribbon → 1.4, PivotalSpherical §11.5. Not statable in Lean (no double).
- Downstream use: `Rep(A) ≃ E⊠Rep(D(kG))` with both factors prime (Summary; Z Remark 4.22), 5 clauses: `B`, quotient → 2.1–2.2 (R02); `E` → 2.3; centralizer identification → no provider cited (R04); equivalence → no provider cited (R04); primality → 2.4, FiniteGroupDoubleSubcategories §4.3 over ℂ only (R05).
- Downstream use: `A(p,q)` is not a tensor product of group algebras, their duals and doubles (Summary; Z Thm 4.25), 4 clauses: grouplikes and central characters → 3.1; obstruction → 3.2 (statable, R03); dual version → 3.2; non-square dimension → 1.2.

Overlap check: read HopfCentralQuotients, ReducedYetterDrinfeldPrimeRibbonCategories, FiniteGroupDoubleSubcategories, HopfBraidingAndDoubles; the group `C_p⋊_r C_q` with its normal form, order and centre is shared with FiniteGroupDoubleSubcategories §4.3, which owns it (R06); HopfCentralQuotients and ReducedYetterDrinfeldPrimeRibbonCategories both put `A(p,q)` outside their scope; nothing else shared.

Source independence: 19 passages compared with 1 source (Z), none shared; largest share Z, 27 of 29 locators; contents compared with Z: independent (the whole family is one subsection, 4.4, of Z; the four layers are the roadmap's own).

Research link: The headline targets are the `A(p,q)` results of Zhou (2024, Props 4.19, 4.21, Remark 4.22, Theorem 4.25), an instance of constructing modular categories from central quotients of doubles after Laugwitz–Walton; primality of the double factor is Naidu–Nikshych–Witherspoon's criterion. Rests on Z, read, and the README's references.

Scope: mainstream mathematics — headline targets from K. Zhou, arXiv:2403.02643v2, recorded by Crossref as Journal of Algebra 662 (2025) 832–851 (record read; published text not read); notions (doubles, factorizability, centralizers) as in Etingof–Gelaki–Nikshych–Ostrik, AMS 2015, per the README. Author of the source differs from the pull request's author.

## Not verifiable

- The Journal of Algebra text of Z: the publisher's page refuses access; only the Crossref record was read.
- [NNW] and [EGNO] were not opened this round; no sampled target rests on a locator in them beyond what FiniteGroupDoubleSubcategories restates.

## Source issues

- **Error** in Z at equation (4.2), printed p. 24: the source says the R-matrix has coefficient `ω^(jk)` and second leg `y^i z_k x^j`; it should be `ω^(−jk)` and `y^i x^(−j) z_k`, as its own proof of Proposition 4.21 derives; affects a stated result.
- **Gap** in Z at Corollary 4.24 and Proposition 4.21, printed pp. 24–25: the source says the listed relations present the algebras; it should also list `Σ_i Z_i = 1` and `Σ_g e_g = 1`; affects a stated result.
- **Gap** in Z at Proposition 4.19, printed p. 23: the source says the quotient is ribbon, citing only the factorizability corollary; it should give a ribbon element, for example `v=u` since `S²=id`; affects the proof.
- **Gap** in Z at Theorem 4.25, printed p. 27: the source says dimension and Corollary 4.27 suffice; it should also exclude dual group algebra factors, by Lemma 4.26 applied to the dual; affects the proof.
- **Misprint** in Z at Remark 4.22, printed p. 24: the source says `B` is generated by `z_i` for `1≤i≤l`; it should be `1≤i≤q`; affects nothing.
- **Misprint** in Z at the proof of Corollary 4.27, printed p. 27: the source says `x^p=1`; it should be `x^q=1`; affects nothing.

## For the human reviewers

- The README cites only arXiv:2403.02643v2. Crossref has a Journal of Algebra 662 (2025) article by the same author under another title; I could not read it to confirm that it contains the `A(p,q)` subsection.
- The roadmap plans one family of examples from one subsection (4.4) of one paper; whether a single example family merits its own roadmap is yours to decide.
