# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #6292 at 17bb72a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `c50442c`. The two `*Needs:*` lines changed (RD.4.43 now cites AdicSpacesPartIV §F1.17; RD.4.44 cites §§F1.17–F1.18) point to sections that exist at this head. Those sections are stated over every complete discrete valuation ring, so they cover the use over `W(k)`. The Grosse-Klönne and Disegni–Liu locators of the two sections hold, the dependency check reports no problem and `Suggested.lean` elaborates. There is no finding. There is one small correction to the changed text: the supplier contract does not list the two new sections. Three small corrections and one format note concern untouched text and are for a separate pull request. Nothing is left for a human to decide.

## C01 — The supplier contract for AdicSpacesPartIV does not list §F1.17 or §F1.18, which RD.4.43 and RD.4.44 now cite

Someone who reads the contracts to see what this roadmap takes from AdicSpacesPartIV will not find weak formal schemes. That list (README, `## Exact supplier contracts`, **AdicSpacesPartIV.**, from line 14578) names each Layer F1 section with the sections that use it, for example §F1.7 "used in RD.4.44, RD.4.55". It has no entry for the two sections this change cites. One way to fix it is to add two bullets in the list's form: "§F1.17 (*Weak formal schemes, their reductions and their completions*): used in RD.4.43, RD.4.44." and "§F1.18 (*The dagger generic fibre of a weak formal scheme*): used in RD.4.44." If you wish, the Scope bullet on AdicSpacesPartIV (line 14267) could also name weak formal schemes and their dagger generic fibres.

## C02 — Untouched text: RD.4.43 and RD.4.44 use smooth and log-smooth weak formal log schemes, and their exactification, which no cited section defines

Someone implementing RD.4.43 (Construction, line 7709) must decide what "smooth over `W`" means for its weakly complete log schemes. An implementer of RD.4.44 (Construction, line 7735) faces the same choice for "log-smooth weak formal `W°`-schemes". Neither text says what a log structure on a weak formal scheme is. §F1.17 defines weak formal schemes, flatness over `O_K`, étale morphisms (every reduction `𝔛_m → 𝔜_m` étale) and closed immersions, but not smooth morphisms or log structures. CrystallineCohomology §CR.5.2 states exactification for fine log *schemes*. CR.5:log-algebra.5 gives log structures on schemes and adic formal schemes only. Grosse-Klönne (arXiv:1408.3346v1, Notations, p. 6) simply carries these notions over to weak formal log schemes. The change does not make this worse; the text predates it.

A repair, for a later pull request: define a morphism of weak formal schemes to be smooth when every reduction is smooth, as §F1.17 does for étale. Define a fine log structure on a weak formal scheme on its underlying locally ringed space, with exactification read on the reductions. Then cite both from RD.4.43–RD.4.44.

## C03 — Untouched text: `Suggested.lean` restates with `sorry` eight declarations of RD.0.55 that the pinned Tau Ceti already has

These statements ask an implementer for nothing, and they add a second carrier for finite free resolutions. The two definitions `HasFiniteFreeResolutionLE` and `HasFiniteFreeResolution` (`Suggested.lean` lines 120 and 127) have the same bodies as `TauCeti.Module.HasFiniteFreeResolutionLE` and `TauCeti.Module.HasFiniteFreeResolution` (`TauCeti/Algebra/Module/FiniteFreeResolution/Basic.lean`). That file proves the following for any `Ring R`, more generally than our `CommRing R`:
- `HasFiniteFreeResolution.extension`, `.kernel` and `.cokernel`;
- `HasFiniteFreeResolution.isStablyFree`;
- `hasFiniteFreeResolution_iff_isStablyFree`.

`TauCeti.Module.HasFiniteFreeResolutionLE.baseChange` (`…/FiniteFreeResolution/BaseChange.lean`) is `HasFiniteFreeResolutionLE.baseChange_of_flat`.

So RD.0.55 (a), (b) and the flat half of (c) are in the library. Following the rule for completed items, RD.0.55 (line 1662) keeps its statement and gains a line `*In Tau Ceti:*` naming these declarations. `Suggested.lean` then drops the eight restatements. It keeps `baseChange_of_isSMulRegular` and `hasFiniteFreeResolution_polynomial`, stated on Tau Ceti's carrier with imports of those two modules.

## C04 — Untouched text: the third Check of RD.4.43 names a case its standard chart cannot produce

The Check (line 7731) treats "a smooth `X` with trivial log structure `(r = 0)`". With `r = 0` the standard chart `W[t][x_1, …, x_n]/(x_1⋯x_r − t)†` is `W[t][x]/(1 − t)†`, whose fibre over `t = 0` is empty. A smooth `X` over the log point has `r = 1` at every point. There, part (b) gives `gr_1^W ≅ Ω^•_D[−1] ≠ 0` (one component), not `0`. You could state the Check for `r = 1`: `gr_1^W ≅ Ω^•_X[−1]` and `gr_m^W = 0` for `m ≥ 2`. Alternatively, say explicitly that the case lies outside the construction (trivial log structure, no `t`).

