# Review of EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII (pull request #7648 at 7024a11)
**Verdict:** accepted

**Summary.** Accepted: no blocking mathematical, source, ownership or signature defect was found. There are no small corrections or format notes. The scope decision admitting this pull request is respected; final approval remains with the human reviewers.

## Verified sound

The seven headline theorems are §14.1 (relative root discriminants), §15.1 (the size of the Hermite bound), §15.2 (unconditional restricted-ramification counts), §16.2 (the index criterion), §17.2 (conditional explicit Malle bound), §17.3 (equivalence with weak Malle's upper half), and §18.3 (fundamental-discriminant cubic counts). All seven occur in `TauCetiRoadmap/EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII/Suggested.lean`. The following computations test their normalisations and hypotheses as well as the other sections and definitions. Decimal values are rounded numerical checks, not replacements for the stated proof routes.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `placeOrd`, `placeStep`, `placeAbs` | ℚ, prime 2, x = 2 and 0 | x=2: (1, log 2, 1/2); x=0: order 0, absolute value 0 | Correct zero convention and normalisation | none |
| Archimedean place conventions | ℚ, x=2 | order=step=0; absolute value=2 | No finite-place exponent at infinity | none |
| `HasSizeOver` | g=0, empty S in ℚ | Allowed constants −1,0,1; coefficient sum for 2 is 2>1 | Size excludes the larger constant | none |
| `IsRelationOfSize`, `tangentSpaceOfRelations` | g=1, empty S; x=1 and x=3 | X−1: coefficient sum 2, derivative 1, tangent {0}; x=3: no nonzero linear relation of size 1 | Tangent spaces {0} and ℚ differ | none |
| `HasRelationOfDegreeHeight` | One coordinate x=0; κ=0 or 1, H=0 | κ=0: no nonzero constant vanishes; κ=1: X vanishes, coefficient height 0 | Correct nonzero-polynomial condition | none |
| `logTangentNorm` | ℚ, one coordinate, prime 2, ξ=1 | x=2 gives 1/2; x=4 gives 1; infinity gives 1; empty coordinates give 0 | Step depends on the order's absolute value | none |
| `IsShortAt` | ℚ, x=u=2 | Quotient 1; finite norms ≤1; infinite norm 1≤exp(0), but 1>exp(−1) | Distinguishes length 0 from −1 | none |
| Total division in `IsShortAt` | x=0, arbitrary u | u/0=0; every tangent norm 0 | Agrees with the explicit convention | none |
| `HasShortFamily` | Empty τ; singleton τ with T={0} | Empty sum 0≤ℓ; singleton quotient zero is not independent | No spurious nonempty zero family | none |
| `ShortTangentStatement` | F=ℚ, empty ι, B=0 | κ≥4, Q≥2; left side of size hypothesis ≥16, right side 0 | Degenerate antecedent is false | none |
| `embeddedFields`, `embeddedDiscr` | d=0, d=1; infinite-degree intermediate field | Counts 0,1; discr ℚ=1; infinite-degree discriminant=0, excluded by finite dimensionality | Junk value cannot enter a count | none |
| `fieldsUnramifiedOutside` | A algebraically closed; d=2, m=1,2,6 | Counts 1,4,8; m=0 would impose no ramification restriction | m≥1 is essential | none |
| `embeddingIndex`, `permIndex` | Identity, transposition, 3-cycle on three points | 3−3=0; 3−2=1; 3−1=2 | Index differs from moved-point count 0,2,3 | none |
| `malleIndex`, `SatisfiesIndexCondition` | Trivial group; cyclic and non-Galois cubics | Trivial infimum 0; C₃ minimum 2; S₃ minimum 1 | Degree≥2 excludes the empty minimum | none |
| `fieldCountConstant` | n′=0; d=0,n′=1 | A(d,0)=65536; log₂A(0,1)=T₃(2^(2^1600)) | Tower parameters agree with the supplier | none |
| §14.1 over ℚ | √2, fourth root of 2, cube root of 3 | Absolute discriminants and bounds: 8=8; 2048=2048; 243=243 | Wild equality cases retained | none |
| §14.1 tame part | ℚ(ζ₇), ℚ(√5), ℚ(√6) | 7⁵=7⁵; 5=5; 24=6·2² | Floor and tame exponent have the stated values | none |
| §14.1 relative form | ℚ(ζ₈)/ℚ(i) | log rd(L)=2 log 2 ≤ 2.25 log 2; earlier bound 2.5 log 2 | Base degree denominator retained | none |
| §14.1 unramified and identity cases | Hilbert class field of ℚ(√−5); L=K | 400^(1/4)=20^(1/2); n=1 adds 0+0 | Equality in both cases | none |
| §14.2(a),(b) | ℚ(√2)/ℚ | Discriminant bounds: sharp 8; lcm 16; Serre arbitrary-extension 8 | Comparisons have correct direction | none |
| §14.2(c), lcm comparison | n=3,4 | lcm=6,12; factorial=6,24; v₂(4!)=3>2 | Equality ends at n=3 | none |
| §14.2(c), factorial cutoff | n=403,1092,1093 | log(n!)−6n=−399.510,−0.206459,0.790222 | Cutoff 1092 confirmed | none |
| §14.2(d) | n=2,m=6 | 2 log 2=1.3863 ≤12.8959; 96≤36 exp(24) | Log comparison matches multiplicative form | none |
| §14.2 Galois comparison | ℚ(ζ₇); splitting field of X³−2 | Sharp/Serre logarithmic bounds: 9.730/20.480; 23.868/19.709; latter actual 10.463 | Neither bound dominates the other | none |
| §15.1(i),(ii) | N=1 and 2 | D=1; degree intervals (−1,1],(−0.2,2]; log₂H=6.33985 between 0 and 12 at N=1 | Floor and ceiling at the endpoint agree | none |
| §15.1(iii) headline | N=1,10⁶,2^100 | 0≤6.33985≤54; 2533.812≤8535.864≤24117.444; 320000≤876544.608≤2185454 | Two-sided bounds hold | none |
| §15.1(iv), growth and numerical Check | N=1,…,20000 and stated geometric grid | H(1)=H(2)=81; least lower/upper margins 6.01985/47.66015 bits | Monotonicity and quoted margins agree | none |
| §15.1 asymptotic coefficient | N=2^100,2^400 | log₂H/L³=0.876545,0.863771; predicted limit approximately 0.856 | Cubic logarithmic growth, not polynomial H | none |
| §15.2, `discrBoundUnramifiedOutside` | d=0,1,2; m=6 | N₀=N₁=1; N₂=24; count for d=0 is 0; H(1)=81 | Natural subtraction handled | none |
| §15.2 headline | d=2,m=6; A algebraic closure, ℝ, ℚ | Counts 8,4,1; H(24) has log₂ 146.1425; final exponent approximately 2103.70 | Arbitrary characteristic-zero ambient field supported | none |
| §15.3(a) | N=1,d=0,n′=1 | log₂H=6.33985≤54≤Y(0,1) | First threshold implies the comparison | none |
| §15.3(b) | Symbolic endpoint L³=8Y | Lower log bound 0.32L³; competing log bound ≤0.125L³+2L; difference 0.195L³−2L>0 | Huge lower bound on Y ensures strictness | none |
| §15.3(c) and excluded n′=0 | N=10,D=3 | log₂H=68.5401; log₂A(3,0)=16; log₂A(3,1)>2^1849 | n′≥1 is required | none |
| §16.1(i),(ii),(v) | ℚ, non-Galois cubic, cyclic cubic | (n,group order,stabilizer order)=(1,1,1),(3,6,2),(3,3,1) | Transitivity and Galois iff regular agree | none |
| §16.1(iii),(iv), `HasGaloisGroup` | ℚ(√2,√3), θ=√2+√3 | Polynomial X⁴−10X²+1; four roots; regular V₄ has one orbit, intransitive V₄ has two | Abstract group isomorphism alone is insufficient | none |
| §16.1(vi), index comparison | S₃ acting on cubic embeddings | Orbit numbers 3,2,1 give indices 0,1,2 on both sides | Image action preserves the index | none |
| §16.2 headline and (i) | Cyclic versus non-Galois cubic | At a=2: true iff 2≤2; false iff 2≤1; cyclic order 3 versus 6 | Both directions tested | none |
| §16.2(ii) | Regular C₆,S₃,Q₈,C₉,C₃² | Minima 3,3,4,6,6; n−n/p gives the same values | Nonabelian regular actions included | none |
| §16.2(iii),(iv), quartic list | C₄,V₄,D₄,A₄,S₄ on four points | Orders 4,4,8,12,24; minimum indices 2,2,1,2,1 | Ind(2) excludes exactly D₄,S₄ | none |
| §16.2(v), quintic list | C₅,D₅,F₂₀,A₅,S₅ | Orders 5,10,20,60,120; minimum indices 4,2,2,2,1 | Prime-degree assertions agree | none |
| §17.1, five propositions at d=0,1 | ε=−1/2; a=4 | d=0: zero counts; d=1: 1≤CX^(−1/4) fails as X grows | Eq,Tor differ from Ram,Malle at degree one | none |
| §17.1, Bdd endpoint and implications | d=1,ε=−1; a=1 | 1≤1·X⁰; Malle exponent at a=1 is 1+ε | Endpoint and Malle⇒Bdd agree | none |
| §17.1, Ram(2,0), Tor(d,1,ε) | m=6,30,210,2310; quadratic fields | U counts 8,16,32,64; h₁=1; D^ε tends to 0 for ε<0 | Required uniformity in m,D is substantive | none |
| `malleCount`, §17.2 headline | S₃, discriminant −23; n′=1 | Three embedded representatives; exponent 1+1=2 | No isomorphism-class factor lost | none |
| §17.2, ε conversion | ε=0.4 | ceil(1/ε)=3; 1/3≤0.4 | Constant depends on ε through n′ | none |
| §17.2, regular-group comparisons | Orders 6,8,9,7 | Threshold n′=24,8,5,5; 1/3+1/24=3/8; 1/4+1/8=3/8 | Thresholds agree | none |
| §17.2, A₄ and quintic comparisons | n′=3,4; non-S₅ quintics | 1/3>0.27843>1/4; 1/2+1/n′=1,5/6 at n′=2,3 | Exponent and little-o comparisons distinguished | none |
| `MalleWeakUpper`, `MalleCountBound`, §17.3 | d=0,1; cubic types | d≤1: empty group list, counts 0 or 1; C₃/S₃ exponents 1/2,1 | Equivalence includes degree-one contribution | none |
| §17.3 uniform constant and counterexample | G=C₃≀C₂; ε>0 | ind=2; log x/x^ε≤1/(eε) for x≥1; sum constant is 1+Σc_G | Log factor is compatible with weak upper bound | none |
| §18.1(i) | m=1,2,3,6,30,210,2310 | Counts 1,4,2,8,16,32,64; formulas give identical values | Includes ℚ once | none |
| §18.1(ii),(iii) | D=8,3; X=10,10000 | Exact counts 2,1; bounded counts 7≤20,6087≤20000 | Signs and quadratic count 6086 agree | none |
| §18.1(iv), explicit constants | a=2; n′=1,m=6 | Only ℚ; 2^(1+2)=8≤2^(2+2)·6=96; A≥65536 | Elementary bound fits the explicit constants | none |
| §18.2 | D=23; choose ε=3/4 | One quadratic plus three cubic fields=4; δ=1/4 and exponent 1/2+δ=3/4 | Embedded multiplicity is three | none |
| §18.3 headline, natural division | h₃=1,3,9 | 3(h₃−1)/2=0,3,12 | Numerator is divisible by 2 | none |
| §18.3 logarithmic bounds | D′=−3299,h₃=9 | Count 12<1395.9541; 12≤249.5971 | Both class-number comparisons agree | none |
| §18.3 fundamental-discriminant hypothesis | D′=−108,49 | Quadratic resolvent at −108 has h₃=1 but a cubic exists; 49 is a cubic square discriminant | Dropping fundamentalness would fail | none |
| §18.3 odd Galois discriminants | Conductors 7,9,13; cyclic quintic conductor 11 | 49=7²,81=9²,169=13²,14641=121² | Regular odd-order permutations have sign +1 | none |
| §18.3 even-degree distinction | ℚ(√2),ℚ(ζ₅),ℚ(√2,√3) | Discriminants 8,125,2304=48²; translation signs −1,−1,+1 | Cyclic versus noncyclic Sylow 2 distinction agrees | none |
| §18.4 | d=2,5,6,7; n′=1,2 | Linear exponent 1 for d≤5; Schmidt exponents 2,2.25 at 6,7; conditional exponents 2,1.5 | Boundary ties correctly separated | none |
| §18.4 other exponent comparisons | n=6; two-generator parameter 4 | 1.564(log 6)²=5.021; two-generator exponent 16/3; both >1.5 | General estimates do not supply linear growth | none |
| §18.5 | a=1,2,3 in degrees≤3 | Exponents 1,1/2,1/3; a≥3 counts only ℚ, 1≤X^(1/a) | One maximum constant covers all a | none |
| §18.5 quartic limitation | A₄ | Minimum index 2; available exponent 0.77843+δ>0.5 | Does not assert Malle(4,0) | none |
| §18.6(i),(ii) | ℚ; ℚ(√−23), l=3 | 1≤4; h₃=h=3≤16·23=368; Bordellès upper bound approximately 30.07 | Torsion and whole class group distinguished | none |
| §18.6 exponent comparisons | n=3,4; n′=2,3,4 | Two-torsion exponents 1/3,3/8; cubic 0.27843; reciprocal thresholds 1/3 and 1/4 | Stated parameter cutoffs agree | none |
| §18.6 split-prime comparison | l=1,N=2; l(N−1)=2 | θ<1/4 gives 1/2−θ>1/4; θ<1/8 gives 1/2−θ>3/8>1/3 | n′=4 and indicated n′=3 comparisons hold | none |
| §18.6 genus and l=1 examples | D=−15,−84,−420,−5460 | Prime counts 2,3,4,5; h₂=2,4,8,16; h₁=1 | Torsion conventions agree | none |
| Worked generator example | K=ℚ(√2), α=3+2√2; θ=√2 | h(α)=0.881374≤1.519860; conjugate α′=0.171573<e^(−1); sum of squares for θ=4 | Real-place hypothesis retained | none |

- Sources: all 15 seeded sections and §15.3 examined; Serre §1.2 Proposition 2 and corollary, §1.3 Propositions 4–5 and equation (5), §1.4 Proposition 6; Klüners §1 Definitions 1.1–1.2, Conjecture 1.3 and §2; LSABC26's ten counting propositions, discriminant bounds and short-tangent statement read at the named declarations.
- Headlines: 7 of 7 stated on native carriers; 32 elaborated declaration types compared with the README, with no lost binder or changed generality; all 11 repeated short-tangent definitions agree with the base roadmap's bodies.
- Padding probes: all 7 admitted theorems resisted `simp`, `rfl` and `infer_instance` on a separate copy; pinned-library searches supplied no single-lemma proof of a headline.
- Pinned-library anchors opened include 6 central interfaces: Mathlib `NumberTheory/NumberField/Discriminant/Basic.lean:335`; Tau Ceti `NumberTheory/EffectiveBounds/HermiteCount/Basic.lean:200`, `NumberTheory/NumberField/Discriminant/Tower.lean:41`, `FieldTheory/Normal/Embeddings.lean:112`, `FieldTheory/IsAlgClosed/Automorphism.lean:133`, and `NumberTheory/EffectiveBounds/ClassNumber/Basic.lean:80`.
- Automatic checks: all supplied checks passed, including the targeted build, dependency, section and supplier-gap checks; independent dependency and section runs also passed. Direct Lean elaboration succeeded with exactly 7 `sorry` warnings and no other warning or error.
- Change audit: 3 new files, no old units removed or renumbered, no fingerprint classifications required, no changes outside the folder; `core = true` is present. The title, description and generated summary agree with the head.
- Earlier review: the preceding round stopped at scope and supplied no mathematical findings to carry forward; this round reviewed the entire folder.

Dependency output:

```text
depcheck: 62 roadmaps, 224 edges, 0 problem(s)
```

Section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (#7644 at eff3f27)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier citations below were read in `TauCetiRoadmap/<roadmap>/README.md` on main, except EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII, read at #7644, head eff3f27. Each row resolves one external prerequisite of a changed section; further comparison-only citations follow them.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, line 72 | yes | Restricted ramification, finiteness and constants A,B |
| 15.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, line 72 | yes | Restricted ramification, finiteness and constants A,B |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, line 72 | yes | Restricted ramification, finiteness and constants A,B |
| 15.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes, line 375 | yes | The short-tangent proposition 𝒮 |
| 16.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, line 46 | yes | Index on embeddings and its degree bounds |
| 16.1 | ArithmeticStatisticsPartI §0.7 | yes, line 1083 | yes | Embedded fields and multiplicity n/#Aut |
| 16.1 | ArithmeticStatisticsPartIV §3.1 | yes, line 39 | yes | Torsion counts and permutation Galois type |
| 16.1 | ArithmeticStatisticsPartV §3.9 | yes, line 1025 | yes | Malle index, embedded counts and weak upper clause |
| 16.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, line 46 | yes | Index on embeddings and its degree bounds |
| 16.2 | ArithmeticStatisticsPartV §3.9 | yes, line 1025 | yes | Malle index, embedded counts and weak upper clause |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, line 46 | yes | Index on embeddings and its degree bounds |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, line 72 | yes | Restricted ramification, finiteness and constants A,B |
| 17.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes, line 375 | yes | The short-tangent proposition 𝒮 |
| 17.1 | ArithmeticStatisticsPartI §0.7 | yes, line 1083 | yes | Embedded fields and multiplicity n/#Aut |
| 17.1 | ArithmeticStatisticsPartIV §3.1 | yes, line 39 | yes | Torsion counts and permutation Galois type |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, line 46 | yes | Index on embeddings and its degree bounds |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, line 72 | yes | Restricted ramification, finiteness and constants A,B |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §3.1 | yes, line 375 | yes | The short-tangent proposition 𝒮 |
| 17.2 | ArithmeticStatisticsPartV §3.9 | yes, line 1025 | yes | Malle index, embedded counts and weak upper clause |
| 17.2 | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §13.4 | yes, line 698 | yes | Conditional uniform index-restricted count |
| 17.3 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, line 46 | yes | Index on embeddings and its degree bounds |
| 17.3 | ArithmeticStatisticsPartI §0.7 | yes, line 1083 | yes | Embedded fields and multiplicity n/#Aut |
| 17.3 | ArithmeticStatisticsPartV §3.9 | yes, line 1025 | yes | Malle index, embedded counts and weak upper clause |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, line 46 | yes | Index on embeddings and its degree bounds |
| 18.1 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, line 72 | yes | Restricted ramification, finiteness and constants A,B |
| 18.1 | ArithmeticStatisticsPartV §3.3 | yes, line 224 | yes | Quadratic discriminants and cubic resolvent correspondence |
| 18.2 | AnalyticNumberTheoryPartII §5.7 | yes, line 794 | yes | Fixed-discriminant degree≤3 estimate |
| 18.2 | ArithmeticStatisticsPartI §0.7 | yes, line 1083 | yes | Embedded fields and multiplicity n/#Aut |
| 18.3 | ArithmeticStatisticsPartV §3.3 | yes, line 224 | yes | Quadratic discriminants and cubic resolvent correspondence |
| 18.3 | ArithmeticStatisticsPartI §0.7 | yes, line 1083 | yes | Embedded fields and multiplicity n/#Aut |
| 18.3 | ArithmeticStatisticsPartIV §3.1 | yes, line 39 | yes | Torsion counts and permutation Galois type |
| 18.3 | ExplicitNumberFields §5.3 | yes, line 2108 | yes | Bordellès class-number bound |
| 18.3 | ImaginaryQuadraticClassNumber §2.3 | yes, line 493 | yes | Imaginary quadratic class-number bound, with exceptions |
| 18.4 | ArithmeticStatisticsPartV §3.28 | yes, line 1762 | yes | Schmidt and other general-degree field counts |
| 18.4 | ArithmeticStatisticsPartV §3.35 | yes, line 2583 | yes | Linear counts in degrees two through five |
| 18.4 | ArithmeticStatisticsPartI §0.7 | yes, line 1083 | yes | Embedded fields and multiplicity n/#Aut |
| 18.5 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.1 | yes, line 46 | yes | Index on embeddings and its degree bounds |
| 18.5 | ArithmeticStatisticsPartV §3.29 | yes, line 1839 | yes | Cyclic-prime counts and Galois/quartic comparisons |
| 18.5 | ArithmeticStatisticsPartI §0.7 | yes, line 1083 | yes | Embedded fields and multiplicity n/#Aut |
| 18.6 | ArithmeticStatisticsPartIV §3.1 | yes, line 39 | yes | Torsion counts and permutation Galois type |
| 18.6 | ExplicitNumberFields §5.3 | yes, line 2108 | yes | Bordellès class-number bound |
| 18.6 | EffectiveCountsOfNumberFieldsAndClassGroupTorsion §1.2 | yes, line 72 | yes | Restricted ramification, finiteness and constants A,B |
| 14.1–14.2 comparison | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 | yes, line 435 | yes | Broader root-discriminant bound, not the new floored bound |
| 14.2 Check | ExplicitNumberFields §0.7 | yes, line 730 | yes | Serre's bound for Galois extensions |
| 17.1 implications | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§12.2–12.3 | yes, lines 599, 618 | yes | Ramification counts imply index counts and torsion bounds |
| 15.3,17.1,18 comparisons | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§13.1–13.6 | yes, lines 658–728 | yes | Explicit and arbitrary-exponent conditional forms |
| 17.2 Check | ArithmeticStatisticsPartV §3.26 | yes, line 1435 | yes | Thin two-group bound |
| 18.4 Check | EffectiveBoundsPartII §5.6 | yes, line 659 | yes | Eventual degree range retained in the supplier |
| 18.6 Checks | ArithmeticStatisticsPartV, Arithmetic lattice and torsion inputs | yes, line 1191 | yes | Split-prime, genus, two-torsion and cubic estimates |
| Worked examples | EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §§8.3 and 9.1 | yes, lines 354, 398 | yes | Relative minima and their use; real-place restriction retained |
| Worked examples | ArithmeticStatisticsPartV §3.28 | yes, line 1762 | yes | Small trace-zero element |
| Worked examples | NumberFieldEnumeration §1.3 | yes, line 246 | yes | Hunter's element and trace-form bound |
| Worked examples | EffectiveBoundsPartII §0.3 | yes, line 92 | yes | Independent integers of bounded house |
| Ownership | ArithmeticGaloisDuality §R02.3.1 | yes, line 1411 | yes | Qualitative restricted-ramification objects and finiteness |
| Ownership | FaltingsFinitenessAndIsogenyTheorems §R28.1.4 | yes, line 290 | yes | Qualitative bounded-degree finiteness |

The three downstream statements are taken from the README's “Downstream consumers”, lines 535–541. Their clauses can be expressed using the actual declarations in the elaborated file:

Downstream use: sharp restricted-ramification discriminant bound, 6 clauses: number fields and extension → Mathlib `NumberField`, `Algebra`; finite prime set → `Finset (HeightOneSpectrum (𝓞 K))`; unramifiedness outside it → `Algebra.IsUnramifiedIn`; relative degree and base degree → `Module.finrank`; normalised root discriminant → `NumberField.rootDiscr`; tame and floored wild contributions → §14.1 and its headline signature. The explicit `NumberField` binders ensure both degrees are positive.

Downstream use: explicit Malle upper bound conditional on 𝒮, 7 clauses: 𝒮 → base §3.1 and `ShortTangentStatement`; algebraically closed characteristic-zero ambient field → explicit `IsAlgClosed` and `CharZero` binders; transitive nontrivial permutation group → §16.1 and `MulAction.IsPretransitive`, `G ≠ ⊥`; group-index exponent → §16.2 and `malleIndex`; embedded count → ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartV §3.9 and `malleCount`; uniform explicit constant → base §1.2 and PartII §13.4; n′≥1 and x≥1 → §17.2's explicit binders. Nontriviality excludes degrees zero and one and the zero-index reciprocal.

Downstream use: unconditional restricted-ramification field count, 6 clauses: arbitrary characteristic-zero ambient field → §15.2's `Field` and `CharZero` binders; finite-degree subfields → `embeddedFields`; degree bound and m≥1 → explicit d,m,hm binders; restricted ramification → base §1.2 and `fieldsUnramifiedOutside`; discriminant bound → §14.1 and `discrBoundUnramifiedOutside`; finiteness and both numerical upper bounds → §15.1, §15.2 and Tau Ceti `NumberField.ncard_setOf_finiteDimensional_abs_discr_le_le`. The theorem states finiteness before using `Set.ncard`.

Overlap check: read EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII (#7644), PolynomialGaloisGroupsPartIII (#5447), EffectiveCountsOfNumberFieldsAndClassGroupTorsion, ArithmeticStatisticsPartV and NumberFieldEnumeration. The base owns U, Ind, A and 𝒮; PartII owns the conditional counting implications and broader discriminant bound; ArithmeticStatisticsPartV owns Malle's invariants and the counting estimates used in comparisons; NumberFieldEnumeration owns Hunter's bound. PolynomialGaloisGroupsPartIII's radical/Kummer constructions do not duplicate the arbitrary-ambient-field comparison here. EffectiveBounds owns H itself; this roadmap owns its size estimates. No duplicate target or conflicting open revision was found.

Source independence: 22 passages compared with 3 external sources: the 17 citation-bearing layer paragraphs and five signature docstrings (§§14.1,16.1,16.2,17.2,17.3). No copied prose found. Largest share: LSABC26, 15 of 23 source-citation sites in the layers. Its repository overview and the cited files' organisation were compared: the roadmap does not follow their arrangement. The dependencies force 14.1→15.2 and 16.1→16.2→17.2–17.3; its comparisons and unconditional cases have their own organisation.

Research link: Serre (1981), §§1.2–1.4, supplies the discriminant/different estimates; Klüners (2005), §§1–2, supplies the permutation-index formulation and the distinction between strong Malle asymptotics and the weak upper bound. These connect the targets to restricted ramification and arithmetic statistics. The Hermite estimates concern the pinned library's actual counting function.

Scope: in scope by a maintainers' decision — The specific decision admitting this pull request covers its unrefereed LSABC26 comparisons and Hermite estimates. The subject is number theory, directly above pinned discriminant and Hermite APIs. Serre's IHÉS 54 (1981) venue is verified from the article; Klüners' C. R. Mathématique 340 (2005) venue from the publisher. Sernau and the credited Alpöge collaborators do not match CBirkbeck.

Venue evidence: [Serre's published article](https://www.numdam.org/item/PMIHES_1981__54__123_0/), [Klüners' publication record](https://www.numdam.org/item/CRMATH_2005__340_6_411_0/). LSABC26 is identified as a repository at a fixed commit, not a refereed publication; the roadmap says this explicitly.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
