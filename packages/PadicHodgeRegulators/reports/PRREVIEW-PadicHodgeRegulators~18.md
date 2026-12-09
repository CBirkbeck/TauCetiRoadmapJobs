# Review of PadicHodgeRegulators (pull request #4880 at e0cd262)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 94 changed lines since `a7c9b7b`. Checked: every changed passage (§§1.0, 1.1, 1.2, 1.4, 1.7, the *Needs* of §7.7, the Layer 7 dependencies, the ownership paragraph and two supplier contracts) against the suppliers at this head, with the dual exponential and its trace compatibility recomputed on `V=ℚₚ`. The mathematics of the changed statements is sound, but moving the dual exponential, its adjunction and the annihilator theorem out of NoncommutativeAndEquivariantIwasawa §F.6 into §§1.4 and 1.6 here leaves the two roadmaps supplying each other (one finding, P2). There are three small corrections and two format notes, none blocking; a human has the unread Kato1993 to weigh.

## R01 (P2) — After this change PadicHodgeRegulators and NoncommutativeAndEquivariantIwasawa each cite the other as a supplier

A roadmap has one direction of supply, and NoncommutativeAndEquivariantIwasawa precedes this roadmap in the merge order, so an implementer of its §7.15 is now sent to a later roadmap whose own §1.6 waits on §F.6.

At the merge base, §F.6's finite-complex paragraph proved "the exponential/dual-exponential adjunction and compatibility with duality; the finite subspaces for `V` and `V*(1)` are exact annihilators", and NoncommutativeAndEquivariantIwasawa did not name PadicHodgeRegulators anywhere (0 occurrences in its README on `main`). At this head that paragraph reads "Its adjunction with the exponential and the annihilator theorem … use finite local Tate duality (PadicHodgeRegulators §§1.4 and 1.6)", and the *Needs* line of its §7.15 gains "PadicHodgeRegulators §1.6 (finite-condition annihilators)"; step 2 of §7.15 uses the sequence `0→H¹_f(V)→H¹(V)→H¹_f(V*(1))*→0`, which is that theorem. In the other direction this README's §§1.0, 1.1, 1.6 and 7.7 (*Needs* lines 82, 111, 238, 1263) and its supplier contract consume §F.6. The dependency check does not show the edge because it reads the other roadmap from `main`.

