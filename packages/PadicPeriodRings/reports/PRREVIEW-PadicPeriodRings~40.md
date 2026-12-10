# Review of PadicPeriodRings (pull request #5289 at e8a2a56)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 51 changed lines since `e63e000`. Checked: the two new units §5.7 and §7.5, every statement and proof step recomputed, `p=2` included; the new paragraph of Scope and ownership; the new Tau Ceti supplier row, each name opened at the pin; and the supplier citations. The mathematics holds. One finding (P2): PadicHodgeTheory §0.5 on `main` still builds the Teichmüller logarithm series on `1+m_{C^♭}` with the same laws that §5.7 now owns, so the object has two owners. There are four small corrections, two of them in untouched text, and no format notes. One point is left for the human reviewers: the source cited most was not read.

## R01 (P2) — After this change, the Teichmüller logarithm series on `1+m_{C^♭}` and its laws have two owners on `main`: §5.7 here and PadicHodgeTheory §0.5

As things stand, someone implementing PadicHodgeTheory §0.5 is told to build and prove again, for `C=C_K`, the series and laws that §5.7 now states for every `C`. The library would then get two constructions of one object.

PadicHodgeTheory §0.5 on `main` (`TauCetiRoadmap/PadicHodgeTheory/README.md`, line 199) asks to "Construct the additive-valued multiplicative logarithm `λ` on `(O_C^♭)ˣ`: the convergent `log[x]` series on `1+𝔪`". It then asks to prove `λ(xy)=λx+λy`, `φλ=pλ` and `λ(ε^a)=at`. On `1+m_{C^♭}` these are exactly §5.7's series, its additivity, `φ(log[x])=p·log[x]` and `log[ε]=t`. This pull request does not change PadicHodgeTheory. The closing paragraph of §5.7 and the description ("Statements now made twice") both record the overlap, but the second construction stays in place.

Ownership belongs here, since PadicPeriodRings comes earlier in the order of suppliers. The missing piece is the citation from the other side. The smallest repair, in this pull request: reword that sentence of PadicHodgeTheory §0.5 so that it takes four things from PadicPeriodRings §5.7: the series on `1+m`, its additivity, its Frobenius scaling and its value `t` at `ε`. §0.5 would then construct only the extension by zero on the Teichmüller lifts of `k̄^×`, with its Galois and de Rham properties. Add §5.7 to the supplier citations of that section.

## C01 — The *Needs:* lines of §§5.7 and 7.5 credit Mathlib with logarithm and exponential properties that only Tau Ceti proves, and §5.7's line also omits two Mathlib inputs of its route

§5.7 derives `θ(log[x])=log(x^♯)` from `log(z^{p^m})=p^m·log z` on all of `1+m_C`. The surjectivity in §7.5 uses `log(exp y)=y` for `|y|<|p|^{1/(p−1)}` and `log(z^{p^N})=p^N·log z`. Both *Needs:* lines (lines 693 and 881) attribute these to "Mathlib nonarchimedean … logarithm series". At the Mathlib pin only the definitions `NormedSpace.log` and `NormedSpace.exp` exist. The product law on the whole open disc is in Tau Ceti: `NormedSpace.log_mul_of_norm_sub_one_lt_one` and `NormedSpace.log_pow_of_norm_sub_one_lt_one`, in `TauCeti.Analysis.Normed.Algebra.Logarithm.Ultrametric`. So is the inverse law on the small disc: `TauCeti.log_exp_of_norm_lt`, in `TauCeti.NumberTheory.Padics.Exp.Disc`.

The construction of a section `s` in §5.7 also uses Hensel's lemma in `O_{C^♭}` and a transcendence basis of `k_C`. These are Mathlib's `IsAdicComplete.henselianRing` and `exists_isTranscendenceBasis`, and the line lists neither. The repair: name these declarations in the two lines, and the Tau Ceti ones in the new Tau Ceti row.

## C02 — The supplier table now lists Tau Ceti twice, "pinned at `2fd255d…`" and "revision `f98bd9c…`", but `f98bd9c` is the pin

