# Review of PhiGammaModulesAndIwasawaCohomology (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `30a5c54`, so this round read the pull request's title and description against the head and re-resolved this README's citations of PadicPeriodRings, whose own text changed in the meantime. Every cited section still exists and still states what is cited, and no sentence of the description is contradicted by this folder's change (27 lines of section numbers against the base). There is no finding, no small correction and no format note; the human reviewers' decision on the new numbering of PadicPeriodRings was applied.

## Previous findings

The previous review, of `30a5c54`, had no finding, no small correction and no format note; nothing is carried.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §7.4 Needs, "PadicPeriodRings §§2.8, 3.1–3.3, 6.1, 7.1–7.3 de Rham criterion" (lines 2782, 2796, 2808), against supplier §2.8 part 3 at this head | `η = χ`; `η` trivial; `η` ramified of finite order | `χ`: `η(I_K)` infinite, `H⁰ = H¹ = 0`, matching parts 1–2 at `i = 1`; trivial: `H⁰ = K`, `H¹ = K·[log χ]`; finite order: dimension 1 after finite descent | criterion still part 3 of §2.8; consistent | none |
| §4.6/§5 Needs, "PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" (lines 2286, 2319, 2424), against the passages the supplier gained in §5.5 and §7.2 | line `K·t` in `B_dR⁺` and in `B_dR`; `u ↦ ℓ_p + c`, `c = 0` and `c ≠ 0` | `g(t) = χ(g)t`: stable; `θ(t) = 0`: not a unit in `B_dR⁺`, unit in `B_dR`; branch change shifts image of `u` by `c ∈ K`, `N_p(u) = −1` unchanged | new passages lie inside cited ranges; nothing cited moved | none |
| §1.3 Needs, "PadicPeriodRings §§1.1–1.9 normalized trace estimates" (lines 754, 766) | `R_m` on `K_n`, `n = m`, `n = m+1` | `n = m`: `R_m = id`; `n = m+1`: `[K_{m+1}:K_m]⁻¹·Tr`, identity on `K_m`; supplier §1.6 heading and §2.8 API agree | resolves | none |

The rows for the untouched statements stand as in the previous review, of `30a5c54`.

- Cross-roadmap citations resolved: all 15 mentions of PadicPeriodRings in the README (lines 45, 552, 703, 720, 754, 766, 2286, 2319, 2424, 2782, 2796, 2808, 3077, 3180, 3240) against its 8 layers and 42 section headings at this head; every cited number exists. Its change since `30a5c54` (116 README lines) alters no heading; it adds the semistable tensor embedding to §5.5 and the stable-period-line statements to §7.2.
- Supplier passages opened at this head: PadicPeriodRings §2.8 in full, §5.5 (branch parameter), §7.2 (period lines), the ownership paragraph after §7.4; PadicHodgeTheory §3.1 (imports §7.2); SelmerLengthBoundsAndLocalLifting (cites NoncommutativeAndEquivariantIwasawa §F.6).
- The pull request's text against the head: eight layers and 42 sections (counted), the eight layer titles, the merge base `e13c39f`, "Suggested.lean changes … documentation only" (the diff of every `Suggested.lean` against the base touches comments only; this folder's is unchanged), §7.2 owning the period-line classification, §5.5 giving the branch parameter `c ∈ K`, the §F.6 attribution, and the stated order with #3027 (it retains the migrated citations when it merges after) all agree with the head. The description says the consumers on main are repaired by citation changes; that is exactly this folder's change.
- Source locators checked against a text: none; the folder is unchanged and no section of the seeded sample contains a changed line.
- Library declarations: no Lean changed; the two elaborated signatures (`truncatedWittFrobenius`, `wittProjective_of_flat_phi`) agree with the README, no binder lost.
- Record: against the merge base the folder changes 27 README lines, all section numbers of PadicPeriodRings; no layer, heading or Lean declaration removed, retitled or added.
- Automatic checks: all passed. Dependency check output: `depcheck: 46 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as the only warning. Changes outside the folder: 47 files, all in roadmap folders that are this pull request's own.

Overlap check: read PadicHodgeTheory, PadicHodgeRegulators, SelmerIwasawaCohomology, WachLatticesOverTheCyclotomicTower; nothing shared (the folder is unchanged and no object moved).

Source independence: changed passages only; the folder has no changed passage since `30a5c54`, so 0 passages were compared with 0 sources; largest share KPX, 64 of about 115 keyed locators; contents not compared, no layer being added, removed or reordered.

Research link: Layers 3–7 state the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao for relative (φ,Γ)-modules, with Cherbonnier–Colmez overconvergence, Kedlaya–Liu relative realizations and Berger's Wach modules as inputs, used by Lei–Loeffler–Zerbes in the Iwasawa theory of modular forms. Rests on the README's summary and its References.

## Not verifiable

- The seeded sample's sections (0.2, 2.3, 2.8, 3.2, 3.7, 3.8, 4.2, 4.4, 4.5, 5.1, 5.6, 5.7, 6.3, 7.1, 7.4) were not re-read against their sources: the folder has no changed line, and the README flags no locator as unverified.
- The description's counts for the whole pull request (977 roadmaps validated, 2,326 external citations resolved, 406 open pull requests audited) and its statements about other folders beyond those listed above were not recomputed here.
- Seven further open pull requests (#4186, #4189, #4349, #4355, #4396, #4628, #4629) conflict with this one in other folders only; the description names each with its order. Their heads were not read.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers of PadicPeriodRings was applied: this folder's 27 changed lines only follow the new numbers, and each citation points to the section that states what is cited.
