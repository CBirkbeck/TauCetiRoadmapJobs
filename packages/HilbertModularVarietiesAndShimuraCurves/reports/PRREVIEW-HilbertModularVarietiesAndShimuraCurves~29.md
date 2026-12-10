# Review of HilbertModularVarietiesAndShimuraCurves (pull request #5144 at b1b5dc0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 65 lines changed since `4f8d072`: the rewrite of §R18.2.19 (iv), its proof route, its Checks and its source line, which now state Carayol's congruence relation point by point. No finding: the new statement is the Proposition of Carayol's §10.3 as printed, the reduction to one generator is correct, and the Checks compute. There are two small corrections, one to the description's list of the sections of Carayol read for §R18.2.19 and one to a supplier section number in the needs line of §R18.4.27, and no format note; nothing is left for a human to decide.

## C01 — The description's list of what was read for §R18.2.19 omits three places of Carayol's paper that the section now cites

A reader who checks the section against the description's list of sources finds three locators in the source line that the list does not account for. The description says: "R18.2.19 on Carayol, *Sur la mauvaise réduction des courbes de Shimura*, §§9.4, 10.1–10.4". At this head the source line of §R18.2.19 (line 2760) also cites §1.4.2, p.160, and §1.5, p.161, for the action of `GL₂(O_v)` on column vectors and on `E⁰`, and §4.1.2, pp.182–183, for the elements that preserve each connected component; the first Check rests on them. All three are where the README says they are.

Text that would be right: "R18.2.19 on Carayol, *Sur la mauvaise réduction des courbes de Shimura*, §§1.4.2, 1.5, 4.1.2, 9.4, 10.1–10.4, …". The description may also say in its paragraph on ranges that (iv) is stated point by point, as the Proposition of §10.3 has it, and not as an action on the whole of `(M⊗̄k̄_v)_{A₁}`; its sentence "in the infinite-level form the source proves" remains true as it stands.

## C02 — The gluing step of §R18.4.27 cites §1.7 of IntegralHeckeAndGaloisDeterminants for a reconstruction that its §1.3 states

An implementer who opens the cited section for the step "reconstruct `ρ_T` with §1.7 at the absolutely irreducible residue" (proof route of §R18.4.27, with `§1.7` in its needs line, line 4063) does not find it there. Section 1.7 of that roadmap, "GL reconstruction and generic representation algebras", reconstructs a semisimple representation over an algebraically closed field and builds the generic Cayley–Hamilton representation algebra; neither gives a representation over the local Hecke ring T. The statement used is the Henselian irreducible reconstruction of its §1.3, "Henselian lifting and generalized matrix algebras": a determinant on `A[G]` over a henselian local ring A whose reduction is the determinant of an absolutely irreducible representation is `det ∘ ρ` for some `ρ : A[G] → M_d(A)`, unique up to conjugation. T is complete local, hence henselian, so the hypotheses cover the use.

The change would be `§1.3` for `§1.7` in the gluing step and in the needs line. The line was touched here only in the anchor of another link, and the supplier contract's "Layer 1" already covers §1.3, so this does not block.

## Previous findings

- The previous report (of `4f8d072`) had no finding. Its one small correction, C01 (the description named one README for the conflicts with the broad pull requests), is repaired: the description now reads "Seven of them, all but #4172, also conflict in QuaternionArithmetic, in two places".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §R18.2.19 (iv), the exponent `n(u)=−ord_v([σ])` against the action on `k̄_v` | σ geometric Frobenius, `[σ]=ϖ_v`; its inverse | `n=−1`, σ acts by `a↦a^{1/q}=a^{q^{−1}}`; inverse: `[σ^{−1}]=ϖ_v^{−1}`, `n=+1`, `a↦a^q` | agrees with "acts as σ does, by `a↦a^{q_v^{n(u)}}`" | none |
| (iv), the clause for `n(u)<0` at an arbitrary point | `u=([[a,b],[0,1]],σ)` | `u^{−1}=([[a^{−1},−a^{−1}b],[0,1]],σ^{−1})`, `[σ^{−1}]=a^{−1}`: same form, `n(u^{−1})=−n(u)` | holds | none |
| Proof route: the inertia elements with `b∈O_v` and `g=(diag(ϖ_v^{−1},1),σ^{−1})` generate all u | conjugation by `diag(ϖ_v^{−1},1)` | `diag(ϖ^{−1},1)·[[a,b],[0,1]]·diag(ϖ,1)=[[a,ϖ^{−1}b],[0,1]]`; group of u is `F_v⋊F_v×`, `n=0` part `F_v⋊O_v×=⋃ₖ gᵏ(O_v⋊O_v×)g^{−k}` | holds; n is additive on products | none |
| First Check: an inertia element with `b∈O_v` fixes every Drinfeld basis vanishing on `A₁` | φ with `φ(e₁)=0`, matrix `[[a,b],[0,1]]`, both conventions `v↦gv`, `v↦g^{−1}v` | `φ(ax+by,y)=φ(0,y)=φ(x,y)`; `g^{−1}=[[a^{−1},−a^{−1}b],[0,1]]` gives the same; `det=a=[σ]` | holds (Car86 §1.4.2 uses `g^{−1}v`; §4.1.2 the determinant condition) | none |
| Second Check: `F_{q_v}` on `E_x` is not an isomorphism | `E_x` over `k̄_v`, formal part of height 1 at an ordinary point | relative Frobenius has kernel of order `q_v`; the projection `E_x^{(q)}→E_x` is bijective since `a↦a^q` is on `k̄_v` | holds: `F^{−1}` only on `E⁰` | none |
| Third Check against (ii) and (iv) | a supersingular point | lies on all `ℙ¹(O_v/ϖ_vⁿ)` branches, so on `A₁`; (iv) gives `F^{n(u)}`, as Car86 §11.2, Remark (2) says for `([σ],σ)` | consistent | none |
| The cited `AlgebraicGeometry.Scheme.qPowerFrobenius` | `E_x[ϖ_vᵐ]→Spec κ(x)→Spec k_v` | takes a scheme over a finite field k with `Nat.card k = p^a`, returns `X⟶X`, sections to q-th powers | applies to the finite levels at a point, as line 4471 now says | none |

