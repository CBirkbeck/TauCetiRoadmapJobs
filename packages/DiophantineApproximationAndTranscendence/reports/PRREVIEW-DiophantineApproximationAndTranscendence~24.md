# Review of DiophantineApproximationAndTranscendence (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 29 lines changed since `8679e99`: the head merged `main`, so fourteen file paths of Tau Ceti declarations in the README and the import header of `Suggested.lean` follow the library's renamed files. Every renamed path exists at the pins and holds the declaration the README names there, no statement changed, the build and the dependency check are clean, and the three small corrections of the previous review are repaired in the description. No finding remains: accepted, with one small correction (to the description) and one format note. Nothing is left for a human to decide.

## C01 — The description does not say that this README also conflicts with #3027

For DiophantineApproximationAndTranscendence the description names the eight pull requests that add another §5.8 ("all eight of #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 move Chudnovsky's theorem …"), and it describes the conflicts with #3027 in five other folders, but not in this one. At its head #3027 adds §§1.3a and 2.5a–2.5c to this README and extends three passages that this pull request extends too: the ownership sentence of Scope and ownership, the "From other roadmaps" paragraph of the supplier contracts, and the References. A trial merge of the two heads conflicts in exactly those three places. No id is shared (#3027 adds nothing to Layer 5 and this pull request nothing to Layers 1–2), so a sentence such as "In DiophantineApproximationAndTranscendence the change also conflicts with #3027 in the ownership sentence, the 'From other roadmaps' paragraph and the References, which both extend; whichever merges second keeps both additions" would complete the account.

## N01 — The code spans of two paragraphs of §5.8 still stop halfway

In the Bombieri–André paragraph and the one after it (lines 3842 and 3844) the first formulas are in code spans and later ones are not, for instance `([K_v:ℚ_p]/[K:ℚ])·log(1/R_v)`, `|G_(pk)|_v=1` and `log p/(p−1)`. One style throughout would read better.

## Previous findings

The previous report (of `8679e99`) had no finding; its three small corrections and its format note, at this head:

