# Review of AutomorphicLFunctionsAndLocalFactors (pull request #7167 at 43ce76d)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 4 lines changed since `76264a5`, and a reading of the pull request's title and description against this head. The two changed sentences repair the two small corrections of the previous review, and both are true as computed: without the factor `q^(−1/2)` the ν=1 functional equation gives `ω(ϖ)q^(1−s)` in place of `ω(ϖ)q^(1/2−s)`, and the unit volume `N𝔡^(−1/2)` named for Tate's measure is the one AnalyticNumberTheoryPartII §5.3j computes for the measure built on the self-dual additive measure. There is no finding; one small correction (a sentence of the description that the repair overtook) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The description's sentence "AdelicAlgebraicGroups §0.4 and AutomorphicLFunctionsAndLocalFactors AL.1 state one multiplicative measure and carry no conversion between two" no longer covers AL.1.1.2, which now gives Tate's unit volume

A reader of the description expects AL.1 to mention one measure only. At this head AL.1.1.2 (line 482) says that `z(s, ω; f) = ζ(f, ωω_s)` holds "with the measure below in place of Tate's, which gives `O^×` the volume `N𝔡^(−1/2)`", which is the datum of the conversion `z = N𝔡^(1/2)·ζ` at a place with nontrivial different; the ν=1 Check of AL.1.2.3 likewise gives the value `q^(−1/2)` for the measure built on the self-dual `dx_ψ`. The statements themselves do use one measure, so the first half of the sentence stands. The description says the corresponding thing of GlobalFields ("keeps its comparison"); the same would be right here: "AL.1 states one multiplicative measure and rescales no test vector; AL.1.1.2 records that Tate's own measure gives `O^×` the volume `N𝔡^(−1/2)`". The title and the rest of the description agree with the folder's change: no heading, layer, supplier or `Suggested.lean` declaration of this folder is added or removed, and the description claims none.

## N01 — In the new clause of AL.1.1.2 the relative "which" can be read with either measure

"with the measure below in place of Tate's, which gives `O^×` the volume `N𝔡^(−1/2)`" (line 482) is settled only by the next paragraph (the measure below gives volume 1). "…in place of Tate's; Tate's gives `O^×` the volume `N𝔡^(−1/2)` at a finite extension F of `ℚ_p` with different 𝔡" would remove the doubt and say for which F the clause speaks.

## Previous findings

- The previous report (of `76264a5`) had no finding (no R01).
- Its C01 — repaired: "dropping the factor `q^(−1/2)` would give `ε=ω(ϖ)q^(1−s)` instead of `ω(ϖ)q^(1/2−s)`" (AL.1.2.1, second Check, line 593).
- Its C02 — repaired: "`z(s, ω; f) = ζ(f, ωω_s)` with the measure below in place of Tate's, which gives `O^×` the volume `N𝔡^(−1/2)` for the different 𝔡 of F over `ℚ_p`" (AL.1.1.2, line 482); wording, N01.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.1.1.2 | AnalyticNumberTheoryPartII §5.3j | yes, at this head | yes | `d^×x_v=(1−q_v^(−1))^(−1)dx_v/|x|_v`, `dx_v(O_v)=1`, mass of `O_v^×` is 1; the self-dual variant is `N(𝔇_v)^(−1/2)d^×x_v`; the section gained only an *In Tau Ceti* line since `76264a5` |
| AL.1.1.2 | AdelicAlgebraicGroups Layer 0 | yes, at this head | yes | §0.4 takes `d^×x` from §5.3j; since `76264a5` only its record line changed |
| AL.1.2.1 | ArithmeticGaloisRepresentations §2.7, Standard-test-function evaluations, `finiteStandardEvaluation` | yes, at this head | yes | `F_v/ℚ_p` finite, c=0: `f_ω=1_(O_v)`, `z=L`, `f̂_ω=q^(−ν/2)1_(ϖ^(−ν)O_v)`, `vol_ψ(O_v)=q^(−ν/2)`; one line of §2.7 reworded since `76264a5`, statement unchanged |

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.1.2.1, Check ν=1 (changed) | ω unramified, `ω(ϖ)=t`, ν=1, `f=1_O` | `z(1−s,ω⁻¹;1_(P^(−1)))=Σ_(n≥−1)(t⁻¹q^(s−1))^n=tq^(1−s)L(1−s,ω⁻¹)`; with `q^(−1/2)`: `ε=tq^(1/2−s)`; without: `tq^(1−s)` | true | none |
| The same Check against AL.1.3.1 (3.23) and AL.1.3.2's first Check | ν=1 in `ε=χ(ϖ^ν)q^((1/2−s)ν)` | `χ(ϖ)q^(1/2−s)`; (3.23) on `1_O`: `⟨z₀(1−s,ω⁻¹),f̂⟩=q^(−1/2)·tq^(1−s)=ε·1` | agree | none |
| AL.1.1.2, Tate clause (changed) | `ℚ(i)` above 2 (`q=2`, `N𝔡=4`); `ℚ_p` | self-dual-built measure: `2·(1/4)=1/2=N𝔡^(−1/2)`; this roadmap's: 1; ratio `z/ζ=2`. `ℚ_p`: both 1 | true | N01 |
| AL.1.1.2 against §5.3j at this head | finite v | §5.3j: self-dual variant is `N(𝔇_v)^(−1/2)d^×x_v`, so unit mass `N(𝔇_v)^(−1/2)`; AL: same | agree | none |
| AL.1.1.2 at archimedean F (clause speaks of `ℚ_p` only) | ℝ, ℂ | Tate: `dx/|x|`, self-dual `dx` Lebesgue on ℝ, twice Lebesgue on ℂ; AL: the same | no discrepancy outside finite places | none |

