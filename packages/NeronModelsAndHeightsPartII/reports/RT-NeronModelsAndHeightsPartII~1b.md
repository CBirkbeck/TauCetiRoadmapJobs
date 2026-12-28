<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48285#issuecomment-8147226828 -->
Red team round 1 pass b (claude) of 54dc218

Verdict: needs_changes

**Source independence:** 12 passages compared with 4 sources (OAI26lib in six files, OAI26TCD, EGA4-4, MilneADT), none shared beyond what a statement forces (longest common run 7 words, OAI26TCD line 74); largest share OAI26lib, 17 of 25 locator citations; contents compared with the folders of OAI26lib under FunctionFieldBSD: independent (the three layers meet three of its folders, in an order the needs line of §2.2 forces, and §§1.6, 2.1, 2.7, 2.8 and 3.6 have no file there).

**Research link:** The headline statements are the Frobenius-polynomial, local-factor and Mordell–Weil classes from which OAI26lib (OpenAI, 2026) derives the Birch–Swinnerton-Dyer formula over global function fields once one primary part of Ш is finite, a reduction that OAI26TCD (§1.2, p. 2) attributes to Kato and Trihan; rests on the README's Summary and on OAI26TCD, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the notions of OAI26lib (fitted polynomials, local polynomials, heights on all good models). Field: arithmetic geometry. No source author matches the pull request's author. Fit: the pinned Tau Ceti has Néron models, line-bundle classes and Tate modules.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The three needs lines that cite NeronModelsAndHeights do so in a form the section check does not read, although that roadmap is now an open pull request in which the exact citation resolves

   A reader of the dependency graph, and the tools that build the merge order from the needs lines, see no
   edge from §§2.2, 3.4 and 3.5 to the sections of NeronModelsAndHeights they rest on (Néron models over a
   base, the component number, clause (4), identity models, the local volume). The needs lines of §2.2
   (line 498), §3.4 (line 784) and §3.5 (line 835) write `NeronModelsAndHeights (its sections §§2.2 and
   3.4, on …)` and `NeronModelsAndHeights (its sections §§2.2 and 2.3, on …)`, and the Conventions
   paragraph "Citations of the two base roadmaps of this family" (lines 128–132) says this is done because
   the two roadmaps cannot be cited by section. That was so when the form was chosen: no roadmap of that
   name existed. It is no longer so for NeronModelsAndHeights, which is roadmap pull request 9780, with
   §§2.2, 2.3 and 3.4 under those numbers at its head. How I know that the form is unread: the section
   check of the README as submitted lists the open heads it read citations against, and they are
   DivisorClassesOnSurfacesOverFiniteFields and its Parts II and III only (output below);
   NeronModelsAndHeights is not among them. On a copy in which only those three needs lines are changed to
   `NeronModelsAndHeights §§2.2 and 3.4` (§2.2) and `NeronModelsAndHeights §§2.2 and 2.3` (§§3.4, 3.5),
   the same check reads "NeronModelsAndHeights (pull request 9780 at 9bc9937)" in that list and reports
   0 findings, so the exact form holds today, with no cycle through this roadmap's own §§2.2 and 3.4.
   The ids on those lines coincide with section numbers of this roadmap, which is the case in which a
   shorthand is most easily misread.

   Smallest repair: on the three needs lines write `NeronModelsAndHeights §§2.2 and 3.4`, respectively
   `NeronModelsAndHeights §§2.2 and 2.3`, and in the Conventions paragraph keep the sentence for
   AbelianDualityAndLifting alone (it is still a package on the board, in no roadmap folder, so its
   parenthetical form stays) and for the six added sections. This is not the remark the last repair set
   aside (the plain form for the six added sections, which must wait for the port): the reason given there,
   that no roadmap has the name, has lapsed for this one roadmap only.

**Summary.** One finding (P2), one small correction and one format note. The finding is about three
lines of needs, not about a statement: the mathematics of the README, of `Suggested.lean` and of the six
supplier units was recomputed and no stated result, Check or route sentence was found false.

