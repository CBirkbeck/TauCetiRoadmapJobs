# Review of RightEquivalenceOfFormalPowerSeries (pull request #4675 at ed2ea8b)
**Verdict:** accepted

**Summary.** Accepted: no blocking defect remains in the stated mathematics, the Lean signatures, or the supplier contracts. The previous finding and all four corrections are repaired; this review adds no small correction or format note. The source errata below do not invalidate the roadmap's statements or its supplied proof routes. No additional decision is required beyond a human's final approval.

## Verified sound

Previous review, checked against `TauCetiRoadmap/RightEquivalenceOfFormalPowerSeries/README.md` and `Suggested.lean` at this head:

| Earlier remark | Passage at this head | Result |
|---|---|---|
| R01: duplicated coefficient criterion | README lines 49–52 cites `mem_maximalIdeal_pow_iff_le_order` and `le_order_iff`; lines 703–706 say “these are cited and not restated.” | Repaired: no target 0.1 or sorried coefficient criterion remains; its uses name the pinned results. |
| C01: root construction should use Hensel | §1.4, lines 197–215: “Hensel's lemma for `Xᵐ − w`” with completeness, the residue map and the unit hypotheses. | Repaired: the multivariate statement follows from the named Henselian theorem. |
| C02: arbitrary-field determinacy citation | §2.1, lines 332–334: “[BGM] assume `K` algebraically closed throughout, and the route does not use it.” | Repaired: also cites Greuel Theorem 1.10(1) and Remark 0.1(1). |
| C03: fields of examples | Layer 3, line 553: “Over `ℝ`”; Layer 4, line 681: “Throughout this paragraph `char K = 0`.” | Repaired: the examples now carry the required characteristics. |
| C04: outdated description | Description: “Seventeen targets in five layers (eighteen theorems”; “the roadmap FormalLagrangeInversion, on main”. | Repaired: the description also credits the identity-linear-part inverse, now present at README lines 709–712. |

The computations below use characteristic zero unless a field is named. Polynomial identities were expanded over the integers; quotient calculations used exact rational arithmetic, with truncation dimensions at degrees 5, 6 and 7 cross-checked against the displayed ideals. Each negative control violates a stated hypothesis rather than a conclusion.

| Statement | Instances tried | Left side / input computed | Right side / output computed | Result; change |
|---|---|---|---|---|
| Conventions: maximal-ideal powers and order | `xy`, `x+y²`, zero; zero variables | Orders `2,1,∞`; zero-variable maximal ideal `0` | Membership in `𝔪²`: yes, no, yes; positive powers `0` | Agree; none |
| `IsRightEquiv` and direction | `x²`, `4x²`; `0`, `x` | Substitution `x↦2x` sends `x²` to `4x²`; every automorphism sends `0` to `0` | First pair equivalent; second pair not equivalent | Agree; none |
| `jacobianIdeal` | `x²+y³`; `x³` over `𝔽₃` | Derivatives `(2x,3y²)`; derivative `0` | Ideals `(x,y²)`; `0` | Agree; none |
| `milnorNumber` | `x²+y²`, `x³+y³`, `x²y`; zero variables | Quotient bases `{1}`, `{1,x,y,xy}`; independent powers of `y`; quotient `K` | `1,4,∞,1` | Agree; none |
| `IsDetermined` | `x²`; compare `x²` and `x³` | Same 1-jet, different orders `2,3` | `x²` is 2-determined, not 1-determined | Correct jet offset; none |
| `hessian` | `x²+xy+y³`; `x²` over `𝔽₂` | Second derivatives `[[2,1],[1,0]]`; `0` | Determinants `−1`; `0` | Correct factors; none |
| `corank` | Previous two examples; zero variables | `(n,rank)=(2,2),(1,0),(0,0)` | Coranks `0,1,0` | No subtraction underflow; none |
| `IsFreeOf` | `S={x}`; `y³`, `xy`, `x²` over `𝔽₂` | Supported exponents at `x`: `0,1,2` | True, false, false, even though `∂x(x²)=0` | Distinguishes derivative-only definition; none |
| `cubicForm` | `(a,b,c,d)=(1,2,3,4)` | `x³+2x²y+3xy²+4y³` | Coefficients `1,2,3,4` | No binomial rescaling; none |
| `cubicPart` | Previous cubic plus `x²+y⁴`; zero | Cubic coefficients `1,2,3,4`; all zero | Cubics `(1,2,3,4)` and `0` | Lower/higher terms omitted; none |
| `jacobianAtZero` | `(2x+y,3x+4y)`; no variables | Coefficient matrix `[[2,1],[3,4]]`; empty matrix | Determinants `5,1` | Row convention fixed; none |
| §0.2, D1 | Universal coefficients; elliptic cubic, `L=2I` | Discriminant after substitution `442368` | `4⁶·108=442368`; universal difference `0` | Identity holds; none |
| §0.2, D2 | Universal coefficients; `x³+y³` | Four-by-four determinant `81`; six five-by-five minors | `−3Δ=81`; minors `Δ(−3c,6b,−9a,−9d,6c,−3b)` | All seven polynomial differences `0`; none |
| §1.1: substitutions | `x↦x+x²`; zero variables | Image of `x²`: `x²+2x³+x⁴`; constants fixed | Substitution gives same series; only identity on `K` | Holds; none |
| §1.2: inverse criterion | `x+x²`; `x²`; zero variables | Linear coefficients `1,0`; empty determinant `1` | Inverse starts `x−x²+2x³−5x⁴`; no inverse for `x²`; identity | Both directions consistent; none |
| §1.3: Jacobian and Milnor invariance | Scale `x↦2x` in `x³+y³` | Image ideal `(x²,y²)`; transformed derivatives `(24x²,3y²)` | Same ideal; quotient dimensions `4=4` | Chain-rule transpose correct; none |
| §1.4: roots of units | `w=1+u`, `u=x+y`; `𝔽₂`, `1+x`; `m=0` | `(1+u/2−u²/8+u³/16)²=1+u mod 𝔪⁴` | Root constant `1`; characteristic-2 squares lack `x`; `m=0` excluded | Hypotheses discriminate; none |
| §1.5: colength bound | `I=(x³)`, `d=3`; `I=⊤`, `d=0` | Lengths `3,0`; powers `𝔪³=(x³)`, `𝔪⁰=⊤` | Both contained in `I`; `𝔪²⊄(x³)` | Bound and endpoint hold; none |
| §1.6: fewer variables | Embed `y` into `{x,y}`; empty source | `killCompl(y³)=y³`; `killCompl(xy)=0` | Renaming recovers `y³`, not `xy`; empty-source image consists of constants | Both directions hold; none |
| §1.6: extending automorphisms | `ψ(y)=y+y²` | Extended images `(x,y+y²)`; determinant `1` | `φ(y³)=(y+y²)³=rename(ψ(y³))` | Fixes complement; none |
| §1.7: split Milnor number | `x²+y³`; all variables split; `𝔽₂`, `x²` | Quotient dimensions `2,1,∞` | Residual dimensions `2,1,1`; last case excluded | Characteristic restriction necessary; none |
| §2.1: determinacy bound | `x²`, `x⁴`, `x³+y³` | `(k,o)=(1,2),(3,4),(2,3)` | `2k+2−o=2,4,3`; all required ideal containments hold | Holds; none |
| §2.1: iteration and natural subtraction | `o≤k+1`; `M=k+2−o`; step `p≥1` | Error degree bound `o+2(M+p−1)` | `N+2p≥N+p+1`; `M≥1`, `N≥k+1` | No truncated-subtraction defect; none |
| §2.1: finite-Milnor corollary | `x⁴`; `x²y`; zero variables | `μ=3,o=4`; `μ=∞`; no nonzero member of `𝔪²` | Determinacy bound `4`; other two hypotheses fail | Holds; none |
| §3.1: one variable | `x²+x³`; same series over `𝔽₂` | `x²(1+x)`; substitution `x√(1+x)` | Square equals `x²+x³`; over `𝔽₂` odd term obstructs a square | Nonzero exponent in field required; none |
| §3.2: splitting existence | `x²+xy³`; `x²+xy+y³`; `f=0` | `(x+y³/2)²−y⁶/4`; Hessian ranks `1,2,0` | Residual `−y⁶/4`; zero residual in rank 2; `S=∅,g=0` | Rank and residual order agree; none |
| §3.3: residual uniqueness | `x²+y⁴`, `x²+16y⁴`; `S=∅`; all variables split | `y↦2y` gives `16y⁴`; no quadratic variables; no residual variables | Automorphism fixes `x`; ordinary equivalence; both residuals zero | All cases agree; none |
| §3.4: cubic determinacy | `x³+y³` over `𝔽₂`; `x²y+xy²` over `𝔽₃` | First: `Δ=1`, `J=(x²,y²)`; second: `Δ=1`, `J⊆(x−y)` | First: quartic span rank `5`; second: `x⁴∉𝔪J` | Holds in char 2; excluded char 3 fails; none |
| §3.5: real umbilics | `x³−3xy²`, `x³+y³`, `x³+3xy²` | Discriminants `108,−27,−108` | Positive: elliptic; negative: hyperbolic; `det(L)⁶>0` preserves sign | Models and signs agree; none |
| §4.1: complete unfoldings | `f=x`, `G=x+xt`; no state variables; `G=f` | `Φ(x)=x/(1+t)`; `α=G−f`; identity | `Φ(G)=x`; `α(0)=0`; zero base change | Generality and normalisations agree; none |
| §4.1: spanning directions | `f=x⁴`; two cubic umbilics | Bases for `𝔪/J`: `{x,x²}`, `{x,y,xy}`, `{x,y,x²}` | Dimensions `2,3,3`; constant direction supplied separately by `α` | No missing constant parameter; none |
| §4.2: corank at most one | `x²+xy³`; one-variable `x³`; zero variables; one-variable zero | Milnor numbers `5,2,1,∞` | Exponents `6,3`; empty quadratic sum with `μ=1`; last case excluded | Both alternatives hold; none |
| §4.3: small Milnor number | `x³+y³+z²`; `x²y+y⁴`; `x³+y³+z³` | Exact quotient dimensions `4,5,8`; coranks `2,2,3` | Only first satisfies `corank≥2, μ≤4`; cubic discriminant `−27` | Conclusion and exclusions agree; none |
| §4.3: dimension bounds | Residual variables `t=2,3`; degenerate binary cubic | `1+t(t+1)/2=4,7`; cubic-jet quotient dimension at least `10−5` | `μ≤4` forces `t=2`; `Δ=0` forces `μ≥5` | Bounds sufficient; none |
| §4.3: real classification | Add `z²` to either real cubic model | Milnor numbers `4,4`; residual discriminants `108,−27` | Quadratic variable fixed; elliptic/hyperbolic alternatives respectively | Matches Lean conjunctions; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FormalLagrangeInversion §3.1 | Yes, on main, README line 271; Suggested.lean lines 291–307 | Yes: Jacobian at zero, identity matrix and composition rule | Exact definition copied under a different namespace; field specialisation covers the use. |
| 1.2 | FormalLagrangeInversion §3.2 | Yes, on main, README line 290; Suggested.lean line 310 | Yes: unique two-sided substitution inverse iff the linear matrix is a unit | Finite variables, commutative coefficient ring; used over a field. |

Source-error witnesses (these concern the sources, not the roadmap):

| Source passage | Instance | Source-side value | Correct value | Consequence |
|---|---|---|---|---|
| BGM, p. 5, Taylor-coefficient order | `f=x²+y³`, coefficient of the `y` increment | Claimed minimum `1` | `h=3y²`, order `2` | Use an inequality. |
| BGM, p. 6, error sign | `f=x²`, correction `b=x²`, `g=x²+2x³` | Remainder `h=x⁴` | `g−f(x+b)=−x⁴` | Ideal-membership argument unchanged. |
| BGM, Remark 2.3(b) | `g=f+x⁵` | Claimed same 5-jet | Difference has order `5`, not at least `6` | Does not establish failure of 5-determinacy. |
| Greuel, Theorem 1.10 proof | `f=x³`, `g=x³+x⁴`, `k=2`, `e₀=3` | Required `φ=x mod x⁴` | `f(φ)−g=−x⁴ mod x⁵` | No such fourth-order extension; correction must begin with `x²/3`. |
| Greuel, Remark 2.3 | `Φ(x,t)=(x+t,t)` | Claimed identity Jacobian | `[[1,1],[0,1]]`, determinant `1` | Automorphism conclusion survives. |
| Greuel, Proposition 2.7 proof | One split variable, `l=x`, nonlinear part `0` | Claimed derivative determinants equal | `F=2x`: determinants `2` and `1` | Invertibility survives when characteristic differs from 2. |

The seeded sample's external locators and the independently derived passages were checked as follows:

| Target | Text or derivation examined | Outcome |
|---|---|---|
| 0.2 | Integer-polynomial expansion of D1 and D2 | Eight zero residuals; no external theorem claimed. |
| 1.1, 1.2 | Greuel footnote 7, p. 25; main FormalLagrangeInversion §§3.1–3.2 | Automorphisms and invertible linear substitution; local proof supplies the continuity argument. |
| 1.3 | Greuel Definition 1.2 and following paragraph, p. 6 | Invariance stated there; README proves it through the formal chain rule. |
| 1.4 | TauCeti Henselian/Basic.lean, root theorem; LocalOrder.lean, completeness | Residue equality and both unit hypotheses supplied. |
| 1.6 | Mathlib Rename.lean, coefficient and kill-complement formulas; README coefficient proof | Image characterisation and extension use the native rename operation. |
| 1.7 | README quotient-by-split-variables proof; native derivatives and renaming | Kernel and Jacobian quotient agree, including empty complements. |
| 2.1 | BGM Theorem 2.1(a), p. 4, proof pp. 4–6, Lemma 2.2, pp. 6–7; Greuel Theorem 1.10(1), p. 11 | Bound and iteration agree; arbitrary-field extension uses no algebraic closedness. |
| 3.1 | TauCeti PowerSeries/Hensel.lean, root theorem; README substitution construction | Nonzero leading coefficient and exponent-in-field hypotheses suffice. |
| 3.2 | Greuel Theorem 2.6(1), pp. 22, 26; README two-step proof | Statement agrees; orthogonalisation, implicit substitution and unit square root give the formal proof. |
| 3.3 | Greuel Proposition 2.7(1), pp. 22–24, proof pp. 23–24 | Residual equivalence agrees; extension fixing the split coordinates is supplied by §1.6. |
| 3.4 | D2, §2.1; BGM Theorem 2.5(a), p. 8, for the negative control | Quartic generation proves 3-determinacy for characteristic different from 3. |
| 3.5 | D1; Mathlib cubic root discriminant and real quadratic-form classification; README factorisation proof | Handles both three-real-line and real-line/definite-quadratic cases. |
| 4.2 | §§1.3, 1.6–1.7, 3.1–3.2; one-variable derivative computation | Residual order equals `μ+1` in characteristic zero. |
| 4.3 | D2; §§1.3, 1.6–1.7, 3.2, 3.4–3.5; graded dimension computation | Forces exactly two residual variables, nonzero discriminant and `μ=4`. |

- Sources: 14 distinct external locators named in the README checked in BGM v3 and Greuel v2, plus Greuel Definition 2.2/Remark 2.3 and BGM Remark 2.3; §4.1 checked against Greuel Theorem 2.4, pp. 20–21, including its formal adaptation.
- Pins: inspected substitution, renaming, derivatives, Nakayama and quadratic-form interfaces; key declarations include Mathlib/RingTheory/Nakayama.lean:120, Mathlib/LinearAlgebra/QuadraticForm/Basic.lean:1332, TauCeti/RingTheory/MvPowerSeries/Ideal/LocalOrder.lean:59,86,94,101, TauCeti/RingTheory/Henselian/Basic.lean:109,116 and TauCeti/RingTheory/MvPowerSeries/ImplicitFunction.lean:94,133.
- Suppliers: both prerequisite sections and the §3.3 boundary citation resolve on main; the overlapping revision #6810 preserves these interfaces; no upward edge, cycle or supplier gap was found.
- Automatic checks: all passed at this head, including the targeted build, dependency check, section check and supplier-gap check; no failed check was set aside.
- Elaboration: `Suggested.lean` succeeds with exactly 18 `sorry` warnings; separately elaborated fully qualified `#check @name` for all 28 declarations, with no lost binder or changed generality.
- Padding probe: all 18 admissions remain after individual `rfl`, `simp`, `infer_instance` and `assumption` attempts; the pinned near-matches are different objects or proper special cases, not one-lemma proofs of these statements.
- Change audit: new folder, 17 targets, 18 theorems and 10 definitions; no change outside it, no changed pre-existing fingerprint, `core = true`; title and description match the head.
- Filed text: none found.

Dependency check output: `depcheck: 164 roadmaps, 1089 edges, 0 problem(s)`.

Section check output: `sections: 0 finding(s) against 9c0ef690386a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Headline coverage: §2.1 determinacy; §§3.2–3.3 splitting and residual uniqueness; §4.1 complete unfoldings; §§4.2–4.3 normal forms, including the real refinement. All are stated on native carriers in `Suggested.lean`; none is replaced by an abstract predicate or a weaker stand-in.

Downstream use: finite determinacy from the Summary, 4 clauses: finite-variable formal ring and maximal ideal → Mathlib and Conventions; finite order → `MvPowerSeries.order` and §2.1's `ho`; ideal inclusion → `jacobianIdeal` and §2.1's `hk`; exact jet bound and right equivalence → `IsDetermined`, `IsRightEquiv`, §2.1. The complete signature was elaborated on the probe copy.

Downstream use: splitting and low-Milnor normal forms from the Summary, 6 clauses: characteristic hypotheses → §§3.2–3.3 and §§4.2–4.3 binders; Hessian rank → `hessian`, `corank`; residual independence → `IsFreeOf` and §1.6; unique residual equivalence → §3.3; Milnor-number transport and monomial exponent → §§1.3, 1.7, 3.1; nondegenerate cubic and real sign alternatives → §§0.2, 3.4–3.5, 4.3. All signatures elaborate, including empty variable sets.

Downstream use: complete unfoldings from the Summary, 5 clauses: unfolding and special fibre → substitution at parameters zero in §4.1's `hG`; spanning → `hspan` with the actual Jacobian ideal; parameter-preserving automorphism reducing to identity → first two conclusions; pointed base change and additive constant → the zero constant-coefficient conclusions; inducing equality → `Φ G` and the two renaming maps. No clause needs an unprovided carrier or comparison.

Overlap check: read FormalLagrangeInversion, FormalLaurentPuiseux, HadamardProductsAndDFiniteSeries and BellPolynomialsAndRiordanArrays on main and at #6810, covering all three closest-roadmap lists. FormalLagrangeInversion owns the linear Jacobian and compositional inverse theorem, explicitly cited; FormalLaurentPuiseux owns the univariate coordinate theory, consumed through pinned Tau Ceti. The other two share only underlying series operations. Additional object searches distinguish AlgebraicTopologyPartII's global polynomial Milnor algebra and RepresentationTheoryOfGroupsAndAlgebrasDictionary's noncommutative potentials. The latter's §5.11, README line 1352 at #8817, explicitly assigns the commutative Hessian notion to this roadmap and supplies a local elementary definition; it does not own a competing commutative splitting or determinacy theorem. No second copy or conflicting target was found.

Source independence: 20 passages compared with 2 mathematical sources, including the definition of determinacy, the routes of §§1.4, 2.1, 3.3 and 4.1, and the unfolding docstring. No copied expression found beyond standard mathematical formulas. Greuel has 10 of the 14 distinct README locators. Its contents are independent of this plan: §1 interleaves invariants and determinacy, §2 places unfoldings before splitting, and §§3–4 concern larger classifications. Here §§1.2, 2.1, 3.4 and 4.3 force the order inverse theorem → determinacy → cubic reduction → classification. PaperLib's seven credited files and Apache-2.0 licence were inspected at `91adefe`; the roadmap does not reproduce their theorem signatures verbatim.

Research link: Boubakri–Greuel–Markwig (2012) prove finite determinacy for hypersurface singularities; Greuel (2026), §§2 and 4, connects splitting and complete unfoldings to classification of right-simple singularities. Greuel–Pfister (2026) supplies the arbitrary-field splitting theory. These connections are explicit in the sources read, not inferred from the roadmap's title.

Scope: mainstream mathematics — singularity theory: Boubakri–Greuel–Markwig, Revista Matemática Complutense 25 (2012); Greuel–Pfister, Journal of Algebra 689 (2026); Greuel–Lossen–Shustin, Springer (2025). Publisher pages verify the venues; Greuel's survey preprint is supported by this refereed literature.

The field test passes: the headlines are mathematical classification, determinacy and deformation statements. No cited manuscript author or repository owner matches `brettkoonce`: the mathematical authors are Boubakri, Greuel, Markwig, Pfister, Lossen and Shustin; the credited code repository belongs to google-deepmind. The lowest rung uses existing formal power series, substitution, differentiation and local-ring APIs, rather than an unavailable foundation. Venue evidence: [BGM publisher record](https://link.springer.com/article/10.1007/s13163-010-0056-1), [Greuel–Pfister publisher record](https://www.sciencedirect.com/science/article/pii/S0021869325006076), [Greuel–Lossen–Shustin publisher record](https://link.springer.com/book/10.1007/978-3-031-86043-0).

## Filed text

Filed text: none found.

## Not verifiable

- The full Greuel–Pfister published existence proof referred to by Greuel on p. 26 was not read; the roadmap instead gives its own formal existence proof, checked here.
- PaperLib's transitive proof dependencies were not rebuilt; the credited declarations and their hypotheses were inspected at the stated commit.

## Source issues

- **Misprint** in BGM at Theorem 2.1 proof, printed page 5: the source says the order of every Taylor coefficient equals the minimum over all eligible exponents; it should be bounded below by that minimum, since coefficients can vanish; affects nothing.
- **Misprint** in BGM at Theorem 2.1 proof, printed page 6: the source says the new right-equivalence error is the Taylor remainder `h`; it should be `−h`, by the displayed expansion and the definition of the correction; affects nothing.
- **Gap** in BGM at Remark 2.3(b), printed page 8: the source says the inequivalence of `f` and `f+x⁵` proves failure of contact 5-determinacy; it should be failure of contact 4-determinacy; failure of 5-determinacy needs an error of order at least six; affects the proof.
- **Gap** in Greuel at Theorem 1.10 proof, printed pages 11–12: the source says the correction preserves the identity jet through degree `e₀`; it should be allowed to start in degree `e₀−k+1`, with a corresponding justification of the approximation step; affects the proof.
- **Error** in Greuel at Remark 2.3, printed page 20: the source says the full Jacobian of an inducing coordinate map is the identity; it should be block triangular with identity diagonal blocks; the parameter derivatives of state coordinates can be nonzero; affects nothing.
- **Misprint** in Greuel at Corollary 2.8(1), printed page 23: the source says the residual variables start at index `2l+1`; it should be index `k+1`, since `l` belongs only to the characteristic-two case; affects nothing.
- **Misprint** in Greuel at Proposition 2.7 proof, printed page 24: the source says the determinants of the derivatives of `Fᵢ=2lᵢ+kᵢ` and `lᵢ` at zero are equal; it should be a factor `2ᵏ` times the latter determinant; affects nothing.

## For the human reviewers

- none
