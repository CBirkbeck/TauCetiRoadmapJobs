# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at 329dc8e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 76 changed lines since `9c39f15`. It checked the added units §1.4 (differential scalars and fields of definition), §1.6 (the endomorphism ring at `j=0`) and §4.6 (theta newforms of CM curves over their CM field), and the four added list lines, against the pinned Tau Ceti and Mathlib, the nine supplier sections they cite on `main` and BT §3.1. Accepted: every statement, proof step and Check was computed and is true, and there is no finding. One small correction (the description's reason for skipping id 1.5) and two format notes on untouched text, left from the previous review, do not block, and nothing is left for a human to decide.

## C01 — The description's reason for the gaps in the new numbering does not fit the example it gives

The description says the skipped number "already occurs in the same README inside a source locator", and its example is that §1.4 is followed by §1.6. A reader who looks for 1.5 in a source locator will not find it. At the merge base, 1.5 occurs on 12 lines of the README. Every one is a citation of another roadmap's section: AutomorphicGaloisRepresentations §§1.5 and 7.3, NeronModelsAndSemistableAbelianVarieties §§1.5, 1.8, and ModularCurvesPartII §§1.1–1.5. None is in a source locator. The other skipped numbers (1.3, 4.4, 4.5) do occur in the KS and Streng locators. Text that would be right: "a number that the README already writes in a citation, of a source or of another roadmap's section, was skipped".

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposal for a declaration. You could write "which we call the CM Serre tensor", or drop the code font. This is the previous review's N01, and the change leaves it as it was.

## N02 — Untouched text: README, lines 79 (§0.2), 107 (§0.2, *Concrete input API*) and 158 (§1.2): three sentences use a target's title as a lower-case noun phrase

