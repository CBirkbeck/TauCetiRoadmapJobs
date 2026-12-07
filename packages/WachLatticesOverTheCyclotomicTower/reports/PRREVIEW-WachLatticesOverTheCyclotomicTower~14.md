# Review of WachLatticesOverTheCyclotomicTower (pull request #4656 at a7a9df2)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/WachLatticesOverTheCyclotomicTower/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `ffd6ddd`. The change repoints seven citations of PadicPeriodRings §§4.1–4.3 to the new numbering; I read each against PadicPeriodRings at this head and at the merge base, and every cited section exists and holds what it is cited for, with the same Hodge–Tate sign on both sides. Accepted: no finding, three small corrections and one format note, none blocking. Nothing is left for a human to decide beyond the standing note on the unrefereed main source.

## C01 — The Conventions sentence and the `Suggested.lean` docstring cite PadicPeriodRings for crystalline and de Rham representations without the section that defines them, §7.3

A reader who follows "Crystalline and de Rham representations, `D_cris` and `D_dR` are those of PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3" (Conventions, line 15) finds the period rings and the invariant functors there, but not the definition of a crystalline representation. At this head the predicate (the comparison map `α_cris,V` is an isomorphism), its independence of the coefficient field `E`, and the de Rham dimension-equality predicate are PadicPeriodRings §7.3; §§6.1–6.3 define only the invariant modules and their maps. The docstring of `Suggested.lean` (line 14) has the same list. The old citation, §§4.1–4.2, had the same gap (the predicate was in the old §4.3), so the renumbering is faithful; it is the changed sentence that is incomplete.

Repair: add §7.3 in both places, for instance "PadicPeriodRings §§3.1–3.3, 5.1, 6.1–6.3, 7.3".

## C02 — The supplier contract stops at PadicPeriodRings §7.3 while the two `*Needs:*` lines, the Dependencies line and the scope paragraph run to §7.4

The contract (line 854) says "§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.3", and the `*Needs:*` lines of 6.4 and 6.9 (lines 173, 606), the Dependencies line (832) and the scope paragraph (844) say "7.1–7.4", so a reader cannot tell whether the roadmap uses §7.4. §7.4 is the fundamental exact sequence `0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰ → 0`; no statement or route of 6.4–6.11 uses it (the README mentions neither the sequence nor `B_cris^{φ=1}`), and the contract's own description (period rings, `D_cris`, `D_dR` with the Hodge filtration, fixed fields) is covered by §§7.1–7.3.

Repair: write "7.1–7.3" in the four other places (the scope paragraph, which says what PadicPeriodRings owns, may keep §7.4).

## C03 — The description does not name the other open pull request that rewrites this README

The description lists five overlapping citation pull requests ("#4172, #4355, #4396, #4628 and #4629 overlap some consumer files") but not #3027, which rewrites this roadmap's README (1002 lines at its head against 881 here) and still cites "PadicPeriodRings §§4.1–4.3" in the same five places. The two heads conflict in this file, and whichever merges second must redo the other's change: if #3027 merges after this one without a rebase, the old section numbers come back.

Repair: add to the description a sentence such as "#3027 also changes WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting and PhiGammaModulesAndIwasawaCohomology; whichever merges second is rebased and takes the PadicPeriodRings numbering of this pull request."

## N01 — The cited run §§5.1–5.6 is wider than what the roadmap uses

