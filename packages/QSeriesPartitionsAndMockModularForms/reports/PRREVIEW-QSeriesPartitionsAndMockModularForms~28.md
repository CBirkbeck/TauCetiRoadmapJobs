# Review of QSeriesPartitionsAndMockModularForms (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of 53 changed lines since `e022175`: the folder's only change is that `main` was merged in, which brings the generated `PROGRESS.md` and `STATUS.md` of `main`; `README.md` and `Suggested.lean` are as the previous review read them, and against `main` the folder still differs only in the ten lines that cite MetaplecticAutomorphicForms §2.8a. The description's sentence on this roadmap is now right. No finding; two small corrections on untouched text (a statement of `Suggested.lean` that the pinned Tau Ceti proves, and the one supplier gap inherited from `main`) and no format note, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the q-binomial theorem of §2.4 is stated with `sorry` although the pinned Tau Ceti proves it

The status text merged in with `main` records that §2.4 "has the small-base q-binomial theorem and both Euler expansions", and this is already so at the pinned commit `f98bd9c`: `TauCeti.hasSum_qPochhammer_mul_pow_div_qPochhammer` and `TauCeti.summable_norm_qPochhammer_mul_pow_div_qPochhammer` (`TauCeti/Analysis/SpecialFunctions/QPochhammer/Binomial.lean`) are the two conjuncts of `qBinomial` in `Suggested.lean`, for every complete normed field, with `TauCeti.qPochhammer x q n` defined as the same product `∏ i ∈ range n, (1 − x·q^i)` (`TauCeti/Algebra/Ring/QPochhammer/Basic.lean`); `TauCeti.hasSum_inv_tprod_one_sub_mul_pow` and `TauCeti.summable_norm_pow_div_qPochhammer` (`TauCeti/Analysis/SpecialFunctions/QPochhammer.lean`) are the disc half of `euler_qExponential`. So `qBinomial` asks an implementer for nothing, and a reader of §2.4 cannot tell that its first sentence is realised. I compared the statements by reading the declarations at the pin; I did not elaborate the two-line proof, as that module's object file is not built here.

