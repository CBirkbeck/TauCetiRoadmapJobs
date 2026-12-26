# Review of KottwitzGerbsAndGlobalIsocrystals (pull request #7916 at cb4a2cb)
**Verdict:** needs changes

**Summary.** Changes are needed: the tensor-type assertion in §8.2 is false, and the positive-characteristic comparison in §8.1 refers to a supplier definition restricted to characteristic zero. The Lean file also uses a prohibited option override. The three previous findings are repaired; this review has three findings, one small correction and no format notes. The unpublished sources and the limits of primary-source verification are recorded for human review.

## R01 (P1) — A tensor product of simple isoshtukas need not have a single type.

The assertion “tensor products of objects of types `a₁` and `a₂` have type `a₁a₂`” in §8.2, `TauCetiRoadmap/KottwitzGerbsAndGlobalIsocrystals/README.md`, line 962, gives the wrong tensor decomposition and cannot justify the following band identification. Take `F = 𝔽₃(t)`, `L = 𝔽₃(s)` with `s² = t`, and `a = (s−1)/(s+1)`. Its conjugate is `a⁻¹`, its divisor is `[s=1]−[s=−1]`, and `d(a)=1`. Thus `S_a` is simple of rank two. Under `L ⊗_F L ≅ L × L`, multiplication by `a ⊗ a` becomes multiplication by `(a²,1)`. Consequently `S_a ⊗ S_a ≅ S_{a²} ⊕ 𝟙 ⊕ 𝟙`: its split weights are `a²,1,1,a⁻²`, whereas an isotypic object of type `a²` has only `a²,a⁻²`. These are distinct because `a` is nonconstant.

Iakovenko 2022, Proposition 11.1, printed p. 32, makes the same erroneous assertion. Replace the tensor sentence with: “After extending scalars to split the band, tensor products multiply individual weights; over `F`, the resulting weights are grouped into Galois orbits, which can yield several simple types.” Retain the band target and prove it using this weight decomposition; add the quadratic example as a Check.

## R02 (P2) — The supplier's `GaloisGerb` is not defined in positive characteristic.