## C01 — Step (1) of §3.4 and the contract of NeronModelsAndHeights quote clause (2) of its §2.2 (b) under a hypothesis and a word the sibling's head no longer uses

Step (1) of the route of §3.4 (lines 726–728) says the identity components are quasi-projective when the
Néron models are, "as NeronModelsAndHeights §2.2 (b) (2) gives under the resolution statement (R₀)", and
the contract (lines 1007–1012) says the same. At the head of roadmap pull request 9780, §2.2 (b) (2)
reads: given (R₀)_k of ResolutionInPositiveCharacteristic §8.1 for the constant field `k` of the base,
every Néron model is H-quasi-projective over `X`; and that section adds that (R₀)_k follows from (R₀) of
DivisorClassesOnSurfacesOverFiniteFields §10.6 for a base of universe `0` only. §2.3 (b) there likewise
asks "good and H-quasi-projective". No statement here depends on it (only the library's route is
concerned), so nothing becomes false; a reader who looks the clause up finds another hypothesis and
another predicate. Would read better as "under (R₀)_k, which (R₀) gives for a base of universe `0`", with
"H-quasi-projective" in both places.

## N01 — SchemeAndStackFoundations §3.9 is added by this package and by other open work

DivisorClassesOnSurfacesOverFiniteFieldsPartIII (earlier in the merge order; its §3.9 is the surjectivity
of `Pic` along flat monomorphisms, which step (2) of §3.4 names by its subject) and two parts of
TwistedBundlesAndHermitianPencils add a §3.9 to the same layer: the second to merge renumbers its
addition and its citations.

## Questions for the author

None.

## Verified sound

**Counts.** Declarations of `Suggested.lean` read: 24 of 24 (every line of the file). README sections
read: 10 (§§1.1, 1.6, 2.1, 2.2, 2.7, 2.8, 3.3–3.6), 31 statements at clause level, and the 6 supplier
units. Locators verified: 13 printed ones in 4 texts, and the names and files of the formal library in
14 of its files. Checks read: 61 (40 in the README, 21 in the units), each recomputed. Citations of
other roadmaps checked: 52 rows below.

**Declarations of `Suggested.lean`.** Context: one `universe u`; no `variable` line, so no binder can be
lost; every statement carries its own binders. `namespace TauCetiRoadmap.NeronModelsAndHeightsPartII`;
no fully qualified name of it is declared by a sibling (NeronModelsAndHeights declares its own
`genericSpec` in its own namespace; DivisorClassesOnSurfacesOverFiniteFieldsPartII its own `Represents`
family).

