<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26898#issuecomment-7499244896 -->
Review (claude) of e4fa437

Verdict: needs_changes

**Source independence:** 16 passages compared with 10 sources (NS14, NS16, KK05, KK09, K00, JM12, Te14, T24, HS06, stacks), none shared beyond what a definition or a theorem's hypotheses force (the longest run, seven words, is in the hypotheses of §7.2 against T24 line 294); largest share KK05, 15 of 98 source citations in the layers; contents compared with KK05 (introduction, valuation independence, inertially generated function fields, rational function fields, the general case): independent, its sections 2–3 are imported from suppliers, section 4 is §§4.2–4.4 and section 5 is split between §3.5 and Layer 5, while Layers 0–2, 6 and 7 draw on other sources.

**Research link:** §§5.1–5.3 are the theorems of Knaf–Kuhlmann 2005 and Cutkosky 2022 on Abhyankar valuations; Layer 7 is Novacoski–Spivakovsky 2014 and Temkin 2024 on reduction to height one; §§1.2 and 6.3 are the monomial and quasi-monomial valuations of Jonsson–Mustaţă 2012 and Mustaţă–Nicaise 2015. Rests on the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of §7.2 says that `Y = V(I)` with `I` the annihilator of an element and that one blows up `I + (aˡ)`; in the source the annihilator statement holds only inside `V(t₁, …, t_n)` and the centre is `V(t₁, …, t_n, a)`

   An implementer who follows the route as written is stuck at its first step, and the centre it names is not the one the cited lemmas treat. The route of §7.2 (lines 1048–1051) reads: "write `Y = V(I)` with `I` the annihilator of an element (Lemma 2.2.2), and blow up `I + (aˡ)` for large `l`, computing strict transforms in the `a`-chart (Lemma 2.2.4)". Take the instance of the section's own Check: `X = A²` localized at the origin, `Y = V(y)`, `t = y`. Then `A = O_{X,x}` is a domain, the annihilator of a nonzero element is `0` and that of `0` is `A`, while `I = (y)`; so `I` is not the annihilator of any element. In the source the statement is made one level down (T24 Lemma 2.2.6, proof; T24 lines 319–326): with `C = A/(t₁, …, t_n)` and `Z = Spec C`, the prime `J = I·C` cutting `Y` out of `Z` is `Ann(c)` for a lift `c ∈ C` of a power `bˡ` of an equation `b` of `E` (Lemma 2.2.2 is applied to `C`, `J`), and the blow-up is along `V(t₁, …, t_n, a)` for a lift `a ∈ A` of `c`; the power `l` is in the choice of `c`, not in the centre. For the logarithmic clause the centre is `V(t₁, …, t_n, a²)` (T24 lines 358–375). Lemma 2.2.4 is stated for the blow-up along `I_Z + (a)` with `I_Z` the ideal of the subscheme `Z` whose strict transform is computed, here `(t₁, …, t_n)`, not the ideal of `Y`. The ideal of `Y` and `(t)` agree only near the points of `Y ∖ E`; for the cone below they differ (`I = (x, z)`, `(t) = (z)`), and nothing cited shows that the blow-up along `I + (aˡ)` is regular at `x′`.

   Smallest change: replace the clause by, for instance, "inside `Z = V(t₁, …, t_n)` the subscheme `Y` is cut out by the annihilator of a lift `c` of a power of an equation of `E` (Lemma 2.2.2); blow up `V(t₁, …, t_n, a)` for a lift `a` of `c`, and `V(t₁, …, t_n, a²)` for the logarithmic clause, computing strict transforms in the `a`-chart (Lemma 2.2.4)". Tested on the instance above: `C = A/(y)`, `J = 0 = Ann(1)`, `a = 1`, centre the unit ideal, as the Check says. Tested on the cone `z² = xy` with `Y = V(x, z)`, `x` the vertex, `t = z`: `C = k[x, y]/(xy)`, `J = (x) = Ann(y)`, `a = y`, centre `V(z, y)`; in the `y`-chart `z = z′y` gives `x = z′²y`, the chart is `Spec k[y, z′]`, regular, and the strict transform `V(z′)` of `Y` maps isomorphically to `Y`.

