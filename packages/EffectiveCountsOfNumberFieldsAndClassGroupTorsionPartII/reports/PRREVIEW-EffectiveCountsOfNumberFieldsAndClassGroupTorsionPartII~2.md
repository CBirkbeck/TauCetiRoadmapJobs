# Review of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (pull request #7644 at 96e24ea)
**Verdict:** needs changes

**Summary.** Changes are needed in two proof sketches: coefficient norms are only submultiplicative, and the relative generator in §11.1 need not have absolute degree [K:ℚ]. Both assertions have elementary counterexamples and local repairs. There is one small correction and one format note, unchanged from the earlier review; the formal-definition reuse is left for human licence review.

## R01 (P2) — The sum of absolute values of polynomial coefficients is not multiplicative.

The size argument in §7.4 invokes an equality that cancellation can destroy. In `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md`, line 124, the sentence is “Degrees and the sums of absolute values of coefficients are additive and multiplicative under products.” For P=X+1 and Q=X−1, both coefficient sums are 2, whereas PQ=X²−1 has coefficient sum 2, not 4.

Replace that sentence with: “Under products, total degrees are subadditive and the sums of absolute values of coefficients are submultiplicative.” Those inequalities suffice for the stated size bounds, including over a general commutative ring.

## R02 (P2) — Generating K over ℚ(i) does not give the generator absolute degree [K:ℚ].

The counting argument must use an upper bound on the generator's degree, rather than identify it with the degree of K. In §11.1, `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md`, line 514, the minimal polynomial is said to be “of degree n ≤ d”, after line 513 sets n=[K:ℚ]. Take K=ℚ(i), m=2, d=2 and α=1. This α is a relative minimum, satisfies the height bound, and K=ℚ(i,α), but its minimal polynomial is X−1, of degree 1 rather than n=2.

Change the phrase to “of degree at most n ≤ d”. This is exactly what membership in S_α needs, and follows from α∈K.

## C01 — The Check in §10.3 does not rule out every linear bound.

In `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/README.md`, line 490, “A bound linear in the degree is false” is followed by the single biquadratic example. Its five subfields exceed degree 4 but not twice that degree. Write “The bound [L:k] is false”, or supplement the example with multiquadratic fields of degree 2^r: their subspaces of dimension ⌊r/2⌋ already outgrow C·2^r for every fixed C.

## N01 — The description introduces dependencies without listing them.

The paragraph beginning “Dependencies (the roadmaps the README cites by name and section, …)” gives no list. It would be clearer to name the four suppliers on main or remove that introductory fragment.

## Verified sound

Previous review: the earlier report read this same head and raised no findings. Its C01 (“A bound linear in the degree is false”) is not repaired, and its N01 (“Dependencies (the roadmaps the README cites by name and section, …)”) is not repaired. They remain C01 and N01 above. R01 and R02 are new findings from the full reread.

Headline signatures: §9.1 generating relative minimum; §10.1 relative root-discriminant bound; §11.3 explicit restricted-ramification count; §12.3 torsion-to-field-count inequality; §13.2 fixed-discriminant count; §13.4 explicit Malle bound; §13.5 explicit torsion bound. All seven occur in Suggested.lean. Its docstring identifies the remaining Layer 13 statements as corollaries of these.

