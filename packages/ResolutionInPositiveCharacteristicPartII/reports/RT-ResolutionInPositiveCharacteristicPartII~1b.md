<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45761#issuecomment-8082148246 -->
Red team round 1 pass b (claude) of 0d01f83

Verdict: needs_changes

**Source independence:** 8 passages compared with 2 sources (the docstrings and structures of OAI26lib S/Extension.lean against 6.1, 6.2 and the Layer 6 opening; Tei03 §2.3 and Proposition 3.5 against the unit for LocalFieldsRamificationPartII), none shared; largest share OAI26lib, 48 of the 49 source citations; contents compared with OAI26lib through its folders as the README's locators give them (the layers mix its Graded, Simultaneous, LogValuation, Frobenius and ValueField folders, and no layer matches one folder): independent. Only one file of OAI26lib could be read.

**Research link:** 9.2 gives the graded affine statement to which ResolutionInPositiveCharacteristic reduces log resolution by one blow-up over perfect fields of positive characteristic, an input of DivisorClassesOnSurfacesOverFiniteFields; the source is the OpenAI formal library (2026). Rests on the README's Summary and on S/Extension.lean of that library; the supplier unit cites Teissier (2003).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the unrefereed OpenAI collection (github.com/openai/math, lean/OAI, checked from the cached S/Extension.lean), which meets the published-mathematics and importance tests. Field: commutative algebra and valuation theory. Personal mathematics: no author matches the pull request's. Fit: built on Tau Ceti's p-bases and Mathlib valuations.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) SR_k is defined for every field k, but it is false for an imperfect k, while 6.2 says it is proved in OAI26lib and its second Check asserts that Cartier frames exist

   A reader of 6.2 is told that the statement just defined "for a field k and a prime p" is a theorem of the formal library, and an implementer who meets `SimultaneousRefinement k p` for an imperfect k holds a false proposition under a name the README calls proved. The instance: k = 𝔽_p(u), K = A = k, X one point, ι empty, m the valuation that is 0 on K^×, L = ∅. These are extension data (every clause about the σ_i is vacuous), K has characteristic p and is essentially of finite type over k, A is finitely generated with fraction field K. A Cartier frame of A needs a p-basis of K with trdeg(K/k) = 0 entries (3.1; in Lean the field `card_eq` forces `r = 0`), and the empty family is a p-basis only when K = K^p, which fails for 𝔽_p(u). So no finite set Z contains a frame for the one point, and SR_k is false; the same instance refutes the sentence "Cartier frames of A exist" in the Check *One trivial valuation* (README line 523), which is written at the generality of 6.2. The library proves the statement only for a perfect base: in S/Extension.lean the variable block that governs `exists_refinement` carries `[PerfectField k]` (OAI26lib line 160, with the theorem at line 286). The filed text states it with the hypothesis: section 4 of the filed text (board issue 40703) begins "Let k be perfect with p prime"; the package dropped it from the statement when it aligned the README with the Lean definition, so this is also a strengthening of a filed statement.

   The smallest repair: in 6.2 (line 514) define SR_k for a perfect field k of prime characteristic p, as filed, and give `SimultaneousRefinement` the binder `[PerfectField k]` (both headline theorems already have that instance in scope, so their statements do not change); or keep the definition and change the two sentences, "It is proved in OAI26lib" to "For k perfect it is proved in OAI26lib", and the Check to "for k perfect, Cartier frames of A exist". Either way add the instance above as a negative-control Check: over 𝔽_p(u) with K = A = k, the one-point instance has no frame. RC_k needs no change: over an imperfect k no finite cover exists, by the same count, so RC_k holds vacuously, and 9.1 already says where it is proved.

