<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45761#issuecomment-8082096699 -->
Red team round 1 pass a (claude) of 0d01f83

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources (6.1 twice, 6.2, the Layer 6 opening, the self-refinement Check and the docstring of `SimultaneousRefinement` against OAI26lib lines 39–84 and 282–289; the definition and clause (c) of the unit on graded rings and the countability remark of 1.3 against Tei03 lines 497–520 and 929–934), none shared beyond formulas and one standard fact of under a dozen words; largest share OAI26lib, 43 of 44 locators; contents compared with OAI26lib through the folders its locators name (Graded, Simultaneous, LogValuation, Frobenius, ValueField): independent, since each of Layers 1, 3, 4, 5 and 8 draws on two or more of these folders and no layer is one folder. Only S/Extension.lean of OAI26lib is in the cache, so the wording of the other files and the full file listing were not read (see the human reviewers' section).

**Research link:** 9.2 derives GAR_k, the statement from which ResolutionInPositiveCharacteristic obtains log resolution over perfect fields of positive characteristic, from two statements of OpenAI's formal library (2026); the unit on graded rings states Teissier's (2003) graded ring of a valuation and its transcendence degree. Rests on the README Summary and Tei03 §2.3, Proposition 3.5.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed), which carries 9.2, 8.3, 2.2 and SR_k (exists_refinement read at its line 286). Field: commutative algebra and algebraic geometry. Personal mathematics: no cited author matches the pull request's author. Fit: built on Tau Ceti's p-bases and Mathlib valuations.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) SR_k is defined for every field k, where it is false for imperfect k, and the README says without qualification that it is proved

   A reader of 6.2 is told that SR_k, defined "for a field k and a prime p", "is proved in OAI26lib" (line 516), and the Check *One trivial valuation* (line 523) asserts that "Cartier frames of A exist". Both hold only for k perfect. Take k = 𝔽_p(u), K = A = k, X a point, ι empty and m the log valuation that is 0 on K^×. These are extension data (contraction, algebraicity and cutoffs are empty conditions), K is essentially of finite type over k and A is finitely generated with fraction field K. A Cartier frame of A has n = trdeg(K/k) = 0 coordinates, so it needs the empty family to be a p-basis of K, that is K = K^p, which fails as u is not a p-th power. So no frame exists, and SR_k is false for this k. The library assumes perfectness: the variables of the theorem are `[PerfectField k] [Fact (ringChar k).Prime]` (OAI26lib line 160, for `exists_refinement` at line 286). The filed text has the hypothesis too: §4 of the filed text (board issue 40703) begins its statement "Let k be perfect with p prime", so the package states a stronger SR_k than was filed, which is also a departure. The two headline theorems that use SR_k assume `PerfectField k` and stay true.

   Smallest repair, checked on the instance above: in 6.2 state SR_k for k perfect of characteristic p, as filed ("for a perfect field k of prime characteristic p, SR_k is this statement"), add `[PerfectField k]` to `SimultaneousRefinement` in `Suggested.lean` (the two theorems already carry the instance, so their statements do not change), and add the instance above as a negative-control Check ("perfectness is needed: for k = 𝔽_p(u) and K = A = k no Cartier frame exists"). If the wider definition is kept instead, line 516 must read "proved in OAI26lib for k perfect", the Check must say "for k perfect", and the README must say that SR_k fails for imperfect k. RC_k (9.1) is defined for every field as well, but there the README says "which that section proves for k perfect", and for imperfect k it holds vacuously (no frame, hence no finite cover, since the zero valuation is centred); stating it for k perfect as filed §9 does would keep the two named statements parallel.

One finding (R01, P2), six small corrections and three format notes. The three headline theorems, the nine routes that are marked complete, the five supplier units and every Check were recomputed; apart from R01 nothing false was found.

## C01 — Nine `*Needs:*` lines cite the five supplier units by layer and title, while the rest of the README cites them by id

