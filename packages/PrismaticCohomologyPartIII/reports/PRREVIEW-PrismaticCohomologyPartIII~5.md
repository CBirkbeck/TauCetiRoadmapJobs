# Review of PrismaticCohomologyPartIII (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 16 changed lines since `ffd6ddd`. The eight citations of PadicPeriodRings that the change rewrites were each resolved against PadicPeriodRings at this head and are correct, and the passages they sit in (§§7.13–7.16, the examples of §7.14 and §7.18, §7.0a) agree with the supplier's conventions and with the source. One finding: twelve further lines of this README, all `*Needs:*` lines and supplier-table cells, still cite PadicPeriodRings by the numbering this pull request replaces, and at this head those numbers name other mathematics. There is one small correction, to the description, and no format note; nothing is left for a human to decide.

## R01 (P2) — Twelve supplier citations of PadicPeriodRings keep the old numbering, and at this head those sections are about something else

An implementer who follows a `*Needs:*` line of Layer 7 to PadicPeriodRings lands in the wrong section: the pull request renumbers that roadmap (eight layers, 42 sections, no table of former numbers) and updates only the eight citations of it in this README that are written without code font. The twelve written as `` `TauCetiRoadmap.PadicPeriodRings` `` are unchanged, so the supplier contract of Layer 7 now names sections that do not hold what it says they hold.

