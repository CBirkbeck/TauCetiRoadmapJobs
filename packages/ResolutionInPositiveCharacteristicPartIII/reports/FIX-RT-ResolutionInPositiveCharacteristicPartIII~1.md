# FIX-RT-ResolutionInPositiveCharacteristicPartIII~1

Repair of red-team round 1 (passes a and b) of `packages/ResolutionInPositiveCharacteristicPartIII`. The two reviews have one finding each, and it is the same finding: the named statement (AC)_k of 4.2 is made for every complement of O(R), while the filed statement and the library's declaration fix one complement. It is settled once below.

## RT-ResolutionInPositiveCharacteristicPartIII~1a/F01, RT-ResolutionInPositiveCharacteristicPartIII~1b/F01 (P2) — applied

Old: (AC)_k made for every complement, with the status "proved in the library". New: 4.2(a), *independence of the complement* (T1, five steps): one complement of each O(R) gives every complement. Status: the library proves the one-complement form, and (a) gives the stated one. New Check: the hypothesis on R depends on C. *Needs:* adds §§1.1, 3.1.

Evidence that the finding holds. The library fixes one complement for each R. In OAI26lib, VF/Scale.lean, `aboveScaleLinear R` is `(exists_aboveScale R).choose`, and that existence statement takes its complement from `Submodule.exists_isCompl` (Scale.lean, extraction lines 51–64 = file lines 47–60; `aboveScale` at file line 74). `isAbhyankar_of_coarsening` (S/CappedMotion/Abhyankar.lean, file lines 89–95) uses `atScale R` and `aboveScale R` and takes no complement argument. The filed §2 says "fix a complement", and §12 is stated for that α_R and β_R. The hypothesis "β_R fixes every value of v" does depend on C. At R = ε, take C ∋ 1 and C₀ ∋ 1 + ε². Then β(1) = 1, while α₀(1) = 1 + ε², s₀(1) = st(−ε) = 0 and β₀(1) = 1 + ε². This is the new Check.

The repair is the one both reviews propose. I checked their two routes and wrote one that uses only sections this roadmap already has. Let v satisfy the hypotheses for C, and put v′ = β₀∘v:

1. v′ is contracted at its cost, by 3.1(b) and 4.1(o).
2. β₀ fixes the values of v′, by 1.4(a) and 1.1.
3. α₀∘v′ = α₀∘v by 1.4(c). Also α₀ = α₀∘α, and α₀ is injective on C ⊇ values of α∘v, so α₀∘v is Abhyankar by 1.2(b).
4. The statement for C₀ makes v′ Abhyankar.
5. The values of v lie in C + ℝ·R, which meets o(R) = ker β₀ only in 0. So v is Abhyankar by 1.2(b).

Step 3 is shorter than review a's order isomorphism and review b's valuation-ring argument. All three are correct.

The same construction elsewhere, also repaired:

- the docstring of `AbhyankarFromCoarsening` and the module docstring of `Suggested.lean` now state that the statement for one complement of each O(R) gives it for all, by README 4.2(a);
- the Layer 4 Dependencies paragraph (4.2 needs 1.1, 1.2, 1.4, 3.1 and 4.1);
- the Downstream consumers entry for ResolutionInPositiveCharacteristicPartVII gets one sentence: by 4.2(a), the statement for one complement of each O(R) gives it for every complement. This is RT~1a/C03.

Nothing else changes. 1.4 already says that every statement about α_R, s_R and β_R holds for each C. 4.3(i)–(ii) hold for each choice. 4.3(iii), 4.4 and 5.4 take (AC)_k as it is defined. The Lean definition, and the signatures of the two headlines that take it as a hypothesis, are unchanged.

## Small corrections and format notes

All applied as asked, except where the note itself puts the change later:

- **RT~1a/C02 and RT~1b/C02**, merged: in the Check "The rescaling is needed" of 3.2, `t − T/t + T²/t³ − …` becomes `t − T/t + T²/t³ + T³/t⁵ + …`. In characteristic 3, (1 + u)^(1/2) = 1 − u + u² + u³ + …, because 1/16 ≡ 1. Its square is 1 − 2u + 3u² + 0·u³ ≡ 1 + u.
- **RT~1a/C03**: applied, under the finding above.
- **RT~1b/C03**: the entry for ResolutionInPositiveCharacteristicPartII in *Downstream consumers* no longer says that the other roadmap "states special cases" or that its vocabulary is ours. It now says: "Its own argument uses the cases it needs of seven statements here". It also says that they are owned here, at the generality stated here and with the routes and statuses given here, and that the log valuations, formal motions and extension data its argument works with are those of 1.1, 3.1 and 5.3.
- **RT~1b/C01**: the unit DefectOfValuedFields §8.5 now defines a valuation p-basis for every valued field of characteristic p, which is the generality its Lean `IsValuationPBasis` already has. It also says three things:
  - for [K : K^p] finite, a valuation p-basis exists exactly when [K : K^p] = (Γ_K : pΓ_K)·[κ_K : κ_K^p], which by DVF §2.5 says that K is inseparably defectless (one way by §0.3, the other by the construction of the route of (b));
  - so (b) says that a function field over a trivially valued perfect field is inseparably defectless exactly when it is without transcendence defect;
  - the "if" of (b) is also the inseparable case of §8.2, which is compared, not used.

  The unit's *Needs:* adds §2.5. The README's contract for §8.5 follows.
