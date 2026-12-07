# Review of BeilinsonFlach (pull request #4458 at 9121346)

**Verdict:** accepted

**Summary.** Accepted: the previous review had no finding, its two small corrections and two format notes are all repaired, and the 18 changed lines introduce no finding. The p-stabilized Eisenstein input of §§2.1–2.2, its `U_p` eigenvalue, the depletion scalar and the regularity at the exceptional point agree with KLZ15 at the locators now cited. One small correction (the docstring of `Suggested.lean` still names the earlier "ordinary-Eisenstein" input) and one format note remain, neither blocking. The small-prime extensions and the merge-order position of AutomorphicCongruences remain for the human reviewers.

## C01 — The docstring of `Suggested.lean` still describes the improved value by the ordinary Eisenstein series

The first bullet of the module docstring of `TauCetiRoadmap/BeilinsonFlach/Suggested.lean` says the regulator formula needs "the independently constructed improved ordinary-Eisenstein Rankin value and its depletion comparison". §2.1 now builds `L_p^imp(f,g,1+j)` from the p-stabilized series `F^(p)_(k−k′,k′−j+1,b)` for every geometric `j` and says not to assert ordinarity away from `j=k`: at `(k,k′,j)=(2,1,1)` the `U_p` eigenvalue is `p^(k−j)=p`, not a unit. A reader of the Lean file alone is told of an object the README no longer defines. Writing "improved (p-stabilized Eisenstein) Rankin value" in the docstring makes the two agree.

## N01 — The formula for `F^(p)_(0,1,b)` is inside the proof of KLZ15 Theorem 4.5.7

§2.2 cites `F^(p)_(0,1,b)=−(1−φ)log g_(0,b/N)` as "KLZ15, after Theorem 4.5.7". The identity is the last display of the proof of that theorem (the case `k=0`); "KLZ15, proof of Theorem 4.5.7" would send the reader to it directly.

## Previous findings

The previous report had no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: "replacing `F^[p]_(k−k′,k′−j+1,b)` by the p-stabilized series `F^(p)_(k−k′,k′−j+1,b)` of KLZ15 Definition 4.5.2 … p-ordinary exactly on the slice `j=k≤k′` … Use this p-stabilized input for every geometric j".
- C02 — repaired: "Corollary 6.5.7 already supplies the pre-depletion identity; the target here includes its exact normalization in the KLZ17 conventions"; the `*Sources:*` line of §2.2 names Corollary 6.5.7 and Lemma 6.5.8; the obstruction and pole sentences are gone.
- N01 — repaired: §3.1 "These dyadic statements are proof targets with the stated hypotheses"; §3.2 "Prove the dyadic statement on the stated lattice, with the stated hypotheses and full action"; §2.2 no longer mentions a revision.
- N02 — repaired: "ModularCurves §7.1 (p-divisible group and Tate module) and ModularCurvesPartII §7.1 (Hodge line)"; both sections exist on main under those subjects.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 2.1 weight and `U_p` eigenvalue of `F^(p)_(k−k′,k′−j+1,b)` | (0,0,0); (1,1,1); (2,1,1); (1,2,1) | weight `k−k′`: 0, 0, 1, −1; eigenvalue `p^(k−j)`: 1, 1, p, 1; KLZ15 text before Lemma 6.5.8 gives `p^(k−j)` | ordinary iff `j=k`, which forces `k≤k′`, weight ≤0 | none |
| 2.1 depletion scalar | Lemma 6.5.8 with λ=a_p(g), μ=ε_g(p)p^(k′+1), ν=p^(k−j), V↦1/α_f up to character | `1−λν/α_f+μν²/α_f²` factors as `(1−β_fα_g/p^(1+j))(1−β_fβ_g/p^(1+j))` using `α_fβ_f=ε_f(p)p^(k+1)` | as stated | none |
| 2.1 remaining two factors nonvanishing | (0,0,0); (2,1,1); general `j≤min(k,k′)` | modulus of `p^j/(α_fα_g)`: `p^(−1)`, `p^(−3/2)`, `p^(j−(k+k′+2)/2)` with exponent ≤ −1 | never 1, so nonzero | none |
| 2.1 product of the four factors | KLZ17 Theorem 2.7.4 at `s=1+j`, χ trivial | `(1−p^j/α_fα_g)(1−p^j/α_fβ_g)(1−β_fα_g/p^(1+j))(1−β_fβ_g/p^(1+j))` equals `E(f,g,1+j)` | `L_p=E·L_p^imp` consistent | none |
| 2.2 direct identity against Corollary 6.5.7 | E≠0; E=0 | Cor. 6.5.7: `(−1)^(k′−j+1)N^(k+k′−2j)k′!binom(k,j)G(ε_g⁻¹)(1−β_f/pα_f)` over the two nonvanishing factors, no condition on E; E≠0 recovers Thm 6.5.9 | agrees up to the Gauss-sum and level normalization the text makes a target | none |
| 2.2 exceptional point `j=k=k′` | any k | indices `(k−k′,k′−j+1)=(0,1)`; KLZ15 proof of Thm 4.5.7: `α_rig=−F^(p)_(0,1,b)=(1−φ)log g_(0,b/N)`, so `F^(p)_(0,1,b)=−(1−φ)log g_(0,b/N)`, rigid-analytic on the ordinary locus | regular; sign as in README | N01 |
| 2.2 pole of LZ25 Proposition 3.5 | κ=0 | simple pole of the Asai family's Eisenstein series, residue from the p-adic zeta function `1−1/p`; a family in κ, not the fixed-level series | correctly not attributed | none |
| 2.2 signs in the Check | (0,0,0); (2,1,1) | `(−1)^1·0!·1=−1`; `(−1)^1·1!·binom(2,1)=−2` | as stated | none |
| 0.1 `*Needs:*` citations | main | ModularCurves §7.1 "The p-divisible group, the connected–étale sequence, and Frobenius" (Tate modules in PD-1); ModularCurvesPartII §7.1 "The Hodge line and the automorphy factor" | resolve | none |
| 3.1–3.2 dyadic targets | KLZ17 Thms 6.2.4, 6.3.4 | 6.3.4 stated for `p≥3`; README states the `p=2` versions as its own targets, not as citations | definite targets | none |