## N01 — Untouched text: two titles in RD.4.44's `*Needs:*` line name no unit of CrystallineCohomology

In line 7760, *Ringed-site comparison of convergent log complexes* (§CR.6.4) and *Log rigid Hyodo–Kato complex with locally constant coefficients and proper completion comparison* (§CR.6.5) match no label. The units are *Convergent logarithmic embedding complexes* and *Log rigid Hyodo–Kato cohomology*. The ids resolve, so only a search by title fails.

## Verified sound

| statement | instances tried | values computed (this roadmap / source or supplier) | result | change |
|---|---|---|---|---|
| RD.4.43 (a), chart read through §F1.17 | `W⟨t,x,y⟩†/(xy−t)`, `W = W(k)` | algebra `≅ W⟨x,y⟩†`; mod `p`: `k[x,y]`; fibre `t=0`: `k[x,y]/(xy)`, two axes / GK05 §5.1: `V(t)` normal crossings | consistent; §F1.17 hypotheses cover `W(k)` | none |
| RD.4.43 (b), Checks 1–2 | `gr_1`, `gr_2` on `xy = t` | `Res_{D_x} dlog x = 1`; `Res_{(x,y)}(dlog x∧dlog y)=+1`, `Res_{(y,x)}=−1` / GK05 (2), p. 27: `⊕ Ω_N[−j]` | holds | none |
| RD.4.43, Check 3, degenerate `r` | `r = 0`, `r = 1` | `r=0`: chart `W[t][x]/(1−t)†`, empty fibre at `t=0`; `r=1`: `x_1=t`, `gr_1 ≅ Ω_D[−1] ≠ 0` | case misnamed | C04 |
| RD.4.43, admissible system (seeded “Construction”) | DL App. B.1, p. 81 | README: flat, generically smooth over `W[t]`, smooth over `W` / DL: same three conditions, strict normal crossings fibre | holds | none |
| RD.4.44 (seeded “Construction”) | standard log point in `Spwf(W)°` | tube `= Sp(K₀)`: `H⁰ = K₀`, `H^q = 0` / GK05 Lemma 1.4, p. 8, independence of embedding | holds (Check 1) | none |
| RD.4.44 with §F1.18 tubes | point at origin of `Spwf(W⟨x⟩†)` | tube = open unit disc (§F1.18 Check 2); Poincaré: `H⁰ = K₀`, `H¹ = 0` | agrees with previous row | none |
| §F1.17 as used, generality | `k = 𝔽₂` (`p = 2`); equal-characteristic `k[[π]]` | §F1.17: any complete DVR; RD.4.43–44 need mixed characteristic only; GK05 §1.1: fraction field of characteristic 0 | supplier ⊇ use | none |
| §F1.17 as used, smoothness | `Spwf(W⟨x⟩†) → Spwf(W)` | reductions `(W/p^m)[x]` smooth, not étale; §F1.17 defines étale only | "smooth over `W`" undefined | C02 |
| §F1.18, degenerate | `Spwf(k)`, not flat | dagger generic fibre empty; RD.4.44 embeds into log-smooth (flat) schemes, so unaffected | holds | none |
| Supplier contract, AdicSpacesPartIV | list from line 14578 | 25 bullets, §§F1.2–F1.12; no §F1.17 or §F1.18 | omission | C01 |
| RD.0.55 in `Suggested.lean` against the pin | `HasFiniteFreeResolutionLE` | `0 ↦ Finite ∧ Free`, `n+1 ↦ ∃ k f, surjective ∧ ker` on both sides; pin over `Ring R` | duplicate | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RD.4.43 | CrystallineCohomology §CR.5.2 *Exactification of log immersions* | yes | for fine log schemes | weak formal case: C02 |
| RD.4.43 | CrystallineCohomology §CR.5.1 *Absolute semistable residue maps* | yes | yes | |
| RD.4.43 | CrystallineCohomology §CR.5.1 *Logarithmic differentials* | yes | yes | |
| RD.4.43 | AdicSpacesPartIV §F1.5 *The Monsky–Washnitzer weak completion `S†`* | yes | yes: chart algebra | |
| RD.4.43 | AdicSpacesPartIV §F1.17 *Weak formal schemes…* (added) | yes | weak formal schemes, fibres, completions: yes | smooth/log: C02 |
| RD.4.44 | CrystallineCohomology §CR.6.5 | yes | yes: `RΓ_rig(Y/S₀,E)`, convergent comparison | title: N01 |
| RD.4.44 | CrystallineCohomology §CR.6.4 | yes | yes: site comparison in *Convergent logarithmic embedding complexes* | title: N01 |
| RD.4.44 | CrystallineCohomology §CR.5.2 *Exactification of log immersions* | yes | for fine log schemes | C02 |
| RD.4.44 | CrystallineCohomology §CR.5.1 *Log de Rham complexes* | yes | yes | |
| RD.4.44 | CrystallineCohomology §§CR.5.1–CR.5.4, CR.6.4 | yes | yes | |
| RD.4.44 | SchemeAndStackFoundations §4.12 (Chow's lemma) | yes | yes | |
| RD.4.44 | AdicSpacesPartIV §F1.5 | yes | yes | |
| RD.4.44 | AdicSpacesPartIV §F1.7 *Dagger spaces* | yes | yes | |
| RD.4.44 | AdicSpacesPartIV §F1.9 *module of differentials* | yes | yes | |
| RD.4.44 | AdicSpacesPartIV §F1.17 (added) | yes | yes | smooth/log: C02 |
| RD.4.44 | AdicSpacesPartIV §F1.18 *The dagger generic fibre…* (added) | yes | yes: generic fibre, `sp`, dagger tubes `]Z[^†` | |
| RD.4.44 | EnhancedDerivedSheaves §§E2.6, E2:towers.1 | yes | yes: hypercover descent, derived limits | |

- Source locators checked against the text: 9 (GK05 = Grosse-Klönne, arXiv:1408.3346v1: Notations p. 6, §1.1 p. 7, Lemma 1.2 p. 7, §1.3 pp. 7–8, Lemma 1.4 p. 8, §1.5 pp. 8–9, §5.1 p. 26, §5.2 pp. 27–28; Disegni–Liu, arXiv:2204.09239v3, Appendix B.1, pp. 79–81). Printed page numbers were read from the page feet (GK05 lines 248, 288, 325, 1024, 1061).
- Library declarations opened at the pin: 8 in `TauCeti/Algebra/Module/FiniteFreeResolution/Basic.lean` and `BaseChange.lean` (C03).
- Cross-roadmap citations resolved at this head: 17 (5 in RD.4.43, 12 in RD.4.44), plus the scopes of AdicSpacesPartIV Layer F1, PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory.
- Dependency check: `depcheck: 25 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. AdicSpacesPartIV is on `main` and cites this roadmap nowhere.
- Automatic checks: all passed. Elaboration (`lake env lean` on `Suggested.lean`): exit 0, 14 warnings, all `declaration uses sorry`. `Suggested.lean` is unchanged since the merge base, so `#check @name` was not re-run; the elaborated signatures show no lost binder.
- Other open pull requests changing this roadmap: #4629 and #5417 merge cleanly with this one and leave RD.4.43–RD.4.44 as on `main`. No id this roadmap cites is dropped by an open pull request.
- Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory. Weak formal schemes and dagger generic fibres are owned by AdicSpacesPartIV §§F1.17–F1.18, which CrystallineCohomology §§CR.6.4–CR.6.5 also cite. Log rigid Hyodo–Kato cohomology of strictly semistable schemes is owned by CrystallineCohomology §CR.6.5, which RD.4.44 cites. Nothing else is shared.
- Downstream use: not run (review of a change; no headline theorem, Lean declaration or statement altered). The seeded targets other than “Construction” are units of untouched, unaffected text and were not checked.

Source independence: changed passages only. The two added `*Needs:*` entries carry no source wording. Five further passages of the affected sections RD.4.43–RD.4.44 (two Constructions, a hypothesis list, a proof step, a Sources line) were compared with 2 sources (GK05 §§1.1–1.5 and 5.1–5.2; Disegni–Liu Appendix B.1). No shared run goes beyond a hypothesis list that admits one wording (at most eight words, "flat and generically smooth over `W[t]`, smooth over `W`"). The largest share of the README's citations is Kedlaya's works, about 1,240 of about 2,300 author citations. Contents were not compared (no layer added, removed or reordered).

Research link: RD.4.43–RD.4.44 build the log rigid complexes of Grosse-Klönne (2005), which Disegni–Liu (Invent. Math. 2024, Appendix B) use for their p-adic arithmetic inner product formula. The roadmap's headline results are Kedlaya's slope filtration (2005), p-adic local monodromy (2001) and finiteness of rigid cohomology (2002). This rests on the README summary and on the GK05 and Disegni–Liu texts read.

## Not verifiable

- Kato, *Logarithmic structures of Fontaine–Illusie* (1989), §4, cited in RD.4.43's proof sketch: not in the sources cache, not fetched (untouched locator; the sampled targets were checked against GK05 and Disegni–Liu).

Automatic checks set aside as false positives: the citation resolver reported three Lean names in the README (`arabia_controlled_lifting`, `HasFiniteFreeResolutionLE.baseChange_of_flat`, `HasFiniteFreeResolutionLE.baseChange_of_isSMulRegular`) as found nowhere; all three are declared in this roadmap's own `Suggested.lean` (lines 70, 171, 178).

## Source issues

- none

## For the human reviewers

- none