| declaration | README | instances and values computed | result |
| --- | --- | --- | --- |
| `genericSpec` | Conventions | `X.fromSpecStalk (genericPoint X)`; source the spectrum of `X.functionField` | definition, real body |
| `pointOver` | Conventions | `Over.mk (Spec.map i)`; morphisms to `G` are the points over `i` | definition |
| `IsGoodGroup` | Conventions | `𝔾_m`: true; constant `ℤ/2`: false (fibres not connected) | definition; used by `IsHeight` |
| `IsFittedToCounts` | §1.1 (a) | `𝔾_m`, `d = 1`: `X − 1/q`, root `1/q`, `1/q² ≤ 1/q`, `1 − q^(−n) = (q^n − 1)/q^n`; trivial group, `d = 0`: `P = 1`, empty product `1`; `n = 0` never occurs (`#k′ ≥ 2`) | agrees with the README for the one `d` |
| `transportHom` | Conventions, §1.1 (b) | `a ↦ (Spec σ) ≫ a`; on `𝔾_m(Ω)`, `ζ ↦ σ(ζ)` | a homomorphism; left action |
| `RationalTateModule`, `rationalTateMap` | Conventions | `ℚ_ℓ ⊗_(ℤ_ℓ) TauCeti.TateModule ℓ M`, base change of `TauCeti.TateModule.mapLinearMap` (pin: both exist) | definitions |
| `existsUnique_isFittedToCounts` | §1.6, (i)–(ii) | uniqueness by Möbius inversion: `Σ_m μ(m)/m · Σ_j p_(rmj)/j = p_r`; existence `𝔾_m`, `𝔾_a`, `E`, `𝔾_m × E`; constant `ℤ/2` excluded by `GeometricallyConnected` (counts `2`, limit of the product `1`) | true as typed |
| `charpoly_rationalTateModule` | §1.6, (iii)–(iv) | `𝔾_m`: `σ_*` is `q⁻¹` on `ℚ_ℓ(1)`, characteristic polynomial `X − 1/q = P`; `𝔾_a`: `V_ℓ = 0`, polynomial `1`; arithmetic `σ` would give `X − q ≠ P` | true as typed; convention pinned |
| `isFittedToCounts_abelianVariety` | §1.6, (v)–(vi) | `E`: degree `2`, constant term `1/q`; `d = 0`: `P = 1`, degree `0`, constant term `1` | true as typed |
| `InvertsPowOnResidues` | §2.1 | field case: "not a unit" is "zero", reads `σ(x)^m = x` | definition |
| `residueTests` | §2.1 | `O = 𝔽_q` (a field): both tests `σ(x)^m = x`; `𝔽_2[[t]]`, `m = 2`: `a⁸ = a`, `(a²)² = a² + a ≠ a`; `ℤ_p` excluded by `CharP O p`; `𝔽_p + t𝔽_(p²)[[t]]` excluded by `IsIntegrallyClosed` | true as typed |
| `absDeg` | §3.3 (a) | `ℙ¹/𝔽_4`: `Nat.log 2 4 = 2`, `O(1) ↦ 2`; place of degree `3`: `6 = log_2 64` | definition |
| `genericFibreMap` | §3.3 (b) | lift of the two adjoint maps; source `A ×_K D` over `X` through `η` | definition |
| `IsHeight` | §3.3 (b) | `A = D = 0`, `G = H = X`: `h(0,0) = 0`; `O(1)` excluded by the zero-section clause; `a ∘ [−1]`, `b ∘ [−1]`: same value, `([−1] × [−1])^*P = P` | agrees with the README |
| `IsHeightWitness` | §3.3 (c) | identity components, `m`, `n` the indices; two heights: `mn(h − h′) = 0` | agrees |
| `IsRegulator` | §3.3 (d) | `ℤ ⊕ ℤ/2`, `h = 2ac`: `(1,0)` and `(1,1)` both give `2`; `M = ℚ`: none; `n = 0`: `1` | agrees |
| `IsAlgebraicallyTrivial`, `IsNeutral`, `IsBased`, `IsPrimitive`, `Represents` | Conventions (dual triples) | compared line by line with the bodies in DivisorClassesOnSurfacesOverFiniteFieldsPartII at its open head: identical, docstrings aside | restated as the docstring says |
| `mordellWeilPackage` | §3.4 (b) | `A = 0`: `h = 0`, `r = 1 > 0`; constant `E₀`: constant points finite, height `0` on them; finite generation cited, not restated | true as typed |
| `properHeights` | §3.5 | `A = D = 0`: `M = X`, `C = 0`; `L ⊗ π^*O(v)` shifts every value by `deg v`, so `C` depends on `(M, L)`; (extend) for a model with an extra point over a place: same sections | true as typed |

Padding: none found. Every definition is used by a stated theorem; no declaration follows from the
pins in one step, restates a definition, mirrors a Check or computes a value. Headline theorems of the
README: the Frobenius polynomial theorem (stated, three declarations), the residue tests (stated), the
local factors theorem (not statable; the module docstring names the missing `ℓ`-adic carrier, and at
the pin `AlgebraicGeometry.Scheme.EllAdicCohomology` is indeed a type with an additive group structure
and nothing else, and no local Euler factor of an abelian variety exists), the Mordell–Weil package
(stated; its finite-generation clause is cited to HeightsRationalPointsAndObstructions §5.13b, which
states it for every field finitely generated over its prime field), heights on proper models (stated).

