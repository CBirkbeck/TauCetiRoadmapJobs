<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45761#issuecomment-8084122273 -->
Red team round 2 pass a (claude) of 40786c4

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (6.1 twice, the Layer 6 opening, the self-refinement Check and the docstrings of `ExtensionData` and `SimultaneousRefinement` against OAI26lib lines 39–84 and 282–289; the definition and clause (c) of the unit on graded rings and the countability remark of 1.3 against Tei03 lines 497–520 and 929–934), none shared beyond formulas and one standard fact of under a dozen words; largest share OAI26lib, 46 of the README's 47 source locators; contents compared with OAI26lib through the folders its locators name and the import list of S/Extension.lean: independent (Layers 1, 3, 4, 5 and 8 each draw on two or more of its folders and no layer is one folder). Only S/Extension.lean of OAI26lib is held here, so its other files and its full file listing were not read.

**Research link:** 9.2 derives GAR_k, the statement from which ResolutionInPositiveCharacteristic obtains log resolution by one blow-up over perfect fields of positive characteristic, from two statements of OpenAI's formal library (2026); the unit on graded rings states Teissier's (2003) graded ring of a valuation and its transcendence degree. Rests on the README Summary and Tei03 §2.3, Proposition 3.5.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed), which carries 9.2, 8.3, 2.2 and SR_k (exists_refinement read at its line 286). Field: commutative algebra and algebraic geometry. Personal mathematics: no cited author matches the pull request's author. Fit: built on Tau Ceti's p-bases and Mathlib valuations.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Both findings of round 1 are repaired at this head and the repairs introduced no error. The whole pass was run again: the 36 sections, the worked example, the five supplier units and the 42 declarations were recomputed, and nothing false, unowned or overclaimed was found. Two small corrections and three format notes follow; none blocks.

Source independence: 9 passages compared with 2 sources (6.1 twice, the Layer 6 opening, the self-refinement Check and the docstrings of `ExtensionData` and `SimultaneousRefinement` against OAI26lib lines 39–84 and 282–289; the definition and clause (c) of the unit on graded rings and the countability remark of 1.3 against Tei03 lines 497–520 and 929–934), none shared beyond formulas and one standard fact of under a dozen words; largest share OAI26lib, 46 of the README's 47 source locators; contents compared with OAI26lib through the folders its locators name and the import list of S/Extension.lean: independent (Layers 1, 3, 4, 5 and 8 each draw on two or more of its folders and no layer is one folder). Only S/Extension.lean of OAI26lib is held here, so its other files and its full file listing were not read.

Research link: 9.2 derives GAR_k, the statement from which ResolutionInPositiveCharacteristic obtains log resolution by one blow-up over perfect fields of positive characteristic, from two statements of OpenAI's formal library (2026); the unit on graded rings states Teissier's (2003) graded ring of a valuation and its transcendence degree. Rests on the README Summary and Tei03 §2.3, Proposition 3.5.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed), which carries 9.2, 8.3, 2.2 and SR_k (exists_refinement read at its line 286). Field: commutative algebra and algebraic geometry. Personal mathematics: no cited author matches the pull request's author. Fit: built on Tau Ceti's p-bases and Mathlib valuations.

