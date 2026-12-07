# Review of PhiGammaModulesAndIwasawaCohomology (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 13 lines changed since `a7a9df2`. The one finding of the previous review is repaired: the supplier contract now names the sections of PadicPeriodRings that hold `B_cris`, `B_st`, the invariant functors, regularity and the fundamental sequence, and each of the six changed citations was resolved against PadicPeriodRings at this head. No finding remains; there are two small corrections (one carried over in part, one about the narrowed Needs lines of §7.4) and no format note. Nothing is left for a human to decide.

## C01 — The two Needs lines of §1.3 still place the overconvergent lattice behind the de Rham period rings

The Needs lines of §1.2 were narrowed to "PadicPeriodRings §§1.1–1.9", but those of §1.3 (lines 754 and 766) still read "PadicPeriodRings §§1.1–1.9, 3.1–3.3 normalized trace estimates". In the supplier the normalized traces and their estimates are §§1.4–1.6 and the Tate–Sen calculation ends at §1.9; §§3.1–3.3 are the de Rham completion, its topology and the logarithmic period, and hold no trace estimate. The text of §1.3 (integral étale modules, the lattice `D^†(T)` through the bounded traces `R_m`) uses no de Rham period. The two lines would read "PadicPeriodRings §§1.1–1.9 normalized trace estimates", as §1.2 now does.

## C02 — The narrowed Needs lines of §7.4 omit the supplier section its own route uses for the converse direction

The three Needs lines of §7.4 (lines 2782, 2796, 2808) now read "PadicPeriodRings §§3.1–3.3, 6.1, 7.1–7.3 de Rham criterion". The route of the de Rham/local-algebraicity criterion says "after dividing by those factors a de Rham character has finite inertia image". That step is the character criterion of PadicPeriodRings §2.8, part 3 (`H⁰(G_K, C(η)) = 0` when `η(I_K)` is infinite): for `δ = χ^s` with `s ∉ ℤ` every graded piece `C(χ^{s+i})` has no invariants, so `D_dR = 0`. Sections 3.1–3.3, 6.1 and 7.1–7.3 give the periods `t`, the functor, the fixed field and the dimension criterion, which is the direction "locally algebraic implies de Rham"; the converse reaches §2.8 only through the prerequisites of §7.1. Since the lines now list exactly what is consumed, they would read "PadicPeriodRings §§2.8, 3.1–3.3, 6.1, 7.1–7.3".

## Previous findings

- R01 — repaired: "Its §§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 supply `B_cris`, `B_st` and `B_dR`, their structure maps, invariant functors, regularity and the underlying fundamental period sequence" (line 3181).
- C01 (previous) — partly repaired: §1.2 now cites "§§1.1–1.9 Tate–Sen estimates" and §7.4 "§§3.1–3.3, 6.1, 7.1–7.3"; §1.3 is unchanged (C01 above); the narrowing of §7.4 drops nothing it listed before but leaves out §2.8 (C02 above).
- C02 (previous) — repaired: the description now says "#3027 also changes … PhiGammaModulesAndIwasawaCohomology …. Prefer landing this renumbering first, then rebasing the overlapping PRs onto main".

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Supplier contract, "Its §§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 supply …" (line 3181) | seven listed items against supplier headings at head | `B_dR` §3.1; envelope under `A_cris` §§4.1–4.3; `B_cris` §5.1; `B_st` §5.5; functors §6.1; regularity §7.2; sequence §7.4; all 19 sections exist | resolves | none (R01 repaired) |
| §1.2 Needs, "PadicPeriodRings §§1.1–1.9 Tate–Sen estimates" (lines 703, 720) | text of §1.2 searched for a de Rham input | uses Tate–Sen projections and matrix corrections only; supplier traces §§1.4–1.6, cocycle correction §§1.7–1.8, calculation §1.9; no `B_dR` in §1.2 | resolves; nothing needed was dropped | none |
| §1.3 Needs, "§§1.1–1.9, 3.1–3.3 normalized trace estimates" (lines 754, 766) | same search in §1.3 | route uses bounded traces `R_m` (CC-1998 §III.2) only; supplier §§3.1–3.3 hold no trace estimate | broader than its label | C01 |
| §7.4 Needs, "§§3.1–3.3, 6.1, 7.1–7.3 de Rham criterion" (lines 2782, 2796, 2808) | `δ = χ`; `δ = χ^s`, `s ∉ ℤ`; `δ` unramified | `χ`: `t⁻¹e` fixed, `dim_K D_dR = 1` (§§3.3, 6.1, 7.1–7.2); `χ^s`: `C(χ^{s+i})^{G_K} = 0` for all `i` by supplier §2.8(3), `D_dR = 0`; unramified: weight 0, `dim = 1` | sections exist and fit; §2.8 used and not listed | C02 |
| §7.4 criterion, "de Rham exactly when locally algebraic" (untouched statement, cites the changed line) | both directions on `K = ℚ_p` | `x ↦ x^k`: period `t^{-k}`, de Rham; `χ^s`, `s ∉ ℤ`: not locally algebraic and `D_dR = 0`; finite-order `δ`: locally algebraic (smooth), de Rham after finite extension, dimension 1 by descent | iff holds on the instances | none |

The rows for the untouched statements stand as in the previous review, of `a7a9df2`.

- Supplier sections opened at this head: PadicPeriodRings §§2.8, 6.1, 7.1, 7.2, 7.3 and all 42 section headings; its change since `a7a9df2` (30 README lines, in §§4.1–5.2) renames no section and moves none of the cited material.
- Cross-roadmap citations resolved: the 6 changed citations and the 9 untouched mentions of PadicPeriodRings (lines 45, 552, 754, 766, 2286, 2319, 2424, 3077, 3180); all name existing sections.
- Source locators checked against a text: none. The change alters no source locator, and no section of the seeded sample contains a changed line.
- Library declarations: the change adds no Lean; the two elaborated signatures agree with the README statement, no binder lost.
- Record: no layer, heading or Lean declaration removed, retitled or added against the merge base.
- Automatic checks: all passed. Dependency check output: `depcheck: 50 roadmaps, 223 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as the only warning. The file is unchanged, so the one-tactic probe was not repeated.
- Changes outside the folder: 45 files, all in roadmap folders that are this pull request's own. The pull request's text was read against this head: it names the renumbering, the narrowed consumer dependencies and the order with #3027; no sentence contradicts the folder's change.

Overlap check: read PadicHodgeTheory, PadicHodgeRegulators, SelmerIwasawaCohomology, WachLatticesOverTheCyclotomicTower; nothing shared (the change moves no object).

Source independence: changed passages only; the 6 changed lines are section numbers of another roadmap and carry no prose from a source, so 6 passages were compared with the supplier's headings and 0 with sources, none shared; largest share KPX, 64 of about 115 keyed locators; contents not compared, the change adding, removing or reordering no layer.

Research link: Layers 3–7 state the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao for relative (φ,Γ)-modules, with Cherbonnier–Colmez overconvergence, Kedlaya–Liu relative realizations and Berger's Wach modules as inputs, used by Lei–Loeffler–Zerbes in the Iwasawa theory of modular forms. Rests on the README's summary and its References.

## Not verifiable

- The seeded sample's sections (0.2, 0.3, 0.5, 0.6, 1.0, 1.0b, 2.8, 3.2, 4.2, 4.3, 4.4, 5.2, 5.7, 7.6, 7.7) contain no changed line and were not re-read against their sources in this review of the change.

## Source issues

- none

## For the human reviewers

- none
