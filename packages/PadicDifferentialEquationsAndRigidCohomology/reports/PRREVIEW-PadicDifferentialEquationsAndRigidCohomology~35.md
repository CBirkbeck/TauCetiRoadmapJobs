# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #6292 at 068d180)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c50442c`. The folder is the same as at the head the previous review read, which had no finding to repair. The two `*Needs:*` lines changed (RD.4.43 now cites AdicSpacesPartIV §F1.17; RD.4.44 cites §§F1.17–F1.18) were checked again at this head: both sections exist, are stated over every complete discrete valuation ring and so cover the use over `W(k)`; the Grosse-Klönne and Disegni–Liu locators of the two sections hold; the dependency check reports no problem and `Suggested.lean` elaborates. There is no finding. One small correction concerns the changed text (the supplier contract does not list the two new sections); three small corrections and one format note concern untouched text and are for a separate pull request. Nothing is left for a human to decide.

## C01 — The supplier contract for AdicSpacesPartIV does not list §F1.17 or §F1.18, which RD.4.43 and RD.4.44 now cite

A reader who uses the contracts to see what this roadmap takes from AdicSpacesPartIV does not find weak formal schemes there. The list (README, `## Exact supplier contracts`, the second **AdicSpacesPartIV.** block, from line 14578) names each Layer F1 section with the sections using it, for example "§F1.7 (*Dagger spaces …*): used in RD.4.44, RD.4.55", and has no entry for the two sections this change cites. Two bullets in the list's form would do: "§F1.17 (*Weak formal schemes, their reductions and their completions*): used in RD.4.43, RD.4.44." and "§F1.18 (*The dagger generic fibre of a weak formal scheme*): used in RD.4.44."

## C02 — Untouched text: RD.4.43 and RD.4.44 use smooth and log-smooth weak formal log schemes, and their exactification, which no cited section defines

An implementer of RD.4.43 (Construction, line 7709) must decide what "smooth over `W`" means for a weakly complete log scheme, and one of RD.4.44 (line 7735) what a "log-smooth weak formal `W°`-scheme" is. AdicSpacesPartIV §F1.17 defines weak formal schemes, flatness, étale morphisms (every reduction étale) and closed immersions; the word "smooth" does not occur in §§F1.17–F1.18, and no log structure is defined there. CrystallineCohomology §CR.5.2 *Exactification of log immersions* is stated "for a closed immersion of fine log schemes". Grosse-Klönne (arXiv:1408.3346v1, Notations, p. 6, and §1.1, p. 7) carries the notions over without comment. The change does not affect this: the text is as on `main`.

A repair for a later pull request: define a morphism of weak formal schemes to be smooth when every reduction is smooth, as §F1.17 does for étale; define a fine log structure on the underlying locally ringed space, with exactification read on the reductions; cite both from RD.4.43–RD.4.44.

## C03 — Untouched text: `Suggested.lean` restates with `sorry` eight declarations of RD.0.55 that the pinned Tau Ceti already has

These statements ask an implementer for nothing and give finite free resolutions a second carrier. `HasFiniteFreeResolutionLE` and `HasFiniteFreeResolution` (`Suggested.lean` lines 120 and 127) have the bodies of the declarations of the same names in `TauCeti/Algebra/Module/FiniteFreeResolution/Basic.lean`, which are stated over any `Ring R`. That file proves `HasFiniteFreeResolution.extension`, `.kernel`, `.cokernel`, `.isStablyFree` and `hasFiniteFreeResolution_iff_isStablyFree`; `HasFiniteFreeResolutionLE.baseChange` in `…/FiniteFreeResolution/BaseChange.lean` is this file's `baseChange_of_flat`.

So RD.0.55 (a), (b) and the flat half of (c) are in the library. By the rule for completed items, RD.0.55 (line 1662) keeps its statement and gains a line `*In Tau Ceti:*` naming these declarations; `Suggested.lean` drops the eight restatements and keeps `baseChange_of_isSMulRegular` and `hasFiniteFreeResolution_polynomial`, stated on Tau Ceti's carrier with imports of the two modules.

## C04 — Untouched text: the third Check of RD.4.43 names a case its standard chart cannot produce

The Check (line 7731) treats "a smooth `X` with trivial log structure `(r = 0)`". With `r = 0` the chart `W[t][x_1, …, x_n]/(x_1⋯x_r − t)†` is `W[t][x]/(1 − t)†`, whose fibre over `t = 0` is empty. A smooth `X` over the log point has `r = 1` at every point, and there part (b) gives `gr_1^W ≅ Ω^•_D[−1] ≠ 0`, not `0`. The Check could be stated for `r = 1` (`gr_1^W ≅ Ω^•_X[−1]`, and `gr_m^W = 0` for `m ≥ 2`), or say that the trivial log structure lies outside the construction.

## N01 — Untouched text: two titles in RD.4.44's `*Needs:*` line name no unit of CrystallineCohomology