On lines 70, 101, 167, 229, 239, 339, 378, 624 and 643 the units appear as "SaturationAndQuantifierElimination Layer 3 (its section on …)", "LocalFieldsRamificationPartII Layer 5 (…)", "DerivedDeRhamCohomology Layer 0 (…)" and "DefectOfValuedFields Layer 2 (…)". The Dependencies paragraphs, the routes and the supplier contracts cite §3.5, §5.7, §0.27 and §2.7. A reader of a `*Needs:*` line gets a whole layer where one section is used. When the units are in the suppliers, write the ids on these nine lines, with the plural sign where a line lists two (`SaturationAndQuantifierElimination §§0.4, 3.1 and 3.5`; `DefectOfValuedFields §§0.3 and 2.7`).

## C02 — Two of the unit ids are also taken by units of other open work, and one of those is the section this README names by title

DerivedDeRhamCohomology §0.27 is also the id of *p-bases of local rings and regularity over a perfect field*, the unit of ResolutionInPositiveCharacteristicPartV (its open pull request adds it under that id; its README cites it as §0.27 in its Conventions and supplier contracts). LocalFieldsRamificationPartII §5.7 is also the id of *Overrings and convex subgroups*, the unit of ValuationsOfOrderedFields. The second to merge renumbers its addition and its citations. ResolutionInPositiveCharacteristicPartV is earlier in the merge order, so for DerivedDeRhamCohomology that is this package: its eleven citations of §0.27 then follow the new id, and §0.27 will be the section this README now names only by title (Conventions, line 32; Scope, line 753).

## C03 — The first bullet of clause (g) of the unit *p-bases of rings* restates clause (c) of the Part V unit it rests on

In `packages/ResolutionInPositiveCharacteristicPartII/additions/ddr-p-bases-of-rings.md`, (g) states that the k-derivations of R into κ form a space of dimension embdim R + trdeg_k κ, at least trdeg_k R, with equality exactly when R is regular, and that a p-spanning family with at most trdeg_k R members is a p-basis. The unit *p-bases of local rings and regularity over a perfect field*, which its `*Needs:*` line cites, proves exactly this as its clause (c), and the route of (g) says so ("The first clause and the regularity criterion are those of the section …"). Two Checks (the cusp, the nonreduced ring) repeat Checks of that unit. One statement then has two homes in one layer. Cite the clause in (g) ("by clause (c) of that section, …") and keep as targets what is new: regular exactly when a finite p-basis exists, the free-prescription criterion, extension of partial parameters, and p-bases inside p-spanning families.

## C04 — Clause (e) of the unit *p-bases of rings* is true for families and false for their sets of values

"If R has a p-basis containing the image of a p-spanning family of k, then R is formally smooth over k" needs the image family to be a subfamily of the p-basis, so that the map is injective on the family. Read with sets it fails: k = 𝔽_p[s₁, s₂] → R = 𝔽_p[s], s₁, s₂ ↦ s. The family (s₁, s₂) p-spans k, the set of its images {s} is a p-basis of R, and R = k/(s₁ − s₂) is not formally smooth over k (the identity of R does not lift to k/(s₁ − s₂)²). The route does use the family reading ("choosing the lift of each member of the image … to be its image in S", which needs one preimage per member). Say "a p-basis of which the image of a p-spanning family of k is a subfamily"; the same word in the étale clause.

## C05 — Blow-up points and monomial ideals are attributed to ResolutionInPositiveCharacteristic §3.3, which takes them from two other roadmaps

The Conventions (line 36), the Scope ("owns … blow-up points inside K", line 749) and the docstrings of `IsMonomialIdeal` and `IsBlowupPoint` in `Suggested.lean` (lines 64–67 and 101–103) give ResolutionInPositiveCharacteristic §§3.1–3.3 as the home of both. At its head that section says the blow-up points are those of LocalUniformization §2.6 and the monomial ideals those of SchemeAndStackFoundations §4.26, both sections it adds; its own `Suggested.lean` and that of ResolutionInPositiveCharacteristicPartV label the same two definitions with those two sections. A reader who looks for the definition of a blow-up point in §3.3 finds a pointer. Name the two owners beside §3.3, as the sibling files do.

## C06 — "§2.7 there" in the supplier contract of DefectOfValuedFields §8.5 reads as a section of LocalFieldsRamificationPartII

