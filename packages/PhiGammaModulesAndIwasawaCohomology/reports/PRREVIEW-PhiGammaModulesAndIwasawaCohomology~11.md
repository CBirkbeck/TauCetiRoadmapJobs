# Review of PhiGammaModulesAndIwasawaCohomology (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 24 changed lines since `ffd6ddd`. The change renumbers this roadmap's citations of PadicPeriodRings to that roadmap's new sections; each of the twelve changed citations was resolved against PadicPeriodRings at this head and against its text at the merge base, and all twelve point at the sections that now hold the cited material. One citation in the supplier contracts was not renumbered and now names sections that do not contain what it says they supply: that is the one finding, repaired by changing one range. There are two small corrections and no format note; nothing is left for a human to decide.

## R01 (P2) — The supplier contract still says PadicPeriodRings "§§3–4.3" supply `B_cris`, `B_st`, the invariant functors, regularity and the fundamental sequence, and at this head those sections contain none of them

An implementer who reads the contract to find where the crystalline and semistable rings come from is sent to the wrong part of the supplier, and the sentence disagrees with the renumbered Needs lines of §§5.6a, 5.7, 6.0 and 7.4 of the same README. In `## Exact supplier contracts`, under "From the period, cohomology and geometric roadmaps" (lines 3181–3183), the untouched sentence reads: "Its §§3–4.3 supply `B_cris`, `B_st` and `B_dR`, their structure maps, invariant functors, regularity and the underlying fundamental period sequence."

At the merge base this was right: §3 was the principal divided-power envelope and §§4.1–4.3 the period carriers, the invariant functors, and the fixed fields, regularity and fundamental identity. At this head PadicPeriodRings Layer 3 is "De Rham period rings" (§§3.1–3.3) and Layer 4 is "The principal Fontaine divided-power envelope" (§§4.1–4.3). `B_cris` is constructed in its §5.1, `B_st` in §5.5, the functors `D_cris`, `D_st`, `D_dR` in §6.1, regularity in §7.2 and the fundamental exact sequence in §7.4. Of the things the sentence lists, §§3–4.3 now supply only `B_dR`. The description's sentence "Supplier-contract prose and documentation-only citations were also updated" is therefore not yet true of this folder.

The smallest change: replace "Its §§3–4.3" by "Its §§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3 and 7.1–7.4", the range the scope paragraph (line 3077) already uses for the same material.

## C01 — Four renumbered Needs lines name sections for a purpose those sections do not serve

The Needs lines of §1.3 (lines 754 and 766) cite "PadicPeriodRings §§1.1–1.9, 3.1–3.3 normalized trace estimates", and those of §1.2 (lines 703 and 720) cite the same range for "Tate–Sen estimates". In the supplier at this head the trace ideals, tower estimates and normalized traces are §§1.4–1.6 and the Tate–Sen calculation ends at §1.9; §§3.1–3.3 are the de Rham completion, its topology and the logarithmic period, and contain no trace estimate. The range is a faithful translation of the old "§§1.1–1.5" (whose §1.5 was the de Rham rings), so nothing is wrong that was right before; but the supplier now gives each section its own prerequisites, and these lines put an implementer of the overconvergent lattice behind the de Rham period rings without saying why. If §§1.2–1.3 do not use `B_dR`, the lines would read "PadicPeriodRings §§1.1–1.9"; if they do, a word naming that use would help. The same holds, more mildly, for "§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 de Rham criterion" in §7.4 (lines 2782, 2796, 2808), where the crystalline and semistable rings of Layer 5 and the fundamental sequence of §7.4 are not part of a de Rham criterion.

## C02 — The description does not name the other open pull request that changes this roadmap

