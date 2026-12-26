# Review of RestrictionSpacesOfStationsPartIV (pull request #9137 at e5203eb)
**Verdict:** needs changes

**Summary.** One correction is required: the assertion that no element forks itself is false for the unit element and contradicts the order-zero cabin case. Restricting that Check's label to branch elements repairs it. There is one P2 finding, no small corrections and no format notes; no additional decision is requested from the human reviewers.

## R01 (P2) — The unit element forks with itself.

The Check contradicts the unit case needed by the later constructions. In `TauCetiRoadmap/RestrictionSpacesOfStationsPartIV/README.md`, the Check of 2.7, line 336, says “No element forks itself.” But 1 is clean by 1.5(b), and its image is coprime to itself: the Bézout identity is 1·1 + 0·1 = 1. Thus 1 forks with 1 under the definition at line 314. Indeed, 5.18(a), line 684, says that two order-zero cabins split, their codes both being 1; OAI26lib `Rectangle/Lens/Side.lean`, `Cabin.split_off`, proves precisely this case.

Change only the label to “No branch element forks itself.” The argument following it already proves that narrower assertion for β(i), and can stay.

## Verified sound

Earlier review: “Accepted, with no findings.” It reviewed the same head, so there are no earlier findings to mark repaired, partly repaired or unrepaired. R01 is a newly identified false sentence in unchanged text.

In the following table, indices use the roadmap's order, ind(X,Y) = [Y:X∩Y]. A base-ring model is used only for the clauses it satisfies; ℤ_p[[u]] is not asserted to be a full prism. Equal values test instances, not substitutes for the source and proof-route checks.