- C01 (suppliers of §5.8 named in the description) — repaired: "DiophantineApproximationAndTranscendence §5.8 on PCurvature §§1.1, 1.3–1.5 and ComplexComparisonPartII §C5.6", and "these two roadmaps now cite each other" names PCurvature only.
- C02 (the description's account of the added lines) — repaired: "sentences of the Dependencies paragraphs, Scope and ownership and the supplier contracts that name what the new units need or own".
- C03 (§5.8 among the units citing a work new to their README) — repaired: "The ninth, DiophantineApproximationAndTranscendence §5.8, cites the consumer's source … and two works that neither its README nor the consumer's listed", Katz and Dwork–Gerotto–Sullivan, the latter "has no open copy".
- N01 (code spans of §5.8) — not repaired: lines 3842 and 3844 are unchanged; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §0.5 convergent bounds, cited at the renamed `ContinuedFractions/Basic.lean` | ξ=√2, convergents 1/1, 3/2, 7/5 | k=0: 1/3 < 0.4142 ≤ 1/2; k=1: 1/14=0.0714 < 0.0858 ≤ 1/10 | holds; `Real.one_div_lt_abs_sub_convergent` needs `Irrational ξ`, `Real.abs_sub_convergent_le` does not, as the README says |
| §1.5 Roth auxiliary polynomial (seeded sample), cited at `Roth/Auxiliary/Basic.lean` | d=2, ε=1/2 | README hypothesis exp(ε²n/4)≥4 needs n≥23; the library's 2d≤exp(ε²n/2) needs n≥12, so it is the weaker one; constant 12·b·max(1, house α) on both sides | README sentence agrees with the declaration at the pin |
| §4.3 Thue reduction (seeded sample), cited at `UnitEquation/Thue/Basic.lean` | θ=(0,1,2), (x,y)=(3,1) | a·X=(1−2)/(1−0)·3/1=−3, b·Y=(2−0)/(1−0)·2/1=4, sum 1; in general the numerator is (θ₁−θ₀)(x−θ₂y) | identity holds; the declaration's hypotheses (maximal-rank u, θ₁≠θ₀, m≠0) are those the README lists |
| §5.1 D-finiteness, `PowerSeries.IsDFinite` at `PowerSeries/DFinite/Basic.lean` | f=exp z; f=Σ n!·zⁿ | exp: f′−f=0 with p₁=1≠0; Σ n!zⁿ: z²f′+(z−1)f+1=0, so z²f″+(3z−1)f′+f=0 with p₂=z²≠0 | both D-finite, as intended; the two structures of `Suggested.lean` that use it elaborate |

The diff changes no statement; the rows for the other statements stand as in the previous review, of `8679e99`.

- Changed passages: 14 file paths in 11 README lines (§§0.5, 1.1, 1.5, 2.7, 3.3, 3.6, 4.3, 5.1 and two paragraphs of the supplier contracts) and 5 import lines of `Suggested.lean` (the bare `import Mathlib` replaced by four Mathlib modules; `TauCeti.RingTheory.PowerSeries.DFinite` by `…DFinite.Basic`). The folder now differs from `main` only by the 32 README lines of §5.8 and its bookkeeping; `Suggested.lean` is `main`'s.
- Library declarations opened at the pin: 13, each in the file the README now names: `Real.abs_sub_convergent_le`, `Real.one_div_lt_abs_sub_convergent`, `TauCeti.irrationalityExponent_eq_one_add_limsup` (ContinuedFractions/Basic), `IsAlgebraic.inv_le_norm_ratCast_sub` (Liouville/Basic), `TauCeti.exists_roth_auxiliary_polynomial` (Roth/Auxiliary/Basic), `MvPolynomial.blockHomogenize` (Block/Homogenize), the three Gelfond declarations (GelfondSchneider/Gelfond/Auxiliary), the two Baker Δ declarations (Baker/Delta), the Thue reduction (UnitEquation/Thue/Basic), `PowerSeries.IsDFinite` (DFinite/Basic).
- All 104 distinct `TauCeti/…` and `Mathlib/…` file paths the README names exist at the pins, and all 41 imports of `Suggested.lean` resolve.
- Seeded sample: §1.5 and §4.3 fall in changed passages and are in the table; the other targets are untouched and no source locator changed, so none was re-read.
- Cross-roadmap citations resolved: none changed; PCurvature on `main` names §§5.1–5.3 of this roadmap in its Scope and ownership (line 721), as the description now says; ModularFormsPartII at this head still cites §5.8.
- The record: against the merge base no layer or item is removed, retitled or renumbered; one heading (§5.8) added. Overlap facts: no cited id dropped by an open pull request, none defined only by an open revision, none dropped here; the eight pull requests with another §5.8 are named in the description with an order rule; #3027 is C01.
- Dependency check: `depcheck: 34 roadmaps, 157 edges, 0 problem(s)`. Automatic checks: all pass; the files changed outside this folder all lie in roadmap folders the pull request owns. The three Lean names the citation resolver did not find: two are this roadmap's own declarations in `Suggested.lean`, the third is in untouched text.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 46 `sorry` warnings and nothing else.

Overlap check: read SubspaceTheorem, HeightsAndUnits and LinearFormsInLogarithms; nothing shared with the changed passages or with §5.8.

Source independence: changed passages only; the diff changes file paths and imports and no prose, so 0 passages were compared; largest share of the README's locators E19, 164 of about 440, as in the previous review; contents not compared, since no layer is added, removed or reordered.

Research link: §5.8 is the step from Galochkin's condition to quasi-unipotent monodromy that Calegari, Dimitrov and Tang (2025) use for their Theorem 7.3.3, through Katz (1970); ModularFormsPartII §7.9 consumes it. The summary's headlines are Roth, Schmidt's Subspace theorem, Evertse–Schlickewei–Schmidt (2002), Baker and Siegel–Shidlovskii. Rests on the README and on CDT's proof.

## Not verifiable

- Dwork–Gerotto–Sullivan 1994, Theorem VII.2.1 and pp. 226–227: paywalled, recorded as uncertified; the numbering is known only as CDT quotes it, which is what the README says.
- CDT's journal page 691: the copy read is the arXiv version; the journal pagination was not checked.

Automatic checks set aside as false positives: a rerun of the checks reports the files changed in the other roadmap folders of this pull request as changes outside the folder; they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- none
