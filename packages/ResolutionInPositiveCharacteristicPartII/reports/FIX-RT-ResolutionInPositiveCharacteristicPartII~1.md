# FIX-RT-ResolutionInPositiveCharacteristicPartII~1

Two red-team reviews of the board's pull request: RT-ResolutionInPositiveCharacteristicPartII~1a (one finding, F01, called R01 in its own tables; small corrections C01–C06; format notes N01–N03) and RT-ResolutionInPositiveCharacteristicPartII~1b (findings F01 and F02, called R01 and R02 in its tables; small corrections C01–C04; format notes N01–N03). The two F01s are the same finding and are settled once. Every small correction and format note was applied, except one that I dispute in part (its section is below).

## RT-ResolutionInPositiveCharacteristicPartII~1a/F01, RT-ResolutionInPositiveCharacteristicPartII~1b/F01 (P2) — applied

The finding is right. As defined, `SimultaneousRefinement k p` had no perfectness hypothesis. Counterexample: k = 𝔽_p(u), K = A = k, X = `PUnit`, ι = `PEmpty`, no marks, m trivial. These are extension data, since every condition on the σ_i is vacuous. A `CartierFrame` needs `r = 0` (`card_eq`, trdeg 0), and the empty family would then have to be a `TauCeti.IsPBasis`. At the pin that means span over K^p of {1} = ⊤, i.e. K = K^p, which fails because u ∉ K^p. The library's statement has the hypothesis: OAI26lib line 160 (`variable … [PerfectField k] …`, still in force at `exists_refinement`, line 286). The filed §4 has it too ("Let k be perfect with p prime").

Changed:
- README 6.2: "for a field k and a prime p … it is used for k perfect of characteristic p" → "for a perfect field k and a prime p". The Check *One trivial valuation* now says "Cartier frames of A exist, k being perfect". A new negative-control Check, *Perfectness is needed*, gives the instance above. Examples line updated to match.
- `Suggested.lean`: `SimultaneousRefinement` gains `[PerfectField k]` and its docstring says so.
- The same pattern: `ResolvingCentres` / 9.1 had the same omission, against filed §9 ("Let k be perfect") and against ResolutionInPositiveCharacteristicPartV §7.4, whose statement it names and which is stated for perfect k. Both get the binder and the wording "for a perfect field k". RC_k was true (vacuously so for imperfect k), but it now matches the filed text and §7.4.

Both theorems that use these statements already carry `[PerfectField k]`, so their elaborated types are unchanged apart from the instance argument they now pass (checked below).

## RT-ResolutionInPositiveCharacteristicPartII~1b/F02 (P2) — applied

The finding is right. Take R = k[s, t]_(s,t) and the family (s). Every value c ∈ κ = k at s is reached by c·∂/∂s, so derivations "may be prescribed freely" on (s). But R has p-rank 2, so (s) is not a p-basis. The intended condition is that restriction Der_k(R, κ) → κ^family is a bijection.

Changed, `additions/ddr-p-bases-of-rings.md`, clause (g), third bullet: "exactly when the k-derivations of R into κ may be prescribed freely on it" → "exactly when every assignment of values in κ to its members is the restriction of exactly one k-derivation of R into κ".

The route now reads "derivations into κ are determined by their values, which may be prescribed freely". It also spells out the forward direction: by (b), and because derivations kill k = k^p, they are k-linear. The README uses only the last clause of (g) (in 8.2), which is unaffected.

## RT-ResolutionInPositiveCharacteristicPartII~1a/C01, RT-ResolutionInPositiveCharacteristicPartII~1b/C02 (small correction) — disputed

These corrections ask the nine `*Needs:*` lines to cite the five supplier units by id (§5.7, §3.5, §0.27, §§0.3 and 2.7) instead of by layer and title.

I applied it, ran the section check, and got 11 `UNRESOLVED:` lines, one per id. Examples: "README.md:70: SaturationAndQuantifierElimination §3.5: not in the README", "…:239: DerivedDeRhamCohomology §0.27: not in the README", "…:229: DefectOfValuedFields §2.7: mentioned in the README, never defined". The section check reads each supplier as it is on main, and the units only enter the suppliers when the worker applies them. An `UNRESOLVED:` line is a defect of the README, so I reverted the nine lines.

