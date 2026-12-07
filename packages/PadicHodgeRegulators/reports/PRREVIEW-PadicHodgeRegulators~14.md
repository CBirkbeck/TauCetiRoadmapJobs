# Review of PadicHodgeRegulators (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `ffd6ddd`. The change rewrites twelve citations of PadicPeriodRings to that roadmap's new section numbers and alters no statement, heading or Lean declaration; each new citation was resolved against the PadicPeriodRings README at this head and names sections that state what the citing sentence uses, so the folder is accepted with no finding. There is one small correction (the order against the open pull requests that also change this README is not stated) and one format note; nothing new is left for a human to decide beyond the standing point that Kato1993 and BK1990 could not be read.

## Previous findings

The previous report (of another pull request's head `c810a4c`) had no finding; its remarks C01, N01 and N02 were recorded there as repaired, and the text they concern (the suppliers PerfectoidTowers §P9.0 and DerivedModuleAlgebra §1.T.1 in the *Needs* line of §1.0 and in the supplier contracts; "Locators use the printed pagination" in the Kato1993 entry) is unchanged at this head.

## C01 — The description names the open pull requests that also change this README but not which is rebased on which

Five open pull requests of another author change `TauCetiRoadmap/PadicHodgeRegulators/README.md` in the same citation lines and do not merge with this head (the citation-id revisions "Cite sections by ids that resolve" and "Roadmaps: cite sections by the ids their headings carry, tree-wide", and the two sectioning revisions). The description says "their changes are not included here", which tells a reader the overlap exists but not what happens to these twelve lines when one of them merges first: whichever lands second must redo the PadicPeriodRings citations in the numbering of this pull request. One sentence would settle it, for example "the citation and sectioning revisions are rebased on this pull request (or the reverse), and the PadicPeriodRings citations then use the layer numbering introduced here".

## N01 — "PadicPeriodRings §§2.1–2.8's general-base Tate–Sen calculation" in §1.4 (line 198) is §2.8

The calculation used there (`H⁰` and `H¹` of `C_K(i)` on the general base) is the statement of PadicPeriodRings §2.8; §§2.1–2.7 are its inputs. Likewise the *Needs* ranges "§§5.1–5.6" in §§0.1, 1.0–1.2 and 1.4 take in the maximal period rings of §§5.2–5.4, which Layer 1 does not use. The ranges are a faithful translation of the former "§2" and "§4.1" and are not wrong; narrowing them to §2.8 and §§5.1, 5.5–5.6 would let an implementer of Layer 1 start earlier.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| Supplier contract (line 2535): fundamental sequence `0→ℚₚ→B_e→B_dR/B_dR⁺→0`, `B_e=B_cris^{φ=1}`, now cited from PadicPeriodRings §7.4 | general base; K=Frac W(𝔽_p(s)^perf) | §7.4 (supplier README line 703) states exactly this sequence, all perfect residue fields; its Check: kernel is ℚₚ, not K₀ | Citation resolves; formerly §4.3, same statement |
| Twisted sequence `0→ℚₚ(r)→FilʳB_cris→B_cris→0`, arrow `p⁻ʳφ−1` (same paragraph) | r=0; r=1, x=t | r=0: kernel `Fil⁰B_cris^{φ=1}`=ℚₚ, agreeing with §7.4. r=1: `p⁻¹φ(t)−t = t−t = 0`, kernel contains ℚₚ·t=ℚₚ(1) | Consistent with φ(t)=pt (supplier §5.1) |
| §1.4 cup-product isomorphism `Fil⁰D_dR ≃ H¹(K,B_dR⁺⊗V)`, route via "§§2.1–2.8" | V=ℚₚ; V=ℚₚ(1) | V=ℚₚ: graded pieces C_K(i), i≥0; §2.8 gives H⁰=K, H¹=K·log χ at i=0, 0 otherwise: both sides K. V=ℚₚ(1): i≥1 only, both sides 0 | True; §2.8 supplies the general-base input (N01) |
| §0.1 conventions `t=log[ε]`, `g(t)=χ(g)t`, `φ(t)=pt`, `FilⁱB_dR=tⁱB_dR⁺`, *Needs* §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | ℚₚ(1); ℚₚ(2) | Supplier §3.3: `g(t)=χ(g)t`, `Filⁱ=tⁱB_dR⁺`, gr¹=C_K(1); §5.1: `φ(t)=pt`; §7.4 Check: ℚₚ(n) has period t⁻ⁿ, φ=p⁻ⁿ, jump −n. README: ℚₚ(2) has φ=p⁻² | Same convention on both sides |
| General-base convention (line 25): K complete discretely valued, perfect residue field, no finiteness | completion of ℚₚ^ur; ramified finite K | Supplier Layer 2 title and §§2.1, 2.8, 7.4: arbitrary perfect residue field; §7.1: `B_dR^{G_K}=K`, `B_cris^{G_K}=K₀` | Same generality; formerly "§§2–4" |
| Scope paragraph (line 2449) and contract (line 2469): PadicPeriodRings owns B_cris, B_dR, B_e, D_cris, D_dR | — | §§3.1 (B_dR), 5.1 (B_cris), 6.1 (D_cris, D_dR as invariants), 7.4 (`B_cris^{φ=1}`) at the supplier's head | Each object found in the cited range |
| §1.3 `log_BK∘κ=log_p` on units (sample; cites §§1.1–1.2 whose *Needs* changed) | u=1+p; u Teichmüller | HK2011 Remark 1.3.3 (HK2011 line 352): `exp_BK∘log_p=∂`. 1+p: log(1+p)≠0; ω: log_p ω=0 and κ(ω) torsion, 0 rationally | Locator supports it |
| §1.7 Shapiro and rational descent (sample) | F=K | Rubin2000 App. B Cor. 5.2 (line 6854, printed p. 157) and Cor. 5.3(ii) (line 6866, pp. 157–158); F=K gives the identity | Locators and pages agree |

- Source locators checked against the text: 3 (HK2011 Remark 1.3.3; Rubin2000 Appendix B Corollaries 5.2 and 5.3(ii)). The other seeded targets (§§3.4, 5.3–5.5, 7.4, 7.7, 7.10, 8.9, 8.17, 9.9, 9.10, 9.17, 9.23) lie in untouched text that cites no changed passage; the README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: 12 PadicPeriodRings citations (README lines 25, 51, 65, 77, 99, 133, 156, 198, 220, 2449, 2469, 2535) against the supplier's headings §§2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4, all present; no citation in the old numbering remains. NoncommutativeAndEquivariantIwasawa §F.6 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5, cited beside them, still exist under those ids at this head.
- Record: 10 layers at the merge base, none removed, retitled or added; no heading changed; `Suggested.lean` unchanged.
- Library declarations opened: none new (no Lean change; signatures as at the merge base).
- Automatic checks at this head: all pass. Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean` exits with `sorry` warnings at lines 48, 86, 107 only.
- Dependency check: `depcheck: 51 roadmaps, 253 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings is on `main` and earlier in the merge order. Changes outside the listed roadmap folders: none.
- Title and description against the head: the description's "updates the affected citations across the roadmaps" covers this folder's change; no sentence contradicted; see C01 for the order.
- Downstream use: not repeated (a review of the change; no statement altered).

Overlap check: read ColemanIntegration, PadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology; nothing shared. The change adds no object; the period rings, functors and fundamental sequence stay owned by PadicPeriodRings and cited. No id dropped, no second copy; conflicting heads as in C01.

Source independence: changed passages only; 12 changed citation lines compared with 0 sources (they are section numbers of another roadmap and contain no source wording), plus 2 sampled passages (§§1.3, 1.7) compared with 2 sources (HK2011, Rubin2000), none shared; largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared again.

Research link: The Bloch–Kato maps (Bloch–Kato 1990; Kato 1993, 2004 on the general base) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator and Coleman maps of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II, cited in §§1.0 and 1.4: paywalled, not in the sources cache; untouched by this change.
- BK1990: cited by locator only, as settled.

## Source issues

- none

## For the human reviewers

- Licence / not tested: the Kato1993 locators in §§1.0 and 1.4 (untouched by this change) rest on a text that is paywalled and was not read in this review.