In line 7760, *Ringed-site comparison of convergent log complexes* (§CR.6.4) and *Log rigid Hyodo–Kato complex with locally constant coefficients and proper completion comparison* (§CR.6.5) match no label there; the units are *Convergent logarithmic embedding complexes* and *Log rigid Hyodo–Kato cohomology*. The ids resolve, so only a search by title fails.

## Verified sound

Previous review (at `17bb72a`): no finding; its C01–C04 and N01 are not repaired (the folder did not change) and are carried above after re-verification.

| statement | instances tried | values computed (this roadmap / source or supplier) | result | change |
|---|---|---|---|---|
| RD.4.43 (a), chart through §F1.17 | `W⟨t,x,y⟩†/(xy−t)`, `W = W(k)` | algebra `≅ W⟨x,y⟩†`; mod `p`: `k[x,y]`; fibre `t=0`: `k[x,y]/(xy)`, two axes / GK05 §5.1 p. 26: `V(t)` normal crossings divisor | consistent | none |
| RD.4.43 (b), Checks 1–2 | `gr_1`, `gr_2` on `xy = t` | `Res_{D_x} dlog x = 1`; `Res(dlog x∧dlog y)=+1`, swapped order `−1` / GK05 (2), p. 27: `⊕ Ω_N[−j]` | holds | none |
| RD.4.43, Check 3 | `r = 0`, `r = 1` | `r=0`: `W[t][x]/(1−t)†`, empty fibre at `t=0`; `r=1`: `x_1=t`, `gr_1 ≅ Ω_D[−1] ≠ 0` | case misnamed | C04 |
| RD.4.43, admissible system (seeded “Construction”) | DL App. B.1, printed p. 81 | README: flat, generically smooth over `W[t]`, smooth over `W`, special fibre `X` / DL line 4994–4996: same conditions, plus strict normal crossings | holds | none |
| RD.4.44 (seeded “Construction”) | standard log point in `Spwf(W)°` | tube `Sp(K₀)`: `H⁰ = K₀`, `H^q = 0` / GK05 Lemma 1.4, p. 8: independence of cover and embeddings | holds (Check 1) | none |
| RD.4.44 with §F1.18 tubes | origin in `Spwf(W⟨x⟩†)` | tube = open unit disc (§F1.18 Check 2); Poincaré lemma: `H⁰ = K₀`, `H¹ = 0`; same as previous row | agrees | none |
| §F1.17 as used, generality | `k = 𝔽₂`; equal characteristic `k[[π]]` | §F1.17: any complete DVR / use: `W(k)` only; GK05 §1.1: mixed characteristic | supplier ⊇ use | none |
| §F1.17 as used, smoothness | `Spwf(W⟨x⟩†) → Spwf(W)` | reductions `(W/p^m)[x]`: smooth, not étale; §F1.17 defines étale only | "smooth over `W`" undefined | C02 |
| §F1.18, degenerate | `Spwf(k)` | not flat, empty dagger generic fibre (§F1.18 Check 4); RD.4.44 embeds into flat schemes | unaffected | none |
| Supplier contract, AdicSpacesPartIV | list from line 14578 | 25 bullets, §§F1.2–F1.12; none for §F1.17 or §F1.18 | omission | C01 |
| RD.0.55 in `Suggested.lean` against the pin | `HasFiniteFreeResolutionLE` | both sides: `0 ↦ Finite ∧ Free`, `n+1 ↦ ∃ k f, surjective ∧ ker`; pin over `Ring R`, file over `CommRing R` | duplicate | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RD.4.43 | CrystallineCohomology §CR.5.2 *Exactification of log immersions* | yes | for fine log schemes | weak formal case: C02 |
| RD.4.43 | CrystallineCohomology §CR.5.1 *Absolute semistable residue maps* | yes | yes | |
| RD.4.43 | CrystallineCohomology §CR.5.1 *Logarithmic differentials* | yes | yes | |
| RD.4.43 | AdicSpacesPartIV §F1.5 *The Monsky–Washnitzer weak completion `S†`* | yes | yes: chart algebra | |
| RD.4.43 | AdicSpacesPartIV §F1.17 *Weak formal schemes, their reductions and their completions* (added) | yes | yes: weak formal schemes, special fibre, completion | smooth/log: C02 |
| RD.4.44 | CrystallineCohomology §CR.6.5 | yes | yes: log rigid Hyodo–Kato cohomology | title: N01 |
| RD.4.44 | CrystallineCohomology §CR.6.4 | yes | yes: site comparison of convergent embedding complexes | title: N01 |
| RD.4.44 | CrystallineCohomology §CR.5.2 *Exactification of log immersions* | yes | for fine log schemes | C02 |
| RD.4.44 | CrystallineCohomology §CR.5.1 *Log de Rham complexes* | yes | yes | |
| RD.4.44 | CrystallineCohomology §§CR.5.1–CR.5.4, CR.6.4 | yes | yes | |
| RD.4.44 | SchemeAndStackFoundations §4.12 (Chow's lemma) | yes | yes | not reopened this round; unchanged since the previous review |
| RD.4.44 | AdicSpacesPartIV §F1.5 | yes | yes | |
| RD.4.44 | AdicSpacesPartIV §F1.7 *Dagger spaces* | yes | yes | |
| RD.4.44 | AdicSpacesPartIV §F1.9 *module of differentials* | yes | yes | |
| RD.4.44 | AdicSpacesPartIV §F1.17 (added) | yes | yes | smooth/log: C02 |
| RD.4.44 | AdicSpacesPartIV §F1.18 *The dagger generic fibre of a weak formal scheme* (added) | yes | yes: generic fibre, `sp`, dagger tubes | |
| RD.4.44 | EnhancedDerivedSheaves §§E2.6, E2:towers.1 | yes | yes | not reopened this round; unchanged since the previous review |

- Source locators checked against the text: 8 (GK05 = Grosse-Klönne, arXiv:1408.3346v1: Notations p. 6, §1.1 p. 7, Lemma 1.2 p. 7, §1.3 pp. 7–8, Lemma 1.4 p. 8, §1.5 pp. 8–9, §5.1 p. 26, §5.2 pp. 27–28, GK05 lines 251, 262, 306, 317, 1015, 1028, 1058; Disegni–Liu, arXiv:2204.09239v3, Appendix B.1, p. 81, lines 4988–4998). Printed page numbers read from the page feet.
- Library declarations opened at the pin: `HasFiniteFreeResolutionLE`, `HasFiniteFreeResolution` and the five theorems of `TauCeti/Algebra/Module/FiniteFreeResolution/Basic.lean`; `HasFiniteFreeResolutionLE.baseChange` in `BaseChange.lean`.
- Cross-roadmap citations resolved at this head: 17 (5 in RD.4.43, 12 in RD.4.44); AdicSpacesPartIV and CrystallineCohomology are unchanged between `17bb72a` and this head.
- Dependency check: `depcheck: 27 roadmaps, 134 edges, 0 problem(s)`; no UPWARD or CYCLE line. AdicSpacesPartIV's README does not name this roadmap.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, 14 warnings, all `declaration uses sorry`. The file is unchanged since the merge base, so `#check @name` was not re-run; the elaborated signatures show no lost binder.
- Record: no heading, layer or Lean declaration removed, added or retitled against the README at the merge base.
- Pull request text: the description's sentence on this folder ("PadicDifferentialEquationsAndRigidCohomology §§RD.4.43–RD.4.44 … now cite AdicSpacesPartIV F1.17–F1.18") agrees with the diff. Other open pull requests changing this roadmap: #4629 and #5417 both merge into this folder's README without conflict (trial merges; #4629's one conflict is in `TauCetiRoadmap/PadicHodgeTheory/README.md`, outside this folder), and neither touches RD.4.43–RD.4.44. No change outside `TauCetiRoadmap/`.
- Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology, PadicHodgeTheory; weak formal schemes and dagger generic fibres are owned by AdicSpacesPartIV §§F1.17–F1.18, log rigid Hyodo–Kato cohomology of strictly semistable schemes by CrystallineCohomology §CR.6.5 (cited by RD.4.44); nothing else shared.
- Downstream use: not run (review of a change; no statement, headline theorem or Lean declaration altered). The seeded targets other than “Construction” lie in untouched, unaffected text.

Source independence: changed passages only; the two added `*Needs:*` entries carry no source wording, and 5 further passages of RD.4.43–RD.4.44 (two Constructions, a hypothesis list, a proof step, a Sources line) were compared with 2 sources (GK05 §§1.1–1.5, 5.1–5.2; Disegni–Liu Appendix B.1), none shared beyond a hypothesis list of eight words that admits one wording; largest share Kedlaya's works (count not redone this round); contents not compared (no layer added, removed or reordered).

Research link: RD.4.43–RD.4.44 build the log rigid complexes of Grosse-Klönne (2005), used by Disegni–Liu (2024, Appendix B) for a p-adic arithmetic inner product formula; the roadmap's headline results are Kedlaya's slope filtration (2005), p-adic local monodromy theorem (2001) and finiteness of rigid cohomology (2002). Rests on the README summary and the two texts read.

## Not verifiable

- Kato, *Logarithmic structures of Fontaine–Illusie* (1989), §4, cited in RD.4.43's proof sketch (untouched locator): not in the sources cache and not fetched.

Automatic checks set aside as false positives: the citation resolver reported three Lean names of the README (`arabia_controlled_lifting`, `HasFiniteFreeResolutionLE.baseChange_of_flat`, `HasFiniteFreeResolutionLE.baseChange_of_isSMulRegular`) as found nowhere; all three are declared in this roadmap's own `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- none