| Statement | Instances tried | Left side or construction | Right side or comparison | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 0.23 modes | shapes 0,1,2; shift −2 followed by +3 | (i,−2+3) = (i,1) | shape stays i; shift 1 | agrees | none |
| 0.23(a), tensor lift | K=ℚ, p=3 | generated ring ℤ_(3); 2 and 1/2 belong | valuation 0 for both; v₃(1/3)=−1 | distinguishes nonintegral input | none |
| 0.23(b), tensor unit | K=ℚ; f=2; p=3,2 | norms 1, 1/2 | unit condition 1 | true at 3, false at 2 | none |
| 0.23, generated versus integral | K=ℚ(i), f=(1,0), p=5,2 | at 5: ((1,1)−(−1,1))/2=(1,0) | at 2: difference 1 is not in 2ℤ_(2)[i] | distinguishes larger wrong carrier | none |
| 0.23(c), universal order | ξ=4; second difference mod 27 | 4²−2·4+1=9 | I² contains 9; I³=0 | order 2, not 3 | none |
| 0.23(c), first difference and zero order | ξ=4 mod 9; arbitrary matrices at h=0 | ξ−1=3; every entry in S | I²=0; I⁰=S | order 1, not 2; zero allowed | none |
| 1.1(a), tower and direction | 6ℤ⊆2ℤ⊆ℤ | 3·2=6 | [ℤ:6ℤ]=6 | agrees | none |
| 1.1(a), intersection and sum | X=2ℤ, Y=3ℤ | [3ℤ:6ℤ]=2 | [ℤ:2ℤ]=2 | agrees | none |
| 1.1(a), transfer | ℤ→ℤ/6; X=6ℤ, Y=ℤ | ind(X,Y)=6 | ind(0,ℤ/6)=6 | noninjective transfer works | none |
| 1.1(a)–(c), lanes | X=2ℤ,Y=ℤ; two lanes and none | indices 4 and 1 | 2²=4 and 2⁰=1 | agrees, including empty type | none |
| 1.1(b), intermediate submodules | 6ℤ⊆2ℤ,3ℤ⊆ℤ | mutual indices 2 and 3 | both nonzero, bounded by 6 | agrees | none |
| 1.1(c), length | μ=1,q=2; X=8ℤ,Y=ℤ | log(8)/log(2)=3 | exponent times mesh =3 | agrees | none |
| 1.1(d), gap cocycle | 2ℤ,3ℤ,5ℤ; μ/log q=1 | log(2/3)+log(3/5)=−0.9162907319 | log(2/5)=−0.9162907319 | agrees | none |
| 1.1(d), infinite-index control | 0,ℤ,2ℤ | 0−log 2=−0.6931471806 | gap(0,2ℤ)=0 | commensurability is necessary | none |
| 1.2, bi-regularity | ℤ[t]: (2,t); ℤ: (2,2) | t regular mod 2; 2 divides 2·1 | 2 does not divide 1 | first qualifies, second fails | none |
| 1.2(a), symmetry and powers | ℤ[t], (2,t), powers 2,3 | (4,t³), quotient rank 3 over ℤ/4 | reversed pair gives same quotient | agrees | none |
| 1.2(b), multiplicative counts | ℤ[t], x=2, y=t, z=t²+t+1 | N(x,yz)=8 | N(x,y)N(x,z)=2·4=8 | agrees | none |
| 1.2(b), powers | ℤ[t], (2²,t³) | quotient has 4³=64 elements | N(2,t)^(2·3)=2⁶=64 | agrees | none |
| 1.2(b), regularity control | ℤ, x=y=z=2 | N(2,4)=2 | N(2,2)²=4 | excluded nonregular case | none |
| 1.2(c), coat bound | ℤ[x,y], z=x+y, n=m=2 | z³ mod (x²,y²)=0 | z² mod (x²,y²)=2xy≠0 | exponent threshold distinguishes failure | none |
| 1.2(c), equal finite counts | ℤ, ideals (2,6) and (2,4) | both 2ℤ, both count 2 | equality of ideals | agrees | none |
| 1.2(c), infinite-count control | ℤ[t], (t²)⊊(t) | both quotient counts 0 | ideals unequal | nonzero count is necessary | none |
| 1.3(a)–(c), basic counts | ℤ_p[[u]], Ξ=p−u^e | N(Ξ,u)=p; N(Ξ,p)=p^e | q=p, predicted q and q^e | agrees | none |
| 1.3(c)–(e), later-shift convention | p=3,e₀=162,e₁=54 | N(Ξ₀,Ξ₁)=3⁵⁴ | q^(e_max)=3⁵⁴; wrong exponent gives 3¹⁶² | agrees | none |
| 1.3(d), mesh | p=3, adjacent shifts | e₀=162 | 3e₁=3·54=162 | agrees | none |
| 1.3(f), coat inequalities | e=2,m=1,a=2,b=2 | e·m+b=4≤4; π² mod (X,u²)=0 | π=X·unit+u²·unit | agrees | none |
| 1.3(g), headline | K=ℚ and ℚ(∛2) | automorphism counts 1,1 | degrees 1,3; second would require q=q³ | first allowed, second impossible | none |
| 1.3(e′), Galois consequence | K=ℚ | N(X_j,U)=q | q^n_K=q | agrees | none |
| 1.4(a), localisation | T=R, p inverted | ι(p)·ι(p)⁻¹=1 | κ(1/p) exists; 1/p∉R | distinguishes F from T | none |
| 1.4(b)–(c), step sign | K=ℚ, L=lat(Ξ_j) | indices for U and p: q,q^e_j | steps μ,e_jμ; inverse U step −μ | agrees | none |
| 1.4(c), products and inverse | U·U⁻¹; U² | steps μ−μ=0, μ+μ=2μ | steps of 1 and U²: 0,2μ | agrees | none |
| 1.5(a)–(c), clean contraction | x=1 and x=π | modulo 1 all differences vanish; modulo π in F, 1≡0 | 1 divides every difference; π does not divide 1 in T | π excluded by cleanness | none |
| 1.5(d)–(e), padding | x=1; any L | I(1)=F, L+I(1)=F | every residue class represented modulo 1 | agrees | none |
| 2.6(a), canonical lattice | x=1; x a branch | lat(1)=F; 1∈lat(x) | O+I(1)=F; O⊆lat(x) | agrees | none |
| 2.6(b)–(c), cuts | x clean, y=1 and y=x | cut(x,1)=lat(x); cut(x,x)=I(x) | counts 1 and Nat.card(T/(x)) | agrees, infinite count allowed | none |
| 2.6(c), direction | K=ℚ, x=Ξ_j,y=U | cut=U·lat(x), index q | step +μ | agrees | none |
| 2.7(a), zero powers | any forking x,y; m=n=0 | (x⁰,y⁰)=(1,1) | clean units, Bézout coefficients (1,0) | agrees | none |
| 2.7(b), focus and gluing | x a branch, y=1 | valid focus 1; c=a | c≡a mod x; c≡b mod 1 | agrees | none |
| 2.7(c), distinct branches | i≠k | U^c in (β(i),β(k)); U invertible in F | generated ideal in F is F | coprimality follows | none |
| 2.7 Check, R01 | x=y=1 | Fork(1,1) is true | “No element forks itself” requires false | contradiction | restrict label to branches |
| 2.7 Check, intended branch case | x=y=β(i) | coprime(x,x) would imply 1∈xF | cleanness would imply β(i) divides 1 in T | branch self-fork excluded | none |
| 2.8(a)–(d), degenerate fork | y=1, choose f(x,1)=1,f(1,x)=0 | double(x,1)=lat(x); cut(x,1)=lat(x) | index 1=N(x,1); both gluing conditions mean a∈lat(x) | agrees | none |
| 2.8(b),(e), headline and Lean | A=ℤ[t],s=t,x=2,y=2+t | image pairs satisfy f(0)≡z mod 2; cokernel ℤ/2 | A/(2,t)=𝔽₂, count 2 | index 2=2 | none |
| 2.8(e), infinite quotient | A=ℚ[t,u],s=t,x=u,y=u+t | cokernel of compatible polynomial pairs is ℚ | A/(u,t)=ℚ; Nat.card=0 | index 0=0 | none |
| 2.8(e), missing-coprimality control | A=ℤ,s=1,x=y=2 | every canonical lattice ℤ; index 1 | Nat.card(ℤ/(2))=2 | hypothesis necessary | none |
| 2.8(e), zero ring | A the zero ring,s=x=y=0 | localisation and lattices singleton; index 1 | quotient singleton; Nat.card=1 | agrees | none |
| 2.9(a)–(b), crate count | q=2,n_K=1,k=2,d=3 | representatives: three coefficients modulo 4; 64 | q^(kdn_K)=2⁶=64; length 6μ | agrees | none |
| 2.9(b), boundary | k=0 or d=0 | C=O; index 1 | q⁰=1; length 0 | agrees | none |
| 2.9(c), cross | R=ℤ_p[[u]],k=d=e=1 | (p,u²)∩uR=(pu,u²) | u(p,u)=(pu,u²) | agrees | none |
| 2.9(d), traces and lanes | L=O; two lanes; k=d=1 | trace O²=T²; crate count q^(2n_K) | two copies each count q^n_K | agrees | none |
| 3.10, branch products | one colour, m=2 | B=β²; complementary product 1 | product B=X_j² | agrees | none |
| 3.10, projector and stitching | one colour; m=0 and m=1 | st(a)≡a modulo B | at m=0, modulus 1 makes both residues 0 | agrees | none |
| 3.11(a), zero overlap | c(i,k)=0 | U⁰=1∈(β(i),β(k)) | Bézout ideal T | agrees | none |
| 3.11(b), local fractions | K=ℚ,p=3,x=1/2 | a=2,b=1; ax=1 | norm₃(a)=1 | agrees | none |
| 3.11(c),(c′), headline | empty dataset; constant value 1 | r=0 for empty; r=1 for constant data | zero conditions; all differences 0 | agrees | none |
| 3.11(c), coherence control | two overlapping ℚ-nodes, values 0,1 | proposed interpolant would give 1∈(Ξ_j,Ξ_k) | ideal (p,u^e) is proper | excluded incoherent data | none |
| 3.11(c), coherence sufficient, not necessary | two ℚ-shifts; values 0,p | p=gΞ_j+hΞ_k; choose r=gΞ_j | residues 0,p | no converse claimed | none |
| 3.12(a)–(b), separation and portrait | one colour, m=1 | sep(j,1)=lat(X_j); portrait(y)≡κ(y) | same sole congruence | agrees | none |
| 3.12(a)–(c), padding | m=0; arbitrary higher order | sep(j,0)=F; higher sep+I(1)=F | represented residues modulo 1 are 0 | agrees | none |
| 3.13(a)–(c), conductor | ℚ(i),p=2,j=0 | diffLog/log p=1; cl=1; exponent 2m | row contact e_j≤e_j·cl | agrees | none |
| 3.13, ceiling control | ℚ(√−3),p=3 | diffLog/log p=1/2; ceil=1 | floor=0 gives 1/2≤0, false | distinguishes wrong rounding | none |
| 3.13(d)–(e′), headline | ℚ(i),p=2,j=0,m=1,2,3 | gaps m²log 2: 0.693147,2.772589,6.238325 | m²·2·log 2/2 gives same values | agrees | none |
| 3.13(d), square and parity | two colours, c₁₂=c₂₁=c | contact=2c; index=q^(m²c) | index²=q^(2m²c) | factor 1/2 correct | none |
| 3.13, unramified and zero order | diffLog=0 or m=0 | gap=0; index=1 | conductor exponent 0 in unramified case; sep=lat | agrees | none |
| 3.14(a), negative exponents | a=m+1,b=−e; a=−1,b=e(m+1) | ea+b=em in each case | required threshold em | negative powers covered | none |
| 3.14(b), ratio invariance | ρ=pU⁻e | weighted exponent e−e=0 | ρ and ρ⁻¹ preserve ratio | agrees | none |
| 3.14(b), clearing and padding | m=0 | sep=ratio=F; p⁰ratio=F | sep=F | agrees | none |
| 4.15(a), empty lanes control | X=ℤ,Y=0, Λ empty | X^Λ=Y^Λ=0 | X⊆Y is false | nonempty hypothesis necessary | none |
| 4.15(b), matrix direction | A=E₁₂,B=E₂₁ on two lanes | A(B(x₁,x₂))=(x₁,0) | (AB)x=E₁₁x; BAx=(0,x₂) | composition order correct | none |
| 4.15(c), mast | ℓ≠p; e=−1 and +1 | M(ℓ,−1)M(ℓ,1)=1 | unit of T preserves every lattice | agrees | none |
| 4.15(c), prime exception | ℓ=p,e=1,L=O | pO⊊O | equality for ℓ≠p not asserted here | hypothesis necessary | none |
| 4.16(a), mode twists | shape i; shifts −1,+1 | p·p⁻¹r_X(i)=r_X(i) | shift 0 | agrees | none |
| 4.16(b)–(c), zero order | m_X=0; arbitrary Y | c_X=1,g_X=F; r_Y(i)+F=F | every option and berth of X is F | agrees | none |
| 4.16(d),(d′), steps | K=ℚ,m=2 | U step 2μ; p step 2e_jμ | m n_Kμ and m n_Kp⁻ʲlog p | agrees | none |
| 4.17(a)–(b), letters | constant matrices E₁₂,E₂₁ | composed representative κ(E₁₁) | product message E₁₁, not E₂₂ | agrees | none |
| 4.17(c)–(d), ghost difference | representatives A and A+c_XB | difference c_XB sends vectors into I(c_X)^Λ | reduction modulo each branch power is 0 | agrees | none |
| 4.17(e),(e′), zero order | m_X=0 | every matrix map realises every message modulo 1 | berths F; preservation automatic | expected boundary case | none |
| 5.18(a), split zero cabins | m_X=m_Y=0 | codes (1,1), lock=slit=F | SplitJoint true by Bézout (1,0) | agrees; witnesses R01 | R01 only |
| 5.18(b), room | e=2,d=3,m=1,n=3 | d+em=5≤6=en | k=2: d=3≤4=ek; m+k=3 | agrees | none |
| 5.18(c), node bounds | e=2,m_X=m_Y=1,d=4 | e(m_X+m_Y)=4 | U⁴∈(c_X,c_Y) since U² already belongs | agrees | none |
| 5.18(c), upper bound and layer | e=2,m_X=1,m_Y=3,d=4 | d+em_X=6=em_Y | c_Y mod c_X divisible by U⁴ | agrees | none |
| 5.18(c), index identity | K=ℚ,m_X=m_Y=1 | ind(lock,double)=q^e | ind(p·lat(c_Y),lat(c_Y))=q^e | agrees | none |
| 5.18(c), truncated subtraction | m_X=1,n=2 | m_X−n=0; upper bound lat(c_Y) | slit(Y,X)⊆lat(c_Y) | no inverse p introduced | none |
| 5.19(a), Frobenius direction | K=ℚ(i),p=3,Frob=conjugation | Frob(i)=−i=i³; difference 0 | 0<1 | arithmetic convention correct | none |
| 5.19(a), iteration | K=ℚ(i),p=5,Frob=1 | i^(5^k)=i | difference 0<1 for all k | agrees | none |
| 5.19(b), noncommuting colours | S₃, F=(12),σ=(23),τ=(13),k=1 | g=Fστ⁻¹=(23); gτ=(123) | Fσ=(123) | order of multiplication correct | none |
| 5.19(c),(c′), common realisation | constant message 1 at two shifts; one lane | φ=identity, matrix (1) over T | both messages 1; φ(O)=O | agrees | none |
| 5.19(c), order-zero alternative | m_X=m_Y=0; arbitrary messages | φ=0; all branch residues modulo 1 vanish | both realisation conditions true; φ(O)=0 | agrees | none |
| 5.20(a)–(c), evaluation and cable | r=1,x=1; f=0,1 | evaluations 1; difference 0; constant lifts 0,1 | residues equal; cable contains 0,1 | agrees | none |
| 5.20(b), unit test | r=π,U,1 | norms p⁻¹,p^(−1/e_j),1 | first two <1, last =1 | rejects nonunits, accepts 1 | none |
| 5.20(d)–(e′), lifted units | K=ℚ,p=3,f=2 | r=2 is a unit; eval(r)=2 | ι(r)−κ(2)=0 modulo every branch | agrees | none |
| 5.21(a), trims | one lane,w=−1,k=3 | D_k=D_−k=−1; product 1 | inverse composition identity; −L=L | agrees | none |
| 5.21(b), whirl and ratio | f=−1,w=−1,k=3 | W=−1; D_kκ(W)=1 | ξ=w⁻¹f=1; ξ³=1 | agrees | none |
| 5.21(c), divisibility | second difference, ξ=1+ρ | ξ²−2ξ+1=ρ² | divisibility by ρ² | agrees | none |
| 5.21(c), spring inequality | m=2,h=3,n=0 | min(2,max(3,1))=2 | min(3,2)+min(2,1)=3 | 2≤3 | none |
| 5.21(c), spring inequality | m=3,h=2,n=1 | min(3,3)=3 | 2+1=3 | equality | none |
| 5.21(c), finite grid and boundaries | 0≤m,h,n≤14; h=0; m=0 | 3375 cases; 0 violations | h=0: equal exponents; m=0: I(1)=F | agrees | none |

