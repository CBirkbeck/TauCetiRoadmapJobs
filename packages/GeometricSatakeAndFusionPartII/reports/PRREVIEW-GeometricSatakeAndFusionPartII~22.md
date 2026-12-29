# Review of GeometricSatakeAndFusionPartII (pull request #9927 at 1b3bfd8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `0497947`. Accepted: the corrected M_Dr of §6.5 (quotients whose n graded pieces each have rank 1) is the Rapoport–Zink model for the Drinfeld function (RZ17 Definition 3.3, Proposition 3.6, Remarks 3.9(ii) and §5); the new flat-model sentence and the new n=3 Check were recomputed and hold; the total-rank functor it replaces is not flat for n ≥ 3 and equals the new one for n = 2, so §6.6 is unaffected; the `strengthened` record of §6.5 is right. No findings; two small corrections (one on untouched text) and one format note on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The SW locator of §6.5 leads to a description of the Drinfeld model that is the one this change corrects

The statement of §6.5 (line 864) still cites "SW, §21.7, Theorem 21.7.1, Remark 21.7.2 and proof, pp. 203–204" for the comparison. On p. 204 Scholze–Weinstein describe the R-points of the Drinfeld local model as all O_D⊗_(O_F)R-linear quotients with M finite projective of rank n, with no condition on the graded pieces (SW line 7813–7815). That is the definition the change removes and the new Check shows is not flat for n = 3. A reader who opens SW at the cited page finds the old definition and the README does not say which one is meant.

One clause after the locator would settle it, for example: "SW's description of the points on p. 204 omits the rank condition; the model is RZ17's M_r for the Drinfeld function, RZ17 §5."

## C02 — Untouched text: `TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md`, the *Needs:* lines of the layers and `## Exact supplier contracts`: twenty-seven supplier gaps inherited from `main` remain

Examples: "What SchemeAndStackFoundations must provide (gap:finite-weak-normalization)" and "(gap:s2ification-connectedness)" at lines 1175 and 1177, and "What ReductiveGroupsPartII must provide (gap:classical-hodge-cover-classification)" at line 1187. The change adds none and §6.5 carries none; the label `gap:name` at line 37 is the Conventions sentence explaining the labels, not a gap. For a separate pull request: state each in its supplier as a new section at the end of the named layer and cite it, or state it in this roadmap if it is special to it.

## N01 — Untouched text: `TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md`, 48 lines including §6.5: locators such as "RZ17 line 1014" and "SW line 7813" name lines of a text extraction no reader holds

The theorem number and printed page beside each already identify the place. In §6.5 they stand in the two paragraphs this change rewrites (carried over unchanged from `main`) and could be dropped there; elsewhere they are for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.5 statement: Mᶜᵃⁿ ≅ M_Dr⊗O_E with M_Dr = quotients of graded ranks (1,…,1) | n=2, n=3; π invertible; π=0 | n=2: total rank 2 ⇒ (1,1), old = new. n=3: old admits (0,1,2), new excludes it. π invertible: Π bijective ⇒ equal ranks ⇒ 1 each | true; old functor wrong for n ≥ 3 | none |
| §6.5 new flat-model sentence: Drinfeld function gives M_Dr, E=F, Ẽ=F̃ | r_φ₀=1, other r_φ=0 | A_ψ=∅, Q_A=1: L_ψ=0 off ψ₀; Q₀(ι(π))=0: ι(π)=φ₀(π); r_ψ₀=1: ranks 1 over ψ₀; Ẽ=F·F̃^t=F̃ | agrees with RZ17 Prop. 3.6, Rem. 3.9(ii) | none |
| (R_r) formula rank = n·|A_ψ|+ε_ψ against RZ17 (3.11) | r_φ ∈ {0,n} off φ₀, r_φ₀=1 | RZ17: rank L_ψ̃ = Σ_(φ|ψ) r_φ = n·|A_ψ| + ε_ψ | agrees | none |
| New Check, n=3: dimensions | basis e_iΠ^j, Πe_i=e_(i+1)Π, Π³=0 | dim A=9; e_iA: 3; Π(e_iA)=span(e_(i+1)Π, e_(i+1)Π²): 2; Π² image: 1 | true | none |
| New Check, n=3: the ideal N | Ae₀A = span{e_jΠ^(j+m), j+m≤2} | pieces 3, 2, 1; dim N=6; A/N rank 3, graded (0,1,2). Left ideal Ae₀ alone: dim 3, quotient rank 6 | true; "two-sided" is needed | none |
| New Check, n=3: non-flatness | base change to O_F̃ | (0,1,2) locus open and closed, nonempty, generic fibre empty ⇒ π-power torsion in the structure sheaf | true | none |
| New Check, n=2 clause | ranks (0,2), π=0 | e₀A ⊂ N ⇒ Πe₀A (dim 1) ⊂ N∩e₁A ⇒ rank of e₁-piece ≤ 1 < 2 | true | none |
| §6.6 (affected: uses M_(Dr,F₀,n=2)) | n=2 | one functor under both definitions | unaffected | none |
| §6.5 Check "M_Dr is the Iwahori GL₂ model of §2.5" (affected) | n=2, E=F | same functor as on `main`; chart xy=π_F | unaffected | none |
| SW p. 204 against the new M_Dr | n=3 | SW: all rank-n quotients; README: graded ranks 1; differ at the (0,1,2) point | README right, SW imprecise | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | GeometricSatakeAndFusion GS0, §0.32 | yes, on main ("0.32 Integral parahoric ind-properness") | yes | line unchanged by this pull request |
| 6.5 | DiamondsAndVStacksPartII §D10.12 | yes, on main ("Proper flat normal schemes over O_E are determined by their v-sheaves") | yes | unchanged |
| 6.5 | SchemeAndStackFoundations §0.8 | yes, on main (flatness over Dedekind bases) | yes | unchanged |
| 6.5 | SchemeAndStackFoundations §§4.7–4.10 | yes, on main (formal completion, formal functions, Grothendieck existence) | yes | unchanged |

