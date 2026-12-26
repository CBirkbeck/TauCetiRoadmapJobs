# Review of DefectOfValuedFields (pull request #9170 at c1192f0)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 84 changed lines since `f4e66f8`. The change adds one supplier section, §8.5 (valuation p-bases of function fields over a perfect field), with two Lean declarations. Its definition, its finite-p-degree criterion, clauses (a)–(c), the three Checks and both Lean signatures were recomputed and hold. One finding (P2): the "only if" route of (b) bounds `[κ_K : κ_K^p]` by a lemma that nothing cited and nothing at the pins provides. There are four small corrections (another open pull request adds its own §8.5 and a second definition of valuation p-bases to this roadmap, and no order is set between the two; an unclear sentence in route (a); the Lean definition restates Tau Ceti's p-basis predicate; a sentence of the description) and four format notes, two of them on untouched text. One licence question is left for the human reviewers.

## R01 (P2) — The "only if" route of 8.5(b) relies on "the degree over the p-th powers does not grow along algebraic extensions", and nothing cited, in Mathlib or in Tau Ceti provides this

An implementer who follows the route gets stuck bounding `f = [κ_K : κ_K^p]`. A transcendence defect is exactly the case the direction rules out, and then `κ_K` need not be finitely generated over `k`, so clause (c) of the cited DerivedDeRhamCohomology section does not apply to it. That clause is stated only for finitely generated `K/k`. The route (line 1592) gives the step as "`f ≤ p^{trdeg(κ_K/k)}`, because the degree over the `p`-th powers does not grow along algebraic extensions and `k` is perfect". The *Needs:* line (lines 1598–1600) lists §§0.3, 1.1, 2.5, 8.1, LocalFieldsRamificationPartII §5.3, DerivedDeRhamCohomology §0.23 and the p-bases section of DerivedDeRhamCohomology Layer 0. None of these states the lemma. Tau Ceti's p-basis files at the pin have no such lemma either (`TauCeti/FieldTheory/Frobenius/PBasis.lean`, `PIndependent.lean`, `Range.lean`), and neither does Mathlib. The lemma is true. K11 uses it in passing in Example 3.25, p. 18. The open pull request for ResolutionInPositiveCharacteristicPartVI adds it to DerivedDeRhamCohomology Layer 0 as clause (c) of its section on lifting along a p-basis and the p-rank in algebraic extensions.

The smallest repair replaces the reason with one the cited sections already give. A p-basis `ȳ_1, …, ȳ_s` of `κ_K` is finite, because `f ≤ [K : K^p]`. It is p-independent in the subfield `k(ȳ)`, whose `p`-th powers lie in `κ_K^p`, and it generates `k(ȳ)` over `k(ȳ)^p ⊇ k`. So it is a p-basis of `k(ȳ)`, which is finitely generated over the perfect `k`. Clause (c) of the DerivedDeRhamCohomology section then makes it a separating transcendence basis, so `s ≤ trdeg(κ_K/k)`. Two alternatives would also work: state the lemma as a further clause of §8.5, or cite the section that the ResolutionInPositiveCharacteristicPartVI pull request adds. The description already orders that pull request first.

## C01 — Pull request #9181 adds its own §8.5 and a §2.7 on the same objects to this roadmap, and no order is set between the two pull requests

At its head `280cdfa`, #9181 (ResolutionInPositiveCharacteristicPartII) adds two sections to this README:
- §2.7 "Valuation p-bases": the same definition; its clause (c) is the finite-p-degree criterion and the choice of entries in a subring.
- §8.5 "Valuation p-bases of function fields": its clause (b) is the criterion of this §8.5(b), with the count.

Both pull requests insert a §8.5 after §8.4 and append declarations after the `end` of `Suggested.lean`, so they conflict. If both merged as they stand, the roadmap would carry two definitions of a valuation p-basis and two sections numbered 8.5. The merge order lists ResolutionInPositiveCharacteristicPartIII before ResolutionInPositiveCharacteristicPartII, which consumes it. So this pull request merges first, and #9181 is rebased on it and cites §8.5 instead of restating it. Its §2.7 would keep only what §8.5 does not state: symbols and composites. The repair here is one line in the merge-order paragraph of the description, naming #9181 as rebased on this pull request for `DefectOfValuedFields`. §8.5 needs no change.

## C02 — Route (a) attributes the value group `pΓ_K` and residue field `κ_K^p` to "the unique prolongation of `V`", which is `V` itself, with `Γ_K` and `κ_K`

