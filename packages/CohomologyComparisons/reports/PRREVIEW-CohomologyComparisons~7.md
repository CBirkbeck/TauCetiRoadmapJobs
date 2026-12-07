# Review of CohomologyComparisons (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 34 lines changed since `a7a9df2`. Accepted: no finding. The change narrows the PadicPeriodRings citations of eight *Needs* lines to the sections each item uses and makes §0.5 use the constant embedding `K→B_dR⁺` that PadicPeriodRings §3.1 constructs; each narrowed line was read against the item it belongs to and against PadicPeriodRings as this pull request leaves it, and every object the items use is in the sections now listed. There are three format notes, none blocking, and nothing is left for a human to decide.

## N01 — The edit left a line holding only a full stop after four *Needs* lines and removed the blank line before four headings

After the *Needs* lines of §§1.5, 3.5, 4.2 and 4.5 (lines 189, 609, 710, 767) there is a line consisting of "."; it renders as a stray " ." at the end of the paragraph. The blank line that separated the *Needs* line from the next heading is gone before `### 0.2`, `### 0.5`, the `### Examples` of Layer 0 and `### 4.4` (lines 76, 111, 120, 726), and after each of the four stray lines. Delete the four lines and restore the blank lines. In line 113, "when C is larger" has `C` outside code font, unlike the rest of the sentence.

## N02 — Two passages of Layer 0 still give the blanket range that the *Needs* lines no longer use

The *Needs* line of §0.1 now lists PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, but the sentence of §0.1 that it serves (line 47) still says "using the `B_cris` of PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4"; `B_cris` and its injection into `B_dR` are §5.1. The Dependencies paragraph of Layer 0 (line 126) likewise keeps §§5.1–5.6, 6.1–6.3, 7.1–7.4, although no item of Layer 0 now lists anything beyond §5.1. Both are true as ranges that contain the section used; writing §5.1 in line 47, and §§3.1–3.3, 4.1–4.3, 5.1 in line 126, would make them agree with the items.

## N03 — Untouched text: one page locator in §2.24

Guo–Reinecke Theorem 6.4 begins on p.57 and its proof ends on p.58; the Sources line of §2.24 (line 534) still gives "pp.56–58". For a separate pull request.

## Previous findings

- The previous report (of `a7a9df2`) had no finding (no R01); its two small corrections and three format notes are accounted for here.
- C01 — repaired: line 49 reads "PadicPeriodRings §§4.1–4.3 and 5.1"; the *Needs* line of §1.5 reads "PadicPeriodRings §§4.1–4.3, 5.1".
- C02 — repaired: §0.5 reads "use the unique continuous lift `K→B_dR⁺` of PadicPeriodRings §3.1, transported along `C_K→C` when C is larger".
- N01 (doubled section sign) — repaired: line 544 reads "§2.24".
- N02 (blanket ranges) — partly repaired: the *Needs* lines of §§0.1, 0.4, 0.5, 3.5, 4.2, 4.3, 4.5 are narrowed and name the supplier once; line 47 and the Layer 0 Dependencies keep the wide range (N02 above).
- N03 (Guo–Reinecke page) — not repaired: untouched text, carried as N03.