The layer form names the unit by its layer and its subject ("LocalFieldsRamificationPartII Layer 5 (its section on graded rings of valuations)"). That still picks out one section if the layer gains another added section, which answers ~1b/C02's concern. The routes, the Dependencies paragraphs and the supplier contracts already give the ids. ~1a/C01 itself makes the change conditional on the units being in the suppliers ("When the units are in the suppliers …"), and that is not yet so.

The two additions that ride on these lines were kept: 4.6 and 6.1 on the line of 8.3 (~1a/N01), and 7.1, 8.1 and ResolutionInPositiveCharacteristicPartV §7.4 on the line of 9.1 (~1b/C03). With them the section check reports 0 findings.

## Small corrections and format notes applied

- ~1a/C02, ~1b/C01 (two adders of one id): remarks only, no edit. See the maintainer notes.
- ~1a/C03: in clause (g), first bullet, the dimension count is now cited from clause (c) of the section *p-bases of local rings and regularity over a perfect field*. The bound ≥ trdeg_k R is given its reason. The new targets of (g) stay. The two Checks stay: they test clauses (a) and (g) of this unit.
- ~1a/C04: in clause (e), "a p-basis containing the image of a p-spanning family of k" → "a p-basis of which the image family of a p-spanning family of k is a subfamily". The étale clause now says "the image family … is itself a p-basis".
- ~1a/C05: the Conventions, the Scope (ResolutionInPositiveCharacteristic bullet), the module docstring and the docstrings of `IsMonomialIdeal` and `IsBlowupPoint` now name LocalUniformization §2.6 and SchemeAndStackFoundations §4.26. These are the owners that ResolutionInPositiveCharacteristic §3.3 restates at its head. "Blow-up points inside K" leaves that roadmap's ownership list.
- ~1a/C06: "§2.7 there" → "DefectOfValuedFields §2.7". Dropped "as the specification of this roadmap asks".
- ~1a/N01: 8.3 needs 4.6 and 6.1. Layer 8 Dependencies: "4.1–4.7, 5.1–5.3, 6.1, 6.2".
- ~1a/N02: the SaturationAndQuantifierElimination unit's needs line is now §§0.1, 0.4 and 3.1.
- ~1a/N03: in the LocalFieldsRamificationPartII unit, clause (c) now defines trdeg_k of a ring (the largest number of algebraically independent elements; for a domain, that of its fraction field). It also says how the inequality passes from A/supp v to A.
- ~1b/C03: 9.1 needs 7.1, 8.1 and ResolutionInPositiveCharacteristicPartV §§1.2, 2.3 and 7.4. The Layer 9 Dependencies match.
- ~1b/C04: applied in timeless wording rather than "planned". In the Neighbours paragraph, 6.2, the Downstream consumers and the Scope, the route of SR_k "lies outside this roadmap and is the subject of" ResolutionInPositiveCharacteristicPartIII. The phrases "proves SR_k", "owns" and "its own sections" are gone. The Cartier filtration is "used by … the route of SR_k".
- ~1b/N01: removed "written for this roadmap", "written for it" and "written for ResolutionInPositiveCharacteristicPartV" (Conventions, Scope, contracts). "Route (outline, following OAI26lib)" → "Route (outline)".
- ~1b/N02: 5.3 defines a conductor for p-th roots as a nonzero e ∈ A with e·f ∈ A whenever f ∈ K and f^p ∈ A, as the denominator of a frame is by 3.1.
- ~1b/N03: in the DefectOfValuedFields §2.7 Check, "the values p·v(c_e) + e, 0 ≤ e < p, of the terms are distinct modulo p". In the §8.5 Check, "the t-adic valuation of F = k(t), trivial on k".

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| SR_k, k perfect (6.2) | X = ∅; K = A = k perfect, X a point, ι = ∅, m trivial; K = k(t), A = k[t], m = deg | Z = ∅; frame (∅, 1): empty family a p-basis as K = K^p, C_∅(f) = f^(1/p) ∈ A, m(1) = 0 = g(1); frame ((t), 1): term degrees p·deg c_e + e distinct mod p, so orthogonal for deg | holds | none |
| SR_k without perfectness | k = 𝔽_p(u), K = A = k, X a point, ι = ∅ | `card_eq` forces r = 0; span_{K^p}{1} = K^p ≠ K as u ∉ K^p | false, so the hypothesis is needed | hypothesis restored; negative Check |
| RC_k, k perfect (9.1) | M = {1}; k imperfect | S = {1} resolves; centred valuations nonempty (trivial x, `ArchimedeanClass.mk 0 = ⊤ > 0`) but no frame, so no finite cover | true; the old reading was vacuous for imperfect k | binder as filed and as in PartV §7.4 |
| 8.3, 9.2 Lean | binders | `[PerfectField k]` in scope in both; `#check` shows `SimultaneousRefinement k p` and `ResolvingCentres k p` with the same instance | unchanged | none |
| DDR §0.27(g) corrected | R = k[s,t]_(s,t): (s), (s,t), (s²,t) at p odd, (s,t,s+t); R = k[s,t]_(s), κ = k(t): (s,t) | dim Der = 2; (s): onto, kernel ∋ ∂_t, so rejected; not a p-basis. (s,t): bijective, p-basis. (s²,t): D(s²) = 2s·D(s) ↦ 0 in κ, so not onto; s needs the coefficient 1/s ∉ R, so not a p-basis. (s,t,s+t): not onto, not p-independent. k[s,t]_(s): 1 + 1 = 2, (s,t) bijective and a p-basis | criterion agrees with p-basis on every instance | statement and route |
| DDR §0.27(e) subfamily | k = 𝔽_p[s₁,s₂] → 𝔽_p[s]; 𝔽_p[s] → 𝔽_p[s,t]; 𝔽_p[s] → 𝔽_p[s]_(s) | (s,s) is no subfamily of a p-basis (x₁ = x₂ breaks p-independence) and R = k/(s₁ − s₂) is not formally smooth, as I ≠ I²; (s) ⊂ (s,t) and R is smooth; (s) is a p-basis of the localisation and R is étale | holds in the family reading | wording |
| DDR §0.27(g), first bullet | k[t²,t³] at the origin; k[t]_(t) | 2 + 0 ≥ 1 + 0, strict, not regular; 1 = 1, regular | agrees with PartV §0.27(c) | cited |
| LFR §5.7(c) | A = k[s,t]/(st), v the s-adic order on A/(t̄) = k[s] | gr_v A = k[σ], trdeg 1; `Algebra.trdeg` of A is 1 ((s) independent, (s,t) not, as st = 0) | 1 ≤ 1 | wording |
| DVF §2.7 Check | p = 3, 𝔽_3(t) | values 3v(c₀), 3v(c₁) + 1, 3v(c₂) + 2, residues 0, 1, 2 mod 3 | no cancellation | wording |
| DVF §8.5 Check | k = 𝔽_p(u), F = k(t), t-adic | rr 1 + 0 = 1 = trdeg; [F : Fᵖ] = p² = p·p; basis (t, u) of 2 > 1 members | holds | wording |
| 5.3 conductor | cusp k[t²,t³], p = 2; k[t] | d = t²: f = t^m with t^(2m) ∈ A gives t^(m+2) ∈ A; e = 1 fails on the cusp (t² ∈ A, t ∉ A) and works on the normal k[t] | definition separates | definition added |
| 9.1 needs | PartV §7.4 at its open head | "Let k be a perfect field of prime characteristic p … has a resolving centre" | states what is used | needs line |
| C05 attributions | ResolutionInPositiveCharacteristic §3.3 at its open head | its *Lean:* line says `IsBlowupPoint` restates LocalUniformization §2.6; its needs line names SchemeAndStackFoundations §4.26 for monomial ideals | true | wording |

