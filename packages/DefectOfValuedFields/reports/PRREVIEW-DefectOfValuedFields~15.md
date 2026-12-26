# Review of DefectOfValuedFields (pull request #9170 at 09aa2c4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 91 changed lines since `f4e66f8`. The added §8.5, its supplier entry, both Lean declarations, their prerequisites and downstream use were checked; the previous blocking finding about the residue-field bound is repaired, and no finding remains. There are no small corrections and three format notes, two concerning untouched text. The folder is ready for human final approval, with the earlier licence question retained below.

## N01 — The dependency names an entire layer for one p-basis section

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1603–1604, “DerivedDeRhamCohomology Layer 0” includes unrelated cotangent-complex targets. The parenthetical title identifies §0.27(c) at this head; once the shared-folder numbering is settled, citing that section's final id would express the actual prerequisite.

## N02 — Untouched text: README §5.6 has ambiguous Check references

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 1059–1063, under “Checks for §3.3”, “the second assertion of the second bullet” and “§5.6, Checks” would read more clearly as “§3.3's second bullet” and “the earlier Check of this section”. This is a note for a separate pull request.

## N03 — Untouched text: README §1.5's Checks do not distinguish the residual defect factor

In `TauCetiRoadmap/DefectOfValuedFields/README.md`, lines 383–386, both Checks have residual defect 1. A further Check could use a henselian `k₀` with an immediate degree-p defect extension `k₀(ϑ)`, and `k₀((π))(ϑ)/k₀((π))` with the composite valuation: coarse defect 1, residual defect p, total defect p. This is a note for a separate pull request.

## Previous findings

- **R01 repaired.** The route now says “so `ȳ` is a p-basis of `L`, which is finitely generated over the perfect `k`” (README lines 1595–1597). Here `L = k(ȳ)`: independence descends from `κ_K^p` to `L^p`, and the p-monomials span because `k ⊆ L^p`. DerivedDeRhamCohomology §0.27(c) therefore gives `s = trdeg(L/k) ≤ trdeg(κ_K/k)`. It no longer applies a finite-generation result directly to an arbitrary residue field or requires the uncited algebraic-extension lemma.
- **C01 repaired.** The description now says “this pull request merges first and #9181 is rebased on it, citing the §8.5 added here”. At #9181, `TauCetiRoadmap/DefectOfValuedFields/README.md` still adds §2.7 (line 594) and §8.5 (line 1615), but the description explicitly orders their reconciliation and reuse. The second to merge renumbers its remaining addition and its citations; it does not duplicate the criterion already supplied here.
- **C02 repaired.** Route (a), lines 1583–1584, now assigns `pΓ_K` and `κ_K^p` to the restriction on `K^p`: “where `K^p` carries the restriction of `V`”.
- **C03 repaired.** `IsValuationPBasis`, `Suggested.lean` line 476, now uses `TauCeti.IsPBasis p x`; the new import and the supplier entry at README lines 1987–1988 name its pinned module.
- **C04 repaired.** The description explicitly records “with their declarations appended to `Suggested.lean`”, and also records the new supplier entry and import.
- **N02 repaired.** README line 1605 now lists both comparisons: “§8.2 and PadicDifferentialEquationsAndRigidCohomology §RD.0.48 (the comparisons only)”. Previous N01 remains as N01 above; previous N03–N04 concern untouched text and remain as N02–N03 above.

## Verified sound

The seeded sample intersects the addition at §8.5. §§0.3, 2.5, 8.1 and 8.2 were also read where the new derivation uses them; the unchanged remaining sampled sections and unchanged headline declarations were not subjected to a new full review.

