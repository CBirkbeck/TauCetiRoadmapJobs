# Review of PhiGammaModulesAndIwasawaCohomology (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `18b4017`. Both small corrections of the previous review are applied exactly: the two Needs lines of §1.3 now cite PadicPeriodRings §§1.1–1.9 only, and the three Needs lines of §7.4 now list §2.8; each cited section was resolved against PadicPeriodRings at this head, whose own text changed in the meantime without moving the cited material. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- C01 (previous) — repaired: "*Needs:* §1.0 integral realization; §§1.1–1.2 radius models; PadicPeriodRings §§1.1–1.9 normalized trace estimates." (lines 754 and 766).
- C02 (previous) — repaired: "change; §1.6 B-pairs; PadicPeriodRings §§2.8, 3.1–3.3, 6.1, 7.1–7.3 de Rham criterion; RigidAnalyticGeometry §§6.1–6.3." (lines 2782, 2796, 2808).

The previous review had no finding (R).

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.3 Needs, "PadicPeriodRings §§1.1–1.9 normalized trace estimates" (lines 754, 766) | route of `D^†(T)` against supplier sections at head | route uses bounded traces `R_m` only; supplier: trace ideals §1.4, normalized traces `R_n` §1.6, Tate cohomology §1.9; no `B_dR` input in §1.3 | resolves; nothing needed dropped | none (C01 repaired) |
| §7.4 Needs, "PadicPeriodRings §§2.8, 3.1–3.3, 6.1, 7.1–7.3 de Rham criterion" (lines 2782, 2796, 2808) | `δ = χ`; `δ = χ^s`, `s ∉ ℤ`; `δ` unramified of infinite order | `χ`: `t⁻¹e` fixed, `dim D_dR = 1` (§§3.3, 6.1); `χ^s`: inertia image infinite in every twist, `H⁰ = 0` by §2.8 part 3, `D_dR = 0`; unramified: `η(I_K)=1`, dimension 1 | all six sections exist and hold the cited input | none (C02 repaired) |
| §7.4 criterion, "de Rham exactly when locally algebraic" (untouched; cites the changed lines) | both directions, `K = ℚ_p` | `x ↦ x^k`: period `t^{-k}`, de Rham; `χ^s`, `s ∉ ℤ`: not locally algebraic, `D_dR = 0`; finite-order `δ`: locally algebraic, dimension 1 after finite descent | iff holds on the instances | none |
| Supplier §2.8 part 3 as cited (character criterion) | `η = χ`; `η` unramified with `η(Frob) = 1+p`; `η` trivial | `χ`: `η(I_K)` infinite, `H⁰ = 0`; unramified: `η(I_K) = 1`, `H⁰` one-dimensional; trivial: `H⁰ = K`; agrees with parts 1–2 at `i = 1, 0` | consistent; still at §2.8 at this head | none |

The rows for the untouched statements stand as in the previous review, of `18b4017`.

- Supplier sections opened at this head: PadicPeriodRings Layer 1 preamble, §§1.1, 1.4, 1.6, 2.8 and all 42 section headings. Its change since `18b4017` (158 README lines) retitles Layer 1, Layer 2, §1.3, §1.4 and §7.3 and keeps every section number this README cites; the character criterion is still part 3 of §2.8 and the normalized traces still §1.6.
- Cross-roadmap citations resolved: the 5 changed citations and the 10 other mentions of PadicPeriodRings (lines 45, 552, 703, 720, 2286, 2319, 2424, 3077, 3180, 3240); all name existing sections.
- Source locators checked against a text: none. The change alters no source locator and no section of the seeded sample contains a changed line.
- Library declarations: the change adds no Lean; the two elaborated signatures (`truncatedWittFrobenius`, `wittProjective_of_flat_phi`) agree with the README statement, no binder lost.
- Record: against the merge base the folder changes 27 README lines, all section numbers of PadicPeriodRings; no layer, heading or Lean declaration removed, retitled or added.
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as the only warning. The file is unchanged, so the one-tactic probe was not repeated.
- Changes outside the folder: 47 files in 42 roadmap folders, each one of this pull request's own; none outside `TauCetiRoadmap/`. The pull request's text was read against this head: eight layers and 42 sections, the layer titles, the merge base `e13c39f`, the narrowed consumer citations and the order with #3027 all agree with the head; no sentence contradicts the folder's change.

Overlap check: read PadicHodgeTheory, PadicHodgeRegulators, SelmerIwasawaCohomology, WachLatticesOverTheCyclotomicTower; nothing shared (the change moves no object).

Source independence: changed passages only; the 5 changed lines are section numbers of another roadmap and carry no prose from a source, so 5 passages were compared with the supplier's headings and 0 with sources, none shared; largest share KPX, 64 of about 115 keyed locators; contents not compared, the change adding, removing or reordering no layer.

Research link: Layers 3–7 state the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao for relative (φ,Γ)-modules, with Cherbonnier–Colmez overconvergence, Kedlaya–Liu relative realizations and Berger's Wach modules as inputs, used by Lei–Loeffler–Zerbes in the Iwasawa theory of modular forms. Rests on the README's summary and its References.

## Not verifiable

- The seeded sample's sections (0.5, 1.1a, 2.4, 2.5, 2.7, 3.5, 4.2, 5.7, 6.1, 6.2, 7.2, 7.2a, 7.4, 7.6, 7.8) were not re-read against their sources in this review of the change: the only changed lines inside the sample are the three Needs lines of §7.4, which carry no source locator.
- Four other open pull requests (#4355, #4396, #4628, #4629) conflict with this one in other folders only; the conflict with #3027 in this README has a stated order in the description. Their heads were not read beyond the conflict list.

## Source issues

- none

## For the human reviewers

- none