| statement | instances tried | stated value or bound | computed values | result; change |
|---|---|---|---|---|
| Conventions; placeOrd, placeStep, placeAbs | ℚ(i), π=1+i; inert prime 3 | ord(π)=1; step=log(2)/2; abs(π)=2⁻¹ᐟ² | abs(3)=1/3, not 1/9; ord(0)=0, abs(0)=0 | agree; none |
| HasSizeOver; §7.4(i),(iii) | g=0, S=∅ over ℤ; zero ring | size-zero integers: −1,0,1; count ≤4 | 3≤4; zero ring: one element, 1≤4 | agree; none |
| IsRelationOfSize; tangentSpaceOfRelations | x=0, polynomial X; x=1, X−1 | derivative u=0 in either tangent space | D(X)(u)=u; D(X−1)(u)=u | agree; none |
| HasRelationOfDegreeHeight | κ=0 or 1, x=0, H=0 | nonzero constant cannot vanish; X can | constant c≠0 evaluates c; X(0)=0, coefficient height 0 | agree; none |
| logTangentNorm | x=(3,9), ξ=(1/3,2/3) or (1/3,0) | first norm 1, second norm 3 | at 3: c=1/3 cancels (1,2); second vector retains denominator 3 | agree; none |
| IsShortAt; HasShortFamily | empty family; ℓ=−1 or 0 | empty sum cannot meet ℓ=−1; can meet ℓ=0 | sum=0; 0≤−1 false, 0≤0 true | agree; none |
| ShortTangentStatement | empty index set and B=0 | antecedent requires positive Q^κ≤0 | Q=2^(2^(2κ))>0; antecedent false | intentional conditional predicate; none |
| embeddedFields; embeddedDiscr | d=0,1; infinite intermediate extension | no degree-zero number fields; degree-one field ℚ | counts 0,1; infinite finrank=0 excluded by FiniteDimensional | agree; none |
| embeddingIndex; SatisfiesIndexCondition | S₃ on three embeddings | identity index 0; transposition 1; three-cycle 2 | 3−3=0; 3−2=1; 3−1=2 | agree; none |
| §7.1 derivation and moving root | d=2, x=√2, u=(1,0,0) | δ=−√2; perturbed polynomial vanishes | −4/(2√2)=−√2; 2√2·(−√2)+4=0 | agree; none |
| §7.1 linear polynomial | d=1, x=3 | δ=−u₀−3u₁ | μ′(3)=1; −(u₀+3u₁)/1 | agree; none |
| §7.2 slow sets | p=2,c=0,r=1; {4+ϑ} versus {1,4+ϑ} | singleton fails; pair is slow | a=1/4 gives abs(velocity)=4>1; pair forces abs(a)≤1 | agree; none |
| §7.2 rescaling and singleton criterion | p+ϑp, c=1,r=1/p; infinity 2+ϑ | rescaled velocity 0; infinite threshold 1/2 | [1/p]₁(p+ϑp)=1; vel((2+ϑ)/2)=1/2 | agree; none |
| §7.3 slow evaluations [sample] | P=X,y=p,c=1,a=1/p; empty family | adjusted λ gives velocity 0; empty needs r≥0 | ordinary evaluation gives −1; λ(X)=p+ϑp gives 0; λ(1)=1 | agree; none |
| §7.4 products [sample; R01] | P=X+1, Q=X−1 | asserted coefficient norm 2·2=4 | PQ=X²−1 has coefficient norm 2 | false; submultiplicativity |
| §7.4 sums and determinants [sample] | two ones; n=0,1; g=0 | sum size ≤1; determinant size ≤n(g+n) | 2 has size 1; empty determinant 1 has size 0; 1 has size 0≤1 | agree; none |
| §7.4 coefficients and derivatives [sample] | P=a₀+a₁X+a₂X² | coefficients have bounded size; derivative size ≤30 | P′=a₁+2a₂X: total degree 2, coefficient norm 3≤2³⁰ | agree; none |
| §7.5 rows [sample] | n=0; n=1,M=(1),c=r=0,y=2 | empty row; lifted row (2) slow | empty determinant 1; pos(2)=2 and velocity 0≤0 | agree; none |
| §7.6 determinants [sample] | ι=∅,N=0,c=0 | matrix (1,[η]₀); empty evaluation iff r≥0 | all entries have velocity 0; determinant 1 forces 0≤r | agree; none |
| §7.7 few sums | n=0,m=50; J=∅ | 20052<2⁵⁰; empty conclusion | 50·401+2=20052; margin 35.70854 bits; zero subset sums force ρ≥0 | agree; none |
| §7.8 integer slow families | g=1 versus 2; V=∅,c=r=0 | numeric absorption requires sufficient g | 9>8 excluded; 22≤64; constant-polynomial velocities 0 | agree; none |
| §7.9 evaluations [sample] | construction at d=1,t=6,b=7776 | 200·3²≤b; 3(8+14+6+1)≤b | 1800≤7776; 87≤7776 | agree; none |
| §7.10 root velocity | d=1,Q=X−x̂; factorial at d=2 | unit derivative; loss divides by abs(d!) | Q′=1; 1/abs(2!)=1/2 at infinity, 2 at p=2 | agree; none |
| §7.11 admissible minors | d=1; d=0 | sizes and cardinality fit g₁; degree-zero condition vacuous | 15552≤46656; 1088391168≤2176782336; [F:k]≥1>0 | agree; none |
| §7.11 pole restriction | x=3,p=3,c=1/3,r=1,a=1/3 | hypothesis at a₀ excludes this pole | abs(c)=3>1; proposed conclusion also gives 3>1 | agree; none |
| §7.12 derivation bounds | x=j=0 or 1, d≥1 | δ=0 at the apparent zero denominator | relations force u₀=u₁=0; all higher uᵢ=0; numerator 0 | agree; none |
| §7.13 vanishing [sample] | x=√2,u=(−2,0,1) | δ=0 does not imply u=0 without tangency | ν(x)=0; δ=0; u₂=1 violates tangent equation u₂=0 | agree; none |
| §7.13 degree not bounded [sample] | d=0, x of any positive degree | δ=0 forces u₀=0 | δ=−u₀/μ′(x); μ′(x)≠0 | agree; none |
| §7.14 heights [sample] | x=0,d=1,f=2a₁,H=0 versus 1 | H=0 would fail; H=1 permitted | h(z_f)=log 2>0; log 2≤3g | agree; none |
| §8.1; IsRelativeMinimum | ℚ:1 and 2; ℚ(i):1+i | 1 is minimum; 2 and 1+i are not | β=1 is smaller than 2 and √2; nonzero integer abs≥1 | agree; none |
| §8.1 nonunit minimum | ℚ(√3),α=1+√3 | relative minimum need not be a unit | norm −2; unit smaller at both embeddings would require k≥1 and k≤0 | agree; none |
| §8.2 integrality | m=4,p=2, ramification e>1 | squarefree hypothesis cannot be omitted from pole route | abs(2c)≤1 permits abs(c)=2>2^(1/e) | agree; none |
| §8.3 rigid points | K=ℚ,α=1, coordinates m,−1,1 | no moving tangent coefficients; height contribution log m | relations give u=0; h(−1)=h(1)=0 | agree; none |
| §8.4 rigid-point fibres | d=0,1,2; μ=X−a or X²−2 | fibre sizes at most d | no degree-zero algebraic elements; root counts 1 and 2 | agree; none |
| §9.1 generator [sample; headline] | ℚ(√2), α=3+2√2 | other embedding ≤e⁻¹; h≤1+log(8)/4 | 0.171573≤0.367879; 0.881374≤1.519860 | agree; none |
| §9.1 hypotheses [headline] | K=ℚ; K=ℚ(√−5),k=ℚ | α=1 works over ℚ; second pair excluded | h(1)=0≤1; imaginary quadratic minima ±1 have degree 1<2 | agree; none |
| §10.1 root discriminant [sample; headline] | identity extension; ℚ(ζ₈)/ℚ(i) | equal logs for identity; log 4≤(5/2)log 2 | lcm(1)=1; 1.386294≤1.732868; different exponent 4≤5 | agree; none |
| §10.1 wild endpoint [sample] | ℚ(√2)/ℚ, prime above 2 | different exponent ≤e−1+ord(2) | 3=2−1+2 | agree; none |
| §10.2 radicals [sample] | z=0,l=2; z=12,l=2,p=5 | trivial extension; scaling preserves unramifiedness | degree 1≤2; (y/2)²=3, valuation at 5 equals 1 | agree; none |
| §10.2 excluded primes [sample] | z=−1,l=2,p=2; z=3,p=3 | first prime divides l; second violates order divisibility | ℚ(i) ramifies at 2; ord₃(3)=1 not divisible by 2 | agree; none |
| §10.3 intermediate fields [C01] | degree 1; biquadratic degree 4 | counts ≤2ⁿ; example excludes only bound n | 1≤2; 5≤16; 5>4 but 5≤2·4 | agree; sharpen Check wording |
| §11.1 containing i [sample; R02] | K=ℚ(i),α=1,m=2,d=2 | route asserts minpoly degree n=2 | minpoly=X−1 has degree 1; K=ℚ(i,1) | false; degree at most n |
| §11.1 absorption [sample] | σ=m=2 in numerical inequality | log m+14σ+2≤32σ log m | 30.693≤44.361; 32σ³(2σ+1)=1280≤2048=σ¹¹ | agree; none |
| §11.2 all fields [sample] | d=2,m=2 | adjoining i groups three quadratics in one degree-four field | ℚ(i),ℚ(√2),ℚ(√−2)⊂ℚ(ζ₈); fibre 3≤16 | agree; none |
| §11.3 explicit constant [headline] | quadratic-or-rational fields; m=1,2,3,6,30,210,2310 | counts 1,4,2,8,16,32,64 | fundamental-discriminant enumeration gives 1,4,2,8,16,32,64 | agree; none |
| §11.3 tower absorption [headline] | d=0,…,60; d=0 boundary | 2(4d+4)^(8d+8)≤2^((d+1)(d+79)) | least margin 62 bits at d=0; no degree-zero fields | agree; none |
| §11.4 absorbed factor; fieldCountConstant | n=0,l=2; n≥1 as required | n=0 excluded | A(d,0)=65536; 8·65536=524288>65536 | agree; none |
| §12.1 discriminant index | cyclic cubic discriminant 49; S₃ transposition | index 2 gives square divisor; index 1 does not | floorRoot(2,49)=7; 3−2=1<2 | agree; none |
| §12.2 count deductions | a=2,ε=0,X=49 | at most C·X^(1/2) from modulus count | possible positive moduli ≤7; 7C=C√49 | agree; none |
| §12.3 torsion transfer [headline] | K=ℚ,l=1 or 2 | h₁≤U(1,1); h₂≤4U(2,2) | 1≤1; 1≤4·4=16 | agree; none |
| §12.3 fibre multiplicities [headline] | K=ℚ(√−105),l=2 | all eight classes cannot map into one quadratic extension | eight reduced forms; Cl[2]=8; squareclass bound per quadratic fibre 2 | agree; none |
| §13.1 ramification-prime count | d=1,m=1 | one field; constant at least 1 | disc(ℚ)=1; count 1≤A(1,n) | agree; none |
| §13.2 fixed discriminant [sample; headline] | d=2,D=8; D=1 | two quadratics at 8; only ℚ at 1 | ±8 fundamental; count 2≤A(2,n)8^(1/n); count at 1 is 1 | agree; none |
| §13.3 bounded discriminant | quadratic fields, X=10,100,1000,10000 | 6,61,607,6086 | enumeration: 6,61,607,6086; degree≤2 totals add ℚ | agree; none |
| §13.4 Malle bound [sample; headline] | d=2,a=2,X≥1 | only ℚ satisfies Ind(2) | quadratic transposition index 1; ℚ index 0; count 1≤A(2,n)X^(1/2+1/n) | agree; none |
| §13.5 torsion [sample; headline] | discriminants −23,−3299; l=3 | 3-torsion counts 3,9 | orders: (1:1,3:2); (1:1,3:8,9:18) | agree; none |
| §13.5 genus and constants [sample] | D=−15,−84,−420,−5460; d=2 | 2-torsion 2,4,8,16; exponents 2025,2209 | ramified prime counts 2,3,4,5; 2^(t−1); 45²=2025,47²=2209 | agree; none |
| §13.6 arbitrary exponents | ε=1/2,n=3,m=8 | 1/n<ε and m^(1/n)≤m^ε | 1/3<1/2; 2≤√8; same n works for all m≥1 | agree; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set and elementary size inequalities |
| 7.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes | ord, step, abs(x)_𝔭 = exp(−ord·step), scaling under restriction |
| 7.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set and elementary size inequalities |
| 7.7 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set and elementary size inequalities |
| 7.8 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set and elementary size inequalities |
| 7.9 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set and elementary size inequalities |
| 7.11 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes | ord, step, abs(x)_𝔭 = exp(−ord·step), scaling under restriction |
| 7.11 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set and elementary size inequalities |
| 7.11 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 7.12 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set and elementary size inequalities |
| 7.13 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 7.14 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.2 | yes | yes | sizes over a set and elementary size inequalities |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.1 | yes | yes | ord, step, abs(x)_𝔭 = exp(−ord·step), scaling under restriction |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 8.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.5 | yes | yes | lattice Λ_z; (i) the pole criterion with ρ = 1 |
| 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.3 | yes | yes | 𝒯_g(y; C); (i), (ii), (v) as used in 8.3 |
| 8.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7 | yes | yes | slow log tangent vectors and R(g, C, η, H) |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.7 | yes | yes | slow log tangent vectors and R(g, C, η, H) |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes | growth scales; (i) σ(s)² ≤ σ(s+1), (iii) tower step, (iv) |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| 8.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §6.3 | yes | yes | count T₄(σ(s+26))·e^(H/σ(s))·e^(Ση) under 𝒮 |
| 10.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 10.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 10.3 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields of a field of characteristic 0 |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes | growth scales; (i) σ(s)² ≤ σ(s+1), (iii) tower step, (iv) |
| 11.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| 11.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 11.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes | growth scales; (i) σ(s)² ≤ σ(s+1), (iii) tower step, (iv) |
| 11.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.8 | yes | yes | σ_X; (i) σ_X(0) = X+2, (iii) bound, (v) tower shift |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.9 | yes | yes | growth scales; (i) σ(s)² ≤ σ(s+1), (iii) tower step, (iv) |
| 11.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 11.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §2.8 | yes | yes | σ_X; (i) σ_X(0) = X+2, (iii) bound, (v) tower shift |
| 12.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 12.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 12.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 12.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 12.2 | ArithmeticStatisticsPartI §0.7 | yes | yes | embedded fields of a field of characteristic 0 |
| 12.3 | ArithmeticStatisticsPartIV §3.1 | yes | yes | torsion counts h_l(K) = #Cl(K)[l] |
| 12.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| 13.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| 13.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 13.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| 13.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 13.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.4 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| 13.5 | ArithmeticStatisticsPartIV §3.1 | yes | yes | torsion counts h_l(K) = #Cl(K)[l] |
| 13.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| 13.6 | ArithmeticStatisticsPartIV §3.1 | yes | yes | torsion counts h_l(K) = #Cl(K)[l] |
| 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes | yes | index ind(K, γ), Ind(a); (iii) every field satisfies Ind(1) |
| 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes | yes | U(d, m), A(d, n), B(d, l, n); (i)–(iii), finiteness in (ii) |
| 13.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes | yes | 𝒮; Lean repeats its mathematical predicate |
| supplier contracts and comparison | ArithmeticGaloisDuality §R02.3.1 | yes | yes | native unramifiedness; S-unit radicals; comparison only |
| Checks | ArithmeticStatisticsPartV §3.3 | yes | yes | quadratic fields and fundamental discriminants |
| Checks | ImaginaryQuadraticClassNumber §1.3 | yes | yes | ideal classes and reduced forms |
| Checks | ImaginaryQuadraticClassNumber §2.3 | yes | yes | imaginary quadratic class-number bound |
| Checks | ImaginaryQuadraticClassNumber §3.6 | yes | yes | nine class-number-one discriminants |