| Statement | Instances tried | Stated side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §8.5 definition, README and Lean | `𝔽₂(t)`, t-adic; families `(t)` and `(1+t)` | p-basis plus minimum formula | `(t)`: term orders `2v(c₀), 2v(c₁)+1`; `(1+t)−1=t`: order `1 > min(0,0)` | correct; wrong p-basis excluded | none |
| §8.5 definition, zero coefficients and empty family | `K = 𝔽₂`, `N=0`; all coefficients zero | one empty monomial; equality also at zero | monomial `1`; degree `1`; additive `∞=∞`, multiplicative `0=0` | no empty-sum or zero-value defect | none |
| §8.5 finite-p-degree criterion | t-adic `𝔽₂(t)`; lexicographic `𝔽₃(s,t)` | valuation p-basis iff degree equals value index times residue degree | `2=2·1`; `9=9·1`; bases `(t)` and `(s,t)` | both directions consistent with §0.3 | none |
| §8.5(a), p-degree and fundamental inequality | `K=k`; trivial `𝔽₂(s,t)`; lexicographic `𝔽₃(s,t)` | `[K:K^p]=p^n ≥ e·f` | `1=1·1`; `4=1·4`; `9=9·1` | correct | none |
| §8.5(a), restriction to p-th powers | t-adic `𝔽₃(t)/𝔽₃(t³)` | restricted group `pΓ`, residue field `κ^p`; unique prolongation | group `3ℤ ⊂ ℤ`, residue `𝔽₃`, degree `3`, `e=3`, `f=1` | correction verified | none |
| §8.5(b), construction from equality | `𝔽₂(s,t)`, t-adic with s a residue variable | `ρ+τ=n`; value representatives and residue p-basis supply a basis | `ρ=1`, `τ=1`, `n=2`; monomials `1,s,t,st`; two value classes, two residue vectors each | correct | none |
| §8.5(b), converse and second Check | `s↦φ(t)` transcendental over `𝔽₂(t)` in `𝔽₂[[t]]` | no valuation p-basis; transcendence defect 1 | `[K:K²]=4`; `Γ=ℤ`, `κ=𝔽₂`, `ef=2`; `2−(1+0)=1` | negative control holds | none |
| §8.5(b), value-index bound | `Γ=ℤ[1/2]` and `Γ=ℤ²`, `p=2` | `(Γ:2Γ) ≤ 2^rr(Γ)` | `1≤2`; `4=4`; mod-2 independent lifts are rationally independent by division of integer relations | valid for non-finitely-generated groups too | none |
| §8.5(b), repaired residue-degree bound | `κ=𝔽₂(u)`; perfect closure of `𝔽₂(u)` | `f=2^s ≤ 2^trdeg(κ/k)` | first: `s=1`, `L=𝔽₂(u)`, `2=2`; second: `s=0`, `L=𝔽₂`, `1≤2` | finite-generation assumption applies to L | none |
| §8.5(b), count and perfectness Check | `𝔽₃(t)/𝔽₃`; imperfect `K=k=𝔽₃(s)` | perfect base gives `N=n`; dropping it can fail | first: degree `3`, `N=n=1`; second: degree `3`, `N=1`, `n=0` | hypothesis necessary | none |
| §8.5(c), rescaling | t-adic `𝔽₃(t)`, `x=t`, `a=1/t` | multiplication by nonzero p-th powers preserves both conditions | new basis element `t⁻²`; monomial orders `0,−2,−4`, residues modulo 3 distinct | correct | none |
| §8.5(c), entries in any fraction subring | `A=𝔽₃[1/t]`, `x=t=1/(1/t)` | choose `a=s` when `x=r/s` | `s³x=s²r=t⁻² ∈ A`; denominator nonzero | no valuation-ring containment of A needed | none |
| §8.5 comparisons with §§2.5 and 8.2 | t-adic `𝔽₂(t)` over trivial `𝔽₂` | inseparable defectlessness iff no transcendence defect in this setting | p-degree `2`, `ef=2`, defect `1`; transcendence defect `1−(1+0)=0` | compatible with both suppliers | none |
| §8.5 height-one comparison and first Check | `𝔽₂(t)`, t-adic and trivial valuations | `(t)` is a valuation p-basis | t-adic orders distinct modulo 2; trivial valuation gives order `0` for every nonzero p-expansion | matches §RD.0.48 on finite families | none |
| Added Lean headline, binders and generality | `N=0`, finite algebraic K over perfect k; t-adic rational field | existence iff equality; every basis has cardinality trdeg | algebraic case: `V=K`, degree over p-th powers `1`, `N=0`; rational case: `N=1` | all required binders retained | none |
| Added Tau Ceti supplier entry | `𝔽₂` and `𝔽₂(t)` | `TauCeti.IsPBasis` gives the first conjunct | empty family spans `𝔽₂` over itself; `(t)` has monomials `1,t` over `𝔽₂(t²)` | exact pinned predicate | none |
| Untouched §1.5 Checks, N03 | `ℚ_p((t))(√t)`; trivial residual valuation | total defect equals coarse times residual defect | first: `1=1·1`; second: `d=d·1`; both also satisfy `d=d′` | insufficient to test residual factor | format note only |
| Untouched §5.6 Check, N02 | `z=ϑ+t^(1/ℓ)`, `ℓ≠p` | closeness does not imply immediacy of K(z)/K | distance `1/ℓ>0⁻`; degree `pℓ`; value group gains `1/ℓ` | mathematical example unaffected by references | wording note only |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.5 | LocalFieldsRamificationPartII §5.3 | yes, main and this head, README line 1285 | yes: rational rank plus residue transcendence degree is bounded by field transcendence degree | apply over the trivially valued k |
| 8.5 | DerivedDeRhamCohomology §0.23 | yes, main and this head, README line 296 | yes: p-bases, existence, finite p-degree and finite length | also supplied by pinned Tau Ceti |
| 8.5 | DerivedDeRhamCohomology Layer 0, section on p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases | yes, §0.27 at this head, README line 409; addition in this pull request | yes: clause (c), finite family is a p-basis iff separating transcendence basis, with the count | used for K/k, for the finitely generated residue field in ⇐, and for L/k in ⇒ |
| 8.5 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes, main, README line 1461 | yes: finite-support monomials are an algebraic valuation basis | comparison only; finite families and height one here |