Line 1582 reads: "with the unique prolongation of `V`, whose value group is `pΓ_K` and whose residue field is `κ_K^p`". The invariants belong to the restriction of `V` to `K^p` (on `k(t)` with the `t`-adic valuation, `v(t^p) = p` and the residue field of `k(t^p)` is `k`). Would read: "for the purely inseparable `K/K^p`, where `K^p` carries the restriction of `V`, with value group `pΓ_K` and residue field `κ_K^p`, and `V` is its unique prolongation to `K`".

## C03 — The first two conjuncts of `IsValuationPBasis` restate Tau Ceti's p-basis predicate

For a finite index type, `TauCeti.isPBasis_iff_fintype` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`) is word for word the linear-independence and spanning conjuncts of lines 473–475. A probe proved `IsValuationPBasis p V x ↔ TauCeti.IsPBasis p x ∧ (the valuation condition)` by that lemma and `tauto`. Writing `TauCeti.IsPBasis p x ∧ …` (with `import TauCeti.FieldTheory.Frobenius.PBasis`) would say in Lean what the README says in prose, "a p-basis whose p-monomials form a valuation basis". It would also tie the definition to the library's coordinates and dual derivations.

## C04 — The description says nothing else in the supplier folders changes, but this folder's `Suggested.lean` gains two declarations

The sentence "(new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)" leaves out `IsValuationPBasis` and `exists_isValuationPBasis_iff`, which are appended to `Suggested.lean` here, and the corresponding declarations in the other two supplier folders. Would read: "new sections at the end of a layer, with their declarations appended to `Suggested.lean`, cited from this roadmap; nothing else in those folders changes".

## N01 — The *Needs:* line cites all of DerivedDeRhamCohomology Layer 0 for one section

"DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: …)" (lines 1599–1600) is read by the tools as the whole layer, so §8.5 waits on André–Quillen homology. Citing by title is understandable while four open pull requests each add a different §0.27 there. Once their order is settled, the section's id would do.

## N02 — The two comparisons of §8.5 are not on its *Needs:* line

The comparisons are with PadicDifferentialEquationsAndRigidCohomology §RD.0.48 and with §8.2. §0.3 lists its comparison with §RD.0.47 on its *Needs:* line, marked "(the comparison only)". The same could be done here.

## N03 — Untouched text: the Checks under "Checks for §3.3." in §5.6 point at their old place

At lines 1059–1071, "the second assertion of the second bullet" reads as a bullet of §5.6, and "§5.6, Checks" points at the section the Check stands in. "Of §3.3's second bullet" and "a later Check of this section" would be unambiguous. For a separate pull request.

## N04 — Untouched text: both Checks of §1.5 have residual defect `1`, so they do not separate `d = d′·d̄` from `d = d′`

At lines 383–386, a separating Check would be: `k₀` henselian with an immediate Artin–Schreier defect extension `k₀(ϑ)` of degree `p`, `K = k₀((π))` with the composite valuation, `L = K(ϑ)`; then `d′ = 1`, `d̄ = p`, `d = p`. For a separate pull request.

## Previous findings

The previous report, for pull request #9143, had no findings. Its C01 concerned that pull request's description and does not apply here. Its two format notes on untouched text (§5.6's Check references, §1.5's Checks) are not repaired, the text being unchanged, and are written again as N03 and N04.

## Verified sound

| Statement | Instances tried | README side | Computed side | Result | Change |
|---|---|---|---|---|---|
| Definition of valuation p-basis (README, Lean) | `𝔽_p(t)`, `t`-adic: `(t)` and `(1 + t)` | `(t)` is one; a p-basis failing the min formula is not | values of `c^p·t^e` are `p·v(c) + e`, distinct mod `p`; `(1+t) − 1 = t`, value `1 > 0 = min` | holds; Lean "term ≤ sum" ⇔ "sum = max" by the ultrametric inequality | none |
| Opening criterion, finite `[K : K^p]` | `𝔽_p(t)` `t`-adic; `𝔽_p(s,t)` with `f ↦ ord_t f(φ,t)`; lexicographic values `(1,0)`, `(0,1)` | exists ⇔ `[K:K^p] = (Γ:pΓ)·[κ:κ^p]` | `p = p·1`, basis `(t)`; `p² ≠ p·1`, none; `p² = p²·1`, basis `(s,t)` | holds | none |
| 8.5(a) | `n = 0`; lexicographic; `φ`-valuation; `K^p` on `k(t)` | `[K:K^p] = p^n ≥ e·f` | `1 ≥ 1·1`; `p² ≥ p²·1`; `p² ≥ p·1`; `v(t^p) = p`, residue field `k`, so `e = (Γ:pΓ)`, `f = [κ:κ^p]` | holds | C02 (wording) |
| 8.5(b) ⇐ | Gauss on `k(s,t)`, `v(s) = v(t) = 0`; `t`-adic `k(t)` | no transcendence defect ⇒ basis with `n` members | `ρ = 0`, `τ = 2`: residues `s̄, t̄` a p-basis of `k(s̄,t̄)`, `p²` units; `ρ = 1`, `τ = 0`: `(t)` | holds | none |
| 8.5(b) ⇒ | `φ`-valuation; `Γ = ℤ[1/p]`, `ℤ²`; `κ` the perfect hull of `k(ȳ)` | basis ⇒ no defect; `e ≤ p^rr`, `f ≤ p^trdeg` | defect `1`, `e·f = p < p²`: no basis; `1 ≤ p`, `p² = p²`; `f = 1 ≤ p` | true; the `f`-bound has no provider | R01 |
| 8.5(b) count | `k(t)` `t`-adic; imperfect `k = 𝔽_p(s)`, `K = k` | every basis has `n` members | `1 = 1`; `{s}` has `1 ≠ 0` members, so perfectness is needed | holds | none |
| 8.5(c) | `x = (t)` on `k(t)`, subring `k[1/t]` | `(a_i^p·x_i)` is a basis; one lies in any subring | `a = 1/t`: `t^{1−p} = (1/t)^{p−1} ∈ k[1/t]`; values `(1−p)e ≡ e` mod `p` | holds | none |
| Comparison with §8.2 | `k` trivially valued (defectless, §2.3) | "if" of (b) = inseparable §8.2 | §8.2 gives inseparably defectless; (a) gives finite p-degree; §2.5 and the opening give a basis | holds | none |
| Comparison with §RD.0.48 | height one, finite family | the same notion | §RD.0.48: a subset, possibly infinite, norm of §RD.0.47; same min formula on finite families | holds (special case) | N02 |
| Check 1 | `k(t)`: `t`-adic and trivial | `(t)` is one in both | values `0, …, p−1` distinct mod `p`; trivial: `κ = K`, nonzero sums stay nonzero by independence | holds | none |
| Check 2 | `φ` transcendental over `𝔽_p(t)` | `p·1 < p²`; defect `1` | `Γ = ℤ` (`v(t) = 1`), `κ = 𝔽_p`; `2 − (1 + 0) = 1` | holds | none |
| Check 3 | `k = 𝔽_p(s)`, `K = k` trivial | `{s}` is one, `n = 0` | `[K:K^p] = p`, monomials `1, …, s^{p−1}`; trdeg `0` | holds | none |
| Lean `exists_isValuationPBasis_iff` | `n = 0`; `hV`; `EssFiniteType` | as (b) | `n = 0`: `V = K` forced, `Fin 0 → Fin p` a singleton, monomial `1`; `0 = 0 + 0`; `EssFiniteType` of a field = finitely generated; `simp`/`rfl`/`exact?` fail | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.5 | LocalFieldsRamificationPartII §5.3 | yes, on main and at this head (README line 1285) | yes: `rr(Γ_L/Γ_K) + trdeg(κ_L/κ_K) ≤ trdeg(L/K)` for any extension of valuations, here over trivially valued `k` | used in (b) ⇒ |
| 8.5 | DerivedDeRhamCohomology §0.23 | yes (line 296) | yes: a p-basis is a family whose p-monomials form a `k^p`-basis | the definition |
| 8.5 | DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases) | yes: §0.27 at this head (line 409), added by this pull request | yes for finitely generated `K/k`: clause (c), p-basis ⇔ separating transcendence basis, `trdeg` members | covers (a) and `κ_K/k` in (b) ⇐; not a non-finitely-generated `κ_K` (R01) |
| 8.5 (comparison) | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, on main (line 1461) | yes, for finite families in height one | not on the *Needs:* line (N02) |
| ResolutionInPositiveCharacteristicPartIII 2.3 | DefectOfValuedFields §8.5 | yes, at this head | yes: (b) for `O_v ⊇ k` gives the equivalence and length `n`; (c) puts the basis in `A` | the consumer's citation |

Downstream use: ResolutionInPositiveCharacteristicPartIII 2.3(ii′), 6 clauses: `k` perfect of characteristic `p` → §8.5's hypothesis; `A ⊆ K` finitely generated with fraction field `K` → §8.5(c); `v` trivial on `k` → `V = O_v ⊇ k`; Abhyankar ⇔ no transcendence defect → consumer 1.2(a) with §8.1; orthogonal p-basis exists ⇔ Abhyankar → §8.5(b) for `−v`; length `n` → §8.5(b) count.

- Source locators opened for the statements §8.5 rests on through §§0.3 and 2.5: K10a Lemma 3.1 (p. 25), Theorem 3.5 (p. 27), Lemma 3.7 (p. 28), with printed pages equal to the markers; BCK Proposition 3.1 (pp. 12–13); K11 Example 3.25 (p. 18). §8.5 itself cites no source, and the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), `TauCeti.IsPIndependent` (`PIndependent.lean`), `Range.lean` (no p-degree lemma); Tau Ceti's Abhyankar inequality `lift_rank_add_lift_trdeg_le` (`TauCeti/RingTheory/Valuation/Abhyankar.lean`). Mathlib was searched for p-degree lemmas, with none found. The openai/math files `LogValuation/OrthogonalPBasis.lean` and `OrthogonalPMonomials.lean` at commit `25d68c0` were read as text.
- Cross-roadmap citations resolved: 5, in the table above, plus the open heads #9181 (§§2.7, 8.5 of this roadmap) and #9165 (DerivedDeRhamCohomology §0.27(c)).
- Lean: `Suggested.lean` elaborates with 16 `sorry` warnings and no other message. `#check @` of both new declarations matches the README's (b), with no binder lost. The `IsPBasis` equivalence probe elaborates. One-tactic probes on the headline fail.
- Automatic checks: the worker's checks all passed. My dependency check gives `depcheck: 152 roadmaps, 790 edges, 0 problem(s)`, and my section check gives `sections: 0 finding(s) against f4e66f83ce6e`. My own gate run, without the pull request's folder list, flags only the files of ResolutionInPositiveCharacteristicPartIII, the pull request's own roadmap folder.
- The change: 84 inserted lines. §8.5 follows the last unit of Layer 8, before Examples, and has a *Needs:* line. There is no record line, no gap wording, no HTML and no hidden character. No list line is added and no unit's fingerprint changes. `metadata.toml` (`core = true`) is unchanged.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII (this head), LocalUniformization (main, §0.4), GaloisCharacterizationOfPadicallyClosedFields (main) and PadicDifferentialEquationsAndRigidCohomology §RD.0.48 (main). Valuation p-bases in height one are owned by §RD.0.48 for normed fields and cited here as a comparison. The arbitrary-height notion and the function-field criterion are owned by §8.5 and restated by #9181 (C01).