The rows for untouched statements stand as in the previous review, of `2f85327`.

- Source locators checked against the text: KLZ15 Definition 4.5.2, Theorem 4.5.7 and its proof, Corollary 6.5.7, Lemma 6.5.8, (6.5.1), Theorem 6.5.9 (KLZ15 lines 764, 817, 835, 1518, 1541, 1545, 1556, 1565); KLZ17 Theorem 2.7.4 (KLZ17 lines 683–710); LZ25 Propositions 3.3, 3.5, 3.13 (LZ25 lines 189, 212, 358); none wrong.
- Library declarations opened at the pin: none changed (no Lean statement in the diff).
- Cross-roadmap citations resolved for the changed passages: 2 (ModularCurves §7.1, ModularCurvesPartII §7.1), both on main; the BeilinsonFlach sections that AutomorphicCongruences cites at this head (§§1.1–1.2, 2.2, 3.1–3.3, 4.1–4.2, 5.1, 7.1–7.2) all exist.
- Dependency check: `depcheck: 50 roadmaps, 242 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration of `TauCetiRoadmap/BeilinsonFlach/Suggested.lean`: no error, no warning; one import and a docstring, so no declaration for the one-tactic probe or the signature comparison; no `set_option`, no sorried data.
- Automatic checks: one form check flagged the anchor before the LZ25 reference entry (set aside below); the others passed.
- Changes outside the folder against the base: only AutomorphicCongruences, EulerSystemsAndKolyvaginSystems and PadicFamilies, the pull request's own. Title and description agree with this head: the description states the p-stabilized input, ordinary on `j=k≤k′`, the use of Corollary 6.5.7 and Lemma 6.5.8, the regular exceptional series and the definite dyadic targets.
- No second copy: main has no BeilinsonFlach folder; no layer added, removed or renumbered by the change.

Overlap check: read KatoEulerSystems, ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, AutomorphicCongruences as in the previous reviews; the changed passages add no object; the improved Rankin value has no other owner, and the ordinary Λ-adic Eisenstein family stays with PadicFamilies §0.12 (cited).

Source independence: changed passages only; 7 passages compared with 3 sources (KLZ15, KLZ17, LZ25), none shared beyond formulas; largest share KLZ17 as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: The headline targets are Theorems A and B and the Selmer bounds of Kings–Loeffler–Zerbes (2017), the regulator formula of Kings–Loeffler–Zerbes (2015) and the Coleman-family results of Loeffler–Zerbes (2016), building on Lei–Loeffler–Zerbes (2014); AutomorphicCongruences §§2.15–2.16, 2.20 consume them. Rests on the README and the sources read.

## Not verifiable

- MR04 (Mazur–Rubin, *Kolyvagin systems*): no legal copy was read; (H.4a) was read only as EulerSystemsAndKolyvaginSystems §1.12 states it.
- LZ25 in the journal numbering: read as arXiv:2501.11472v2, the version the README cites.
- The dyadic statements of §§3.1–3.2 and the normalisation of `L_p^imp` against KLZ17 Theorem 2.7.4 have no source to check against; only their consistency with the cited statements was checked.

Automatic checks set aside as false positives: the HTML anchor placed before the LZ25 reference entry is the target of the README's in-page links to that entry, not leftover process text.

## Source issues

- none

## For the human reviewers

- Scope: the family and reciprocity targets at `p=2` and `p=3` (§§3.1–3.2, 4.1–4.2, 5.1) and the Selmer theorems at `p=3` (§§6.1–6.4) are stated beyond KLZ15/KLZ17, which assume `p≥5` from §7.2 on; §§3.1–3.2 now state the dyadic versions as definite targets; no refereed source states them.
- Merge order: AutomorphicCongruences stands before BeilinsonFlach in the candidate order, while at this head its §§2.15–2.16 and 2.20 consume BeilinsonFlach; that edge belongs to the review of AutomorphicCongruences.
- Not tested: MR04 was not read (no legal copy found); nothing in this folder states a result on its authority alone.