Downstream use: ResolutionInPositiveCharacteristicPartIII §2.3(ii′), 6 clauses: perfect characteristic-p base → §8.5 hypotheses; finitely generated function field → §8.5 hypotheses; triviality on k → `V ⊇ k`; Abhyankar equality → consumer §1.2(a) and §8.1; existence and length → §8.5(b); entries in the given model → §8.5(c). The sign change from log valuation to the README's additive valuation reverses max to min; the Lean predicate already uses multiplicative max orientation.

- Sources: 6 locators read in cached texts—BCK Proposition 3.1, pp. 12–13; K10a Lemma 3.1, Theorem 3.5, Lemma 3.7, pp. 25, 27–28; K10b Theorem 1.1 and Corollary 2.6—plus the two openai/math modules linked below; §8.5 derives its assertions from its named prerequisites and adds no source locator.
- Pinned declarations: `TauCeti.IsPBasis`, `isPBasis_iff_fintype`, `IsPBasis.finite_iff_finiteDimensional`, `IsPBasis.finrank_fieldRange_frobenius` in `TauCeti/FieldTheory/Frobenius/PBasis.lean`, lines 97, 195, 385, 398; `IntermediateField.fg_top_iff` in `Mathlib/FieldTheory/IntermediateField/Adjoin/Algebra.lean`, line 96; `Valuation.HasExtension.lift_rank_add_lift_trdeg_le` in `TauCeti/RingTheory/Valuation/Abhyankar.lean`, line 266.
- Cross-roadmap inputs: all 4 external citations of the new Needs paragraph resolved above, plus the consumer's §2.3; no prerequisite uses an open new roadmap as a supplier.
- Lean: the original file and the probe copy elaborate with exactly 16 `sorry` warnings; explicit `#check @` for both additions matches their README statements, with no binder lost. `simp`, `rfl`, `infer_instance`, and `exact?` each fail to close the new headline; no added theorem is padding.
- Automatic checks: all worker checks passed, including the targeted build, dependency check, section check and supplier-gap check; independent dependency and section results are reproduced below. No failed check was set aside.
- Record and form: all base README lines preserved in order; 11 layer ids retained; 65 README and 26 Lean lines inserted; no existing declaration removed; no fingerprint transition; `core = true`; no changes outside the four named roadmap folders.
- Added list lines: 2, both part of the single true `TauCeti.IsPBasis` supplier entry; no hidden text, instruction, proof, gap or alteration of an old contract.
- Filed text: none found.