## Verified sound

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| 0.5 lift `K→B_dR⁺`, now "use … of PadicPeriodRings §3.1" | `K=ℚ_p`; `K=K₀(π)` Eisenstein; imperfect `k` | §3.1: Cohen inclusion on `K₀`, Hensel on `K/K₀`, uniqueness. Eisenstein root simple in residue field `C` (char 0): one lift. Perfect `k`: `Ω̂¹_{O_K}⊗C=0`, torsor trivial | same object; consistent with the torsor sentence of 0.5 | none |
| 0.5 transport along `C_K→C` | `C=C_K`; `C` strictly larger | §3.1 ring assertions hold for every `C`; `O_{C_K}→O_C` induces tilt, `W`, completion maps; `C=C_K` gives identity | transport is 0.5's own, well defined | none |
| 0.1 *Needs* §§3.1–3.3, 4.1–4.3, 5.1 | objects used: `B_dR⁺` arrow, `ξ` uniformizer, `A_cris`, two maps, `B_cris→B_dR` | §3.1 DVR and completion; §4.3 `A_cris`, `A→A_cris`; §5.1 `A_cris→B_dR⁺`, `B_cris=B_cris⁺[1/t]`, injective `B_cris→B_dR` | all present in listed sections | N02 (line 47 prose) |
| 0.4 *Needs* §§3.1–3.3, 5.1 | `t=log[ε]`, `φ(t)=pt`, `Fil^r=t^rB_dR⁺`, weight of `ℚ_p(1)` | §3.3: `g(t)=χ(g)t`, `Filⁱ=tⁱB_dR⁺`, `gr¹=C(1)` positive twist; §5.1: `φ(t)=pt` | present; signs agree (`+1`) | none |
| 1.5 *Needs* §§4.1–4.3, 5.1 | `A_cris`; Frobenius commutation | §4.3 completed envelope; §5.1 Witt Frobenius on `A_cris`, `φ(ξ)∈(p,ξᵖ)` | present | none |
| 3.5 *Needs* §§3.1–3.3, 5.1, 6.1–6.3, 7.1–7.3 | `D_cris`, `B_cris^{G_K}=K₀`, dimension criterion, `K`-lift | §6.1 `D_cris` over `K₀`; §7.1 fixed fields; §7.2 dimension bounds; §7.3 `IsCrystalline ⇔ dim` equality; §3.1 lift. §7.4 (exact sequence) not used | present; dropped §7.4 unused | none |
| 4.2 *Needs* §§5.1, 5.5–5.6 | `B_st`, `φ`, `N`, Galois action on the tensor | §5.5 `B_st=B_cris[u]`, `N_p(u)=−1`, `φ(u)=pu`; §5.6 continuous actions; §5.1 `A_cris`, `B_cris` | present | none |
| 4.3 *Needs* §§3.1–3.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.3 | `D_st`, `Nφ=pφN`, semistability | §5.5 `N_pφ=pφN_p`: on `u`, `N(pu)=−p`, `pφ(−1)=−p`; §6.1 `D_st`; §7.1 `B_st^{G_K}=K₀`; §7.3 semistable dimension predicate | present | none |
| 4.5 *Needs* §§3.1–3.3, 5.1, 5.5–5.6 | `N_Bst(log[π♭])=−1/e`; branch change | §5.5: `N_p(u)=−1`, `N=eN_p`, branch-dependent `B_st→B_dR`; `e=2`: `exp(−2ℓ·E₁₂/2)=1−ℓE₁₂` | present; consistent with the Checks of 4.5 | none |

The rows of the previous review, of `a7a9df2`, stand for the untouched statements.

- Citations resolved: all 22 lines of the README naming PadicPeriodRings were re-read; the 9 changed ones against PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.5–5.6, 6.1–6.3, 7.1–7.4 at this head. No changed line cites a section that is absent.
- Record: the diff changes no heading, statement, locator or Lean declaration; `Suggested.lean` is unchanged (42 lines, states nothing, as its docstring explains).
- Seeded sample: none of the fifteen sampled targets lies in a changed passage (the stray lines of N01 stand directly before the headings of 1.6 and 4.6 and change neither).
- Source locators read against the text this round: 0 (no locator is changed).
- Dependency check: `depcheck: 53 roadmaps, 253 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output.
- Title and description against the head: "narrowed dependencies to the sections actually consumed" and "corrected stale … references in supplier tables, Needs lists and prose" describe this folder's change; no sentence is contradicted.
- Other open pull requests: those listed as conflicting with this one conflict in files of other folders (PadicPeriodRings and others), none in this folder; the description states the intended order.

Overlap check: read AInfCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. The change adds no object and hands the constant embedding `K→B_dR⁺` to its owner, PadicPeriodRings §3.1.

Source independence: changed passages only; 9 changed passages compared with 0 sources (they consist of section numbers of another roadmap and one sentence naming a supplier), none shared; largest share of locators bms, as in the previous review; the arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 3–5 are the comparison theorems of Bhatt–Morrow–Scholze (2018), Česnavičius–Koshikawa (2019) and Colmez–Nizioł; Layer 2 and §6.3 those of Guo–Reinecke; §§6.11–6.15 the comparisons Pan uses for completed cohomology. Rests on the README's references and its statement of purpose.

## Not verifiable

- The Bhatt–Morrow–Scholze locators of §1.5 (Theorem 12.1, p.96; Theorem 14.3(iii), p.120) were not read in the previous round and were not re-read here: the passage they stand in is unchanged apart from its *Needs* line.

## Source issues

- none

## For the human reviewers

- none
