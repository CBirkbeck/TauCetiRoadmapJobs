<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41400#issuecomment-7922599346 -->
Red team round 1 pass b (claude) of f12922e

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Published mathematics: the headline targets 7.2, 8.1, 9.1–9.3 and 9.4(c) are carried only by OAI26lib, an unrefereed, machine-written Lean repository (openai/math, folder lean/OAI). Decision 1 names that repository and describes it as tensor geometry and what is built on it; the 39 cited modules import nothing of that subject, so its cover is in doubt. Field: algebraic geometry. Refereed: only (RS)k, Jannsen, Annals of Mathematics 183 (2016), read as arXiv v2, venue as the README gives it.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 9 passages compared with 3 sources, none shared beyond statements the mathematics forces; largest share OAI26lib, 44 of 55 source mentions; contents compared with OAI26lib's arrangement in folders (the 39 cited modules): independent. Layer 5 gathers seven modules of two folders, Layer 6 four others, eight statements are moved to suppliers, and the order of Layers 3 to 9 is forced by the needs (5 needs 3 and 4; 6 needs 3 and 5; 7 needs 5 and 6; 8 needs 2; 9 needs 8).

**Research link:** (RS)_k of 9.4 is the resolution hypothesis of Jannsen (2009, published 2016), Definition 4.18, under which his Theorem 4.19 on Kato complexes is proved; LogicAndDefinabilityInNumberTheoryPartII assumes it over 𝔽₂. Rests on Jan16, read, and on the README's Downstream consumers.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of the unit on fractional colons cites a Tau Ceti lemma about colons of ideals inside the ring, which is not the colon the unit is about

   An implementer who follows the route of clause (a) in `additions/colons-localisation-factorial.md` (the unit for IntegralClosureOfIdealsAndReductionsPartII §10.4, line 11: "for an ideal `M` this is Tau Ceti's `IsLocalization.map_colon`") looks for the ideal case in the library and does not find it. The declaration, in `TauCeti/RingTheory/Localization/Colon.lean`, reads `(I.colon (J : Set R)).map (algebraMap R S) = (I.map (algebraMap R S)).colon (J.map (algebraMap R S) : Set S)` for ideals `I`, `J` of `R` with `J` finitely generated: it is the colon `{r ∈ R : r·J ⊆ I}` taken inside the ring. The unit's colon is `(A : M) = {x ∈ K : x·M ⊆ A}`, taken in the fraction field. For `A = k[x]` and the ideal `M = (x)`, the unit's colon is `x⁻¹·A`, while the library's colon with `I = A` is `A` and its statement reads `S⁻¹A = S⁻¹A`. So the sentence is false as written, and the entry "Tau Ceti `IsLocalization.map_colon`" on the unit's *Needs:* line names a declaration the unit does not use. The argument that follows in the same route (a common `s ∈ S` for finitely many generators) proves (a) in full and needs nothing from the library. Smallest repair: delete the sentence "for an ideal `M` this is Tau Ceti's `IsLocalization.map_colon`. In general" so that the route starts at "`⊆` is clear", and delete the declaration from the *Needs:* line; or keep it as a remark that says what it is ("the same statement for colons of ideals inside `A` is Tau Ceti's …"). Tested on `A = k[x]`, `M = (x)`, `S = {xⁿ}`: both sides of (a) are `k[x, x⁻¹]`, by the generator argument alone.