- Sources: all 15 seeded targets and all 22 target-locator paragraphs checked against OAI26lib at 25d68c0, covering 43 file citations in 40 distinct files; the ten Provenance comparisons checked against OAI26TSF and OAI26BSD at their printed locators.
- Libraries: seven cited Tau Ceti declarations and five search candidates opened at the pins; key inputs are `TauCeti/RingTheory/Ideal/Quotient/Regular.lean:140,171,199`, `TauCeti/Algebra/Category/ModuleCat/Quotient.lean:120`, `TauCeti/RingTheory/Intersection/Basic.lean:215`, `TauCeti/RingTheory/Frobenius.lean:151`, `TauCeti/NumberTheory/LocalField/Different/Monogenic.lean:38`; Mathlib `Mathlib/GroupTheory/Index.lean:64`, `Mathlib/GroupTheory/Commensurable.lean:81,108`, `Mathlib/FieldTheory/Galois/Basic.lean:516`, `Mathlib/NumberTheory/NumberField/Basic.lean:338` resolve the index, additive-map, Galois and basis claims. Pins: Mathlib 9a422c5, Tau Ceti f98bd9c.
- Cross-roadmap citations: 13 individual supplier citations in Needs lines resolve to PressureLawsAndTaggedPacketsPartIII §§3.6–3.8 at 2c122f3; six further comparison citations resolve at the main or open heads listed below.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; independent dependency and section reruns report zero problems, with their output below.
- Elaboration: the target file and the three-signature probe succeed with only the intended `sorry` warning; no binder disappears. `simp`, `rfl` and `infer_instance` do not close the headline. The five near-matches concern quasi-finite algebras, Smith normal form, integer ideal quotients or cyclotomic norms, not this lattice comparison. The unit self-fork witness also elaborates.
- Headlines: four in the README opening: relaxed-lattice index, exact separation gap with conductor, interpolation at nodes, and Galoisness forced by a prism. The first is in Lean; the other three are named in its docstring with their missing prism carriers. A probe using the supplier's actual carrier elaborates without additional mathematical hypotheses.
- Filed text: 22 sections and the scope paragraph compared with the filed text of board issue 41563; departures: none. Sections 1–21 retain their minor ids and statements, §22 is Provenance, and supplier ids follow §§6–8 to §§3.6–3.8. Conditional filed clauses remain beside their primed consequences.
- Change and metadata: a new folder, no removed base items, no changed existing fingerprints, no outside-folder diff; `metadata.toml` has `topic = "math.NT"` and `core = true`. The title and description, including the roadmap-summary block, describe this head.

