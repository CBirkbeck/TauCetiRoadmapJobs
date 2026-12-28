# Review of FunctionFieldLeadingTermsPartIV (pull request #9893 at 17cf8a3)
**Verdict:** accepted

**Summary.** Accepted, with no blocking findings. The Euler-product, leading-term and sign calculations agree with the stated normalisations, and the six Lean headline statements elaborate with their hypotheses intact. Two small corrections and one optional format note remain: a supplier section-number collision, qualifications of the sign claim in the explanatory text, and an explicit prerequisite citation. The external formalisation's reuse licence remains for human review; KT03 remains uncertified.

## C01 — The second addition of SchemeAndStackFoundations §2.27 must be renumbered at merge

The Godement addition at `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 6888, uses the same id as three other additions: #7685, “Étale direct images along integral morphisms” (that file, line 7048); #8268, “Generation along thickenings” (line 6800); and #8864, “Cohomology of henselian local rings with arbitrary coefficients” (line 6745). This roadmap also uses #7685's §2.28, so the order matters. The second to merge renumbers its addition and its citations. Keep the current id until that integration step; then update the references to the Godement naturality section throughout this roadmap, including §5.12 and its supplier contract.

## C02 — The explanatory references to the sign class should retain the resolution hypothesis

The downstream-consumer paragraph in `TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md`, line 1368, calls the sign class “proved in 3.9”. The description's `roadmap-summary` block says “It also proves the sign class of FunctionFieldLeadingTerms”, and the following prose repeats the unqualified claim. The actual target in §3.9(c), and `sign_on_torus`, assume (R₀) over the prime field; ResolutionInPositiveCharacteristic §8.1 defines that hypothesis without proving it outright. Qualify these explanatory references with “given (R₀) over every prime field”. The correctly qualified theorem statements need no change.

## N01 — The lead prerequisite of §3.9 could be cited explicitly

At `TauCetiRoadmap/FunctionFieldLeadingTermsPartIV/README.md`, line 812, adding FunctionFieldLeadingTerms §1.3(a) would make the prerequisite for leads explicit. The dependency already holds through §2.4, so scheduling is unaffected.

## Verified sound

Here `E/𝔽₂` denotes `y² + y = x³`, with trace zero and `N₀ = #E(𝔽₂) = 3`; `a_n` denotes the sum of its two Weil numbers to the power `n`. Values use the total quotient convention of the README.

