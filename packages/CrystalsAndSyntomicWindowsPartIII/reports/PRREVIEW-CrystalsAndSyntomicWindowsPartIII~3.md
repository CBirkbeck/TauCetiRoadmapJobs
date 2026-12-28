# Review of CrystalsAndSyntomicWindowsPartIII (pull request #9802 at a0af173)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is correct. The route of AdicSpacesPartIV §F1.19 now gets the noetherianity of the dagger rings at a non-prime `p` by reduction to primes (`p = 0`, `p = 1`, prime powers, coprime products), each step of which was recomputed, and the flatness of the completion over `A†` now rests on a ring already shown noetherian. There is no small correction and one format note, not blocking; nothing is left for the human reviewers to decide.

## N01 — Supplier sections on the *Needs:* lines carry no section sign

`AbelianDualityAndLifting 1.1`, `CrystalsAndSyntomicWindows 2.3` and the like (for example on the *Needs:* line of 2.2, lines 560–563) would be `AbelianDualityAndLifting §1.1` in the house style. Every id has its roadmap's name directly before it, no list follows one name, and the section check reports nothing.

## Previous findings

- R01 — repaired: "Noetherianity reduces to the prime case. At `p = 0`, `B† = B`, and at `p = 1`, `B† = 0`. For `p = q^h` … For `p = p₁p₂` with `p₁`, `p₂` coprime …" (TauCetiRoadmap/AdicSpacesPartIV/README.md, lines 6504–6524); recomputed below, no new problem.
- C01 (small correction) — settled: the description now says that the AbelianDualityAndLiftingPartII package gives its own section the id F1.19 and that the second to reach main renumbers; no open pull request or written board addition takes the id at this time.
- C02 (small correction) — repaired: the description now names the four suppliers that are not on main and the section AbelianDualityAndLiftingPartII adds to Layer F1.
- N01 — not repaired: repeated above as a format note.
- N02 — repaired: the citation "for the name only" has left the *Needs:* line of 2.2, the Layer 2 Dependencies and the supplier contracts; the sentence of 2.2(c) that gives the name keeps it.
- N03 — repaired: AdicSpacesPartIV's Downstream consumers ends with a sentence naming this roadmap's use of §F1.19 in 1.1(c), clauses (i) and (ii), which is what 1.1(c) uses.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| F1.19 route: `p` in the Jacobson radical of `B†`, every `p` | `r ∈ B†`, `s = {r}` | `rⁿ` is a product of `n ≤ n+1` elements; sum `a`: `(1 − pr)a ≡ 1 − pⁿrⁿ ≡ 1` mod `pⁿ` for all `n`, `⋂pⁿB† = 0` ⇒ `(1 − pr)a = 1` | true | none |
| F1.19 route: `p = 0`, `p = 1` | definition of `A†` | `p = 0`: `pⁿA = 0` for `n ≥ 1`, partial sums are `x₀`, `A† = A`, noetherian (finite type over `ℤ`); `p = 1`: all `A/pⁿA = 0` | true | none |
| F1.19 route: `p = q^h` | both directions; `q = 2, h = 2` | `x_n` at place `hn`: `≤ n+1 ≤ hn+1` factors, `Σ q^(hn) x_n = Σ pⁿx_n`; `z_n = Σ_(j<h) q^j y_(hn+j)`: `≤ hn+h = h(n+1)` factors of `s`, i.e. `≤ n+1` of products of `≤ h`; `Σ pⁿz_n = Σ q^m y_m` | one subring | none |
| F1.19 route: `p = p₁p₂` coprime | both directions; `p = 6` | forward: `p₁ⁿ(p₂ⁿx_n) = pⁿx_n`, same partial sums; converse in `ℤ[X_s]`: `W_(n+1) − W_n ≡ p₁ⁿU_n ≡ 0` mod `p₁ⁿ`, `≡ p₂ⁿV_n ≡ 0` mod `p₂ⁿ`, torsion-free ⇒ quotient by `pⁿ` of degree `≤ n+1`; `W₀ = 0` | product of the two dagger rings; injective inside the completion | none |
| F1.19 route: flatness of `A → A†` | order of the steps | `A`, `A†` noetherian by the paragraph above; Mathlib `AdicCompletion.flat_of_isNoetherian` (instance, `[IsNoetherianRing R]`) on each; completion of `A†` is that of `A` (`A†/pⁿ = A/pⁿ`); faithfully flat over `A†` ⇒ `A†` flat over `A` | no circle | none |
| Status paragraph of the contracts (lines 1095–1107) | the library's Noetherian file | `DaggerRing.noetherian (p : ℕ) (A) [Algebra.FiniteType ℤ A]`, proved through the private `stage`; header: no regularity of `p` needed; `DagFinite.flat_unit` present | the sentence is true | none |

