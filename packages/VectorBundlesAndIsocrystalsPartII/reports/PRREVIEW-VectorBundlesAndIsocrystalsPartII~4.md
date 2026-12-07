# Review of VectorBundlesAndIsocrystalsPartII (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 46 changed lines since `ffd6ddd`. The change renumbers this roadmap's citations of PadicPeriodRings to that roadmap's new sections; every renumbered citation was read against PadicPeriodRings at this head, and each cited fact (the completed field, the twist invariants, the de Rham ring and `t`, the fixed constant embedding, the crystalline carriers, the fundamental sequence) is in a section the new citation names. No statement, hypothesis, layer or Lean declaration changes, and there is no finding. Two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — Sixteen `*Needs:*` and Dependencies lines now cite PadicPeriodRings §§6.1–6.3, the invariant functors `D_cris`, `D_st`, `D_dR`, which this roadmap never uses

An implementer reading "*Needs:* … PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" under §3.5 is told that a lemma about a power series `f ∈ O_C{Y, Z}` waits on the maximal and semistable period rings, the period functors and the fundamental exact sequence. The former "§§4.1–4.3" was replaced uniformly by that list (README lines 85, 158, 170, 220, 259, 358, 466, 512, 522, 593, 628, 657, 867, 924, 1033, 1134). PadicPeriodRings §§6.1–6.3 at this head define the invariant modules `D_cris(V)`, `D_st(V)`, `D_dR(V)` and their comparison maps; this README mentions none of them, nor `B_st` or `B_max`, and its own supplier contract (line 1206) lists "Layers 2–3 and §§5.1–5.6, 7.1–7.4" with no Layer 6. The statement and route of §3.5 use only `O_C` and the binomial valuation, so nothing of PadicPeriodRings.

The smallest change: drop "6.1–6.3" from these lines and from the scope bullet (line 1150), so that they agree with the supplier contract. The new numbering would also let each line name what it uses (for instance §§3.1–3.3 for `B_m` in §2.7 and §6.1; §§5.1 and 7.4 for `U_d` and the fundamental sequence in §4.13; nothing for §3.5), but that is an offer, not a requirement.

## C02 — The description's sentence that dependencies were narrowed does not hold for this folder

The description says of the edited consumer READMEs: "narrowed dependencies to the sections actually consumed". In this folder the old range was translated section for section into the whole of the new Layers 3, 5, 6 and 7 at every occurrence (C01); only the supplier-contract paragraph is narrower than before (§2.8 for the twist invariants, §§3.1 and 7.1 for the constant embedding). Either narrow the lines as in C01, or say in the description that the citations of VectorBundlesAndIsocrystalsPartII were renumbered without narrowing.

## N01 — "Fontaine03 §§2.1, p. 296" and "its §§2.3, p. 306" (proof route of §1.3, line 257)

The renumbering turned two single-section locators into "§§"; they were "§2.1" and "§2.3" and should be again.

## N02 — The `*Needs:*` line of §0.8 (line 170) lists PadicPeriodRings §§3.1–3.3 twice

"PadicPeriodRings §§3.1–3.3; PadicPeriodRings §§2.1–2.8; PadicPeriodRings §§3.1–3.3, …": the first item repeats the third. One list in section order would read better.

## Verified sound

Previous findings: the previous report (of d2f7530, under another pull request) had none; nothing to repair.

The diff changes no statement; the rows are for statements the changed citations point at and for the statement C01 touches.

