# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #5277 at 7dd32de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 76 changed lines since `9c39f15`. It checked the three added units, §1.4 (differential scalars and fields of definition), §1.6 (the endomorphism ring at `j=0`) and §4.6 (theta newforms of CM curves over their CM field), and the added list lines, against the pinned Tau Ceti and Mathlib, the nine supplier sections they cite on `main`, and BT §3.1. Accepted: every statement, proof step and Check was recomputed and holds, and there is no finding. One small correction (a consumer sentence that is ahead of the consumer's text) and two format notes on untouched text do not block; nothing is left for a human to decide.

## C01 — The consumer sentence says CMRankZeroConverse uses §§1.6 and 4.6, but that roadmap does not cite them yet

In Downstream consumers (README line 754) the added sentence reads "CMRankZeroConverse §6.3 uses §1.6 for the cube-sum curves over `ℚ(ζ₃)`, and its §§4.1–4.2 use §4.6 …". A reader who opens CMRankZeroConverse at this head finds no citation of either section: its §§4.1, 4.2 and 6.3 still name the two statements as supplier gaps declared on this roadmap, and this pull request does not change that folder. The two contracts there (the `j=0` endomorphism ring over a field containing `ζ`, with `(x,y)↦(ζx,y)`; the two theta newforms and `M_{f_ψ}(1)⊗L≅Ind η̄` without descent to `ℚ`) are exactly what §1.6 and §4.6 state, so the sentence is right about which statements are needed, and the description says the consumer is re-pointed by a later change. The sentence becomes exact when that happens; until then it would read true as "§1.6 states what CMRankZeroConverse §6.3 needs for the cube-sum curves …, and §4.6 what its §§4.1–4.2 need". Either wording is acceptable; no statement is affected.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "Which we call the CM Serre tensor", or dropping the code font, would do. The change leaves this as it was.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158 (§1.2): three sentences use a target's title as a lower-case noun phrase

