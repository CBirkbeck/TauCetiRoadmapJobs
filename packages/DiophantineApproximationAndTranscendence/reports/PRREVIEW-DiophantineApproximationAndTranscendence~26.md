# Review of DiophantineApproximationAndTranscendence (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `340fcd3`: the folder is byte for byte what the previous review accepted, and this round read the pull request's title and description against the head. Every sentence of the description that concerns this roadmap (the new §5.8, its sources and locators, its two new suppliers, the mutual citation with PCurvature, the conflicts with nine other open pull requests) agrees with the head and with those pull requests' heads. No finding and no small correction: accepted, with one format note carried over. Nothing is left for a human to decide.

## N01 — The code spans of two paragraphs of §5.8 still stop halfway

In the Bombieri–André paragraph and the one after it (lines 3842 and 3844) the first formulas are in code spans and later ones are not, for instance `([K_v:ℚ_p]/[K:ℚ])·log(1/R_v)`, `|G_(pk)|_v=1` and `log p/(p−1)`. One style throughout would read better.

## Previous findings

The previous report (of `340fcd3`) had no finding and no small correction; its format note, at this head:

- N01 (code spans of §5.8) — not repaired: lines 3842 and 3844 are unchanged; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §5.8 (the unit the description describes): Galochkin's condition gives regular singularities, rational exponents, quasi-unipotent monodromy | T=2z, M=1 (y=z^(1/2)); P_m=2^m·binom(1/2,m) for m=1..4 | P_m = 1, −1/2, 1/2, −5/8; equals (−1)^(m−1)C_(m−1)/2^(m−1) with C=1,1,2,5; q_s=2^(s−1) clears them; exponents 1/2, −1/2; monodromy −1 | holds; the Check's values are right |
| §5.8, Katz's hypothesis counted over rational primes | K=ℚ(√2), y′=(c/z)y, c≡√2 mod 𝔭, p odd | (d/dz)^(p−1)(c/z)=c(p−1)!z^(−p)=−c·z^(−p), so p-curvature ±(c−c^p)z^(−p): 0 when c∈𝔽_p; 2c·z^(−p)≠0 when c^p=−c (inert) | negative control holds: fails on density 1/2 of rational primes, exponent √2 irrational |

The diff changes no statement; the rows for the other statements stand as in the previous review, of `340fcd3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.8 | PCurvature §§1.1, 1.3–1.5 | yes, on `main` (Layer 1: definition, functoriality, matrices and rank one, nilpotence) | yes | unchanged since `340fcd3` |
| §5.8 | ComplexComparisonPartII §C5.6 | yes, at this head ("Regular singular connections and Deligne's Riemann–Hilbert theory") | yes | the text of §C5.6 is unchanged since `340fcd3`; only overview lines naming it moved |

- The folder: `git diff 340fcd3 e402987` on it is empty; against the merge base it is the README alone, 28 insertions and 4 deletions (§5.8, one Dependencies sentence, one Scope clause, two supplier-contract sentences, three References entries). No layer or item removed, retitled or renumbered; no Lean declaration removed, added or restated.
- The description against the head, sentence by sentence for this folder: (a) "a new unit at the end of its layer … no existing statement changed": §5.8 stands after §5.7 and before Layer 5's Examples; the four replaced lines grow only by appended clauses. (b) the sources note: §5.8 cites CDT, proof of Theorem 7.3.3, pp. 690–691; Katz (9.1) p. 209, Theorems 11.9 (pp. 214–215), 11.10 (p. 218), 13.0 (pp. 225–228); DGS94 Theorem VII.2.1, (2.1) p. 226, (2.3) p. 227; References gain the three entries. (c) new dependencies on PCurvature §§1.1, 1.3–1.5 and ComplexComparisonPartII §C5.6: as in the *Needs:* line; PCurvature's Scope and ownership does name §§5.1–5.3 of this roadmap, so the stated mutual citation is real and declared. (d) ModularFormsPartII cites §5.8 in §7.9, the Layer 7 Dependencies, Scope and ownership and the supplier contract: found at lines 708–710, 777, 992 and 1087–1089 of its README. (e) the table of new sections lists this roadmap with §5.8; 27 supplier rows, as the prose says.
- The conflicts the description names, checked at the open heads: #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 each add "§5.8 Chudnovsky's theorem" and "§5.9 André's theorem and the Galochkin–Chudnovsky theorem" to this README; #3027 adds §§1.3a, 2.5a, 2.5b, 2.5c and no Layer 5 unit. The renumbering rule (this unit becomes §5.10 if second) is stated.
- Library declarations opened at the pin: `NumberField.Set.hasDirichletDensity_zero_of_summable` (`TauCeti/NumberTheory/ArithmeticDirichletSeries/DirichletDensity/Negligible.lean`) and `NumberField.Chebotarev.hasDirichletDensity_splitCompletely` (`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean`), both present.
- Seeded sample: no sampled target lies in a changed passage (there is none) and no source locator changed, so none was re-read.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all pass on the folder.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 46 `sorry` warnings, the output of its `#check` lines and nothing else.
- The pull request changes nothing outside `TauCetiRoadmap/`.

Overlap check: read SubspaceTheorem, HeightsAndUnits and LinearFormsInLogarithms; nothing shared with §5.8, and the folder is unchanged since the previous review.

Source independence: changed passages only; the folder did not change, so 0 passages were compared; largest share of the README's locators E19, 164 of about 440, as in the previous review; contents not compared, since no layer is added, removed or reordered.

Research link: §5.8 is the step from Galochkin's condition to quasi-unipotent monodromy that Calegari, Dimitrov and Tang (2025) use for their Theorem 7.3.3, through Katz (1970); ModularFormsPartII §7.9 consumes it. The summary's headlines are Roth, Schmidt's Subspace theorem, Evertse–Schlickewei–Schmidt (2002), Baker and Siegel–Shidlovskii. Rests on the README and on CDT's proof.

## Not verifiable

- Dwork–Gerotto–Sullivan 1994, Theorem VII.2.1 and pp. 226–227: paywalled, recorded as uncertified; the numbering is known only as CDT quotes it, which is what the README and the description say.
- CDT's journal pages 690–691: the copy read is the arXiv version; the journal pagination was not checked.
- The description's sentences about the other roadmap folders of the pull request: each folder has its own review; only what concerns this roadmap was checked here.

Automatic checks set aside as false positives: a rerun of the checks reports the files changed in the other roadmap folders of this pull request as changes outside the folder; they are the pull request's own folders, each with its own review.

## Source issues

- none

## For the human reviewers

- none