**Summary.** The two findings and the five smaller remarks of the third round are all repaired, and the passages the repairs added hold on the instances computed below. One finding remains, in a section the earlier rounds did not compute: the proof route of Temkin's key lemma (§7.2) misdescribes the centre that is blown up and asserts that the ideal of `Y` in `X` is the annihilator of an element, which is false already for a line in the plane; the statement of §7.2 itself is correct and the repair is one sentence. There are two small corrections and three format notes, none blocking.

## C01 — The plan gives §0.4 a locator (JM12 §3.2, before Proposition 3.7) that the README does not carry, and that passage states a different identity

§0.4 of the README has a route and no source; the plan's entry for 0.4 cites "JM12 §3.2, discussion before Proposition 3.7". That passage (JM12 lines 1098–1109) gives the dimension formula `dim O_{Y,η} = dim O_{X,ξ} − trdeg(k(η)/k(ξ))` for a proper birational `Y → X` and the invariance of the Abhyankar property under it, not `dim R + trdeg(κ_R/k) = trdeg(F/k)` for an algebraic local ring. The statement of §0.4 is correct (computed below) and follows from the supplier's §8.1 (a) as the route says. Either say in both files that the statement is the roadmap's own consequence of the dimension formula, or give both the same locator for the dimension formula over a field.

## C02 — In §1.3 (Sally's theorem) and §2.4 the hypothesis that the larger ring dominates the smaller is automatic