2. **F02** (P2) In the unit for DerivedDeRhamCohomology (p-bases of rings), clause (g), a family on which derivations "may be prescribed freely" need not be a p-basis

   The third bullet of (g) says that, for a regular local R essentially of finite type over a perfect k, a finite family is a p-basis exactly when the k-derivations of R into κ may be prescribed freely on it, and its route asserts that such a family has trdeg_k R members. For R = k[s, t] localised at (s, t) and the one-member family (s): every value c ∈ κ = k is taken at s by the derivation c·∂/∂s reduced to κ, so derivations may be prescribed freely on (s); but R has p-rank 2 and (s) is not a p-basis. The unit itself separates the two conditions in clause (b), where a derivation "is determined by its values on the x_i, which may be prescribed freely". The filed text has the same wording (the addition to DerivedDeRhamCohomology in section 5 of the filed text, board issue 40703); it is a slip there too.

   The smallest repair, in `additions/ddr-p-bases-of-rings.md`, clause (g) and its route: "a finite family is a p-basis exactly when every assignment of values in κ to its members is the restriction of exactly one k-derivation of R into κ", and in the route "A family on which derivations into κ are determined by, and may be prescribed freely on, their values has trdeg_k R members". On (s) the extension is not unique (∂/∂t may be added), so the corrected clause rejects it; on (s, t) it is unique. The README's use of (g) in 8.2 (a p-spanning family contains a p-basis) is the last clause and is unaffected.

**Summary.** Two findings (both P2), four small corrections and three format notes. The three headline statements, their routes, the 70 Checks of the README and the 18 Checks of the five supplier units were recomputed; apart from the two findings they hold. The restated supplier notions of `Suggested.lean` agree declaration by declaration with ResolutionInPositiveCharacteristic and ResolutionInPositiveCharacteristicPartV at their open heads.

## C01 — Two of the five supplier units carry ids that another open change also adds

The unit for DerivedDeRhamCohomology carries §0.27, which ResolutionInPositiveCharacteristicPartV (earlier in the merge order) adds as *p-bases of local rings and regularity over a perfect field*, the very section this unit builds on; the unit for LocalFieldsRamificationPartII carries §5.7, which ValuationsOfOrderedFields (later in the merge order) adds as *Overrings and convex subgroups*. The second to merge renumbers its addition and its citations. For §0.27 that is this package: the clause citations "DerivedDeRhamCohomology §0.27(a)", "(d)", "(f)", "(g)" in 3.1, 3.3, 4.2, 4.5, 6.2, 8.2, the Conventions, the Scope and the contracts, and those inside the unit for DefectOfValuedFields §8.5, will then name the other section until they follow.

## C02 — The Needs lines cite the five added sections by layer and description, the routes and Dependencies paragraphs by id

In 1.2, 1.4, 2.2, 3.2, 3.3, 4.2, 4.5, 8.2 and 8.3 the Needs line reads "LocalFieldsRamificationPartII Layer 5 (its section on graded rings of valuations)" and the like, while the route of the same section cites §5.7(a), and the layer's Dependencies paragraph cites §5.7. A reader cannot tell from the Needs line which unit is meant once the layer gains a second added section (see C01). Now that the units have ids, cite them in the Needs lines as the routes do.

## C03 — The Needs line of 9.1 omits the sections its statement names

The statement of RC_k in 9.1 refers to finite covers "(8.1)", to resolving centres "(7.1)" and to ResolutionInPositiveCharacteristicPartV §7.4, whose statement it is; its Needs line lists only ResolutionInPositiveCharacteristicPartV §§1.2 and 2.3. Add 7.1 and 8.1, and §7.4 (the contracts section already lists it for 9.1).

## C04 — ResolutionInPositiveCharacteristicPartIII is described in the present tense, but no text of it exists yet

