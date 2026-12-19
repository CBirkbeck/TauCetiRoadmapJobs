# Review of AdelicAlgebraicGroups (pull request #7167 at b15fccd)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `76264a5`, so this round reads the pull request's title and description against this head and rechecks §0.4 against its supplier AnalyticNumberTheoryPartII §5.3j, whose text changed since. Accepted: every sentence of the description that I checked holds at this head, and §5.3j still states the measure §0.4 takes from it. There are two small corrections (the description leaves out that §0.4 no longer defines the idele measure and loses a Check; an untouched `*Lean:*` line is out of date) and one format note; none blocks. Nothing is left for a human to decide.

## C01 — The description does not say that §0.4 now takes its idele measure from AnalyticNumberTheoryPartII §5.3j instead of defining it, nor that a Check is removed

The description's one sentence on this folder is "AdelicAlgebraicGroups §0.4 and AutomorphicLFunctionsAndLocalFactors AL.1 state one multiplicative measure and carry no conversion between two." It is true, but a reader of it would not learn two things the change does here. First, on `main` the item *Normalized Haar measure on the ideles* of §0.4 defines `d^×x` as a restricted product and the scope section lists "the normalized Haar measures on the adeles and ideles" as owned; at this head the item opens "let `d^×x` be the Haar measure on the idele group `𝔸_K^×` of AnalyticNumberTheoryPartII §5.3j" and the scope bullet owns only the identification with a restricted product on Mathlib's idele group. The measure has changed owner. Second, the fifth Check of the item (over `ℚ(i)`, masses `4π` against `2π`) is removed, since both measures now give `4π`.

A sentence such as this would cover both: "In AdelicAlgebraicGroups §0.4 the idele measure is no longer defined in the roadmap: it is the measure of AnalyticNumberTheoryPartII §5.3j, and §0.4 proves its restricted-product form on Mathlib's idele group; the comparison with the former §5.3j measure and its Check over `ℚ(i)` are removed. No heading and no `Suggested.lean` declaration changes."

## C02 — Untouched text: §0.4, item *Normalized Haar measure on the ideles*, still says that nothing in Lean realises it

The line "*Lean:* none; specified in the README only." (line 476) is out of date: the pinned Tau Ceti has `TauCeti.GlobalNumberFields.ideleHaar` and `ideleHaar_eq_map_prod_restrictedHaar` in `TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.lean`, and AnalyticNumberTheoryPartII §5.3j at this head now names both on its own `*In Tau Ceti:*` line. An `*In Tau Ceti:*` line after the statement would record it. Carried from the previous review; it can go in a separate pull request.

## N01 — AnalyticNumberTheoryPartII's consumer entry for this roadmap still does not name §5.3j

The bullet beginning "AdelicAlgebraicGroups builds its adelic Haar and Tamagawa measures" names §§5.3f, 5.3k, 5.3l and 5.3m; a clause for §5.3j would show the use §0.4 now makes of it.

## Previous findings

- none: the previous report (of `76264a5`) had no finding. Its C01 is C02 here, not repaired (line 476 unchanged); its N01 is N01 here, not repaired.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §0.4 idele item against §5.3j at this head (supplier text changed since `76264a5`) | finite `v`; `ℚ_2`, `1+4ℤ_2`; complex annulus `1≤|z|≤e` | §5.3j: `(1−q⁻¹)⁻¹·(1−q⁻¹)=1`; `2·(1/4)=1/2`; `2·2π·1=4π`; §0.4 Checks: `1`, `1/2`, `4π` | agree |
| Description: idele measure is `|d_F|^{1/2}` times the self-dual-based one | `ℚ`; `ℚ(i)` | §5.3j: self-dual product is `|d_F|^(−1/2)d^×x`: factor `1`; `1/2`, inverse `2=|−4|^{1/2}` | true |
| Description: norm-one idele classes have volume `|d_F|^{1/2}κ_F` | `ℚ`; `ℚ(i)` | `1·1=1`; `2·π/4=π/2`; class-number formula `2^0(2π)^1·1·1/4=π/2` | true; matches OrbitMeasuresOnAdelicGroups 3.4a Check |
| Description: residues of the unnormalized products in §5.21j | principal character | `|d_F|^(1/2)κ_F f̂(0)`, `−|d_F|^(1/2)κ_F f(0)`; `Σ_i` scaled by `(|d_F|^(1/2)κ_F)^(−1)`: `f̂(0)`, `−f(0)` | as §5.21j states |
| Description: Fourier transform of `1_{O_v}` for the self-dual measure | conductor exponent `ν=0`, `ν=1` | `1_{O_v}`; `q^{−1/2}1_{ϖ^{−1}O_v}`; ArithmeticGaloisRepresentations §2.7: `q^(−ν/2)1_{ϖ^(−ν)O_v}` | true |