## Round 1 findings at this head

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a F01 and pass b F01 (P2): SR_k defined for every field, false for imperfect k | repaired | 6.2, line 514: "for a perfect field k and a prime p, *SR_k* is this statement"; the Check *One trivial valuation*, line 523: "Cartier frames of A exist, k being perfect"; the new Check *Perfectness is needed*, line 524, with k = 𝔽_p(u), K = A = k; `Suggested.lean` line 398: `def SimultaneousRefinement (k : Type u) [Field k] [PerfectField k] (p : ℕ) [Fact p.Prime]`. Recomputed: over 𝔽_p(u) a frame needs r = 0 and the empty family a p-basis, that is K = K^p, false; over perfect k the same instance has the frame (∅, 1). |
| the same pattern for RC_k | repaired | 9.1, line 690: "for a perfect field k and a prime p, *RC_k* is the statement of ResolutionInPositiveCharacteristicPartV §7.4"; `Suggested.lean` line 550 carries `[PerfectField k]`. §7.4 at that roadmap's head reads "Let k be a perfect field of prime characteristic p, and K essentially of finite type over k". |
| pass b F02 (P2): clause (g) of the unit *p-bases of rings*, "prescribed freely" does not characterise p-bases | repaired | unit, third bullet of (g): "a finite family is a p-basis exactly when every assignment of values in κ to its members is the restriction of exactly one k-derivation of R into κ". Recomputed on R = k[s, t] localised at (s, t): for (s) the restriction is onto with kernel containing ∂/∂t, so rejected; for (s, t) it is bijective. In general the condition says the family has trdeg_k R members whose differentials are a basis of Ω_(R/k) ⊗ κ; they generate Ω_(R/k) by Nakayama, R is then unramified, finite and purely inseparable over R^p[family], hence equal to it, and p^n spanning monomials of a free R^p-module of rank p^n are a basis. |
| pass a C01, pass b C02: Needs lines cite the five units by layer and title | not applied, and the reason given holds | the nine lines keep "… Layer 5 (its section on graded rings of valuations)" and the like. The section check reads the suppliers as they are on main, where the units are not yet present, so ids on these lines are reported as unresolved; the routes, the Dependencies paragraphs and the contracts carry the ids. Not raised again. |
| pass a C03 | repaired | (g), first bullet: "By clause (c) of the section *p-bases of local rings and regularity over a perfect field*, …"; that clause, read at the open head of ResolutionInPositiveCharacteristicPartV, states the dimension embdim R + trdeg_k κ and the regularity criterion. |
| pass a C04 | repaired | (e): "a p-basis of which the image family of a p-spanning family of k is a subfamily"; the instance k = 𝔽_p[s₁, s₂] → 𝔽_p[s] no longer satisfies the hypothesis (the image family (s, s) is not p-independent). |
| pass a C05 | repaired | Conventions line 36 and Scope line 750 name LocalUniformization §2.6 and SchemeAndStackFoundations §4.26; both sections exist at the open head of ResolutionInPositiveCharacteristic (*Points of the blow-up of a submodule of a field*; *Ideal sheaves monomial along a strict normal crossings support*). |
| pass a C06 | repaired | line 814: "it completes LocalFieldsRamificationPartII §5.7 and DefectOfValuedFields §2.7 for function fields". |
| pass a N01, pass b C03 | repaired | 8.3 needs 4.6 and 6.1; 9.1 needs 7.1, 8.1 and ResolutionInPositiveCharacteristicPartV §§1.2, 2.3 and 7.4. |
| pass a N02, N03 | repaired | the SaturationAndQuantifierElimination unit needs §§0.1, 0.4 and 3.1; clause (c) of the graded-ring unit defines trdeg_k of a ring and says how the inequality passes from A/supp v to A (checked on A = k[s, t]/(st): 1 ≤ 1). |
| pass b C04 | repaired | 6.2, line 516: "its route lies outside this roadmap and is the subject of ResolutionInPositiveCharacteristicPartIII"; that roadmap is a target on the board. |
| pass b N01 | repaired in the README and the units; one phrase remains in the manifest | see N02 below. |
| pass b N02, N03 | repaired | 5.3 defines the conductor for p-th roots; the two Checks of the DefectOfValuedFields units are reworded (values p·v(c_e) + e distinct modulo p; the t-adic valuation of F = k(t), trivial on k). |
| pass a C02, pass b C01 (shared ids) | a remark, no edit asked | see C01 below: a third adder has appeared. |

No repair introduced an error: the two theorems that use SR_k and RC_k already carried `[PerfectField k]`, the new Check agrees with 3.1 and with `CartierFrame.card_eq`, and the corrected clause (g) agrees with clause (b) of the same unit.

## C01 — DerivedDeRhamCohomology §0.27 is now the id of three different additions, and LocalFieldsRamificationPartII §5.7 of two