The rows of the earlier reviews for §§H1.11, H2.10 and for (i)–(iii) of §R18.2.19 stand as in the previous review, of `4f8d072`: the diff changes none of those statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| R18.2.19 | no other roadmap (its needs are §§R18.2.4, R18.2.6, R18.5.19 of this README and six Tau Ceti declarations) | all three headings present; all six declarations present at the pin | yes | no cross-roadmap citation |
| R18.4.19 | ArithmeticGaloisDuality D7.4 | "D7.4 Derived local duality" on main | yes | local invariant, `cd_p(G_v)=2`, admissible coefficients: the local cohomology behind the framed ring's finiteness and count |
| R18.4.19 | LocalGaloisDeformationRings §§1.1, 1.15–1.16 | "1.1 The local framed deformation ring", "1.15 Coefficient rings Λ …", "1.16 Presentation of framed rings over Λ and the cocycle count" | yes | §1.1 represents framed lifts under p-finiteness, supplied there by local class field theory; §1.16 gives `r−s=d²(1+f)` and the fixed-determinant presentation |
| R18.4.19 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28 | heading R07.3.0 "Comparison of period rings and realizations" (the anchor now linked), R07.3.1–R07.3.3, R07.4.13, R07.4.27, R07.4.28 all present on main | yes | semistable equivalence, weak admissibility, potentially semistable representations with descent data and Weil–Deligne types: what the quotient at v above l is defined by |
| R18.3.29 | WeightsInEtaleCohomology R34.6 | "Layer 6: … (R34.6)", whose §6.5 is "Hilbert eigensummands and local monodromy weights", the title the source line quotes | yes | degree `g>1`, Carayol's hypothesis for even g, isotypic part of dimension `2d` with rank-two multiplicity, coefficient descent, compatibility at p: the hypotheses R18.3.29 keeps |
| R18.3.29 | ModularCurvesPartII §§14.1–14.4a | 14.1, 14.2, 14.3, 14.4, 14.4a present | yes | coefficient systems `Sym^{k−2}`, parabolic cohomology, level change: the degree-one classical realization |
| R18.3.29 | AlgebraicModularFormsAndSerreWeights R15.5A.1–R15.5A.2 | that README maps R15.5A.1, R15.5A.2 to its §§6.1, 6.2; both present | yes | rank-two cohomological summand and `ρ_{f,λ}` with arithmetic Frobenius polynomial `X²−λ_pX+ε(p)p^{k−1}`, weight `k≥2` |
| R18.3.29 | ArithmeticGaloisRepresentations §1.6, §1.2, §1.9, §2.4 | "1.6 Lattices and integral models", "1.2 Frames, coefficient extension, operations, Tate twists", "1.9 Reduction and the residual representation", "2.4 Arithmetic Weil–Deligne adapter" | yes | stable lattice for compact Γ, duals and twists, residual representation, Frobenius-semisimplified Weil–Deligne parameter |
| R18.3.29 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28 | heading R07.3.0 "Comparison of period rings and realizations" (the anchor now linked), R07.3.1–R07.3.3, R07.4.13, R07.4.27, R07.4.28 all present on main | yes | the weakly admissible module of clause (c): kernel of N as the only stable line; potential semistability with descent data |
| R18.4.27 | ArithmeticLocallySymmetricSpaces ALS.5b.1, ALS.5a–ALS.5b | "Layer ALS.5a", "Layer ALS.5b", "ALS.5b.1 Betti, de Rham and relative Lie algebra cohomology in characteristic zero" | yes | characteristic-zero comparison for neat level and algebraic coefficients, duality and Hecke adjoints; the topological hypotheses are kept in R18.4.27 |
| R18.4.27 | AutomorphicSpectralTheory §§4.5–4.7 | "4.5 Finite multiplicity in the discrete spectrum" (the anchor linked), 4.6, 4.7 | yes | §4.7 is the cocompact case: discrete sum with finite multiplicities, as the compact curve needs |
| R18.4.27 | GL2AutomorphicRepresentationsAndTransfer §§R16.2.13, R16.4.5, R16.6.3 | "R16.2.13 The explicit archimedean GL₂ cases", "R16.4.5 Cohomological rationality and coefficient fields", "R16.6.3 Hilbert cohomological algebraic weights" (the anchor linked) | yes | discrete series at the split real place, coefficient field of π, weight representation `⊗Sym^{k_τ−2}⊗det^{m_τ}` at `k_τ=2` |
| R18.4.27 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.0–R07.3.3, R07.4.13, R07.4.27–R07.4.28 | heading R07.3.0 "Comparison of period rings and realizations" (the anchor now linked), R07.3.1–R07.3.3, R07.4.13, R07.4.27, R07.4.28 all present on main | yes | semistability over L′ with weights {0,1} at each characteristic-zero point |
| R18.4.27 | IntegralHeckeAndGaloisDeterminants §4.1, §1.7, §3a.1 | "4.1 Uniqueness and gluing of continuous determinants", "1.7 GL reconstruction and generic representation algebras", "3a.1 GLₙ Hecke polynomials and Frobenius conventions" | §4.1 and §3a.1 yes; §1.7 no | the reconstruction over the local ring T at an absolutely irreducible residue is the Henselian irreducible reconstruction of §1.3; see C02 |
| R18.4.27 | Chebotarev (completed), Layer 10 | "Layer 10: Dirichlet-density Chebotarev" | yes | density of Frobenius classes, for uniqueness and compatibility between levels |

