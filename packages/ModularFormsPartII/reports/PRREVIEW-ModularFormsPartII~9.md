# Review of ModularFormsPartII (pull request #4811 at 8d62e66)

**Verdict:** accepted

**Summary.** An incremental re-review of 14 changed lines since `560cf8e`; no finding. The one finding of the previous review is repaired in §9.1 itself: the sketch no longer assumes that the resolving blowups of StableReduction §4.4 are centred at singular points, but glues away the part of the resolution lying over regular points, and the gluing was checked step by step and holds. The previous small correction (the description) and format note (§§5.1, 5.4) are repaired too. No small correction, no format note, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: "glue the part of `𝒴′` over `𝒴 ∖ (T ∖ S)` to `𝒴 ∖ S` along the part over `𝒴 ∖ T`"; the contract now reads "Nothing is assumed of where the centres lie". StableReduction §4.1 is cited for the isomorphism off the centre.
- C01 (previous small correction) — repaired: the description now has a paragraph on `gap:udc-all-prime-cuspidal-model-of-full-level`, the §9.1 route with its gluing step, the two new suppliers and the dropped citation of ModularCurvesPartII Layer 11.
- N01 (previous format note) — repaired: §§5.1 and 5.4 say "the rational cusp of §8.8 there".

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §9.1 gluing: the two opens cover 𝒴 and overlap in `𝒴 ∖ T` | S singular points, T points below the centres | `(T∖S) ∩ S = ∅`, so the union is 𝒴; intersection `𝒴 ∖ (S ∪ (T∖S)) = 𝒴 ∖ T` as `S ⊆ T`; both opens (finite sets of closed points removed) | holds | none |
| §9.1: `𝒴′ → 𝒴` an isomorphism over `𝒴 ∖ T` | step `Y_{i+1}` = normalization of the blowup of `Y_i` at `y_i` | off `y_i` the blowup is `Y_i` (StableReduction §4.1), normal, so normalization is the identity; induction over the steps | holds | none |
| §9.1: `S ⊆ T` | a point `s ∈ S ∖ T` | `𝒴′ ≅ 𝒴` near s, so `𝒴′` singular at a point; contradicts regularity of `𝒴′` | holds | none |
| §9.1: glued scheme regular, proper, isomorphic to 𝒴 over `𝒴 ∖ S` | the two charts | chart 1 open in `𝒴′`, regular; chart 2 `𝒴 ∖ S`, regular; over each open of the cover the map is proper (restriction of `𝒴′ → 𝒴`, or the identity); T lies in closed fibres, generic fibre unchanged | holds | none |
| §9.1: a centre on the cusp section | `t ∈ T ∖ S` on the section, parameter `q_N` | in `𝒴′` the parameter becomes `q_N/ϖ` (fourth Check); t is not in S, so the glued model uses the chart `𝒴 ∖ S` there: parameter `q_N` | the failure of the previous head is excluded | none |
| §9.1 with the cusp section off S | cyclotomic compactification smooth near the cusp section | S is off the section, the glued model equals 𝒴 near it, completion `𝓞_K[[q_N]]`; pullback along the morphism to `𝒳(N)` lands there | holds | none |
| §5.4 degree formula (sample) | N = 1, 2, 3 | N=2: `(64/12)(3/4) = 4`, `|SL₂(ℤ/4)|/6/2 = 48/12 = 4`, bound `32/π² ≈ 3.24`; N=3: `18·(3/4)(8/9) = 12`, `144/12 = 12`, bound `≈ 10.9`; N=1 excluded, degree 1 | holds | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `560cf8e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.1 | StableReduction §4.1 | yes, on `main` (the folder at this head is `main`'s) | yes: blowup as relative Proj, proper for a locally finitely generated ideal, "the isomorphism away from the centre" in its API | new citation |
| §9.1 | StableReduction §4.4 | yes | yes: a regular proper model after finitely many normalized blowups in closed points; nothing more is now used | R01 of the previous review repaired |
| §9.1 | StableReduction §§4.5, 5.2; RelativeJacobiansAndIntegralCurveModels §§0.2, 5.1; ModularCurvesPartII §§4.1, 4.8, 4.10, 4.11, 5.13, 6.3; EtaleCohomologyFoundations §F.0.2 | yes | yes (unchanged since the previous review) | none |
| §5.1 | ModularCurvesPartII §8.8 (with §§5.14, 6.4) | yes, on `main` | yes: for `m ≥ 3` the cusp ∞ of `X(ℤ/m×μ_m)` is ℚ-rational and split with parameter `exp(2πiτ/m)`; item 3 gives the rational function field; used at `2m ≥ 4` | none |
| §5.4 | ModularCurvesPartII §8.8 (with §5.14) | yes | yes, as for §5.1, at level `2N ≥ 4` | none |
| §5.1 | FuchsianOrbifolds Layer 5 | yes, on `main` (§§5.2, 5.5 there) | yes: the compactified quotient map of a finite-index inclusion is a finite holomorphic map whose degree is the index (`Subgroup.degree_compactifiedQuotientMap`), which is the degree count used | citation unchanged since the previous review |
| §5.4 | FuchsianOrbifolds Layer 5 | yes, on `main` (§5.5 there) | yes: `[M₂N : ℚ(λ)]` is read as the degree of `X(2N) → X(2)`, the index of the images in `PSL₂`, by the same statement | citation unchanged since the previous review |
| Layer 9 Dependencies | StableReduction §§4.1, 4.4, 4.5, 5.2 | yes | as above | none |
| Scope and ownership | StableReduction §4.1 | yes | yes: "blowups as proper morphisms that are isomorphisms away from their centres" is §4.1's content | none |
| Contract, From StableReduction | §§4.1, 4.4, 4.5, 5.2 | yes | yes: each clause read against the section; the assumed clause on centres is gone | none |

- Source locators checked against the text: 2 (CDT (4.3.3), printed p.657, CDT25 lines 1831–1847, the sampled §5.4; CDT proof of Theorem 4.3.2, pp.656–657, CDT25 lines 1816–1830, for §5.1). The other sampled targets lie outside the changed passages.
- Library declarations opened at the pin: none; the changed text names no new one and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: StableReduction §§4.1, 4.4; ModularCurvesPartII §8.8 (both folders at this head equal `main`'s).
- Automatic checks at this head: all pass; the one note (a bare `import Mathlib`) is not a remark. No gap token and no "must provide" contract remains in the README.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ModularFormsPartII/Suggested.lean`: 15 warnings, all `declaration uses sorry`, no error. The file is unchanged, so the one-tactic probe and the signature comparison were not repeated.
- The record is kept: against `main` the folder changes 44 lines of the README, no layer, heading or item removed or retitled, two contract subsections added.
- Pull request text: the paragraph on this roadmap (the gap stated in §9.1, the suppliers StableReduction §§4.1, 4.4, 4.5, 5.2 and RelativeJacobiansAndIntegralCurveModels §§0.2, 5.1, the gluing step, §8.8 named in §§5.1 and 5.4) agrees with the head. The overlap facts are as before: eight open pull requests conflict in this README, and the description states the renumbering rule for DiophantineApproximationAndTranscendence §5.8.