The unit *p-bases of rings* carries §0.27. So do *p-bases of local rings and regularity over a perfect field*, which ResolutionInPositiveCharacteristicPartV adds (the section this unit builds on), and *Intersections and the Frobenius chain of a p-independent family*, which ResolutionInPositiveCharacteristicPartVII adds. The unit *graded rings of valuations* carries §5.7, as does *Overrings and convex subgroups* of ValuationsOfOrderedFields. The second to merge renumbers its addition and its citations. ResolutionInPositiveCharacteristicPartV is earlier in the merge order, so for DerivedDeRhamCohomology that is this package: until its citations follow, the eleven lines of the README that cite "DerivedDeRhamCohomology §0.27(a)", "(d)", "(f)", "(g)" name the other section.

One citation sits outside the README: the unit *valuation p-bases of function fields* cites DerivedDeRhamCohomology §0.27(f) three times in its route and once on its Needs line. It has to follow the new id with the README's citations.

## C02 — "§0.4 there" in the route of 1.2 is the shorthand that round 1 removed elsewhere

In the route of 1.2 (line 72), "so §0.4 there gives ℵ₁-saturation" means SaturationAndQuantifierElimination §0.4, named in the sentence before. A bare section sign followed by "there" is read as a section of this roadmap by anyone who meets the sentence alone, and this roadmap may gain sections numbered 0.x. Write "SaturationAndQuantifierElimination §0.4 gives ℵ₁-saturation".

## N01 — Two sections use a supplier section that their Needs line does not list

The second Check of 6.2 rests on DerivedDeRhamCohomology §0.27(f) (a separating transcendence basis is a p-basis), and 6.2 needs only 3.1, 3.2 and 6.1. The statement of 7.1 uses smoothness off a subspace and resolving from ResolutionInPositiveCharacteristic §3.3, and its Checks cite §§3.3 and 4.2 of that roadmap, while its line lists only ResolutionInPositiveCharacteristicPartV §1.2. Add them, or mark the first as used by the Check only.

## N02 — The manifest still says "a section written for this roadmap"

`sources.toml`, the `cited_for` of Tei03: "LocalFieldsRamificationPartII §5.7 (a) and (c), a section written for this roadmap". The same phrase left the README in the last round; the entry needs only the section and its clauses.

## N03 — Clause (iii) of the unit for SaturationAndQuantifierElimination reads as if an extension of a given embedding could be made infinitesimal

"the homomorphism e of (ii) can be chosen with all its values infinitesimal" follows a clause (ii) with two assertions, existence and extension of a given embedding of a subgroup. Only the first can be meant (an embedding with a non-infinitesimal value has no infinitesimal extension); the route and the Lean statement prove that one. "an injective order-preserving homomorphism G → F can be chosen with all its values infinitesimal" says it.

## Verified sound

Counts: 42 declarations read (all of `Suggested.lean`) and the 7 declarations of the five unit files; 36 README targets, the worked example and 5 supplier units read; 71 Checks of the README and 18 of the units recomputed; 6 source locators verified; 38 rows of supplier citations checked (table below); 23 library names opened at the pins.

Headline theorems (README lines 9–11): 9.2, 8.3 and 2.2(b). All three are stated (`gar_of_simultaneousRefinement_of_resolvingCentres`, `exists_valuationFamily_hasFiniteCover`, `Weight.exists_of_grading`); none is forced through a stand-in; the module docstring names no unstatable headline and none is. No padding: every other declaration is a definition that one of the three statements mentions, directly or through `GAR`, `SimultaneousRefinement` or `ResolvingCentres`. No `example`, no `lemma`, no `set_option`, no sorry'd data, no `True` placeholder, no `#check`.

Policy: no pull-request number, process narrative, machine path, line-number locator or gap wording in the README, the Lean file or the units; every target has a locator; the change of the pull request is the package folder with its units and reports.

Locators verified: Tei03 §2.3 on printed page 11 (line 497) and Proposition 3.5 on printed page 19 (line 929; its proof assumes only that the valuation ring dominates the local ring, so it applies to the valuation ring itself, as the unit uses it); OAI26lib S/Extension.lean: `ExtensionData` (line 53), `Refines` (line 74), `refines_self` (line 80), `exists_refinement` (line 286) under `[PerfectField k] [Fact (ringChar k).Prime]` (line 160).

