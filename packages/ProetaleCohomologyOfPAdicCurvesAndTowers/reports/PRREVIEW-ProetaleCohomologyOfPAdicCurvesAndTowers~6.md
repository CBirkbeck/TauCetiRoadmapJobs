# Review of ProetaleCohomologyOfPAdicCurvesAndTowers (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 28 lines changed since `a7a9df2`, which re-point this roadmap's citations of PadicPeriodRings. The previous finding is repaired: the supplier contract and the gap contract now cite §§7.1 and 7.4, and §§5.1, 5.5 and 7.4, where the reorganised PadicPeriodRings README of this pull request has the fixed fields, the fundamental exact sequence and the crystalline and semistable rings. The previous small correction is applied as well. One format note, carried over and not blocking; nothing is left for a human to decide.

## N01 — Untouched text: over forty source locators in the README give line numbers of a text extraction

For example in §1.2 (line 154, "CDN-CURVES footnote 5, line 170") and in the Checks of §3.3 (line 367, "CDN-CURVES Proposition 4.5, lines 2051–2053"). A reader holding the paper cannot resolve a line number; the theorem, section or equation number already given beside each one suffices. The same locators are on `main`; this is for a separate pull request.

## Previous findings

- R01 — repaired: line 1002 reads "§§7.1 and 7.4: the fixed fields … and the fundamental exact sequence" and "§7.4 does not state the plus-ring sequences used here"; line 1007 reads "(§§5.1, 5.5 and 7.4)".
- C01 (small correction) — repaired: all thirteen citations read "PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.6", and the four that cited §§7.1–7.4 read "§§7.1, 7.4".
- N01 (format note) — not repaired, and not expected in this pull request: written again above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract, line 1002: "§§7.1 and 7.4: the fixed fields … fundamental exact sequence" | PadicPeriodRings §§7.1, 7.4 at this head | §7.1 states `B_cris^{G_K}=B_st^{G_K}=K₀`, `(B_dR^+)^{G_K}=B_dR^{G_K}=K`; §7.4 states `0 → ℚ_p → B_cris^{φ=1} → B_dR/Fil⁰B_dR → 0` | citation true | none |
| Contract, line 1002: "§7.4 does not state the plus-ring sequences used here" | multiply `(B_cris^+)^{φ=p}` by `t⁻¹`; element `t` | `φ(t⁻¹x) = p⁻¹t⁻¹·px = t⁻¹x`; image in `t⁻¹B_dR^+/B_dR^+ = C(−1)`, kernel `ℚ_p`; `θ(t)=0`. §7.4 has only the unfiltered sequence | true; the plus sequence is its `Fil⁻¹` step, asked for by the gap | none |
| Contract, line 1002: `φ(t) = pt`, `N_p(u) = −1` at §§5.1, 5.5 | `N_pφ = pφN_p` on `u`; wrong variant `φ(u) = u` | `N_p(φ(u)) = N_p(pu) = −p`; `pφ(N_p(u)) = pφ(−1) = −p`. Variant: `−1` against `−p` | holds; §5.1 has `φ(t)=pt`, §5.5 `N_p(u)=−1`, `φ(u)=pu` | none |
| Gap contract, line 1007: "(§§5.1, 5.5 and 7.4)" | headings and text at this head | `A_cris`, `B_cris^+`, `φ`, `θ` on plus carriers: §5.1; `B_st`, `N_p`: §5.5; sequence: §7.4; all for `C = C_K` only | sections right; gap still precise and not already supplied | none |
| §1.3 (sampled; Needs line changed), bullet `N = 0`, `M = F′ ⊗ M^{φ=p^r}` | `φ(b ⊗ m)` with `φm = p^r m`, targets `p^r` and `p^{r−1}` | `φ(b)p^r = p^r b` gives `φ(b)=b`: `(B_cris^+)^{φ=1} = ℚ_p`; `φ(b)p^r = p^{r−1}b` gives `φ(b)=p⁻¹b`: `0` | agrees with the two identities the gap asks for | none |
| §1.3 against CDN-CURVES footnote 46 and the proof at CDN-CURVES line 3844 | slopes `0, 1` and `1/2, 1/2`, `r = 1` | `Σ_{r_i ≤ 1}(1 − r_i, 1)`: `(1,1)+(0,1) = (1,2)`; `2·(1/2,1) = (1,2)`; both `(g, 2g)` at `g = 1` | holds; source defines `X_st` as `(B_st^+ ⊗ H¹_HK)^{N=0, φ=p}` | none |
| §3.3 (sampled; Needs line changed), Check citing CDN-CURVES Proposition 4.5 | read at CDN-CURVES line 2051 | source: for a leg or ghost circle and `ℓ ≠ p` the residue gives `Symb_ℓ ≅ ℤ_ℓ`; README uses residue `1` on `(T)`, so `c·dT/T` forces `c = 1` | present as cited | none |
| Thirteen lines: "PadicPeriodRings §§3.1–3.3, 5.1, 5.5–5.6" | each section at this head; symbols dropped with §§5.2–5.4 | 3.1 `B_dR^+`; 3.2 topology; 3.3 `t`; 5.1 `A_cris`, `B_cris^+`, `φ`; 5.5 `B_st`, `N_p`, branch embedding; 5.6 topologies. `A_max`, `B_max`: 0 occurrences here | all resolve; nothing used was dropped | none |

