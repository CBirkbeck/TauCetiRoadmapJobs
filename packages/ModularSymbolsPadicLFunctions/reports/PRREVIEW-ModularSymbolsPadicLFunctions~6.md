# Review of ModularSymbolsPadicLFunctions (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since `a7a9df2`. The one finding of the previous review (the PadicPeriodRings row of the supplier table) and its small correction (the stale section title in two citations) are both repaired, and each cited section of PadicPeriodRings, read again at this head, holds what it is cited for. There is no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- R01 — repaired: the row under "Direct roadmap prerequisites" (line 2730) now reads "§§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4: topological period rings, crystalline structures and invariant functors", the same list as lines 1734 and 2049.
- C01 (small correction) — repaired: lines 1807 and 2531 now read "PadicPeriodRings §§3.1–3.3 (De Rham period rings: completion, topology and logarithmic period)", which is the layer title and the subjects of its three sections.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Supplier-table row for PadicPeriodRings (line 2730) | each of the 19 cited section ids at this head | 3 + 3 + 6 + 3 + 4 = 19 headings exist; §§3.1–3.3 `B_dR` and topology, 4.1–4.3 envelope and `A_cris`, 5.1 `φ(t) = pt`, 6.1 `D_cris`, `D_dR`, 7.1 fixed fields `K₀`, `K` | Pass |
| §3.0 decency: `H¹_g` as kernel of `H¹(ℚ_p, ad ρ_f) → H¹(ℚ_p, B_dR ⊗ ad ρ_f)`; *Needs:* PadicPeriodRings §§3.1–3.3 with the new title (lines 1807, 2531) | `V = ℚ_p`, `K = ℚ_p` | `dim H¹(ℚ_p, ℚ_p) = 2`; kernel is the unramified line, `dim = dim D_dR/Fil⁰ + dim H⁰ = 0 + 1 = 1`. Supplier: Galois action §3.1, topology §3.2, `g(t) = χ(g)t` §3.3; layer title "De Rham period rings" | Pass |
| §3.0 adapter Check: dual of `χ_cyc` has crystalline determinant `p` (unchanged text), against §§5.1 and 6.1 as the supplier changed them since `a7a9df2` | `ℚ_p(−1)`, `ℚ_p(1)` in covariant `D_cris` | `ℚ_p(−1)`: invariant `t ⊗ e`, `φ = p`; `ℚ_p(1)`: `t⁻¹ ⊗ e`, `φ = p⁻¹`. §5.1 still has `φ(t) = pt`, `g(t) = χ(g)t`; `B_cris ≃ B_cris⁺[1/t]` for each basis | Pass |

The rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Source locators checked against a text: 0. The three changed lines carry no source locator; of the seeded sample only "3.0 Critical eigensymbols and local analytic families" contains a changed line, and that line is a supplier citation.
- Cross-roadmap citations resolved: all 6 citations of PadicPeriodRings (lines 1734, 1807, 2049, 2531, 2701, 2730) against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head; 6 of 6 correct. Sections opened: §§3.1–3.3, 5.1, 6.1, 7.1, 7.2 and the headings of Layers 0–7. The supplier's own change since `a7a9df2` (ideal-based `A_cris`, `B_cris` localised without a Tate basis) keeps every fact cited here.
- Record of the roadmap: against the merge base the folder differs by 6 replaced lines of the README; no layer, section or item removed or renumbered; `Suggested.lean` unchanged.
- Dependency check output: `depcheck: 50 roadmaps, 230 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: the two `sorry` warnings (lines 75 and 100), no error.
- Files changed outside the folder: only in the other roadmap folders this pull request owns.
- Pull request text: for this folder the description (consumer citations of PadicPeriodRings updated in supplier tables, Needs lists and prose; no Lean declaration changed) agrees with the head; the sentence the previous review found contradicted is now true. Its coordination paragraph names the open pull requests that touch the same consumers; none of them conflicts in this folder.

Overlap check: read PadicFamilies, ModularIwasawaMainConjectures, ModularForms; nothing shared (the change moves no object: the period rings and period functors stay owned by PadicPeriodRings and are cited, not restated).

Source independence: changed passages only; 3 changed passages compared with 1 text (the supplier README they cite) and 0 sources, since they consist of section numbers and one descriptive title, none shared; largest share [PS], 66 of about 153 locators as counted when the roadmap was reviewed in full; contents not compared (the diff adds, removes and reorders no layer).

Research link: The README's layers reach the Pollack–Stevens construction of p-adic L-functions by overconvergent modular symbols (2011), their critical-slope sequel (2013), Bellaïche's critical p-adic L-functions and Pollack's supersingular decomposition; PadicFamilies and ModularIwasawaMainConjectures consume them. Rests on the README's summary and references.

## Not verifiable

- none in the changed or affected passages (they carry no source locator).

## Source issues

- none

## For the human reviewers

- none