The rows of the previous review for the untouched statements stand as in that review, of `bf267df`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | AbelianDualityAndLifting 1.1 | open pull request, §1.1(a), (g) | yes | unchanged item of the changed line |
| 2.2 | CrystalsAndSyntomicWindows 2.3 | design on the board, (a), (g) | yes | as in the previous review |
| 2.2 | CrystalsAndSyntomicWindowsPartII 1.1 | open pull request, (c)–(e) | yes | |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | main | yes: finite-pinching square, unique map | |
| F1.19 | §F1.5 (*weak-completion*, *weak-completion-presentation*) | main | yes: (b), (d) at `p` prime; the other `p` reduce to it in the route | R01 repaired |

- Source locators checked against the text: OAI26lib WeakCompletion/Noetherian.lean (`DaggerRing.noetherian`, `stage`, `DagFinite.noetherian`, `DagFinite.flat_unit`, the file's header), 5 of 5 as the changed sentence gives them. The seeded sample falls in no changed passage.
- Library declarations opened at the pins: Mathlib `AdicCompletion.flat_of_isNoetherian` (Mathlib/RingTheory/AdicCompletion/AsTensorProduct.lean); Tau Ceti `AdicCompletion.faithfullyFlat_of_le_jacobson` (used in TauCeti/RingTheory/Henselization/Noetherian.lean).
- Cross-roadmap citations resolved: the rows above; ReductiveGroupsPartII is now named only in the sentence of 2.2(c), as the source of a name.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 162 roadmaps, 1083 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 83e3e2c0d9d9`. `Suggested.lean` (unchanged) elaborates with six `sorry` warnings only. No unit of the folder changes fingerprint.
- Supplier addition: against `bf267df` the change to AdicSpacesPartIV is inside the new unit F1.19 and one sentence at the end of its Downstream consumers; the sentence is true, names only the user of F1.19, and carries no statement, gap or instruction.
- Pull request's text: the title and description agree with this head (the reduction to primes, the consumer sentence, the four suppliers not on main, the shared id F1.19 are all stated).
- Filed text: one changed passage compared (the route of the addition filed for AdicSpacesPartIV Layer F1, board issue 45403); departures: none. The statement of F1.19 is unchanged; only its route and a status sentence changed.
- Overlap check: read CrystalsAndSyntomicWindowsPartIV, CrystalsAndSyntomicWindowsPartII and AbelianDualityOnToriPartII; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only; 3 passages compared with 1 source (the reduction to primes, the flatness sentence and the status sentence against the header and statements of OAI26lib WeakCompletion/Noetherian.lean), none shared: the reduction to primes is not the library's argument; largest share OAI26lib, as before; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: The layers are steps of the formal proof, in the OpenAI mathematics collection (2026), that the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal logarithm of HeightsRationalPointsAndObstructions §1.16 (Katz; Mattuck). Rests on the README's Summary and OAI26lib as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (github.com/openai/math, not refereed), where `WeakUniversality`, `exists_log`, `tiny_eq_iff` were opened. Field: arithmetic algebraic geometry. Author CBirkbeck matches no source author. Fit: Mathlib `GrpObj`, `DualNumber`; Tau Ceti weak completions, Čech cohomology, congruence subgroups.

## Not verifiable

- The package READMEs of AbelianDualityAndLiftingPartII and CrystalsAndSyntomicWindows: not readable here; their citations stand as resolved in the previous review, against the accepted designs on the board.
- OAI26lib ChartGAGA, ProjectiveComparison and TwistAcyclic files behind F1.19: not opened; the unchanged statuses resting on them were not checked against the files.

## Source issues

- none

## For the human reviewers

- none
