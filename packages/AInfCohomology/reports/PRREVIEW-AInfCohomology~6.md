# Review of AInfCohomology (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 56 changed lines since `ffd6ddd`. The change renumbers this roadmap's citations of PadicPeriodRings to that roadmap's new sections and adds one sentence identifying `A_crys` with the PadicPeriodRings carrier; every renumbered citation was resolved against PadicPeriodRings at this head, and the new sentence against DerivedDeRhamCohomology §PD.7. One finding: four sentences still cite PadicPeriodRings by its old numbering, and at this head those numbers name sections on other subjects. There are one small correction and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — The supplier contract for PadicPeriodRings, and one proof route, still cite its old section numbers, which at this head name sections that do not contain what is attributed to them

An implementer reading the contract is sent to the wrong sections: the numbers resolve, but to different mathematics. In the PadicPeriodRings bullet of "From other roadmaps" (`TauCetiRoadmap/AInfCohomology/README.md`, lines 4330–4333) only the first line was renumbered. The rest reads "Section 3 supplies the principal `A_cris` envelope for general `C`. Sections 4.1–4.3 supply the general-base period rings, `A_cris → B_dR⁺`, `B_st`, invariant functors, regularity and the fixed embedding of `K`. Sections 1.5 and 4.1 identify Mathlib's `BDeRhamPlus` and `BDeRham` carriers." At this head of `TauCetiRoadmap/PadicPeriodRings/README.md`, Layer 3 is "De Rham period rings"; §§4.1–4.3 are the principal divided-power envelope and its completion, with no `B_st`, no invariant functor and no fixed-field statement; §1.5 is "Algebraic descent and exact trace preimages"; and the identification with Mathlib's carriers is in §3.1. The same holds in the route of *Comparison with rational period rings* (line 506): "use PadicPeriodRings §§3.1–3.3 for finite `K/ℚ_p` and §§3–4 for arbitrary perfect residue field", where "§§3–4" was the old envelope and general-base sections and now omits Layer 5, which holds the crystalline and semistable rings.

The smallest change, using the numbering the other 40-odd citations of this README already use: "Sections 4.1–4.3 supply the principal `A_cris` envelope for general `C`. Sections 5.1–5.6, 6.1–6.3 and 7.1–7.4 supply the general-base period rings, `A_cris → B_dR⁺`, `B_st`, invariant functors and regularity; §3.1 constructs the embedding of `K` and §7.1 proves it fixed. Section 3.1 identifies Mathlib's `BDeRhamPlus` and `BDeRham` carriers." At line 506: "use PadicPeriodRings §§3.1–3.3 (with its finite-`K/ℚ_p` identification) and §§4.1–4.3, 5.1–5.6 for arbitrary perfect residue field".

## C01 — The description says the supplier-contract prose was updated; in this folder it was not

The description states "Checked parsed consumer citations to PadicPeriodRings across the roadmap tree: all resolve to the new sections or layers. Supplier-contract prose and documentation-only citations were also updated." The head contradicts the second sentence for this roadmap (R01). Repairing R01 makes the sentence true; otherwise it should say that the prose of this roadmap's supplier contract keeps the former numbering.

## N01 — Forty-seven single-section locators were turned from "§" into "§§"

On the lines the change touches, every "§x.y" became "§§x.y", including locators into sources and into other roadmaps that the renumbering does not concern: "ČK (arXiv v3), §§6.1, printed p.60", "BMS1 (arXiv v3), §§4.4, Lemma 4.30", "Beilinson … §§1.18", "ClassicalAdicEtaleCohomology §§1.3", "SchemeAndStackFoundations §§2.18". A double sign announces several sections, so the reader looks for a lost range; untouched lines keep "CK §9.1". Restore the single sign where one section is cited.

## N02 — Untouched text: the page range of the BMS1 locator in *Continuous Galois descent of BKF pairs* (§AI.2.3, line 1512) is wider than the results it cites

"§4.4, Lemma 4.30, Proposition 4.32 and Proposition 4.34; printed pp.33–44": §4.4 and these three results are on printed pp.43–44 of the arXiv version (bms1 lines 2099–2156); pp.33–42 are §§4.1–4.3. "printed pp.43–44" would be exact.

## Previous findings

The previous review read another pull request's head; both of its remarks lie in text this change does not touch, and `main` already carries their repairs.

