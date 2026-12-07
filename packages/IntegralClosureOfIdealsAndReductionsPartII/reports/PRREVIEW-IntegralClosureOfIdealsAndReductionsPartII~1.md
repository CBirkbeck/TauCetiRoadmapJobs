# Review of IntegralClosureOfIdealsAndReductionsPartII (pull request #4686 at 740a0cb)

**Verdict:** accepted

**Summary.** Accepted, with no findings. Every sampled locator was checked against its source: Huneke–Swanson with its errata, Lejeune-Jalabert–Teissier, Lipman, Temkin and the Stacks project. The README corrects several printed statements (HS 5.2.4, 6.8.3–6.8.4, 8.6.6, 10.2.2, 10.2.4, 10.4.2–10.4.3, B.4.6), and each correction is right: I recomputed the README's own counterexample in every case. There are two small corrections and no format notes, none blocking: the Carathéodory step in the route of 6.4 (c) cites a Mathlib lemma that is too weak for it, and a sentence of the description announces a list of dependencies that it never gives. The human reviewers have a few facts to note, chiefly that the base roadmap is still another author's open pull request.

## C01 — The route of 6.4 (c) cites Mathlib's `convexHull_eq_union` for its Carathéodory step, but that lemma is the affine form, which is too weak at the threshold `n = d`

An implementer who takes the route at its word cannot get the step from the cited declaration. At the pin, `convexHull_eq_union` (`Mathlib/Analysis/Convex/Caratheodory.lean`) writes a point of a convex hull through an affinely independent subset, which in `ℝ^d` may have `d + 1` points. Take `n = d` with coefficients summing to `d` over `d + 1` exponents: every coefficient can be `d/(d + 1) < 1`, so no generator can be split off. For `d = 2` that is three coefficients equal to `2/3`. The step needs the conic form that the errata states as the new Theorem A.2.1: at most `d` linearly independent exponents, with the coefficient sum not decreased. Equivalently, a basic optimal solution of "maximise `Σ bᵢ` subject to `Σ bᵢvᵢ ≤ c`, `b ≥ 0`" has at most `d` nonzero coefficients.

The smallest repair is to state that conic form as a step of 6.4 (c), with the errata's Theorem A.2.1 as its locator, in the route at line 380. Then either drop `convexHull_eq_union` from that route and from the Mathlib supplier contract (line 1919), or keep it there described as the affine form it is.

## C02 — The description's "Dependencies" sentence announces a list of the cited roadmaps that it never gives