Library names opened at the pins: Tau Ceti `TauCeti.IsPBasis` (with `[Fact p.Prime]`, `[ExpChar k p]`), `TauCeti.isPBasis_iff_fintype`, `TauCeti.IsPBasis.fintypeBasis`, `TauCeti.IsPIndependent`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`, `TauCeti.IsPBasis.coordDerivation`, `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`, `Valuation.gauss`, `Valuation.le_gauss_iff`, `TauCeti.IsRegularLocalRing.of_formallySmooth`; Mathlib `Hyperreal` (the germs along `hyperfilter ℕ`), `ArchimedeanClass` with `mk 1 = 0`, `Module.Free.exists_linearMap_injective_of_lift_rank_lt`, `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le`, `Real.rank_rat_real`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, `RingHom.rangeRestrictFieldEquiv`. None of the 42 declarations and none of the 7 unit declarations is in the pinned libraries or in another roadmap's file (the seven unit names were searched in the suppliers on main and at the open heads that change them).

Supplier units: each takes the next free id of its layer on main (**5.6** → **5.7** as a bold label, 3.4 → 3.5, 0.26 → 0.27, 2.6 → 2.7, 8.4 → 8.5) in the form of the layer's last unit; none carries a record line, a gap or a hidden comment; each cites a source only with the locators the README's References give (Teissier, twice). None of the four suppliers cites DefectOfValuedFields or a later roadmap, so the new edges DefectOfValuedFields → DerivedDeRhamCohomology and DefectOfValuedFields → LocalFieldsRamificationPartII §5.7 close no cycle. No other roadmap, on main or open, states the graded ring of a valuation, Gauss valuations on monoid algebras, p-bases of rings beyond the section of ResolutionInPositiveCharacteristicPartV that the unit cites, or the embedding of countable ordered groups; ResolutionInPositiveCharacteristicPartVII cites the graded-ring unit as this package's.

Ownership against open work: weights, marked algebras, centred valuations, tilts, Cartier frames, tropical bound pairs, valuation families and ideal values are owned by ResolutionInPositiveCharacteristicPartV §§1.1–2.4 and cited; `CartierFrame.IsAdapted` is wider here (any value group), as 3.2 says; the restated definitions carry this roadmap's namespace, so no fully qualified name is declared twice. Main has no folder of this name.

Dependency check:

```
depcheck: 143 roadmaps, 712 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (pull request 7897 at 7146d9a); ResolutionInPositiveCharacteristic (pull request 7690 at 02752b8)
sections: 0 finding(s) against d16eb7115d11 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 11 sections and 4 additions compared; departures: none. Section 4 of the filed text (board issue 40703) is carried with "k perfect" again; its addition on p-bases of rings is carried with clause (g) corrected after pass b's F02 of round 1 and clause (e) in the family reading; the transcendence-defect clause of the addition on graded rings stands in the unit DefectOfValuedFields §8.5(a), because LocalFieldsRamificationPartII precedes DefectOfValuedFields; the filed citation of ClassicalAdicEtaleCohomology §5.3 for the one-variable Gauss valuation is carried as the Tau Ceti declaration `Valuation.gauss`; the vocabulary of sections 1(a), 2, 3 and 8 is carried as citations of ResolutionInPositiveCharacteristicPartV. Statuses: sections 4 and 9 are "named statement, proved in OAI26lib", as filed; 8.3 is "given SR_k" and 9.2 "given SR_k and RC_k", as filed.

### Declarations

Context of every section: `variable {k K : Type u} [Field k] [Field K] [Algebra k K]`; the elaborated signatures show no lost binder.