Source independence: changed passages only. 5 passages of §8.5 (definition, opening criterion, (a)–(c), route, Checks) were compared with 3 texts (K10a Theorem 3.5 and Lemma 3.7, BCK Proposition 3.1, the module docstring of openai/math `OrthogonalPBasis.lean`): nothing shared beyond formulas. Largest share: K10a, 75 of 328 source-key mentions (carried from the previous review). No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 2 and 8 (defectless fields, generalized stability, inertial generation) are the valuation-theoretic input of local uniformization (Knaf–Kuhlmann 2005, 2009). §8.5(b) is the Abhyankar criterion by p-bases that ResolutionInPositiveCharacteristicPartIII uses toward resolution in positive characteristic. Rests on the README's summary and §8.5.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the "only if" and the count of the added §8.5(b), carried by openai/math `OrthogonalPBasis.lean`; its "if" is K10b Theorem 1.1 (Trans. AMS) with K10a Theorem 3.5 (Illinois J. Math. 54, 2010); field mathematics; no cited source is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- The venues on the `Scope:` line are carried from earlier reviews and were not opened again. I found no refereed statement of the "only if" of §8.5(b) in the cached Kuhlmann texts.
- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are held as uncertified; §8.5 cites none of them.
- The other three folders of the pull request have reviews of their own. DerivedDeRhamCohomology §0.27 and LocalFieldsRamificationPartII §5.3 were read only where §8.5 relies on them.
- #9181 was read at head `280cdfa` through the roadmap tools; it does not appear in the computed overlaps.

## Source issues

- none

## For the human reviewers

- The valuation condition of `IsValuationPBasis` (`Suggested.lean` lines 476–478) has the quantifier order, the binder names `c`, `e` and the "term ≤ sum" form of `OrthogonalPMonomials` in openai/math `lean/OAI/RingTheory/LogValuation/OrthogonalPMonomials.lean` (commit `25d68c0`). The repository's licence is for you to read.