A reader of the description cannot tell which roadmaps on main this one consumes. The sentence reads "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." No list follows. Either list the suppliers on main after it, or delete it and keep the merge-order paragraph. The suppliers are DeformationAndDerivedPatchingAlgebra §§3.11–3.13 and its Part II §K3.6, PadicLocalLanglandsForGL2Qp §0.5, SchemeAndStackFoundations §§0.7a, 0.16, 0.17, 0.20, 0.21, 4.13, GroebnerGeometry §4.2, LogicAndDefinabilityInNumberTheoryPartII §6.3, ClassicalAdicEtaleCohomology §5.3 and AdicSpacesPartIII §R2.10.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 5.1 laws, colon (HS 1.1.1, 1.1.3, 1.3.2) | `k[x,y]`, `I=(x²,y²)`, `J=m`; `k[ε]/ε²` | `I:J=m²` closed; `Ī:J=m²:m=m`; `0̄=(ε)` | holds; strict colon inclusion as Checked | none |
| 5.2 localization, `R_red` (HS 1.1.4, 1.1.5) | `k[x,ε]/(ε²,εx)`, `I=(x²)` | `R_red=k[x]`, `(x²)` closed, preimage `(x²,ε)=Ī` | holds | none |
| 5.4 principal, invertible (HS 1.5.2, 2.1.14; Temkin A.1.1) | cusp `(t²)`; `xI` in `k[x,y]`; `J̄=tR` | `t³∈(t²)‾∖t²R`; `(xI)‾=(x³,x²y,xy²)`; `J=tJ′`, `J′=R` | holds; normality needed | none |
| 6.1 graded closure (HS 2.3.2, Ex. 2.3.3) | char 2, `k[X]⊆k[X,Y,Z]/(X³+Y²+Z²)` | `(Y+Z)²=X³`; `Y`, `Z` transcendental over `k(X)` | holds; `ℤ/2` grading fails | none |
| 6.5 closure in fractions (HS 5.2.4) | `k[ε]/ε²`, `I=0`; `k[s²,s³]`, `I=s²R` | printed formula adds `εt` outside `Q(R)=R`; degree one `s²k[s]∋s³∉I` | correction to domains right | none |
| 7.6 `v̄_I` (LJT 0.2.1–0.2.4; HS 6.9.1–6.9.3) | `k[x]`, `I=(x²)`; `ℤ[X^{ℝ≥0}]`; `I=0`; `r=0` | `ord(xⁿ)=⌊n/2⌋`, `v̄=1/2`; `v̄(X^λ)=λ`; `v̄_0(x≠0)=0`; `v̄(0)=∞` | holds | none |
| 9.1 reductions (HS 1.2.4, 8.1.1–8.1.11) | `k[X_i]/(X_i^i)`, `J=0`; `(x⁴,y⁴)⊆m⁴`; Ex. 8.1.11 | `X_{n+2}^{n+1}≠0` in `I^{n+1}`; `(x⁴,y⁴)m⁴=m⁸`; Ass differ | holds | none |
| 9.3 superficial (HS 8.5.1–8.5.7) | `𝔽₂[[X,Y]]/(XY(X+Y))`; `x` in `k[x]` | no superficial element; `(xⁿ⁺¹):x=(xⁿ)`; bound `n≥m+c` | holds | none |
| 9.5 `R(X)` (HS 8.4.2) | `𝔽₂[[x,y]]/(xy(x+y))` | `x+Xy` coprime to `xy(x+y)` as `X∉{0,1}`; `ℓ=1` on both sides | holds | none |
| 11.4 Nagata finiteness (Stacks 0334, 03GH) | `k[ε]/ε²`, `I=0`; `ℤ[x]`, `I=(2x)` | closure contains every `εtⁿ`, not finite; `(Iⁿ)‾=Iⁿ`, `k=0` | holds; reducedness needed | none |
| 12.1 Rees set, uniqueness (HS 10.1.1–10.1.6, errata) | `I=0` in a domain; `I=R`; `{v,v²}⊆S` | any one DVR works for `0`; `∅` for `R`; duplicate excluded by irredundancy | holds; Lean matches README | none |
| 12.3 `v̄` through Rees valuations (HS 10.1.5) | `(x²,xy)`; `k[x,y]/(xy)`, `I=(x)`; `(x²)`, `p=1`, `q=2` | `min(1,½)=½`; `min(∞,1)=1`, `v̄(y)=0`; `2≥2`, swapped `1≥4` fails | holds | none |
| 12.6 centres, Burch, McAdam (HS 10.4.1–10.4.2, 5.4.6–5.4.7) | `k[x,y]`, `I=(x)`, `P=(y)`; `I=R`; `k[[x,y,z]]/(xy,xz)`, `I=(x+y)` | `ℓ(R_P)=1=dim` but centre `(x)`; `Ass(0)=∅`; `m` associated, `ℓ=1<2` | corrections `P⊇I`, `I` proper right | none |
| 12.8 products (HS 10.4.5–10.4.9, Ex. 10.4.6) | `I=(X,Y)`, `J=(X,Z)` in `k[X,Y,Z]` | `v₁(IJ)=v₂(IJ)=1=v(X)`, `X∉m²`; facets `a+b=1`, `a+c=1`, `a+b+c=2` | holds | none |
| 13.3 Böger (HS 11.3.2) | `(x²,y²)` in `k[[x,y,z]]`; `(x²,xy)`, `J=(x)` | `e=4=4`, `J⊆Ī`; `e` equal at `(x)` but `x∉x·m` | holds; `J⊆√I` needed | none |
| 6.4 (c) Reid–Roberts–Vitulli route | `d=2`, `n=2`, three affinely independent exponents | affine Carathéodory gives coefficients `2/3` each, none `≥1` | route input misattributed | C01 |
| `mem_idealIntegralClosure_iff_forall_valuationRing` | zero ring; `V` in universe of `R` | no maps to domains, both sides true; `κ(P)` and its subrings lie in that universe | holds | none |
| `…_forall_isNoetherianRing_valuationRing` | `R=k`, `I=0`, `r=1` | fields included: `1∉0·k`; DVRs alone (printed 6.8.3 (3)) would give `1∈0̄` | holds | none |
| `natCast_le_asymptoticSamuelFunction_iff` | `c=0`; `I=0` in `k[x]`; nilpotent `x` | `0≤v̄`, `(I⁰)‾=R`; `v̄=0`, `0̄=0`; `v̄=∞`, `x∈nil` | holds | none |
| `height_le_analyticSpread_and_…` | `I=0`; `(x²,xy)` in `k[[x,y]]`; `I=R` excluded | `0≤0≤d`; `1≤2≤2`; `ℓ(R)=1>0=dim k` | holds for proper `I` | none |
| `IsKrullDomain`, `isKrullDomain_integralClosure` | field; `k[t²,t³]`; rank-two valuation ring | field: clauses vacuous, `Frac=A`; `k[t]` Krull; `R_P⊋R`, not Krull | definition separates | none |
| `isReduced_adicCompletion_iff_…` (HS 9.2.2) | `k[[x]]`, `S=k((x))`; `R` a field | closure of `S` is `S`; `R̂=R` reduced, `K` finite over `K` | holds | none |
| `IsReesValuationSet.exists_isEquiv` | `S∋v,v²`; zero ring | single-removal irredundancy equals subset irredundancy; zero ring has no valuations, `S=∅` | holds (HS 10.1.6 with errata) | none |
| `exists_isReesValuationSet` | `k`, `I=0`; `k[ε]/ε²`, `I=(ε)` | excluded by hypothesis; empty family gives `R≠(Iⁿ)‾` | hypothesis needed | none |
| `…div_le_asymptoticSamuelFunction_iff` | `I=0` with `{v}`; `(x²)`, `p=1`, `q=2` | `p≥1`: `v(0)=∞`, fails for `x≠0`, `v̄=0`; `2≥2`, `v̄(x)=½` | holds with no minimal-prime hypothesis | none |
| `asymptoticSamuelFunction_eq_top_or_exists_div` | `k[x,y]/(xy)`, `I=(x)` | `v̄(x)=1`, `v̄(y)=0`, `v̄(x+y)=0` | holds | none |
| `…setOf_mem_associatedPrimes_eq` | `(x²,xy)`; `I=0` in a domain (excluded) | `Ass={(x),(x,y)}`=centres; `{0}` against a nonzero centre | hypothesis needed | none |
| `mem_idealIntegralClosure_of_mul_mem_of_le_height` | one element; unit ideal; `m=0` | `x₁` outside minimal primes, `nil:x₁=nil`; `xₙ` in no associated prime; `R=R` | holds | none |
| `height_eq_of_mem_associatedPrimes_…` | `n=0`; `m=0` | `Ass(R/nil)` minimal, height `0`; `R/R` has none | holds | none |
| `tfae_isUniversallyCatenary_…` | `k[x,y]`; non-catenary local domain (SchemeAndStackFoundations §0.16) | all three hold; none holds | holds | none |
| McAdam (`exists_maximalIdeal_mem_…_iff_…`) | `I=0`, `d>0` and `d=0`; `I=R` | `m∉Ass(R/nil)`, `ℓ=0≠d`; `m` minimal, `0=0`; excluded | holds for proper `I` | none |
| Burch (`exists_forall_maximalIdeal_…`) | Artinian, `I=0`; `I=m` in a non-equidimensional ring | `(0ⁿ)‾=m`, `Ass={m}`, `ℓ=0=dim`; `(mⁿ)‾` is `m`-primary | holds | none |
| Rees multiplicity theorem | `d=0`; `(x²,y²)⊆m²`; `(x²,y²)⊆(x,y²)`; `k[[x,y,z]]/(xy,xz)` | `λ=λ`; `4=4`; `4≠2`; `e=1=1` but `x∉Ī` | holds; formal equidimensionality needed | none |
| `IsFormallyEquidimensional` | `k[[x,y,z]]/(xy,xz)`; `k[[x,y]]/(x²,xy)` | components of dims 2, 1: fails; one minimal prime: holds, yet not formally unmixed | separates, distinct notion | none |
| `SatisfiesDimensionFormula` | `k[x]⊆k[x,x⁻¹]`, `Q=(x−1)`; `k⊆k[x,y]`, `Q=(x)` | `1+0=1+0`; `1+1=0+2` | holds | none |
| 10.3 (e), converse of HS B.4.6 | `k[x,y,z]_(x,y,z)/(yz,z²−x²z)` | initial ideal `z·(y,z)`; tangent cone has one minimal prime `(z)`; `R` has components of dims 2, 1 | README's correction right | none |