`lake-manifest.json` pins Tau Ceti at `f98bd9c` and Mathlib at `9a422c5`, on `main` and at this head. Two older passages say otherwise: the Tau Ceti row "pinned at `2fd255d…`" and §5.2's sentence calling `f98bd9c` "later than the dependency pin". A reader of them would take the declarations of the new row (consumed by §§5.7 and 7.5) to be missing at the pin, yet every one of them is there.

Writing "pinned at `f98bd9c…`" in the new row would settle it. The older Tau Ceti and Mathlib rows (the latter says `1b1ccf4`) and the §5.2 sentence are untouched text and could be updated in the same or a separate pull request.

## C03 — Untouched text: §6.2, *Source* line (line 724), still calls the consumer's realization comparisons finite-`K`

The line says "the consumer's finite-`K` realization comparisons are separate targets". Scope and ownership, however, says that FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5 and R07.3.0 supply these interfaces over the general base, and that roadmap's §R07.3.0 is stated on the general base. Dropping "finite-`K`" would align the two. The previous review raised this point; it is not repaired, and it lies outside this change.

## C04 — Untouched text: References give the wrong page range for Fontaine's *Le corps des périodes p-adiques*

The exposé occupies pp. 59–101 of Astérisque 223, as the Numdam header of the cited copy states, not 59–111. Pages 103–111 are Colmez's appendix, which is listed separately.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §5.7: some `m` has `|(x^♯)^{p^m}−1|≤|p|` | `p=3`, `x=ε^{1/3}`; `p=2`, `x=ε^{1/2}`; `|x^♯−1|=|p|^{1/2}` | `|ζ_3−1|=|3|^{1/2}>|3|`, `m=1` gives `0`; `|−1−1|=|2|`, `m=0`; at `m=1` the bound `max(|p|^{3/2},|p|^{p/2})≤|p|` | true; the Check's "odd `p`" is right | none |
| §5.7: `z_m∈J`, the series, independence of `m` | `θ(z_m)∈pO_C`; Tau Ceti `pdIdeal` | `pdIdeal` is spanned by the `γ_{n+1}(ξ)` and `p` (`J₀+pD`); `logOneAdd_eq_nsmul` at `n=p`: `p^{−m−1}·p·log=p^{−m}·log` | true | none |
| §5.7: `φ(log[x])=p·log[x]`, `θ(log[x])=log(x^♯)`, `log[ε]=t` | `x^♯=1+p` (`p` odd); `x=ε` | `φ(z_m)=z_{m+1}`; `θ` of the series is `Σ(−1)^{n−1}w^n/n=log(1+w)=p^m·log x^♯`; `ε^♯=1` gives `m=0`, §4.3's `t` | true | none |
| §5.7: `θ_0` and `θ_0∘φ=σ∘θ_0` | `ξ_cyc`; `[p^♭]−p`; `t` | `W(r)(ξ_cyc)=p`; `θ_0(ξ)=−p`, `θ_0([p^♭])=0`; `θ_0(z_m)=1−1=0`, so `θ_0(t)=0`; `W(r)∘φ=σ∘W(r)` | true; Check 1 right | none |
| §5.7: sections `s` | `k_C=𝔽̄_2`, order-3 element; `k_C=` closure of `𝔽_p(T)` | `X³−1` separable mod 2, unique lift of each root; `T̃` and `T̃+a` both extend to sections | existence, uniqueness and Check 4 right | none |
| §5.7: `B_st^+`, `N`, `ev_0` | `u`, `u²`, `b∈B_cris^+` | `N(φ(u²))=N(p²u²)=−2p²u=pφ(N(u²))`; `N(Σb_ku^k)=0` forces `kb_k=0`, so `b_k=0` | true; Check 3 right | none |
| §7.5(1): `(B_cris^+)^{φ=1}=ℚ_p` | `p=2`, `ξ̄=ε^{1/2}−1`; `p=3`, `ã=−(1+w)` | `a²=a` in `S/ξ̄` gives `a∈𝔽_2`; `(1+w)²−1=w(2+w)`, `2+w` a unit, so `w∈ξ̄S` | true | none |
| §7.5(2): `φ=p^{−m}` eigenspace is zero | `m=1`; `m=0` | `y=pφ(y)` gives `y∈⋂p^kA_cris=0`; at `m=0`, `y=1` is fixed | true; Check 2 right | none |
| §7.5(3): `θ` onto `C` | `p=2,c=1`; `p=3,c=1` | `p=2`: `N=2`, `|4|<|2|`; `p=3`: `|3|<|3|^{1/2}`, `N=1`; `log z=c` from `log(z^{p^N})=p^N·log z` | true; Check 4 right | C01 |
| §7.5: `ker θ` on `φ=p` is `ℚ_p t` | `p=3`; `p=2` | `p=3`: `a_0∈{0,±a_0*}`, 3 residues; `p=2`: `α∈ϖS` or `α=1+β`, `β mod ϖ` unique, 2 residues; so `L=ℤ_pℓ` | true, every step recomputed | none |
| §7.5 Check 3 | `p` odd, `x^♯=1+p` | `v(p^n/n)=n−v_p(n)≥2` for `n≥2`, so `v(log(1+p))=1` | true | none |
| §7.5 Check 1 | `σ` on `W(k_C)` | fixed ring is the image of `padicConstants`, i.e. `ℤ_p` (`range_padicConstants`); `k_C≠𝔽_p` | true | none |
| §4.2 universal property used for `θ_0` (Fontaine94 Thm 2.2.1) | `E=W(k_C)`, `L=pW(k_C)` | `O_C` is `p`-adically complete with every element `x^p+py`; `γ_n(pa)=p^na^n/n!∈W(k_C)` | covers the use | none |
| R01: PadicHodgeTheory §0.5 against §5.7 | `C=C_K`, `x∈1+m` | both construct `Σ(−1)^{n−1}(n−1)!γ_n` and prove additivity, `φ=p`, value `t` at `ε` | two owners | R01 |
| C02: supplier rows | `lake-manifest.json` | Tau Ceti `f98bd9c`, Mathlib `9a422c5`; rows say `2fd255d`, `1b1ccf4` | stale pins beside the new row | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.7 | PerfectoidSpaces §P1.6 | yes, on `main` | functorial tilting; no step visibly uses it | harmless |
| §5.7 | PerfectoidSpaces §P1.16 | yes | primitive degree-one elements | — |
| §5.7 | PerfectoidSpaces §P1.17 | yes | `θ([x])=x^♯`, `θ mod p` | — |
| §5.7 | PerfectoidSpaces §P1.18 | yes | `ker θ` principal, generated by any primitive element | `ξ_cyc` generates |
| §7.5 | PerfectoidSpaces §P1.17 | yes | `θ mod p` is `x↦x^♯ mod p` | used for evaluation at `x=1` |
| §7.5 | PerfectoidSpaces §P1.18 | yes | (c): a primitive element of `ker θ` generates it | `[ϖ]−p=κξ` |
| §5.7 (prose) | PadicHodgeTheory §0.5 | yes, line 199 on `main` | not a supplier; description accurate | R01 |
| §7.5 (prose) | VectorBundlesAndIsocrystals, *The fundamental untilt sequence and degree-one divisors* | yes | not a supplier; the sheaf sequence on `X_S`, as described | — |
| Scope | ProetaleCohomologyOfPAdicCurvesAndTowers §§1.2–1.4, 3.2–3.3 | yes, at this head | consumer; its contract line names §§5.7 and 7.5 and keeps the rest | — |

