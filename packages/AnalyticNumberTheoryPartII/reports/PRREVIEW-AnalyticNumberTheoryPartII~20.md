# Review of AnalyticNumberTheoryPartII (pull request #7167 at b15fccd)
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `76264a5`, and a check of the title and description against this head. Both repairs are correct: §5.3j's new `*In Tau Ceti:*` line names eleven declarations that exist at the pin under exactly those names and say what the item says, and the three items added to §5.21j's *Needs:* line exist, precede §5.21j and create no cycle. The title and description agree with the head. Accepted, with two small corrections about untouched text and one format note, all carried from the previous review and none blocking; nothing is left for a human to decide beyond one merge-coordination fact.

## C01 — Untouched text: §5.11 and §5.21q integrate against different `GL₂` measures, and neither states the ratio

A reader cannot tell for which `Z(Φ,u)` the residues of §5.21q hold. The residue at `u=2`, `[Fourier Φ(0)/ρ0+Σ2(Fourier Φ)]/2`, is unchanged when `dg` is replaced by `c·dg`, while `Res Z` is multiplied by `c`, so the formula holds for one `dg` only. §5.11 (line 908) takes the quotient Haar measure of §§5.3k–5.3l, whose torus factors are §5.3j's `d^×x`, for which `C_F¹` has mass `|d_F|^(1/2)κ_F` (`π/2` for ℚ(i)); §5.21 uses Wright's measure of §5.3b, for which that mass is 1. The mismatch is on `main` already, and the description says it is not addressed here. For a separate pull request: say in §5.11 that §5.21 takes `Z` with Wright's `dg` of §5.3b, or state the ratio.

## C02 — Untouched text: the list of consumers of the adelic harmonic analysis (lines 3101–3109) omits three uses of §5.3j

A reader who changes §5.3j and consults this list to find who depends on it misses three roadmaps. GlobalFields §4.3 takes its number-field idele measure from §5.3j (its README, lines 1475 and 1515) and OrbitMeasuresOnAdelicGroups takes `d^×x` and the local zeta integrals from it (its README, lines 19 and 319–332); neither is named in the list. The AdelicAlgebraicGroups bullet (line 3103) names §§5.3f, 5.3k, 5.3l and 5.3m, while its §0.4 at this head takes the idele measure from §5.3j (line 462 there). For a separate pull request: one bullet each for the first two, and "§5.3j's idele measure" added to the third.

## N01 — "which is Wright's measure on `𝔸_F^×` (§5.3b)" in §5.21j (line 1217) would carry Wright's own locator

Wright fixes the mass of `𝔸¹/k^×` as 1 and the idele measure as `d^×λ` times that measure in [103], §1, p.508. §5.3b's locator (§3, pp.514–515) is for the `GL₂` specialization.

## Questions for the author

- §5.3j still cites Tate [129], §§2.3–2.4 (line 670), and the consumers in this pull request describe the measure built on the self-dual one as the variant `N(𝔇_v)^(−1/2)d^×x_v`. Is the citation meant for the local zeta integral only? I could not read Tate's text (a book chapter with no legal copy).

## Previous findings

The previous review (of `76264a5`) raised no finding; its small corrections and format note:

- C01 — repaired: §5.3j now carries "*In Tau Ceti:* `TauCeti.unitsHaar`, `TauCeti.unitsHaar_eq_smul_unitsFormMeasure`, …, `TauCeti.TateZeta.differentiableOn_localZetaIntegral_complex`" (line 659); all eleven names exist at the pin.
- C02 — repaired: the *Needs:* line of §5.21j (line 1231) now lists "§5.3b; §5.3h; §5.3j; §5.3k; §5.21i; …; Tau Ceti `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne`".
- C03 — not repaired (untouched text, offered for a separate pull request): §5.11 still takes "the quotient Haar measure of §§5.3k–5.3l" with no ratio to Wright's measure. C01 here.
- C04 — not repaired (untouched text, offered for a separate pull request): the consumer list still has no bullet for GlobalFields or OrbitMeasuresOnAdelicGroups. C02 here.
- N01 — not repaired: §5.21j still reads "which is Wright's measure on `𝔸_F^×` (§5.3b)". N01 here.

