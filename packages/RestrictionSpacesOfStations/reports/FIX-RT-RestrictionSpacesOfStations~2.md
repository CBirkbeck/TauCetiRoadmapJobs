# FIX-RT-RestrictionSpacesOfStations~2

Repair of red-team round 2 (passes a and b) on `packages/RestrictionSpacesOfStations`. Both passes accepted the roadmap and raised no F-finding. Between them they raised two small corrections and five format notes; two of the notes are the same remark. All are applied.

Files changed:
- `README.md`: clause heads of 1.5(a), 1.6(c), 1.6(d), 3.12(b) and 3.12(c); the routes of 1.7(a) and (c); 4.14(c) and the route of 4.14(d); the Locators of 5.17 and 5.19.
- `additions/torsion-lengths-type-bm.md`: the route paragraph and the *Needs:* line of the unit §3.68.

Unchanged: `Suggested.lean`, `additions.json`, `design/plan.json`, `metadata.toml` and `sources.toml`.

The finding settled in round 1 as not actionable (1a/F01, the unsigned citations of the three HyperfiniteLengthCategories roadmaps) was not re-raised. Both passes checked the reason again at this head.

## RT-RestrictionSpacesOfStations~2a/C01 (small correction) — applied

The unit §3.68 now names the declarations of the pinned Tau Ceti that prove its count over a discrete valuation ring. One sentence is appended to its "To prove this" paragraph. Over a discrete valuation ring O, for N ≅ ∏_i O/𝔪^(e_i), it names:
- `TauCeti.IsDiscreteValuationRing.length_quotient_pow_maximalIdeal_smul_top` (ℓ(N/𝔪^tN) = Σ_i min(t, e_i));
- `TauCeti.IsDiscreteValuationRing.finrank_pow_maximalIdeal_smul_top_quotient_smul_top` (𝔪^(j−1)N/𝔪^jN has dimension #{i : e_i ≥ j});
- `TauCeti.IsDiscreteValuationRing.exists_equiv_of_linearEquiv_pi_quotient_pow` (positive exponents are unique up to order).

The sentence then gives the reduction that makes them apply to every M of the unit. An element of R outside (π) is coprime to π^n, so it acts invertibly on M. M is therefore a module over the localisation of R at (π), with the same submodules, lengths and type. That localisation is a discrete valuation ring (Mathlib `IsLocalization.AtPrime.isDiscreteValuationRing_of_dedekind_domain`, with the instance `IsPrincipalIdealRing.isDedekindDomain`). The four names are appended to the unit's *Needs:* line.

All four declarations exist at the pins:
- the three Tau Ceti ones in TauCeti/Algebra/Module/DiscreteValuationRing/ElementaryDivisors.lean, under `[CommRing R] [IsDomain R] [IsDiscreteValuationRing R]`;
- the Mathlib one in Mathlib/RingTheory/DedekindDomain/Dvr.lean, with hypotheses `[IsDedekindDomain A]`, `P ≠ ⊥` and `P.IsPrime`.

The letter O avoids a clash with the R of the unit and the S = R/(π^B) of its route for (iv). The statement of the unit is unchanged.

## RT-RestrictionSpacesOfStations~2b/C01 (small correction) — applied

The parenthesis in 4.14(c) changes from "(this comparison needs no flow law: it uses no law of rank or ent, only the monotonicity of sums in the preorder …, which that section proves for every flow)" to "(the proof of this comparison uses none of the laws of rank and ent of PressureLawsAndTaggedPacketsPartV §1.2(b)–(f), only the definition of ent and the preorder of SimultaneousArithmeticRealizationPartII §1.1(b), in which y ≤ z gives ent y ≤ ent z and w + y ≤ w + z for every deck w)".

The reviewer is right that the old wording conflicts with 4.14(a). There, ent is that of PressureLawsAndTaggedPacketsPartV §1.2, which opens "Let F satisfy the flow laws". The new wording also names the monotonicity of ent in the preorder, which the proof uses. SimultaneousArithmeticRealizationPartII §1.1(b), at its open head, states it before its words "Under the flow laws".

I changed the reviewer's proposed wording slightly, so that it names both facts the proof uses. The proof: y ≤ z gives y + y ≤ y + z ≤ z + z, so by induction m·y ≤ m·z and then x + m·y ≤ x + m·z. Therefore ent(x + m·y) ≤ ent(x + m·z), and adding −ent y ≤ −ent z gives the claim. The statement still stands under the opening words of (c), as corrected at the design stage (F03).

## RT-RestrictionSpacesOfStations~2a/N01 (format note) — applied

The Locators line of 5.17 now ends "; the legality of ht is proved in the collection's Lean development." Every Locators line of the README now carries the filed status. The filed "What the statuses mean" gives that status to every restated Lean statement, and `QGauge.legal_ht` is one. The status is carried as filed. The library file itself was not readable, as both passes record.

## RT-RestrictionSpacesOfStations~2a/N02 (format note) — applied

The five clauses whose filed form held a definition now open by naming it:
- 1.5(a): "The definitions above;"
- 1.6(c): "The definitions above of cells, clip, μ_s and ν_s."
- 1.6(d): "The definition above of the restriction s|(l, r)."
- 3.12(b): "The definition above of split subobjects."
- 3.12(c): "The definition above of sized views."

This matches 1.2(a) and 1.6(a). Pattern check: in the filed text, §§1, 3, 4, 9 and 18 place their definitions in the unlettered opening paragraph, as the README does. These five are the only clauses affected.

## RT-RestrictionSpacesOfStations~2a/N03, RT-RestrictionSpacesOfStations~2b/N02 (format note) — applied

In the route of 4.14(d), the citation "(PressureLawsAndTaggedPacketsPartV §1.2(c), second bullet)" becomes "(PressureLawsAndTaggedPacketsPartV §1.2(c), first statement of its third bullet, which follows from the second)", introduced as "The rank form of data processing". The later entropy step now cites "(…§1.2(c), second statement of its third bullet)".

I checked this at that roadmap's open head (aa68aba). The third bullet ("Hence, …") states the rank form rank(x, v, t) ≤ rank(y, v, t) + w·(ent(y + x) − ent(y)) and then the entropy form for full y. The route of that section says the rank form takes b = 0 and φ = id in the second bullet. The same citation occurs nowhere else in the README.

## RT-RestrictionSpacesOfStations~2b/N01 (format note) — applied

Route of 1.7(a): "(§1.2(d) there)" → "(HyperfiniteLengthCategoriesPartII §1.2(d))". Route of 1.7(c): "(§1.2(c) there)" → "(HyperfiniteLengthCategoriesPartII §1.2(c))".

Pattern: the README had one more "§… there", in the Locators of 5.19: "(SlopesOfHermitianVectorBundles §1.5, through §1.4 there)". It now reads "through SlopesOfHermitianVectorBundles §1.4". This roadmap has a §1.4 of its own (kits), so the bare sign misread there too. SlopesOfHermitianVectorBundles §1.4 ("Degrees along a linear map") is on main, nested under RiemannHypothesisForDirichletLFunctions.

## Adversarial pass on the changed text

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.5(a), 1.6(c), 1.6(d), 3.12(b), 3.12(c), new clause heads | 1.6 with a = 1, b = 2, t = 1, cell (1, 3/2); the restriction s\|(1, 3/2) | clip fixes 1 and 3/2; μ_s = log 1.5 ≈ 0.4055, ν_s = 1/3; the restriction has band (1, 3/2), thickness 1, μ = 0.4055 = μ_s(1, 3/2) | the heads name definitions the clauses already use; no statement changes | heads added |
| 4.14(c), comparison and its parenthesis | m = 0, x = point(0), y = point(0), z = the deck u of the fresh packet on two points (ent u = log 2, 0 ≤ u); m = 1, same decks | m = 0: gap_0(x, y) = 0 and gap_0(x, z) = −log 2. The comparison fails, and so does its hypothesis ent z ≤ ent y (log 2 > 0). m = 1: gap_1(x, z) = 2 log 2 − 0 − log 2 = log 2 ≥ 0 = gap_1(x, y). Proof steps: y + y ≤ y + z ≤ z + z, so m·y ≤ m·z, x + m·y ≤ x + m·z and ent(x + m·y) ≤ ent(x + m·z) | the hypothesis ent z ≤ ent y is needed; the parenthesis names exactly the two facts used | reworded |
| 4.14(d), rank form | third bullet with its y := retime(x, 0) (FullAt 0), its x := retime(y, 0) (StartsGE 0), d := 0, w := d_v, t := exact(d_v, f) | t is additive and bounded by 0 + w; the conclusion rank(retime(y, 0), v, t) ≤ rank(retime(x, 0), v, t) + d_v(ent(x + y) − ent x) uses ent(retime(·, 0)) = ent (PressureLawsAndTaggedPacketsPartV §1.2(b)) | the inequality the route uses is the one cited | citation sharpened |
| 4.14(d), entropy form | its y := x (Full), its x := x, φ = id, b = 2m·y | ent(2m·y + x + x) ≤ ent(2m·y + x) + ent(x + x) − ent x = ent(x + 2m·y) + δ(x) | matches the route | citation sharpened |
| 5.17, status of legality | `QGauge.legal_ht`; Status line "definitions; legality T1" | one Lean statement (legality of ht), route "a weight is legal" | status line and Locators now agree with the filed status | phrase added |
| 1.7(a), (c), citations | HyperfiniteLengthCategoriesPartII design, §1.2 | (c) "G < G′ means 1 ≺_v(G) v(G′)", a linear order; (d) moderate and tiny elements, with moderate passing to larger scales | both statements used are there | name written |
| 5.19 Locators, SlopesOfHermitianVectorBundles §1.4 | main | heading "1.4 Degrees along a linear map", next to §1.5 "Supermodularity of the degree" | exists with the subject named | name written |
| §3.68, the DVR declarations and the reduction | ℤ/p ⊕ ℤ/p³ over ℤ_(p), e = (1, 3); R = ℤ, π = 3, M = ℤ/9, s = 2; M = ℤ/3 ⊕ ℤ/2 | Σ_i min(2, e_i) = 1 + 2 = 3 = d_M(2), as in the unit's first Check (0, 2, 3, 4, 4); #{i : e_i ≥ 2} = 1 = λ′_2; 2·5 = 10 ≡ 1 mod 9, so 2 acts invertibly; on ℤ/3 ⊕ ℤ/2, 2 kills the second summand, but that module is not killed by a power of 3, so it is excluded by the unit's hypothesis | the reduction holds exactly under the unit's hypothesis | sentence and Needs names added |

## Supplier citations of the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.7 (route) | HyperfiniteLengthCategoriesPartII §1.2(d) | yes (accepted design on the board) | yes | moderate at a scale passes to every larger scale |
| 1.7 (route) | HyperfiniteLengthCategoriesPartII §1.2(c) | yes (accepted design on the board) | yes | linear order of scales |
| 4.14(c) | PressureLawsAndTaggedPacketsPartV §1.2(b)–(f) | yes (open head aa68aba) | yes | named as the laws the proof does not use |
| 4.14(c) | SimultaneousArithmeticRealizationPartII §1.1(b) | yes (open head 31ebd7a) | yes | "x ≤ y gives ent(x) ≤ ent(y), … and w + x ≤ w + y for every deck w", before "Under the flow laws" |
| 4.14(d) (route) | PressureLawsAndTaggedPacketsPartV §1.2(c), third bullet | yes (open head aa68aba) | yes | rank form, then entropy form for full y |
| 5.19 (Locators) | SlopesOfHermitianVectorBundles §1.4 | yes (main) | yes | a comparison only; not on a *Needs:* line |

No *Needs:* line of the README changed.

## Checks

**Elaboration.** `lake env lean packages/RestrictionSpacesOfStations/Suggested.lean`, run from the content checkout: four warnings `declaration uses 'sorry'` (lines 75, 82, 90, 98), no errors. The file has no `TauCeti.*` import and is unchanged this round.

**Binders.** I elaborated a scratch copy with `#check @name` for all nine declarations. The types are unchanged and agree with the README:
- `rowSumSize`, `logHouse`, `rowHt` and `Clears` have `[Field K] [NumberField K]`, with `[Fintype m] [Fintype n]` where they take a matrix.
- `commonPrice` has the same binders, with α arbitrary.
- `rowHt_mul_le` and `rowHt_add_le` have `Fintype` on every index type.
- `exists_clears_of_commonPrice_lt` and `commonPrice_mul_le` have `[Finite α] [Nonempty α]`.

**Dependency check:**

```
depcheck: 140 roadmaps, 694 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Section check:**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a)
sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Gate failures listed in the brief: none.

## For the maintainer

- No name that another roadmap cites changed: no section id, clause letter, Lean name or heading moved. Consumers citing 1.5(a), 1.6(c), 1.6(d), 3.12(b) or 3.12(c) for a definition now find it named in the clause.
- The unit §3.68 keeps its id, title and statement. Only its route and *Needs:* line grew, by three Tau Ceti declarations and one Mathlib declaration.
- Ownership was not re-examined beyond the changed citations. No construction was added.
- For 1a/F01 of round 1: once HyperfiniteLengthCategories and its Parts II and III have pull requests, sign their ids on the *Needs:* lines and in the Dependencies paragraphs.

## Beyond the filed text

- §3.68 (the filed addition of §9): the route names the Tau Ceti declarations for the discrete valuation ring case, and gives the reduction to the localisation at (π).
- 4.14(c): the parenthesis names the two facts of SimultaneousArithmeticRealizationPartII §1.1(b) that the proof uses.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §5(a) | 1.5(a) | same: the clause opens with the definitions of the paragraph above, which is where the filed (a) had them |
| §6(c), §6(d) | 1.6(c), 1.6(d) | same: the clauses name the definitions of cells, clip, μ_s, ν_s and of the restriction (filed "trim") that the filed clauses held |
| §7 (Route) | 1.7, route of (a) and (c) | same: the filed "(§2(d))" and "(§2(c))" of HLC II are written as HyperfiniteLengthCategoriesPartII §1.2(d) and §1.2(c) |
| §12(b), §12(c) | 3.12(b), 3.12(c) | same: the clauses name the definitions of split subobjects and sized views that the filed clauses held |
| §14(c) | 4.14(c) | corrected: F03 (carried as corrected: "Under the flow laws"). The filed parenthesis "(no laws needed)" is reworded to say which laws its proof avoids and which facts it uses (RT-RestrictionSpacesOfStations~2b/C01) |
| §14 (Route of (d)) | 4.14(d), route | same: the filed "data processing (PL-V §2(c))" now names the third bullet of PressureLawsAndTaggedPacketsPartV §1.2(c) |
| §17 (Status) | 5.17, Locators | same: the filed general status ("every Lean statement restated here … is proved in the collection's Lean development") is stated for the legality of ht |
| §19 (Classification) | 5.19, Locators | same: the filed "SlopesOfHermitianVectorBundles §1.5, through §1.4" is written with the name before both ids |
| §9 (the addition) | ClassicalArithmeticCompletion §3.68 (unit) | same statement; its route names the Tau Ceti declarations for the discrete valuation ring case |