The smallest repair keeps the finite-`K` annihilator theorem where §7.15 can reach it without this roadmap: restore that sentence to §F.6 (finite `K/ℚₚ`, from §F.3's local duality and its own finite complex, as on `main`), drop "PadicHodgeRegulators §1.6" from §7.15's *Needs*, and let §1.6 here cite §F.6 for `H¹_f(V*(1))=H¹_f(V)^⊥` while keeping its own `e`/`g` statements. If the proof of the annihilator theorem is meant to go through the adjunction of §1.4, then the general-base definition of exp* and the adjunction belong in §F.6 as well, and §1.4 cites them; either way only one of the two roadmaps names the other.

## C01 — The ownership paragraph still says §§1.0–1.4 and 1.7 own the general-base extension and the agreement with the supplied finite-field maps

In "Scope and ownership" (line 2437) the sentences "Their finite-local-field constructions are consumed here. Sections 1.0–1.4 and 1.7 own the extension to complete discretely valued bases with arbitrary perfect residue field, the cup-product construction of exp*, and agreement with the supplied maps on finite K/ℚₚ" describe the text on `main`. At this head §1.0 begins "Use NoncommutativeAndEquivariantIwasawa §F.6's general-base fundamental, pullback and crystalline companion sequences", §F.6 says it "owns this general period-boundary construction", and no section proves an agreement on finite `K` any more (the maps are the same maps). A reader of the scope would look here for the continuous sections. The paragraph would be right as: §F.6 supplies the period boundaries, `H¹_e`, `H¹_f` and the exponential on the general base; this roadmap owns `H¹_g`, the exact sequences of §1.2, the cup-product definition of exp* (§1.4) and the trace compatibilities of §1.7.

## C02 — The subspace `H¹_e` is called blochKatoHe in three bullets and blochKatoE in three others

The change renames it in §§1.1–1.2 (lines 99, 102, 127) to the supplier's name, while §1.3 (lines 155, 157) and line 330 keep blochKatoE, so the logarithm of §1.3 appears to be defined on a different subspace from the range of the exponential of §1.2. Use the supplier's name in all six places.

## C03 — "Let `K` be a p-adic field" in §1.4 uses a term this README does not define and elsewhere uses for finite extensions of ℚₚ

The paragraph headed "Definition on the general base" (line 176) means the general base of the Conventions (complete, discretely valued, characteristic zero, perfect residue field); "p-adic field" has that meaning in §F.6 of the supplier, but not here: the Conventions never define it and line 580 uses "p-adic fields" for factors of finite étale ℚₚ-algebras. Write "Let K be a general base as above", as §§1.1, 1.2 and 1.7 do.

## N01 — Two *Needs* lines no longer list what their sections use

§1.1 keeps "The integral and torsion comparisons with SelmerIwasawaCohomology §4.9" while its *Needs* line (111) drops §4.9; §1.4's adjunction "uses finite local Tate duality" but its *Needs* line (202) names only ArithmeticGaloisDuality §R02.1.2 (continuous cochains), and §1.7's projection formula for cup products is not on its line either. Naming the sections would keep the lines complete.

## N02 — Untouched text: the conventions, the ownership paragraph and the supplier contract list PadicPeriodRings §§5.1–5.6 while every *Needs* line cites §§5.1, 5.5–5.6

Carried over from the previous review (README lines 25, 2437, 2457); the range is not wrong, only wider than what the layers use.

## Previous findings

The previous report (of `dbc05b1`, on another pull request) had no finding. Its one remark, the format note on the §§5.1–5.6 range, is not repaired; it lies in text this change does not affect and is N02 above.

## Verified sound

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| §1.0: `im ∂_V=H¹_e` for all `V`; `ι_V` bijective for de Rham `V` (now consumed from §F.6) | `V=ℚₚ`; `V=ℚₚ(1)`, `K=ℚₚ`; supplier's non-de Rham extension of `ℚₚ(1)` by `ℚₚ` | `V=ℚₚ`: `t_V=0`, `Q_V=0`, `H¹_e=0`. `ℚₚ(1)`: `t_V` dim 1, `D_cris^{φ=1}=0`, `H¹_e` dim 1. Non-de Rham: `exp=0`, `H¹_e≠0` | True; §F.6 at this head states each clause on the general base |
| §1.1: `H¹_e⊆H¹_f⊆H¹_g`, kernels through `B_e⊂B_cris⊂B_dR` | `K=ℚₚ`, `V=ℚₚ` and `ℚₚ(1)` | `ℚₚ`: dims 0 ≤ 1 ≤ 1 of 2. `ℚₚ(1)`: 1 ≤ 1 ≤ 2 of 2 | True; names agree with §F.6 (see C02) |
| §1.4: `dualExp(y)` is the unique `x∈Fil⁰D_dR` with `[log χ]∪x=image(y)`; kernel `H¹_g` | `K=ℚₚ`, `V=ℚₚ`: `y=log χ`, `y` unramified; `V=ℚₚ(1)` | `log χ↦1`; unramified `↦0` (dies in `H¹(K,ℂₚ)`); kernel dim 1 = `H¹_g`. `ℚₚ(1)`: `Fil⁰D_dR=0`, map 0, `H¹_g=H¹` dim 2 | True; equivalent to the composite definition since `c⁺` is bijective |
| §1.4: kernel equals `H¹_g` needs `H¹(B_dR⁺⊗V)→H¹(B_dR⊗V)` injective | de Rham `V`, via `c⁺`, `c` | `c∘incl=incl∘c⁺` on `Fil⁰D_dR⊂D_dR`; both cup maps bijective, inclusion injective | True; stated ("compatibility with the plus map") |
| §1.7 addition: `Tr_{L/K}∘exp*_L=exp*_K∘cor_{L/K}` by the projection formula | `K=ℚₚ`, `L` unramified quadratic, `V=ℚₚ`, `y=log χ_L` | Left: `Tr(1)=2`. Right: `cor(res log χ_K)=2·log χ_K`, `exp*_K=2` | True; `res(log χ_K)=log χ_L`, `cor(res a∪x)=a∪Tr x` |
| §7.7 *Needs*: `D_pst` from §F.6.4 | heading and body of §F.6.4 at this head | defines `D_st,E`, `D_pst=colim_E`, semilinear descent, tower comparisons | Resolves |
| R01: mutual supply | both READMEs at head and on `main` | `main`: 0 mentions of this roadmap in the supplier; head: §F.6 prose and §7.15 *Needs* cite §§1.4, 1.6; this README names that roadmap on 15 lines | Finding |

- Cross-roadmap citations resolved (changed lines): NoncommutativeAndEquivariantIwasawa §F.6, §F.6.4 (present, subjects as cited); FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5 (headings present); PhiGammaModulesAndIwasawaCohomology §5.7 (reexports §F.6 with the names blochKatoHe, blochKatoExp); DerivedModuleAlgebra §1.1 "Derived limits of towers" on `main` (names `TauCeti.ComplexTower` and maps old §1.T.1 there); PadicPeriodRings §2.8 as before.
- Library declarations opened: `TauCeti.ComplexTower` Milnor files under `TauCeti/Algebra/Category/ModuleCat/Tower/Milnor/` (`Basic`, `Naturality`, `Subsequence`) exist at the pin.
- Source locators checked against the text: 0. No target of the seeded sample (2.3, 5.2, 5.4, 5.5, 6.1, 6.3, 6.4, 7.1, 7.3, 8.7, 9.3, 9.16, 9.29, 9.31, 9.33) lies in a changed or affected passage; the README flags no locator as unverified.
- Record: 10 layers at the merge base, none removed, retitled or added; no heading changed. §1.0 keeps its id, subject and statements (`im ∂_V=H¹_e`, bijectivity of `ι_V`, the signs); its construction targets are now §F.6's in the same pull request. `Suggested.lean` unchanged.
- Automatic checks at this head: all pass. Elaboration of `TauCetiRoadmap/PadicHodgeRegulators/Suggested.lean`: `sorry` warnings at lines 48, 86, 107 only. No `#check @name` comparison was needed (no Lean change).
- Dependency check output: `depcheck: 36 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line (it reads the other roadmaps from `main`, hence R01 is not in it).
- Title and description against the head: "Keep a single construction of the ordinary Bloch–Kato exponential … in NoncommutativeAndEquivariantIwasawa §F.6", "PadicHodgeRegulators §1.4 defines the dual exponential on the same general base …", "Its adjunction … is a theorem over finite extensions of ℚ_p" and "Compatibility with finite relative trace uses the cup-product projection formula" each agree with §§1.0, 1.4, 1.7 at this head; no heading or declaration of this folder is removed, so nothing is left unstated.
- Downstream use: not repeated (review of a change; no headline statement altered).

Overlap check: read NoncommutativeAndEquivariantIwasawa §F.6 (head), PhiGammaModulesAndIwasawaCohomology §5.7 (head), PadicHodgeTheory and ColemanIntegration (searched for the dual exponential: none); the general-base period boundary and exponential are owned by NoncommutativeAndEquivariantIwasawa §F.6 and consumed here (C01); the dual exponential, adjunction and annihilator theorem are owned here and cited back by §F.6 and §7.15 (R01). The eight other open pull requests whose heads conflict in this README are large tree-wide revisions; one is rebased on the other before either merges, and this description names no order.

Source independence: changed passages only; 0 passages compared with 0 sources, since the changed passages cite only Kato1993 and Kato2004 (not in the cache, not read) and BK1990 (cited by locator); largest share LLZ2011 as counted in earlier reviews; no layer added, removed or reordered, contents not compared.

Research link: The Bloch–Kato exponential and Kato's dual exponential (Bloch–Kato 1990; Kato 1993, 2004) feed the K₃ regulator comparison of Huber–Kings 2011 and Besser–de Jeu 2003, used by Garoufalidis–Scholze–Wheeler–Zagier 2024, and the Perrin-Riou regulator of Lei–Loeffler–Zerbes 2011; README summary and sources.

## Not verifiable

- Kato1993 (Lecture Notes in Math. 1553), Chapter II, Proposition 1.2.3, Definition 1.2.4, §§1.2.5–1.2.7, cited by the changed §1.4: paywalled, not in the sources cache.
- Kato2004 §§9.1–9.3, cited by §1.4: not in the sources cache.
- BK1990: cited by locator only, as settled.

## Source issues

- none

## For the human reviewers

- Not tested: the changed §1.4 rests on Kato1993, Chapter II, §1.2 (cup-product isomorphism over a perfect residue field); that text is paywalled and was not read, so the general-base claim was checked by computation on `V=ℚₚ`, `ℚₚ(1)` only.