Here `F/ℚ_p` is unramified and only `B_cris` and `B_dR` occur, so of Layer 5 the statements use §5.1 (and §5.6 only through §7.1); §§5.2–5.4 (maximal period rings, ramified tensor embeddings) and §5.5 (`B_st`) are not used. The citations would say more with "5.1" in place of "5.1–5.6".

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Conventions line 15: crystalline, de Rham, `D_cris`, `D_dR` from PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3 | each object looked up at this head | `B_dR`: §3.1; `Filⁱ = tⁱB_dR^+`: §3.3; `B_cris`, `φ(t) = pt`: §5.1; `D_cris`, `D_dR`: §6.1; `IsCrystalline`: §7.3, not cited | C01 |
| Sign of weights across the two roadmaps | `V = ℚ_p(1)`; `V = ℚ_p(−1)` | PadicPeriodRings: `D_dR(ℚ_p(1))` spanned by `t^{−1}⊗e`, jump `−1`; here weight `−1`. `ℚ_p(−1)`: `te_{−1}` spans `Fil¹`, weight `+1` (Check of 6.4, line 195) | agree |
| `D_dR(V) = D_cris(V)` for `F` unramified (6.4 (6), line 94), which rests on the cited sections | `K = K₀ = F` | §7.1: `B_cris^{G_F} = K₀ = F = B_dR^{G_F}`; §5.1 injection `B_cris → B_dR`; §7.2 bound `dim D_dR ≤ dim V = dim D_cris` | provided by §§5.1, 7.1–7.3 |
| `E`-coefficients: "crystalline `E`-representation" against a `ℚ_p`-linear definition | `V` over `E`, `E/ℚ_p` finite | §7.3: predicate on the underlying `ℚ_p`-space; `E`-action inherited by `D_cris`; `D_cris(V)` a module over `E ⊗ F` as line 94 says | fits |
| `*Needs:*` of 6.4 and 6.9, Dependencies, scope: §§…, 7.1–7.4 | old §4.3 at the merge base against new Layer 7 | old §4.3 = fixed fields + regularity + `IsCrystalline` + fundamental sequence = new §§7.1, 7.2, 7.3, 7.4; §7.4 unused in 6.4–6.11 | faithful; C02 |
| Supplier contract line 854: §§…, 7.1–7.3 | contents named in the contract | period rings §§3.1, 5.1; functors and filtration §6.1; fixed fields §7.1; definitions §7.3 | holds |
| Old §§4.1–4.2 ↦ new §§3.1–3.3, 5.1–5.6, 6.1–6.3 | headings at the merge base and at this head | old §4.1 (carriers, `B_max`, topologies) = new Layers 3 and 5; old §4.2 (invariant functors) = new Layer 6 | faithful |
| Headline (1), unchanged, cited by the changed text | `F = ℚ_p`, `T = ℤ_p(−a)`, `a = p` | `N` generated by `π^ae`; `(γ − 1)π^ae ≡ aXπ^ae`; `∇ = ā = 0` at weight `p`, as `∏(Y − ū)` gives | holds |

- Source locators checked against the text: 0 changed by the diff; the seeded sample (6.4–6.11) meets the change only in the `*Needs:*` lines of 6.4 and 6.9, which cite no source.
- Cross-roadmap citations resolved at this head: 7 (PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4; all 16 sections exist under these numbers, each with its own `*Needs:*`).
- Library declarations opened: none; `Suggested.lean` declares nothing (its docstring names the missing carriers), so there is no signature to compare and no one-tactic probe to run.
- Record: no heading, layer or item of the README at the merge base is removed or renumbered; the 7 changed lines are citations rewritten in place.
- Dependency check: `depcheck: 52 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings is on main and earlier in the merge order.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: no output, exit 0.
- Changes outside the folder: all under `TauCetiRoadmap/`, in the roadmap folders the pull request owns; the family index of RiemannHypothesisForDirichletLFunctions is unchanged.
- The pull request's text: "updates the affected citations across the roadmaps and Suggested.lean documentation" and "the four changed Lean files … no Lean declaration or proof changes" agree with this folder (one docstring line changed, no declaration).

Overlap check: read SelmerLengthBoundsAndLocalLifting, LengthBoundsInPadicFamilies, CongruenceModulesOfThetaLifts and PhiGammaModulesAndIwasawaCohomology (scope as on main and at this head); the change moves no ownership: crystalline representations and period functors stay with PadicPeriodRings, Wach modules with PhiGammaModulesAndIwasawaCohomology §6.0; nothing shared.

Source independence: changed passages only; 7 passages compared, all section citations of another roadmap with no source cited in them, none shared; largest share [FormalProof], text not read; contents not compared, since no layer is added, removed or reordered.

Research link: 6.4–6.11 extend Wach (1996), Berger (2004) and Herr (1998) to Wach lattices reduced modulo a uniformizer with weights beyond `p`; they supply SelmerLengthBoundsAndLocalLifting and CongruenceModulesOfThetaLifts in Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (announced 2026). Rests on the README's summary and references.

## Previous findings

- The previous review had no findings. Its two small corrections and its format note were written about another pull request's text of this folder (pointers to a "Layer 8", `*Origin:*` labels, two reference entries); none of those passages is in this head, so there is nothing to repair here.

## Not verifiable

- Ownership against #3027 was read through its README for this folder only; its other files were not available.
- [FormalProof] is not in the sources cache; no changed passage cites it.

## Source issues

- none

## For the human reviewers

- Scope: 6.8 and 6.9 have as their only source [FormalProof], a Lean repository announced on 20 November 2026 ([Announcement]) and not refereed (README References). Untouched by this change.
- Not tested: [FormalProof] has the largest share of the locators and its text was not read; the change adds no wording from any source.