Supplier citations, all read in `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIII/README.md` at pull request #8415, head 2c122f3:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, line 335 | yes: base, tensor branches, overlaps, residue counts | no Galois hypothesis on the carrier |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: prime-to-p integers are units | full localisation justified |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: invertibility modulo branches; local-fractions statement | arbitrary number field |
| 3.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, line 373 | yes: PrismAPI holds | supplies primed clause |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: same-shift contact sum | exact discriminant normalisation |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: prime-to-p integers are units | justifies negative mast powers |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: overlap residue and norm conditions | m=0 gives inertial comparison |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes: local fractions through PrismAPI | supplies primed stability |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes, line 292 | yes: Frobenius exists for Galois K | clause (a) |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: cross-shift residue and norm conditions | order of colours preserved |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes: local fractions through PrismAPI | supplies primed realisation |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes: lifting and evaluation-kernel identity | tensor generators covered |
| 5.20 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes: local fractions through PrismAPI | supplies primed lift |

Dependency and section output:

```text
depcheck: 143 roadmaps, 736 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 2fbaa0e8bd10 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: common realisation at two shifts, 5.19(c′), used by RestrictionSpacesOfStationsPartVI, 11 clauses: prism → PressureLawsAndTaggedPacketsPartIII §3.7; Galois K → 1.3(g); finite lanes → 4.15; cabins and orders → 4.16; shift relation and k∈ℕ → 5.19(c); inertia coherence → Conventions; Frobenius → PressureLawsAndTaggedPacketsPartIII §3.6(a); integral entries → 5.19(c); common representatives → 3.11 and 5.19(b); realisation → 3.12 and 4.17; preservation of O^Λ → 2.6 and 4.15. The unconditioned form uses PressureLawsAndTaggedPacketsPartIII §3.8.

Downstream use: separation gap and conductor, 3.13(c)–(e′), used by RestrictionSpacesOfStationsPartV, 8 clauses: prism → PressureLawsAndTaggedPacketsPartIII §3.7; shift/order → Conventions; branch powers → 3.10; separated lattice → 3.12; canonical lattice → 2.6; finite index and gap → 1.1 and 3.13(d); discriminant normalisation → supplier Conventions and 3.13(e); absence of an extra Galois assumption → 1.3(g).

Downstream use: boost, 5.21(c′), used by RestrictionSpacesOfStationsPartV §4.20, 8 clauses: finite matrices → 4.15; tensor units and universal order → 0.23; lifted units → 5.20(e′); trims and whirls → 5.21(a)–(b′); realisation → 4.17; branch divisibility → 3.10 and 5.21(c); springs → 5.21 definition; all n including zero → the stated minimum inequality. RestrictionSpacesOfStationsPartVI also takes foci directly from 2.7(b), whose unit case is the witness for R01.

The native Lean headline has eight matching components: CommRing A, Localization.Away s, the two IsBiregularPair hypotheses, coprime images, canonicalLattice, AddSubgroup.relIndex, Ideal.span {x,y}, and Nat.card. Its representation introduces no hidden finiteness or domain assumption. With the supplier's real declarations present, this additional carrier probe elaborates:

```lean
open TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII in
example (p : ℕ) [Fact p.Prime] (K : Type) [Field K] [NumberField K]
    (v : K →+* ℂ_[p]) (J : ℤ) (P : Prism p v J) : IsGalois ℚ K := by
  sorry
