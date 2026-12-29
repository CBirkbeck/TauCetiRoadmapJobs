# Review of TweedieDistributions (pull request #9954 at 369b26b)
**Verdict:** accepted

**Summary.** Accepted: the inverse-tilt duplication is repaired, and the added citations supply the moment and absolute-continuity statements with the required hypotheses. There are no findings or small corrections and one nonblocking format note. The checks and elaboration pass; the previous source-access and licence questions remain for human reviewers.

## N01 — The revised Jørgensen locators use PDF positions rather than source numbering

In `TauCetiRoadmap/TweedieDistributions/README.md`, lines 168, 213, 236 and 284 cite “PDF p. 91”; the reference at lines 384–386 explicitly distinguishes these positions from printed numbering. For the unnumbered contribution, use its title and the relevant paragraph or display as the locator, rather than file-page counts. This concerns citation form only; the PDF itself remains unread.

## Previous findings

- R01 — repaired: §0.1, lines 54–55, applies `MeasureTheory.tilted_neg_same`; line 71 and the Mathlib contract name it, and lines 333–335 no longer claim the inverse identity as owned here.
- C01 — repaired: §0.1, lines 56–57 and 71, attributes polynomial moments to `ProbabilityTheory.memLp_tilted_mul`, with the interior-domain hypothesis.
- N01 — repaired: the Nisa reference now gives 2017 and the unpublished seminar-paper status, matching the [University of Lampung catalogue](https://repository.lppm.unila.ac.id/8093/).
- N02 — unchanged: the earlier optional suggestion of two additional named-law acceptance tests was not a defect and is not repeated.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 inverse tilt | Bernoulli(1/2), a = log 3; a = 0 | Tilt masses (1/4,3/4); inverse masses (1/2,1/2). At a=0 both tilts preserve P. | agrees with the pinned theorem | R01 repaired |
| §0.1 polynomial moments | Same tilted Bernoulli; integer n≥1 | E[abs(X)^n]=3/4<∞; Lⁿ norm=(3/4)^(1/n). Exponential moments exist for every real parameter. | interior hypothesis supplies every finite order | C01 repaired |
| §0.1 third and fourth cumulants | Same tilted Bernoulli | v=3/16; E[Y³]=K‴=−3/32; E[Y⁴]=21/256; E[Y⁴]−3v²=K⁽⁴⁾=−3/128. | consistent | none |
| §2.1 named powers, revised locator | μ=φ=2; p=0,1,2 | Gaussian variance 2; 2·Poisson(1) variance 4; Gamma(1/2,1/4) variance 8; φμ^p=2,4,8 respectively. | consistent; Jørgensen locator unverified | none |
| §3.1 stable carrier, revised locator | p=3, φ=1 | α=1/2,C=−√2,s=b=1; S₁ location=1−1=0; K(−1/2)=−1, matching −√(2abs(−1/2)). | Nolan shift and supplier agree | none |
| §3.2 equivalence and endpoint | p=3, μ=φ=1 | a=−1/2; M_Q(a)=e⁻¹; density multiplier=e^(1−x/2)>0; K_tilt(1/2)=1=−K_Q(a). | both absolute-continuity directions apply | library citation correct |
| §3.2 negative-power branch | p=−1, μ=φ=1 | α=3/2,C=2√2/3,a=1/2; K_Q(a)=1/3; multiplier=e^(x/2−1/3)>0; endpoint CGF=−1/3. | both directions apply | none |
| §4.2 scaling, weights and roots, revised locator | p=2, μ=3; φ₁=1,φ₂=4; c=n=2 | W=5/4; weighted variance=36/5=(4/5)·3²; scaled variance=36=1·6²; root variances sum=2·(2·(3/2)²)=9. | consistent | none |

Rows for untouched statements stand as in the previous review, of fa68c02.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | StandardDistributions §7.8 | yes | yes | Main, line 3779: tilt transform, domain, composition, mean and variance; moments now cite Mathlib. |
| 2.1 | StandardDistributions §§1.4, 1.6, 1.10 and 7.1 | yes | yes | Poisson, Gamma, Gaussian and affine transport; parameters agree. |
| 3.1 | StandardDistributions §§15.1, 15.2, 15.4 and 15.6 | yes | yes | S₀ parameters, existence, support and one-sided transforms. |
| 3.2 | StandardDistributions §§7.8 and 15.4 | yes | yes | Tilt transform and stable density; equivalence now cites Mathlib. |
| 4.2 | StandardDistributions §§7.1 and 7.5 | yes | yes | Affine transforms and convolution powers. |
| Scope and ownership | MathematicalStatisticsFoundations §3.3 | yes | yes | Main, line 475: general first and second log-partition derivatives. |

- Source locators: five in changed sections checked against Dunn–Smyth §§1–2 and Nolan §1.3, printed p. 9, and Lemma 1.10; four Jørgensen citations remain unverifiable. Nisa bibliographic metadata checked against its institutional catalogue.
- Pinned library declarations: eleven opened, including seven in `Mathlib/MeasureTheory/Measure/Tilted.lean` (lines 252–284) and `Mathlib/Probability/Moments/Tilted.lean` (lines 131–158), and four in `TauCeti/Probability/Moments/Tilted/Basic.lean` (lines 45–61) and `TauCeti/Probability/Moments/Determinacy.lean` (line 168).
- Cross-roadmap citations: twelve distinct supplier sections reread on main; the changed clauses are resolved in the table. No supplier was added or dropped.
- Automatic checks: all passed at this head, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independent reruns: `depcheck: 164 roadmaps, 1132 edges, 0 problem(s)`; `sections: 0 finding(s) against 5299a2953d96 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` succeeds on `Suggested.lean`, with four `sorry` warnings only. A separate copy with `#check @name` for all eight declarations and three direct library-application probes also succeeds; no binder or generality mismatch. Unchanged headline and one-tactic checks stand from fa68c02.
- Pull-request text matches this head: a new roadmap, with unchanged headline targets and suppliers; no changes outside the folder and no fingerprint transitions. The probability classification warrants `core = true`, which is present.
- Filed text: none found.

Overlap check: reread the scopes of CharacterizationsOfTheNormalLaw, ShotNoiseAndCampbellTheorem, IdentifiabilityOfFiniteMixtures and StandardDistributions, and MathematicalStatisticsFoundations §3.3; generic laws and transforms belong to StandardDistributions, general log-partition derivatives to MathematicalStatisticsFoundations, and inverse tilts, moment bounds and mutual absolute continuity to Mathlib. No new ownership conflict; the repairs cite those owners.

Source independence: changed passages only; four passages compared with two sources (Dunn–Smyth and pinned Mathlib), with no copied prose found. Largest share remains Dunn–Smyth 2005, 9 of 17 locators. No layer was added, removed or reordered, so the previous independent-arrangement comparison stands. Jørgensen 1999 and the Nisa paper remain unread.

Research link: The Tweedie exponential dispersion models of Jørgensen (1987), with the compound Poisson and stable representations used by Dunn and Smyth (2005) for response laws of generalized linear models and aggregate loss models; rests on the Dunn–Smyth preprint §§1–3, read.

Scope: mainstream mathematics — Dunn–Smyth, Statistics and Computing 15 (2005) 267–280 (venue read on the authors' preprint), which states the classification and attributes it to Jørgensen, J. R. Stat. Soc. B 49 (1987) 127–145 (Crossref record, previous round); Nolan, Springer 2020. Field: probability. The author's own repository is background only; no statement rests on it.

## Not verifiable

- Jørgensen (1999), the four revised locators in §§2.1, 3.1, 3.2 and 4.2 and the pagination description: the sources service rejected the linked MaPhySto host as unclassified; no alternative host was sought.
- Nisa et al., Table 1: the sources service rejected the linked institutional PDF host as unclassified; its public catalogue metadata, but not its mathematical text, was read.

## Source issues

- none

## For the human reviewers

- Licence: the linked Jørgensen (1999) and Nisa PDFs remain on hosts unclassified by the permitted sources service (`TauCetiRoadmap/TweedieDistributions/README.md`, lines 382–389). Their text was not read; Nisa's institutional catalogue metadata was verified.
- Licence: the previous review found no licence in `bjoernkjoshanssen/actlib`, cited as background. Its `Actlib/Tweedie/ExponentialDispersion.lean`, `Tweedie.lean` and `TweedieGeneral.lean` shared no declaration name with `Suggested.lean`; the citation and Lean file are unchanged.
