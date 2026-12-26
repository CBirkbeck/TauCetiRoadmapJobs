# Review of ResolutionInPositiveCharacteristicPartII (pull request #9181 at dbf164f)
**Verdict:** accepted

**Summary.** The previous blocking finding is repaired: the shared supplier results are now cited from their earlier owner, and the remaining additions extend them. The source-hypothesis correction is also repaired; no findings, small corrections or format notes remain in this incremental review. The deferred numbering item stands, and the previously recorded licence question remains for human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: README §§1.4, 3.2, 3.3, 4.2, 6.2 and 8.3 cite Part III's supplier sections by title; the contracts distinguish their results from the remaining additions. The duplicate field-theorem declarations are absent.
- C01 — not repaired: deferred (D01).
- C02 — repaired: the locator in §4.2, line 337, explicitly says that `isAlgebraic_of_cutoff` assumes A finitely generated over k with fraction field K; the broader statement retains its separate route.

## Verified sound

Incremental re-review of 65 changed lines since 7ed56ea. The diff adds no section, target or source. Here k is perfect of characteristic p when required, and ε is a positive infinitesimal.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.4, agreement and graded-ring convention | k(t), v = −ord_t, u ≥ v on k[t], u(t) = −1 | v(t²+t³) = u(t²+t³) = −2; symbol(t) has degree −1; trdeg gr_u K = 1 ≤ 1 | agreement and sign preserved | supplier citation |
| 3.2, valuation p-basis comparison | p = 2, k(t), g = −ord_t; tuples (t), (1+t) | term values for (t) differ modulo 2; g(1+(1+t)) = −1 < max(0,0) = 0 | first orthogonal, second not | supplier citation |
| 3.3, independent symbols | p = 2 or 3, k(t), −ord_t | gr K = k[τ,τ⁻¹]; τ transcendental; symbol(1+t) = 1 = 1ᵖ | criterion retained | graded-ring input redirected |
| 4.2, algebraic shifts | p = 2, A = k[t²,t³], x = t³, d = t² | shift by 1: σ₂(t²) = t⁻⁴; by d⁴: σ₂(t²) = t¹²; [k(t):k(t³)] = 3, separable | rescaling and algebraicity agree | locator qualification |
| 6.2, trivial-valuation Check | A = k[t], trivial m, no letters; also K = k | g = m = 0 on nonzero elements; frames ((t),1) and (∅,1); p-basis sizes 1 and 0 | cited basis theorem applies | supplier citation |
| 8.2, retained use of DDR 0.27(f) | A = k[t]_(t), K = k(t) | p-rank(K) = 1 = trdeg(K/k); [K:Kᵖ] = p | clause (f) still supplies the count | no lost input |
| 8.3, rigidity at depth zero | A = k[t], W = deg, frame ((t),1) | cost = 1; 1 ≥ m(t) ≥ 0+1; trdeg gr_W K = 1 = n | m = W; g(tᵃ) = a | inequality supplied by clause (b) |
| LFR-II contract, symbols and transcendence degree | t-adic k(t); trivial valuation on k(t) | gr = k[τ,τ⁻¹], 1 = 1+0; trivial gr = k(t), 1 = 0+1 | earlier supplier covers both | shared results cited |
| DDR contract, separating bases | K = k(t), x = t+tᵖ; negative control x = tᵖ | derivative 1 versus 0; [K:k(tᵖ)] = p, inseparable; [K:Kᵖ] = p | separating-basis criterion unchanged | field equivalence cited |
| DVF contract, existence and choice in a subring | p = 2, K = k(t), t-adic; A = k[t²,t³] | [K:K²] = 2 = [ℤ:2ℤ]·1; t·t² = t³ ∈ A; exponents 0,3 distinct modulo 2 | criterion cited; general subring clause retained | ownership separated |

Rows for untouched statements stand as in the previous review, of 7ed56ea.