- Source locators checked against the text, 9: Car86 §1.4.2 (p.160, Car86 line 334), §1.5 (p.161, line 365), §4.1.2 (pp.182–183, line 974), §§9.4.3–9.4.4 (p.208, line 1888), §10.1 (pp.209–210, line 1920), §10.3 Proposition, Variante and Remark (pp.210–211, line 1972; the page image read to tell the normalised form from the reduced one: the Proposition is the normalised one, as the README says), §10.4 (pp.211–212, line 2001); Car86a §§1.6.1–1.6.4 (pp.416–417, Car86a line 318), which states the relation for the action on the whole subscheme, as the README's source line says.
- Library declarations opened at the pin, 6: `AlgebraicGeometry.Scheme.qPowerFrobenius` (`TauCeti/AlgebraicGeometry/Frobenius/Iterate.lean`), `TauCeti.ClassFieldTheory.geometricArtinMap` and `range_geometricArtinMap` (`Local/GeometricArtinMap.lean`), `injective_geometricArtinMap` (`LocalExistence/ArtinMap.lean`), `WeilGroup` (`WeilGroup/Basic.lean`), `mem_range_artinMap_iff` (`WeilGroup/ArtinMap.lean`).
- The three changed links to FiniteFlatGroupsAndIntegralPadicHodgeTheory resolve: its heading is "R07.3.0 Comparison of period rings and realizations", whose anchor is the one now linked.
- Cross-roadmap citations resolved on main, 14, in the three needs lines whose link changed (§§R18.4.19, R18.3.29, R18.4.27): every cited section exists; 13 state what is used, one section number is off (C02).
- The seeded sample: the one target in a changed passage is the Theorem of §R18.2.19, checked as above.
- Description against the head: twelve sections in six READMEs, no other file in the diff against the base; #3925 still merges cleanly with this head (trial merge); #4172 still adds its unit on the algebraic-character tensor at the end of Layer AG2.0 (read at its head, not merged).
- Dependency check: `depcheck: 31 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged, declares nothing): exit 0, no output. The automatic checks all passed.

Overlap check: read CompletedCohomologyAndLocalGlobalCompatibility, SerreWeightAndLevelOptimisation, AutomorphicGaloisRepresentations; nothing shared with §R18.2.19 (as at `4f8d072`; no other roadmap cites or states the congruence relation).

Source independence: changed passages only; 5 passages compared with 2 sources (the statement of (iv), the proof route, the first and third Checks against Car86 §§10.1, 10.3, 10.4, 11.2; the source line against Car86a §1.6.4), none shared beyond the one-sentence statement the mathematics forces; largest share in the changed passage Car86, 7 of 8 locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: §H2.10 is the Deligne–Ribet (1980) irreducibility theorem behind their q-expansion principle, on the Deligne–Pappas (1994) model at every prime; §R18.2.19 is Carayol's (1986) congruence relation for Shimura curves, the input to his Galois representations of Hilbert modular forms. This rests on the README's sources [DR80], [DP94], [Car86], [Car86a].

## Not verifiable

- The description's claim that #4172 conflicts with this head in AutomorphicGaloisRepresentationsPartII was not tested by a merge (its head was not at hand); its README was read and still adds a unit where this pull request does.

## Source issues

- none

## For the human reviewers

- none