The rows for the untouched statements stand as in the previous review, of `76264a5`.

- Automatic checks at this head: all passed. Dependency check: `depcheck: 51 roadmaps, 188 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7920d6c0d914 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/Suggested.lean`: 14 `sorry` warnings, no error; the file is unchanged since `76264a5` and against the merge base.
- Supplier citations of the two changed sections resolved at this head: 3 (table above); the changes to the three suppliers since `76264a5` touch no statement AL.1 uses.
- Library declarations opened at the pin for the description's sentence on the normalization: `TauCeti.unitsHaar` and `TauCeti.unitsHaar_unitFiltration_zero` (unit mass one; `TauCeti/NumberTheory/LocalField/Units/Haar/Basic.lean`), `TauCeti.unitsHaar_eq_smul_unitsFormMeasure` (the factor `(1−q⁻¹)⁻¹`; `TauCeti/NumberTheory/LocalField/Units/FormMeasure.lean`), `TauCeti.GlobalNumberFields.ideleHaar` (`TauCeti/NumberTheory/NumberField/Global/Ideles/Haar.lean`).
- Record against the merge base: 22 changed lines in the README, no heading, layer, item, Check or Lean declaration removed or added; nothing is changed outside the pull request's seven roadmap folders.
- Seeded sample (the Check for the theta-Mellin formula, AL.3.5.1): outside the changed passages; it stands as verified in the previous review. Source locators read this round: 0.
- Pull request's text: title and each sentence of the description bearing on this folder read against this head; one sentence overtaken (C01). The sentences on §5.3j (`d^×x_v = (1 − q_v^{−1})^{−1} dx_v/|x|_v`, `dx_v(O_v) = 1`) and on §2.7 (`1_{O_v}`, `ω^{−1}1_{O_v^×}`, transform `q^{−ν/2}1_{ϖ^{−ν}O_v}`) agree with the suppliers at this head as AL.1 consumes them.
- Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared (the multiplicative measure is owned by AnalyticNumberTheoryPartII §5.3j). No cited id is dropped by an open pull request; of the other open pull requests that change this folder, two merge cleanly with this one and the third conflicts in other folders only.

Source independence: changed passages only. Two changed passages compared (the Tate clause of AL.1.1.2 and the ν=1 Check of AL.1.2.1); they cite no source text and are formulas in the roadmap's own words; Tate's thesis was not read. Arrangement not compared: no layer added, removed or reordered.

Research link: AL.1 is Tate's rank-one theory in Kudla's distributional form (Birkhäuser 2004), the n=1 case of the Godement–Jacquet theory (LNM 260, Springer 1972) that AL.2 builds; AL.3 carries strong multiplicity one (Jacquet–Shalika, Amer. J. Math. 103, 1981) and Lafforgue's function-field correspondence (2002). Rests on the README's summary and reference list.

Scope: mainstream mathematics — automorphic L-functions of `GL_n`: Luo–Rudnick–Sarnak, Geom. Funct. Anal. 5 (1995), read in the journal's scan; Jacquet, Contemporary Mathematics (AMS), from its running head; Mok's (2.5.9), read in arXiv v5; its Memoirs AMS 235 (2015) venue is from the reference entry, not verified here.

The change adds no section, target or source since the head the previous review read; the line is written again as the rule for a re-review says.

## Not verifiable

- Tate's thesis (1950), the normalisation of `d^×α` at a 𝔭-adic place: not read (no legal copy at hand); the volume `N𝔡^(−1/2)` in the new clause was checked against AnalyticNumberTheoryPartII §5.3j's self-dual variant at this head and by the computation above.
- Kudla, "Tate's Thesis" (Birkhäuser 2004), §3, the measure convention the hypothesis paragraphs name: no legal copy at hand.

## Source issues

- none

## For the human reviewers

- none