**Adversarial pass on the README and the units.**

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| §1.1 (a) arithmetic polynomial | `E`; `𝔾_m` | `q·(1 − (a/q)X + X²/q) = X² − aX + q`; `P = X − 1/q`, `P(0) = −1/q`, reverse `1 − X/q`, so `(−q)(1 − X/q) = X − q`, value at `1`: `1 − q` | true; `#G(k)` claimed for abelian varieties only | none |
| §1.1 (d) inverse Frobenius | `n × n` matrix `M` | `det(X − M⁻¹) = (−1)^n det(M)⁻¹ det(1 − XM)`, constant term of `P` is `(−1)^n det M` | arithmetic polynomial is the characteristic polynomial of the inverse | none |
| §1.1 (d) extension | `q = 2`, `a = 1`, `𝔽_4` | `(a² − 2q)/q² = −3/4`, product `1/4`, `P(1) = 2 = 8/4`, `#E(𝔽_4) = 5 − (−3) = 8` | true | none |
| §1.6 (iii)–(iv) over any `Ω` | `Ω ⊋ k̄` | `G[ℓ^m]` finite over `k`, points in `k̄_Ω`; `σ` restricts to the inverse `q`-power | true | none |
| §2.1 (b) | `m = 1`; `m = q`; `m = p`; `p` odd, `m = 2` | `r : C → κ` bijective; `(−1)² = 1²` contradicts injectivity of squaring on `σ(C^×) = C^×` | true for every `m ≥ 1`; (c) only for `m = q` | none |
| §2.1 (c) | `O = 𝔽_q`; `𝔽_q[[t]]`; `𝔽_p + t𝔽_(p²)[[t]]` | `F ∩ C = 𝔽_q` by Hensel and integral closedness; third ring: `ζ^p ≠ ζ` on `𝔽_(p²) ∖ 𝔽_p` | hypothesis used | none |
| §2.2 (b) normalization | split, nonsplit, additive, good; `𝔾_m` | `1 − t/q_v`, `1 + t/q_v`, `1`, `1 − (a/q_v)t + t²/q_v`; `𝔾_m`: `det(1 − (t/q_v)q_v) = 1 − t` | consistent with (c) and with §2.7 at `T = t/q_v` | none |
| §2.2 (c) volume | split `I_n`; nonsplit `I_3`, `q = 2`; additive; `A = 0` | `n(q−1)/q`; `3/2 = (3/2)·1`; `c_v·q/q`; `1` | true | none |
| §2.2 (d) twist | `g = id × Spec σ`, `z = σ(z)^q` | `g^*` of the row at `y` is the row at `y ∘ Spec σ`; `ε_z(g^*c) = q·g^*ε_z(c)`; so `σ(e(x)) = q·e(σ_*x)`; elliptic curve: `q·α⁻¹ = ᾱ` | sign and direction right | none |
| §2.2 (e1) | `Ô_v = k_v[[t]]` | `R = ∪ k′[[t]]`, uniformizer `t`, residue field `k̄_v` | a henselian discrete valuation ring | none |
| §2.7 (a), (b) | split `I_2` over `ℚ_3`; nonsplit `I_3` over `𝔽_2`; good | `(2/3)·2 = 4/3`; `(3/2)·1 = 3/2`, geometric count would give `9/2`; `1 − aT + qT²` | true | none |
| §2.8 | split; good | `1 − t/q_v = P_v(t/q_v)` with `P_v = 1 − T`; `Hom(V, ℚ_ℓ)^I = V^I(−1)` as `I` fixes `ℚ_ℓ(1)` | true | none |
| §3.3 (a) | `ℙ¹/𝔽_4` | `2·1 = 2`; `2·3 = 6` | true | none |
| §3.4 (b) step (2) | `G × G × J` | `(m × 1)^*L` and `p₁₃^*L + p₂₃^*L` agree on the generic fibre and along the zero section | biadditive by the kernel statement | none |
| §3.4 (b) step (5) | rank `n` | `h = ⟨ , ⟩/log p`, `r = Reg/(log p)^n` | positive, rational | none |
| §3.5 (bound) | twist by a vertical class | a class trivial on the generic fibre of the closure of the graph acquires a section after a twist from `X`; no properness or normality of the closure is used | true | none |
| §3.6 | `n = 0` on `E₀ × E₀ → E₀`; `E₀ × 𝕋_p` | diagonal of infinite order; sections `E₀(𝔽_p)` | `n ≥ 1` needed, stated | none |
| AbelianVarietiesOverFiniteFields §1.9 | norm-one torus; `E`; `ℤ/2` | `φ = −1`: root `−1/q`, counts `q^r − (−1)^r`; `q⁻¹X²P_E(1/X) = X² − (a/q)X + 1/q`; no polynomial | true | none |
| SchemeAndStackFoundations §3.9 | identity of `Y`; two-component fibre; `ℙ¹ × 𝔾_a` | `N = L`; `O(C₁)` of degree `C₁·C₂ > 0` on `C₂`; `π^*O(1)` nonzero | hypotheses as in the source | none |
| NeronModelsAndSemistableAbelianVarieties §5.8 | `𝔾_m/ℤ_3`, `n = 2`; `𝔾_m/ℤ_2`; `𝔽_3[ε]` | `{±1} → {1, 2}` bijective; `{±1} → {1}`; `0 → 0` | true; `n` invertible needed | none |
| NeronModelsAndSemistableAbelianVarieties §5.9 | split, nonsplit, additive, good | `1 − T`, `1 + T`, `1`, `(1 − ᾱT)(1 − αT)` | true | none |
| AbelianSchemesAndArithmeticModuli §A4.15 | pull-back of the torsor `[n]` | pull-back twists the action by `σ_*`, push-out along `χ` becomes push-out along `χ ∘ σ_*⁻¹` | contragredient action as stated | none |
| HeightsRationalPointsAndObstructions §1.20 | `ĥ_L(x) = 1` over `𝔽_4`; twist by `O(v)` | `ĥ_L(2x) − 2 = 2`, `[2]^*L − 2L = 2L`; `log q_v` | true | none |