- Source locators checked against the text: about 120 HS locators (Chapters 1, 2, 4–6, 8–11 and Appendix B, covering all 15 seeded targets), the whole errata, LJT 0.2.1–0.2.4, Lipman §5 Remarks (e), Temkin A.1.1–A.1.2, and Stacks 00P8, 00PH, 02IJ, 032Y, 0331, 0334, 03GH. No locator in the README is flagged as unverified.
- Library declarations opened at the pins: Mathlib `convexHull_eq_union`, `TensorProduct.toIntegralClosure_bijective_of_smooth`, `Algebra.Smooth.flat`, `IsLocalRing.depth`. Tau Ceti `coeffSubalgebra`, `AlgebraicGeometry.submoduleBlowup.gradedRing`, `IsIntegralClosure.isNoetherianRing`, `ringKrullDim_eq_of_isIntegral_of_faithfulSMul`, `ringKrullDim_tensorProduct_field_of_finiteType`, `Excellence.IsUniversallyCatenary` (and `.isCatenary_of_finiteType`), `IsPureDimensional`, `Ring.IsN1`, `Ring.IsJapanese`, `Ring.IsNagata` (and `.quotient`), and the Serre-criterion theorem. Presence of another 20 Mathlib names checked in the files the README gives.
- Cross-roadmap citations resolved: the base IntegralClosureOfIdealsAndReductions at the head of its open pull request (Conventions, §§1.1–1.6, 2.1–2.3, 3.1–3.3, 4.1, its Layer 1 Examples, and the Checks of §2.2 and §3.3). Its six definitions that this roadmap repeats have identical bodies. On main: DeformationAndDerivedPatchingAlgebra §§3.11–3.13 and Part II §K3.6; PadicLocalLanglandsForGL2Qp §0.5; SchemeAndStackFoundations §§0.7a, 0.16 (*IsCatenary.test_nagata*), 0.17, 0.20 (four names), 0.21 (*excellent_examples*), 4.13; GroebnerGeometry §4.2; LogicAndDefinabilityInNumberTheoryPartII §6.3; ClassicalAdicEtaleCohomology §5.3; AdicSpacesPartIII §R2.10 (*adic-local-flatness-criterion*); LocalFieldsRamificationPartII Conventions; TorsionCohomologyInfrastructure §0.7; AdicCoefficientsAndComparisonsPartII §4.2.
- Automatic checks: all passed. Dependency check output: `depcheck: 49 roadmaps, 218 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` finished in 51 s with 18 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `constructor <;> simp`) on a copy of the file: 0 of the 18 theorems close.
- Elaborated types of all 32 declarations compared with their README statements: no binder is lost and the generality matches. No change was made to the file.
- Downstream use: valuative criterion over every ring (§7.3 (b), from Downstream consumers), 5 clauses: ring and ideal → Mathlib `CommRing`, `Ideal`; `Ī` → base Conventions and §1.1 (`idealIntegralClosure`, repeated); valuation ring → Mathlib `ValuationRing`, `IsDomain`; `φ(I)V` → Mathlib `Ideal.map`; route → §7.1 (a) (`LocalSubring.exists_le_valuationSubring`), §7.2, base §1.5.
- Downstream use: Rees valuations (§§12.1–12.3, headline), 7 clauses: Noetherian `R` → Mathlib; minimal primes → `minimalPrimes`; valuations to `ℤᵐ⁰` with support → `Valuation`, `Valuation.supp`; `(Iⁿ)‾` → base; equivalence → `Valuation.IsEquiv`; `v̄_I` → §7.6 `asymptoticSamuelFunction`; existence → §7.1 (c) (Stacks 00PH, Tau Ceti Krull–Akizuki), §10.2 (e), §12.2 (b), §7.5 (b), §5.5, base §1.5.
- Downstream use: Rees's multiplicity theorem (§13.2, headline), 6 clauses: local ring and `d` → Mathlib `IsLocalRing`, `ringKrullDim`; formally equidimensional → §10.3 `IsFormallyEquidimensional`; `m`-primary `I ⊆ J` → `Ideal.radical`, `maximalIdeal`; `Ī` → base; `e(I)` → `IsHilbertSamuelPolynomial` with DeformationAndDerivedPatchingAlgebra §3.11 and PadicLocalLanglandsForGL2Qp §0.5 (existence) and `multiplicityCoefficient` (§3.12); route → §§9.5, 12.5, 13.1, base §§3.3, 4.1, SchemeAndStackFoundations §0.20.