2. **F02** (P2) Three items of the filed text are not carried

   The filed text is the specification, and each of these is absent from the package although no stated result becomes false.

   1. *A clause of the filed addition on points of a blow-up.* The filed text (board issue 40622, §5, Needs, the addition to LocalUniformization §2.1) ends its list with: if `M ⊆ A` and `M·R = R` for a point `R`, then `R` is a localisation of `A`. The unit `additions/blowup-points-of-submodules.md` has clauses (a)–(e) and not this one. The source has it as a lemma of its own (OAI26lib, AG/Blowup/LocalRings.lean: `IsPoint.localizationOf_of_unit`, extraction line 176). The package uses it without a statement: the Checks of 4.2 (line 298) and 5.6 (line 477) say that the blow-up points of `A` over `A` "are the local localisations of `A`". Repair: add clause (f) to the unit, with its two lines: by (a), `R·M = R·g` with `g ∈ M ⊆ A` a unit of `R`, so `g ∉ 𝔭 = m_R ∩ A`, `A[M/g] ⊆ A_𝔭 ⊆ R`, and an element of `A[M/g]` that is a unit of `R` is a unit of `A_𝔭` because `R` dominates `A_𝔭`; so `R = A_𝔭`. Tested on `A = k[x]`, `M = A`: the points are the `k[x]_𝔭`.
   2. *The filed form of the stability statement.* The filed text (board issue 40622, §8, Needs, the addition to IntegralClosureOfIdealsAndReductionsPartII §6.6, clause (a)) states: there is `N` such that, for `d ≥ N` and `x ∈ A`, if every member `g` of some generating set of `𝔦` has `gᵐ·x ∈ 𝔦^(d+m)` for some `m`, then `x ∈ 𝔦^d`. The unit `additions/stable-large-powers.md` states instead the colon form `(𝔦^(d+m) : 𝔦^m) = 𝔦^d`, and the filed form appears only inside the route of (b) (the count of `s(m − 1) + 1` generators). The README's contract bullet (line 916) cites for this unit the source theorem `eventually_mem_pow_of_generators`, whose statement is the filed form (OAI26lib, RingTheory/IdealClosure.lean, extraction lines 178–181), not the colon form. The colon form is the more general statement and stays; the filed one is to stand beside it. Repair: add to the unit a clause "(a′) for `A` a Noetherian domain, `𝔦 ≠ 0`, `d ≥ N` and `x ∈ A`: if every member `g` of a generating set of `𝔦` has `gᵐ·x ∈ 𝔦^(d+m)` for some `m`, then `x ∈ 𝔦^d`", said to follow from (a) by the generator count now in the route of (b), and let (b) cite it.
   3. *The comparison with the one-blow-up statement in characteristic zero.* The filed text (board issue 40622, §12(e)) cites ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5, 6.2 and 7.15, and says of §7.15 that it includes a form with one blow-up, whose centre avoids the locus where the pair is already strictly monomial and whose monomial conclusion is étale-local. "Nearby objects" (README line 854) cites only §§6.1 and 6.2; §7.15 is not mentioned anywhere in the README, and it is the nearest statement on main to (R)_k (all four sections exist on main: lines 764, 814, 866 and 1141 of that README). Repair: one sentence in "Nearby objects" carrying the filed comparison with §7.15, and the section numbers §§5.1 and 5.5 after "an invariant chooses the centres, and canonicity glues them".

**Summary.** Possibly out of scope: the headline targets are carried only by an unrefereed Lean repository, and it is doubtful that maintainers' decision 1 covers this part of it. Two findings (both P2), six small corrections and three format notes. The mathematics of the 25 targets and of the eight supplier units held up under the adversarial pass; the two findings are a pinned lemma cited for a statement it does not make, and three items of the filed text that the package does not carry.

## C01 — A Part II is described in the present tense although no such roadmap exists

"Downstream consumers" (line 808) says that ResolutionInPositiveCharacteristicPartII "has GAR_k … as its subject". That name is on main nowhere, is not an open pull request and is not a package on the board (the board has packages for this roadmap and for DivisorClassesOnSurfacesOverFiniteFields only). Say that it is planned, as the Scope section already does for GAR_k, and that nothing on main or open proves GAR_k.

## C02 — The claim that (R)_k is open above dimension three has no source

The Summary (line 3) and "Nearby objects" (line 857) say that in dimension above three the statement "is not known in the published literature". The filed text says only that a search of the tree finds it as a hypothesis. Either cite a source for the state of the literature, or say what was checked: that no roadmap on main states it except as a hypothesis, and that Jan16 (after Definition 4.18) records resolution as known in characteristic zero only.

## C03 — The source's strongly quasi-projective morphisms are not compared with the H-quasi-projective ones

Conventions (line 36) identify the source's strongly projective morphisms with clause (e) of the H-projective unit. The filed consequences (g) and (h) (board issue 40622, §4) use the source's strongly quasi-projective morphisms, "`(f, g)` an immersion and `f` quasi-compact", and 9.3(b), 9.4(a) and 9.4(c) state them with a quasi-compact immersion into ℙⁿ_S. The two agree (ℙⁿ_S → S is separated and quasi-compact, so `(f, g)` is quasi-compact exactly when `f` is; for `I = ∅` both force `X = ∅`), but nothing says so. One sentence in clause (e) of `additions/h-projective-morphisms.md`, or in Conventions, would close it.