| Statement | Instances tried | Computed value | Comparison value | Result | Change |
| --- | --- | --- | --- | --- | --- |
| Conventions Check, `H⁰(G_K, ℂ_p(±1)) = 0`, now cited to PadicPeriodRings §§2.1–2.8 | K=ℚ_p, x∈K; p=2 with χ(g)=−1; finite L/K as base | χ(g)x=x with χ(g)≠1 gives x=0; p=2: 2x=0, x=0; L is again complete, discretely valued, perfect residue field | PadicPeriodRings §2.8 item 1: `H⁰(G_K, C(i)) = 0` for i≠0, any such K | Citation supplies the fact, also over every finite L/K as the contract says | none |
| Conventions, identification of the general-base completion with `ℂ_[p]`, now §§2.1–2.8 | K finite over ℚ_p; K=ℚ_p | PadicPeriodRings §2.1 identifies `C_K` with `PadicComplex` through the chosen embedding of K̄ | README: `C` is `PadicComplex p` for finite K | Agrees; §2.1 alone carries it | none |
| §0.8, fixed embedding `K → B_dR⁺` with `θ∘ι` the inclusion, now §§7.1–7.4 (contract: §§3.1, 7.1) | K=ℚ_p; K=ℚ_p(√p), e=2; K₀≠K | §3.1 builds it by Cohen inclusion on K₀ and Hensel lifting on K/K₀ (for √p: root of X²−p lifting √p∈C); §7.1 proves it G_K-fixed with composite K→C | README §0.8: G_K-fixed, θ-composite the inclusion | Both clauses are in the cited sections; §3.1 constructs, §7.1 proves fixedness | none |
| §1.3 route, "`χ` and `t`", now §§3.1–3.3, 5.1–5.6 | g(t) for t=log[ε] | §3.3: `g(t)=χ(g)t`, t a uniformizer, gr¹=C(1) | README: `γ(t′)=χ⁽¹⁾(γ)t′` after removing the finite character | Consistent sign of twist (positive); §3.3 suffices | none |
| §0.9 item 1, `Hom(C, C(j))` = K for j=0, 0 otherwise (Needs now §§2.1–2.8, 7.1–7.4) | j=0, f=mult. by c; j=1 | equivariance gives g(c)=c, c∈K; j=1: f(1)∈H⁰(G_K,C(1))=0 and f vanishes on dense K̄ | CN25 Proposition 2.14(i) (CN25 line 497) | Agrees with source and with §2.8 | none |
| §3.5 bounded denominators (C01) | p=2, f=YZ; general p, f=((Y+Z)^p−Y^p−Z^p)/p | cocycle sum for YZ: YZ−(X+Y)Z+X(Y+Z)−XY=0; u=X²/2, resp. X^p/p, in p⁻¹O_C{X}, not in O_C{X} | CN25 Lemma 4.13 (CN25 line 1155); bound p⁻¹ sharp | True; uses no period ring, so the PadicPeriodRings citation in its Needs is idle | C01 |
| Supplier contract, "fundamental period sequence" and "crystalline periods", now §§5.1–5.6, 7.1–7.4 | U_0=(B_cris⁺)^{φ=1} | §7.4: 0→ℚ_p→B_cris^{φ=1}→B_dR/B_dR⁺→0; §5.1: B_cris⁺, φ(t)=pt | README §4.13 uses U_d and the injection into B_(m+d) | Cited sections contain both | none |

- Cross-roadmap citations resolved at this head: all 40 citations of PadicPeriodRings in the README (§§1.1–1.2, 2.1–2.8, 2.8, 3.1, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1, 7.1–7.4, Layers 2–3), each against the heading and text of the section; PadicHodgeTheory §§0.3 and 4.4, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.2 and the VectorBundlesAndIsocrystals Layer 5 item titles still exist at this head. No citation of the old numbering (§1.5, bare §2, §§4.1–4.3) remains.
- Record: the head has the same layers (0–6), sections and items as the README at the merge base; the diff touches 23 lines, all citations; nothing removed, renumbered or reduced.
- Source locators checked: Fontaine03 Théorème A (Fontaine03 line 213), CN25 Proposition 2.13 and 2.14(i) (CN25 lines 492, 497), CN25 Lemma 4.13 (CN25 line 1155). The sampled targets 0.2, 0.9 and 2.7 fall in changed passages only through their `*Needs:*` lines; the other twelve fall in no changed passage.
- Dependency check: `depcheck: 53 roadmaps, 242 edges, 0 problem(s)`; no UPWARD or CYCLE line. The declared gap gap:G-HOM is unchanged; the acceptance is conditional on it as before.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` (unchanged by the pull request) elaborates with two `sorry` warnings (lines 62, 83) and nothing else; the three elaborated signatures have no lost binder.
- Changes outside the roadmap folders the pull request owns: none.
- Pull request text: the title and description are about PadicPeriodRings; for this folder they state a renumbering of citations with no Lean change, which the diff confirms, except the sentence of C02.

Overlap check: read PadicPeriodRings, PadicHodgeTheory, VectorBundlesAndIsocrystals (each at this head) and CstConjectureForDaggerVarieties (main); nothing shared. No other open pull request changes this roadmap and no cited id is dropped; ownership is unchanged by a citation renumbering.

Source independence: changed passages only; the 23 changed lines are section citations with no prose from a source, so 0 passages to compare; no layer added, removed or reordered, so the contents comparison of the earlier review (largest share CN25) stands: independent.

Research link: Layers 0–1 are Fontaine's theory of almost `C_p`-representations (Fontaine, 2003); Layers 2–6 are the Topological Vector Spaces, quasi-Banach–Colmez spaces and period-valued height of Colmez–Nizioł (2025), used for their `C_st`-conjecture; README Summary and sources Fontaine03, CN25.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
