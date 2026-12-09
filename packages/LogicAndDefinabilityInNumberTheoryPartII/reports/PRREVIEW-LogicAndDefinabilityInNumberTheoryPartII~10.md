# Review of LogicAndDefinabilityInNumberTheoryPartII (pull request #4811 at fdb3467)

**Verdict:** accepted

**Summary.** An incremental re-review of the 55 lines changed since `efa4dca`. Both small corrections of the previous review are repaired: Theorem 7.6 now ends with the transitivity of bi-interpretability (LogicAndDefinabilityInNumberTheory §0.5(d)) and its *Needs:* line and that of 8.2 name §0.5, and the title and the description both count 49 closed gaps. The other changed lines come from `main`: the cyclic Hasse norm theorem for global function fields is now cited from ArithmeticGaloisDuality §R02.3.6, which states it with the hypotheses 0.7 uses. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- none: the previous report (at `efa4dca`) had no finding. Its two small corrections are both repaired.
- C01 (previous) — repaired: 7.6 reads "7.5 transfers to `K`, and the transitivity of bi-interpretability (LogicAndDefinabilityInNumberTheory §0.5(d)) concludes"; *Needs:* of 7.6 "§§0.2 and 0.5", of 8.2 "7.6; LogicAndDefinabilityInNumberTheory §0.5".
- C02 (previous) — repaired: title "Close 49 declared supplier gaps …"; description "closes 49 of them", "49 gap declarations become ordinary citations: 32 of the new sections, and 17 of sections that `main` already had" (32 + 17 = 49).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.6 (route and *Needs:* changed) | `ℚ`; `𝔽₂(t)`; a finite field | `R_∅ = ℤ`, 7.5 alone gives `ℚ ≈ ℤ`; `R_T = 𝔽₂[t]`, `K ≈ R_T` (7.5) and `R_T ≈ ℤ` (7.4) compose by §0.5(d); a finite field interprets only finite structures | holds; the cited clause (d) is the transitivity used, and dittmann_pop line 780 (p. 18) ends "by transitivity" |
| 8.2 (seeded sample; *Needs:* changed) | `ℚ` with `inv`; `ℤ/4`; transfer of bi-interpretability | `1+1 = 2`, `inv(2) = 1/2`: the empty tuple generates `ℚ`; in `ℤ/4`, `2y ∈ {0, 2}`, never 1, and `2 ≠ 0`, so the graph is not total; `K` and `(K, inv)` bi-interpret by identity maps, then §0.5(d) with 7.6 | holds; §0.5 is what the transfer clause needs |
| 0.7 (*Needs:* changed: §R02.3.6 in place of the gap) | `F = 𝔽₃(t)`, `L = F(√t)`, `x = −1`; `L = F`; a non-cyclic extension | at `t = 0` norms are `a² − t b²`: unit norms are squares mod `t`, and `−1` is a nonsquare in `𝔽₃`, so `−1` is no local norm, hence no global norm; `L = F`: every `x` a norm on both sides; 0.7 uses cyclic extensions only | consistent with §R02.3.6, which is stated for finite cyclic `L/F` of global function fields, with the local norm at one `w ∣ v` |
| Contract with ArithmeticGaloisDuality §R02.3.6 (supplier-contract paragraph) | its clauses against the supplier's text | cyclic `L/K` of global function fields; `x ∈ Kˣ` a norm iff a local norm at every place: the supplier states exactly this, with independence of the choice of `w` | every clause provided; the supplier lists this roadmap's 0.7 as consumer |
| Contract with LogicAndDefinabilityInNumberTheory §0.5 | (d) against 7.6 and 8.2 | (d): bi-interpretability is an equivalence relation on nonempty structures, composites `f′∘f`, `g∘g′`; `K`, `R_T`, ℤ, `(K, inv)` are nonempty | provided |

The rows for the untouched statements stand as in the previous review, of `efa4dca`.

- Previous review: no finding; its small corrections C01 and C02 are repaired (above). Seeded sample: only 8.2 lies in changed text (its *Needs:* line); 7.4 and 7.5 are unchanged since the previous review; the other 12 targets are untouched and unaffected.
- Sources: 2 locators read against the text: dittmann_pop Theorem 1.2 (lines 52–54, p. 2) and the end of its proof with the closing paragraph (lines 779–781, p. 18).
- Cross-roadmap citations resolved at this head: ArithmeticGaloisDuality §R02.3.2 and §R02.3.6 (README heading "R02.3.6 The cyclic Hasse norm theorem for global function fields", on `main` as well); LogicAndDefinabilityInNumberTheory §§0.2 and 0.5 (0.5 added by this pull request). Both suppliers are earlier in the merge order. No token `gap:function-field-cyclic-hasse-norm` or `gap:biinterpretation-homotopy` remains in the README.
- Declared gaps: the three that remain (gap:snc-bertini-over-base, gap:finite-field-divisor-adapted-fibration, gap:embedded-resolution-dimension-two) are untouched.
- The folder against `main`: 26 lines, all in README.md (the citations of §0.5); the citation of §R02.3.6, PROGRESS.md and STATUS.md came with the merge of `main`. No heading, layer or Lean declaration removed or added. No file changed outside the folders the pull request owns.
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 176 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 9 `declaration uses sorry` warnings and nothing else; the file is unchanged since the previous review (11 declarations), so the padding probe and binder comparison were not repeated.
- Pull request text: the title and description agree with this head for this folder (counts 49 = 32 + 17; the table row "LogicAndDefinabilityInNumberTheory | §0.5"); the order against the two conflicting tree-wide revisions is stated ("whichever merges second is rebased on the other"), and their conflicts are in other folders.

Overlap check: read LogicAndDefinabilityInNumberTheory, QuadraticFormInvariantsPartII, AdicCoefficientsAndComparisonsPartII, LocalUniformization, AxKochenErshov (as in the previous review; none changed in what this roadmap shares). Homotopy of interpretations and bi-interpretation: owner LogicAndDefinabilityInNumberTheory §0.5. The cyclic Hasse norm theorem: number fields, ClassFieldTheory Layer 13; global function fields, ArithmeticGaloisDuality §R02.3.6; this roadmap states neither. Nothing else the change touches is shared.

Source independence: changed passages only; 4 passages (the route of 7.6, the Scope bullet and the contract paragraph for ArithmeticGaloisDuality, the *Needs:* line of 0.7) compared with 1 source (dittmann_pop pp. 2, 18), none shared beyond the standard phrase "by transitivity"; largest share dittmann_pop (unchanged by this change); no layer added, removed or reordered, so contents not compared.

Research link: Layers 7–8 are Dittmann–Pop's bi-interpretability theorem (2023, Theorem 1.2), built on Aschenbrenner–Khélif–Naziazeno–Scanlon (2020, Theorem 3.1) and Nies's argument; they give the single sentence characterizing each finitely generated field, the strong form of Pop's elementary-equivalence-versus-isomorphism problem (Pop 2002, 2017). Rests on the README summary and dittmann_pop pp. 17–18.

## Not verifiable

- kato_hasse, merkurjev_suslin, moret_bailly, lenstra_cm: uncertified, cited by locator only; untouched by this change.

## Source issues

- none

## For the human reviewers

- none