## Supplier citations of the changed `*Needs:*` lines

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head | yes | marked algebras, resolving centres |
| 9.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head | yes | valuation families, finite covers |
| 9.1 | ResolutionInPositiveCharacteristicPartV §7.4 | open head | yes | the statement named RC_k, for perfect k |
| 8.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (c), unchanged |
| SaturationAndQuantifierElimination 3.5 | SaturationAndQuantifierElimination §0.4 | main | yes | Keisler's theorem, used for the ultrapower |

## Checks run

- Elaboration: `lake env lean packages/ResolutionInPositiveCharacteristicPartII/Suggested.lean` from the content checkout gives only the three `declaration uses 'sorry'` warnings, at lines 222, 535 and 560. No errors.
- `#check @name` for all 42 declarations in one scratch file, elaborated once. `SimultaneousRefinement` and `ResolvingCentres` are now `(k : Type u) → [Field k] → [PerfectField k] → (p : ℕ) → [Fact p.Prime] → Prop`. `exists_valuationFamily_hasFiniteCover` and `gar_of_simultaneousRefinement_of_resolvingCentres` have the same binders as before. The other 38 declarations changed in docstrings only. Each elaborated type agrees with its README statement.
- Dependency check:

```
depcheck: 137 roadmaps, 677 edges, 0 problem(s)
```

- Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against ba9855c7ab8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

With the ids on the Needs lines (~1a/C01, ~1b/C02) this check reported 11 `UNRESOLVED:` lines, so those lines stay in the layer form.

## For the maintainer

- Lean signatures changed: `TauCetiRoadmap.ResolutionInPositiveCharacteristicPartII.SimultaneousRefinement` and `…ResolvingCentres` now take `[PerfectField k]`. No other roadmap's file uses them; the open heads and the board were searched.
- Two adders of one id (~1a/C02, ~1b/C01), recorded as a remark. DerivedDeRhamCohomology §0.27 is also added by ResolutionInPositiveCharacteristicPartV (*p-bases of local rings and regularity over a perfect field*), which comes earlier in the merge order. LocalFieldsRamificationPartII §5.7 is also added by ValuationsOfOrderedFields. The second to merge renumbers its addition and its citations; for DerivedDeRhamCohomology that is this package. This README names Part V's section by its title only, so a rewrite of "§0.27" here does not confuse the two. The citation of DerivedDeRhamCohomology §0.27 inside the DefectOfValuedFields §8.5 unit must follow by hand, as the package report already says.
- The new citations of LocalUniformization §2.6 and SchemeAndStackFoundations §4.26 (Conventions, Scope, docstrings, not on Needs lines) are sections that the pull request of ResolutionInPositiveCharacteristic adds. This roadmap already depends on that pull request.
- Unchanged and for humans: ResolutionInPositiveCharacteristicPartV's Scope gives the statement of the simultaneous refinement to Parts III and IV, while this roadmap states SR_k in 6.2, as the filed §4 does.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §4 simultaneous refinement | 6.2, Lean `SimultaneousRefinement` | reworded. "Let k be perfect with p prime" is carried as filed again: the package had dropped it, and RT~1a/F01 and RT~1b/F01 showed the result false. Status as filed. |
| §9 resolving centres | 9.1, Lean `ResolvingCentres` | cited: ResolutionInPositiveCharacteristicPartV §7.4. "k perfect" carried as filed (the pattern of RT~1a/F01); status as filed |
| addition A-DDR, clause (g) | DerivedDeRhamCohomology §0.27 (unit), (g) | corrected: RT~1b/F02. Filed "a finite family is a p-basis exactly when derivations into κ may be prescribed freely on it" → "exactly when every assignment of values in κ to its members is the restriction of exactly one k-derivation of R into κ". The first bullet of (g) is cited from Part V's section, statement unchanged (RT~1a/C03). |
| addition A-DDR, clause (e) | DerivedDeRhamCohomology §0.27 (unit), (e) | reworded: "containing the image of a p-spanning family" read, as the route uses it, as "of which the image family … is a subfamily" (RT~1a/C04). Read with sets, the filed words are false (k = 𝔽_p[s₁, s₂] → 𝔽_p[s]). |
| addition A-LFR, clause (c) | LocalFieldsRamificationPartII §5.7 (unit), (c) | same statement; the meaning of trdeg_k A for a ring with nonzero support is spelled out (RT~1a/N03) |
| "Why it matters" (route of §4 is Part III) | Neighbours, 6.2, Downstream consumers, Scope | reworded: the route of SR_k is the subject of ResolutionInPositiveCharacteristicPartIII, as filed |

## Beyond the filed text

- 6.2: the negative-control Check *Perfectness is needed* (k = 𝔽_p(u), K = A = k).
- 5.3: the definition of a conductor for p-th roots.