## C04 — The hypothesis that R′ is Noetherian in 1.1 is implied by the others

In 1.1 (line 50), `φ : R → R′` has the right inverse `ε`, so `φ` is surjective and `R′` is a quotient of the Noetherian ring `R`. The route never uses the hypothesis, and step 8 of 5.5 (line 454) spends a clause establishing it. It can be dropped from the statement, or kept with the remark that it is automatic.

## C05 — The remark after 2.2 narrows the filed statement to Noetherian X

The filed text (board issue 40622, §9(c)) states the properties of the blow-up for `X` integral and locally Noetherian. The paragraph after the route of 2.2 (line 115) says "For X integral and Noetherian". The three Tau Ceti declarations it cites ask less: `isIntegral_blowup` needs `X` integral and `V(I) ≠ X`, `isProper_blowupToBase_of_isLocallyNoetherian` needs `X` locally Noetherian, and `isIso_blowupToBase_restrict_compl_support` has no hypothesis. Write "locally Noetherian".

## C06 — The two adders of SchemeAndStackFoundations §0.32

The open revision of SchemeAndStackFoundations (pull request 4629 of the roadmap repository) adds a §0.32 of its own, on another subject, and this package adds §0.32 too. The second to merge renumbers its addition and its citations.

## N01 — Declarations of Layers 8 and 9 stand under the Layer 2 heading of the Lean file

`IsHProjective`, `IsHQuasiProjective`, `ResolutionByProjectiveModifications` and `ResolutionHypothesis` (`Suggested.lean`, lines 161–193) are under `## Layer 2`, and the heading of Layer 1 names integral closure, which the README has in Layer 2. A reader matching the file to the README by layer is misled; a second section comment would do.

## N02 — Wording that describes how the text was made

"it was read as text; nothing in it was built" (line 36), "that was not built here" (line 860) and "this roadmap adds" (eight places from line 826 on) describe the making of the roadmap, and the last will be out of date once the units are sections of the suppliers. "Not built" is better said of the source ("no build of it is relied on").

## N03 — The *Needs:* lines cite a supplier layer where one section is used

Eighteen *Needs:* lines cite "SchemeAndStackFoundations Layer 4 (monomial ideals along SNC)" and the like; the exact sections stand in Conventions and in the Dependencies paragraphs. The earlier report gives the reason (the sections do not exist on main until the units are applied). When they do, the lines should read §4.26, §0.32, §0.5, §2.6, §§6.8, 6.9, §10.4 and §2.9.

## Verified sound

Counts: 35 declarations of `Suggested.lean` read (23 definitions, 12 theorems) and compared with their elaborated types; 25 README targets read; 8 supplier units read in full; 120 locators verified (112 declarations of OAI26lib in 39 modules, each found in the module the README names; Jan16 Definition 4.18 at its printed pages 39–40; the 7 Stacks tags); 88 Checks read (65 in the README, 23 in the units), those with a value to compute recomputed in the table below; 17 sibling citations checked; 91 library names looked up at the pins, 53 of them opened and their hypotheses read.

Dependency check, output: `depcheck: 66 roadmaps, 236 edges, 0 problem(s)`.
Section check, output: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Headline theorems (from the Summary): the reduction 7.2; 8.1; the consequences 9.1(a), 9.1(b), 9.2(a), 9.2(c), 9.3(a), 9.3(b), 9.4(c) of (R₀)_k; 9.4(a) and 9.4(b) of (R)_k. All eleven are stated in `Suggested.lean`; 9.2(b) is the case `S = Spec K` of 9.2(a) and is named in the docstring as not restated. Padding, by the one-tactic probe read against the definitions and the pinned library: none. `isReesChartBlowup_iff` needs the universal property and a gluing argument; no theorem restates a definition, mirrors a Check or treats a boundary case; no `set_option`, no `sorry` in a definition body, no `lemma`.