For regular local rings `R ⊆ S` of the same dimension `d` with the same fraction field, `p = m_S ∩ R` satisfies `d = ht m_S ≤ ht p` by the dimension inequality (the supplier's §8.1 (b), with transcendence degree zero), so `p = m_R`. Huneke–Swanson state Theorem 8.8.1 and Theorem 14.5.2 without the hypothesis and derive it in the proof of the latter (HS06 lines 7937–7939, 12568–12573). The statements as written are true; a clause saying that domination follows would keep them at the source's generality.

## N01 — The Check of §7.2 is the case in which nothing is blown up

With the unit ideal as centre the Check holds for any candidate construction. The cone computed under R01 (centre `V(z, y)`, chart `Spec k[y, z′]`, strict transform `V(z′) ≅ Y`) would separate the source's centre from other choices and is the example the source itself names as the basic obstacle.

## N02 — "Separable" for the residue extensions of §§5.1, 5.2 and 5.5 is not tied to a definition

`κ_V/k` is in general transcendental, so the word means separably generated. DefectOfValuedFields, Conventions, fixes this (Mathlib's `Algebra.IsSeparablyGenerated` for finitely generated extensions); the Conventions here cite that section only for the additive notation and the inertia field. One clause would do.

## N03 — The References list JM12 as "§3.1, Propositions 3.1, 3.7"; Proposition 3.7 and the Abhyankar inequality discussion are in its §3.2

Harmless, since the proposition is cited by number; adding §3.2 makes the list match the plan's locator for 0.4 if C01 keeps it.

## Questions for the author

- §5.6: as in the third round, only the arXiv text of KK09 was read; the README's statement omits the residue clause, so it does not depend on the published wording.

## Verified sound

**Repairs of the third round, finding by finding.**

- F01 (the empty blow-up), repaired. §3.3 now opens "In this section a *blow-up* of `X` is the blow-up `Bl_Z(X) → X` along a nonzero ideal sheaf of finite type, that is, along a closed subscheme `Z ≠ X` of finite presentation; it is integral (stacks, Tag 02ND), proper, and an isomorphism over the dense open `X ∖ Z`"; cofinality is spelled out, "closed under blow-ups (along nonzero ideal sheaves, as above)", and the instance `A¹_ℚ` is a Check. The plan's 3.3 carries the same hypothesis and a new test.
- F02 (Noetherian members in §7.3), repaired: "let `𝒮` be a class of Noetherian quasi-excellent schemes closed under modifications and closed immersions", with a sentence saying the restriction is the roadmap's; the first Check reads "Noetherian quasi-excellent `ℚ`-schemes"; the plan's 7.3 mirrors it.
- C01, repaired: the Summary reads "closed under quotients by primes and under localizations at primes of finitely generated extensions within the fraction field"; §7.1 names the rings `R[a₁/b₁, …, a_r/b_r]_q` and has the new Check on `R_p`. C02, repaired: §4.3 "`R ⊆ K` a regular local ring with fraction field `K` dominated by `V ∩ K`". C03, repaired: §2.1 "For a nonzero ideal `I` … (so `u₀ ≠ 0`)", and §2.2 "a nonzero prime `p` … (`s ≥ 1`)".
- N01, repaired: no "HS" or "Stacks, Tag" remains; `HS06`, `stacks`, `Z44r`, `Z40` are used throughout. N02, repaired: §4.3 says the restriction of case (2) to dimension two is the roadmap's.

**The repaired patterns elsewhere.** Zero ideals and empty centres: §2.1, §2.2, §3.2 (c) and its route, §3.3, §6.2 and §7.3 all name nonzero ideals; §7.2 blows up a general Noetherian scheme and uses the unit ideal only in its Check. Missing Noetherian hypotheses: §§3.2, 6.2, 6.4, 7.2, 7.3 all state it; §3.3 states it for the comparisons.

**Dependency check** (output):

    candidate: LocalUniformization is not in the merge order yet; checked as if placed after IntegralClosureOfIdealsAndReductionsPartII (the intake inserts it when its design is accepted)
    depcheck: 50 roadmaps, 223 edges, 0 problem(s)

No UPWARD or CYCLE line.

**Sources: the sample of fifteen targets, read at their locators.** The author flagged no locator as unverified.

- §0.4: the roadmap's own statement; the supplier's §8.1 (a) read at its open head; plan locator: C01.
- §2.1: NS14 Definitions 2.8, 2.11, Lemmas 2.5, 2.9, 2.10 (NS14 lines 152–354). Supported; the source's Definition 2.11 does not say "nonzero", the roadmap rightly does.
- §2.2: KK05 §4 (KK05 lines 324–337: monoidal and quadratic transforms, regular of dimension at most `dim R` when the centre is generated by part of a regular system of parameters); HS06 Corollary 5.5.9 (lines 5117–5126). The parameter clause is not in KK05; computed below.
- §2.3: NS14 Lemma 2.12, Corollaries 2.13, 2.14, Lemma 2.15, Corollary 2.17, Lemmas 2.18, 2.19 (lines 360–642). Supported.
- §2.4: HS06 Definition 14.5.1, Theorem 14.5.2 with proof (lines 12563–12609), Theorem 8.8.1 (line 7937). Supported (C02). A56v Lemma 12: not read.
- §2.5: JM12 §3.1 (lines 850–876), Te14 Definition 7.23 (Te14 lines 2239–2241). Supported.
- §3.4: KK05 §1 (lines 87–102), KK09 §1 (KK09 lines 56–73). Supported, including "(smoothly) uniformizable" as the pair with `Z = ∅`.
- §4.2: KK05 Lemma 4.2 (lines 376–378). Supported.
- §4.4: KK05 §4, case (3) (lines 522–529). Supported; A65 not read.
- §5.4: the roadmap's own statement from §§0.4, 2.5, 5.3; computed below.
- §5.6: KK09 Theorem 1.6, Lemma 3.7 and the proof (lines 231–233, 709–735); K00 Theorem 6.2 (K00 lines 946–947). Supported without the residue clause.
- §6.1: K00 Theorem 15.1 (lines 2160–2162); ResolutionOfSingularitiesCharacteristicZero §7.5 on main. Supported.
- §6.3: JM12 §1.2 (lines 342–343), Proposition 3.7 with proof (lines 1110–1159). Supported.
- §7.1: NS14 Theorems 1.1–1.3 (lines 55–72), proof (lines 697–757); NS16 Theorem 3.1 (NS16 lines 166–168). Supported.
- §7.2: T24 Lemmas 2.2.2, 2.2.4, 2.2.6 (T24 lines 230–375). The statement is supported; the route is R01.
- Also read: stacks Tags 02ND, 080B, 080M (stacks lines 3792–3793, 3847–3853, 4077–4079), T24 §1.3 and Definitions 2.1.6, 2.1.9 (lines 135–201) for the repaired §3.3.

**Adversarial table** (the sample, the repaired passages, and the sections the third round's table did not cover; for §§0.1–0.3, 1.2, 3.2, 3.5, 4.3, 5.1, 5.3, 6.2 the third round's rows carry computed values and are relied on).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §0.4 | `R = k[x,y]_{(x)}`; `R = k[x,y]_{(x,y)}`; `R = F`; equality transfer | `1 + 1 = 2`; `2 + 0 = 2`; `0 + trdeg(F/k)`; `rr + trdeg(κ_V/κ_R) = dim R` ⇔ `rr + trdeg(κ_V/k) = trdeg(F/k)` after adding `trdeg(κ_R/k)` to both sides | holds |
| §1.1 | `y = (1+x)y − xy`; `x² = x·x`; coefficient collection | lowest part `Y` both times; coefficient `x` not a unit; handling each `β` once at level `\|β\|` keeps coefficients units or zero | holds |
| §1.3 | `d = 1`; `S = k[x,y/x]_{(x,y/x)}`; domination | `R[m/x]_{(x)} = R`, degree `0`; `mS = xS`, spread `1 < 2`; `d ≤ ht(m_S ∩ R)` forces `m_S ∩ R = m_R` | holds (C02) |
| §2.1 | cusp; order valuation with `u₀ = x`, `y`; prime `(x, y/x − 1)`; a local blow-up of a local blow-up | `k[t]_{(t)}`; both `k[x,y/x]_{(x)}`; `y/x − 1` a unit of `V`; `R(1)[c/d]_V = R′[a/b]_V` with `c/d = a/b`, `a, b ∈ R` | holds |
| §2.2 | parameter clause; values `(1,√2)`; order valuation; centre `(x²,y²)` | quotient of the chart by `(y₁, Y₂..Y_s, y_{s+1}..y_d)` is `κ_R`, so `d` generators, and `dim = (d−s)+(s−1)+1 = d`; `k[x,y/x]_{(x,y/x)}`, dim 2; DVR, dim 1; residue field `k(w)`, `w = (y/x)²`, of index 2 in `κ_V = k(y/x)`, so not a DVR | holds |
| §2.3 | cone `z² = xy`, `p = (x,z)`; `p = m` | `R_p` a DVR (`x = z²/y`), `R/p = k[y]_{(y)}`, `R` not regular; no `a ∈ m ∖ p`, third bullet empty | holds |
| §2.4 | `T = k[x,y/x²]_{(x,y/x²)}`; `(1,√2)`; order valuation; a member of dimension 0 | chain of length 2 through `k[x,y/x]_{(x,y/x)}`; infinite; one step; impossible, a member lies in `V ≠ K` | holds |
| §2.5 | order valuation; `(1,√2)`; arc; the equality | `1+1 = 2`; `2+0 = 2`; `1+0 < 2`; `rr + trdeg(κ_v/κ_{R′}) + trdeg(κ_{R′}/κ_R) = dim R′ + trdeg(κ_{R′}/κ_R) = dim R` | holds |
| §3.1 | `x, y` with `(1,√2)`; `x + y` with the order valuation; equal values | `x ∤ y` in `R`, `y = x·(y/x)` after one transform; `x(1 + y/x)`, unit; `f_j/f_i` a unit of `R′`, either order divides | holds |
| §3.2 (b)⇒(c) (repaired) | `A = k[x,y]`, `c = x`, `b = y`; `r = 0` | centre `V(x,y)` off `D(x)`, `A[y/x]_V = R[y/x]_V`; unit ideal | holds |
| §3.3 (repaired) | `A¹_ℚ`: zero ideal, nonzero ideal; `A²`, `(x²,y²)`; composite with `Z₁` the origin, `Z₂ = {p} ⊂ E` | excluded; invertible, blow-up an isomorphism; admitted and singular at the centre; centre `Z₁ ∪ f₁(Z₂)` the origin, `f₁⁻¹f₁(Z₂) = E ⊆ Z₂ ∪ f₁⁻¹(Z₁)` | holds |
| §3.4 | `k(x)` at `0`; `𝔽_p(t)(x)` at `x^p − t`; `R = V_E` | `x + x² = x(1+x)`; smooth, `κ_V = k(t^{1/p})`; `V_E ⊆ O_{X,x} ⊆ V_E` | holds |
| §4.1 | `M₁ = z₂`, `M₂ = z₁²`, values `(1,√2)`; equal values | `z₂ = z₁z₂′` (`√2−1 < 1`), `z₁ = z₁′z₂′`: `M₁ = z₁′z₂′²`, `M₂ = z₁′²z₂′²`; one-dimensional transform | holds |
| §4.2 | `ℤ+ℤ√2`, `α = √2−1`; `ℤ²` lex, `α = (1,−5)`; `Γ = 0` | `(0,1)` in the basis `(1, √2−1)`; `(1,0)` in `((1,−5),(0,1))`, both positive; empty basis | holds |
| §4.4 | `trdeg > 0`; `(1,√2)`, `y² − x³` | `rr ≤ 1`, equality, `Γ ≅ ℤ`; an infinite chain would give `κ_V` algebraic; `y²(1 − x³/y²)`, `v = 3 − 2√2 > 0` | holds |
| §5.2 | Gauss valuation over `ℤ_{(p)}`; `v(x) = 1/2` | `rr = 0`, centre of dimension 1; quotient `ℤ/2`, excluded | holds |
| §5.4 | trivial `v`; converse step | `R = F`, `0 + 0 = 0`; the ring of §5.3 dominating `R` is `R[B]` localized at the centre, a local blow-up; remainder in `m^N` has value `≥ N·min α`, monomial values distinct | holds |
| §5.5 | membership of the Rees valuation; `F/k` algebraic | `b_j ∈ p₀ ⊆ q ⊆ m_V`; `a_i, a_i⁻¹ ∈ A` gives a unit; `a_i⁻¹ ∈ p₀` gives `a_i ∉ V`; only the trivial valuation | holds |
| §5.6 | `𝔽_p(t)(x)` at `x^p − t`; `ℚ(√x)`; equal residue fields | `T = {x}`, `F = K(T)`, residue field inseparable over `K`; `T = {√x}`; `κ_K ⊆ κ_{K(T)} ⊆ κ_V = κ_K` | holds |
| §6.1 | cusp over `ℚ`, `Z = {y/x}` | normalization `A¹`, `y/x` in its local ring; the local ring on the resolution contains that of `Spec k[Z ∪ G]` | holds |
| §6.3 | `(1,√2)`; arc; trivial `v`; zero weights | `2+0 = 2`; `1+0 < 2`; `0 = 0`; pass to the generic point of the positive-weight stratum (JM12 Proposition 3.1 (ii)) | holds |
| §6.4 | cone `z² = xy` | blow-up of the vertex regular | holds |
| §7.1 (repaired) | lex valuation, `p = (x)`; algebraic local rings; height 0 | `R_p` not dominating `R`, in the class by the stated closure; closed under both operations; only fields | holds |
| §7.2, statement | `A²`, `Y = V(y)`; cone, `Y = V(x,z)`; `n = 0` | unit ideal; centre `V(z,y)`, chart `k[y,z′]`, `Y′ = V(z′) ≅ Y`; `Y` a component, `D = ∅` | holds |
| §7.2, route | `A²`, `Y = V(y)` | `I = (y)`, no element of the domain `A` has annihilator `(y)` | fails: R01 |
| §7.3 (repaired) | Noetherian quasi-excellent `ℚ`-schemes; lex valuation on `A²` | closed under both operations, §6.2 gives both sides; constituents of height one | holds |

**Supplier citations resolved now.** On main: LocalFieldsRamificationPartII §§2.1, 2.3, 5.1, 5.2 (run-in heading), 5.3; ResolutionOfSingularitiesCharacteristicZero §7.5 (finite sequence of blow-ups in regular centres, source regular, isomorphism over the regular locus) and §7.7 (projective birational modification only, hence the gap); AdicCoefficientsAndComparisonsPartII §§0.8, 0.10, 0.11, 0.12 (separated Noetherian quasi-excellent, dimension at most three, a modification of each reduced component) and 1.3 (run-in heading), Layers PA.1, PA.4, PA.6; SchemeAndStackFoundations §§0.21, 4.11, 4.13, 4.16–4.20; ArcTopologyAndDescent §0.7. At their open heads: IntegralClosureOfIdealsAndReductionsPartII Conventions, §§8.1 (a)–(c), 9.6, 12.2, 12.5 (c), 12.7 (c), 12.9; DefectOfValuedFields Conventions, §§2.1, 2.3, 8.1, 8.4 (which itself places local uniformization of places outside its scope); LogCalabiYauPairs §3.2 (named in Scope only).

**Library declarations opened at the pins.** Mathlib: `LocalSubring.exists_le_valuationSubring`, `ValuationSubring.isMax_toLocalSubring` (`RingTheory/Valuation/LocalSubring.lean`), `AlgebraicGeometry.IsProper.eq_valuativeCriterion` (`AlgebraicGeometry/ValuativeCriterion.lean`), `MvPolynomial.isRegularRing_of_isRegularRing` (`RingTheory/RegularLocalRing/Polynomial.lean`), `Algebra.IsEtaleAt.exists_isStandardEtale`, `Algebra.IsSmoothAt.exists_isStandardEtale_mvPolynomial` (`RingTheory/Unramified/LocalStructure.lean`), `Ideal.height_le_spanFinrank`, `IsRegularLocalRing`, `Algebra.IsSmoothAt`, `Algebra.EssFiniteType`. Tau Ceti: `Valuation.centerIdeal` (`RingTheory/Valuation/Center.lean`), `Ideal.affineBlowup` (`RingTheory/Ideal/AffineBlowup.lean`), `AlgebraicGeometry.Scheme.IdealSheafData.blowup` and `.isProper_blowupToBase` (`AlgebraicGeometry/Blowup/IdealSheaf.lean`; hypothesis: finitely generated on every affine open), `TauCeti.AlgebraicGeometry.IsModification` and `.birational` (`AlgebraicGeometry/Morphisms/Modification/Basic.lean`; proper, isomorphism over a dense open with dense preimage, no integrality), `TauCeti.IsRegularLocalRing.isDomain`, `TauCeti.IsRegularRing.of_isLocalization` (`RingTheory/RegularLocalRing/Basic.lean`), `TauCeti.IsRegularLocalRing.quotient_span_singleton`, `.of_quotient_nonZeroDivisor`, `.of_flat_of_formallyUnramified`, `.isRegular_of_ofList_eq_maximalIdeal`, `TauCeti.Ring.IsNagata`, `TauCeti.Excellence.IsUniversallyCatenary`. All exist under the names cited; no cited name is missing from the pins.

**Duplication audit.** Searched the pinned libraries by object (rational rank, monomial and quasi-monomial valuations, local uniformization, Abhyankar): neither has any of them; Tau Ceti's file on Abhyankar's lemma is the ramification statement for composita, a different result. Searched the roadmaps on main and at the open heads for local uniformization, monomial and quasi-monomial valuations, the Abhyankar inequality, Perron and quadratic transforms and the order valuation: the Abhyankar inequality for field extensions is LocalFieldsRamificationPartII §5.3 (cited); monomial valuations occur as the two special cases named under "Owned here"; the order valuation occurs in IntegralClosureOfIdealsAndReductionsPartII only in Checks; nobody states local uniformization of a valuation. No open pull request changes this roadmap, drops an id it cites, or is a second copy.

Overlap check: read DefectOfValuedFields, AdicCoefficientsAndComparisonsPartII, IntegralClosureOfIdealsAndReductionsPartII, LogicAndDefinabilityInNumberTheoryPartII, NashBlowups; nothing shared (transcendence defect and inertial generation: DefectOfValuedFields, cited; valuative points and resolvability in dimension at most three: AdicCoefficientsAndComparisonsPartII, cited; dimension formula and Rees valuations: IntegralClosureOfIdealsAndReductionsPartII, cited; local uniformization of places: here, and declared outside DefectOfValuedFields).

**Declared gap.** `gap:principalization-by-blowups`, supplier ResolutionOfSingularitiesCharacteristicZero §7.7: one clause with its hypothesis (regular `X`), asking for what §7.7 on main does not state, the same slug in the plan, the *Needs:* line of §6.2 and the supplier contract. Precise and minimal; an acceptance would be conditional on it.

**Completeness.** 34 targets and 78 tests in the plan; every layer has its dependencies; each theorem has a locator except §0.4 (C01). The organisation is the roadmap's own: no layer is named after a source, and the order of Layers 0–7 is forced by the *Needs:* lines (§1.2 needs §0.3; Layer 2 needs §§1.1, 1.3; Layer 3 needs Layer 2; §4.3 needs §2.4; Layer 5 needs §§3.5, 4.3; §7.1 needs §§2.3, 3.1). No machine path, pull-request number, LaTeX delimiter or process narrative in the README, the plan or the manifest. There is no `Suggested.lean` at the design stage and this lane does not elaborate, so nothing was elaborated and no one-tactic probe was run.

**Headline theorems** (from the Summary): the Abhyankar inequality with its equality case (§0.3); existence and uniqueness of monomial valuations (§1.2); the equivalence of the four forms (§3.2); smooth uniformization of valuations without transcendence defect (§5.1); reduction to height one (§7.1). Each is a layer statement with the same hypotheses.

Downstream use: local uniformization of `V` at a centre on an integral Noetherian scheme (§3.2; the target's own statement), 7 clauses: scheme and function field → Mathlib; `V` → Mathlib `ValuationSubring`; centre → AdicCoefficientsAndComparisonsPartII §1.3; local blow-up → §2.1; regular → Mathlib `IsRegularLocalRing`; blow-up along a nonzero ideal of finite type and modification → Tau Ceti `IdealSheafData.blowup`, `IsModification`; lift of `V` → Mathlib `IsProper.eq_valuativeCriterion` with Tau Ceti `isProper_blowupToBase`.

Downstream use: the monomial valuation `val_{y,α}` (§1.2; the plan's first two consumers), 6 clauses: regular local ring → Mathlib; regular system of parameters → Conventions; real valuation → Mathlib `AddValuation` into `WithTop ℝ`; admissible expansions → §1.1; completion → Mathlib `AdicCompletion`; centre, residue field and equality → §1.2 with §0.3.

Downstream use: smooth uniformization of a valuation without transcendence defect (§5.1; Knaf–Kuhlmann 2005, Theorem 1.1), 8 clauses: function field → Conventions; `V ⊇ k` → Mathlib `ValuationSubring`; without transcendence defect → DefectOfValuedFields §8.1; `κ_V/k` separable → DefectOfValuedFields, Conventions (N02); `k`-model → Conventions; centre smooth over `k` → §3.4 with Mathlib `Algebra.IsSmoothAt`; `dim O_{X,x} = rr(Γ_V)` → Mathlib `ringKrullDim`, Conventions; monomials in a regular system of parameters → Conventions.

Source independence: 16 passages compared with 10 sources (NS14, NS16, KK05, KK09, K00, JM12, Te14, T24, HS06, stacks), none shared beyond what a definition or a theorem's hypotheses force (the longest run, seven words, is in the hypotheses of §7.2 against T24 line 294); largest share KK05, 15 of 98 source citations in the layers; contents compared with KK05 (introduction, valuation independence, inertially generated function fields, rational function fields, the general case): independent, its sections 2–3 are imported from suppliers, section 4 is §§4.2–4.4 and section 5 is split between §3.5 and Layer 5, while Layers 0–2, 6 and 7 draw on other sources.

Research link: §§5.1–5.3 are the theorems of Knaf–Kuhlmann 2005 and Cutkosky 2022 on Abhyankar valuations; Layer 7 is Novacoski–Spivakovsky 2014 and Temkin 2024 on reduction to height one; §§1.2 and 6.3 are the monomial and quasi-monomial valuations of Jonsson–Mustaţă 2012 and Mustaţă–Nicaise 2015. Rests on the sources read.

## Not verifiable

- A65 (§4.4), A56v (§2.4, Lemma 12), Z40, Z44r, E79: uncertified, cited by locator, not read.
- The published version of KK09: only the arXiv text was read.
- MN15, C22, dMN20, ELS03, T08 and T13 were not reopened this round; the earlier rounds read them at their locators, and no sampled target rests on them alone.
- Ownership against open pull requests rests on searches by object over the open heads and main and on the roadmaps named in the overlap line; the other open roadmaps were not read in full.
- Automatic checks set aside as false positives: none.

## Source issues

- **Error** in KK09 at Theorem 1.6 (arXiv version, §1): the source says smooth uniformizability over the valuation ring of the base makes the residue field extension separable; it should claim separability only for the function field extension; affects a stated result.
- **Gap** in T24 at Definition 2.1.9 with the conventions of §1.3: the source allows any closed subscheme as the centre of a blowing up and asks for families cofinal among blowings up; it should exclude the centre equal to the whole scheme, whose blowing up is empty; affects nothing.

## For the human reviewers

- **Not tested.** §4.4 with an algebraic residue extension rests on Abhyankar 1965 (A65) §4, Theorem 2, and §2.4's union statement on A56v Lemma 12; both are uncertified and unread, known here through KK05 §4 and Huneke–Swanson.
- **Scope.** The suppliers DefectOfValuedFields and IntegralClosureOfIdealsAndReductionsPartII are open pull requests, not yet on main; Layers 0, 2, 4 and 5 depend on them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e4fa43772093b404be3167a6fc48a4d44084d264", "job": "REV-DESIGN-LocalUniformization~4", "model": "fable", "worker": "chris-x26"} -->