**Sources.** Read at their locators: MilneADT, Chapter III, Proposition 9.2 (the exact sequence that
starts with the sections of the identity component; its page is the one before the page headed 296) and
Appendix C, Proposition C.12 (page headed 323); Conrad06, Theorem 7.1 and Corollary 7.2 (p. 23), Remark
9.9 and Theorem 9.10 (p. 34); EGA4-4, Proposition 21.4.9 (p. 358), Corollaire 21.4.11 (p. 360) and
Corollaire 21.4.13 (p. 361), with the hypotheses the unit states (faithfully flat, quasi-compact or
open, `Y` normal, integral fibres in codimension one); OAI26TCD, §1.2 (p. 2), Definition 13.3 (p. 63),
Lemma 13.7 and its proof (from p. 65), Lemma 13.12 and its proof (p. 70). In OAI26lib: the definitions
`ByCounts`, `poly`, `tr`, `arithPoly`, `Result`, `Available`, `LocalPoly.Gal`, `inertia`, `geomFrob`,
`bar`, `semi`, `H`, `act`, `invSpace`, `IsLocalPoly`, `LocalFactorFacts`, `LocalFactors`, `Base.absDeg`,
`IsHeight`, `HeightWitness`, `BasisMod`, `IsRegulator`, `WeakMW`, `MWPackage`, `ProperHeights`,
`LocalSetup` say what the README says of them, and the closed terms in
Assembly/BirchSwinnertonDyer.lean take exactly the classes the README lists (seven for the
Frobenius-polynomial hypothesis; the dual, Néron models and that hypothesis for the local factors; six
for the Mordell–Weil package; three for weak Mordell–Weil; three for proper heights; none for the local
setup).