| statement | instances tried | left-hand value | right-hand value | result | change |
| --- | --- | --- | --- | --- | --- |
| Conventions: Frobenius | `ℙ¹/𝔽₂`, arithmetic pullback | alternating trace `1 + 1/2 = 3/2` | `#ℙ¹(𝔽₂)/2 = 3/2` | agrees; geometric trace would be `3` | none |
| Conventions: properness | `𝔾_m/𝔽₂`, `ℓ = 3` | `H¹` eigenvalue `1/2`, squared norm `1/4` | weight-one prediction `1/2` | unequal; properness excludes this case | none |
| Ghost and lead definitions | `(num,den) = (1,1−X)` | `gh_0 = 0`, `gh_n = 1` for `n>0` | lead `(-1,1)`; quotient by `(1−z)^(-1)` equals `1` | agrees, including negative order | none |
| Fitted polynomial; point carrier | zero group; `E/𝔽₂` | zero: `P=1`, trace `0`; elliptic: `P=X²+1/2`, product at `1` is `3/2` | normalised point counts `1`; `3/2` | agrees | none |
| Projectivity and resolution predicates | `X=ℙ¹_k`, `U=X`, `f=id` | closed embedding into `ℙ¹_k`; restriction is identity | integral smooth source, dominant modification | predicates inhabited on the test | none |
| §1.1(a)–(e), zero variety | `A=0`, constant numerator and denominator `1` | `L(s)=1`, all local factors `1`, rank `0` | `Leading(L,0,1)`; product `1` | agrees | none |
| §1.1(f)–(j), regulator and formula | constant `E/ℙ¹_𝔽₂`; rank-one pairing value `2` | elliptic formula `1·1·2/(3·3)=2/9` | complete `L(1)=2/9`; scaled rank-one determinant `2 log 2` | agrees; `log q` is not substituted for `log p` | none |
| §1.1(c), uniqueness | `L(s)=s−1` | order-one quotient `1` | order-zero limit `0`, excluded by `a≠0` | distinguishes the order | none |
| §1.1(k),(l), coverage | zero group; constant nonabelian `S₃` | zero: integral carrier and commutative group; `S₃`: six geometric points | coverage accepts zero; geometric integrality excludes `S₃` | hypotheses distinguish inputs | none |
| §1.2 | zero variety, any prime including `p` | primary subgroup `{0}`, cardinal `1` | `Claim(0)`: rank `0`, leading value `1` | matches KatoTrihan class | none |
| §2.3(a) | `𝔸¹/𝔽₂`, `n=2`, `C=1`; open `𝔾_m` | `#𝔸¹(𝔽₄)=4`; complement count `4−3=1` | correct bound `4`; wrong bound `C·p=2`; complement bound `4⁰=1` | Check holds with its specified `C` | previous C03 not sustained |
| §2.3(b) | degree-two point `T²+T+1` | embeddings into `𝔽₂,𝔽₄,𝔽₈`: `0,2,0` | divisibility rule: `0,2,0` | agrees | none |
| §2.3(c),(d), incomplete_euler_product | constant `E`, degree-two place, `z=1/2` | reverse polynomial `(1+T/2)²`; inverse at `T=1/4`: `64/81` | product of two root factors `(8/9)²=64/81` | multiplicities retained | none |
| §2.4(a)–(c) | `F=(1,1−X)`; common factor `num=den=1−2X` | log series at `1/2`: `log 2`; common-factor quotient at `1/2`: `0` | exponential `2=F(1/2)` in first case; nonnegativity permits `0` in second | total division handled | none |
| §2.4(d),(e), lead_pos_of_bounded_ghost_add | `F=(1+X,1)`; negative-factor control `F=(1−2X,1)`, `G=1/F` | first ghosts alternate `±1`, lead `(0,2)`; control ghost sum `0`, lead `(0,−1)` | positive `2`; control has `G(1)=−1`, violating hypothesis | positivity hypothesis necessary | none |
| §2.5(a),(b),(d), continuation_of_germ | `e=2`, denominator `1−X²`; empty place set | contraction denominator `1−X`, evaluated at `z²`: `1−z²` | original `1−z²`; empty product and continuation both `1` | agrees; uncontracted substitution gives `1−z⁴` | none |
| §2.5(c),(d), leading_of_germ | numerator `1−X²`, `e=2`, `p=2` | lead in `1−X`: `(1,2)` | `1−2^(2(1−s))` divided by `s−1` tends to `2 log 2` | agrees with `a(log p)^r` | none |
| §2.5, excluded boundary values | `p=1`, positive order; `e=0`; finite field cardinality | `log 1=0`, proposed leading coefficient `0`; contraction degree invalid | `p>1`, `e>0`; every field here has cardinality at least `2` | nonzero and degree hypotheses exclude failures | none |
| §3.6(a)–(c) | roots `{1/2,1/2}`; elliptic fibre; zero dimension | product remainder `1/4`; elliptic remainder `1/q`; zero remainder `0` | bounds `9/4`, `9/q`, `1/q` | all inequalities hold | none |
| §3.7 | `E/𝔽₂`, `n=2`; `ℙ¹` | `a_2=−4`, correction ghost `4`; `ℙ¹`: `0` | `−2² tr((f*)²)=4`; trivial Picard correction `0`, value `1` | twist and inverse Frobenius agree | none |
| §3.8(a),(d), semi | point; `ℙ¹` with semilinear inverse Frobenius | one fixed point, trace `1`; projective line: `q+1` fixed points | traces `1`; `1+q` after composing with absolute Frobenius | agrees | none |
| §3.8(b),(c), two_main_terms | `ℙ¹×ℙ¹/𝔽₂`; a smooth pointed curve | surface error `9/2−2=5/2`; curve error `1` | surface bound `dim H²+dim H⁴=3`; curve bound `dim H²=1` | holds | none |
| §3.9(a)–(c), sign_on_torus | `E×𝕋₂`; zero abelian scheme | torus fraction value `(1+1/2)/(1+2)=1/2`; zero value `1` | positive `1/p=1/2`; lead `(0,1)` | holds with (R₀) | C02, N01 |
| §3.9, bounded correction | `E×𝕋₂`, `n=2` | combined ghosts `−a_2/2²=1` | bound `2` | sign route's boundedness holds | none |
| §4.16 | constant elliptic family; zero family | volume `2·(3/2)²=9/2`; leading value `(9/2)/9=1/2` | torus `L(1)=1/2`; zero family gives `1=1` | agrees | none |
| §4.17 | zero tuple; test predicate “arises from a family with KT” | generic zero groups and line class `0`; Néron models are the base | zero-family data match; eliminator returns exactly its family-realisation predicate | class quantifiers match source | none |
| §4.10 | constant `E`, restore both ends | `u=(3/2)²=9/4`; `a/u=(1/2)/(9/4)=2/9` | `#Ш·Reg·q^χ/(#tors·#dual-tors)=2/9` | agrees | none |
| §4.10, torsion and determinant | `ℤ⊕ℤ/2`, free pairing `2`; rank zero | free-basis determinant `2`, independent of torsion lift | scaled determinant `2 log p`; empty determinant `1` | agrees | none |
| §4.11 | `A=0`, choose any `ℓ≠p` | minimal-finiteness witness exists, primary cardinal `1` | one-primary implication gives `Claim(0)`, leading value `1` | matches assembly | none |
| §5.12(c),(h) | degree-zero Godement comparison; one-dimensional `𝔽₄`-space | `H⁰=Γ`; finite-vector-space cardinal `4` | `Sheaf.H⁰=Γ`; `q^dim=4¹=4` | agrees | none |
| §5.12(d)–(g) | `O(1)` on `ℙ¹_𝔽₄`; `L=1−2^(1−s)` | absolute degree `2`, real degree `2 log 2` | `log 4`; order `1`, leading coefficient `log 2` | degree and analytic conventions agree | none |
| §5.13 | source headline's three arguments | `LocalSetup`, `ProperHeights`, `TheoremA`: three closed terms | StatementComparison.birch takes those same three classes | locator and status match | none |
| §5.14 | assembly's sign and internal theorem | sign: five inputs, including Resolution.Available; TheoremA: two inputs | §3.9(b): five classes; §4.11: KatoTrihan and MinSha | statuses and dependencies match | none |
| §5.15 | constant `E/ℙ¹`; nonsplit `I₅` | complete leading value `2/9`; Frobenius-fixed elements in `ℤ/5`: `{0}` | BSD formula `2/9`; Tamagawa factor `1`, not three component orbits | comparison keeps the correct factor | none |
| DeligneWeightsAndPurity §4.8 | `Spec 𝔽₄/𝔽₂`; two copies of `ℙ¹/𝔽₂` | degree-zero permutation trace `0`; alternating trace `2+2/2=3` | point counts divided by `q^d`: `0`, `6/2=3` | disconnected cases hold | none |
| SchemeAndStackFoundations §2.27 | one-point space; `ℤ →(×2) ℤ`; injective target `ℚ` | a retraction requires impossible `2m=1`; extension sends `m` to `m/2` | restricted extension sends `2m` to `m`; degree-zero comparison is identity | corrected homotopy argument holds | C01 concerns numbering only |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | #8864 head | yes | bases, degrees; `A_K`, `Ш(A/K)`, (e) comparison |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 | #8015 head | yes | `Ш = Br(E₀ × ℙ¹) = 0`; continuation and regulator clauses identical |
| 1.1 | AbelianDualityAndLifting §1.1 (a1), (a2), (b) | #9810 head | yes | (a2) coverage with `ofGeometricallyIntegral` |
| 1.1 | NeronModelsAndHeights §§2.2 and 3.4 | #9780 head | yes | `c_v` Galois-fixed components; `volume = q^χ·∏ vol_v` |
| 1.1 | NeronModelsAndHeightsPartII §§2.2 and 3.3 | #9835 head | yes | local polynomial (b); height, witness, regulator |
| 1.1 | JacobianChallenge §E.2 | main | yes | projectivity |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | heads | yes | étale = fppf `H¹` for smooth `A` |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | heads | yes | étale = fppf `H¹` for smooth `A` |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | #8864 | yes | `K` infinite, `deg B ∣ deg v` |
| 2.3 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | #9835 | yes | fitted polynomial, (b)(i),(v), (d) extension of field; theorem for every good group |
| 2.3 | FunctionFieldLeadingTerms §§1.1 and 1.26 | #9842 head | yes | ghost components; `IsL` by `finsum` over morphisms |
| 2.3 | AbelianDualityAndLifting §1.1 | #9810 | yes | (a3) abelian schemes |
| 2.3 | WeilConjectures §0.2 | main | yes | orbit count; `N_m = ∏(1 − a_i^m)` |
| 2.3 | DeligneWeightsAndPurity §1.5 | main | yes | orbit count; `N_m = ∏(1 − a_i^m)` |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | main | yes | its *Uniform algebraic point counts* |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 1.3 | #9842 | yes | (b) additivity, ring maps; (a) leads, products |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | heads | yes | continuations; degrees |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | heads | yes | continuations; degrees |
| 2.5 | FunctionFieldLeadingTerms §§1.1 and 1.3 | #9842 | yes | — |
| 3.6 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | heads | yes | `P_G(1) = #G(k)/q^d`; torus, window of the line |
| 3.6 | NeronModelsAndHeights §1.1 | heads | yes | `P_G(1) = #G(k)/q^d`; torus, window of the line |
| 3.6 | AbelianDualityAndLifting §1.1 | heads | yes | `P_G(1) = #G(k)/q^d`; torus, window of the line |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | #8589 head | yes | (b) `exists_picVar`, injective, `n·`torsion in image |
| 3.7 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | #9835 | yes | (d) arithmetic polynomial = charpoly of `σ_*` |
| 3.7 | FunctionFieldLeadingTerms §§1.1 and 1.2 | #9842 | yes | `gh_n(det(1 − XA)) = −tr(A^n)` |
| 3.7 | SchemeAndStackFoundations §§2.1 and 2.11 | main | yes | pullback, Kummer; finiteness, rational realisation |
| 3.7 | EtaleCohomologyFoundations §§F.3 and F.4.5 | main | yes | pullback, Kummer; finiteness, rational realisation |
| 3.8 | DeligneWeightsAndPurity §§4.3 and 4.8 | main; this PR | yes | weight `i`; arith (the addition) |
| 3.8 | EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5 and F.10.2 | main | yes | `H^q = 0`, `q > 2 dim X`; `q`-power pullback is geometric |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b | main | yes | Lefschetz–Verdier; contracting, isolated point: stalk trace |
| 3.8 | NeronModelsAndHeightsPartII §1.6 | heads | yes | — |
| 3.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | heads | yes | — |
| 3.8 | FunctionFieldLeadingTerms §1.1 | heads | yes | — |
| 3.9 | ResolutionInPositiveCharacteristic §§8.1 and 9.4 | main | yes | (R₀)_k, Lean body identical; 9.4 (c) given (R₀)_k |
| 3.9 | FunctionFieldLeadingTerms §§1.5 and 1.26 | #9842 | yes | (b) class of the sign (§1.3 not listed: N01) |
| 3.9 | NeronModelsAndHeightsPartII §1.1 | heads | yes | — |
| 3.9 | NeronModelsAndHeights §1.1 | heads | yes | — |
| 3.9 | AbelianDualityAndLifting §1.1 | heads | yes | — |
| 4.16 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | heads | yes | windows, `Ш`; volumes |
| 4.16 | NeronModelsAndHeights §§2.2 and 3.4 | heads | yes | windows, `Ш`; volumes |
| 4.16 | NeronModelsAndHeightsPartII §§3.3 and 3.4 | heads | yes | height, regulator; families (a), generic triple (b) |
| 4.16 | FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 | heads | yes | height, regulator; families (a), generic triple (b) |
| 4.17 | FunctionFieldLeadingTerms §1.27 | heads | yes | — |
| 4.17 | NeronModelsAndHeights §§1.1 and 2.2 | heads | yes | — |
| 4.17 | AbelianDualityAndLifting §1.1 (b) | heads | yes | — |
| 4.17 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | heads | yes | — |
| 4.10 | NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3 and 3.4 | #9835 | yes | §2.2 (c) and §3.4 (b) are "Prove" targets |
| 4.10 | NeronModelsAndHeights §§2.2 and 3.4 | heads | yes | (b)(1) existence; (existence) of the dual |
| 4.10 | AbelianDualityAndLifting §2.4 | heads | yes | (b)(1) existence; (existence) of the dual |
| 4.10 | FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 | heads | yes | — |
| 4.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | heads | yes | — |
| 4.10 | SchemeAndStackFoundations §§2.5 and 2.6 | main | yes | Noetherian vanishing; finiteness for proper over Noetherian base |
| 4.11 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 | heads | yes | minimal finiteness; coverage |
| 4.11 | AbelianDualityAndLifting §1.1 (a2) | heads | yes | minimal finiteness; coverage |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7 and 10.8 | #8015 | yes | packages; `NT`, Setup, local polynomials; (1)–(9); headline |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | heads | yes | 1.2 (e); `Dual` in (d) |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | heads | yes | 1.2 (e); `Dual` in (d) |
| 5.12 | NeronModelsAndHeightsPartII §§2.2, 3.3, 3.4 and 3.5 | heads | yes | (g) local setup and §3.5 are "Prove" targets; (d) comparison |
| 5.12 | NeronModelsAndHeights §2.2 | heads | yes | (g) local setup and §3.5 are "Prove" targets; (d) comparison |
| 5.12 | AbelianDualityAndLifting §1.1 (a1), (a2), (b), (g) | #9810 | yes | (g) tangent modules |
| 5.12 | SchemeAndStackFoundations §2.27 | this PR | yes | Zariski naturality and `δ`, pullback on both sites; id collides (C01) |
| 5.12 | SchemeAndStackFoundations Layer 2 (Godement cochains on the small étale site) | #7685 head, §2.28 | yes | `etaleGodement_cohomology` isomorphism of `δ`-functors |
| 5.13 | DivisorClassesOnSurfacesOverFiniteFields §10.8 | #8015 | yes | — |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3 and 10.7 | #8015 | yes | BSD(A); KT03; (c) proved without (R) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3 and 5.2 | heads | yes | 5.2 (c) given Strong(p), JR(K); 3.8 (a) JR(K) |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | heads | yes | 5.2 (c) given Strong(p), JR(K); 3.8 (a) JR(K) |
| 5.15 | NeronModelsAndHeightsPartII §§2.2, 3.4 and 3.5 | heads | yes | — |
| 5.15 | NeronModelsAndHeights §2.2 | heads | yes | — |
| DeligneWeightsAndPurity §4.8 | EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2 and F.10.2b | main | yes | field-extension invariance; duality and equivariant trace; inverse Frobenius |
| DeligneWeightsAndPurity §4.8 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | main | yes | constant-coefficient specialization of the rational trace formula |
| SchemeAndStackFoundations §2.27 | SchemeAndStackFoundations §§2.1, 2.5 and Layer 2 Godement cochains | main; #7685 §2.28 | yes | native pullback and connecting maps; acyclic resolutions; point-system compatibility |