The smallest repair keeps §2.4 as it stands and adds, after its statement, the line `` *In Tau Ceti:* `TauCeti.hasSum_qPochhammer_mul_pow_div_qPochhammer`, `TauCeti.summable_norm_qPochhammer_mul_pow_div_qPochhammer`, `TauCeti.hasSum_inv_tprod_one_sub_mul_pow`, `TauCeti.hasSum_tprod_one_sub_mul_pow`. ``, and drops the restatement `qBinomial` from `Suggested.lean` (with its name in the bullet of §2.4 and in the module docstring's list). `qBinomial_largeBase` and `euler_qExponential` stay: the large-base form and the conjunction with the entire series in the form `Σ q^(n(n−1)/2)zⁿ/Pₙ(q;q)=P(−z;q)` are not single declarations at the pin.

## C02 — Untouched text: one supplier gap inherited from `main` remains declared

README.md still declares `gap:analytic-elliptic-regularity` (the *Needs:* line of §8.3, the Layer 8 Dependencies, and "What PDE must provide" under "From TauCetiRoadmap.PDE"), and the scope paragraph assigns it to "Part II of its owner", a roadmap that is neither on `main` nor an open pull request. This pull request did not write it and it does not block. The repair offered is the one this pull request applied to the metaplectic contract: state interior real-analyticity of solutions of linear elliptic operators with real-analytic coefficients in PDE as a new section at the end of its Layer 5 (after §5.7), and cite it; the README's own contract paragraph already gives the statement and its hypotheses.

## Previous findings

- none: the previous report (of `e022175`) had no finding.
- Its C01 — repaired: the description now reads "In QSeriesPartitionsAndMockModularForms the only change is that MetaplecticAutomorphicForms §2.8a is cited in place of `gap:classical-metaplectic-model`", and no conflict note lists this README.
- Its C02 — not repaired: carried as C02 above (untouched text, not blocking).

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| none (no section of README.md changed since `e022175`) | MetaplecticAutomorphicForms §2.8a (the pull request's change against `main`, cited from §§5.2, 6.1, 6.3, 8.1) | yes, heading "2.8a Classical square-root model of the real rank-one cover" at this head | yes | §2.8a is unchanged since `e022175` (the supplier's README gained only §§3.46–3.47 and their list lines); rows of the previous review stand |
| STATUS.md, frontier (generated, equal to `main`) | ModularForms Layers 10A–10B | yes, "10A Arithmetic specialization of the quotient", "10B Compact-Riemann-surface cohomology" on `main` | yes | generated text; names the sections §4.8a's level-11 basis rests on |

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / other side | Result |
|---|---|---|---|---|
| §2.4 q-binomial (cited by the changed status text; C01) | a=2+i, q=1/2, z=i/4, 200 terms | Σ Pₙ(a;q)zⁿ/Pₙ(q;q) = 1.5997920571−0.5738768489i | P(az;q)/P(z;q), 300 factors: 1.5997920571−0.5738768489i | holds; pinned declaration has the same hypotheses ‖q‖<1, ‖z‖<1 |
| §2.4 Euler, entire form (C01: not one pinned declaration) | q=1/2, z=3 (outside the disc) | Σ q^(n(n−1)/2)zⁿ/Pₙ(q;q) = 34.2758209950 | P(−z;q) = 34.2758209950 | holds for ‖z‖≥1; pinned form has (−1)ᵏ and z, equal after z↦−z |
| §4.5 congruences named in the changed status text | n=0, 1 | 5 ∣ p(4), p(9); 7 ∣ p(5), p(12) | p(4)=5, p(9)=30; p(5)=7, p(12)=77 | holds; these declarations are at Tau Ceti `51781f9`, not at the pin `f98bd9c` (searched: absent), so no README line is owed |

The rows of the previous review for the untouched statements stand as in the previous review, of `e022175`.

- Change since `e022175`: `PROGRESS.md` (+9 lines) and `STATUS.md` (22 lines replaced), both generated and equal to `main` at this head; `README.md`, `Suggested.lean`, `metadata.toml` unchanged. Against `main` the folder differs in 22 lines of README.md only (10 insertions, 12 deletions): the §2.8a citations.
- Record: 11 layers at the merge base, 11 at the head; no heading, item or Lean declaration removed, added or restated.
- Library declarations opened at the pin: 5 (`TauCeti.qPochhammer`, `TauCeti.hasSum_qPochhammer_mul_pow_div_qPochhammer`, `TauCeti.summable_norm_qPochhammer_mul_pow_div_qPochhammer`, `TauCeti.hasSum_inv_tprod_one_sub_mul_pow`, `TauCeti.hasSum_tprod_one_sub_mul_pow`); searched and absent at the pin: `five_dvd_card_partition_five_mul_add_four`, `progressionGenFun`, `etaDecimation_two_mul_add_one_eq`, `card_isGapTwo_eq_card_isPlusMinusOneMod5`, `hasSum_rogersRamanujan`.
- Source locators: none lies in changed text; the seeded sample falls in untouched sections and stands as in the earlier full review.
- Cross-roadmap citations resolved: 2 (the table above). Outside the folder the pull request changes only the roadmap folders it names as its own (51 folders in all, nothing outside `TauCetiRoadmap/`).
- Dependency check: `depcheck: 24 roadmaps, 107 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QSeriesPartitionsAndMockModularForms/Suggested.lean`: 19 `sorry` warnings, no error, nothing else. The worker's automatic checks all passed. No signature changed, so the `#check` comparison stands as in the earlier full review.
- Overlap check: read HalfIntegralWeightModularForms, HabiroNahmSeries, ModularForms; nothing shared (the pair model of the square-root cover has one owner, MetaplecticAutomorphicForms §2.8a). The one other open pull request touching this folder merges cleanly with this head; no cited id is dropped by an open pull request.

Source independence: changed passages only; the change adds no prose of the roadmap's own (two generated files, equal to `main`), so 0 passages compared with 0 sources; largest share Zwegers2002, 26 of the parenthesised locators, as in the previous review; arrangement not compared, as no layer is added, removed or reordered.

Research link: Layers 5–6 and 10–11 state Zwegers' completion of Appell–Lerch sums (Zwegers 2002, Theorem 1.11) and its use by Bringmann–Ono (2006) for rank generating functions as harmonic Maass forms; Layer 8 is the Bruinier–Funke (2003) theory of weak Maass forms; Layer 4 the Watson (1938) and Atkin (1967) congruences. Rests on the README summary and the two sources read.

## Not verifiable

- The two-line proof of `qBinomial` from the pinned declarations (C01) was not elaborated: the object file of `TauCeti.Analysis.SpecialFunctions.QPochhammer.Binomial` is not built on this host; the statements were compared by reading.

## Source issues

- none

## For the human reviewers

- none