- Source checks: 15 seeded targets checked at their LSABC26 file/declaration locators, including hypotheses; this source has declarations, not printed theorem/page numbers. Five further passages were compared for wording.
- Pinned library checks: 25 elaborated target-file types compared with the README, plus supporting declarations, including Mathlib/FieldTheory/PrimitiveElement.lean:395, Mathlib/Algebra/Algebra/Equiv.lean:489, TauCeti/NumberTheory/Height/NumberField.lean:417 and :480, and TauCeti/NumberTheory/NumberField/LocalGlobal/Different/Wild.lean:47.
- Supplier checks: all 62 cross-roadmap citations in the 35 Needs clauses resolved on main; five further comparison/Check citations are tabulated. The base's repeated Lean definitions have the same mathematical values.
- Elaboration: Suggested.lean exits 0 with seven `sorry` warnings only; the 25 `#check @name` results retain the required binders. On a scratch copy, none of the seven targets closed by `simp`, `rfl` or `infer_instance`; no matching one-lemma proof was found at the pins.
- Automatic checks: all supplied checks passed; rerun dependency and section checks passed. There are no fingerprint changes, outside-folder changes, sorried definitions or option overrides; metadata has `core = true`.
- Numerical checks: seven explicit U(2,m) counts, four quadratic-discriminant counts, three reduced-form groups with composition and associativity checked, and the degree-0-to-60 tower margins were recomputed.

