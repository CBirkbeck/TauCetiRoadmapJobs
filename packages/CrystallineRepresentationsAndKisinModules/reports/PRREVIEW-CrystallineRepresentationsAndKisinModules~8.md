# Review of CrystallineRepresentationsAndKisinModules (pull request #3298 at 11d52a8)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `6ebb936`, and a check of the pull request's title and description against this head. The new attribution of 7.2 to Caruso's Theorem 4.3.6 was read against the text and is supported as written; the new docstring bullet and the description's sentence on this roadmap's five new suppliers agree with the `*Needs:*` lines of Layer 7 and with the pins. Accepted, with two small corrections and one format note carried over from the previous review (untouched text), none blocking. One point is left for the human reviewers: Fontaine's three papers were not opened.

## C01 — The paragraph "In standard terms" of 4.1 cites PadicHodgeRegulators §1.1 for stability under corestriction, which that section does not state

In 4.1 the paragraph still ends (lines 917–918) "(d) describes the image of `H¹_f(K, T)` modulo `p^m` and its stability under corestriction (PadicHodgeRegulators §1.1)". On main, §1.1 of that roadmap defines the three conditions, the conditions on `T` and `V/T`, and functoriality in `V`; corestriction and Shapiro's isomorphism for `H¹_f` are its §1.7 (b), (d). Citing "§§1.1, 1.7" there makes the pointer resolve.

## C02 — The first bullet of "Owned here" lists the period rings as owned by this roadmap, while 7.1 identifies them with rings owned elsewhere

The bullet (line 1976) lists "the period rings `A_inf`, `A_max`, `B⁺`, `B_max`, `B_dR⁺`, `B_dR` over `ℂ_p`" as owned here, while 7.1 (a), (b), (d) identify `A_max`, `B⁺`, `B_max` with the rings of PadicHodgeTheory §0.5 and `B_dR⁺`, `B_dR` with Mathlib's `BDeRhamPlus`, `BDeRham` (PadicPeriodRings §1.5). Read beside Layer 7 the bullet names a second owner of those rings. It could say that Layer 1 owns these constructions of the rings and the properties 1.4–1.6 prove of them, the rings themselves being those of PadicHodgeTheory §0.5 and of Mathlib.

## N01 — The row of the notation table for `ι` (line 96) gives the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (3.3 (a), 3.5 (a), 4.1 (b)) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4; "(Layer 7 only)" in that row would remove the clash.

## Previous findings

The previous review had no finding (R); its small corrections and format note are accounted for here.

- C01 (r7) — repaired: the Origin line of 7.2 now reads "adapted from Caruso … Theorem 4.3.6 for `μ = 1`, where `B_1 = B_max`, and the paragraph following it, which give (b) and the bijection of (a) for crystalline `V`". Read against the text; no new problem.
- C02 (r7) — repaired: the module docstring has a bullet naming 7.2 (b), 7.4 (c) and 7.5 (a) as not statable, lacking `A_cris`, `B_cris`, `D_cris`, `D_pst` and `H¹_f` at the pins.
- C03 (r7) — repaired: the description says the roadmap "gains five suppliers, all on main, which only the *Needs:* lines of its Layer 7 name", with the sections.
- C04 (r7) — not repaired: lines 917–918 still cite PadicHodgeRegulators §1.1 for corestriction. C01 above.
- C05 (r7) — not repaired: line 1976 unchanged. C02 above.
- N01 (r7) — not repaired: line 96 unchanged. N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Source or standard side (computed) | Result |
|---|---|---|---|---|
| 7.2 (b), as attributed by the new Origin line | `ℚ_p(1)`; ramified quadratic `η`, `p` odd; `p = 2` | `g(t⁻¹ ⊗ e) = χ(g)⁻¹t⁻¹ ⊗ χ(g)e`: `D_max` of dimension 1. For `η`: `b² ∈ K_0`, inertia gives `b = −b`, `D_max = 0` | Caruso Thm 4.3.6: crystalline iff `B_μ`-admissible, every `μ ≥ 1`; `max` is `μ = 1`; at `p = 2`, `B_crys ⊂ B_1` | holds |
| 7.2 (a), bijection for crystalline `V` | `μ = crys` into `μ = max` | `ι ⊗ 1` injective between `K_0`-spaces, target of dimension `≤ dim V` | Caruso p. 55: `f_μ : D_μ(V) → D_max(V)` injective, equal dimensions `dim V`, so bijective | holds; "for crystalline `V`" in the Origin line is the right restriction |
| Docstring bullet: 7.2 (b), 7.4 (c), 7.5 (a) not statable | search of both pinned libraries for `B_cris`, `D_pst`, Bloch–Kato `H¹_f` | bullet names `A_cris`, `B_cris`, `D_cris`, `D_pst`, `H¹_f` as missing | no file of pinned Mathlib or Tau Ceti declares any of them | holds |
| Description, suppliers of this roadmap | five names against every `*Needs:*` line | Layer 7 lines: PadicHodgeTheory §§0.1, 0.3, 0.5, 3.3, 3.5, 5.3; FiniteFlat… §§R07.4.1, R07.P7.1, R07.P7.2; Selmer… §4.9; PadicHodgeRegulators §§1.1, 1.5; ArithmeticGaloisRepresentations §1.5; PadicPeriodRings §§1.5, 3, 4.1–4.3 | no `*Needs:*` line of Layers 1–6 names any of the five | agrees |
| Description, "four `Suggested.lean` files change, in their module docstrings only" | diff of the pull request against its base | 4 files; this one: 6 added docstring lines, 0 declarations | — | agrees |