Downstream use: the one-primary class (§§1.2, 4.10, 5.15), six clauses: base and places → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; abelian variety and dual → AbelianDualityAndLifting §§1.1, 2.4; primary finiteness → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 and Mathlib `AddCommGroup.primaryComponent`; local polynomials and heights → NeronModelsAndHeightsPartII §§2.2, 3.3–3.5; analytic continuation and leading term → §§2.5, 4.10(e),(f); implication → §4.10 with §4.17's transfer hypothesis, or §5.15 through DivisorClassesOnSurfacesOverFiniteFields §10.7(c). The absent native local-polynomial carrier is accurately identified in the Lean docstring.

Downstream use: the torus sign (§3.9; FunctionFieldLeadingTerms §1.5(b)), five clauses: torus → NeronModelsAndHeights §1.1; abelian scheme and fitted fibres → pinned AbelianScheme and NeronModelsAndHeightsPartII §§1.1, 1.6; L-fraction → FunctionFieldLeadingTerms §1.26; lead → FunctionFieldLeadingTerms §1.3; positivity under (R₀) → §§2.4, 3.6, 3.8, 3.9 with ResolutionInPositiveCharacteristic §§8.1, 9.4(c). `sign_on_torus` carries these clauses, including the actual scheme and resolution hypothesis.