**Supplier additions.** Each unit carries the next free id of its layer on main (AbelianVarietiesOverFiniteFields
Layer 1 ends at 1.8, SchemeAndStackFoundations Layer 3 at 3.8, NeronModelsAndSemistableAbelianVarieties
Layer 5 at 5.7, AbelianSchemesAndArithmeticModuli Layer A4 at A4.14, HeightsRationalPointsAndObstructions
Layer 1 at 1.19), is written in its supplier's notation and generality, carries a needs line and no
record line, and cites sources only at locators this README gives. None of the six statements was found
on main or at an open head (searched by object: the kernel of restriction to the generic fibre, the
torsion of a smooth group over a henselian ring, the inertia invariants through the identity component,
the Frobenius polynomial of a group that is not proper). GroupSchemesOverABase §4.10 on main proves that
`[n]` is étale for a smooth commutative group over a field; the route of the added §5.8 proves it over
the ring from SchemeAndStackFoundations §§3.8 and 4.1, which is sufficient.

**Citations of other roadmaps.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | open head | yes | transport `a ↦ a ∘ Spec σ` |
| 1.6 | AbelianVarietiesOverFiniteFields Layer 1 (its section §1.9) | unit of this package | yes | (a)–(c) |
| 2.1 | SchemeAndStackFoundations §0.14 | main | yes | idempotents of integral algebras over a henselian pair |
| 2.2 | NeronModelsAndHeights (its sections §§2.2 and 3.4) | open head (pull request 9780) | yes | §2.2 (a) `c_v`, (b) (4); §3.4 (c) volume; form of the citation: R01 |
| 2.2 | AbelianDualityAndLifting (its section §2.4) | package on the board (its own pull request) | yes | existence, isogenous, injective rows, torsion, multiplication |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | (b) representing |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | (b) `Ô_v` complete, `loc_v` |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2 | main | yes | identity component; projection faithfully flat with kernel `G⁰` |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 5 (its section §5.8) | unit of this package | yes | henselian local ring, smooth group |
| 2.2 | ReductiveGroupsPartII §RG2.3.7 | main | yes | (c), smooth terms, connected kernel |
| 2.2 | SchemeAndStackFoundations §§0.14, 2.1 and 2.11 | main | yes | henselian lifting; pullback; Kummer sequence |
| 2.2 | EtaleCohomologyFoundations §F.3a | main | yes | inertia as the kernel of specialization |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2 | main | yes | as above; Galois-fixed components |
| 2.7 | NeronModelsAndSemistableAbelianVarieties Layer 5 (its section §5.9) | unit of this package | yes | every reduction type |
| 2.7 | RelativeJacobiansAndIntegralCurveModels §4.1 | main | yes | henselian `R`, finite `k`: `A(K)/A₀(K) ≅ Φ(k)` |
| 2.7 | ArithmeticGaloisRepresentations §6.3 | main | yes | **Local Euler factors**, `H¹_ℓ = V_ℓA^∨`, geometric Frobenius |
| 2.8 | AbelianDualityAndLifting (its section §2.4) | package on the board | yes | through §2.2 (d) |
| 2.8 | AbelianSchemesAndArithmeticModuli Layer A4 (its section §A4.15) | unit of this package | yes | (2), (3) |
| 2.8 | ArithmeticGaloisRepresentations §6.3 | main | yes | as above |
| 2.8 | NeronModelsAndSemistableAbelianVarieties §5.6 | main | yes | integer coefficients independent of `ℓ` |
| 2.8 | EtaleCohomologyFoundations §F.3a | main | yes | as above |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | `deg B`, `deg v` |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | dual triples |
| 3.4 | NeronModelsAndHeights (its sections §§2.2 and 2.3) | open head (pull request 9780) | yes | §2.3 (c): every clause but the first for `N⁰`; C01 on the wording of (b) (2); R01 on the form |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | open head | yes | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §2.1 | main | yes | open identity model over a Dedekind base |
| 3.4 | SchemeAndStackFoundations §3.4 | main | yes | `classGroup_picard_locallyFactorial` |
| 3.4 | SchemeAndStackFoundations Layer 3 (its section §3.9) | unit of this package | yes | the "in particular" clause; N01 |
| 3.4 | HeightsRationalPointsAndObstructions §5.13b | main | yes | `E` finitely generated over its prime field, any characteristic |
| 3.4 | HeightsRationalPointsAndObstructions Layer 1 (its section §1.20) | unit of this package | yes | (a), (b), (d) |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.4 | open head | yes | (b) `log q` times the form of §0.21, (c) nondegenerate modulo torsion, (d) `Reg ≠ 0`; that section cites no roadmap of this family |
| 3.5 | NeronModelsAndHeights (its sections §§2.2 and 2.3) | open head (pull request 9780) | yes | R01 on the form |
| 3.5 | HeightsRationalPointsAndObstructions §0.34 | main | yes | model heights are Weil heights |
| 3.5 | HeightsRationalPointsAndObstructions Layer 1 (its section §1.20) | unit of this package | yes | (c) |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | |
| 3.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | abelian schemes are Néron models |
| 3.6 | HeightsRationalPointsAndObstructions §5.13b | main | yes | |
| AbelianVarietiesOverFiniteFields §1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | main | yes | commutative case for every smooth connected group over a perfect field |
| AbelianVarietiesOverFiniteFields §1.9 | ReductiveGroupsPartII §RG2.3.7 | main | yes | (b), (c) |
| AbelianVarietiesOverFiniteFields §1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | main | yes | affine space as a scheme, over a perfect field |
| AbelianVarietiesOverFiniteFields §1.9 | AdelicAlgebraicGroups §2.4 | main | yes | `#T(𝔽_q) = |det(F* − 1)|`, under "Orders of connected reductive groups over finite fields" |
| AbelianVarietiesOverFiniteFields §1.9 | WeightsInEtaleCohomology §2.1 | main | yes | geometric Frobenius is `π_A⁻¹` on `V_ℓ A`; that roadmap does not cite the supplier |
| NeronModelsAndSemistableAbelianVarieties §5.8 | SchemeAndStackFoundations §§0.14, 3.8 and 4.1 | main | yes | `invariant_differentials`; étale iff formally étale, torsors of lifts |
| NeronModelsAndSemistableAbelianVarieties §5.9 | ArithmeticGaloisRepresentations §6.3 **Local Euler factors** | main | yes | |
| NeronModelsAndSemistableAbelianVarieties §5.9 | AbelianSchemesAndArithmeticModuli §A4.1 | main | yes | Tate module with its Galois action and pairings |
| AbelianSchemesAndArithmeticModuli §A4.15 | EtaleCohomologyFoundations §F.0.4 | main | yes | equivalence of étale sites along a universal homeomorphism |
| HeightsRationalPointsAndObstructions §1.20 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3 | main | yes | Poincaré bundle; Mumford map |
| HeightsRationalPointsAndObstructions §1.20 | NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8, 1.9, 2.1, 2.2 | main | yes | |
| HeightsRationalPointsAndObstructions §1.20 | SchemeAndStackFoundations §3.4 | main | yes | |
| HeightsRationalPointsAndObstructions §1.20 | SchemeAndStackFoundations Layer 3 (its section on Picard groups of faithfully flat families) | unit of this package | yes | cited by title |
| contracts | TwistedBundlesAndHermitianPencils Conventions (i) | main | yes | cohomology on the small étale site |
| contracts | NeronModelsAndSemistableAbelianVarieties §2.10 | open head (added there by NeronModelsAndHeights) | yes | finite index, used through NeronModelsAndHeights §2.3 (c) |