Downstream use: not repeated (incremental re-review); the clause "the completion of `𝒳(N)` along ε maps into `𝓞_K[[q_N]]` at every prime" of §9.2 is provided by the §9.1 API item, whose route now uses only what its suppliers state.

Overlap check: read NoncongruenceModularForms, VectorValuedModularFunctions and ModularForms; nothing shared. The objects of the change have single owners: blowups, resolution, contraction and minimal models over a discrete valuation ring, StableReduction; the cuspidal model of `X(N)` and the gluing step, this roadmap's §9.1.

Source independence: changed passages only. Four passages (the gluing step of the §9.1 sketch, the scope line, the StableReduction contract, the §5.4 sketch) compared with two sources (CDT25, (4.3.3) and Theorem 7.4.10 with its sketch; Stacks, Lemma 55.8.3 and Proposition 55.8.6 as cited by the supplier), none shared; largest share CDT25, 58 of 64 page locators; contents not compared, as no layer is added, removed or reordered.

Research link: §7.9 is the arithmetic step (Chudnovsky; Bombieri–André; Katz 1970) in Calegari–Dimitrov–Tang's Theorem 7.3.3 on vector-valued modular forms (CDT25, 2025); the roadmap's headline is their proof of the unbounded denominators conjecture. Rests on the README summary and CDT25 §7.3.

## Not verifiable

- Ihara1994 is not cited in the changed text and is settled as uncertified.

## Source issues

- **Misprint** in CDT25 at the proof of Theorem 4.3.2, printed p.656: the source says the form f is taken in the field of level 2Np and outside the congruence field of level 2N; it should be taken in the field of level 2N, outside its congruence field, as Theorem 4.3.1 requires; affects nothing.

## For the human reviewers

- none