Lean against README. Definitions: `IsIntegralOverIdeal` (coefficient of `Xⁱ` in `I^(deg − i)`; for `i ≥ deg` the exponent is 0, so the leading coefficient is unconstrained: agrees with IntegralClosureOfIdealsAndReductions, Conventions); `IsMonomialIdeal` (any local ring, `n = 0` gives `⊤`); `IsReesChartBlowup` (same square as Tau Ceti `isPullback_blowupChart`); `HasSNCMarks` (clause (d) of the SNC unit; equivalent to SNC(D, M) on regular Noetherian `Y`, and the `Y` of LR is Noetherian); `IsLogResolution` and `LogResolutionByOneBlowup` (ten clauses, clause for clause with 2.3; `B` a `Finset`); `IsHProjective`, `IsHQuasiProjective` (product over `Spec ℤ` with `Proj` of `MvPolynomial (Fin (n+1)) (ULift ℤ)`); `ResolutionByProjectiveModifications` (8.1); `ResolutionHypothesis` (9.4; affine and smooth gives finite type; `U = ∅` is met by `X = ∅`); the ten definitions of Layers 3–4 (spans over a `Subalgebra`, `1 : Submodule R K` is `R`; `IsBlowupPoint` begins with `span A M ≠ ⊥`); `GAR` (`K`, `J` in the universe of `k`). Theorems: binders and conclusions agree with 7.2, 8.1, 9.1–9.4; `IsPullback i (𝟙 X) f j` and `IsPullback i f p g` have the sides of the README's squares; `[PerfectField k]` is in every theorem's own signature. No section binder lost.

Adversarial pass (instances, values on each side, result):