Line 813: "it completes LocalFieldsRamificationPartII §5.7 and §2.7 there for function fields, as the specification of this roadmap asks". "There" is meant as DefectOfValuedFields, but it follows LocalFieldsRamificationPartII, which has a §2.7 of its own (on tame fields). Write "LocalFieldsRamificationPartII §5.7 and DefectOfValuedFields §2.7". The clause "as the specification of this roadmap asks" describes how the text came about and can go; "No section above needs it" already says what a reader needs.

## N01 — The `*Needs:*` line of 8.3 omits 4.6 and 6.1, which its route uses directly

Step 2 argues with attaining words and weighted values (4.6), and steps 4 and 5 use extension data and the fact that a refining family is trivial on k (6.1). Both are reached through 4.7, 5.1 and 6.2, so no edge is lost; listing them makes the line match the route.

## N02 — The unit of SaturationAndQuantifierElimination uses §0.4 in its opening and does not list it

`packages/ResolutionInPositiveCharacteristicPartII/additions/sqe-countable-ordered-groups-in-saturated-groups.md` says "By 0.4 the ultrapower … is one" and its `*Needs:*` line has §§0.1 and 3.1. Add §0.4, or mark the sentence as an example.

## N03 — In clause (c) of the unit *graded rings of valuations*, trdeg_k A is explained only for domains, while A may have a nonzero support

"the transcendence degree of a domain being that of its fraction field" leaves trdeg_k A unexplained when supp v ≠ 0 and A is not a domain. With Mathlib's `Algebra.trdeg`, which the `*Needs:*` line names, the inequality holds as stated (independent elements of A/supp v lift); one clause saying so would do.

## Verified sound

Counts: 42 declarations read (all of `Suggested.lean`), 36 README targets and 5 supplier units read, 70 Checks recomputed, 6 source locators verified (Tei03 §2.3 on printed page 11 and Proposition 3.5 on printed page 19; OAI26lib S/Extension.lean: ExtensionData at line 53, Refines at line 74, refines_self at line 80, exists_refinement at line 286), 31 supplier citations checked (table below), 22 library names grepped at the pins (all found: Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.fintypeBasis`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`, `TauCeti.IsPBasis.coordDerivation`, `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`, `Valuation.gauss`, `Valuation.le_gauss_iff`, `TauCeti.IsRegularLocalRing.of_formallySmooth`; Mathlib `Module.Free.exists_linearMap_injective_of_lift_rank_lt`, `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le`, `Real.rank_rat_real`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, `RingHom.rangeRestrictFieldEquiv`, `UniqueSums`, `ArchimedeanClass.mk` with `0 < mk ε` for infinitesimals).

Headline theorems (README lines 9–11): 9.2, 8.3 and 2.2(b). All three are stated in `Suggested.lean`; none is forced through a stand-in; the module docstring names no unstatable headline and none is. No padding: every definition is used by one of the three statements, there is no `example`, no boundary-case theorem, no `set_option`, no `lemma`, no sorry'd data. The restated supplier definitions agree token for token with those of ResolutionInPositiveCharacteristic and ResolutionInPositiveCharacteristicPartV at their heads (compared: `IsMonomialIdeal`, `IsLocalizationOf`, `IsDominatedBy`, `IsPrincipalOver`, `IsUnitFor`, `IsSmoothOff`, `IsBlowupPoint`, `cutIdeal`, `Resolves`, `IsGrading`, `IsFiniteHomogeneousSpan`, `GAR`, `Weight`, `MarkedAlgebra` and its six definitions, `pSum`, `cartierCoeff`, `CartierFrame`, `IsOrthogonal`, `TropicalBound`, `ValuationFamily` and its three definitions); `IsAdapted` is wider here (any value group), as 3.2 says. Namespaces differ, so no fully qualified name is declared twice.

The elaborated types were compared with the README statements for all 42 declarations: binders, instance arguments and universes agree (k, K, J of GAR, ι and X of SR_k in one universe; `Weight.exists_of_grading` has J in any universe with `[Finite J]`; both theorems on SR_k carry `[PerfectField k]`; the multiplicative reading turns x(f) ≤ 0 into `x f ≤ 1` and sums of log values into products; `WithZero.log 0 = 0` matches "⊥ read as 0" in 6.1).

