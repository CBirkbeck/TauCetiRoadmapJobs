# Review of ModularSymbolsPadicLFunctions (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 10 changed lines since `ffd6ddd`. The five edited citations of PadicPeriodRings were read against that roadmap's README at the merge base and at this head, and each new section list is where the cited content now stands. One supplier citation was left behind: the PadicPeriodRings row of the table under "Direct roadmap prerequisites" still gives the old numbers, which at this head name sections on trace descent and the divided-power envelope, not the crystalline rings and period functors it is cited for (one finding, P2). There is one small correction and no format note; nothing is left for a human to decide.

## R01 (P2) — The PadicPeriodRings row of the supplier table still cites "§§1.5, 3 and 4.1–4.3", which at this head are other sections than the ones it describes

A reader who follows the supplier table to find the crystalline structures and the invariant functors used in §3.0 lands on sections that contain neither, and the table now disagrees with the five citations this pull request corrected in the same README.

The row, in `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md` under "Direct roadmap prerequisites" (line 2730), reads "§§1.5, 3 and 4.1–4.3: topological period rings, crystalline structures and invariant functors". In `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, §1.5 is "Algebraic descent and exact trace preimages" (a statement about trace ideals in the cyclotomic tower), and §§4.1–4.3 are the principal algebraic divided-power envelope, its universal property and its completion; the words `D_cris` and "invariant functor" do not occur in Layer 4. The crystalline carriers with Frobenius are §5.1, the invariant functors §§6.1–6.3, and the fixed fields and regularity §§7.1–7.4. At the merge base the same numbers were right: §1.5 was "The topological de Rham period rings", §3 the divided-power envelope, §§4.1–4.3 the period carriers, the invariant functors and the fixed fields. The pull request's description says that supplier-contract prose citing PadicPeriodRings was updated; this row was not.

The smallest change: write the row's sections as the *Needs:* line of the Galois and crystalline-period adapter (line 1734) and the Layer 3 Dependencies (line 2049) now do, "§§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4", keeping its description.

## C01 — Two citations give §§3.1–3.3 the title "The topological de Rham period rings", which no heading of PadicPeriodRings carries any more

In the *Needs:* line of the criticality and decency definitions of §3.0 (line 1807) and in "Scope and ownership" (line 2531) the new section numbers are followed by the old title of §1.5 in parentheses. At this head the three sections are titled "The canonical de Rham completion and its Galois action", "The canonical topology and filtered multiplication" and "The logarithmic period and the associated graded", and their layer "De Rham period rings", so a reader who searches the supplier for the quoted title finds nothing. The numbers are right. The parenthesis would read correctly as "(De Rham period rings: completion, topology and logarithmic period)", or could be dropped as in the supplier-contract sentence at line 2701.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §3.0 decency: `H¹_g` uses the kernel of `H¹(ℚ_p, ad ρ_f) → H¹(ℚ_p, B_dR ⊗ ad ρ_f)`; *Needs:* now PadicPeriodRings §§3.1–3.3 (line 1807) | `V = ℚ_p` trivial, `K = ℚ_p`; `V = ad ρ_f`, weight `k + 2` | `H¹(ℚ_p, ℚ_p)` has dimension 2 (unramified, `log χ`); kernel is the unramified line, dimension `0 + 1 = 1`. For `ad ρ_f`: Hodge–Tate weights `±(k+1), 0, 0`, `dim D_dR/Fil⁰ = 1`. Supplier: action §3.1, canonical topology §3.2, `g(t) = χ(g)t` §3.3 | Pass |
| Old PadicPeriodRings §1.5 against new §§3.1–3.3, item by item (lines 1807, 2531, 2701) | 8 items of the base text | Mathlib carriers, `θ_dR`, complete DVR, Galois action: §3.1; inverse-limit and inductive-limit topologies, fixed-stage multiplication: §3.2; `t` uniformizer, `Filⁱ = tⁱB_dR^+`, `grⁱ ≃ C(i)` and the 3 Checks: §3.3. 8 of 8 found | Pass |
| Old "§§1.5, 3–4" against new "§§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" (lines 1734, 2049) | 5 old headings, 19 new sections | old §3 (envelope) → Layer 4, 3 sections; old §4.1 (carriers) → Layer 5, 6 sections; old §4.2 (functors) → Layer 6, 3; old §4.3 (fixed fields, regularity) → Layer 7, 4; old §1.5 → 3 sections | Pass |
| §3.0 adapter Check: weight two, trivial `ε`, dual of determinant `χ_cyc` has crystalline determinant `p` (lines 1719–1721), against the cited §§5.1 and 6.1 | `ℚ_p(−1)` and `ℚ_p(1)` in covariant `D_cris = (B_cris ⊗ V)^{G}` | `ℚ_p(−1)`: invariant `t ⊗ e`, `g`: `χ·χ⁻¹ = 1`, `φ = p`. `ℚ_p(1)`: invariant `t⁻¹ ⊗ e`, `φ = p⁻¹`. Supplier §5.1 has `φ(t) = pt`, `g(t) = χ(g)t`; §6.1 the covariant functor | Pass |
| Supplier-table row for PadicPeriodRings (line 2730), touched by R01 | each cited id at this head | §1.5: trace descent, 0 period rings; Layer 3: de Rham rings; §§4.1–4.3: envelope, 0 occurrences of `D_cris`, "invariant functor"; needed content at §5.1, §§6.1–6.3, §§7.1–7.4 | Fail: R01 |
| `eichlerShimura`, `critical_values_algebraic` (`Suggested.lean`, unchanged) | elaboration at the pins | 2 `sorry` warnings (lines 75, 100), no error; file byte-identical to the merge base | Pass |

- Previous AI review of this folder: accepted with no finding (it read the pull request that added the roadmap); nothing to recheck.
- Source locators checked against a text: 0; the changed passages add or alter no source locator, and no target of the seeded sample (0.1–0.5, 0.8, 1.1, 2.1, 2.3, 2.5, 3.1, 3.3, 3.4, 4.2, 4.3) falls in a changed or affected passage (all five edits lie in §3.0, the Layer 3 Dependencies, "Scope and ownership" and the supplier contracts).
- Cross-roadmap citations resolved: 6 of PadicPeriodRings (lines 1734, 1807, 2049, 2531, 2701, 2730) against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head and at `ffd6ddd`; 5 correct, 1 stale (R01). Supplier sections opened: §§1.5, 3.1–3.3, 4.1–4.3, 5.1, 6.1 and the headings of Layers 5–7.
- Record of the roadmap: the head removes or renumbers no layer, section or item of this README (5 lines replaced by 5); `Suggested.lean` unchanged.
- Dependency check output: `depcheck: 52 roadmaps, 240 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The automatic checks all passed; `lake env lean` on `Suggested.lean` gives the two `sorry` warnings only.
- Files changed outside the folder: 45, all in the other roadmap folders this pull request owns; none elsewhere.
- Pull request text: the title and description are about PadicPeriodRings and say that consumer citations were updated across the roadmaps; for this folder that is what the diff does, except for the row of R01, which contradicts "Supplier-contract prose and documentation-only citations were also updated". It adds no roadmap, removes no section or declaration and changes no supplier of this folder.
- Two other open pull requests that revise this README elsewhere leave the six PadicPeriodRings citations as on `main`; whichever merges second must keep this pull request's numbers. The description already says their changes are not included.

Overlap check: read PadicFamilies, ModularIwasawaMainConjectures, ModularForms; nothing newly shared (the change moves no object: `B_dR`, the crystalline rings and the period functors stay owned by PadicPeriodRings and are cited, not restated; PadicFamilies and ModularIwasawaMainConjectures cite this roadmap's §§0.4, 0.6, 1.1–1.3, 2.5 and 3.0, all unchanged).

Source independence: changed passages only; 5 changed passages compared with 1 text (the supplier README they cite) and 0 sources, since they consist of section numbers and one retained title, none shared; largest share [PS], 66 of about 153 locators as counted when the roadmap was reviewed in full; contents not compared (the diff adds, removes and reorders no layer).

Research link: The README's layers reach the Pollack–Stevens construction of p-adic L-functions by overconvergent modular symbols (2011), their critical-slope sequel (2013), Bellaïche's critical p-adic L-functions and Pollack's supersingular decomposition; PadicFamilies and ModularIwasawaMainConjectures consume them. Rests on the README's summary and references.

## Not verifiable

- none in the changed or affected passages (they carry no source locator).

## Source issues

- none

## For the human reviewers

- none