The rows of the previous review for the untouched statements stand as in that review, of `76264a5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 *Normalized Haar measure on the ideles* | AnalyticNumberTheoryPartII §5.3f | yes | yes: restricted product of Haar measures, `dx_v(O_v)=1` | unchanged section, supplier re-read |
| §0.4 *Normalized Haar measure on the ideles* | AnalyticNumberTheoryPartII §5.3j | yes | yes: `d^×x` on `𝔸_F^×`, `O_v^×` mass `1`, `dx/|x|`, `2dxdy/|z|_ℂ` | the supplier gained an `*In Tau Ceti:*` line and nothing else that §0.4 uses changed |

- The pull request's text, sentence by sentence against this head: §5.3j (mass `1`, the formula, `TauCeti.unitsHaar`, `TauCeti.GlobalNumberFields.ideleHaar`, both present at the pin); OrbitMeasuresOnAdelicGroups 3.4a and `normOne_ideleClass_volume` (declared; its docstring says `τ(G_m)=1` is not stated); §5.21j (`Σ_i` defined with `(|d_F|^(1/2)κ_F)^(−1)`); ArithmeticGaloisRepresentations §2.7; GlobalFields §4.3 (`μ_K^× = D_K^(1/2)·μ_ψ^×`, identified with §5.3j); GrossZagierAndArithmeticHeights conventions (`N(𝔇_v)^(−1/2)d^×x_v`, `|d_F|^(−1/2)` globally); §5.11 uses the quotient Haar measure of §§5.3k–5.3l. None contradicted.
- Folder against `main`: 45 lines of README, no heading, layer or Lean declaration removed, added or retitled; one Check removed (C01).
- Seeded sample: only §0.4 meets the change against `main`; no passage changed since `76264a5`, and the README flags no locator as unverified. Source locators checked this round: 0.
- Library declarations opened at the pin: `TauCeti.unitsHaar` (`TauCeti/NumberTheory/LocalField/Units/Haar/Basic.lean`), `TauCeti.GlobalNumberFields.ideleHaar` (`TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.lean`).
- Cross-roadmap citations resolved: 5 (AnalyticNumberTheoryPartII §§5.3f, 5.3j and its consumer entry; GlobalFields §4.3; OrbitMeasuresOnAdelicGroups 3.4a).
- Dependency check: `depcheck: 50 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean`: 19 `declaration uses sorry` warnings and nothing else; the file is unchanged from `main`.
- Outside the folder: only the six roadmap folders the pull request names as its own. Another open pull request (the RiemannHypothesisForDirichletLFunctions revision) conflicts in this README; the description's shared-folders paragraph states the rebase rule.

Overlap check: read GlobalFields, AnalyticNumberTheoryPartII (§§5.3f–5.3j), ReductiveGroupsPartII and HilbertModularForms scope (as in the previous review; GlobalFields §4.3 and §5.3j re-read at this head); the idele measure `d^×x` is shared with AnalyticNumberTheoryPartII §5.3j, which owns it, and §0.4 and GlobalFields §4.3 cite it; nothing else shared.

Source independence: 0 passages compared (changed passages only: none changed since `76264a5`); for the change against `main` the previous review compared 4 passages with 1 source, none shared; largest share [Rosengarten], 1 of 1 locator in the change; contents not compared, as no layer is added, removed or reordered.

Research link: §0.4's idele measure is the convergence-factor normalization behind Tamagawa measure (Rosengarten 2020 preprint, §1.1, after Oesterlé 1984); the roadmap's finite-volume and Tamagawa targets after Borel (1963) rest on it. From the README's Layers 0 and 2 and [Rosengarten] §1.1, which I read.

Scope: mainstream mathematics — the change adds no target and no source: it removes from §0.4 a comparison that the supplier's change makes false. The roadmap's headline targets rest on Borel, Publications mathématiques de l'IHÉS 16 (1963), whose venue I verified on the Numdam copy. No cited work is by the pull request's author.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