Pull request #3027 also changes `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/README.md`, and the two heads conflict in that file. The description lists #4172, #4355, #4396, #4628 and #4629 as overlapping but not #3027. The order matters here beyond the textual conflict: #3027 adds §§6.4–6.6 whose Needs lines cite PadicPeriodRings by the old numbering ("§§4.1–4.3" and "§§1.1–1.5", at its lines 2642, 2684 and 2751), and it leaves the eleven older citations in the old numbering too. Whichever of the two merges second has to carry the renumbering into the other's text. One sentence in the description saying which is rebased on which would settle it.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Supplier contract, "Its §§3–4.3 supply `B_cris`, `B_st`, …" (lines 3181–3183) | supplier headings at head against the merge base | base: §3 envelope, §4.1 carriers, §4.2 functors, §4.3 regularity; head: §§3.1–3.3 de Rham, §§4.1–4.3 envelope; `B_cris` §5.1, `B_st` §5.5, functors §6.1, sequence §7.4 | citation names the wrong sections | R01 |
| Supplier contract, "§§1.1–1.9, 3.1–3.3 supply the completed algebraic closure … de Rham periods" (line 3180) | six listed items | `ℂ_p` action §1.1; fixed fields §1.2; traces §1.6; Tate–Sen §§1.4–1.9; topologized `B_dR` §§3.1–3.2; all inside the range | resolves | none |
| §1.2 and §1.3 Needs, "§§1.1–1.9, 3.1–3.3" (lines 703, 720, 754, 766) | old range §§1.1–1.5 | old five subjects (action, Ax–Sen–Tate, traces, Tate cohomology, de Rham rings) lie in new §§1.1–1.9 and 3.1–3.3; no trace estimate in §§3.1–3.3 | resolves; broader than its label | C01 |
| §5.6a, §6.0, §7.4 Needs, "§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" (lines 2286, 2424, 2782, 2796, 2808) | old range §§4.1–4.3 | old §4.1 carriers → new Layers 3 and 5; old §4.2 functors → §§6.1–6.3; old §4.3 → §§7.1–7.4; 16 sections named, all exist | resolves | none |
| §5.7 reexport, sequences "on the period topologies of PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" (line 2319) | `V = ℚ_p(1)`, `K = ℚ_p` | topologies at §3.2 and §5.6, sequence at §7.4; `D_dR/Fil⁰ = ℚ_p·t⁻¹e` of dimension 1; `φ(t⁻¹e) = p⁻¹t⁻¹e`, so `D_cris^{φ=1} = 0`, `H⁰ = 0`; exponential injective, image of dimension 1 in `H¹` of dimension 2 | agrees with "its image is `H¹_e`" | none |
| Fundamental sequence cited from supplier §7.4 | constants; `t`; `t⁻¹` | `ℚ_p ⊂ B_dR^+ = Fil⁰`, composite zero; `φ(t) = pt ≠ t`, so `t ∉ B_cris^{φ=1}`; `t⁻¹` nonzero in `B_dR/Fil⁰` | consistent | none |
| §7.4 de Rham criterion (untouched, cites the renumbered sections) | `δ = χ`; `δ` of non-integral weight | `g(t⁻¹e) = χ(g)⁻¹χ(g)t⁻¹e`, so `D_dR` has dimension 1; non-integral weight: every `(ℂ_p(δ)(i))^{G_K} = 0` by supplier §2.8, so `D_dR = 0` | inputs at §§2.8, 3.3, 6.1, 7.1–7.3 of the supplier | none (see C01) |
| Scope paragraph, "§§0.4–0.6, 1.1–1.9, 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" (line 3077) | old "§§1–4" | old §1.6 (logarithm, inertia, tower) → §§0.4–0.6; old §2 → §§2.1–2.8; old §3 → §§4.1–4.3; old §4 → Layers 5–7 with §§3.1–3.3; 39 sections, all exist | resolves | none |
| Headline `wittProjective_of_flat_phi` (unchanged) | elaborated type against the README | `0 < n`, perfect `R` of characteristic `p`, finitely presented, flat over `ZMod (p^n)`, additive bijection semilinear for the truncated Witt Frobenius; no binder lost | elaborates | none |

- Supplier sections opened at this head: PadicPeriodRings §§3.1–3.3, 5.6, 6.1, 7.1, 7.2, 7.4 in full or in their opening paragraphs, and all 42 section headings; at the merge base its 14 headings and §§1.5 and 3.
- Cross-roadmap citations resolved: the 12 changed citations and the 4 untouched mentions of PadicPeriodRings (lines 45, 552, 3181–3183, 3241); one fails (R01).
- Source locators checked against a text: none. The change alters no source locator; of the seeded sample only §§5.7 and 6.0 contain a changed line, and in each the changed line is the citation of PadicPeriodRings, resolved above.
- Library declarations: the change adds no Lean; the two elaborated signatures were compared with the README statement.
- Record: the README at the merge base has 8 layers; the head removes, retitles and adds none; no heading and no Lean declaration is removed or added.
- Automatic checks: all passed. Dependency check output: `depcheck: 52 roadmaps, 233 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PhiGammaModulesAndIwasawaCohomology/Suggested.lean` gives `declaration uses sorry` (line 65) as the only warning. The file is unchanged, so the one-tactic probe was not repeated.
- Previous review: it read another pull request's text of this folder (#3027), had no finding, and its remarks concern §§6.4–6.6, which this head does not contain. Changes outside the folder: 45 files, all in the roadmap folders that are this pull request's own.

Overlap check: read PadicHodgeTheory, PadicHodgeRegulators, SelmerIwasawaCohomology, WachLatticesOverTheCyclotomicTower; nothing shared (the change moves no object; PadicHodgeRegulators and WachLatticesOverTheCyclotomicTower cite this roadmap's §§5.7 and 6.0–6.3 as its own).

Source independence: changed passages only; the 12 changed lines are section numbers of another roadmap and carry no prose from a source, so 12 passages were compared with the supplier's headings and 0 with sources, none shared; largest share KPX, 64 of about 115 keyed locators; contents not compared, the change adding, removing or reordering no layer.

Research link: Layers 3–7 state the finiteness, duality and triangulation theorems of Kedlaya–Pottharst–Xiao for relative (φ,Γ)-modules, with Cherbonnier–Colmez overconvergence, Kedlaya–Liu relative realizations and Berger's Wach modules as inputs, used by Lei–Loeffler–Zerbes in the Iwasawa theory of modular forms. Rests on the README's summary and its References.

## Not verifiable

- The seeded sample's sections outside the change (0.2, 0.6, 1.0b, 1.0c, 1.1a, 2.7, 3.6, 4.3, 6.1, 6.3, 7.2, 7.6, 7.7, and the source locators of 5.7 and 6.0) are untouched and unaffected, and were not re-read against their sources in this review of the change.

## Source issues

- none

## For the human reviewers

- none
