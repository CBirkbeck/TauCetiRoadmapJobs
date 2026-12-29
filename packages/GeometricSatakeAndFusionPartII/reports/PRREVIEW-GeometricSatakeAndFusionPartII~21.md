# Review of GeometricSatakeAndFusionPartII (pull request #9927 at 1b3bfd8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `0497947`. Accepted: the corrected M_Dr of §6.5 is the Rapoport–Zink model with the rank condition (RZ17 Definition 3.3, Proposition 3.6 and §5); the new flat-model sentence and the new n=3 Check were recomputed and are right; the old total-rank functor is not flat for n ≥ 3 and agrees with the new one for n = 2, so §6.6 is unaffected; and the `strengthened` record of §6.5 is correct. There are no findings, two small corrections (one on untouched text) and one format note on untouched text, none blocking; nothing is left for the human reviewers.

## C01 — The SW locator of §6.5 points to a page whose description of the Drinfeld model is the one the change corrects

The statement of §6.5 (line 864) cites "SW, §21.7, Theorem 21.7.1, Remark 21.7.2 and proof, pp. 203–204". On p. 204, Scholze–Weinstein describe the R-points of the Drinfeld local model as all O_D⊗_(O_F)R-linear quotients with M finite projective of rank n. They do not state the rank condition. That is the definition the change removes, and the new Check shows it is not flat for n = 3. An implementer who opens SW at the cited page finds the old definition, and the README does not say which of the two to use.

One clause after the locator would settle this, for example: "SW's description of the points on p. 204 omits the rank condition; the model is RZ17's M_r for the Drinfeld function, as in §5 there."

## C02 — Untouched text: `TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md`, the *Needs:* lines of Layers 0–8 and `## Exact supplier contracts` (lines 1149–1285): twenty-seven gap labels inherited from `main` remain

Examples are `gap:general-tube-cohomology` and `gap:schubert-geometric-unibranchness` in §§7.1 and 7.4 (lines 912, 950), and the paragraphs "What SchemeAndStackFoundations must provide (gap:finite-weak-normalization)" and "(gap:s2ification-connectedness)" (lines 1175, 1177). This change neither adds nor touches any of them, and §6.5 carries none. The label `gap:name` on line 37 is the Conventions sentence that explains the labels; it is not a gap. For a separate pull request: state each one in its supplier as a new section at the end of the named layer and cite it, or state it in this roadmap if it is special to it.

## N01 — Untouched text: `TauCetiRoadmap/GeometricSatakeAndFusionPartII/README.md`, §6.5 and 47 other lines: locators such as "RZ17 line 1014" and "SW line 7813" name lines of a private text extraction

No reader has these line numbers, and the theorem, remark and printed page beside each one already identify the place. In §6.5 they stand in the two paragraphs this change rewrites, carried over unchanged from `main`, so they could be dropped there at no cost. Elsewhere (for example lines 797, 821, 912 and 1013) they are for a separate pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.5 statement: Mᶜᵃⁿ ≅ M_Dr⊗_(O_F)O_E, M_Dr = quotients with every graded piece of rank 1 | n=2; n=3; R a field of characteristic 0; R a field with π=0 | n=2: rank 2 forces (1,1), old = new. n=3: old has a (0,1,2) point, new excludes it. Char 0: ranks (1,…,1) | true; old version not flat for n≥3 | none |
| §6.5 generic fibre of the new M_Dr | D⊗_F F̄ = M_n(F̄), quotient of dimension n | Morita: rank-n quotients of (F̄ⁿ)ⁿ ↔ hyperplanes of F̄ⁿ: P^(n−1); RZ17 Lemma 5.1: P^(n−1) | agrees | none |
| §6.5, new flat-model sentence: the Drinfeld function gives M_Dr | n≥2, r_φ₀=1, other r_φ=0 | A_ψ=∅, Q_A=1; (E_r): ι(π)=φ₀(π) on L_ψ₀, L_ψ=0 off ψ₀; (R_r): ranks 1 over ψ₀; Ẽ=F·F̃^t=F̃ | agrees with RZ17 Prop. 3.6 and Rem. 3.9(ii) | none |
| §6.5, new Check, n=3 | k ⊇ k_F̃ with π=0; basis e_iΠ^j | dim A=9; e_iA dim 3; Π image dim 2, Π² dim 1; N=e₀A⊕Πe₀A⊕Π²e₀A, dims 3+2+1; A/N ranks (0,1,2) | true | none |
| §6.5, new Check, n=3: non-flatness | after base change to O_F̃ | (0,1,2) locus: open and closed, nonempty, empty generic fibre, so π-torsion: not flat | true | none |
| §6.5, new Check, n=2 clause | quotient A/K with ranks (0,2), π=0 | e₀A⊂K gives Πe₀A (dim 1)⊂K∩e₁A; rank 2 on e₁ needs K∩e₁A=0 | true | none |
| §6.6 (affected: cites §6.5 for M_(Dr,F₀,n=2)) | n=2, ramified and unramified F/F₀ | n=2: one functor under both definitions; Mᶜᵃⁿ≅M_(Dr,F₀,2)⊗O_E unchanged | unaffected | none |
| §6.5 Check 4 (affected: "M_Dr is the Iwahori GL₂ model of §2.5") | n=2, E=F | Same functor as before; chart xy=π_F, regular when e=1 | unaffected | none |
| SW §21.7 p. 204 against new M_Dr | n=3 | SW: all rank-n quotients; README: graded ranks 1. They differ at the (0,1,2) point | README correct; SW slip | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.5 | GeometricSatakeAndFusion §0.32 | yes, on main (line 748) | yes: ind-properness, closed immersions under closed representations | unchanged item |
| 6.5 | DiamondsAndVStacksPartII §D10.12 | yes, on main (line 1164) | yes: full faithfulness on proper flat normal O_E-schemes | unchanged item |
| 6.5 | SchemeAndStackFoundations §0.8 | yes, on main (line 699) | yes: flatness over a Dedekind base from reducedness and dominant components | unchanged item |
| 6.5 | SchemeAndStackFoundations §§4.7–4.10 | yes, on main (lines 7799–7952) | yes: formal completion, formal functions, Grothendieck existence | unchanged item |