## Verified sound

### Adversarial table

The diff changes no statement; the rows are for the statements the changed lines record or cite.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.3j `d^×x_v`, against `TauCeti.unitsHaar` and `unitsHaar_eq_smul_unitsFormMeasure` | q=2, 3 | README: `(1−q⁻¹)⁻¹·(1−q⁻¹)` = `2·½`, `(3/2)(2/3)` = 1; pin: `unitsHaar_unitFiltration_zero` gives `𝒪[K]ˣ` mass 1; the formula lemma assumes `μ 𝒪[K] = 1` | Same measure | None |
| §5.3j archimedean measures, against `realUnitsMultHaar`, `complexUnitsMultHaar` | docstrings and bodies at the pin | README `dx/abs(x)`, `2dxdy/abs(z)_ℂ`; pin: comap of `realMultHaar`, `complexMultHaar`, documented as `dx / abs x` and `2 dx dy / abs(z)_ℂ` | Same | None |
| §5.3j idele measure, against `ideleHaar` | definition at the pin | pin: archimedean factor times the Haar measure of the finite ideles with `Ôˣ` of mass 1; README: restricted product with every `O_v^×` of mass 1 | Same | None |
| §5.3j convergence and holomorphy on `Re s>0`, against `localZetaIntegral_convergent`, `differentiableOn_localZetaIntegral(_real, _complex)` | unitary ω (exponent r=0); `f=1_O`, σ=0 | pin: integrable and holomorphic for `re s + r > 0`, so `re s > 0` at r=0; `Σq^(−nσ)` diverges at σ=0 | README's half-plane is the pin's | None |
| §5.21j, mass of `C_F¹` finite (new *Needs:* item `isCompact_normOne`) | ℚ; ℚ(i) | pin: `IsCompact (normOne K)` in the idele class group; masses `1` and `π/2`, finite, equal to the factor the definition of `Σ_i` divides by | Holds; the route's input is now listed | None |
| §5.21j *Needs:* order | §§5.3b, 5.3k against §5.21j | lines 577 and 674 precede line 1217; neither lists §5.21j; the section check reports 0 cycles | No cycle | None |

The rows for the untouched statements stand as in the previous review, of `76264a5`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.21 | AnalyticNumberTheoryPartI §2.3a | main, README l.1271 | yes | Hecke continuation, functional equation and poles; use unchanged by this diff |
| 5.21 | AnalyticNumberTheoryPartI §2.5 | main, l.1312 | yes | residue at 1 against `NumberField.dedekindZeta_residue` |
| 5.21 | AnalyticNumberTheoryPartI §2.21 | main, l.1640 | yes | convexity bound; use unchanged |
| 5.21 | AnalyticNumberTheoryPartI §0.23a | main, l.547 | yes | Gamma remainder; use unchanged |
| 5.21 | Tau Ceti `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne` | pin, `TauCeti/NumberTheory/NumberField/Global/Ideles/Norm/Compact.lean` | yes | compactness of the norm-one idele classes |
| 5.3 | AnalyticNumberTheoryPartI §2.3a | main, l.1271 | yes | §5.3j's closing sentence, unchanged by this diff; the new line of §5.3j cites no roadmap |

### Counts