These are "a non-galois quartic CM type and its reflex supplies …", "the conductor-three Gaussian order is the actual subring …" (which starts after a full stop) and "The injectivity argument of serre tensoring by a CM ideal applies". Each would read correctly with the title quoted or capitalised as in its heading. This is the previous review's N02, unchanged.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.4(1): `[·]` is an injective ring map, independent of `ω` | `y²=x³−x`, `α=(−x,iy)`; `α²`; `ω↦2ω`; `𝔽_p` Frobenius | `α^*ω=d(−x)/(2iy)=iω`; `α²=[−1]`, `i²=−1`; scalar unchanged; `d(x^p)=0` with the map nonzero | Pass; char 0 needed | None |
| 1.4(2): `[ᵍα]=g([α])` | complex conjugation on the `α` above | `ᵍα=(−x,−iy)=−α`; `[ᵍα]=−i=g(i)`; left action: `ᵍʰα=ᵍ(ʰα)` | Pass | None |
| 1.4(3): defined over `K′` iff `[α]∈K′` | `α` over `ℚ` and `ℚ(i)`; `[n]`; `α=0` | `i∉ℚ`: not over `ℚ`; `i∈ℚ(i)`: defined there; `[n]=n∈K`; `[0]=0` descends | Pass | None |
| 1.4(4): kernel `G_{KT}`; the action outside it is nontrivial | `T=ℚ(i)`; `K=ℚ`, `ℚ(i)`, `ℚ(√2)` | kernels `G_{ℚ(i)}` (index 2), `G_K` (`KT=K`), `G_{ℚ(√2,i)}` (index 2, `i↦−i`) | Pass | None |
| 1.6: short model, `ρ_ζ`, scalar | `j=6912a₄³/(4a₄³+27a₆²)`; `u=ζ`, `r=s=t=0` | `j=0⇒a₄=0`; `Δ=−432b²≠0`; `a₆′=ζ⁻⁶b=b`; point `(ζ⁻²x,ζ⁻³y)=(ζx,y)`; `ρ^*ω=ζω` | Pass | None |
| 1.6: `End(E_k̄)=ℤ[ρ_ζ]`, all defined over `k` | `y²=x³+1` over `ℚ(ζ)` and over `ℚ` | `ζ²+ζ+1=0`; `ker(1−ρ)={O,(0,±1)}`, `N(1−ζ)=3`; over `ℚ`, `a+bζ∈ℚ⇔b=0`, so `End_ℚ=ℤ` | Pass | None |
| 1.6: degree step | every element of `ℚ(ζ,[α])` is `r/n`, `r` quadratic integral | degree ≤2 and contains `ℚ(ζ)`, so equal; integers `ℤ[ζ]` (Mathlib, `p=3`) | Pass | None |
| 4.6(1): level, `D₂`, central character | `y²=x³−x`, `K=ℚ(i)`, `D_K=−4`, `f(ψ)=(1+i)³` | level `4·8=32`, the curve's conductor; `ψ^u_∞=z⁻¹\|z\|=(z/\|z\|)⁻¹`, `Ind≅Ind(z/\|z\|)=D₂`; `ω_∞=sgn·sgn=1` | Pass | None |
| 4.6(1): conductor by ArithmeticGaloisRepresentations §3.5(c) | inert, ramified and split `ℓ` | `2a(θ)`, `v_ℓ(D_K)+a(θ)`, `a(θ_w)+a(θ_w′)`; at `2`: `2+3=5`, `2⁵=32` | Pass | None |
| 4.6(1): `L(f_ψ,s)=L(ψ,s)`, `a_ℓ` | R16.5.3 at `k=2` with R17.4.16; `ℓ=5,7` | `L(ψ,s+1/2)=L(f,s+1/2)`; `a₅=(−1+2i)+(−1−2i)=−2=6−8`; `a₇=0`, `#A(𝔽₇)=8` | Pass | None |
| 4.6(2): `η̄=η^∨(1)` | good `v∤p` | `η(Frob_v)η̄(Frob_v)=j(ψ(v)ψ̄(v))=N(v)=χ_cyc(Frob_v)` | Pass | None |
| 4.6(2): `M_{f_ψ}⊗L≅Ind η^∨` | split `ℓ=𝔩𝔩̄`, inert `ℓ`; polynomial of AutomorphicGaloisRepresentations §1.5 | geometric trace `j(ψ(𝔩))+j(ψ(𝔩̄))=ι⁻¹(a_ℓ)`; det `j(ψ(𝔩)ψ(𝔩̄))=χ(ℓ)ℓ`; inert trace `0` | Pass | None |
| 4.6(2): twist, last isomorphism, Check 2 | `Ind η^∨⊗χ_cyc`; Hodge–Tate weights | `=Ind(η^∨χ_cyc)=Ind η̄`; determinant ratio `χ_cyc²`; weights `{−1,0}` against `{0,1}`, so `Ind η^∨` is not a summand | Pass | None |
| 4.6 when `A` has a model over `ℚ` | `y²=x³−x` | `ψ̄=ψ∘c`: `Ind η≅Ind η̄`, `f_ψ̄=f_ψ`; `M_f≅V_p(A)^∨`, as in §4.2 | Pass | None |
| Added list line 940 (four R16 contracts) | R16.2.13, R16.3.5, R16.5.3, R16.6.1 on `main` | each states what the line says; R16.6.1's "Inverse" bullet gives the bijection | Pass | None |
| `canonicalGrossExistence` (headline, unchanged) | `D=−3,−4,−7,−8,−20` | right side F, F, T, T, F; `ζ₃` and `i` break the sign law | Pass | None |
| `classPolynomialHeightBound` (headline, unchanged) | `D=3`, `D=4` | `M≈2345.33≥\|j(ρ)\|=0`; `M≈2650.06≥1728` | Pass | None |
| Description, skipped id 1.5 (C01) | token search at the merge base | `1.5`: 12 lines, all other roadmaps' sections, 0 source locators; `1.3`, `4.4`, `4.5` in KS and Streng locators | Description inexact | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R16.2.13 | yes, `main` | yes: `Ind((z/\|z\|)^m)` gives `D_{m+1}`, `m=1` | §4.6's exponent `−1` is the conjugate character, with the same induction |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R16.3.5 | yes, `main` | yes: `c(π)=a(r_π,N_π)` for generic `π` | local components of a cuspidal representation are generic |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R16.5.3 | yes, `main` | yes: `L(s,π_f)=L_f(s+(k−1)/2)`, bad factors included | — |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R16.6.1 | yes, `main` | yes: newform ↔ cusp class, conductor `N`, `π_∞=D_k`, inverse maps | needs `χ(−1)=(−1)^k`, which holds here |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.16 | yes, `main` | yes: local parameters, central character, cuspidal iff `θ≠θ^σ`, `L_F(AI θ)=L_K(θ)` | — |
| §4.6 | AutomorphicGaloisRepresentations §1.5 | yes, `main` | yes: cohomological `M_g`, geometric polynomial `X²−a_pX+ψ(p)p^{k−1}` | — |
| §4.6 | ArithmeticGaloisRepresentations §3.5 | yes, `main` | yes: `a_K(Ind V)=δ(L/K)dim V+f·a_L(V)` | — |
| §4.6 | ArithmeticGaloisRepresentations §5.1 | yes, `main` | yes: density of Frobenius elements | — |
| §4.6 | ArithmeticGaloisRepresentations §5.3 | yes, `main` | yes: trace recognition, `n!` invertible | — |