The Neighbours paragraph, 6.2, the Downstream consumers and the Scope say that this roadmap "proves SR_k", "uses these statements at the generality stated here" and "owns" symbol heights, chains of valuations and capped motions. It is a target on the board with no design or README, and it is not in the merge order. Say that it is planned, and that the route of SR_k is outside this roadmap. (ResolutionInPositiveCharacteristicPartV's Scope gives the statement of the simultaneous refinement to Parts III and IV, while this roadmap states it in 6.2, as its filed text does; one of the two sentences should follow the other.)

## N01 — Process wording in the README and the units

"written for this roadmap", "written for ResolutionInPositiveCharacteristicPartV" (Conventions, Scope, contracts) and "as the specification of this roadmap asks" (contracts, DefectOfValuedFields §8.5) describe how the text was made; "Route (outline, following OAI26lib)" in 5.3 says the outline follows a source. The locators already say where each statement comes from.

## N02 — An undefined word in the outline of 5.3

"e a conductor for p-th roots" is used once and defined nowhere; from 3.1 it seems to mean an element e with e·f ∈ A whenever f^p ∈ A. Say so.

## N03 — Two Checks of the units for DefectOfValuedFields are loosely worded

In §2.7, "the values p·v(c_0) and p·v(c_1) + 1 of two terms never cancel" treats two of the p terms; the argument is that the values p·v(c_e) + e are distinct modulo p. In §8.5, "with the trivial valuation on F = k(t) and the t-adic valuation" means the t-adic valuation of F, trivial on k.

## Adversarial pass: record

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.1(b), Check | k ⊄ A: ℤ[t] ⊂ ℚ(t), p-adic | v(p) = −1 ≠ 0 | holds; Check correct |
| 1.2 Checks | L = {0}, U = {1/m}; ℤ² lex | ε between; a·ε + b·ε² > 0 iff a > 0 or (a = 0, b > 0) | hold |
| 1.3 | O = K; k[t]_(t); rank two | x = 0; x(t) = −ε, x(1/t) = ε; x(s) = −ε, x(t) = −ε² | hold |
| 1.4 | v(s) = 1, v(t) = 1/2 against degree | r = 1 < 2 = trdeg gr_u; v(t) ≠ u(t) | hypothesis needed; route recomputed (kernel argument) |
| 1.5 Checks | x², entry (0, 1) | φ(2) = 4 against 2·φ(1) = 2; (0, −1) underivable | hold |
| 2.1 API, Checks | f + g of one degree; 1/(1 + t); modified components at −ω + r | comp_d(f + g) = f + g; coefficient (−1)^(m−1) at −m; product rule c·t^r·λ(t^(n−r)g) on both sides | hold |
| 2.2 | J = ∅; χ(a, b) = a + b√2; χ = a + b | trivial weight; lead(s + t) = t; s + t homogeneous outside every P_d | holds; injectivity needed |
| 2.2(c) | finitely supported ℝ → ℕ | rank = continuum, strict inequality fails, non-strict lemma applies | holds |
| 3.1 Checks | n = 0; k[t]; cusp p = 2 | C_∅(f) = f^(1/p); C_0(t²) = t ∉ A; t²·t^j ∈ A | hold (k perfect) |
| 3.2, 3.3 Checks | (t), (1 + t), p = 2 | parities differ; 1 + (1 + t) = t of value −1 < 0 | hold |
| 3.4 (o)–(iii), Check | y = (1 + t), (t^(p+1)); x = (1 + t) | λ = −1, 0, 1 | hold; (i), (ii), (iii) recomputed |
| 3.5, 3.6 Checks | (s + t², t), p = 2; t² + t³ on the cusp | (s + t²) + t² = s of weight 1 < 2; components t², t³ | hold |
| 4.1 API, Checks | Taylor shift | deg σ_j f ≤ deg f − j; cost 2 fails at t; σ_j(t^p) = 0 for 0 < j < p | hold |
| 4.2(a) route, Checks | δ-bounds; cusp shift by 1 and by t^8 | δ(C_e) ≤ 2, r = 0: 2p ≤ 2pj, r ≥ 1: 2p²r ≤ 2pj; coefficient t^(−4) ∉ A; t^(2+10m) ∈ A | hold |
| 4.3, 4.4 Checks | shift of t by t²; shift of 1 + t by t, p = 2 | −2 + 1 = −1; σ_1(t) = t gives 0 > −1 | hold |
| 4.5 Checks | q = 1; q = 1 + t; q = 0; u = t + t², p odd | degree 1; σ_1 t = 1 + t; constant map; σ_1 t = 1/(1 + 2t) | hold |
| 4.6, 4.7 | word (1, 2), (1, 1)(1, 1) at p = 2; R ≥ 0 | 2 and ⊥; (r − j)c ≤ (r − j)(c − R) for r < j | hold |
| 5.1, 5.2, 5.3 Checks | Taylor shift, cost c | max(1, c)·deg; entry (1, max(1, x)) and (x, x); frame (t, t): m(t) = 1 ≠ 2 | hold |
| 6.1 Checks | g = m; g = 2·deg with L = {t} | entry; 2 ≠ 1 | hold |
| 6.2 | X = ∅; one point, k perfect; one point, k = 𝔽_p(u) | holds; holds; no frame exists | R01 |
| 7.1–7.4 Checks | cusp; M = {1}; −ε·ord_t; W + x at 1 + t; v(t) = 2 | depth ε; 1 against 1 − ε; 2 > 1 | hold |
| 8.1, 8.4 Checks | tilt family on k[t] | (1 − depth)·deg; r_x(f) = −deg f·depth | hold |
| 8.2 | cusp p = 2 at depth 0 and at −ε·ord_t | x(t) = 0; a ≥ 2, tilt = a − aε < a | holds; route steps 1–5 recomputed |
| 8.3 | steps 1–7 against 4.2–4.7, 5.1–5.3, 1.4, 1.5(a), 7.4 | cost identities W(d^(2p)) + c = W(x_i); cutoff through v ≤ W on G | holds given SR_k |
| 9.2 | J = ∅; cusp | trivial weight; I = a | holds given SR_k and RC_k |
| `SimultaneousRefinement` | k = 𝔽_p(u) = K, `PUnit`, `PEmpty` | `CartierFrame` empty | R01 |
| `ResolvingCentres` | imperfect k | `HasFiniteCover` false | vacuous, no change |
| `Weight.exists_of_grading` | J = ∅, f = 0 | both sides true | holds |
| unit SQE §3.5 | L or U empty; (iii) with δ below b/|e(g)| | dense without endpoints; |δ·e(g)| < b | holds |
| unit LFR §5.7 | ℤ/2; ℚ(t, e^t); coarsening supports | (1 + χ)(1 − χ) = 0; 1 < 2; supp v ⊆ supp w automatic | holds |
| unit DDR §0.27 | (c) products reaching x_i^p; (d) perfect subring; (g) on (s) ⊂ k[s, t]_(s,t) | f(x_i) = y_i^p; g(c) − f(c) ∈ (T)^(p^m); free but not unique | (g) R02; rest holds |
| unit DVF §§2.7, 8.5 | (b) count; (d) composite; k = 𝔽_p(u) | p^m ≤ (Γ : pΓ)[κ : κ^p]; least W-value terms; (u, t) has 2 > 1 members | hold |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SaturationAndQuantifierElimination §§0.4 and 3.1 | yes, main | yes | Keisler's theorem; the language |
| 1.2 | SaturationAndQuantifierElimination Layer 3 (countable ordered groups in saturated divisible groups) | unit §3.5 | yes | clauses (i), (iii) |
| 1.3 | LocalFieldsRamificationPartII §5.3 | yes, main | yes | Abhyankar inequality |
| 1.4 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (a), (c); see C01, C02 |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | yes, open head | yes | induction and closure |
| 2.1 | ResolutionInPositiveCharacteristicPartV §1.1 | yes, open head | yes | |
| 2.2 | ResolutionInPositiveCharacteristic §4.1 | yes, open head | yes | |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | graded-domain clause of (b) |
| 3.1 | ResolutionInPositiveCharacteristicPartV §2.1 | yes, open head | yes | (a), (d), API |
| 3.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes, open head | yes | (c) |
| 3.2 | DefectOfValuedFields §0.3 | yes, main | yes | |
| 3.2 | DefectOfValuedFields Layer 2 (valuation p-bases) | unit §2.7 | yes | the definition |
| 3.3 | DefectOfValuedFields Layer 2 (valuation p-bases) | unit §2.7 | yes | (a) |
| 3.3 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a); see C01 |
| 3.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (a) |
| 4.1 | JetSchemesAndArcSpaces §0.2 | yes, main | yes | |
| 4.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a), (d), (f) |
| 4.5 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a), (d) |
| 7.1 | ResolutionInPositiveCharacteristicPartV §1.2 | yes, open head | yes | |
| 7.2 | ResolutionInPositiveCharacteristicPartV §1.3 | yes, open head | yes | |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.4 | yes, open head | yes | (c) |
| 7.4 | ResolutionInPositiveCharacteristicPartV §1.4 | yes, open head | yes | (d) |
| 8.1 | ResolutionInPositiveCharacteristicPartV §2.3 | yes, open head | yes | |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | yes, open head | yes | regular and formally smooth |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | yes, open head | yes | depth 0, the centre |
| 8.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a), (f), last clause of (g) |
| 8.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (c), for A = K |
| 8.4 | ResolutionInPositiveCharacteristicPartV §2.4 | yes, open head | yes | (b) |
| 9.1 | ResolutionInPositiveCharacteristicPartV §§1.2 and 2.3 | yes, open head | yes | §7.4 named in the statement, not on the line (C03) |
| 9.2 | ResolutionInPositiveCharacteristic §§3.3, 4.1 and 4.2 | yes, open head | yes | `GAR` identical in both Lean files |
| DefectOfValuedFields 2.7 | DerivedDeRhamCohomology §0.23 | yes, main | yes | p-bases of a field with `[K : Kᵖ]` finite, by p-monomials; the definition the unit uses |
| DefectOfValuedFields 2.7 | LocalFieldsRamificationPartII §5.7 | unit §5.7 | yes | (a): `gr_v K`, principal symbols, each nonzero homogeneous piece a line over the residue field |
| DefectOfValuedFields 8.5 | DerivedDeRhamCohomology §0.27 | unit §0.27 | yes | (f): p-rank bound with equality for finitely generated extensions, p-bases as separating transcendence bases over a perfect field; see C01 |
| DefectOfValuedFields 8.5 | LocalFieldsRamificationPartII §§5.3 and 5.7 | §5.3 on main; unit §5.7 | yes | Abhyankar inequality; (c): `trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v` |