Downstream use: the statement-file comparison (§5.12; DivisorClassesOnSurfacesOverFiniteFields §10.8), nine clauses: finite Ш → §5.12(c), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2(e), SchemeAndStackFoundations §§2.27 and 2.28 at #7685; finite generation → §5.12(d); finite torsion → §1.1(j) and §5.12(d); dual existence → §5.12(e), DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2(d); height package → NeronModelsAndHeightsPartII §§3.4, 3.5 and §5.12(d); Néron model → NeronModelsAndHeights §2.2(d) and §5.12(g); unique local polynomials → NeronModelsAndHeightsPartII §2.2(g) and §5.12(f); continuation → §§2.5, 5.12(f); leading formula → §5.12(f),(h),(j), with its common packages from DivisorClassesOnSurfacesOverFiniteFields §§10.1–10.2. Neither the local-polynomial package nor this complete statement is present at the pins; no substitute theorem is inserted in Lean.

- Source sample: all 15 seeded targets examined against OAI26lib's named declarations and the readable supporting texts; KT03's two citations remain uncertified. OAI26TCD: Theorem 1.2, §13.2, §13.4, §13.5; MilneADT: III Proposition 9.6 and Corollary 9.7, pp. 297–298.
- Pinned Mathlib interfaces inspected include six at `Mathlib/AlgebraicGeometry/Sites/ElladicCohomology.lean:74`, `Mathlib/Algebra/Polynomial/Expand.lean:186`, `Mathlib/Analysis/SpecialFunctions/Complex/LogBounds.lean:280`, `Mathlib/Analysis/SpecialFunctions/Exp.lean:541`, `Mathlib/FieldTheory/Finite/GaloisField.lean:298` and `:310`; the log and category-constructor search hits are not headline duplicates.
- Pinned Tau Ceti interfaces inspected include nine at `TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean:72`, `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:37`, `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean:227`, `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73`, `TauCeti/Topology/Sheaves/Godement/Basic.lean:437`, `TauCeti/Topology/Sheaves/Cohomology/Godement/Basic.lean:48`, `TauCeti/Topology/Sheaves/Cohomology/Forget.lean:176`, `TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean:111` and `TauCeti/Algebra/Module/Torsion/TateModule.lean:137`.
- Cross-roadmap checks: 71 citation rows above; seven new supplier roadmaps read at their open heads, main suppliers read on main, and the two additions read in this pull request. No second copy, removed target, upward supplier or cycle was found.
- Automatic checks: every check passed, including the targeted build, dependency, section and supplier-gap checks. Independent reruns of the dependency and section checks also passed; their output is below. No failed check was set aside.
- Lean: direct `lake env lean` elaboration succeeded with exactly six `sorry` warnings; all 19 actual declaration types were printed with `#check @` and compared with the README, with no lost binder. Replacing each of the six proofs by `simp` in a scratch copy left all six unsolved; source and library inspection found no one-lemma or definitional proof. The extra reported name `morphism` is docstring prose, not a twentieth declaration.
- Filed text: 14 sections compared (board issue 45413); departures: none. Filed §§1–14 correspond to §§1.1, 1.2, 2.3–2.5, 3.6–3.9, 4.10–4.11 and 5.12–5.14; the filed conditional statements and T1/T2 statuses remain alongside the added general forms. TransferToTheTorus's filed family/IsL clauses are carried by FunctionFieldLeadingTerms §§1.26–1.27 and the definitions of §§4.16–4.17.
- Diff and metadata: new folder, no base items to preserve, no fingerprint transitions, `core = true`; no changes outside this folder and the two named supplier folders. The title, six-headline description and supplier list match the change, subject to C02.