- Source locators: 1 read against the text. BT §3.1, proof of Theorem 1.1, printed p.6 (BT lines 253–261), gives the two CM newforms of `ψ` and `ψ̄` with Hecke field inside `K`, and `L(s,E/K)=L(s,f)L(s,f̄)` for a curve over `K` (line 260 treats descent to `ℚ` as a special case). BT §2.2.5, p.5, fixes infinity type `(1−k,0)`, which agrees with §4.6's `(−1,0)`.
- Library declarations opened at the pin: 16. In Tau Ceti: `Isogeny/InvariantDifferential.lean`, `Hom/Differential.lean`, `Galois.lean`, `Descent.lean`, `Hom/Geometric.lean`, `Hom/BaseChange.lean`, `Hom/Ring.lean`, `Dual/Degree.lean`. In Mathlib: `FieldTheory/Galois/Infinite.lean`, `EllipticCurve/NormalForms.lean`, `EllipticCurve/VariableChange.lean`, `FieldTheory/PrimitiveElement.lean`, `NumberField/Cyclotomic/Basic.lean`. 14 of them were elaborated with `#check`. `GeometricEnd` and `mul_self_eq_polar_smul_sub_degree` were read in the source, because their object files are not built. The pinned Tau Ceti has no differential-scalar ring map and no `j=0` action.
- Cross-roadmap citations resolved: the 9 in the table above, plus the two consumer lines. At this head EllipticCurveModularityTotallyReal §4.3 cites §1.4. At this head CMRankZeroConverse §§4.1 and 6.3 carry the contracts that §4.6 and §1.6 state; they were compared clause by clause and match.
- Automatic checks all passed. `Suggested.lean` and the manifest are unchanged since the merge base. `Suggested.lean` elaborates with `sorry` warnings only, at lines 72 and 95. `#check` signatures: 5 declarations, as in the README, no binder lost. Dependency check: `depcheck: 31 roadmaps, 155 edges, 0 problem(s)`; there is no UPWARD, CYCLE or `moved:` line.
- The README as a record: no heading or item is removed or renumbered. Old lines 593 and 754 only grow at their ends. The units are placed at the ends of Layers 1 and 4, and the skipped ids 1.3, 1.5, 4.4 and 4.5 are tokens the README writes. The pull request changes nothing outside its listed folders. The added text holds no gap, HTML comment or hidden character.
- Previous review (of an earlier pull request's head): its C01 is repaired, since none of the three labels occurs. Its N01 and N02 are not repaired; they lie in untouched text and appear here as N01 and N02. The other open pull request that changes this README conflicts with this one on line 593. The description states the order of merging, so no remark is needed.
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, ImaginaryQuadraticClassNumber; nothing shared with §§1.4, 1.6, 4.6. Also read: ArithmeticStatisticsPartVII (earlier; `[α]^*ω=ι(α)ω` only for `End_F(E)=O_K`, a special case of §1.4, owned here); AdelicImagesAndModularCurves §3.4 and EllipticCurveModularity (later; the criterion in passing); HilbertModularForms §9.3 (excludes `F=ℚ`); AutomorphicGaloisRepresentations §3.15 (owns the generic induced representation of a CM form; §4.6 owns its identification with the Tate character of `A`). No object has two owners.

Source independence: changed passages only. 3 passages compared with 1 source (the §4.6 statement and its proof sketch against BT p.6, and the normalization against BT p.5): no shared run beyond the forced formula `L(s,ψ)L(s,ψ̄)`. §§1.4 and 1.6 cite no source and are derived from library declarations. Largest share of the README's locators: MilneCM (18 of 74, by the previous review); the change adds one BT locator. Arrangement not compared, since the diff adds no layer.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) that passes from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse. Layers 2–3 state Streng's explicit Shimura reciprocity. This rests on the README's References and on BT, read at p.6.

## Not verifiable

- The locators of the sampled targets outside the change (0.1, 1.1, 1.2, 2.2, 2.3, 4.1–4.3, 5.1–5.5) were not re-read. This review covers the changed passages; §§4.1 and 4.2 were checked only for consistency with §4.6.

## Source issues

- none

## For the human reviewers

- none