```

The probe confirms that the missing carrier is supplied by the open roadmap, not the pinned libraries; it does not prove the Galois theorem or permit that roadmap import in Suggested.lean.

Overlap check: read RestrictionSpacesOfStationsPartVI (#9166), PressureLawsAndTaggedPacketsPartIII (#8415), PressureLawsAndTaggedPacketsPartX (#8814), RestrictionSpacesOfStationsPartIII (#9112), and RestrictionSpacesOfStations (#9131), all five closest roadmaps; the other two closest-roadmap lists contain none. Prisms and Frobenius belong to PressureLawsAndTaggedPacketsPartIII; foci, common realisations and prism lattices belong here and are consumed by PartVI, whose ownership paragraph at line 1087 explicitly leaves them here. PartIII owns consequences of the pages; PartI owns station parameters and bars; PressureLawsAndTaggedPacketsPartX owns radios and decoder/routing constructions. None supplies a second copy of the present targets. Also read the PartII and PartV designs and the filed InterpolationAtRetainedPlaces consumer: the ordinary modes/tensor-unit definitions are hosted here as 0.23 under the prescribed supplier placement, and PartII must consume that owner when packaged; its internal modes remain separate. PressureLawsAndTaggedPacketsPartIV §3.7 uses the same length normalisation inside its rebates route, without a reverse dependency.

Comparison citations resolved: GroebnerEliminationAndBezout §6.4 (projective intersection lengths; native cardinality input cited separately), Completed/LocalFieldsRamification's Different and discriminant contract, PrismaticCohomologyPartIII §7.12 (different prism notion), ActivationOfProjectedProductsPartIV §4.16 (bit configurations), PressureLawsAndTaggedPacketsPartV §3.7 (infinite seats), and PressureLawsAndTaggedPacketsPartIV §3.7 (rebates). Main's ordinary lattice and local-field material is cited rather than claimed anew.

Beyond the filed text: 0.23 hosts the prescribed ordinary modes, tensor lifts/units and universal orders; 1.3(g) derives Galoisness from the prism's counts; 2.8(e) states the general localisation theorem; primed clauses retain the filed statements and discharge PrismAPI or Galois hypotheses through their named providers; added Checks test these extensions. No filed result is replaced by its generalisation.

Source independence: 32 passages compared with three sources: all 22 numbered target sections against OAI26lib and all ten Provenance paragraphs against OAI26TSF/OAI26BSD. No reproduced prose beyond mathematical expressions and forced terminology was found. Largest share: OAI26lib supplies all 22 primary target-locator paragraphs, comprising 43 file citations. Its module layout and the manuscripts' contents were compared: the six layers regroup Local, Probe, Dock, Lens and Compass material. In particular, Crate supplies 1.1 and 2.9, Split supplies 1.2 and 1.3, and Squeeze supplies 1.3 and 3.14. The Needs lines force counts → localisation → canonical lattices → separation → cabins → two-shift/boost constructions; the layers do not reproduce a run of manuscript sections.

Research link: the source is OpenAI's 2026 formal arithmetic development: OAI26TSF §16.3 computes local quotient lengths and conductors; OAI26BSD §3.4.4 uses lifted character units in dyadic index bounds. The README and PartV/VI consumer contracts connect the prism versions to fair-boat constructions and the three conditional arithmetic assemblies.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments,” covers the unrefereed [openai/math](https://github.com/openai/math) development, meeting the publication, personal-mathematics and importance tests. The field is number theory; native modules, ideals and localisation supply its lowest rung. The cited author is OpenAI, not CBirkbeck; OAI26TSF/OAI26BSD are preprints, not journal publications.

## Not verifiable

- The external OAI26lib development was inspected as source text, including the cited proof terms, but its build was not rerun. No sampled source text remained unavailable.

## Source issues

- none

## For the human reviewers

- none