```text
depcheck: 167 roadmaps, 1147 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); AbelianDualityAndLifting (#9810 at 323d26a); NeronModelsAndHeights (#9780 at 5ba7b08); NeronModelsAndHeightsPartII (#9835 at 37595dd); FunctionFieldLeadingTerms (#9842 at 8ed44a0); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 10d011f5fe4c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Earlier review: there were no blocking findings, and the head is unchanged. C01, “shares its id”, remains as the integration correction above; C02, “proved in 3.9”, remains unqualified in the explanatory references; N01, “does not cite FunctionFieldLeadingTerms §1.3”, remains an optional explicit edge. Earlier C03 is unchanged but not sustained: the sentence immediately specifies “C = 1”; then `p^n > p` for `n ≥ 2`, so its Check is true. The preceding supplier repairs also persist: top cohomology is componentwise, and extending a homotopy uses injectivity of the target, not a split Godement injection.

Beyond the filed text: the unconditional/general Euler-product, arbitrary-degree germ and finite-field two-main-term forms; explicit torus sign under (R₀); family leading-value and transfer definitions (§§4.16–4.17); the KT03 route (§5.15); native Lean statements and the added numerical Checks. These retain the filed results as separate clauses.

Overlap check: read NeronModelsAndHeightsPartII, FunctionFieldLeadingTerms, FunctionFieldLeadingTermsPartII, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, TwistedBundlesAndHermitianPencils and ResolutionInPositiveCharacteristic. Owners: fractions, ghosts, leads, IsL and families → FunctionFieldLeadingTerms; Frobenius/local polynomials and heights → NeronModelsAndHeightsPartII; torus, Néron models and volumes → NeronModelsAndHeights; bases and Ш → DivisorClassesOnSurfacesOverFiniteFieldsPartIII; (R₀) and compactification → ResolutionInPositiveCharacteristic. All are cited. FunctionFieldLeadingTerms §4.23 concerns the formal ℓ-adic series, whereas §2.3 here proves complex convergence. FunctionFieldLeadingTermsPartII and TwistedBundlesAndHermitianPencils supply neighbouring theory, with no duplicate target found here. This roadmap owns KT(f) and the transfer predicates; their later uses in FunctionFieldLeadingTermsPartIII and the planned TransferToTheTorus are not inputs. The two unresolved provenance names have board designs, not absent mathematical owners. Searches included open heads through `roadmaps grep` and `roadmaps show`; no fully qualified Lean-name collision was found.

Source independence: 30 passages compared against three readable source entries, including five additional definition, proof-route and docstring passages; no copied prose or reused table found. OAI26lib has the largest share: 22 of 27 explicitly located source-key occurrences before References, excluding general provenance mentions. Its module arrangement was compared with the layers: analytic convergence, geometric point counts, arithmetic deduction and statement comparison are grouped by their uses; §3.9 needs §§2.3–2.4, §4.10 needs §§2.3–2.5, and §5.12 needs §4.10. This dependency order is independent of a chapter-by-chapter plan. Formal-definition reuse is referred to the human reviewers.

Research link: the one-primary implication is Kato–Trihan's function-field BSD theorem (2003); MilneADT III Corollary 9.7 treats the stated Jacobian case. The comparison connects to OpenAI's Theorem 1.2 (2026), via its formal FunctionFieldBSD development. These connections are stated in the README and supported by the readable source passages; KT03 itself remains uncertified.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by” the OpenAI mathematics collection, covers the non-refereed formal targets and their research fit. The field is arithmetic geometry. No source author matches CBirkbeck. Kato–Trihan's one-primary theorem is in Inventiones Mathematicae 153 (2003), verified through [Trihan's institutional bibliography](https://redb.cc.sophia.ac.jp/cvclients/researchers/7000007568?achievement_type=published_papers&lang=en). The lowest layer uses pinned scheme, group and analytic carriers.

## Not verifiable

- KT03, Chapter I main theorem, p. 541: settled as uncertified/paywalled; its full hypotheses and proof were not independently read. The institutional bibliography verifies its venue, not its theorem text.
- Automated LeanSearch near-matches were unavailable; local object searches, inspection of the pinned declarations and the six Lean probes supplied the duplication check instead.

## Source issues

- **Misprint** in MilneADT at III, proof of Corollary 9.7, p. 298: the source says that the equivalence follows from part (b) of the theorem; it should refer to Proposition 9.6(b); affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` adapts six OAI26lib definitions, including `Leading`, `Continuation`, `lValue`, `Germ`, `IsLead` and `ghost` (openai/math, commit 25d68c0, FunctionFieldBSD and LFunctions). Check the reuse terms; the filed licence field names Apache-2.0.
