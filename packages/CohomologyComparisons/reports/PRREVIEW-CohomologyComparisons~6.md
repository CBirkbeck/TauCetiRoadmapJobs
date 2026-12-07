# Review of CohomologyComparisons (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 40 changed lines since `ffd6ddd`. Accepted: no finding. The change rewrites twenty lines of `README.md` that cite PadicPeriodRings, from that roadmap's former sections 1.5, 3 and 4.1–4.3 to its new sections 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3 and 7.1–7.4; every one of the 27 citations was read against PadicPeriodRings as this pull request leaves it, and each new range contains what the old one was cited for. There are two small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## C01 — Two citations of the envelope sections §§4.1–4.3 are for constructions that PadicPeriodRings now places in §5.1

A reader who follows §0.1's sentence "The ring `A_cris` and its two maps are those of PadicPeriodRings §§4.1–4.3" (line 49) finds the ring and the map `A_inf→A_cris` there, but not the second map: §4.3 of PadicPeriodRings ends with `θ_cris:A_cris→O_C` and the logarithm, and it is §5.1 that says "Construct `A_cris→B_dR^+` by the convergent divided-power expansions". Likewise the *Needs* line of §1.5 (line 191) lists only §§4.1–4.3, while §1.5 asks for "the Frobenius commutation equation", and the Frobenius of `A_cris` ("Construct Witt Frobenius on `A_cris`, including the estimate `φ(ξ)∈(p,ξᵖ)`") is also §5.1. Both are inherited: the former §3 did not contain these either, and the renumbering carries the imprecision over faithfully. Nothing is unowned, since §5.1 exists and §0.1's own *Needs* line lists it.

Smallest change: in line 49 write "PadicPeriodRings §§4.1–4.3 and 5.1"; in the *Needs* line of §1.5 add §5.1.

## C02 — Untouched text: `README.md` §0.5 asks to construct a lift that PadicPeriodRings constructs

Section 0.5 (line 115) says "construct its unique continuous lift `K→B_dR⁺`". PadicPeriodRings §3.1 at this head constructs "the compatible constant embedding K→B_dR^+ lifting K→C_K" and proves its uniqueness (the former §4.3 on `main` already had it), so an implementer cannot tell whether a second construction is meant. For a separate pull request: say that §0.5 uses the embedding of PadicPeriodRings §3.1, transported along `C_K→C` when `C` is larger than the completed algebraic closure of `K`.

## N01 — A doubled section sign in the Layer 2 dependencies

Line 547 now reads "the local relative analytic F-crystal construction in §§2.24"; one section is cited, so "§2.24" as before.

## N02 — The translated ranges are wider than the targets use, and §0.1 lists the supplier three times

The former "§§1.5, 3, 4.1–4.3" became the blanket "§§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" in the *Needs* lines of §§0.4, 0.5, 3.5, 4.2, 4.3 and 4.5. That places each of them behind PadicPeriodRings Layer 7, whose §§7.1 and 7.4 need the Tate–Sen calculation of §2.8, although for instance §0.5 uses only the de Rham ring and the constant embedding of §3.1. The *Needs* line of §0.1 (line 75) names PadicPeriodRings three times with overlapping ranges, and that of §4.3 (line 728) twice. The reorganised supplier now allows each line to cite the sections it uses; the author would know best which.

## N03 — Untouched text: one page locator in §2.24

Guo–Reinecke Theorem 6.4 begins on p.57 and its proof ends on p.58 (gr lines 2869–2945); the Sources line of §2.24 (line 537) still gives "pp.56–58". For a separate pull request.

## Verified sound