**Dependency check** (output):

```
depcheck: 161 roadmaps, 1051 edges, 0 problem(s)
```

**Section check** (output, the README as submitted):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (pull request 8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (pull request 8015 at a9f7fc6)
sections: 0 finding(s) against d0da00863ba7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

With the three needs lines of R01 in the exact form, the first line also names NeronModelsAndHeights
(pull request 9780 at 9bc9937) and the second is unchanged.

**Policy.** The pull request changes only the package folder; the six units and their records are the
supplier additions. No gap, no pull-request number, no process narrative, no machine path, no line
number of a text extraction in the README, the docstrings or the units; no `lemma`, `set_option`,
`#eval` or sorry'd data; every target has a locator or a complete route.

**Ownership.** NeronModelsAndHeights, AbelianDualityAndLifting and the three roadmaps of
DivisorClassesOnSurfacesOverFiniteFields are earlier in the merge order, and none of them cites this
roadmap as a supplier. What DivisorClassesOnSurfacesOverFiniteFields §§4.3–4.5 and 10.4 already state
(finite generation, nondegeneracy, `Reg ≠ 0`, `c_v ≥ 1`, the setup at every place, the identification of
its families of local polynomials) is cited, and the sections kept beside them (§2.2 (c) and (g), §2.8,
§3.4 (b)) are about the predicates of this roadmap, as the scope section says.

Filed text: 5 sections compared (§§1–5 of board issue 45399, with the seven statements written under the needs of its §1); departures: none. Addition (4) and the second half of clause (d) of addition (5) are carried as citations of sections that state them (RelativeJacobiansAndIntegralCurveModels §4.1 with NeronModelsAndSemistableAbelianVarieties §2.2; DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)–(d)), and I checked that those sections state them; the statuses T1, T2, "a hypothesis" and "proved in the collection's Lean development" stand where the filed text has them, and §§1.6, 2.1, 2.7 and 3.6 are additions beside the filed statements, not replacements.