The sampled declarations support the stated targets. The additional generality in §§9.1 and 10.1 comes from the explicit Minkowski and different-ideal routes, respectively, rather than from pretending the source states those stronger forms. In §7.14 the generic-minor source result is extended by the stated polynomial-height calculation. For §§8.4 and 11.1–11.2, algebraic elements of an arbitrary characteristic-zero ambient field embed in an algebraic closure without changing their minimal polynomial or absolute height.

Downstream use: §11.3 explicit unramified-field count, 5 clauses: finite-dimensional embedded fields → ArithmeticStatisticsPartI §0.7 and `embeddedFields`; unramified outside m → EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 and native `Algebra.IsUnramifiedIn`; 𝒮 → that roadmap §3.1 and `ShortTangentStatement`; positive n,m → explicit theorem binders; A(d,n) → that roadmap §1.2 and `fieldCountConstant`. The finite-set conclusion and bound both elaborate.

Downstream use: §13.4 Malle bound, 6 clauses: embedded fields → ArithmeticStatisticsPartI §0.7; degree/discriminant cutoff → `embeddedFields` and native `NumberField.discr`; Ind(a) → EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 and `SatisfiesIndexCondition`; 𝒮 → that roadmap §3.1; a,n≥1 and X≥1 → explicit theorem binders; constant uniform in a and X → `fieldCountConstant d n`. `AlgEquiv.arrowCongr` acts by τ↦γ∘τ, so the orbit count matches the supplier's index.