- Library declarations opened at the pin: the eleven of the `*In Tau Ceti:*` line (in `TauCeti/NumberTheory/LocalField/Units/Haar/Basic.lean`, `…/Units/FormMeasure.lean`, `TauCeti/MeasureTheory/Measure/Haar/ArchimedeanMultHaar.lean`, `TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.lean`, `TauCeti/NumberTheory/LocalField/TateZeta/Basic.lean`, `…/Nonarchimedean.lean`, `…/Archimedean.lean`) and `isCompact_normOne`; each fully qualified name was checked against the enclosing `namespace` lines (the `Real` and `Complex` blocks of the archimedean file are sections, not namespaces).
- Cross-roadmap citations resolved: 4 sections of AnalyticNumberTheoryPartI on `main` (7bd4391).
- Pull request text: the title and each sentence of the description were read against this head. For this folder: unit mass 1 at every finite place (§5.3j, §5.3f), residues `±abs(d_F)^(1/2)κ_F` of the products and `f̂(0)`, `−f(0)` of `Σ_i` (§5.21j), and the §5.11 measure left unaddressed all match. For the sibling folders, as far as this roadmap is concerned: `normOne_ideleClass_volume` is in OrbitMeasuresOnAdelicGroups `Suggested.lean` with a fundamental domain and `ideleHaar`; ArithmeticGaloisRepresentations §2.7 uses `(1−q⁻¹)⁻¹dx/abs(x)` with unit mass 1; GlobalFields §4.3 keeps `μ_K^× = D_K^(1/2)μ_ψ^×`; GrossZagierAndArithmeticHeights states its measure as `N(𝔇_v)^(−1/2)d^×x_v` locally and `abs(d_F)^(−1/2)` times §5.3j's globally. No sentence is contradicted, and the 4 new lines add nothing a reader of the description must know (no section, target, declaration or roadmap supplier).
- Record: headings, layer ids and Lean declarations are the same at the merge base and at the head; `Suggested.lean` is unchanged.
- Automatic checks, rerun at this head: all pass except the rule on changes outside the folder (set aside below). Dependency check: `depcheck: 50 roadmaps, 176 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against 7920d6c0d914`.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 14 "declaration uses `sorry`" warnings and nothing else. No probe was needed: the change touches no declaration.
- Seeded sample: none of its fifteen targets (4.3, 4.5, 5.10, 5.15, 5.20, 6.3, 6.6, 6.9, 6.22, 6.33, 6.34, 6.39, 6.41, 6.48, 6.50) lies in or depends on the changed passages.

Overlap check: read AnalyticNumberTheoryPartI (main), AutomorphicSpectralTheory (main) and ArithmeticStatisticsPartV (main); nothing shared with the change. The idele measure and the local zeta integrals have one owner, §5.3j, which now names the Tau Ceti declarations that realise it. No other open pull request changes this folder.

Source independence: changed passages only; 2 added lines (a list of declaration names and a *Needs:* line) hold no prose to compare with a source, none shared; largest share Connes–Marcolli [112], 58 of 286 numbered citations; contents not compared, since the change adds, removes or reorders no layer.

Research link: §§5.21–5.21v are the continuation and residues of the adelic Shintani zeta function of binary cubic forms (Wright 1985; Datskovsky–Wright 1986), used by Lemke Oliver–Wang–Wood (2021) for 3-torsion in class groups; Layer 6 is the Bost–Connes system (Connes–Marcolli 2008). Rests on the README's summary and references and on Wright's text.

Scope: mainstream mathematics — analytic number theory; the change adds no section, target or source. Sources: Wright, Math. Ann. 270 (1985), and Datskovsky–Wright, J. reine angew. Math. 367 (1986), verified on their GDZ title sheets; Heath-Brown, Acta Arith. 72 (1995), from its ICM archive URL; Connes–Marcolli, AMS Colloquium Publications 55 (2008), from the manifest.

## Not verifiable

- Tate [129], §§2.3–2.4, and Ramakrishnan–Valenza [130], Chapter 7, cited by §5.3j on an unchanged line: no legal copy; not read.
- The description as quoted may be cut; only the quoted text was checked.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folder flagged the files of the six other roadmap folders this pull request revises; they are the pull request's own, each with a review of its own, and the rule protects against stray edits to other roadmaps, which these are not.

## Source issues

- none

## For the human reviewers

- Other open pull requests revise the consumer folders this pull request brings into line (the description's shared-folders list names #2772, #3027, #4629, #6712); whichever merges after this one must keep §5.3j's unit mass 1 in its text of those folders.
