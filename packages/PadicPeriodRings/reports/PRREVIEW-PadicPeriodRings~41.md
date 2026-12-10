# Review of PadicPeriodRings (pull request #5289 at 95512ee)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 53 changed lines since `e63e000`. Checked: the two new units §5.7 and §7.5 with every statement and proof step recomputed (`p=2` included), the new paragraph of Scope and ownership, the new Tau Ceti supplier row with each name opened at the pin, the supplier citations, and the repairs of the previous review. The mathematics holds and no finding remains; the one earlier finding is deferred to PadicHodgeTheory. There are three small corrections, all in untouched text, and one format note; none blocks. One point is left for the human reviewers: the source cited most was not read.

## C01 — Untouched text: the supplier table's older Tau Ceti and Mathlib rows, and a sentence of §5.2, name pins that are not the pins

The supplier table now has two Tau Ceti rows, "pinned at `2fd255d…`" (line 911) and "pinned at `f98bd9c…`" (line 912, new). A reader cannot tell which one holds, and the first suggests that the declarations of the second are missing at the pin. `lake-manifest.json` pins Tau Ceti at `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` and Mathlib at `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`; the new row is the right one. The Mathlib row (line 910) says `1b1ccf4…`, and §5.2 (line 533) calls `f98bd9c` "later than the dependency pin".

A separate pull request could give the two older rows the manifest's revisions and drop that clause of §5.2. Every declaration the older Tau Ceti row names is still at `f98bd9c`, so no statement changes.

## C02 — Untouched text: §6.2, *Source* line (line 724), still calls the consumer's realization comparisons finite-`K`

The line ends "the consumer's finite-`K` realization comparisons are separate targets". Scope and ownership (line 900) says FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5 and R07.3.0 supply these interfaces "over the general base", and that roadmap's §R07.3.0 is stated for a `p`-adic field with perfect residue field. Dropping "finite-`K`" would make the two agree.

## C03 — Untouched text: References give the wrong page range for Fontaine's *Le corps des périodes p-adiques*

The entry (line 935) says Astérisque 223 (1994), 59–111. The Numdam copy it links gives pp. 59–101 on its first page. Pages 103–111 are Colmez's appendix, which the References list separately (line 926).

## N01 — Three names in code font in the new unit labels are declared nowhere