"a non-galois quartic CM type and its reflex supplies …", "the conductor-three Gaussian order is the actual subring …" and "The injectivity argument of serre tensoring by a CM ideal applies" would read correctly with the title quoted or capitalised as in its heading. Unchanged by this pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.4(1): `[·]` injective ring map, independent of `ω` | `y²=x³−x`, `α=(−x,iy)`; `ω↦cω`; Frobenius over `𝔽_p` | `(iy)²=−y²=(−x)³−(−x)`; `α^*ω=−dx/(2iy)=iω`; both sides scale by `c`; `d(x^p)=0`, map nonzero | Pass; char 0 needed | None |
| 1.4(2): `[ᵍα]=g([α])` | complex conjugation on `α` | `ᵍα(x,y)=g(−x̄,iȳ)=(−x,−iy)=−α`; `[−α]=−i=g(i)` | Pass | None |
| 1.4(3): descends to `K′` iff `[α]∈K′` | `α` over `ℚ`, `ℚ(i)`; `[n]`; `α=0` | `i∉ℚ`; `i∈ℚ(i)`; `[n]=n`; `[0]=0∈K′`, `0` descends | Pass | None |
| 1.4(4): `g(T)=T`, kernel `G_{KT}` | `T=ℚ(i)`, `K=ℚ`, `ℚ(i)`, `ℚ(√2)` | kernel index 2, 1, 2; outside it `i↦−i`, action `α↦−α` on `α` above | Pass | None |
| 1.6: model and `ρ_ζ` | `j=6912a₄³/(4a₄³+27a₆²)`; `u=ζ` | `a₄=0`; `Δ=−432a₆²≠0`; `a₆′=ζ⁻⁶a₆=a₆`; `(ζ⁻²x,ζ⁻³y)=(ζx,y)`; `d(ζx)/(2y)=ζω` | Pass | None |
| 1.6: `End(E_k̄)=ℤ[ρ_ζ]`, defined over `k` | degree argument; `y²=x³+1` over `ℚ(ζ)`, `ℚ` | `ℚ(ζ,[α])` has all elements of degree ≤2, so degree 2, `=ℚ(ζ)`; integers `ℤ[ζ]`; over `ℚ`: `a+bζ∈ℚ⇔b=0` | Pass | None |
| 1.6 Checks | 2-torsion and fixed points on `y²=x³+1` | `x³=−1`: `−1→−ζ→−ζ²`; fixed: `O,(0,±1)`, 3 points, `N(1−ζ)=3`; `ρ_ζ²=(ζ²x,y)` | Pass | None |
| 4.6(1): infinity type, `D₂`, level | `ψ((α))=α` for `α≡1`; `y²=x³−x`, `f(ψ)=(1+i)³` | `ψ_∞=z⁻¹`, `ψ^u_∞=z⁻¹\|z\|=(z/\|z\|)⁻¹`; `\|ϖ_v\|^{1/2}=N(v)^{−1/2}`; level `4·8=32` | Pass | None |
| 4.6(1): `L(f_ψ,s)=L(ψ,s)`, `a_ℓ` | R17.4.16 with R16.5.3 at `k=2`; `ℓ=5,7` | `L(s,π)=L(ψ,s+1/2)=L(f,s+1/2)`; `(−1+2i)/(2+i)=i`, `−2+2i=i(2+2i)`; `a₅=−2=6−8`; `#A(𝔽₇)=8`, `a₇=0` | Pass | None |
| 4.6(2): `η̄=η^∨(1)`, `M_{f_ψ}⊗L≅Ind η^∨` | good `v∤p`; split and inert `ℓ` | `j(ψ(v)ψ̄(v))=N(v)`; geometric trace on `Ind η^∨`: `j(ψ(𝔩))+j(ψ(𝔩̄))=ι⁻¹(a_ℓ)`, inert `0` | Pass | None |
| 4.6(2): twists and sum; Check 2 | `Ind η^∨⊗χ_cyc`; determinants | `Ind(η^∨χ_cyc)=Ind η̄`; `Ind η⊕Ind η̄=Ind(V_p⊗L)`; determinant ratio `χ_cyc²` | Pass | None |
| 4.6 with a model over `ℚ` against §4.2 | `y²=x³−x` | `ψ̄=ψ∘c`, `f_ψ̄=f_ψ`, `Ind η≅Ind η̄`; agrees with §4.2's `Ind ψ_l` | Pass | None |
| Line 754, consumer sentence (C01) | CMRankZeroConverse §§4.1, 4.2, 6.3 at this head | 0 citations of §1.6 or §4.6; two declared contracts, matching §§1.6 and 4.6 clause by clause | Ahead of the consumer | C01 |
| `canonicalGrossExistence` (headline, unchanged) | `D=−3,−4,−7,−8,−20` | right side F, F, T, T, F | Pass | None |
| `classPolynomialHeightBound` (headline, unchanged) | `D=3`, `D=4` | `e^{π√3}+2114.567≈2345.3≥0`; `e^{2π}+2114.567≈2650.1≥1728` | Pass | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R16.2.13 | yes, `main` | yes: `Ind((z/\|z\|)^m)` gives `D_{m+1}` for `m≥1` | exponent `−1` is the conjugate character, same induction |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R16.3.5 | yes, `main` | yes: `c(π)=a(r_π,N_π)` for generic `π` | components of a cuspidal class are generic |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R16.5.3 | yes, `main` | yes: `L(s,π_f)=L_f(s+(k−1)/2)` with bad factors | — |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R16.6.1 | yes, `main` | yes: newform and cusp class of conductor `N`, `π_∞=D_k`, with inverse | `χ(−1)=(−1)^k` holds at `k=2` |
| §4.6 | GL2AutomorphicRepresentationsAndTransfer §R17.4.16 | yes, `main` | yes: local parameters, central character, cuspidal iff `θ≠θ^σ`, `L_F(AI θ)=L_K(θ)` | — |
| §4.6 | AutomorphicGaloisRepresentations §1.5 | yes, `main` | yes: rank-two newform realisation, geometric Frobenius | — |
| §4.6 | ArithmeticGaloisRepresentations §3.5 | yes, `main` | yes: induction and the conductor–discriminant formula | — |
| §4.6 | ArithmeticGaloisRepresentations §5.1 | yes, `main` | yes: density of Frobenius elements | — |
| §4.6 | ArithmeticGaloisRepresentations §5.3 | yes, `main` | yes: recognition on a dense subset | — |