Source independence: 12 passages compared with 4 sources (OAI26lib in six files, OAI26TCD, EGA4-4, MilneADT), none shared beyond what a statement forces (longest common run 7 words, OAI26TCD line 74); largest share OAI26lib, 17 of 25 locator citations; contents compared with the folders of OAI26lib under FunctionFieldBSD: independent (the three layers meet three of its folders, in an order the needs line of §2.2 forces, and §§1.6, 2.1, 2.7, 2.8 and 3.6 have no file there).

Research link: The headline statements are the Frobenius-polynomial, local-factor and Mordell–Weil classes from which OAI26lib (OpenAI, 2026) derives the Birch–Swinnerton-Dyer formula over global function fields once one primary part of Ш is finite, a reduction that OAI26TCD (§1.2, p. 2) attributes to Kato and Trihan; rests on the README's Summary and on OAI26TCD, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the notions of OAI26lib (fitted polynomials, local polynomials, heights on all good models). Field: arithmetic geometry. No source author matches the pull request's author. Fit: the pinned Tau Ceti has Néron models, line-bundle classes and Tate modules.

## Not verifiable

- The pagination of MilneADT: pp. 295 and 323 are the numbers printed in the author's online text, which
  is what I read; whether the printed second edition carries the same numbers I could not check. The
  README says so for Conrad06 ("in the pagination of the author's preprint") and not for this book.
- The venue of Conrad06 (Enseign. Math. 52, 2006) was read from the README, not from the journal's page.
- That each closed term of the formal library compiles: the files were read as text, nothing was built
  (the filed text says the same).
- AbelianDualityAndLifting was read at the head of its package on the board, not in a roadmap folder; its
  section numbers may change before it reaches the roadmap repository.

## Source issues

- none

## For the human reviewers

- Licence: `IsFittedToCounts`, `IsHeight`, `IsHeightWitness`, `IsRegulator`, `absDeg` and `InvertsPowOnResidues` in `Suggested.lean` follow, clause by clause, `ByCounts`, `IsHeight`, `HeightWitness`, `IsRegulator`, `Base.absDeg` and `residueAction` of github.com/openai/math (lean/OAI/AlgebraicGeometry/FunctionFieldBSD), which the filed text says is under Apache 2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "54dc21870bfaecc2c4cc7940845e4c65849bb422", "job": "RT-NeronModelsAndHeightsPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