The labels of §5.7 and §7.5 carry `plusPeriodRingsOverC`, `crisPlusEigenspaces` and `crisPlusTateKernel`. Every other labelled unit of this README names a declaration of `Suggested.lean` (`periodPDEnvelope`, `residueInertia`, `cyclotomicTower`); these three are in neither `Suggested.lean` nor the pinned libraries, so a reader who searches for them finds nothing. Writing them as proposed names in prose would settle it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.7: some `m` has `|(x^♯)^{p^m}−1|≤|p|` | `y=1+w`; `p=3`, `x=ε^{1/3}`; `p=2`, `x=ε^{1/2}` | `(1+w)^p−1=pw(…)+w^p`; `|ζ_3−1|=|3|^{1/2}>|3|`, `m=1` gives `0`; `|−2|=|2|`, `m=0` | true; Check 2's "odd `p`" is needed | none |
| §5.7: `z_m∈J`, series, independence of `m` | `z=pa`; `z∈ker θ`; `m→m+1` | `(n−1)!·p^n/n!=p^n/n→0`; `(n−1)!→0`; `z_{m+1}=(1+z_m)^p−1`, `p^{−m−1}·p·L(z_m)=p^{−m}L(z_m)` | true | none |
| §5.7: `φ(log[x])=p·log[x]`, `θ(log[x])=log(x^♯)`, `log[ε]=t` | `x=ε`; general `x` | `φ(z_m)=z_{m+1}`; `θ` of series `=p^{−m}log(1+w)=log x^♯`; `ε^♯=1`, `m=0`, §4.3's series | true | none |
| §5.7: `θ_0`, `θ_0φ=σθ_0`, `θ_0(log[x])=0` | cyclotomic `ξ`; `[p^♭]−p`; `z_m` | `W(r)(ξ)=Σ_{j<p}1=p`; `θ_0([p^♭]−p)=−p`, `θ([p^♭]−p)=0`; `θ_0(z_m)=1−1=0` | true; Check 1 right | none |
| §5.7: sections `s` | `k_C=𝔽̄_2`; closure of `𝔽_p(T)`; Hensel at ideal `(f(a_0))` | `X³−1` separable mod 2, unique lift; `T̃`, `T̃+a` both extend; `f(a_0)∈(ϖ)`, `f′(a_0)` unit, for `ϖ=f(a_0)` | existence, uniqueness, Check 4 right | none |
| §5.7: `B_st^+`, `N`, `ev_0`; agreement with §5.5 | `bu^k`; §5.5's `φ(u)=pu`, `N_p(u)=−1` | `Nφ(bu^k)=−kp^kφ(b)u^{k−1}=pφN(bu^k)`; `N(Σb_ku^k)=0` gives `kb_k=0`; same normalisations | true; Check 3 right | none |
| §7.5(1): `(B_cris^+)^{φ=1}=ℚ_p` | `p=2` and odd `p`; `|ã|<1`; `ã=b(1+w)` | `ξ̄=(ε^{1/p}−1)^{p−1}`; `φ(X)=c+p^{p−1}X^p≡c̄`; `(1+w)^{p−1}−1=w·v`, `v≡−1`; at `p=2`, `v=1` | true | none |
| §7.5(2): `φ=p^{−m}` eigenspace zero | `m=1`; `m=0` | `y=p^mφ(y)`, `y_1=φ(y)`, `y∈⋂p^{mk}A_cris=0`; at `m=0`, `y=1` survives | true; Check 2 right | none |
| §7.5(3): `θ` onto `C` | `p=2,c=1`; `p=3,c=1` | `p=2`: need `|2^N|<|2|`, `N=2`; `p=3`: `|3|<|3|^{1/2}`, `N=1`; `p^N·log z=p^Nc` | true; Check 4 right | none |
| §7.5: kernel of `θ` on `φ=p` is `ℚ_p t` | odd `p`; `p=2` | `|ξ̄|=|ϖ|=|p|`; `φ(x)=p^{p−1}x^p`; odd: `ã_0∈ϖS` or `ã_0′≡ζã_0`, `p` residues; `p=2`: `d(d+d²+ββ′)∈ϖ²S` forces `|d|≤|ϖ|`, 2 residues | true, each step recomputed | none |
| §7.5 Check 3 | odd `p`, `x^♯=1+p`; `p=2` | `v(p^n/n)=n−v_p(n)≥2` for `n≥2`, valuation 1; at `p=2`, `2−4/2` cancels | true; "odd `p`" needed | none |
| §7.5 Check 1 | `σ` on `W(k_C)` | fixed ring `ℤ_p` (`TauCeti.WittVector.range_padicConstants`); `k_C≠𝔽_p` | true | none |
| New Tau Ceti supplier row | 21 names; exp/log hypotheses | all at `f98bd9c`; radius `amiceRadius p 0=p^{−1/(p−1)}`; `log_pow` needs `‖x−1‖<1` | row true as written | C01 (older rows) |
| §4.2 universal property, used for `θ_0` (sample) | `E=W(k_C)`, `L=pW(k_C)`; Fontaine94 Thm 2.2.1 | hypothesis `a=x^p+py` holds in `O_C`; statement on printed p. 76 (Fontaine94 line 539) | covers the use; locator right | none |
| §5.5 semistable ring (sample) | Fontaine94 Thm 4.2.4, proof §§4.3.2–4.3.3 | injectivity of both tensor maps on printed p. 86 (line 855); proof pp. 87–88 (lines 901, 935) | locator right | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.7 | PerfectoidSpaces §P1.6 | yes, on `main` | functorial tilting | the residue map of the tilt |
| §5.7 | PerfectoidSpaces §P1.16 | yes | primitive elements of degree one | — |
| §5.7 | PerfectoidSpaces §P1.17 | yes | `θ` is Mathlib's `fontaineTheta` | `θ([x])=x^♯` |
| §5.7 | PerfectoidSpaces §P1.18 | yes | `ker θ` generated by a primitive nonzerodivisor | — |
| §7.5 | PerfectoidSpaces §P1.17 | yes | `θ` on Teichmüller lifts | evaluation at `x=1` |
| §7.5 | PerfectoidSpaces §P1.18 | yes | a primitive element of `ker θ` generates it | `[ϖ]−p=κξ` |
| §5.7 (prose) | PadicHodgeTheory §0.5 | yes, line 199 | not a supplier; described accurately | D01 |
| §7.5 (prose) | VectorBundlesAndIsocrystals, *The fundamental untilt sequence and degree-one divisors* | yes, line 1062 | not a supplier; sheaf sequence on the curve | — |
| Scope | ProetaleCohomologyOfPAdicCurvesAndTowers §§1.2–1.4, 3.2–3.3 | yes, at this head | consumer; its contract names §§5.7 and 7.5 | — |