| declaration | README | instance computed | result |
|---|---|---|---|
| `IsMonomialIdeal` | SchemeAndStackFoundations §4.26 through ResolutionInPositiveCharacteristic §3.3 | n = 0: the unit ideal; (t²) in k[t]_(t): x₁ = t, e₁ = 2 | agrees |
| `IsLocalizationOf`, `IsDominatedBy` | §3.2 there | A = k[t², t³], R = k[t]_(t), x = t: a d ∈ A with d(0) ≠ 0 gives d·t with a nonzero term of degree 1, outside A, so R is not a localisation of A | agrees |
| `IsPrincipalOver`, `IsUnitFor`, `cutIdeal` | §3.1 there | (t², t³) over k[t]_(t): span = (t²), principal, not a unit; cut ideal (t²) | agrees |
| `IsSmoothOff`, `IsBlowupPoint`, `Resolves` | §3.3 there | cusp: I = a resolves a; M = {1}: blow-up points are the A_𝔮 | agrees |
| `IsGrading`, `IsFiniteHomogeneousSpan`, `GAR` | §§4.1, 4.2 there | J = ∅: P₀ = A; `a ≠ ⊥`, `I ≠ ⊥` | agrees |
| `TropicalBound` | 1.5 | x² with no entries: 4 ≠ 2; entry (0, 1): (0, −1) not derivable | agrees |
| `Weight`, `Weight.IsHomogeneous` | 2.1 | degree weight: `comp_lead_mul` at f = t, g = 1 + t, d = 2: t² = t·t | agrees |
| `Weight.exists_of_grading` | 2.2(b) | `[Finite J]`, `IsFractionRing A K`; f = 0: both sides true; J = ∅: trivial weight | true as typed |
| `pSum`, `cartierCoeff` | 3.1 | k[t]: C_e(t^i) = t^((i−e)/p) for i ≡ e | agrees |
| `CartierFrame` | 3.1 | `card_eq` forces r = trdeg; n = 0 over perfect k: (∅, 1) | agrees |
| `CartierFrame.IsOrthogonal`, `IsAdapted` | 3.2 | (t) for the t-adic valuation: parities differ; (1 + t): the term 1 has value 1 and the sum t a value below 1 | agrees; `m : K → Γ₀` a function, as the README says |
| `FormalMotion`, `Contracts`, `IsAlgebraic`, `HasCutoff` | 4.1 | Taylor shift: cost 1 holds, cost 2 fails at t; coefficient 0 gives `0 ≤ m f`; N uniform before x, v, j | agrees |
| `ExtensionData`, `ExtensionData.Refines` | 6.1 | `WithZero.log 0 = 0` gives the entry (0, 0) at h = 0; g = m refines | agrees |
| `SimultaneousRefinement` | 6.2 | `[PerfectField k]`; K, ι, X in `Type u`; k = 𝔽_p(u) excluded | agrees |
| `MarkedAlgebra`, `HasResolvingCenter` | 7.1 | cusp; M = {1} | agrees |
| `IsCentred`, `Centred`, `depth`, `parameters`, `tilt` | 7.2, 7.3 | −ε·ord_t: class of ε positive, depth ε; tilt(0) = 0 | agrees |
| `ValuationFamily`, `entries`, `HasCommonMaxFormulas`, `HasFiniteCover` | 8.1 | tilt family on k[t]: mark gap with equality; cover by (t, 1) | agrees |
| `exists_valuationFamily_hasFiniteCover` | 8.3 | `[PerfectField k]`, `[CharP K p]`, `[Algebra.EssFiniteType k K]`, `hSR` | agrees |
| `ResolvingCentres` | 9.1 | `[PerfectField k]`; M = {1} holds outright | agrees |
| `gar_of_simultaneousRefinement_of_resolvingCentres` | 9.2 | `[PerfectField k]`, `[CharP k p]`; `GAR k` in the universe of SR_k and RC_k | agrees |