How I know: in `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, §1.5 is "Algebraic descent and exact trace preimages" (Sen-tower trace descent, no `B_dR^+`); Layer 3 is "De Rham period rings" (no `A_cris`, no divided-power envelope); §4.1 is "The principal algebraic divided-power envelope", §4.2 "The universal property and independence of presentation", §4.3 "Completion and the integral logarithmic period" (no `B_dR^+`, no Frobenius, no period functor, no crystalline predicate). The `B_dR^+` discrete valuation ring is §3.1, `t = log[ε]` §3.3, `A_cris` §4.3, the crystalline carriers, Frobenius and the embedding into `B_dR^+` §5.1, the functors `D_cris`, `D_st`, `D_dR` §6.1, fixed fields §7.1, regularity §7.2, the crystalline predicate §7.3, the fundamental sequence §7.4. The stale lines, with the numbers the changed lines of this same README already use for the same objects:

| Place in `TauCetiRoadmap/PrismaticCohomologyPartIII/README.md` | Cites | Should cite |
| --- | --- | --- |
| §7.0, alias of `FilteredBundle.untiltCompletion` (line 782) | §4.1, for `B_dR⁺` | §3.1 |
| §7.0, two `*Needs:*` lines (lines 790, 815) | §§3 and 4.1 | §§3.1–3.3, 4.1–4.3, 5.1–5.6 |
| §7.13 `*Needs:*` (line 1114) | §§1.5 and 4.1 (`B_dR^+`, its valuation); §3 (`ε`, `log[ε]`, the envelope) | §§3.1–3.3; §§4.1–4.3 |
| §7.14 `*Needs:*` (line 1126) | §3 (`A_crys`); §4.1 (Frobenius, `A_crys → B_dR^+`); §§4.2–4.3 (functors, predicate, regularity) | §§4.1–4.3; §5.1; §§6.1–6.3, 7.1–7.4 |
| §7.15 and §7.22 `*Needs:*` (lines 1138, 1282) | §§4.2–4.3 (period functors, crystalline and de Rham predicates) | §§6.1–6.3, 7.1–7.4 |
| §7.16 `*Needs:*` (line 1150) | §4.1 (`B_dR^+`) | §§3.1–3.3 |
| §7.24 `*Needs:*` (line 1306) | §4.2 (period functors) | §§6.1–6.3 |
| Layer 7 Dependencies (line 1396) | §§1.5 and 3–4.3 | §§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 |
| Supplier table, first row for PadicPeriodRings (line 1453) | §§1.5, 3 and 4.1 | §§3.1–3.3, 4.1–4.3, 5.1–5.6 |
| Supplier table, second row, first cell (line 1454) | §§4.2–4.3 | §§6.1–6.3, 7.1–7.4 (as its second cell already says) |

The smallest change is to replace the numbers in these twelve lines as in the last column; nothing else in the lines needs to move.

## C01 — The description says every consumer citation of PadicPeriodRings resolves to the new sections; in this folder twelve do not

The description's validation list says "Checked parsed consumer citations to PadicPeriodRings across the roadmap tree: all resolve to the new sections or layers. Supplier-contract prose and documentation-only citations were also updated." At this head the twelve lines of R01, among them both supplier-table rows, carry the former numbers. Once R01 is repaired the sentence is true as it stands; otherwise it would read "the citations written without code font were updated; the `*Needs:*` lines and supplier-table rows of PrismaticCohomologyPartIII were not".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions (line 27): rings, functors, fixed fields from PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | each range opened at the head | 3.1 `B_dR^+` DVR; 4.1–4.3 envelope, `A_cris`; 5.1 carriers; 6.1 `D_cris`, `D_st`, `D_dR`; 7.1 fixed fields `K₀`, `K` | all five ranges hold what is cited | none |
| §7.13 normalisation (line 1110): rings are those of §§3.1–3.3, 4.1–4.3, 5.1–5.6 with `θ̃ = θ∘φ⁻¹` | BS23-FCRYS Notation 5.1 (BS23-FCRYS lines 568–587, printed p. 15); supplier §§3.1, 4.3, 5.1 | source: `ξ̃=[p]_q`, kernel of `θ̃`; `A_crys` envelope of `θ=θ̃∘φ`; `B_dR^+` completion at `θ̃`. Supplier uses `ker θ` | agree after the stated twist by `φ` | none |
| §7.14 (line 1122): crystalline representations, `D_crys`, `D_dR` from §§6.1–6.3, 7.1–7.4 | supplier §6.1, §7.3; BS23-FCRYS Proposition 5.3 (line 613, p. 16) | §6.1 defines the three invariant functors without finiteness; §7.3 defines crystalline by `α_cris` an isomorphism | resolves; locator and page correct | none |
| §7.15 full faithfulness (sampled; its `*Needs:*` is line 1138) | BS23-FCRYS Theorem 5.6 proof, Construction 5.5, Remark 5.7 (lines 644–681, p. 17) | faithfulness over `X`, `Y` and every Čech term; fullness uses only full faithfulness of Fargues' functor; all on printed p. 17 | statement supported; citation stale | R01 |
| §7.16 (line 1146): `B_dR^+(O_C)` is the usual DVR, §§3.1–3.3, 5.1–5.6 | supplier §3.1; BS23-FCRYS Construction 6.2 (line 771) | §3.1 proves complete DVR with residue field `C` for every complete algebraically closed `C`; product of two `O_C` gives a product, not a DVR | resolves; negative control consistent | none |
| Example §7.14 (line 1372): `O_Δ{1}` gives `Z_p(1)`, `W(k)` with `p⁻¹φ`, fixing `D_crys` against §§6.1–6.3 | covariant `D_cris(Q_p(1))` in the supplier's conventions | `φ(t)=pt`, so `D_cris(Q_p(1)) = K₀·t⁻¹` with `φ = p⁻¹`; filtration jump `−1` | same sign on both sides | none |
| Example §7.18 (line 1376): plus sequence against §7.4's `φ=1` form | `n = 0`; multiplication by `t⁻ⁿ` | `n=0`: `(B_crys^+)^{φ=1} = Q_p`, `B_dR^+/Fil⁰ = 0`; `t⁻ⁿ` sends `φ=pⁿ` to `φ=1` and `B_dR^+/Filⁿ` into `B_dR/B_dR^+` | §7.4 states `0→Q_p→B_cris^{φ=1}→B_dR/Fil⁰→0`: the `φ=1` form, as said | none |
| §7.0a and supplier table, second cell (lines 1416, 1454): §§6.1–6.3, 7.1–7.4 | supplier §§6.1, 7.1, 7.4 | covariant functors, fixed fields `K₀`, `K`, fundamental sequence | resolves; the first cell of the row does not | R01 |
| Stale citations (R01) | supplier §1.5, Layer 3, §§4.1–4.3 at the head | §1.5 trace descent; §4.1 algebraic envelope; §4.2 universal property; §4.3 completion | none holds `B_dR^+`, Frobenius, functors or the predicate | R01 |

- Previous finding (`letI` in two theorem signatures): repaired; `Suggested.lean` lines 68 and 90 carry the instance as a binder, "`[HasExt.{w} (Sheaf`", and no `letI` or `haveI` remains in the file.
- Cross-roadmap citations resolved: 20 of PadicPeriodRings (8 changed, all correct; 12 unchanged, all stale), against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, which has no table of former numbers.
- Source locators read: 6 in BS23-FCRYS (Notation 5.1; Proposition 5.3; Construction 5.5; Theorem 5.6 with the proof of full faithfulness; Remark 5.7; Construction 6.2), each on the printed page the README gives. Of the seeded sample, §7.15 and §7.0 fall in affected passages: §7.15 was read against its source; the affected line of §7.0 is a supplier citation with no source text. The other sampled targets lie in text the change does not touch.
- Library declarations opened: none; the change touches no Lean line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: three `declaration uses sorry` warnings (lines 64, 86, 100), nothing else. The five elaborated signatures are unchanged from `main`.
- Dependency check: `depcheck: 52 roadmaps, 239 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. PadicPeriodRings is at place 24 of the merge order, this roadmap at 92.
- Record against the merge base: no heading, layer, item or Lean declaration removed, added or renumbered; the diff changes section numbers inside eight sentences.
- Changes outside the folder: all 46 changed files lie in roadmap folders the pull request owns.
- Overlap check: read PrismaticCohomology, PrismaticCohomologyPartII, PrismaticCohomologyPartIV, AInfCohomology (scope sections) and PadicPeriodRings; nothing shared. Period carriers and invariant functors are owned by PadicPeriodRings, as this README's scope paragraph says; the changed passages state no object.

Source independence: changed passages only; 8 changed passages are section numbers with no source text; 3 affected passages (§§7.13, 7.14, 7.15) compared with 1 source, BS23-FCRYS, none shared beyond formulas; largest share BS23-FCRYS; contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layer 6 is the étale comparison and syntomic theory of Bhatt–Scholze (2022) and Bhatt–Morrow–Scholze (2019); Layer 7 is the Bhatt–Scholze theorem (arXiv 2021, v2) that prismatic F-crystals on `Spf(O_K)` are lattices in crystalline representations. Rests on the README's summary and references and on BS23-FCRYS Theorem 5.6 as read.

## Not verifiable

- The sampled targets of Layer 6 and of §§7.1, 7.3, 7.12, 7.19, 7.25 were not read against their sources this round: they lie in text the change neither touches nor affects.

## Source issues

- none

## For the human reviewers

- none