Downstream use: §13.5 torsion bound, 5 clauses: number field of degree at most d → native instances and explicit bound; l,n≥1 → explicit binders; l-torsion cardinality → ArithmeticStatisticsPartIV §3.1 and native `ClassGroup`; 𝒮 → EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1; B(d,l,n) and discriminant factor → that roadmap §1.2, `fieldCountConstant (d*l+1) n` and native `NumberField.discr`. The intermediate torsion-to-field-count signature in §12.3 also elaborates.

Overlap check: read EffectiveCountsOfNumberFieldsAndClassGroupTorsion, NumberFieldArithmetic, EffectiveBoundsPartII, SubspaceTheorem (#5447), ArithmeticTensorPrices (#5447 and #7134), and ExplicitConsequencesOfAbcPartII (#7201). The base owns sizes, tangent spaces, rigid points, the conditional rigid-point count and counted-field conventions; NumberFieldArithmetic owns the different bound already realised in Tau Ceti. The other scopes share background on heights or counting, but no target owned here. ArithmeticGaloisDuality owns the S-unit special case cited for comparison; §10.2 adds divisible valuations. ExplicitNumberFields §0.7 is restricted to Galois extensions and gives a different discriminant bound. The board-package search found no second owner of derivative minors or relative minima. No open head changes this folder or drops a cited supplier id.

Dependency check: `depcheck: 57 roadmaps, 198 edges, 0 problem(s)`

Section check: `sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`

The title and description correctly describe a new Part II folder, its conditional counts, suppliers and native proof routes. There are no removed or renumbered base units; the description's only note is N01.

## Not verifiable

- LSABC26's proof of 𝒮 was not audited; 𝒮 is an explicit hypothesis in this roadmap and its Lean count statements.
- The external LSABC26 and Alpöge–Anonymous–Claude developments were read as sources, not built; their full proofs were not independently verified.

## Source issues

- none

Source independence: 20 passages compared with 1 source, LSABC26; no copied non-mathematical prose found. The formal relative-minimum definition is referred for licence review below. Largest share: LSABC26, 35 of 35 citation groups. Its README file-layout overview and the cited files' section headings were compared: the roadmap combines root velocity, tangent lifting and elimination in Layer 7, and separates the generating-minimum and ramification inputs. Needs edges force 7→8→11→13 and 9→11, rather than a transcription of the source's arrangement.

Research link: Layer 13 supplies explicit conditional versions of the class-group torsion, discriminant-multiplicity and Malle upper-bound problems. LSABC26 Statements.lean connects these to Brumer–Silverman, Duke, Zhang, Ellenberg–Venkatesh and Malle (2002); its SmallGenerator.lean connects relative minima to Voronoi (1896).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests through the Alpöge–Anonymous–Claude release. Its project 11, Statements/ClassGroupsAndFieldsProved, carries the unramified, discriminant, Malle and torsion counts. Field: number theory. LSABC26 is an unrefereed rewriting of the release, and the PR author matches no cited author.

## For the human reviewers

- TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII/Suggested.lean:226 repeats LSABC26's `IsRelativeMinimum` name, binder and three mathematical conditions as a conjunction (src/Lib/NumberField/House/SmallGenerator.lean). The source README declares Apache-2.0 except where noted. Check applicable attribution and notice requirements for this adaptation.