### Supplier citations of the Needs lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SaturationAndQuantifierElimination §0.4 | main | yes | Keisler: countable language, ultrafilter not countably complete |
| 1.2 | SaturationAndQuantifierElimination §3.1 | main | yes | `orderedGroup`, `orderedGroupStructure` |
| 1.2 | SaturationAndQuantifierElimination Layer 3 (countable ordered groups in saturated divisible groups) | unit §3.5 | yes | (i), (iii) |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main | yes | rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K) |
| 1.4 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (a): gr is a domain; symbols |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | open head | yes | relation, induction (a), bound (b), closure in its API |
| 2.1 | ResolutionInPositiveCharacteristicPartV §1.1 | open head | yes | weight, (a)–(c), lead idempotent |
| 2.2 | ResolutionInPositiveCharacteristic §4.1 | open head | yes | ℕ^J-gradings |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | graded-domain clause of (b) |
| 3.1 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | (a), (d), frames |
| 3.2 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | orthogonality, (c), adapted pairs |
| 3.2 | DefectOfValuedFields §0.3 | main | yes | valuation bases of a finite extension |
| 3.2 | DefectOfValuedFields Layer 2 (valuation p-bases) | unit §2.7 | yes | the definition |
| 3.3 | DefectOfValuedFields Layer 2 (valuation p-bases) | unit §2.7 | yes | (a), any m |
| 3.3 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a): independence over perfect subfields |
| 3.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (a) |
| 4.1 | JetSchemesAndArcSpaces §0.2 | main | yes | infinite order = algebra maps into power series |
| 4.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (d), (f) |
| 4.5 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a): p^r-bases; (d) in the Check |
| 7.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head | yes | marked algebras, (a), (b) |
| 7.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | (a)–(c), depth-0 criterion in its API |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (a)–(c) |
| 7.4 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (d) |
| 8.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head | yes | family, cover, (a), (b) |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | smooth off; regular ⇔ formally smooth over perfect k |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | centre, depth 0 |
| 8.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a), (f), last clause of (g) |
| 8.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (c): trdeg_k gr_W K ≤ trdeg_k K |
| 8.4 | ResolutionInPositiveCharacteristicPartV §2.4 | open head | yes | lists, (a), (b) |
| 9.1 | ResolutionInPositiveCharacteristicPartV §§1.2, 2.3 and 7.4 | open head | yes | §7.4: k perfect of prime characteristic, K essentially of finite type |
| 9.2 | ResolutionInPositiveCharacteristic §§3.3, 4.1 and 4.2 | open head | yes | the cusp and unit-span Checks cited in 7.1 are there |
| DerivedDeRhamCohomology 0.27 | the section *p-bases of local rings and regularity over a perfect field* | open head of ResolutionInPositiveCharacteristicPartV | yes | its (a), (b), (c) are what the unit's opening attributes to it; see C01 |
| DefectOfValuedFields 2.7 | LocalFieldsRamificationPartII §5.7 | unit §5.7 | yes | (a): lines over κ |
| DefectOfValuedFields 2.7 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases of a field with [K : K^p] finite |
| DefectOfValuedFields 8.5 | LocalFieldsRamificationPartII §5.3 | main | yes | Abhyankar inequality |
| DefectOfValuedFields 8.5 | LocalFieldsRamificationPartII §5.7 | unit §5.7 | yes | (c): trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v |
| DefectOfValuedFields 8.5 | DerivedDeRhamCohomology §0.27 | unit §0.27 | yes | (f); see C01 |
| comparisons in the Scope | PadicDifferentialEquationsAndRigidCohomology §RD.0.48, NashBlowups §§5.1–5.3, EnhancedDerivedSheaves §E1.6, LocalUniformization §§0.1, 1.2, ValuationsOfOrderedFields §4.2 | main, and the open head for the last | yes | each exists under the id and subject named |

### Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, sign and infinitesimals | ℚ p-adic; a = 0, ε, 1 | v(p) = −1 < 0; classes ⊤, positive, 0 | holds | none |
| 1.1 | ℤ[t] ⊆ ℚ(t), p-adic | v(p) = −1 ≠ 0, 1/p ∉ ℤ[t] | (b) needs k ⊆ A, as the Check says | none |
| 1.2 | L = {0}, U = {1/m}; L or U empty; ℤ² lex | germ of (1/n) between; no endpoints; aε + bε² > 0 ⇔ a > 0 or (a = 0, b > 0) | holds | none |
| 1.3 | O = K; k[t]_(t); rank 2 | x = 0; x(t) = −ε; x(s) = −ε, x(t) = −ε² | holds | none |
| 1.4 | weights (1, 1/2) under degree; u(s) = ⊥ | r = 1 < 2, v(t) = 1/2 ≠ 1; v(s) ≤ u(s) = ⊥ | bound needed; kernel argument sound (constant term of a least relation) | none |
| 1.5 | x²; entry (0, 1) | φ(2) = 2φ(1) gives 4 = 2; f ≤ f′ invariant | holds | none |
| 2.1 API | f, g homogeneous of degree d | (f + g)_d = f + g, other components 0, so W(f + g) = d and lead = f + g | subspace claim holds | none |
| 2.1 uniqueness | recursion b_E·g_(d−E) = a_d − Σ_(e<E) b_e·g_(d−e); the second weight with λ | steps ≥ min(E − e) > 0 real, at most (W(g) − r)/δ of them; product rule c·t^r·λ(t^(n−r)g) on both sides, λ(t^(−r)·c·t^n) = 0 | holds, and stops where stated | none |
| 2.2 | f = a/b; χ = a + b; J = ∅; ℕ^J for J countable | φ(lead f) = lead f·t^(W(f)); s + t homogeneous in no P_d; trivial weight; 2^ℵ₀ ≤ |ℝ| | holds; injectivity needed | none |
| 2.3 | k[t], m = {t²} | k[t²] ≠ k[t] | holds | none |
| 3.1 | n = 0; cusp, p = 2 | C_∅(f) = f^(1/p); C₀(t²) = t; t²·t^j ∈ A | holds | none |
| 3.2, 3.3 | (t), (1 + t), (t, 1 + t) | parities; 1 + (1 + t) = t of value −1 < 0; symbol of 1 + t is 1 | holds | none |
| 3.4 | y = (1 + t), (t^(p+1)); x = (1 + t); N = 0 | λ = −1, 0, 1; empty determinant 1 | (o)–(iii) hold | none |
| 3.5, 3.6 | (s + t², t), p = 2; t² + t³ | sum s of weight 1 < 2; components t², t³ | hold | none |
| 4.1 | Taylor shift; c′ ≤ c in cutoffs | deg σ_j f ≤ deg f − j; (r − j)c ≤ (r − j)c′ for r < j | holds | none |
| 4.2 | δ-induction at p = 2; cusp | ⌈2/p⌉ + 1 = 2; 2p ≤ 2pj; 2p²r ≤ 2p(pr + t); coefficient t^(−4) ∉ A, t^(2+10m) ∈ A | holds | none |
| 4.3, 4.4 | t ↦ t + t²T; 1 + t ↦ 1 + t + tT; b < 0 | −2 + 1 = −1; 0 > −1; contraction at f = x_i forces b ≥ 0 | hold | none |
| 4.5 | q = 0; q = 1 + t; u = t + t² | constant map; σ₁t not homogeneous; σ₁t = 1/(1 + 2t) | holds | none |
| 4.6, 4.7 | p = 2 words on t²; component argument | 2 and ⊥; (a_u·σ_u f_d)_(d − cost w) = σ_u f_d·(a_u)_(cost u − cost w), the same for every d | hold | none |
| 5.1, 5.2 | Taylor shift, cost c, also c < 0 | max(1, c)·deg; entry (1, max(1, x)) and (x, x) | hold | none |
| 5.3 | frame (t, t) and (t, 1) at c = 2 | m(t) = 1 ≠ 2 = g(t); m(1) = g(1) | Check holds; outline read, not reconstructed | none |
| 6.1 | g = 2·deg, L = {t}; cutoff of that example | 2 ≠ 1; v ≥ deg with v(t) = 1 forces v = deg, b = 0 works | holds | none |
| 6.2 | X = ∅; k = 𝔽_p(u); ι = ∅ on A = k[t] with m(a) = −ord_(t−a), L = ∅ and L = {t} | Z = ∅; no frame; g = 0 on K^× (and g = m at a = 0 when t is a mark) refines, with the frame (t, 1) and the formula ord_t(f)·φ, φ the entry of t | perfectness needed; no instance refutes SR_k for perfect k | none |
| 7.1–7.4 | cusp; M = {1}; −ε·ord_t; v(t) = 2 | blow-up points k[t]_(t−a), cut ideal (t²); the A_𝔮; depth ε, tilt(1 + t) = 1 − ε; 2 > 1 | hold | none |
| 8.1, 8.4 | tilt family on k[t] | (1 − depth)·deg; r_x(f) = −deg f·depth; lists {t^a}, {1} | hold | none |
| 8.2 | cusp at depth 0 and 2ε; the zero valuation | tilt(t²) = 2; a − aε < a; 𝔮 = 0 has a frame | holds | none |
| 8.3 | steps 1–7 | cost W(x_i/d^(2p)) is a parameter; mark gap W(f) − deg(w)·depth ≤ W(f) − depth; m(x_i) ≥ 2p·W(d) + c = W(x_i); v ≤ W on A by 7.4; substitution through 5.2 with the entry (0, 0) at h = 0 | sound given SR_k | none |
| 9.1, 9.2 | M = {1}; J = ∅; cusp; span as a set against span of M | S = {1}; trivial weight; I = a; `Resolves` sees sets only through spans | sound | none |
| unit §5.7 | t-adic, trivial, lex; ℚ(t, e^t); ℤ/2, also in characteristic 2; k[s, t]/(st) | 1 = 1 + 0, 1 = 0 + 1, 2 = 2 + 0; 1 < 2; (1 + χ)(1 − χ) = 0; trdeg 1 ≤ 1 | holds | none |
| unit §3.5 | ℝ; ℤ² lex; an embedding with value 1 | no real between; aδ + bδ²; not infinitesimal after extension | holds | N03 |
| unit §0.27 | empty family; t^(p+1); (c) on 𝔽_p[t], f Frobenius-like, y = u; (d) with a^p = 0; (e) on (s, s); (g) on (s), (s, t); k[s, t]/(st) | Frobenius injective; Jacobian t^p; g(t^p) = u^p = f(t); (ĉ + a)^p = ĉ^p; not a subfamily; onto with kernel, bijective; trdeg = dim + trdeg κ = 1 | holds | none |
| unit §2.7 | 𝔽_p(t); lex on 𝔽_p(s, t); n = 0; units | p = p·1; (ℤ/p)² and κ perfect; K perfect; a relation of degree δ is a line element times a relation in κ | holds | none |
| unit §8.5 | 𝔽_p(u)(t); n = 0 | 1 = 1 + 0, [F : F^p] = p² = p·p, basis (u, t) of 2 > 1 members; 1 = 1·1 | holds; perfectness needed for the count, as its Check says | none |