In the citation table, “Part III addition” means the supplier file at #9170, head 73c8dcc. The title identifies that section independently of its deferred numeric id.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ResolutionInPositiveCharacteristicPartIII §3.6 | 73c8dcc | yes | clause (ii), agreement |
| 1.4 | LocalFieldsRamificationPartII Layer 5, *The graded ring of a valuation and Gauss valuations* | Part III addition | yes | (a), graded ring and symbols |
| 2.2 | ResolutionInPositiveCharacteristic §4.1 | 02752b8 | yes | multigradings |
| 2.2 | LocalFieldsRamificationPartII §5.7 | dbf164f | yes | (b), graded-domain clause retained |
| 3.2 | ResolutionInPositiveCharacteristicPartIII §2.1 | 73c8dcc | yes | orthogonality and p-monomials |
| 3.2 | ResolutionInPositiveCharacteristicPartV §2.1 | 7146d9a | yes | frames and adapted pairs |
| 3.2 | DefectOfValuedFields §0.3 | main | yes | valuation basis of K/Kᵖ |
| 3.2 | DefectOfValuedFields Layer 8, *Valuation p-bases of function fields over a perfect field* | Part III addition | yes | opening definition covers any characteristic-p field |
| 3.3 | DefectOfValuedFields §2.7 | dbf164f | yes | (a), independent p-monomials and symbols |
| 3.3 | DerivedDeRhamCohomology §0.27 | dbf164f | yes | (a), independence over perfect subfields |
| 3.3 | LocalFieldsRamificationPartII Layer 5, *The graded ring of a valuation and Gauss valuations* | Part III addition | yes | (a), domain and k-algebra |
| 4.2 | ResolutionInPositiveCharacteristicPartIII §3.2 | 73c8dcc | yes | (i); narrower (iii) explicitly distinguished |
| 4.2 | DerivedDeRhamCohomology Layer 0, *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* | Part III addition | yes | (c), separating transcendence basis |
| 4.5 | DerivedDeRhamCohomology §0.27 | dbf164f | yes | (a), pʳ-bases; (d), lifts |
| 6.2 | ResolutionInPositiveCharacteristicPartIII §5.4 | 73c8dcc | yes | SR_k from (AC)_k, as stated |
| 6.2 | DerivedDeRhamCohomology Layer 0, *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* | Part III addition | yes | (c), second Check only |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | 02752b8 | yes | regularity over a perfect field |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | 7146d9a | yes | depth-zero criterion |
| 8.2 | DerivedDeRhamCohomology §0.27 | dbf164f | yes | (a), (g), and p-rank count in (f) |
| 8.3 | LocalFieldsRamificationPartII Layer 5, *The graded ring of a valuation and Gauss valuations* | Part III addition | yes | (b), trdeg gr_W K ≤ trdeg K |

- Sources: six affected passages checked against six OAI26lib files, including sampled §§1.4, 3.2, 3.3 and 4.2; `Rescaling.lean: isAlgebraic_of_cutoff` has both hypotheses now acknowledged.
- Pinned declarations opened: Mathlib `Valuation` (Mathlib/RingTheory/Valuation/Basic.lean:81); Tau Ceti `IsPBasis` and `IsPBasis.fintypeBasis` (TauCeti/FieldTheory/Frobenius/PBasis.lean:97, 373), and `Valuation.centerIdeal` (TauCeti/RingTheory/Valuation/Center.lean:77).
- Citations: 20 affected or immediately dependent supplier citations resolved above; the three shared additions and the removal of duplicate field signatures were compared against #9170.
- Lean: unchanged file; targeted build and direct elaboration pass with three `sorry` warnings only. The elaborated headline types retain their hypotheses; the earlier padding probes stand.
- Automatic checks: all passed at this head; independent dependency and section reruns pass, with their output below. No supplier gap or change outside the named folders and record; `core = true` is present.
- PR text: the prose and `roadmap-summary` block agree with this head; the description names the supplier ownership split, the two unchanged supplier Lean files and the required merge order.
- Filed text: six sections compared in their affected passages (§§1, 3–7, board issue 40703); departures: none. The shared additions are carried by citations to their owners. Beyond the filed text: no new target in this diff.

Dependency and section output:

```text
depcheck: 153 roadmaps, 794 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartIII (#9170 at 73c8dcc); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ResolutionInPositiveCharacteristicPartIII, ResolutionInPositiveCharacteristicPartV, ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartIV, ResolutionInPositiveCharacteristicPartVI and LocalUniformization. Part III owns formal motions, orbits and refinement; Part V owns weights, frames and valuation families. The shared graded-ring, field-p-basis and valuation-p-basis results belong to Part III's additions in the three named suppliers, now cited here. The retained additions cover broader ring or monoid statements and further consequences. No new ownership conflict remains; D01 records the numbering collision.

Source independence: changed passages only; six passages compared with one source, OAI26lib, with no copied expression beyond mathematical formulas and short standard statements. Its largest share remains 48 of 48 locators. No layer was added, removed or reordered, so the previous arrangement comparison stands; no new source material is reused.

Research link: the graded ring of a valuation and its transcendence-degree formula, used in 1.4 and 8.3, are tools of Teissier's valuative programme for local uniformization (Teissier 2003, §2.3 and Proposition 3.5; README References). GAR_k is the affine core of log resolution in positive characteristic (README Summary).

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the published, personal and importance tests: openai/math, lean/OAI at 25d68c0 (unrefereed, read at the repository), carries `affine_resolution`, `exists_finite_frame_cover`, `Weight.exists_of_multigrading` and the central notions. Field: algebraic geometry. No cited author matches CBirkbeck.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: `Weight`, `MarkedAlgebra`, `ValuationFamily` and `ExtensionData` in `Suggested.lean` follow, field for field with new names, the structures of openai/math (lean/OAI/AlgebraicGeometry/Resolution, commit 25d68c0, Apache-2.0). Whether a notice is needed is for a human to decide.