The promised comparison in §8.1 cannot be stated against its cited supplier. The first bullet of `TauCetiRoadmap/KottwitzGerbsAndGlobalIsocrystals/README.md`, lines 901–903, extends the comparison of §1.2 to characters without `p`-torsion. But `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 4293, defines `GaloisGerb` “for `k` of characteristic zero”. Removing `p`-torsion makes a finite-type diagonalizable kernel smooth; it does not remove that restriction from the supplier's definition. For example, `F=𝔽₃(t)` and `X=ℤ` satisfy this roadmap's proposed hypotheses but not the supplier's.

Append a section to SchemeAndStackFoundations Layer 1 giving the smooth positive-characteristic version of its Galois-gerb definition and the needed interface, and cite it here. The existing characteristic-zero section should keep its statement and identifier.

## R03 (P2) — The real-rank signature uses a forbidden option override.

`TauCetiRoadmap/KottwitzGerbsAndGlobalIsocrystals/Suggested.lean`, line 128, contains `set_option linter.concreteInstances false in`. The acceptance signatures must elaborate under the default options. Removing only this line produces a concrete-instance warning; the override is avoidable without changing the theorem's mathematics.

Pass the action explicitly and install it inside the result type, as below. A copy of the complete file with this replacement elaborated with only its three expected `sorry` warnings.

```lean
theorem even_finrank_of_odd_weight
    (action : DistribMulAction (ℂ ≃ₐ[ℝ] ℂ) ℤ) {E : Type*} [Group E]
    (S : GroupExtension (BandPoints ℤ ℂ) E (ℂ ≃ₐ[ℝ] ℂ)) :
    letI := action
    ∀ (hS : IsGaloisGerb S) (hns : IsEmpty S.Splitting)
      {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
      (ρ : GerbRep ℝ ℂ ℤ S V) (n : ℤ) (hn : Odd n)
      (hV : ρ.weightSpace n = ⊤), Even (Module.finrank ℂ V) := by
  sorry
```

## C01 — The module docstring omits the new headline theorems.

The list of “other headlines” in `TauCetiRoadmap/KottwitzGerbsAndGlobalIsocrystals/Suggested.lean`, lines 19–23, still covers only localization, Tate's classes and endomorphism algebras. Name the added headlines too: the limit-gerb and tensor-functor comparisons, local-global determination and fibre functors, Weil-number gerbe, global rigid localization and comparison, and isoshtukas. Identify their missing carriers (`E_F`, `Isoc_F`, the global rigid gerb and isoshtukas); the search at the pins found no implementation making these statements available. This is a documentation correction, not a request for substitute signatures.

## Verified sound

Previous findings, checked individually before the full pass:

| Earlier finding | Passage at this head | Assessment |
|---|---|---|
| R01: local ownership | §3.3: “set `B(F,G)` that LanglandsParametersAndPacketsDictionary §1.4 defines”; §4.2 cites `TauCeti.ClassFieldTheory.WeilGroupReal`. | Repaired: comparison targets use the existing owners. |
| R02: factor-set duplication | §1.2: “Tau Ceti's `TauCeti.GroupExtension.exists_factorSet` shows that every gerb is isomorphic to some `E_α`”; §1.3 names the cohomology classification. | Repaired: the duplicate admitted classification signature is absent. |
| R03: real headline absent | `even_finrank_of_odd_weight`, Suggested.lean line 133, concludes `Even (Module.finrank ℂ V)` for a gerb representation. | Repaired: it uses the actual gerb and representation; R03 above concerns its option override only. |

Earlier C01–C05 and N01–N02 are addressed: §5.4 has a derived crossed-product route, the description reflects eight layers, `core = true`, the Hamilton weight is explicitly a sanity check, the original missing carriers are explained, and the process reference and unused localization prerequisites are gone.

The following computations test the statements, not their admitted proofs. “Agrees” records the displayed instance only.

| Statement | Instance | Computed left side | Required right side | Result / change |
|---|---|---|---|---|
| 1.1 band and Galois action | X=0; X=ℤ; X=ℤ/3, K=ℚ(i) | D₀(K)=1; Dℤ(K)=Kˣ; μ₃(K)=1 | Hom(X,Kˣ) has those values | Agrees; points need not detect all weights. |
| 1.1 inverse-character action | σ conjugation; σx=−x; d(1)=z | (σd)(1)=conj(z⁻¹) | σ(d(σ⁻¹1))=conj(z⁻¹) | Agrees; coordinate-only action gives conj(z). |
| 1.2 factor-set extension | Γ=C₂, A=ℂˣ with conjugation | Lift square +1 splits; −1 does not | H²(C₂,ℂˣ)=ℝˣ/Nℂˣ={±1} | Agrees; library supplies classification. |
| 1.3 automorphisms | Γ=C₂, conjugation on ℂˣ | u(c)conj(u(c))=1 | Automorphism j↦u(c)j preserves j² | Agrees in both directions. |
| 1.3 quotient by band conjugation | Same extension | u(c)=b/conj(b); quotient=1 | H¹(C₂,ℂˣ)=1 | Agrees; individual automorphisms are not unique. |
| 1.3 change of band | X₂=0, X₁=ℤ | Pushed-out kernel=1; extension=Γ | D₀=1; pushed-out H² class=0 | Agrees; map reverses character direction. |
| 2.1 representations and grading | X=ℤ/3, K=ℚ(i) | Band points act trivially on all three weights | Three character degrees remain distinct | Agrees; explicit grading prevents conflation. |
| 2.1 algebraic cocycles | G=GL₁; trivial band character | z(gh)=z(g)g(z(h)) | Ordinary H¹(K/F,Kˣ)=1 | Agrees; zero-weight case is descent. |
| 2.1 J_b | G=GL₂, b=1 | Fixed matrices=GL₂(F) | Automorphisms of the descended unit sum=GL₂(F) | Agrees; nonabelian automorphisms retained. |
| 2.2 tensor, dual, internal Hom | Weights 2 and −1; multiplicities 1 | Tensor weight 1; dual weight −2; Hom weight −3 | 2+(−1); −2; (−1)−2 | Agrees. |
| 2.2 semisimplicity and weight zero | Zero object; two copies of unit | Ranks 0,2; End dimensions 0,4 | Finite-dimensional F-spaces; M₂(F) | Agrees; grading and descent supply splitting. |
| 3.1 Tate classes and local normalization | Unramified quadratic local extension | inv(α)=1/2; restriction to splitting field=0 | 2·(1/2)=0 in ℚ/ℤ | Agrees; Kottwitz §§5–6, pp.25–28. |
| 3.1 Tate–Nakayama | Trivial extension; zero lattice | All Tate groups=0; cup map 0→0 | Isomorphism of zero groups | Agrees; general result checked at Lemmas6.2–6.5. |
| 3.2 inflation | Local degrees [K:F]=2, [L:F]=6 | [L:K]α_L=3/6=1/2 | Inflated α_K has invariant 1/2 | Agrees; inverse scaling would fail. |
| 3.2 global transition | Three places above v, each local degree2 | p(v)=2(w₁+w₂+w₃); sum=6 | [L:K]·1=6 | Agrees; local degrees cannot be omitted. |
| 3.3 colimit and tori | F=ℂ; G=𝔾_m | Integer character n gives one rank-one object | B(ℂ,𝔾_m)=ℤ | Agrees; archimedean set imported. |
| 3.3 real colimit | F=ℝ; G=𝔾_m | Allowed rank-one weights=2ℤ | Slope n/2 identifies 2ℤ with ℤ | Agrees; odd weights excluded. |
| 4.1 nonarchimedean comparison | Simple slopes 1/3 and −1/3 | Ranks 3,3; End invariants 2/3,1/3 | −slope mod ℤ | Agrees with supplier convention. |
| 4.1 Frobenius and decency | b=π; period r=2 | bσ(b)=π²; rν=2 | π^(rν)=π² | Agrees; arithmetic Frobenius convention. |
| 4.2 real classification | Weights n=0,1,2 | j²=+1,−1,+1; minimal ranks 1,2,1 | Real, quaternionic, real structures | Agrees; odd-rank headline is substantive. |
| 4.2 zero module and endomorphisms | V=0; quaternionic simple | rank=0; End=ℍᵒᵖ≅ℍ | 0 even; real End dimension=4 | Agrees; no rank-positive assumption needed. |
| 5.1 localization | Character v−v′; evaluate at v | Coefficient 1; at v′ coefficient −1 | Local weights +1,−1 | Agrees; Kottwitz Lemma7.1, pp.31–32. |
| 5.1 almost all places | Support {v,v′} | Every other local weight=0 | Almost all local objects have weight zero | Agrees; rank is retained. |
| 5.2 product formula | ℚ; weights (1/2 at2, −1/2 at∞), rank2 | Degrees +1 and −1; sum0 | Rank·sum(weights)=0 | Agrees; Kottwitz(7.13), p.34. |
| 5.2 base change | ℚ(i)/ℚ; inert3 and real∞ | Weights ±1/2 become ±1; sum0 | Local degree2 multiplies each weight | Agrees; archimedean term is essential. |
| 5.3 rank-one classification | ℚ; weights 1 at2, −1 at∞ | Integral slopes; Brauer obstructions0 | One rank-one object | Agrees; half-integral pair instead has rank2. |
| 5.3 tori and localization | Split T=𝔾_m | Finite-support integral families of sum0 | X_*(T)⊗ℤ[V_F]₀ | Agrees; zero family is neutral. |
| 5.4 simple endomorphism algebras | ℚ; Hamilton weights ±1/2 | d=2; rank2; End dimension4; invariants1/2,1/2 | Division degree2; invariant=−λ | Agrees; derived crossed-product route. |
| 5.4 non-self-inverse sign | Weights 1/3,−1/3 at two finite places | d=3; invariants2/3,1/3 | −λ mod ℤ | Agrees; tests the sign beyond quaternions. |
| 5.4 nontrivial weight orbit | L=ℚ(i); degree-one places over5; weights +1,−1 | Orbit size2, d=1, rank2, End centreL | [L:ℚ]d=2; End=L | Agrees; centre is not always F. |
| 6.1 limit band and canonical class | Local degrees2 and6 | Transition 3·(1/6)=1/2 | Compatible fundamental-class family | Agrees; Milnor kernel is retained. |
| 6.1 archimedean stopping | F=ℂ and ℝ | Terminal bands 𝔾_m; extensions ℂˣ and Wℝ | Finite-level construction at ℂ | Agrees; no rationalization at infinity. |
| 6.2 representation and cocycle comparisons | G=1; zero weight | B(F,1) singleton; End(unit)=F | Unique functor for G=1; descended F-spaces | Agrees; Proposition5.2 and Lemma3.12.1. |
| 6.2 gerbe/endomorphism sign | Local slope 1/3 | Gerbe invariant1/3; End invariant2/3 | Opposite Brauer classes | Agrees; addresses source §12.7 sign. |
| 6.3 tensor functors with G-structure | F=ℝ; G=𝔾_m; character sent to weight2 | Tensor-invertible rank1; slope1 | B(ℝ,𝔾_m) class1 | Agrees; weight1 cannot define such a functor. |
| 6.3 tensor automorphisms | G=GL₂; trivial cocycle | Aut⊗(N_b)=GL₂(F) | J_b(F)=GL₂(F) | Agrees; Iakovenko Propositions6.1–6.2. |
| 6.4 finite-level local-global kernel | K=ℚ(√13,√17); decomposition orders1 or2 | g=gcd(4,2)=2; kernel has order2 | (1/g)ℤ/ℤ≅ℤ/2 | Agrees; finite-level injectivity would fail. |
| 6.4 vanishing transition | N=[K:F]; cyclic C with local degreeN; E=KC | g_E divides [E:K]; multiplication [E:K] kills kernel | Transition kernel map=0 | Agrees; E/F is Galois. |
| 6.4 class versus torsor principle | Norm-one torus of the biquadratic field | Hasse norm obstruction ℤ/2 | Kernel for B(F,T) equals kernel for H¹(F,T) | Agrees; not injectivity for all B(F,G). |
| 6.5 fibre functor splitting | Hamilton algebra; L=ℚ(ζ₃), ℚ(ζ₇) | Local2 invariants 2/2=0, 3/2=1/2 | First splits; second does not | Agrees; not every cyclotomic prime works. |
| 6.5 cohomological-dimension criterion | F nonarchimedean; maximal unramified extension | All finite-extension Brauer classes killed in unramified towers | H¹(L,T)=H²(L,T)=0 | Agrees with the stated stronger hypothesis. |
| 6.5 prime-order divisibility | S={2}, m=2; q=3,7 | ord₃(2)=2; ord₇(2)=3 | 3 qualifies,7 does not | Agrees; Kummer/Chebotarev statement checked. |
| 6.6 Weil exact sequence | K=ℚ(i), p=3, π=3 in W(9) | (n_v,m)=(1,1); β=1−1=0 | Correct degree [K⁺_w:ℚ₃]=1 | Agrees; printed degree would give −1. |
| 6.6 local classes | π=p in W(p), weight2 | p-slope1; real slope−1; other slopes0 | Gerbe invariants0 at every place | Agrees; negative real-weight convention. |
| 6.6 nonsymmetric p-slopes | π=2+i in W(5), K=ℚ(i) | At the two places over5: slopes1,0; weight1 | Sum1; real total−1 | Agrees; slope need not equal m/2. |
| 7.1 local comparison | Split torus with Y=ℤ; generator1 | 1−N♮(1)=0 | Target (ℚ/0)_tors=0 | Agrees; Kaletha2018b Proposition3.2. |
| 7.1 nonsplit torus | Sign lattice Y=ℤ; Γ=C₂ | N♮=0; IΓY=2ℤ; generator maps to1 mod2ℤ | Nonzero class of order2 in ℚ/2ℤ | Agrees; induced tori need not have zero target. |
| 7.2 finite character module | ℚ(i)/ℚ; N=2; S={2,5,∞} | Supported functions2; without support8 | M≅ℤ/2; P≅μ₂ | Agrees by enumeration of all256 functions. |
| 7.2 finite canonical class | Same data | Local invariants1/2 at2 and∞; sum1=0 mod1 | Quaternion class ramified at2,∞ | Agrees. |
| 7.3 Hom(P,μ_n) | n=2, real place; n=3, real place | Allowed real values {0,1/2}; respectively{0} | Kernel of multiplication by2 | Agrees; complex coordinate is always0. |
| 7.3 canonical class versus limit | Taïbi Proposition6.3.1 bad class | Same finite-level classes; infinitely many ramified discrepancy cochains | Nonzero lim¹H¹; extra adelic condition needed | Agrees; preprint text read, journal pages unverified. |
| 7.4 exact sequence | Z=μ_n, G=𝔾_m | H¹(F,𝔾_m)=0; Hom(P,μ_n)→Br(F) injective | Rigid H¹ singleton | Agrees in both directions. |
| 7.4 realization of inner forms | G=SL₂, Z=μ₂; quaternion division algebra | Rigid lift exists; basic B(F,SL₂) maps to neutral torsor | Rigid construction reaches the nonsplit inner form | Agrees; finite centre is essential. |
| 7.5 localization image | SL₂/μ₂; one or two division places | Invariant sum1 or0 in ℤ/2 | Only even number global | Agrees; Corollaries3.7.4,3.8.2. |
| 7.5 norm kernel, not torsion | SL₃/μ₃ atℝ | Norm2 on ℤ/3 has kernel0; torsion subgroupℤ/3 | Real coordinate0 | Agrees; excludes the wrong reductive quotient. |
| 7.6 middle band maps | F=ℝ; pairs(1/2,1/2),(1/2,−1/2) | c_iso=1,0; c_rig=nonzero,nonzero | Integral sum and −f modℤ | Agrees; c_rig does not factor through c_iso. |
| 7.6 cohomology comparison | Local split torus Y=ℤ | N♮=identity, so λ=μ; λ−μ=0 | Comparison with rigid H¹=0 | Agrees; central-torus surjectivity retains its hypothesis. |
| 7.7 AW and AWES normalization | N=1; normalized α | AW²(α)(σ,τ)=α(σ,τ)/1 | α(σ,τ) | Agrees; Definition3.1.2 and4.2.1. |
| 7.7 compatible fundamental cocycles | Unramified degrees2 and6 | AW class invariant1/2; inflated class3·1/6 | Fundamental class at degree2 | Agrees; Theorem4.4.2, Proposition5.1.2. |
| 7.7 canonical lift and ramification | Trivial z; noncanonical lift of6.3.1 | Trivial cocycle unramified everywhere; bad discrepancy ramified infinitely often | Almost-everywhere claim requires canonical ξ | Agrees; Propositions5.5.2,6.1.1. |
| 8.1 supplier GaloisGerb comparison | F=𝔽₃(t); X=ℤ | Smooth band; roadmap admits characteristic3 | Supplier requires characteristic0 | Fails: R02. |
| 8.1 positive-characteristic limit | F=𝔽₂(t); element t; degree2 local class | t lacks square root in Fsep; p-part of pointwise lift=0 | Canonical class invariant1/2≠0 | Agrees; fpqc gerbe needed. |
| 8.1 constant-extension correction | Constant extension degree6; place degrees2 and3 | Local degrees3,2; lcm6 | N=6 | Agrees; finite set must have degree gcd1. |
| 8.1 rank-one weights | F=𝔽_q(t); a=t/(t−1) | Slopes1,−1,0 elsewhere; sum0 | Weight [0]−[1] | Agrees; no archimedean coordinate. |
| 8.2 classification and End algebra | a=(t/(t−1))^(1/2) | d=2; rank2; invariants1/2,1/2 | Degree2 division algebra | Agrees with Theorem11.1; characteristic2 included. |
| 8.2 residue-degree normalization | P irreducible quadratic; a=(P/t²)^(1/2) | Degrees at P,0 are1,−1; d=1; rank1 | φ=ℓ/t over 𝔽_q²; φ²=P/t² | Agrees; orders alone would incorrectly give rank2. |
| 8.2 tensor type | F=𝔽₃(s²); a=(s−1)/(s+1) | Weights a²,1,1,a⁻² | Claim permits only a²,a⁻² | Fails: R01; retain band theorem with repaired proof. |
| 8.3 tensor comparison | Unit; rank-one t/(t−1) | End(unit)=F; slopes1,−1 | Isoc weights0 and[0]−[1] | Agrees on these objects; R01 affects its band route. |
| 8.3 local class comparison | Slope1/3 | Gerbe invariant1/3; End invariant−1/3 | Same gerbe class on both categories | Agrees with corrected sign. |
| Lean real headline | V=0; standard quaternionic V | Complex ranks0,2 | Both even | Agrees; no disappearing finite-dimensional binder. |
| Lean Hamilton sanity check | Finite prime(2) and unique real place ofℚ | 1/2+(−1/2)=0; real n=−1 | GlobalWeight.sum_zero and arch hold | Agrees; already explicitly labelled sanity check. |

- Sources: all 15 seeded sections checked against the cited texts; seven directly used works read legally through the sources service; the Taïbi journal pagination remains unverified.
- Lean: all 14 elaborated signatures compared with the README; no lost binder found. Independent elaboration passed with three `sorry` warnings; none of the three admitted declarations closed with `simp`, `rfl` or `infer_instance`.
- Libraries: opened the factor-set classification, induced-action predicate, crossed-product Brauer class, tower Mittag–Leffler theorem, real Weil-group relations and the two Loogle parity candidates; the parity candidates concern field extensions, not gerb representations.
- Supplier audit: every cross-roadmap prerequisite below resolved on main, with the characteristic-zero mismatch in R02; no upward edge or cycle found.
- Automatic checks: the targeted build passed; the option-override failure is real (R03); no failed check was set aside. The section and dependency checks were rerun successfully.
- Change audit: three new folder files only; no existing roadmap item or fingerprint changed; metadata has `core = true`; title and description match the head's scope and declaration counts.
- Ownership: searched the open-roadmap index, main, the available board packages and both pinned libraries by objects; the three closest roadmaps were read on main and at their available open heads.
- Filed text: none found.

Dependency output:
```text
depcheck: 144 roadmaps, 724 edges, 0 problem(s)
sections: 0 finding(s) against a32ef7334f64 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Pinned witnesses: `TauCeti/GroupTheory/GroupExtension/Basic.lean:378` defines `InducesAction` by equality of conjugation with the specified action; `FactorSetOfSection.lean:420` supplies every such extension from a factor set and line 491 supplies change of section; `Cohomology.lean:144` and line 389 identify classes and extension equivalences; `Of/FactorSet.lean:705` gives the universe-general equivalence. All four abbreviated paths are under `TauCeti/GroupTheory/GroupExtension/`. `TauCeti/Algebra/CrossedProduct/BrauerClass.lean:58` defines the class of the crossed-product CSA. `TauCeti/Algebra/Category/ModuleCat/Tower/MittagLeffler/Basic.lean:216` kills `limOne` under Mittag–Leffler. `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Basic.lean:132`, line 203 and line 213 give the existing real Weil group, `j²=−1` and conjugation. `Mathlib/NumberTheory/NumberField/InfinitePlace/Ramification.lean:433` and line 463 require a Galois field extension; `Mathlib/NumberTheory/NumberField/InfinitePlace/Basic.lean:553` and line 567 give the real place of ℚ. These do not prove the new real-gerb parity theorem.

Headline coverage: README §§3.3–5.4 name the local comparisons, product formula, rank-one/torus classification and simple-object division algebras; §§6.1–6.6 add the limit, tensor-functor classification, local-global principle, fibre functors and Weil gerbe; §§7.3–7.6 add global rigid realization, localization image and comparison; §8.3 adds the isoshtuka equivalence. The actual odd-weight parity headline is stated in Lean. The remaining categorical headlines require the canonical arithmetic gerbs or their categories, absent at the pins; C01 asks the docstring to record the new ones. No arbitrary predicate or admitted data stands in for them. The two proved quaternion facts and the Hamilton weight retain their explicit sanity-check status.

Downstream use: `B(F,G)` classifies exact tensor functors (opening and §6.3), 6 clauses: finite-level algebraic cocycles → §2.1; canonical classes/colimit → §§3.1–3.3; representation category → §§2.2,6.2; torsors/fibre functors → TannakianCategories §§1.3,3.1; descent and conjugacy → §§1.3,6.3; automorphisms → `J_b` of §2.1. The categorical carrier is absent at the pins, not replaced by a weaker Lean statement.

Downstream use: global rigid realization and localization image (opening and §§7.4–7.5), 7 clauses: finite central `Z` and reductive `G` → Layer7 conventions; `P` and distinguished class → §§7.2–7.3; cocycles and localization → §7.4; maximal tori → EndoscopicTransferAndUnitaryTraceComparison §1.9; local invariants → LanglandsParametersAndPacketsDictionary §1.8; norm kernel and sum obstruction → §7.5; almost-all triviality → §7.4. No corresponding global rigid-gerb carrier is present at the pins.

Downstream use: isoshtukas tensor equivalent to `Isoc_F` (opening and §8.3), 6 clauses: global function field and arithmetic → ArithmeticGaloisDuality §R02.3.2; fpqc gerbe → §8.1 and TannakianCategories §3.3; φ-spaces/classification → §8.2; common band → §8.2 (tensor rule requires R01); matching local classes → §§5.1,8.2–8.3; local-global determination → §§6.4,8.1. The separable-point extension is explicitly replaced by an fpqc gerbe in characteristic p. R02 concerns its additional finite-level supplier comparison.

Supplier citations are to `TauCetiRoadmap/<name>/README.md`; line numbers below are at main. A range within one cited source is kept in a single row.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §1.24 | lines 4228 | yes | Affine Galois descent; Hopf/semilinear compatibility. |
| 1.2 | SchemeAndStackFoundations §1.25 | lines 4284 | yes in characteristic zero | Positive-characteristic reuse fails; see8.1 and R02. |
| 2.1 | SchemeAndStackFoundations §1.24 | lines 4228 | yes | Semilinear algebraic actions. |
| 2.2 | SchemeAndStackFoundations §1.24 | lines 4228 | yes | Descent of morphisms and vector spaces. |
| 3.1 | ClassFieldTheory §§C.3–C.4 | lines 159,192 | yes | Fundamental classes and Tate–Nakayama. |
| 3.1 | ClassFieldTheory Layers6,10,11 | lines 760,1367,1508 | yes | Local/global class formations and Brauer sequence. |
| 3.1 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | lines 84 | yes | Characteristic-zero tori and complexes. |
| 3.2 | ClassFieldTheory §C.3 | lines 159 | yes | Scaled inflation. |
| 3.3 | ClassFieldTheory §10.1 | lines 1367 | yes | Real and complex Brauer invariants. |
| 3.3 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | lines 84 | yes | Tate–Nakayama for tori. |
| 3.3 | LanglandsParametersAndPacketsDictionary §1.4 | lines 340 | yes | Archimedean B(F,G); comparison owned here. |
| 4.1 | ClassFieldTheory §C.3 | lines 159 | yes | Local fundamental class normalization. |
| 4.1 | VectorBundlesAndIsocrystals Layer1 | lines 166 | yes | Either characteristic; End invariant is negative isocrystal slope. |
| 4.1 | BunGAndNewtonStrata §§0.6,1.9,1.12 | lines 70,398,457 | yes | B(G), decency and existence. |
| 4.1 | ReductiveGroupsPartII §RG2.1.1 | lines 1211 | yes | Steinberg/Borel–Springer includes imperfect fields for reductive groups. |
| 4.2 | LanglandsParametersAndPacketsDictionary §1.4 | lines 340 | yes | Real B(F,G). |
| 5.4 | ClassFieldTheory §10.1 | lines 1367 | yes | Brauer sequence and local invariants. |
| 5.4 | ArithmeticGaloisDuality §R02.4.7 | lines 4364 | yes | Cyclic extensions with full local degrees; number fields. |
| 5.4 | VectorBundlesAndIsocrystals Layer1 | lines 166 | yes | Local division algebras and sign. |
| 6.1 | ArithmeticGaloisDuality §R02.1.2 | lines 164 | yes, as model only | Finite-coefficient Milnor theorem; roadmap explicitly develops its torus case. |
| 6.1 | ArithmeticGaloisDuality §R02.1.5 | lines 557 | yes | Continuous factor-set extensions; noncompact torus extension treated here. |
| 6.2 | TannakianCategories §§3.1–3.3 | lines 422 | yes | Tannakian categories, affine gerbes and H² classification. |
| 6.3 | TannakianCategories §§1.3,3.1 | lines 237,422 | yes | Torsors as exact tensor functors; Tannakian reconstruction. |
| 6.4 | ClassFieldTheory §10.1 | lines 1367 | yes | ABHN sequences. |
| 6.4 | ArithmeticGaloisDuality §§R02.4.7,R02.4.2 | lines 4364,2742 | yes | Cyclic local degrees; local cohomology. |
| 6.4 | ProfiniteCohomology Layer7 | lines 1601 | yes | Shapiro, including closed decomposition subgroups through degree2. |
| 6.5 | ClassFieldTheory §10.1 | lines 1367 | yes | Splitting via local degrees. |
| 6.5 | ArithmeticGaloisRepresentations §5.9 | lines 3613 | yes | Finite-quotient Chebotarev. |
| 6.5 | TannakianCategories §3.3 | lines 458 | yes | Neutrality and fibre functors. |
| 6.6 | ClassFieldTheory §10.1 | lines 1367 | yes | Local Brauer classes. |
| 6.6 | CurvesOverFiniteFields §1.1 | lines 164 | yes | Weight-one Weil numbers; generalized W is defined here. |
| 7.1 | LanglandsParametersAndPacketsDictionary §§1.3,1.6–1.8 | lines 292,391 | yes | Local extended/rigid inner forms and duality. |
| 7.1 | BunGAndNewtonStrata §1.18 | lines 576 | yes | Basic means central Newton morphism. |
| 7.2 | ClassFieldTheory §C.4 and Layer11 | lines 192,1508 | yes | Tate–Nakayama and global formation. |
| 7.2 | ArithmeticGaloisDuality §§R02.1.5,R02.3.3 | lines 557,1867 | yes | Unbalanced products; S-ideles. |
| 7.2 | ReductiveGroups §9D.1 | lines 6158 | yes | Finite groups of multiplicative type. |
| 7.3 | LanglandsParametersAndPacketsDictionary §1.6 | lines 391 | yes | Local u and canonical class. |
| 7.3 | ArithmeticGaloisDuality §§R02.1.2,R02.4.3 | lines 164,3060 | yes | Inverse limits and Poitou–Tate; torus-resolution argument stated here. |
| 7.3 | ProfiniteCohomology Layer7 | lines 1601 | yes | Local-to-global coinduction/Shapiro. |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | lines 84 | yes | Complexes of tori; required adelic lemmas stated here. |
| 7.4 | LanglandsParametersAndPacketsDictionary §1.7 | lines 426 | yes | Local rigid cohomology. |
| 7.4 | EndoscopicTransferAndUnitaryTraceComparison §1.9 | lines 313 | yes | Reduction to maximal tori and Hasse principle. |
| 7.5 | LanglandsParametersAndPacketsDictionary §1.8 | lines 462 | yes | Local duality and H¹_sc relation. |
| 7.5 | EndoscopicTransferAndUnitaryTraceComparison §§1.2,1.9 | lines 84,313 | yes | Tate–Nakayama, Kneser and Hasse principle. |
| 7.5 Check | ReductiveGroupsPartIII §2.0 | lines 476 | yes | Image of localization for H¹(F,T). |
| 7.7 | ClassFieldTheory §C.3 and Layers6,11 | lines 159,760,1508 | yes | Compatible fundamental classes and formations. |
| 8.1 | ArithmeticGaloisDuality §R02.3.2 | lines 1647 | yes | Function-field formation, Brauer sequence and places. |
| 8.1 | ClassFieldTheory §§C.3–C.4 and Layer6 | lines 159,192,760 | yes | Abstract Tate–Nakayama and local fields of either characteristic. |
| 8.1 | VectorBundlesAndIsocrystals Layer1 | lines 166 | yes | Equal-characteristic isocrystals. |
| 8.1 | BunGAndNewtonStrata §0.6 | lines 70 | yes | General coefficient-field sigma-conjugacy quotient. |
| 8.1 | TannakianCategories §§3.2–3.3 | lines 440,458 | yes | Affine fpqc gerbes; not only pointwise extensions. |
| 8.1 via1.2 | SchemeAndStackFoundations §1.25 | lines 4284 | no | CharZero restriction; R02. |
| 8.2 | VectorBundlesAndIsocrystals Layer1 | lines 166 | yes | Local slope and division-algebra calculus. |
| 8.2 | ArithmeticGaloisDuality §R02.3.2 | lines 1647 | yes | Place degrees and divisor/class-group inputs. |
| 8.2 | TannakianCategories §3.1 | lines 422 | yes | General Tannakian category framework. |
| 8.3 | TannakianCategories §§3.2–3.3 | lines 440,458 | yes | Gerbe classification and representation reconstruction. |
| 8.3 | ClassFieldTheory §C.4 | lines 192 | yes | Tate–Nakayama. |

Overlap check: read LanglandsParametersAndPacketsDictionary (main and #6810), ArithmeticGaloisDuality (main and #7247), and PadicHodgeTheoryPartII (main and #6810), the distinct names in all three closest-roadmap lists. Archimedean B(F,G), local u and local rigid duality belong to LanglandsParametersAndPacketsDictionary §§1.4,1.6–1.8; arithmetic inverse limits, class formations and global duality belong to ArithmeticGaloisDuality; local isocrystals and B(G), also used by PadicHodgeTheoryPartII, belong to VectorBundlesAndIsocrystals and BunGAndNewtonStrata. This roadmap supplies the global arithmetic gerbs and comparisons. No second copy or conflicting dropped citation was found.

Source-locator audit: §1.1 ↔ Kottwitz §2.2 p.7; §2.1 ↔ §§2.3,2.6 pp.8–9; §3.1 ↔ §4.1 p.20 and Lemmas6.2–6.5 pp.27–28; §5.1 ↔ Lemma7.1 pp.31–32 and §7.6 p.32; §5.2 ↔ (7.13) p.34 and §§10.5–10.6 pp.47–48; §5.4 ↔ Scholze Construction9.3 pp.23–24 plus the explicitly stated crossed-product derivation. §6.1 ↔ Iakovenko Theorem9.2 p.26, §4.7 p.16 and Kaletha–Taïbi Lemma3.6.4 p.22; §6.3 ↔ Iakovenko Propositions6.1–6.2 pp.19–21; §6.5 ↔ Theorems9.1,13.1,13.3 pp.25,37,39–41; §6.6 ↔ Propositions14.1–14.3 and (14.4)–(14.6), pp.42–44. §7.3 ↔ Kaletha2018a Lemma3.3.6 pp.29–30, Propositions3.4.5–3.4.6 pp.35–37, Proposition3.5.2/Definition3.5.4 pp.40–41, and Taïbi §6.3; §7.4 ↔ Kaletha §§3.6–3.7 pp.42–47; §7.5 ↔ Theorem3.7.3/Corollary3.7.4 p.47 and Theorem3.8.1/Corollary3.8.2 p.58. §8.1 ↔ Kottwitz §2.3 p.8/§13.3 p.65 and Iakovenko Theorems7.1,9.1–9.2 pp.21,25–26, checked with the stated positive-characteristic replacements; §8.3 ↔ Theorems12.1–12.2 pp.34,37 and Proposition12.1 p.36. No locator is marked unverified in the README. Taïbi's numbered statements were checked in arXiv:1701.01330; its journal page numbers were not inferred from preprint pages.

Source independence: 22 passages compared with seven sources: the 15 seeded sections, plus §§2.2,3.2,4.2,6.2,7.1,7.2,8.2. No copied exposition or reused table found; standard formulas and theorem hypotheses account for the common mathematical language. Kottwitz2014 has the largest share, 41 of 114 explicit author-year mentions of the seven directly used works. Its contents were compared: Layers1–2 split §2; Layer3 combines §§4–6,8,10; Layer4 uses §13 and real representations; Layer5 returns to §7. This is not a consecutive chapter plan. Needs §§1.1→1.2→2.1, §§3.1→3.2→3.3 and §§5.1→5.2 force the shared mathematical order. Iakovenko's local-global and fibre-functor material is regrouped in Layer6; Layer7 combines three other papers.

Research link: Kaletha2018a links the global rigid gerb to refined endoscopy and automorphic multiplicities; Kaletha–Taïbi2018 compares it with Kottwitz's gerb. Scholze2018 §9 uses the isocrystal category in a proposed Weil cohomology theory. These connections are stated in the sources read, not inferred from roadmap names.

Scope: mainstream mathematics — arithmetic geometry: Kaletha–Taïbi, Documenta Mathematica 28 (2023); Kaletha, Inventiones 213 (2018), JEMS20 (2018); Drinfeld, Functional Analysis22 (1988). Publisher records verify these venues. Kottwitz and Iakovenko preprints develop the gerbs and isoshtukas of this refereed literature.

Scope evidence: [EMS verifies Kaletha–Taïbi's venue and endoscopic applications](https://ems.press/journals/dm/articles/12823503), [Springer verifies Kaletha2018a](https://link.springer.com/article/10.1007/s00222-018-0791-3), [EMS verifies Kaletha2018b](https://ems.press/journals/jems/articles/15184), and [the journal's MathNet record verifies Drinfeld1988](https://www.mathnet.ru/php/archive.phtml?jrnid=faa&option_lang=eng&paperid=1083&wshow=paper). Langlands–Rapoport's gerbs are in J. reine angew. Math.378 (1987), verified on [Langlands's IAS publication page](https://publications.ias.edu/node/85). Kottwitz2014 and Iakovenko2022 are arXiv preprints; their central notions occur in these published works. No cited author or repository owner matches `hanjiadong0`. The lowest layer uses pinned group extensions, factor sets and semilinear algebra, with affine descent supplied by SchemeAndStackFoundations; it is connected to existing formal mathematics. No maintainer exception is used.

## Not verifiable

- Taïbi2018's printed journal pages: the source service obtained arXiv:1701.01330, whose matching numbered statements were read; the publisher PDF pagination was not checked.
- The original Drinfeld1988, Tate1966, Langlands–Rapoport1987, Kottwitz–Shelstad1999 and Milne2003 texts were not independently certified: this roadmap explicitly cites them through the later sources, which were read.
- Iakovenko §4.7 p.16 asserts nonvanishing of global H¹ without a proof there; that attribution was verified, not promoted to a verified proof. The roadmap separately requires the statement to be proved.

## Source issues

- **Error** in Iakovenko2022 at Proposition11.1, printed p.32: the source says a tensor product of isotypic φ-spaces has a single product type; it should be decomposed by Galois orbits of products of split weights; affects a stated result.
- **Error** in Iakovenko2022 at §11.2, printed p.33: the source says a split matrix endomorphism algebra has central idempotents splitting its multiplicity; it should use primitive matrix idempotents, which are noncentral when the degree exceeds one; affects the proof.
- **Gap** in Iakovenko2022 at Lemma10.2, printed pp.30–31: the source says its chosen radical extension provides the required Galois tower over F; it should justify normality over F and the required local degrees; affects the proof.
- **Error** in Iakovenko2022 at §12.7, printed p.37: the source says the endomorphism invariant equals the positive isocrystal slope; it should be the negative slope, with the opposite algebra supplying the gerbe class; affects the proof.
- **Misprint** in Iakovenko2022 at (14.6), printed p.42: the source says the weight coefficient uses the degree of K_v; it should use the degree of K⁺_w, differing at nonsplit places; affects a stated result.
- **Error** in Iakovenko2022 at the proof of Proposition14.3, printed p.44: the source says decomposition-invariant Weil numbers have slope half their weight; it should allow slopes1 and0 for 2+i at the split prime5; affects the proof.
- **Misprint** in Kottwitz2014 at (6.4), printed p.27: the source says the evaluation map in degree r lands in H²; it should land in Hʳ, with r=2 only in the following specialization; affects nothing.
- **Misprint** in Kaletha–Taïbi2018 at §3.1, printed p.12: the source says E′→E induces cohomology from E′ to E; it should induce pullback from H¹_alg(E,G) to H¹_alg(E′,G); affects nothing.

## For the human reviewers

- Kottwitz2014 and Iakovenko2022 are read as arXiv preprints. The latter contains the tensor error in R01 and additional proof errors listed above; its band argument needs expert scrutiny after the stated repair.
- The indirect primary sources and Taïbi's journal pagination remain uncertified as listed under Not verifiable; their later-source formulations and numbered preprint statements were checked.
