# Review of PadicHodgeTheory (pull request #6704 at cdbdb5a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `907b156`, with the pull request's title and description read against this head. The three changed sentences of §4.4 repair the two small corrections the previous review made on them: the base changes are now cited to PhiGammaModulesAndIwasawaCohomology §6.1, which states them, and the three citations of Berger's errata to *Limites de représentations cristallines* are located by the article's title or by the entry for Theorem III.4.4, which is on printed p. 3 in both the version of 13 October 2026 and the one the link now serves. The title and description agree with the head. No finding; one small correction, carried from the previous review and in untouched text, and no format note. Nothing is left for a human beyond the final approval.

## C01 — Untouched text: in §4.3 (line 806) and §5.3 (line 948), "BE, §4, p. 4" is §5 of the errata the References link to

Carried from the previous review (its C03); this head does not change the two sentences. The citations are right for the version the README says it uses (line 1635, 13 October 2026): there the entries for Theorems I.3.3 and III.2.3 of *Équations différentielles p-adiques et (φ,N)-modules filtrés* stand in §4, on printed p. 4. The link in the References now serves the version dated December 9, 2026, in which a new §2 moves that article to §5 (still p. 4), so a reader who follows the link finds the article on B-pairs under §4. The repair made in §4.4 would serve here too: "BE, under *Équations différentielles p-adiques et (φ,N)-modules filtrés*, p. 4", or the entries by theorem number. The citations "BE, §1" are unaffected in both versions.

## Previous findings

- The previous review (of `907b156`) had no finding (no R item); its three small corrections stand as follows.
- C01 of that review — repaired: "finite coefficient and unramified base changes are those of PhiGammaModulesAndIwasawaCohomology §6.1" (line 840).
- C02 of that review — repaired: "BE, under *Limites de représentations cristallines*, p.3" (lines 840, 851) and "the corrected filtration argument of BE's entry for Thm. III.4.4, p.3" (line 849).
- C03 of that review — not repaired (untouched text): "BE, §4, p. 4" at lines 806 and 948; written again as C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.4, line 840: base changes "are those of PhiGammaModulesAndIwasawaCohomology §6.1" | `F′=F`; `V=ℚ_p(−h)`, `F′/F` unramified | `F′=F`: `A_F^+⊗N=N`, identity. `ℚ_p(−h)`: `A_{F′}^+⊗π^hA_F^+e=π^hA_{F′}^+e=N_{F′}`; mod `π` Frobenius `p^h` on both sides | agrees with the supplier's §6.1 | none |
| §4.4, line 849: corrected filtration argument (errata entry for Thm. III.4.4) | `y∈D_cris(V)=N(V)^Γ`, `γ` nontorsion, `j≥1` | `(γ−χ(γ)^j)y=(1−χ(γ)^j)y≠0`; `γ(π^jn)≡χ(γ)^jπ^jn` mod `π^(j+1)`, so `π^jN→π^(j+1)N`; `j=1,…,i−1` gives `y∈Fil^iN` | the entry supports the sentence | none |
| §4.4, line 849: `Fil^iN(V)={x:φx∈q^iN(V)}` against §6.4a | `V=ℚ_p(−h)`, `x=fπ^he` | `φ(x)=φ(f)q^hπ^he`; `Fil^iN=N` for `i≤h`, `π^(i−h)N` for `i>h`; image jumps at `h`, as `D_cris=F·t^he` | agrees | none |
| errata locators, lines 840, 849, 851 | version of 13 October 2026; version of December 9, 2026 | *Limites*: §2 then §3, printed p. 3 in both; entries for Def. III.4.1 and Thm. III.4.4 on p. 3 in both | title-based locator holds in both | none |
| errata locators, lines 806, 948 (C01) | the same two versions | B08 entries: §4, p. 4 in October; §5, p. 4 in December | right for the dated version, shifted in the linked one | C01 |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged since `907b156`; one `sorry` warning (line 70), no error | unchanged | none |