- R01 (pages of BMS1 §2) — repaired: the locator reads "Theorem 14.6(ii), p.121; §2, pp.13–18".
- R02 (order of the determinant step in *Log Hodge–Tate reduction*) — repaired: the route now reads "On the generic fibre its source and target are isomorphic vector bundles … so its determinant is a section of a trivial line bundle, constant on each connected component and nonzero there", after the surjectivity at a smooth point of each component.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| *Integral crystalline coefficient interface* (§AI.0:integral.2), new sentence: `A_crys` is PadicPeriodRings §§4.1–4.3's `A_cris(O_C)` | `C=ℂ_p`, principal `ker θ=(ξ)`, `(p,ξ)` regular; `p=2` | PD.7(c): `D=A[ξⁿ/n!]⊂A[1/p]`, completed. PadicPeriodRings 4.1/4.3: same subalgebra, same completion; `D/J₀=O_C`, `D/(J₀+pD)=O_C/p` both sides | agree | none |
| Same, wrong model | `(p,ξ)`-adic completion of `A` | has no `ξᵖ/p!`; in `D/p`, `ξᵖ=p!γ_p(ξ)=0` | excluded by PadicPeriodRings 4.3 Check | none |
| Same, `θ` preserved | `θ_cris(γ_n(ξ))`, `n≥1` | PD.7 `fontaineEnvelope_theta`: 0; PadicPeriodRings 4.3: 0, kernel closure of `J₀` | agree | none |
| *Continuous Galois descent of BKF pairs* (§AI.2.3; seeded sample) | `T=ℤ_p(1)`; crystalline lattice `T` | BMS1 §4.4: `𝔖→A_inf`, `T↦[π^♭]^p`, Frobenius on `W(k)`; Prop. 4.34: `Ξ=D_dR(V)⊗_K B_dR⁺`; `ℤ_p(1)↦Ξ=ξ⁻¹(T⊗B_dR⁺)` | supported at pp.43–44 | N02 (page range) |
| Citation old §§1.5, 4.1 → §§3.1–3.3, 5.1–5.6 (de Rham DVR, topologies, actions, `B_st`) | head sections | 3.1 DVR, residue, constants; 3.2 topology; 5.5 `B_st`; 5.6 period topologies, joint continuity | resolves | none |
| Citation old §§1.5, 4.3 → §§3.1–3.3, 7.1–7.4 (fixed embedding `K→B_dR⁺`) | head sections | 3.1 constructs `K→B_dR⁺`; 7.1 proves it `G_K`-fixed, `(B_dR⁺)^{G_K}=K` | resolves | none |
| Citation old §§3, 4.1 → §§3.1–3.3, 4.1–4.3, 5.1–5.6 (principal envelope, `A_cris→B_dR⁺`) | head sections | 4.1–4.3 envelope and completion; 5.1 `A_cris→B_dR⁺`, `log[ε]↦t` | resolves | none |
| Citation old §§4.2–4.3 → §§6.1–6.3, 7.1–7.4 (invariant functors, de Rham predicate) | head sections | 6.1 `D_cris`, `D_st`, `D_dR` and comparison maps; 7.2–7.3 regularity, predicates | resolves | none |
| Citation old §§1.2, 2 → §§1.2, 2.1–2.8; old §§1.4, 2 → §§1.7–1.9, 2.1–2.8 (Ax–Sen–Tate, Tate twists) | `i=0`, `i≠0` | 1.2, 2.1 Ax–Sen–Tate; 1.9, 2.8: `(C(i))^{G_K}=K` for `i=0`, `0` otherwise (`tateSen_H0`, declared in PadicPeriodRings `Suggested.lean`) | resolves | none |
| *Arithmetic Hyodo–Kato interface* (§AI.6.4): `B_st⁺=B_cris⁺[u]`, `N_p=−d/du`, `φ(u)=pu` against PadicPeriodRings 5.5 | evaluate on `u` | 5.5: `N_p(u)=−1`, `φ(u)=pu`; `N_pφ(u)=−p`, `pφN_p(u)=−p` | agree | none |
| Supplier contract, PadicPeriodRings bullet (lines 4330–4333) and line 506 | "Section 3", "Sections 4.1–4.3", "Sections 1.5 and 4.1", "§§3–4" at head | Layer 3 de Rham rings; 4.1–4.3 principal envelope only; 1.5 algebraic descent of traces; carriers identified in 3.1 | stale | R01 |

- Source locators checked against the text: 1 (BMS1 §4.4, Lemma 4.30, Propositions 4.32 and 4.34; the one seeded target lying in a changed passage). The other fourteen seeded targets lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: all 28 changed lines' PadicPeriodRings citations (12 distinct section sets) against PadicPeriodRings at this head; DerivedDeRhamCohomology §PD.7 at this head for the new sentence.
- Library declarations opened: none changed; `Suggested.lean` is untouched by the change.
- Record: the README at the merge base and at the head have the same 8 layers and the same headings; no item removed.
- Dependency check: `depcheck: 51 roadmaps, 236 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed.
- Changes outside the folder: only the pull request's other roadmap folders and their family indexes.
- Open pull requests #4628 and #4629 conflict with this one in other folders' READMEs, not in this folder.

Overlap check: read CohomologyComparisons, CrystallineCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; `A_cris(O_C)` is shared in name: its owner is PadicPeriodRings §§4.1–4.3 (general envelopes: DerivedDeRhamCohomology §PD.7), and this roadmap and the four consume it.

Source independence: changed passages only: 2 passages compared with 1 source (bms1), none shared; largest share ck, about 830 of 1,250 source mentions; contents not compared (the change adds, removes and reorders no layer).

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) for smooth formal schemes over `O_C`, its semistable extension by Česnavičius–Koshikawa (2017), and the THH description of Bhatt–Morrow–Scholze (2018); README summary and sources bms1, ck, bms2.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