The rows for the untouched statements stand as in the previous review, of `6ebb936`.

- Source locators checked against the text: 1 (Caruso 2019, arXiv:1908.08424v1, Theorem 4.3.6, p. 54, `Caruso2019` lines 2663–2668; the following paragraph, p. 55, lines 2671–2698; setting `K/ℚ_p` finite, line 549; Definition 3.2.3, line 1891).
- Library declarations: none newly cited; both pinned libraries searched for the carriers the new docstring bullet says are missing, none found.
- Cross-roadmap citations in the changed passages: PadicPeriodRings §4.3 (unchanged from the previous head); the description's section lists compared with the Layer 7 `*Needs:*` lines, 6 roadmaps, all agree.
- Automatic checks: all passed on this head. Direction check output: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; the file has no declaration, so there is no signature to compare with `#check @`.
- Record: the diff adds, removes and reorders no layer or item (0 headings removed against the merge base, Layer 7 added).
- Outside the folder: the pull request changes only the other 21 roadmap folders of the family, which it names; no file directly in the family's folder and none elsewhere.
- Title and description: the title, the "What changes" bullets that concern this roadmap, the example for Layer 7 and "What does not change" were read against the head; no sentence is contradicted. The description is cut in the copy read after the Roadmaps list; what follows was not checked.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts, SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory as in the previous review; the change adds no object. Shared objects unchanged: Colmez's `A_max`, `B_max` — owner PadicHodgeTheory §0.5, cited by 7.1 (the ownership bullet is C02); Fontaine's `A_cris`, `B_cris`, `D_cris`, `B_dR` — owner PadicPeriodRings §§1.5, 3, 4.1–4.3, cited; `Z_f(T)` and its comparison with `H¹_f` — owner this roadmap (3.1, 4.1, 7.5).

Source independence: changed passages only. 2 passages (the Origin line of 7.2, the new docstring bullet) compared with 1 source (Caruso 2019, arXiv v1, lines 2658–2698): none shared, no run of 7 common words. Largest share of the README's attributions: Fontaine's three 1994 papers, 13 of 44 Origin lines, not opened. The diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and `D_pst` recipe (Astérisque 223, 1994), Colmez's `B_max` (1998; the equivalence is Caruso 2019, Thm 4.3.6), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006). Rests on the README's References and on Caruso's text.

## Not verifiable

- Colmez (1998), Fontaine (1994, three papers), Berger (2004), Liu (2007): not opened; the changed text attributes no statement to them.
- The numbering of the published version of Caruso's notes: only the arXiv version was read, and the Origin line of 7.2 cites that version by its arXiv identifier.

## Source issues

- none

## For the human reviewers

- Not tested: Fontaine's three Astérisque 223 papers carry the largest share of the README's attributions (13 of 44 Origin lines) and were not opened; the changed passages were compared with Caruso (2019) only.