## Checks run

Dependency check: `depcheck: 140 roadmaps, 694 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (pull request 7897 at 7146d9a); ResolutionInPositiveCharacteristic (pull request 7690 at 02752b8)`; `sections: 0 finding(s) against f810aee44b56`.

## Headline theorems and padding

The headlines are 2.2(b), 8.3 and 9.2; all three are stated (`Weight.exists_of_grading`, `exists_valuationFamily_hasFiniteCover`, `gar_of_simultaneousRefinement_of_resolvingCentres`), and the module docstring says so. Every other declaration is a definition that one of the three statements mentions, directly or through `GAR`, `SimultaneousRefinement` or `ResolvingCentres`; none follows by one tactic, restates a definition or mirrors a Check. No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder.

## Verified sound

- Declarations read: all 42 of `Suggested.lean` (19 named declarations and their fields), against the elaborated signatures; the 6 declarations of the five unit files.
- Restated supplier notions: the 12 shared with ResolutionInPositiveCharacteristic agree with that file at its head (`IsMonomialIdeal` up to its explicit binders), and 27 of the 28 shared with ResolutionInPositiveCharacteristicPartV are identical to that file's; `CartierFrame.IsAdapted` is more general here (any value group), as 3.2 and the Scope say.
- Targets read: all 36 sections, the worked example, and the five units; 70 Checks of the README and 18 of the units recomputed.
- Sibling citations checked: 30 Needs items (table above), and the sections named in the Scope (LocalUniformization §§0.1, 1.2, NashBlowups §§5.1–5.3, EnhancedDerivedSheaves §E1.6, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, ValuationsOfOrderedFields §4.2) exist where cited.
- Unit placement: each unit takes the form of its layer's last unit on main (a bold label after **5.6** in LocalFieldsRamificationPartII, headings elsewhere) and the next free id there; no unit carries a record line or a gap.
- Pinned declarations opened: `TauCeti.IsPBasis`, `TauCeti.IsPBasis.fintypeBasis`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`, `TauCeti.IsPBasis.coordDerivation`, `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`, `Valuation.gauss` (with a radius, so the case M = ℕ of §5.7(b) is covered for every γ), `Valuation.le_gauss_iff`; Mathlib `Module.Free.exists_linearMap_injective_of_lift_rank_lt`, `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le`, `Real.rank_rat_real`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, `WithZero.log`, `WithZero.exp`, `RingHom.rangeRestrictFieldEquiv`, `Algebra.EssFiniteType`, `UniqueSums`, `ArchimedeanClass.mk` with `mk 1 = 0`.
- Locators verified: 6. OAI26lib S/Extension.lean: `ExtensionData` (line 53), `Refines` (line 74), `refines_self` (line 80), `exists_refinement` (line 286); Tei03 §2.3 (line 497, printed page 11) and Proposition 3.5 (line 929).
- No library near-match: none of the 19 declarations is in the pinned Mathlib or Tau Ceti.
- Filed text: 11 sections and 4 additions compared; departures: R01 (section 4, the hypothesis "k perfect" dropped from the statement). R02 is a filed statement found false as worded, not a departure. The shared vocabulary of sections 1(a), 2, 3 and 8 is carried as citations of ResolutionInPositiveCharacteristicPartV; the filed citation of ClassicalAdicEtaleCohomology §5.3 for the one-variable Gauss valuation is carried as the Tau Ceti declaration `Valuation.gauss`; the transcendence-defect clause of the filed addition on graded rings stands in the unit for DefectOfValuedFields §8.5(a), because LocalFieldsRamificationPartII precedes DefectOfValuedFields.

Source independence: 8 passages compared with 2 sources (the docstrings and structures of OAI26lib S/Extension.lean against 6.1, 6.2 and the Layer 6 opening; Tei03 §2.3 and Proposition 3.5 against the unit for LocalFieldsRamificationPartII), none shared; largest share OAI26lib, 48 of the 49 source citations; contents compared with OAI26lib through its folders as the README's locators give them (the layers mix its Graded, Simultaneous, LogValuation, Frobenius and ValueField folders, and no layer matches one folder): independent. Only one file of OAI26lib could be read.

Research link: 9.2 gives the graded affine statement to which ResolutionInPositiveCharacteristic reduces log resolution by one blow-up over perfect fields of positive characteristic, an input of DivisorClassesOnSurfacesOverFiniteFields; the source is the OpenAI formal library (2026). Rests on the README's Summary and on S/Extension.lean of that library; the supplier unit cites Teissier (2003).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the unrefereed OpenAI collection (github.com/openai/math, lean/OAI, checked from the cached S/Extension.lean), which meets the published-mathematics and importance tests. Field: commutative algebra and valuation theory. Personal mathematics: no author matches the pull request's. Fit: built on Tau Ceti's p-bases and Mathlib valuations.

## Not verifiable

- The other locators into OAI26lib (every file but S/Extension.lean, some 44 citations): the sources cache holds that one file. In particular `affine_resolution`, the three declarations named in 9.1, and the outlines of 5.1(ii) (multiplicativity of the maximum over words) and 5.3, which the README leaves to the library.
- Elaboration of `Suggested.lean` and of the five unit files: no Lean was run in this pass; the signatures were read from the recorded elaboration.
- The parenthesis of maintainers' decision 1 ("tensor geometry and what is built on it") against this subject: the repository is the one named; whether these files are built on its tensor geometry could not be read.

## Questions for the author

- 5.1(ii): is the maximum over words multiplicative for motions that do not commute, with costs in an arbitrary ordered group? The outline's window induction could not be checked against the library's file.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` uses declaration names of openai/math (lean/OAI, Apache-2.0, copyright line unfilled): `ExtensionData`, `Refines`, `FormalMotion`, `HasCutoff`, `CartierFrame`, `Weight`; field names and statements are rewritten (compared with S/Extension.lean only).
- Licence: `sources.toml` records the GitHub copy of OAI26lib with licence class `author-page`.
- Not tested: OAI26lib has 48 of the 49 source citations; only S/Extension.lean was readable, so wording and arrangement were compared against that file and the folder names alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0d01f83babb00fd8fd0fcce81044c7e098dd88d6", "job": "RT-ResolutionInPositiveCharacteristicPartII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