Supplier units: each takes the next free id of its layer on main (5.6 → 5.7 as a bold label, 3.4 → 3.5, 0.26 → 0.27, 2.6 → 2.7, 8.4 → 8.5), in the form of the layer's last unit; none carries a record line or a gap; no supplier on main cites one of these ids after a bare sign. The one source a unit cites (Teissier) is cited with the two locators the README's References give.

Ownership against open work: searched the roadmaps on main and the open heads for weights, marked algebras, centred valuations, tilts, Cartier frames, valuation families (owned by ResolutionInPositiveCharacteristicPartV §§1.1–2.4, cited here), graded rings of valuations and Gauss valuations on monoid algebras (no owner; `Valuation.gauss` in Tau Ceti is the one-variable case, cited), countable cuts of `Hyperreal` (ValuationsOfOrderedFields §4.2 has the sequence form; it is later in the merge order and the README compares), valuation p-bases (PadicDifferentialEquationsAndRigidCohomology §RD.0.48 in height one, cited as comparison), Hasse–Schmidt derivations (JetSchemesAndArcSpaces §0.2, cited). ResolutionInPositiveCharacteristicPartIII is a package on the board at the target stage; the README names it only as a consumer and as the owner of the route of SR_k.

Dependency check:

```
depcheck: 140 roadmaps, 694 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Source independence: 9 passages compared with 2 sources (6.1 twice, 6.2, the Layer 6 opening, the self-refinement Check and the docstring of `SimultaneousRefinement` against OAI26lib lines 39–84 and 282–289; the definition and clause (c) of the unit on graded rings and the countability remark of 1.3 against Tei03 lines 497–520 and 929–934), none shared beyond formulas and one standard fact of under a dozen words; largest share OAI26lib, 43 of 44 locators; contents compared with OAI26lib through the folders its locators name (Graded, Simultaneous, LogValuation, Frobenius, ValueField): independent, since each of Layers 1, 3, 4, 5 and 8 draws on two or more of these folders and no layer is one folder. Only S/Extension.lean of OAI26lib is in the cache, so the wording of the other files and the full file listing were not read (see the human reviewers' section).

Research link: 9.2 derives GAR_k, the statement from which ResolutionInPositiveCharacteristic obtains log resolution over perfect fields of positive characteristic, from two statements of OpenAI's formal library (2026); the unit on graded rings states Teissier's (2003) graded ring of a valuation and its transcendence degree. Rests on the README Summary and Tei03 §2.3, Proposition 3.5.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test for OAI26lib (github.com/openai/math, unrefereed), which carries 9.2, 8.3, 2.2 and SR_k (exists_refinement read at its line 286). Field: commutative algebra and algebraic geometry. Personal mathematics: no cited author matches the pull request's author. Fit: built on Tau Ceti's p-bases and Mathlib valuations.

Filed text: 11 sections and 4 additions compared; departures: R01.

### Supplier citations of the `*Needs:*` lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SaturationAndQuantifierElimination §0.4 | main | yes | Keisler's theorem, countable language, ultrafilter not countably complete |
| 1.2 | SaturationAndQuantifierElimination §3.1 | main | yes | `orderedGroup`, `orderedGroupStructure` |
| 1.2 | SaturationAndQuantifierElimination Layer 3 (countable ordered groups in saturated divisible groups) | unit §3.5 | yes | clauses (i), (iii); see C01 |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main | yes | rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K), used over a trivially valued k |
| 1.4 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (a): gr is a domain, symbols |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | open head | yes | relation, induction (a), bound (b), closure in its API |
| 2.1 | ResolutionInPositiveCharacteristicPartV §1.1 | open head | yes | weight, (a)–(c), lead idempotent |
| 2.2 | ResolutionInPositiveCharacteristic §4.1 | open head | yes | ℕ^J-gradings |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | graded-domain clause of (b) |
| 3.1 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | Cartier coefficients (a), frames, (d) |
| 3.2 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | orthogonality, (c), adapted pairs with hyperreal values |
| 3.2 | DefectOfValuedFields §0.3 | main | yes | valuation bases of a finite extension; K/K^p is finite here |
| 3.2 | DefectOfValuedFields Layer 2 (valuation p-bases) | unit §2.7 | yes | the definition |
| 3.3 | DefectOfValuedFields Layer 2 (valuation p-bases) | unit §2.7 | yes | (a), any m, any value group |
| 3.3 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a): independence over perfect subfields |
| 3.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (a) |
| 4.1 | JetSchemesAndArcSpaces §0.2 | main | yes | infinite order = algebra maps into power series |
| 4.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (d) power-series lift, (f) separating transcendence basis; the route's "(a)" is not used in 4.2 itself |
| 4.5 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a): p^r-bases; (d) uniqueness in the Check |
| 7.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head | yes | marked algebras, (a), (b) |
| 7.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | (a)–(c), depth-0 criterion in its API |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (a)–(c) |
| 7.4 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (d) |
| 8.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head | yes | family, cover, (a), (b) |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | smooth off; regular ⇔ formally smooth over perfect k |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | centre, depth 0 |
| 8.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a), (f), (g) |
| 8.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (c): trdeg_k gr_W K ≤ trdeg_k K |
| 8.4 | ResolutionInPositiveCharacteristicPartV §2.4 | open head | yes | lists, (a), (b) |
| 9.1 | ResolutionInPositiveCharacteristicPartV §§1.2 and 2.3 | open head | yes | the statement named is its §7.4, read too: same hypotheses |
| 9.2 | ResolutionInPositiveCharacteristic §§3.3, 4.1 and 4.2 | open head | yes | `GAR` identical to the sibling's definition |
| DefectOfValuedFields 2.7 | LocalFieldsRamificationPartII §5.7 | unit §5.7 | yes | graded ring and principal symbols; (a): each nonzero homogeneous piece of `gr_v K` is a line over κ, used in the route of (a) |
| DefectOfValuedFields 2.7 | DerivedDeRhamCohomology §0.23 | main | yes | p-basis of a field with `[K : Kᵖ]` finite: the p-monomials form a `Kᵖ`-basis, the definition the unit uses |
| DefectOfValuedFields 8.5 | LocalFieldsRamificationPartII §5.3 | main | yes | `rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K)`, used over the trivially valued k in the converse of (b) |
| DefectOfValuedFields 8.5 | LocalFieldsRamificationPartII §5.7 | unit §5.7 | yes | (c): `trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v`, used in (a) |
| DefectOfValuedFields 8.5 | DerivedDeRhamCohomology §0.27 | unit §0.27 | yes | (f): p-rank ≤ p-rank(k) + trdeg with equality for finitely generated extensions; over perfect k a finite p-basis is a separating transcendence basis |

### Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, sign | ℚ, p-adic | v(p) = −1 < 0 = v(1); v(1 + p) = 0 = max(0, −1) | holds | none |
| 1.1(b) and its Check | ℤ[t] ⊆ ℚ(t), Gauss p-adic | ≤ 0 on ℤ[t]; v(p) = −1 ≠ 0; 1/p ∉ ℤ[t] | Check separates | none |
| 1.2(b), (c) | L = {0}, U = {1/m}; ℤ² lex | germ ε of (1/n): 1/n < 1/m for n > m; aε + bε² > 0 ⇔ a > 0 or (a = 0, b > 0) | holds | none |
| 1.3 | k(t), k(s, t) rank 2 | x(t) = −ε, x(1/t) = ε; x(s) = −ε, x(t) = −ε² | holds | none |
| 1.4 | u = deg, v weights (1, 1/2) on k[s, t] | r = 1 < 2 = trdeg gr_u; v(t) = 1/2 ≠ 1 | bound needed, as the Check says | none |
| 1.4 route | kernel element, least relation | constant term a₀ ≠ 0 maps to 0, against independence; target need not be a domain | sound | none |
| 1.5 Checks | x², entry (0, 1) | φ(2) = 2φ(1) gives 4 = 2; every derived pair has f ≤ f′ | hold | none |
| 2.1 uniqueness, counter-weight | k[t], 1/(1 + t), degree −ω + r | new term t^r·λ(t^(−r)f): 0 on k[t] and on c·tⁿ; product rule c·t^r·λ(t^(n−r)g) on both sides; component 1 at −ω | second weight exists; uniqueness stops where stated | none |
| 2.1, 1/(1 + t) | degree weight | Σ_(j ≥ 0) (−1)^j t^(−1−j): W = −1, lead 1/t | holds | none |
| 2.2(a), (b) | f = a/b ∈ K; J = ∅; χ not injective | φ(lead f) = lead f·t^(W(f)); trivial weight; χ(a, b) = a + b makes s + t homogeneous | theorem true as typed; injectivity needed | none |
| 2.2(c) | finitely supported ℝ → ℕ | dimension = continuum = dim_ℚ ℝ; strict rank inequality fails, the ≤ lemma applies | holds | none |
| 2.3 | k[t], m = {t²} | G = {1, t, t²}; k[t²] ≠ k[t] | holds | none |
| 3.1 Checks | n = 0; k[t]; cusp p = 2, x = (t³) | C_∅(f) = f^(1/p); C₀(t²) = t ∉ A; C_e(t^m) = t^j, j ≥ 0, t²·t^j ∈ A | hold | none |
| 3.2 | p = 2, (t), (1 + t), −ord_t | values −2a and −2b − 1 differ in parity; 1 + (1 + t) = t has value −1 < 0 | holds | none |
| 3.3 | (t, 1 + t) | symbol of 1 + t is 1, a p-th power | holds | none |
| 3.4(o)–(iii) | x = (t): y = (1 + t), (t^(p+1)); x = (1 + t), y = (t) | λ = −1, 0, 1; C_(e−1_i)(∂_i f) = e_i·C_e(f) as e_i^p = e_i | hold | none |
| 3.5 | (s + t², t), p = 2 | (s + t²) + t²·1 = s, weight 1 < 2 | homogeneity needed | none |
| 3.6 | cusp, t² + t³ | components t², t³ are denominators; t² ∉ (t³)k[t] ∩ A | holds | none |
| 4.1 | Taylor shift | deg σ_j f ≤ deg f − j; σ₁(t) = 1: 0 + 2 > 1 | contracts at 1, not at 2 | none |
| 4.2(a) | δ-induction, p = 2 included | ⌈2/p⌉ + 1 = 2; r = 0: 2p ≤ 2pj; r ≥ 1: 2p²r ≤ 2pj as pr ≤ j | sound | none |
| 4.2 Check | cusp, shift of t³ by 1 and by t⁸ | coefficient of T² in t²(1 + t^(−6)T²)^(1/3) is t^(−4) ∉ A; with t⁸: multiples of t^(2+10m) ∈ A | holds | none |
| 4.3, 4.4 | t ↦ t + t²T; 1 + t ↦ 1 + t + tT | −2 + 1 = −1; σ₁(t) = t, 0 > −1 | hold; orthogonality needed | none |
| 4.5 | q = 0; u = t + t², p odd | constant map; σ₁(t) = 1/(1 + 2t); instance exists with A = k | hold | none |
| 4.6 | p = 2, words (1,2), (1,1)(1,1) on t² | 2 and ⊥ | holds | none |
| 4.7 | subtracting R·deg | needs deg w ≥ deg u and R ≥ 0: both hold | sound | none |
| 5.1 | Taylor shift, cost c (also c < 0) | max(1, c)·deg; σ_n f = a_n gives n·c | holds | none |
| 5.2, 5.3 Checks | c(x) = x; c = 2 | max of (1, max(1, x)) and (x, x); frame (t, t): μ(t) = 2 ≠ 1 = m(t) | hold | none |
| 6.1 | g = 2·deg, L = {t} | 2 ≠ 1 at the mark | holds | none |
| 6.2 | X = ∅; k = 𝔽_p(u), K = A = k | Z = ∅ works; no frame: empty family not a p-basis | false for imperfect k | R01 |
| 7.2–7.4 | −ε·ord_t on k[t]; v(s) = 1, v(t) = 2 | depth ε; tilt(1 + t) = 1 − ε; (W + x)(1 + t) = 1 > 1 − ε; v(t) = 2 > 1 | hold | none |
| 8.1, 8.4 | tilt family on k[t] | r_x(f) = −deg f·depth(x); lists {t^a}, {1} | hold | none |
| 8.2 | cusp, depth 0 and depth 2ε | tilt(t²) = 2; d = c·t^a, a ≥ 2: a − aε < a | holds | none |
| 8.3 route | mark gap; rigidity; cutoff; step 6 | W(f) − deg(w)·depth ≤ W(f) − depth; m(x_i) ≥ W(d^(2p)) + c = W(x_i); v ≤ W by 7.4; costs = W(x_i/d^(2p)) − depth, parameters of 7.2; entry of h = 0 is (0, 0) | sound | N01 |
| 9.1 | k imperfect | no frame, no finite cover: vacuous | true | see R01 |
| 9.2 | J = ∅; cusp; S ∋ 0 | trivial weight; I = a, ideal cut (t²); 0 ∈ P_d | sound | none |
| unit §5.7 | t-adic, trivial, lex on k(s, t); ℚ(t, e^t); M = ℤ/2; coarsening | 1 = 1 + 0, 1 = 0 + 1, 2 = 2 + 0; 1 < 2; (1 + χ)(1 − χ) = 0; supp w = supp v follows either way | holds | N03 |
| unit §3.5 | L or U empty; trivial G; (iii) | no endpoints; δ·|e(g)| < b for every rational b > 0 | holds | N02 |
| unit §0.27 | empty family; t^(p+1); (d) with a^p = 0; (e) with s₁, s₂ ↦ s; (f) n = 0; k[t², t³] | Frobenius injective; Jacobian t^p; (ĉ + a)^p = ĉ^p; set reading fails; empty p-basis ⇔ K perfect; 2 > 1 | holds for families | C03, C04 |
| unit §2.7 | 𝔽_p(t); lex on 𝔽_p(s, t); n = 0 | p = p·1; (ℤ/p)² and perfect κ; K perfect | holds | none |
| unit §8.5 | k = 𝔽_p(u), F = k(t) | no transcendence defect; valuation p-basis (u, t) of 2 > 1 members | perfectness needed, as its Check says | none |

## Not verifiable

- The OAI26lib locators other than those into S/Extension.lean (39 of the 43): the files are not among the texts held here, so declaration names and the statements "OAI26lib proves it as the composite of three declarations" (9.1) and "(OAI26lib, G/AffineResolution.lean: affine_resolution)" (9.2) were not opened.
- "Its value field is an opaque copy of the germ ring … with the same order, which is Mathlib's `Hyperreal`" (Conventions, line 28): VF/Ultrapower.lean was not available.
- Elaboration of the five `.lean` units and of `Suggested.lean`: no Lean was run in this pass; the elaborated signatures of the 42 declarations were read, and the units were read against the suppliers' declarations (`IsSaturated`, `orderedGroupStructure`, `IsInseparablyDefectlessField`, `IsWithoutTranscendenceDefect` exist there with these argument shapes).
- The route of 5.3 is an outline; its steps were read, not reconstructed.

## Source issues

- none

## For the human reviewers

- **Licence.** The names and field structure of `Suggested.lean` (`ExtensionData`, `Refines`, `FormalMotion`, `HasCutoff`, `CartierFrame`, `Weight`, `MarkedAlgebra`, `ValuationFamily`) follow openai/math, lean/OAI (S/Extension.lean compared); the README gives its licence as Apache-2.0.
- **Not tested.** OAI26lib carries 43 of 44 locators; only S/Extension.lean was readable here, so wording and arrangement were compared against that file and the folder names alone.
- The README says OAI26lib proves SR_k (line 516) and RC_k (line 691); with 9.2 this gives GAR_k for every perfect field of prime characteristic. The library is unrefereed and "nothing in it was built" (line 28).
- ResolutionInPositiveCharacteristicPartV's Scope says Parts III and IV own the statement of simultaneous refinement; this README owns it as 6.2, as the filed text does. One of the two sentences has to change.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0d01f83babb00fd8fd0fcce81044c7e098dd88d6", "job": "RT-ResolutionInPositiveCharacteristicPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