The rows for untouched statements stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved at this head: 14 changed lines, all to `TauCetiRoadmap/PadicPeriodRings/README.md` (§§3.1–3.3, 5.1, 5.5, 5.6, 7.1, 7.4 exist with the cited subjects); 0 stale. No "§§5.1–5.6", "§§7.1–7.4" or former "§4.1/§4.3" citation of PadicPeriodRings remains.
- PadicPeriodRings itself changed since `a7a9df2` (ideal-based `A_cris` and `A_max`, localisation without a Tate basis): read in §§4.1–4.3, 5.1, 5.2; section numbers and the statements cited here are unchanged.
- Source locators read: CDN-CURVES Proposition 4.5 (CDN-CURVES line 2051) and footnote 46 with the Dimension count (CDN-CURVES lines 3844–3850, 3874). The other sampled sections are untouched by the change.
- Merge base against head: 0 headings removed or added, 0 Lean declarations changed; `Suggested.lean` is identical to the merge base, so signatures and the one-tactic probe stand.
- Elaboration of `Suggested.lean`: `sorry` warnings only (lines 131, 145, 159, 272).
- Automatic checks at this head: all pass. Dependency check output: `depcheck: 50 roadmaps, 240 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Declared gaps: 4, same slugs in the README and in `packages/ProetaleCohomologyOfPAdicCurvesAndTowers/design/plan.json`; the plan still names the supplier sections of `period-rings-general-C` by the former numbering (§4.1), the README by the new one.
- Pull request text: read against this head for this folder (citations re-pointed and narrowed to the sections consumed; four Lean files changed, comments only; this folder's Lean file untouched): no sentence contradicted.

Overlap check: read PadicLocalLanglandsForGL2QpPartII, CstConjectureForDaggerVarieties, PadicHodgeTheory; nothing shared (PadicLocalLanglandsForGL2QpPartII consumes §§7.1–7.5 here; the change alters no ownership).

Source independence: changed passages only; 3 passages (lines 912, 1002, 1007) compared with 1 source text (the PadicPeriodRings README at this head) and 2 locators with CDN-CURVES, none shared; largest share CDN-CURVES, unchanged by the change; contents not compared (the diff adds, removes or reorders no layer).

Research link: The fundamental diagrams of Layers 3–5 are those of Colmez–Dospinescu–Nizioł (CDN-CURVES 2021, CDN-STEIN 2018), and Layers 6–7 are their application to Drinfeld half-spaces and the Drinfeld and Lubin–Tate towers (CDN20 2017, CDN23 2022), used by PadicLocalLanglandsForGL2QpPartII; rests on the README summary and its sources.

## Not verifiable

- SS91, IS01, DS01, NAK84, KM74, BW00: settled as uncertified; not touched by this change.

## Source issues

- none

## For the human reviewers

- none