- Previous review: R01 — not repaired: deferred (D01). C01 repaired ("`TauCeti.norm_exp_sub_one_of_norm_lt`, `TauCeti.log_exp_of_norm_lt`, `NormedSpace.log_pow_of_norm_sub_one_lt_one`; Mathlib `NormedSpace.exp` and `NormedSpace.log`", with Hensel and the transcendence basis in §5.7). C02 repaired in the new row ("pinned at `f98bd9c…`"); the older rows are C01 here. C03 and C04 not repaired, untouched text: C02 and C03 here.
- Source locators checked against the text: 2 (Fontaine94 Theorem 2.2.1, p. 76; Theorem 4.2.4, p. 86, with §§4.3.2–4.3.3). The new units cite no source; the rest of the seeded sample lies in untouched text the change does not affect.
- Library declarations opened at the pins: 27 (25 of Tau Ceti at `f98bd9c`, each under the namespace written; Mathlib's `IsAdicComplete.henselianRing` and `exists_isTranscendenceBasis`). Tau Ceti has the Frobenius-fixed comparison only, not `(B_cris^+)^{φ=1}=ℚ_p` or the `φ=p` sequence: no duplication.
- Cross-roadmap citations resolved: 9 (table above).
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicPeriodRings/Suggested.lean`: exit 0, 14 `sorry` warnings, nothing else. The file is unchanged against `main`, so the one-tactic probe and the `#check` comparison were not rerun. The automatic checks all passed.
- README at the merge base against the head: 8 layers, none removed, retitled or added; 2 headings added (§§5.7, 7.5); the one deleted line is the DerivedModuleAlgebra row with "catalogue" replaced by "list".
- Pull request text: its sentences on this folder agree with the head. Its counts (23 READMEs, 11 suppliers) describe the branch tip, seven commits past this head; this folder is identical there.

Overlap check: read PadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The Teichmüller logarithm series on `1+m_{C^♭}` is shared with PadicHodgeTheory §0.5; its owner is PadicPeriodRings §5.7, the earlier roadmap (D01). CrystallineRepresentationsAndKisinModules §(g) compares `B_max^{φ=1}` with `B_cris^{φ=1}` over `K` and cites §7.4; it does not own the plus eigenspaces. Nothing else is shared.

Source independence: changed passages only; 3 passages compared with 2 sources (Colmez02 Prop. 9.2 and Prop. 9.12 with the `log[x]` paragraph, lines 2785–2798 and 3031–3052; Fontaine94 Thm 5.3.7, lines 1336–1362), none shared: the kernel proof is a residue count where Colmez divides by `t`. Largest share Brinon–Conrad, 31 citing lines, text not available. No layer added, removed or reordered, so contents not compared.

Research link: §§5.7 and 7.5 are the `B_cris^+` forms of Colmez's eigenspace statements for `B_max^+` (Colmez 2002, Prop. 9.2 and 9.12) and of Fontaine's sequence for `Fil^r B_cris^+` (Fontaine 1994, Thm 5.3.7); ProetaleCohomologyOfPAdicCurvesAndTowers uses them for period spaces over `C`. Rests on the README and the two texts read.

## Deferred findings

- D01 — stands

## Not verifiable

- Brinon–Conrad, CMI notes: no text in the sources cache; the change cites nothing from them.
- The other targets of the seeded sample (§§0.1, 0.4, 0.5, 1.3, 1.6, 1.8, 2.1, 2.2, 2.6, 3.1, 3.3, 5.2, 6.2) lie in untouched text the change does not affect and were not reopened.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Brinon–Conrad's CMI notes (31 citing lines in `TauCetiRoadmap/PadicPeriodRings/README.md`), was not read. The changed passages cite no source and add no layer.