Overlap check: I read IntegralClosureOfIdealsAndReductions (at its open head), DeformationAndDerivedPatchingAlgebra and its Part II, and SchemeAndStackFoundations (on main, with its open heads searched by object), together with TorsionCohomologyInfrastructure §0.7. Each shared object has one owner, and this roadmap cites it and owns none of them:
- the closure of an ideal, reductions, the fibre cone, the analytic spread and invariance of multiplicity: the base;
- Hilbert–Samuel multiplicities, superficial elements over an infinite residue field, `R(X)` and formally unmixed rings: DeformationAndDerivedPatchingAlgebra §§3.11–3.13;
- the finite-type height inequality and `dim A[Jt] ≤ dim A + 1`: DeformationAndDerivedPatchingAlgebra Part II §K3.6;
- catenary, Nagata and excellent rings: SchemeAndStackFoundations;
- the trace theorems that use the closure of the image of `I`: TorsionCohomologyInfrastructure §0.7.

Source independence: 14 passages compared with 6 sources (huneke-swanson, huneke-swanson-errata, lejeune-teissier, lipman-1969, temkin-2023-relative-log, stacks-algebra); none shared beyond forced definitions and formulas. The largest share of locators is huneke-swanson, about 178 of 218 source mentions. Contents compared with huneke-swanson: independent. Layers 7, 9, 11, 12 and 13 run in the order of HS Chapters 6, 8, 9, 10 and 11, but the Needs lines force that order: 11.3 needs 9.3, 12.2 needs 10.2, 12.7 needs 11.3, and 13.2 needs 12.5. Layers 6, 8 and 10 mix HS Chapters 1, 2, 4 and 5 with Appendix B, and HS §5.4 (Ratliff) sits in Layer 12.