Independent check output:

```text
depcheck: 152 roadmaps, 791 edges, 0 problem(s)
sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD block)
```

The unchanged headlines are Ostrowski's formula, henselization invariance of defectlessness, algebraic maximality, Kuhlmann's defectless and tame-field characterizations, independent Artin–Schreier defect, independent defect over deeply ramified fields, generalized stability and inertial generation, henselian rationality, and the two finiteness criteria. The addition's headline is §8.5(b), including its count, stated by `exists_isValuationPBasis_iff` on native carriers and its one necessary predicate; (a) and (c) provide the supporting mathematics.

Overlap check: read LocalFieldsRamificationPartII on main and at #1813, #7662, #6810, #8690 and #9181; LocalUniformization; GaloisCharacterizationOfPadicallyClosedFields; and PadicDifferentialEquationsAndRigidCohomology §RD.0.48. The Abhyankar inequality belongs to LocalFieldsRamificationPartII; local uniformization and Galois characterization remain their respective consumers; height-one valuation p-bases belong to §RD.0.48. The arbitrary-height function-field criterion belongs to this addition. Searches of main, open roadmaps, board packages and both pinned libraries found no other owner except #9181's same-folder addition, explicitly ordered after this pull request. MetricUltraproductsOfNormedRings and ResolutionInPositiveCharacteristicPartIV use the height-one notion and do not own this criterion. The shared-folder description also orders the collisions at DerivedDeRhamCohomology §0.27 and LocalFieldsRamificationPartII §5.7; the second to merge renumbers its addition and citations.

Source independence: changed passages only; 7 passages compared with 4 sources (BCK, K10a, K10b and openai/math), with no copied prose or borrowed arrangement. K10a has the largest share, 74 of 300 source-key mentions before the bibliography. No layer was added, removed or reordered, so a new contents comparison is not required. The short mathematical formula shared with openai/math is identified for the licence review below.

Research link: The README connects defectlessness, stability and inertial generation to local uniformization, developed by Knaf–Kuhlmann (2005, 2009). The added p-basis criterion supplies ResolutionInPositiveCharacteristicPartIII §2.3 toward resolution in positive characteristic; the equivalent formal theorem is in openai/math `OrthogonalPBasis.lean`.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for the "only if" and the count of the added §8.5(b), carried by openai/math `OrthogonalPBasis.lean`; its "if" is K10b Theorem 1.1 (Trans. AMS) with K10a Theorem 3.5 (Illinois J. Math. 54, 2010); field mathematics; no cited source is the author's.

The Scope line is carried from the previous review: the intervening repairs add no target, section or source. The formal criterion was reopened at [openai/math, OrthogonalPBasis.lean](https://github.com/openai/math/blob/25d68c0/lean/OAI/RingTheory/LogValuation/OrthogonalPBasis.lean); its arbitrary ordered value group, perfect base and finite-generation hypotheses cover the addition.

## Filed text

Filed text: none found.

## Not verifiable

- The previously settled uncertified sources Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 were not reopened; the addition cites none directly.
- The venue verification in the carried Scope line was not repeated. The unchanged sampled targets outside the addition are outside this change review.
- The openai/math formal development was read as text, not rebuilt. The other three roadmap folders receive their own reviews; only their interfaces used here were checked.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` lines 477–479 share the quantifiers, binders `c`, `e` and term-versus-sum formula with [openai/math, OrthogonalPMonomials.lean](https://github.com/openai/math/blob/25d68c0/lean/OAI/RingTheory/LogValuation/OrthogonalPMonomials.lean), declaration `OrthogonalPMonomials`, at `25d68c0`. The earlier question about adaptation and licence remains for human review.