- Source locators checked against the text: 10. SW §21.7 begins on p. 203; Theorem 21.7.1 and Remark 21.7.2 are on p. 204 (SW lines 7786–7838). RZ17: Definition 3.3 and Remark 3.4 on p. 8 (RZ17 lines 420, 430); Proposition 3.6 on p. 9 (line 489); Definition 3.8 on p. 10 (line 572); Remarks 3.9(ii) on p. 11 (line 581); §5 on p. 18 (line 1003); Lemma 5.1 through Corollary 5.6 on pp. 19–20 (lines 1014–1112). All agree. None of the fifteen seeded targets falls in changed or affected text.
- Earlier report (a review of the change that adds NearbyCyclesAndCentralSheaves): R01–R03, C01 and C03 there concern text this head does not carry (it never mentions NearbyCyclesAndCentralSheaves), so they do not apply. C02 (gap labels) and N01 (extraction line locators) there are not repaired and lie in untouched text: C02 and N01 here.
- Automatic checks: the dependency check reports 168 roadmaps, 1156 edges, 0 problems; the section check reports 0 findings against `04979471e136`; elaborating `Suggested.lean` gives only the `sorry` warning at line 87. `Suggested.lean` is unchanged from `main`, and its one declaration `flat_standardChainScheme_hom` keeps all its binders.
- Fingerprint record: §6.5 is classified `strengthened`, and the check reads it the same way. That is right: M_Dr changed, so a completion against the old text would not carry over.
- Record against `main`: no layer, heading or item is removed or renumbered; only §6.5's first paragraph, flat-model paragraph and Checks change. `metadata.toml` is `math.AG` with `core = true`, unchanged.
- Other open pull requests changing this folder (a Tau Ceti pin bump, a ShimuraVarietiesPartII supplier change, NearbyCyclesAndCentralSheaves) leave §6.5 as on `main` and merge cleanly with this one.
- Filed text: none found.

Downstream use: not repeated (a review of a change that adds no target). §6.5 is not a headline; the only other roadmap that mentions it is DiamondsAndVStacksPartII's consumer paragraph (its line 1736, use of D10.12), which this change does not affect.

Overlap check: read ShimuraVarietiesPartII, NearbyCyclesAndCentralSheaves, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, DiamondsAndVStacksPartII and GeometricSatakeAndFusion, and searched main for the Drinfeld local model. HilbertModularVarietiesAndShimuraCurves R18.5.3–R18.5.4 own the n=2 formal model Ω̂ and the special formal quaternionic moduli, which are other objects. Nothing is shared: this roadmap owns the RZ17 local model of §6.5.

Source independence: 3 passages compared with 2 sources (changed passages only: the new definition of M_Dr against SW p. 204; the new flat-model sentence against RZ17 Proposition 3.6 and Remarks 3.9(ii); the new Check against RZ17 Lemma 3.7). The only shared wording is the formula "O_D⊗_(O_F)R-linear quotients", which the mathematics forces. Largest share: KPZ, about 45 of about 296 locators (rough count). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §6.5 compares Rapoport–Zink's Eisenstein local model (RZ17, 2017) with Drinfeld's, which is Scholze–Weinstein's Theorem 21.7.1 (2020), proving Rapoport–Zink's conjecture in RZ17 Remark 5.7 and used for Čerednik–Drinfeld uniformization. The roadmap's headlines are the tube and normality theorems of Gleason–Lourenço (2024) and AGLR (2022). This rests on the README's sources, with SW §21.7 and RZ17 §5 opened here.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines rest on Pappas–Zhu (Invent. Math. 2013), Kisin–Pappas (Publ. IHÉS 2018), AGLR and GL (arXiv texts opened here); the two journal venues are as generally known and were not re-verified at publishers' pages in this review.

## Filed text

Filed text: none found.

## Not verifiable

- The fifteen seeded targets (§§0.1, 0.5, 1.4, 2.4, 3.5, 4.2, 4.7, 5.3, 5.4, 6.1, 6.2, 6.3, 7.2, 7.5, 7.8) were not re-read: they lie in untouched text that the change does not affect.
- RZ96 §3.76, which SW p. 204 cites for the Drinfeld model, was not opened; the README does not cite it.

## Source issues

- **Error** in SW at §21.7, p. 204: the source says the R-points of the Drinfeld local model are all O_D⊗_(O_F)R-linear quotients of O_D⊗_(O_F)R that are finite projective of rank n; it should require each graded piece for O_F̃⊗_(O_F)O_F̃ to have rank 1 (RZ17 Definition 3.3, Proposition 3.6), since for n=3 the total-rank functor has a component with empty generic fibre; affects a stated result.

## For the human reviewers

- none