- Source locators checked against the text: 9. RZ17 Definition 3.3 and Remark 3.4, p. 8 (RZ17 line 420, 430); Proposition 3.6, p. 9 (line 489); Definition 3.8, p. 10 (line 572); Remarks 3.9(ii), p. 11 (line 581); §5 and Lemma 5.1, pp. 18–19 (lines 1003, 1014); SW §21.7 p. 203, description of the Drinfeld model and Theorem 21.7.1, Remark 21.7.2, p. 204 (SW lines 7786–7838). All as cited.
- Previous review of this head: no findings; its C01, C02 and N01 are not repaired (the head is the same) and are C01, C02 and N01 here. None blocks.
- Automatic checks, run again: dependency check "168 roadmaps, 1156 edges, 0 problem(s)"; section check "0 finding(s) against 04979471e136"; `Suggested.lean` elaborates with the one `sorry` warning (line 87); it is unchanged from `main` (one declaration, no restatement).
- Fingerprint record: §6.5 `strengthened`, read so by the check. Correct: the object of the comparison changed, so a completion against the old text would not carry over.
- Record against `main`: no layer, heading, id or item removed or renumbered; only the first paragraph, the flat-model paragraph and the Checks of §6.5 change. Outside the folder the pull request changes only its own fingerprint record.
- Pull request text against the head: title and description agree with the diff (statement, one flat-model sentence, one Check; *Needs* and locators unchanged; record `strengthened`).
- Other open pull requests changing this folder (ShimuraVarietiesPartII supplier change, NearbyCyclesAndCentralSheaves) are reported to merge cleanly with this head; no id cited or dropped is affected.
- Filed text: none found.

Downstream use: not repeated (a review of a change that adds no target); §6.5 is not a headline and its only in-roadmap consumer, §6.6, uses n=2.

Overlap check: read ShimuraVarietiesPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, DiamondsAndVStacksPartII, NearbyCyclesAndCentralSheaves and GeometricSatakeAndFusion, and searched main for the Drinfeld local model; HilbertModularVarietiesAndShimuraCurves and EndoscopicTransferAndUnitaryTraceComparison state the Drinfeld formal moduli problem, another object; nothing shared: this roadmap owns the RZ17 local model of §6.5.

Source independence: 3 passages compared with 2 sources (changed passages only: the new definition of M_Dr against SW p. 204 and RZ17 Definition 3.3; the new flat-model sentence against RZ17 Proposition 3.6 and Remarks 3.9(ii); the new Check against RZ17 Lemma 3.7), none shared beyond the forced formula "O_D⊗_(O_F)R-linear quotients"; largest share KPZ, about 45 of about 296 locators (rough count); arrangement not compared, the diff adds, removes and reorders no layer.

Research link: §6.5 is Scholze–Weinstein's Theorem 21.7.1 (2020), which proves the conjecture of Rapoport–Zink (RZ17 Remark 5.7) comparing their Eisenstein local model with Drinfeld's; the roadmap's headlines are the local-model normality and tube theorems of AGLR (2022) and Gleason–Lourenço (2024). Rests on the README's sources, with SW §21.7 and RZ17 §§3 and 5 opened here.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines rest on Pappas–Zhu (Invent. Math. 2013), Kisin–Pappas (Publ. IHÉS 2018), AGLR and GL (arXiv texts opened here); the two journal venues are as generally known and were not re-verified at publishers' pages in this review.

## Filed text

Filed text: none found.

## Not verifiable

- The fifteen seeded targets (§§0.3, 0.5, 1.1, 1.5, 3.1, 3.3, 4.6, 4.7, 4.8, 4.9, 5.4, 6.2, 7.9, 8.4, 8.5) were not re-read: none lies in text the change alters or affects.
- RZ96 §3.76, which SW p. 204 refers to for the Drinfeld model, was not opened; the README does not cite it.
- Regularity of M_Dr for n ≥ 3 and the special-fibre description of RZ17 Corollaries 5.2–5.6 were read at their statements only, not re-derived; the change does not alter them.

## Source issues

- **Error** in SW at §21.7, p. 204: the source says the R-points of the Drinfeld local model are all O_D⊗_(O_F)R-linear quotients of O_D⊗_(O_F)R finite projective of rank n; it should require each graded piece for the unramified degree-n subring to have rank 1 (RZ17 Definition 3.3, Proposition 3.6); affects a stated result.

## For the human reviewers

- none