| statement | instances tried | values | result |
|---|---|---|---|
| 1.1 | cusp `k[t², t³] ⊆ k[t]_(t)` (no retraction); `𝔞 = R′`; exponents `Σᵢ eᵢaᵢⱼ = eⱼ`, `Σⱼ aᵢⱼ ≥ 1` | `m′R = (t²)` monomial, `m′` needs 2 generators; `n = 0`; sum over `j` forces every row sum 1 | true; hypothesis "Noetherian" redundant (C04) |
| 2.1 | `(x², y²)`; `(x, y)ⁿ` | `(xy)² = x²y² ∈ I²`, `xy ∉ I`; order `≥ n` | true |
| 2.2(a),(b) | `I = ⊤`; `I = 0`; `X = ∅`; `T = k[x,y]_(x,y)`, `T = k[x, y/x]_(x, y/x)` | `Proj R[t] = Spec R`; Proj empty, lift fails while `0` is principal; vacuous both sides; `(x, y)T` not principal, `(x)` principal | true; `I(U) ≠ 0` needed in (b) and present |
| 2.3 | regular `X`, `a = ⊤`; `y² = x^p − t` over `𝔽_p(t)`; cusp | witness `I = ⊤`; regular, both partials vanish at `y = 0`, so `U` not smooth; `(t², t³)ⁿ` = order `≥ 2n` (checked: `t^(2n+1) = t^(2n−2)·t³`, `t^(3n+1) = t^(2n)·t^(n+1)`) | true |
| 3.1 | `M = 0`; `k[x]`, `M = span{x, x² + 1}`; `N = 0` in (b) | principal, not a unit; `(x, x²+1) = (1)`, `bx² + ax + b` constant only for `a = b = 0`; `0` principal | true |
| 3.2 | `k[x]_(x) ⊆ k(x)`; `k[t², t³] ⊆ k[t]_(t)` | `x` unit above, not below; `t ∉ A_𝔭` | true |
| 3.3 | perfect `k`; `𝔽_p(t)` curve; cusp with `I = a`, `I = At²`; `M = 0` | Tau Ceti lemmas need `EssFiniteType` and formally smooth residue field, both supplied; base change gives `y² = (x − s)^p`, not regular; charts `k[t]`, `k[t, t⁻¹]`; chart `A` itself; no points | true |
| 4.1, 4.2 | `J = ∅`; `(x + y²)`; `a = A`; origin of the plane; cusp | one degree; component `x` missing; points are the `A_𝔭`; `a = (x)` in `k[x, y/x]` | true |
| 5.1 | `ℙ¹`; `(k[x], k[x², x³])`; `(x·k[x], (x⁻¹ − 1)·k[x⁻¹])` | join `k[x, x⁻¹]`; `k[x]_(x)` not a localisation of the cusp; `(1)` against a proper ideal | true |
| 5.2 | `ℙ¹` with `V = span{1, x}`, `span{1, y}` | `D₀₁ = x·k[x]`, `F₀₁ = x⁻¹·k[x]`, product `k[x]`; `D_ii = F_ii = A_i` | true |
| 5.3–5.5 | one chart; clearing `x²·k[x]`; `H = xB`; the lift at the origin | `B = A[at_*][t₀, t₀′]`, `S·b = S·ε(a)`; `xⁿ ∈ (x²)` iff `n ≥ 2`; centres `x²k[x]` (exponent 1) and `xk[x]` (exponent 0) | true |
| 5.6 | unit marking; cusp with `a = A`; exponent 0 | `I = A`; `A_m` a non-regular blow-up point; `I⁰ = k` loses the support | true |
| 6.1–6.3 | `ℙ¹`; doubled line; `{0}`, `{0, ∞}`; a point off the centre | two centres of `k[x]_(x)`; markings compatible over `k[x, x⁻¹]`; chart at a unit | true |
| 7.1, 7.2 | `B = ∅`, `X` regular; `a = (x, y)` with `B = {(x, y²)}`, `{(x)}` | `c = ⊤`; `c = (x², xy, y³)`, `V(c) = {0}`; `c = (x², xy)`, `V(c) = V(x)` | true |
| 8.1 | `U = X`; projective cuspidal cubic | `a = ⊤`; blow-up of the point is `ℙ¹` (charts `k[t]`, `k[t, t⁻¹]`) | true |
| 8.2 | identity of `ℙ¹`; conic; `n = 0`; `I = ∅` | `O(1)`, and `O` gives a constant map; `O(2)`; `O_X`; `X = ∅` | true |
| 9.1 | smooth `X`; `X = ∅` in (b) | `U = X`; empty square | true |
| 9.2 | `g = id`; origin of `𝔸¹`; `ℙ¹ × ℙ¹`; `B = Spec k`; `𝔽_{p²}(t)` | image `𝔸¹` against empty; `2 = 1 + 1`; `K = k` forces `dim Y = dim X`; idempotent in `𝔽_{p²} ⊗ 𝔽_{p²}` | true; flat monomorphism from a field hits the generic point only |
| 9.3 | `K = k`; cusp with `R = k[[t]]` | `ℙ⁰`; `(f, [1 : t])` is a graph followed by an open immersion, proper, so closed | true |
| 9.4 | projective `X`; regular `X`; `𝔸¹`, torus; `U = ∅`; `U` disconnected | `a = ⊤`; boundary `{∞}`, `{0, ∞}`; `X = ∅`; finite sum of pieces | true; agrees with Jan16, Definition 4.18 |
| unit §0.32 | squaring map; closed point | not onto; not injective | true |
| unit §4.26 | `(y² − x³)`, `xy(x + y)`; `𝔸²` with `(x²y)`, `(x, y)`; `𝔸¹`, `D = {0, 1}`; infinite `M` in (d); a component `⊤`; two equal components | not monomial; SNC holds, fails; one `V` serves all of `M` because the datum is finite; exponent is the order at the generic point of `Dᵢ`; equal components are not transverse (codimension 1, not 2) | true |
| unit §0.5 | `ℙ¹`; doubled line | one centre; two | true |
| unit §2.6 | plane; valuation ring of the order valuation; `M²` | charts; dimension 1 against 2; `k[x, y/x]` | true; one filed clause missing (R02) |
| unit §6.8 | `(x, y)`; `g = (1 + x)⁻¹` | degree 2 part `(x, y)²t²`; `R[Mt] = R[gt]` | true |
| unit §6.9 | `k[ε]`; `(x², y²)`; chart of `(x, y)` at `x²` | `(0 : ε) = (ε) ≠ 0`; `x^(2d−1)y` integral, not in `𝔦^d`; `k[x, x⁻¹, y]`; route: `H_n = 0` for `n ≥ D + c`, Artin–Rees shift `c′` | true; filed form missing (R02) |
| unit §10.4 | `M = y⁻¹(x, y)`; quadric cone; `M = (x) ⊂ k[x]` | `yA`; `(z : y) = 𝔭`, not principal; `x⁻¹A` against the library's `A` | statements true; route sentence false (R01) |
| unit §2.9 | sum of the `ℙⁿ_k`; `𝔸¹`; `I = ∅` | projective, not H-projective; not proper; `X = ∅` | true |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 2.3, 3.3, 7.1, 7.2, 9.4 | SchemeAndStackFoundations Layer 4 (§4.26) | unit in the package; Layer 4 on main ends at §4.25 | yes | monomial ideals, SNC(D, M), clauses (a)–(d) |
| 9.1, 9.2 | SchemeAndStackFoundations Layer 0 (§0.32) | unit in the package; Layer 0 on main ends at §0.31 | yes | see C06 |
| 9.2 | SchemeAndStackFoundations §0.8 | main | yes | `flat_over_dedekind`: reduced, components dominant, Dedekind base |
| 9.2 | SchemeAndStackFoundations §4.9 | main | yes | `f_*O = O` gives geometrically connected fibres, proper, Noetherian |
| 2.1 | IntegralClosureOfIdealsAndReductions §1.1 | main | yes | the definition is in that roadmap's Conventions; §1.1 proves the closure is an ideal |
| 2.1, 7.1 | IntegralClosureOfIdealsAndReductionsPartII §5.2 | main | yes | closure commutes with localisation; closedness is local |
| 5.3 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 (§6.8) | unit; Layer 6 on main ends at §6.7 | yes | grading and polynomial form |
| 5.6 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 (§6.9) | unit | yes | clause (b) |
| 5.2 | IntegralClosureOfIdealsAndReductionsPartII Layer 10 (§10.4) | unit; Layer 10 on main ends at §10.3 | yes | clauses (a), (b); route: R01 |
| 6.1, 6.2, 6.3, 7.1 | LocalUniformization Layer 0 (§0.5) | unit; Layer 0 on main ends at §0.4 | yes | clauses (a)–(c) |
| 3.3, 5.5, 5.6, 6.3, 7.1 | LocalUniformization Layer 2 (§2.6) | unit; Layer 2 on main ends at §2.5 | yes | clauses (a)–(e) |
| 8.1, 9.1, 9.2, 9.3, 9.4 | StableReduction Layer 2 (§2.9) | unit; Layer 2 on main ends at §2.8 | yes | clauses (a)–(e) |
| 8.2 | StableReduction §2.5 | main | yes | relative Proj, base change with twisting sheaves, affine base |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.1 | main | yes | `P_S(E)`, `O(1)`, base change |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | relative very ampleness by an immersion into `P_S(E)`; its *Needs:* names StableReduction Layer 2, so 8.2 cannot move into §2.9 |
| unit §6.8 | IntegralClosureOfIdealsAndReductionsPartII §6.3 | main | yes | clause (b), multi-Rees algebras of ideals |
| units §0.5, §2.6, §4.26, §2.9, §6.9 | LocalUniformization §§0.1, 2.1; SchemeAndStackFoundations §4.17; StableReduction §2.5; IntegralClosureOfIdealsAndReductions §1.1 | main | yes | each in the unit's own supplier |