## Not verifiable

- The OAI26lib locators other than those into S/Extension.lean (42 of the 46): those files are not held here, so the declaration names, the sentence "OAI26lib proves it as the composite of three declarations" (9.1) and "(OAI26lib, G/AffineResolution.lean: affine_resolution)" (9.2) were not opened.
- "Its value field is an opaque copy of the germ ring of real sequences along `hyperfilter ℕ`" (Conventions): VF/Ultrapower.lean was not available.
- The outlines of 5.1(ii) (multiplicativity of the maximum over words, for letters that need not commute) and of 5.3: their steps were read, not reconstructed; the README marks both as outlines and leaves the detail to the library.
- Elaboration: no Lean was run in this pass. The elaborated signatures of the 42 declarations were read, and the unit files were read against the suppliers' declarations on main (`IsSaturated`, `orderedGroup`, `orderedGroupStructure`, `IsInseparablyDefectlessField`, `IsWithoutTranscendenceDefect`, with these argument shapes).

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` uses names and field structure of openai/math, lean/OAI (`ExtensionData`, `Refines`, `FormalMotion`, `HasCutoff`, `CartierFrame`, `Weight`, `MarkedAlgebra`, `ValuationFamily`; S/Extension.lean compared). The README gives its licence as Apache-2.0; the files carry no copyright line.
- **Licence.** `sources.toml` records the GitHub copy of OAI26lib with licence class `author-page`.
- **Not tested.** OAI26lib carries 46 of the README's 47 source locators; only S/Extension.lean was readable, so wording and arrangement were compared against that file and the folder names alone.
- ResolutionInPositiveCharacteristicPartV's Scope gives the statement of simultaneous refinement to Parts III and IV, and ResolutionInPositiveCharacteristicPartVII credits formal motions and log valuations to Part III; this README owns both (4.1, 6.2), as its filed text does.
- The README says OAI26lib proves SR_k (line 516) and RC_k (line 692); with 9.2 this gives GAR_k for every perfect field of prime characteristic. The library is unrefereed and "nothing in it was built" (Conventions, line 28).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "40786c4624c3a51865decf53aabddb0ab1f40372", "job": "RT-ResolutionInPositiveCharacteristicPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