- Source locators read against the text: 1. BT §3.1, proof of Theorem 1.1, page 6 of the seven-page preprint (BT lines 253–261): the two CM newforms of `ψ` and `ψ̄`, Hecke field inside `K`, `L(s,E/K)=L(s,f)L(s,f̄)`, descent to `ℚ` as a special case. BT §2.2.5 (lines 199–206) fixes infinity type `(1−k,0)`, agreeing with `(−1,0)`. The Galois comparison of part 2 is not in BT; the unit derives it from the cited sections.
- Library declarations opened at the pin: 15. Tau Ceti, under `AlgebraicGeometry/EllipticCurve/Isogeny/`: `InvariantDifferential.lean` (2), `Hom/Differential.lean` (2), `Galois.lean`, `Descent.lean`, `Hom/Geometric.lean`, `Hom/BaseChange.lean`, `Hom/Ring.lean`, `Dual/Degree.lean`; Mathlib: `FieldTheory/Galois/Infinite.lean`, `AlgebraicGeometry/EllipticCurve/NormalForms.lean` (2), `FieldTheory/PrimitiveElement.lean`, `NumberTheory/NumberField/Cyclotomic/Basic.lean`. Names and namespaces are as the README writes them.
- Duplication: the pinned Tau Ceti has the Gaussian action on `y²=x³+a₄x` (`Hom/ComplexMultiplication.lean`) but no differential-scalar ring map, no field-of-definition criterion and no `j=0` action. §4.2's existing induction unit is for curves over `ℚ`; §4.6 is the case with no model over `ℚ`.
- Cross-roadmap citations resolved: the 9 above; EllipticCurveModularityTotallyReal §4.3 cites §1.4, part 4, at this head; CMRankZeroConverse as in C01.
- Automatic checks: all passed. `Suggested.lean` is unchanged since the merge base and elaborates with `sorry` warnings only (lines 72 and 95); the 5 elaborated signatures agree with the README and lose no binder. Dependency check output: `depcheck: 30 roadmaps, 154 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The README as a record: no heading or item removed or renumbered; old lines 593 and 754 only grow at their ends; the new units end Layers 1 and 4. The added text holds no gap wording, HTML comment or hidden character. Nothing changes outside the pull request's listed folders.
- Previous review: its C01 (the description's reason for skipping id 1.5) is repaired, since the description now says "or as another roadmap's section number". Its N01 and N02 are not repaired, lie in untouched text, and stand here as N01 and N02. The description gives the order against the open pull request that conflicts in this README.
- Overlap check: read NonordinaryCMSpecialValues, ComplexMultiplicationAndExplicitReciprocityPartII, ImaginaryQuadraticClassNumber; nothing shared with §§1.4, 1.6 and 4.6.

Source independence: changed passages only; 3 passages compared with 1 source (the §4.6 statement and its proof sketch against BT p.6, the normalisation against BT §2.2.5), none shared beyond the forced formula `L(ψ,s)L(ψ̄,s)`; §§1.4 and 1.6 cite no source. Largest share MilneCM, 18 of 74 locators by the earlier count; arrangement not compared, since the diff adds no layer.

Research link: §4.6 is the step of Burungale–Tian (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1) from a CM curve over `K` to two theta newforms for the rank-zero `p`-converse; Layers 2–3 state explicit Shimura reciprocity. Rests on the README's References and on BT, read at p.6.

## Not verifiable

- The locators of the sampled targets outside the change (0.1, 0.2, 1.2, 2.1, 2.3, 2.4, 3.1, 3.3, 4.1–4.3, 5.1, 5.2, 5.5) were not re-read: this review covers the changed passages, and the one sampled target inside the change, 1.6, cites no source.

## Source issues

- none

## For the human reviewers

- none