Research link: Layers 5, 7 and 12 build the integral closure of ideals and the Rees valuations behind the normalized blow-ups of Temkin (2023, Lemma A.1.1, Corollary A.1.2) and Illusie–Temkin (2014, Exposé VIII §2.2). §7.6's `v̄_I` is the order function of Lejeune-Jalabert–Teissier (2008, §0.2) in equisingularity theory. This rests on the README's Scope and Downstream sections and on Temkin A.1.1–A.1.2 and LJT §0.2, which I read.

## Not verifiable

- flenner-manaresi (Math. Z. 238, 2001): paywalled and recorded as uncertified. It is cited only to place the `j`-multiplicity criterion outside scope.
- PaperLib (google-deepmind formal-papers), which the base names as related formal work: the repository was not available here, so `Suggested.lean` was not compared with it.
- Das–Roy Lemma 3.1, Kodiyalam–Verma Theorem 1, Illusie–Temkin §2.2, Ma–Schwede Appendix A, EGA III and EGA IV: cached, but outside the sample and not opened.

Automatic checks set aside as false positives: the citation resolver reports five Lean names as found nowhere. Three are dot-notation names that this roadmap's `Suggested.lean` declares under `IsReesValuationSet`. The other two, `Ring.IsJapanese.of_complete_local` and `Ring.IsNagata.of_complete_local`, are names SchemeAndStackFoundations §0.20 proposes, and its README on main states them.

## Source issues