Neighbours named in prose, opened on main: AdicCoefficientsAndComparisonsPartII §§0.11 and 0.12; LogicAndDefinabilityInNumberTheoryPartII (its Conventions define RS(𝔽₂) by Jannsen's Definition 4.18, as 9.4 does); ResolutionOfSingularitiesCharacteristicZero §§6.1 and 6.2; SchemeAndStackFoundations §4.19; WeightedResolutionCharacteristicZero. DivisorClassesOnSurfacesOverFiniteFields is a package on the board and is called planned.

Ownership. Searched by object, on main and at the open heads: H-projective morphisms, blow-up points, centres of local subrings, multi-Rees algebras, colon stability of powers, integrally closed ideal sheaves, flat monomorphisms and local rings, log resolution with marked ideals. No other owner; the Mathlib file on flat monomorphisms has only the two lemmas the unit builds on. No declaration of `Suggested.lean` has the qualified name of a declaration of another roadmap (`IsIntegralOverIdeal` has the body of the supplier's, in this roadmap's namespace).

Filed text: 13 sections compared; departures: R02 (three items: §5 Needs, §8 Needs, §12(e)); small corrections C03 (§2(a)) and C05 (§9(c)).

| filed section | where | status |
|---|---|---|
| §1 | 2.1–2.3; unit §4.26; 2.3 Checks | reworded; the blow-up is Tau Ceti's, with 2.2(a) |
| §2 | unit §2.9; 8.2; Conventions | moved; quasi-projective form: C03 |
| §3 | 8.1; twist theorem cited: Tau Ceti | reworded |
| §4(a)–(h) | 9.1(a), 9.1(b), 9.2(a), 9.2(b), 9.2(c), 9.3(a), 9.4(c), 9.3(b) | reworded |
| §5 | 3.1–3.3, 4.1, 5.1; unit §2.6 | moved; one clause of the addition: R02 |
| §6 | 4.2 | same; status carried in "Comparison with the source" |
| §7 | 5.2–5.5, 5.6 step 1; units §6.8, §10.4 | reworded |
| §8 | 5.6; unit §6.9 | reworded; clause (a) of the addition: R02 |
| §9 | 6.1–6.3; 2.2; unit §0.5; gluing cited: Tau Ceti | reworded; C05 |
| §10 | 7.1 | same |
| §11 | 7.2; unit §4.26 (c) | same |
| §12 | "Where the characteristic enters"; "Nearby objects" | (a)–(d) carried; (e): R02 |
| §13 | Downstream consumers | moved |

Source independence: 9 passages compared with 3 sources, none shared beyond statements the mathematics forces; largest share OAI26lib, 44 of 55 source mentions; contents compared with OAI26lib's arrangement in folders (the 39 cited modules): independent. Layer 5 gathers seven modules of two folders, Layer 6 four others, eight statements are moved to suppliers, and the order of Layers 3 to 9 is forced by the needs (5 needs 3 and 4; 6 needs 3 and 5; 7 needs 5 and 6; 8 needs 2; 9 needs 8).

Research link: (RS)_k of 9.4 is the resolution hypothesis of Jannsen (2009, published 2016), Definition 4.18, under which his Theorem 4.19 on Kato complexes is proved; LogicAndDefinabilityInNumberTheoryPartII assumes it over 𝔽₂. Rests on Jan16, read, and on the README's Downstream consumers.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the headline targets 7.2, 8.1, 9.1–9.3 and 9.4(c) are carried only by OAI26lib, an unrefereed, machine-written Lean repository (openai/math, folder lean/OAI). Decision 1 names that repository and describes it as tensor geometry and what is built on it; the 39 cited modules import nothing of that subject, so its cover is in doubt. Field: algebraic geometry. Refereed: only (RS)_k, Jannsen, Annals of Mathematics 183 (2016), read as arXiv v2, venue as the README gives it.

## Not verifiable

- GAR_k itself, and the source's closed terms for it and for (R)_k: nothing was built, and no refereed text states them. Every theorem here is an implication, and the implications were checked.
- The venue of Jan16 (Annals of Mathematics 183): read as arXiv v2 only; the publisher's page was not opened.
- Whether a sentence of a supplier's README reserves or cites one of the eight new ids: left to the placement check; I confirmed only that each id is the next free one of its layer on main.
- Elaboration: I ran no Lean. The comparison of signatures rests on the elaborated type of each declaration of the file as it stands, computed by the worker; nothing in the file changed.
- The eleven routes of Layer 5 were read against the filed routes and the source's declarations, not against the source's proofs line by line.

## Questions for the author

- In 4.2 (line 290) the instances of GAR_k with `J = ∅` are called "the affine case of (R)_k". They give a resolving ideal; the integrally closed powers and the marks `B` come only with step 2 of 5.6 and step 1 of 7.2. Is "the affine case of the principalisation 7.1" meant?

## Source issues

- none

## For the human reviewers

- **Scope.** Headline targets rest on OAI26lib alone (README lines 36, 860, 946). Decision 1 names openai/math with the gloss "tensor geometry and what is built on it"; the cited modules (Resolution, Blowup, CommonField, LocalAlgebra) import none. Does the decision cover them?
- **Scope.** The source claims a closed term for log resolution in every dimension over perfect fields of positive characteristic (`supported_log_resolution`), an open problem in the refereed literature. The roadmap asserts only implications from GAR_k (README lines 3, 846).
- **Scope, personal mathematics.** The source's owner is OpenAI; no author or owner of a cited work matches the pull request's author. 9.4(a) and (b) and the units' clauses §4.26 (b), (d) are derived here and are in no source.
- **Licence.** `Suggested.lean` restates definitions of OAI26lib clause by clause (`IsLogResolution`, `LogResolutionByOneBlowup`, `IsGrading`, `IsFiniteHomogeneousSpan`, `IsSmoothOff`, `Resolves`, `GAR`), and `exists_curve_model` keeps the binder names and order of `curve_model` (FunctionFieldBSD/Resolution/Curve.lean). Apache-2.0; six short lines coincide.
- **Not tested.** Nothing of OAI26lib was built; its statements were read as text in 39 cached modules at the commit the manifest records.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f12922e75f6a69d85eea75b59d750e4fb21b46c2", "job": "RT-ResolutionInPositiveCharacteristic~1b", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x26"} -->