- Previous review (of another pull request, at `e0cd262`): no findings; its single small correction is not repaired and lies in untouched text, carried here as C03.
- Source locators checked against the text: 2 (§4.2's Fontaine94 Theorem 2.2.1, pp. 76–77, and §§2.3.1–2.3.4, pp. 78–79, Fontaine94 lines 537–631). Passages compared for wording: Colmez02 Prop. 9.2 (p. 65, lines 2785–2798), Prop. 9.12 and the `log[x]` paragraph (pp. 69–70, lines 3030–3052), Fontaine94 Thm. 5.3.7 (p. 100, lines 1336–1385). The new units cite no locator.
- Library declarations opened at the pins: 32. Of these, 25 are Tau Ceti names cited by the new text: the 21 of the two *Needs:* lines, plus `AMax`, `BMaxPlus` and `frobeniusToBCrisPlus` from §7.5's proof and `range_padicConstants` from its Check. Five more Tau Ceti declarations were opened: `toAMax`, `pdIdeal`, `NormedSpace.log_mul_of_norm_sub_one_lt_one`, `NormedSpace.log_pow_of_norm_sub_one_lt_one` and `TauCeti.log_exp_of_norm_lt`. Two are Mathlib's: `IsAdicComplete.henselianRing` and `exists_isTranscendenceBasis`. Every cited name exists at Tau Ceti `f98bd9c` under the namespace written.
- Cross-roadmap citations resolved: 9 (table above), plus VectorBundlesAndIsocrystalsPartII §4.13 and ShortGRH/CrystallineRepresentationsAndKisinModules read for ownership.
- Dependency check: `depcheck: 30 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else; no `set_option`. The file is unchanged against `main`, so the one-tactic probe and the `#check` signature comparison were not rerun.
- README at the merge base against the head: 8 layers, none removed, retitled or added; 2 headings added (§§5.7, 7.5), 0 lines deleted; no Lean declaration added or removed.
- Files changed outside the folder: none beyond the eighteen other roadmap folders of this pull request.

Overlap check: read PadicHodgeTheory, ShortGRH/CrystallineRepresentationsAndKisinModules and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The Teichmüller logarithm series on `1+m_{C^♭}` is shared with PadicHodgeTheory §0.5; its owner should be PadicPeriodRings §5.7, which is earlier (R01). The `B_cris^+` eigenspaces are used, not owned, by VectorBundlesAndIsocrystalsPartII §4.13 and ProetaleCohomologyOfPAdicCurvesAndTowers. Nothing else is shared. None of the 32 open sibling roadmaps mentions these objects.

Source independence: changed passages only; 6 passages compared with 2 sources (Colmez02 §9, Fontaine94 §§2.2–2.3, 5.3), none shared. The new proofs use routes of their own (residue counts in `A_max/p`, `p^N`-th roots), in English against French texts. Largest share is Brinon–Conrad, 26 citations, whose text was not available. No layer was added, removed or reordered, so the table of contents was not compared.

Research link: §§5.7 and 7.5 are the `B_cris^+` forms of Colmez's eigenspace results for `B_max^+` (Colmez 2002, Prop. 9.2 and 9.12) and of Fontaine's `Fil^r B_cris^+` sequence (Fontaine 1994, Thm 5.3.7). They feed the period spaces over `C` in ProetaleCohomologyOfPAdicCurvesAndTowers (Colmez–Nizioł). This rests on the README sources and the texts read.

## Not verifiable

- Brinon–Conrad, CMI notes: no extraction in the sources cache; the change cites nothing from them.
- §4.2's Stacks Project tags 07H7–07HC, Bhatt Prop. 9.9 and BMS Def. 3.22(i): not opened, since they lie in untouched text this change does not affect.

Automatic checks set aside as false positives: the word "catalogue" in the DerivedModuleAlgebra row of the supplier table is a verb describing that roadmap's contracts, not a process word. Five names in §5.7's *Needs:* line and the new supplier row (the Witt Frobenius's divided-power and continuity lemmas and three lemmas of the envelope logarithm) were read as this roadmap's proposed declarations; they are declarations of the pinned Tau Ceti.

## Source issues

- none

## For the human reviewers

- Not tested: the source cited most, Brinon–Conrad's CMI notes (26 citations in `TauCetiRoadmap/PadicPeriodRings/README.md`), was not read. The changed passages cite no source and add no layer.