- **Error** in huneke-swanson at Proposition 5.2.4, p. 102 (online version): the source says the closure of `R[It]` in its total ring of fractions is `⊕(IⁿR̄)‾tⁿ` for every ring; it should be for domains (or reduced rings), since `k[ε]/(ε²)`, `I = 0` fails; affects a stated result.
- **Error** in huneke-swanson at Theorem 6.8.3 (3), Proposition 6.8.4 and the last sentence of Proposition 6.8.2, pp. 139–140: the source says rank-one discrete valuation rings alone test closure over Noetherian rings; it should also admit the fields `κ(P)`, since `R = k`, `I = 0`, `r = 1` fails; affects a stated result.
- **Misprint** in huneke-swanson at Corollaries 8.3.9 (p. 165) and 8.4.3 (p. 167): the source says `ht I ≤ ℓ(I) ≤ dim R` for every ideal; it should be for proper ideals, since `ht R = ∞` and `ℓ(R) = 1` by the book's conventions; affects a stated result.
- **Misprint** in huneke-swanson at Theorem 5.4.6 and Proposition 5.4.7, p. 109: the source states McAdam's and Burch's results for every ideal; it should be for proper ideals, since for `I = R` with `dim R = 1`, `ℓ = dim R` but no associated prime exists; affects a stated result.
- **Error** in huneke-swanson at Theorem 8.6.6, second paragraph, p. 173: the source says any reduction with reduction number `n` yields general `l`-generated ones with reduction number at most `n`; it should assume an `l`-generated reduction, since `(x,y)²`, `l = 2`, `n = 0` fails; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.2.2 (1), p. 200: the source says every ideal of a Noetherian ring has Rees valuations; it should exclude ideals inside a prime that is both minimal and maximal, since the zero ideal of a field has none; affects a stated result.
- **Error** in huneke-swanson at Corollary 10.2.4, p. 202: the source says the asymptotic primes of every ideal are its Rees centres; it should assume `I` in no minimal prime, since `I = 0` in a domain gives `{0}` against nonzero centres; affects a stated result.
- **Error** in huneke-swanson at Theorem 10.4.2, p. 209: the source says `ℓ(I_P) = dim R_P` makes any prime `P` a Rees centre; it should require `P ⊇ I`, since `I = (x)`, `P = (y)` in `k[x,y]` fails; affects a stated result.
- **Error** in huneke-swanson at Proposition 10.4.3, p. 209: the source says every Rees valuation ring has `trdeg = ht P − 1` when `R_P` is formally equidimensional; it should assume `I` in no minimal prime, since a transcendental-arc valuation is a Rees valuation ring of `0`; affects a stated result.
- **Error** in huneke-swanson at Lemma B.4.6, p. 417: the source says `gr_m(R)` is equidimensional exactly when `R` is, for universally catenary `R`; only "`R` equidimensional implies `gr_m(R)` equidimensional" holds, since `k[x,y,z]_(x,y,z)/(yz, z² − x²z)` refutes the converse; affects a stated result.
- **Gap** in huneke-swanson at the proof of Lemma B.4.7, pp. 417–418: the case `Q = PR[X]` uses the false direction of Lemma B.4.6; it should argue through the dimension formula over a complete local domain instead; affects the proof.
- **Gap** in huneke-swanson at the proof of Theorem B.5.2, p. 419: the source says every finite `R̂_P`-module is the completion of a finite `R_P`-module; this fails for `k[[x,y]]/(y − f(x))`, `f` transcendental, and the local flatness criterion should be used instead; affects the proof.
- **Error** in lejeune-teissier at Remarque 0.2.2, p. 8: the source says that for fixed `i` the subsequence `(u_{in})` increases; it need not (`I = (x²)` in `k[x]` gives `0, 1/2, 1/3`), and `u_{in} ≥ u_i` is what yields lim = sup; affects the proof.

## For the human reviewers

- The base roadmap, IntegralClosureOfIdealsAndReductions, is still another author's open pull request and is not in the merge-order file. Every "base §" citation was resolved at that pull request's head.
- The Huneke–Swanson text read is the operator-held copy of the authors' online version (licence class operator-local). Its numbering differs from the print (8.3.5 and 8.3.6 are exchanged), and the README's References say which numbering it uses.
- About a dozen Checks restate Huneke–Swanson counterexamples in the roadmap's own words, each with its locator (Examples 2.3.3, 8.1.11, 8.3.4, 8.5.6 and 10.4.6, and the examples after Lemma 8.1.4 and Theorem 10.3.5). No passage is copied.
- Kodiyalam–Verma (arXiv 2507.12781) is an unrefereed preprint, cited only in Scope to place an item outside the roadmap.