- **RT~1a/N02**: the phrase "written for this roadmap" is gone in all ten places (Conventions twice, 1.2, 2.1, Scope three times, contracts three times). The section of DerivedDeRhamCohomology Layer 0 on p-bases of local rings is now named by its title, in three places (Conventions, 2.1, Scope), not by the roadmap that writes it. Its id at the head of that roadmap's open pull request is also 0.27, so the title is the only unambiguous name.
- **RT~1a/C01 and RT~1b/N01** (shared ids) and **RT~1a/N01** (ids on the *Needs:* lines once settled): no edit now; see the notes for the maintainer.

## Checks

Elaboration of `Suggested.lean` (`lake env lean`, from the content checkout): no errors. The only messages are the four `declaration uses 'sorry'` warnings, at lines 100, 168, 369 and 456 (the four headlines).

`#check @name` for all 31 declarations, run in one scratch copy of the file: all elaborate. Only docstrings changed, so the types are those of the worker's `signatures.md`. No binder was lost or added, and `AbhyankarFromCoarsening : (k : Type u_1) → [Field k] → Prop` is as before.

Dependency check:

```
depcheck: 140 roadmaps, 695 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against 179c54176f6d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Worker checks, run locally:

- `depgraph.sign_problems`: 0;
- `additions.package_problems`: 0;
- `additions.apply_package`: 0 problems. The three units are applied at their ids (LocalFieldsRamificationPartII 5.7, DerivedDeRhamCohomology 0.27, DefectOfValuedFields 8.5), with no remap;
- the `gates.scan_*` scans of the README, `Suggested.lean` and the changed unit: clean. The only hit is `scan_no_imports`, a Lean-file scan that also reports on a Markdown file.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2(a), independence of the complement | C = C₀ | v′ = β₀∘v = v, since β₀ fixes the values; the claim is the hypothesis | true | none |
| 4.2(a) | R = ε, C ∋ 1, C₀ ∋ 1 + ε², v = −ord_t on k(t) | values ℤ·1 fixed by β; β₀(m) = m·(1 + ε²), injective on ℤ·1; α₀∘v′ = α₀∘v, with α₀(m) = m·(1 + ε²) | true | new Check |
| 4.2(a) | values real multiples of R | β₀(s·R) = s·R, so v′ = v; α∘v and α₀∘v trivial, Abhyankar by 1.2(c) | true | none |
| 4.2(a) | v trivial on K | v′ = v = 0; all coarsenings trivial | true | none |
| 4.2(a), step 5 needs the hypothesis | a value ε² at R = ε, not fixed by β | β₀(ε²) = 0: β₀ not injective on ℤ·ε², and v′ forgets it | the hypothesis is used | none |
| 4.2(a), step 3 | x = 3ε + 1 at R = ε, C ∋ 1, C₀ ∋ 1 + ε² | α(x) = 1, α₀(x) = 1 + ε² = α₀(α(x)); α₀(c) = 0 for c ∈ C forces c ∈ O(ε) ∩ C = 0 | true | none |
| 4.2 Check, dependence on C | as above | β(1) = 1; α₀(1) = 1 + ε²; s₀(1) = st(−ε²/ε) = 0; β₀(1) = 1 + ε² ≠ 1; 1 and 1 + ε² in one complement would put ε² in it | true | added |
| 4.2 status | the library's declaration and Scale.lean | one chosen complement per R; no complement argument | now says so | reworded |
| 3.2 Check, τ(t) | (1 + u)^(1/2) to order 3, characteristic 3 | coefficients 1, −1/2 ≡ −1, −1/8 ≡ 1, 1/16 ≡ 1; square 1 + u + 0·u³; τ(t)³ = t³ − T³/t³ + … unchanged | true | sign corrected |
| DVF §8.5, general sentence | 𝔽_p(t), t-adic | [K : K^p] = p = p·1; (t) is a valuation p-basis | true | none |
| DVF §8.5, general sentence | 𝔽_p(s, t) with the φ-valuation | p² > p·1 = e·f; no valuation p-basis; not inseparably defectless (DVF §2.5, Check) | true | none |
| DVF §8.5, general sentence | K perfect | [K : K^p] = 1 = 1·1; the empty family | true | none |
| DVF §8.5, general sentence | 𝔽_p(s), trivial valuation | p = 1·p; {s}; trivially valued fields are defectless | true | none |
| DVF §8.5, "so (b) says" | 𝔽_p(s, t) φ-valuation over 𝔽_p | transcendence defect 2 − (1 + 0) = 1; not inseparably defectless, as DVF §8.2's Check has it for 𝔽_p(t, s^p) | consistent | none |
| DVF §8.5, "if" by §8.2 | k trivially valued, perfect | every finite L/k has e = 1, f = [L : k], so k is defectless; §8.2, inseparable case, applies | true | none |
| Downstream consumers, PartII | the PartII design on the board (its Scope) | it lists the same objects as its own; this roadmap is the earlier one in the merge order and cites nothing of it | the old sentence was not borne out; the new one says only what this roadmap owns | reworded |

## Supplier citations of the changed sections

The tool counts 1.2, 2.1 and 3.2 as changed (a phrase in 1.2 and 2.1, the Check in 3.2), and the unit DefectOfValuedFields §8.5. 4.2 cites no other roadmap on its *Needs:* line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalFieldsRamificationPartII Layer 5 (its section on the graded ring of a valuation and Gauss valuations) | the unit 5.7 of this package (a bold label after 5.6 on main) | yes: clauses (a)–(d) | id shared with an addition of ValuationsOfOrderedFields |
| 1.2 | DefectOfValuedFields §8.1 | main | yes: without transcendence defect | |
| 2.1 | DerivedDeRhamCohomology §0.23 | main | yes: p-bases of fields | |
| 2.1 | ResolutionInPositiveCharacteristicPartV §2.1 | head of its open pull request, at 7146d9a | yes: Cartier coefficients, clause (a) | |
| 3.2 | DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases) | the unit 0.27 of this package | yes: clauses (b), (c) | id shared with an addition of ResolutionInPositiveCharacteristicPartV |
| 8.5 | DerivedDeRhamCohomology §0.23 | main | yes: p-bases | |
| 8.5 | DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases) | the unit 0.27 of this package | yes: clause (c) | |
| 8.5 | LocalFieldsRamificationPartII §5.3 | main | yes: the Abhyankar inequality | |

The unit's own-roadmap citations were opened on main too: DVF §0.3 (valuation basis ⇔ [L : K] = e·f), §2.5 (for [K : K^p] finite, inseparably defectless ⇔ [K : K^p] = (Γ : pΓ)·[κ : κ^p]) and §8.2 (the inseparable case of the generalized stability theorem). Each states what the new sentences use.

## Notes for the maintainer

- **Shared supplier ids.** DerivedDeRhamCohomology 0.27 is also added by ResolutionInPositiveCharacteristicPartV, at the head of its open pull request (*p-bases of local rings and regularity over a perfect field*). LocalFieldsRamificationPartII 5.7 is also added by the package ValuationsOfOrderedFields. The second to merge renumbers its addition and its citations. For DerivedDeRhamCohomology that is likely this roadmap, which then cites the new id in 1.2, 2.4, 3.2, 3.5, 3.6, 4.1, the Conventions, Scope and the contracts. The *Needs:* lines cite the three units by layer and title, so they survive a renumbering. Writing ids on those lines (RT~1a/N01) is for after the ids are settled on main; until then the section check would read them as unresolved.
- **ResolutionInPositiveCharacteristicPartII** (a board design) lists, as its own, objects this roadmap owns: the realisation of valuation rings, agreement on symbols, log volume, shifts, orbit valuations and frames carried back. Its plan also has DefectOfValuedFields gaps for valuation p-bases in Layers 2 and 8, which overlap the unit DefectOfValuedFields §8.5 written here. That unit now has the general definition and the link to §2.5. This roadmap is earlier in the merge order, so PartII's package should cite these sections, not restate them. Nothing in this folder can change that.
- No name that other roadmaps cite changed. No section, layer or Lean declaration was renamed or renumbered.
- Ownership against open pull requests: the repair adds no new construction beyond the bridge 4.2(a), which is about this roadmap's own named statement. The extended unit §8.5 was compared with the open heads through the search tool and with the PartII design, as above.

## Beyond the filed text

- 4.2(a), independence of the complement, with its route, and the Check "The hypothesis on R depends on the complement".
- In the unit DefectOfValuedFields §8.5: valuation p-bases for every valued field of characteristic p, their existence criterion through DVF §§0.3 and 2.5, and the comparison with §8.2. The filed "Why it matters" names DefectOfValuedFields §2.5 as a home of valuation p-bases, and the unit now cites it.
- The sentence on 4.2(a) in the Downstream consumers entry for ResolutionInPositiveCharacteristicPartVII.

## Doubts about the filed text

None. The filed status of §12 is borne out for the filed form (one fixed complement), at the declaration it names.

## Filed text

| filed section | where | status |
|---|---|---|
| §12 | 4.2 | corrected: RT-ResolutionInPositiveCharacteristicPartIII~1a/F01, RT-ResolutionInPositiveCharacteristicPartIII~1b/F01. Filed: stated for the α_R, β_R of the complement fixed in §2 ("fix a complement"), status "proved in the collection's Lean development". Now: stated for every complement, with clause (a) showing that the form for one complement of each O(R) gives it. The status says that the library proves the form with its one fixed complement, and that (a), T1, gives the form stated here. |
| Preamble, "Statuses and sources" (the sentence on Part II §6) | Downstream consumers | reworded (RT~1b/C03): "uses the cases it needs" for "states", with ownership, routes and statuses here |
| §5 Statement (ii) | 2.3 | same; the unit DefectOfValuedFields §8.5 it routes through gains the general definition and the link to DVF §2.5 |