Previous review (of pull request #1064 at b62daf6, the text now on `main`): accepted with no finding. Its three remarks against this head: C01 (Betts–Stix base field) repaired, the scope paragraph now says "Betts–Stix prove them for `K` finite over `ℚ_p`; their extension to the general `K` of Conventions … is this roadmap's" (line 1412); C02 (`prismaticSpecializationAgreement`) repaired, the name no longer occurs and line 1454 cites "the *prismatic specialization agreement*"; N01 (page of Guo–Reinecke Theorem 6.4) not repaired, in untouched text, carried as N03.

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| 0.1 `B_dR⁺` arrow, cited to §§3.1–3.3 | PadicPeriodRings §3.1 at head | identifies Mathlib `BDeRhamPlus` with completion of `A_inf[1/p]` at `ker θ`; DVR, residue field `C_K` | cited content present | none |
| 0.1 `ξ` uniformizer of `B_dR⁺`, cited to §§3.1–3.3 | `ker θ=(ξ)`; §3.1 kernel of `θ_dR` | kernel is the extended theta ideal, ring a DVR, so `ξ` generates the maximal ideal | present | none |
| 0.1 `A_cris` and its two maps, cited to §§4.1–4.3 | §4.3; §5.1 | §4.3: completion of `D`, `A→A_cris`, `θ_cris`; `A_cris→B_dR⁺` is in §5.1; `γ_n(ξ)↦ξⁿ/n!`, `n!` a unit in `B_dR⁺` | one map cited one section early | C01 |
| 0.1 normalization equations (cited by the changed text) | primitive `ε`; `ε=1`; `p=2` | `θ(ξ)=Σζ_pⁱ=0`; `w(ξ)=p`; `([ε^{1/p}]−1)·Σ[ε^{1/p}]ⁱ=[ε]−1`; `ε=1`: `0=p·0`; `p=2`: `ξ=1+[ε^{1/2}]`, `w=2` | consistent | none |
| 0.1 rational factorization, `B_cris` cited to §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | §5.1 | `B_cris=A_cris[1/p][1/t]`, injective `B_cris→B_dR`; `ε=1` gives `μ=0`, excluded by the primitive hypothesis | present; range wide | N02 |
| 1.5 *Needs* §§4.1–4.3 (sampled target) | §4.3; §5.1 | `A_cris` in §4.3; Frobenius on `A_cris` with `φ(ξ)∈(p,ξᵖ)` in §5.1, not listed | statement unchanged; one section missing | C01 |
| 2.21 *Needs* §§4.1–4.3 | gr Prop 10.10, lines 4893–4933 | functor `D_perf(X_{p=0,crys})→D_perf(X/Y_inf)`, bundles to bundles; ring map `D_pd→(D_pd[1/p])^∧_J`; pp.97–98 | equal to the README; citation resolves | none |
| 0.5 *Needs*, lift `K→B_dR⁺` | PadicPeriodRings §3.1 head; former §4.3 | both construct the `G_K`-fixed embedding lifting `K→C_K`, unique | same object, supplier owns it | C02 |
| Contracts: DVR, field, filtration, invariants → §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | §§3.1, 3.3, 7.1 | DVR and field §3.1; `Filⁱ=tⁱB_dR⁺` §3.3; `B_cris^{G_K}=K₀`, `B_dR^{G_K}=K` §7.1 | present | none |
| Contracts: principal envelope → §§4.1–4.3; `A_cris→B_dR⁺` filtered → §5.1 with DerivedDeRhamCohomology §5.14 | §§4.1–4.3, 5.1; PD.1–PD.7 headings | envelope text identical to former §3; filtration on `B_cris` pulled back from `B_dR` §5.1; PD.7 present | present | none |
| Contracts: semistable rings, Galois actions | §§5.5, 5.6 | `B_st=B_cris[u]`, `N_p(u)=−1`, `N_pφ=pφN_p`; jointly continuous actions §5.6 | present | none |
| Layer 2 dependencies | line 547 | "§§2.24" for one section | typographical | N01 |
| 2.24 Sources (earlier remark) | gr lines 2869, 2875, 2915, 2945 | Theorem 6.4 opens on p.57, proof ends p.58 | README says pp.56–58 | N03 |

- Renumbering map checked against both texts of PadicPeriodRings (merge base and head): former §1.5 → §§3.1–3.3; former §3 → §§4.1–4.3 (text identical); former §4.1 → §§3.1–3.3, 5.1–5.6; §4.2 → §§6.1–6.3; §4.3 → §§7.1–7.4. All 27 citations of PadicPeriodRings in the README use the new numbering; none of the old remains; `Suggested.lean` cites none.
- Record: the diff changes no heading; the 7 layers and every item of the README at the merge base are at the head with their ids. No statement, locator or Lean declaration is changed.
- Other suppliers this pull request edits (AInfCohomology, DerivedDeRhamCohomology, CrystallineCohomology, PadicHodgeTheory, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PrismaticCohomologyPartIII): their diffs change no heading, so no id cited here moves.
- Source locators read against the text: 2 (gr Proposition 10.10, gr Theorem 6.4). Sampled targets other than §1.5 lie in untouched text.
- Dependency check on this head: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No file outside the roadmap folders named for this pull request is changed.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing (no headline is statable at the pins, as its docstring says), so the binder check and the one-tactic probe have nothing to test.
- Title and description against the head: the description says it "updates the affected citations across the roadmaps" and that consumer citations "all resolve to the new sections or layers"; both hold for this folder. It names no change here that the head lacks.

Overlap check: read AInfCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. The change adds no object; PartIV's scope names §§4.6 and 6.1 here as consumers, PartIII assigns the period carriers and invariant functors to PadicPeriodRings, as this README does.

Source independence: changed passages only; 20 changed lines compared with 1 source (gr), none shared: the changed text consists of section numbers of another roadmap; largest share of locators bms, as in the previous review; the arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 3–5 are the comparison theorems of Bhatt–Morrow–Scholze (2018), Česnavičius–Koshikawa (2019) and Colmez–Nizioł; Layer 2 and §6.3 those of Guo–Reinecke; §§6.11–6.15 the comparisons Pan uses for completed cohomology. Rests on the README's references and its statement of purpose.

## Not verifiable

- The Bhatt–Morrow–Scholze locators of §1.5 (Theorem 12.1, p.96; Theorem 14.3(iii), p.120): the sources service resolved both the arXiv id 1602.03148v3 and its URL to an unrelated local file (an article of Bannai–Kobayashi), so the text was not read this round. The locators are unchanged by this pull request.
- The five other open pull requests the description names as overlapping (#4172, #4355, #4396, #4628, #4629): their heads were not available, so what they change in this folder, and ownership against them, was not checked.

## Source issues

- none

## For the human reviewers

- none