The rows of the previous review for untouched statements stand as in the previous review, of `907b156`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.4 (line 840) | PhiGammaModulesAndIwasawaCohomology §6.0 | yes ("Wach modules") | yes: `N(V)`, `N(T)`, existence, uniqueness, interval twist | unchanged citation in a changed sentence |
| §4.4 (line 840) | PhiGammaModulesAndIwasawaCohomology §6.1 | yes ("Unramified base and coefficient change") | yes: `A_{F′}^+⊗N_F(T)≅N_{F′}(T)` for `F′/F` finite unramified, with coefficient change; `F=W(k)[1/p]`, `k` perfect, covers finite unramified `F/ℚ_p` | was a bare "§6.1" |
| §4.4 (line 849) | PhiGammaModulesAndIwasawaCohomology §6.4a | yes | yes: `D_cris(V)≅N(V)/πN(V)` with the filtration and Frobenius | unchanged citation in a changed sentence |

- Source locators checked: 5. Berger's errata in both cached versions (October 13, 2026 and December 9, 2026): contents list, entries for Definition III.4.1 and Theorem III.4.4 (printed p. 3; `BE` lines 74–83 of the October text, 78–87 of the December text), entries for B08 Theorems I.3.3 and III.2.3 (printed p. 4; lines 107–115 and 109–117).
- Seeded sample: none of the fifteen targets is a changed passage; §4.4, the one changed section, was checked as above.
- Cross-roadmap citations resolved: the 3 rows above, at this head; the supplier's Layer 6 runs §6.0, 6.1, 6.2, 6.3, 6.4, 6.4a, 6.4b, 6.5, 6.6.
- The record: no heading, layer, item or Lean declaration is removed, retitled or added against the merge base (10 lines changed in the README, none in `Suggested.lean`).
- Dependency check: `depcheck: 39 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: one `sorry` warning, no error. No file changes outside the fifteen folders the pull request owns. The head merges with `main` without conflict.
- The pull request's text against this head: "19 sections in twelve roadmaps" (5+3+2+9 sections), "changes citations in three more", "PadicHodgeTheory now cite §6.4a", "except in thirteen roadmaps" (thirteen are listed) and the sentence on PadicHodgeTheory (§6.1 named; three errata citations by title or entry) each agree with the head; the folder's difference from the other open pull request it is carried from is exactly those three lines. Two `Suggested.lean` files change (DeformationAndDerivedPatchingAlgebra, VonNeumannAlgebras), as stated.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; the objects the change touches, the Wach base changes and the filtered reduction `D_cris(V) ≅ N(V)/πN(V)`, are owned by PhiGammaModulesAndIwasawaCohomology (§6.1, §6.4a) and cited here; nothing else is shared.

Source independence: changed passages only; 3 changed sentences compared with 1 source (BE, p. 3, both versions), none shared: the changes are locators and a roadmap name; largest share BC (Brinon–Conrad), about 62 of 200 locators by the previous review's count; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the headlines are the de Rham comparison with coefficients (Scholze 2013), the crystalline and semistable comparisons for proper models, and the crystalline criterion for good reduction of abelian varieties; §4.4, which the change touches, uses the filtered reduction of Wach modules (Berger 2004). Rests on the README's Summary and References.

Scope: mainstream mathematics — the change corrects citations and adds no section, target or source. Headline sources: Scholze, Forum of Mathematics, Pi 1 (2013); Berger, Inventiones Mathematicae 148 (2002); Berger, Compositio Mathematica 140 (2004); venues read from Crossref's records. No cited work is the pull request author's.

## Not verifiable

- none

## Source issues

- **Gap** in B04 at Théorème III.4.4, p. 22: the proof concludes that `y` lies in `Fil^iN(V)` when only its class modulo `πN(V)` is known to lie in the filtration; it should add that applying `γ−χ(γ)^j` for `j=1,…,i−1` removes the multiple of `π`; affects the proof; corrected in print at BE, entry for Theorem III.4.4, p. 3.

## For the human reviewers

- none
