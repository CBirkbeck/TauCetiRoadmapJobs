# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4687 at 3b31ce5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `608f067`, and a check of the pull request's title and description against this head. The two changed lines add ModularCurves §0.10 to the *Needs:* of §R07.1.9 and to the Dependencies of Layer R07.6, which is where the quotient by a closed finite locally free subgroup is at this head; the earlier correction about them is repaired in full, and the description's sentence about this folder agrees with all 18 changed lines against `main`. Accepted with one small correction carried over from the previous review (untouched text, not blocking) and no format note. Nothing is left for a human to decide.

## C01 — Untouched text: the *Needs:* line of §R07.6.7 names no ModularCurves section although its sources sentence relies on one

The sources sentence of the model-closure targets of §R07.6.7 (line 8295) cites "ModularCurves Layers 0C and 0.10 for closure and finite flat quotients", but the *Needs:* line of the section (line 8314) lists only sections of this roadmap, so an implementer who reads the needs alone does not see the supplier of the quotient. The omission is on `main` already and the layer's Dependencies now do list 0.10. Adding "ModularCurves Layers 0C and 0.10" to that line would make the two agree.

## Previous findings

The previous report (of `608f067`) had no finding; its two small corrections are accounted for here.

- C01 (previous) — repaired: line 650, the *Needs:* of §R07.1.9 (the previous report called it §R07.1.6), reads "Layers 0C, 0.10 and `7E`"; line 8539, the Dependencies of Layer R07.6, reads "Layers 0B, 0C, 0E, 0.10, 2A and 7E". No new problem.
- C02 (previous) — not repaired: line 8314 still reads "*Needs:* §R07.1.20; §R07.1.24; §R07.1.24a; §R07.3.11; §R07.3.4; §R07.3.18; §R07.5.7." Written again as C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §R07.1.9 `BarsottiTate.connectedEtale_exact` (*Needs:* changed) | `G = μ_{p^∞} × ℚ_p/ℤ_p` over `ℤ_p`; supersingular `E[p^∞]` | `G^0_v = μ_{p^v}`, `G^0_{v+1}/G^0_v ≅ μ_p` via `x ↦ x^{p^v}`, rank `p^{v+1}/p^v = p`, so `h^0 = 1`; `h^ét = 1`; sum `2 = h`. Supersingular: `h^0 = 2`, `h^ét = 0` | holds; the Lagrange quotient is §0.10's | none |
| ModularCurves §0.10 as cited by §R07.1.9 | `R` henselian local, `G_{v+1}` finite over `Spec R`, `C = G_v` | base affine, `G_{v+1}` finite hence affine, commutative so `C` normal: §0.10's representability clause applies; §0.3 item 3 on `G × C ⇉ G` gives rank `p^{h(v+1)}/p^{hv} = p^h` | citation supplies what the sketch uses | none |
| Layer R07.6 Dependencies against §R07.6.7 model closure | `G = (ℤ/p²)` constant over `ℤ_p`, generic subgroup `ℤ/p` | schematic closure is constant `ℤ/p`, finite flat of rank `p`; quotient of rank `p²/p = p`, namely `ℤ/p` | the layer uses §0.10; Dependencies now list it | none |
| ModularCurves §0.10 Check | `𝔾_m/μ_p` over `𝔽_p` | `𝔽_p[t^{±1}]` free on `1, t, …, t^{p−1}` over `𝔽_p[t^{±p}]`: degree `p`; kernel of `t ↦ t^p` is `μ_p`, with one geometric point | true; distinguishes the fppf quotient from a quotient on points | none |

The rows of the previous review, of `608f067`, for the untouched statements stand as written there.

- Change since `608f067`: 2 lines of `README.md` (650 and 8539), each adding "0.10" to a list of ModularCurves layers; no statement, heading or Lean declaration changes. Against `main` the folder changes by 18 lines, each of which adds "0.10" to a ModularCurves citation; 0 layers, headings or declarations removed, retitled or added.
- Source locators checked against the text: 0. None of the 15 sampled targets and no source locator lies in the changed lines; the README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: ModularCurves §0.10 (heading, statement, *Needs:*, Check), its table of former labels (0B = Layer 0.2, 0C = Layer 0.3), and its consumer entry, which names this roadmap with "§§0.2–0.5 and 0.10 … cited by the labels 0B–0E, 2B and 7E, and by the number 0.10".
- Pull request text: the title names LFunctions and ModularCurves; the description's sentence on this folder, "citations of ModularCurves Layers 0B–0C add §0.10, where the fppf quotient now is", matches all 18 changed lines. No sentence is contradicted by the head and no change of this folder is unstated.
- Overlaps: no id this README cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id; the nine other open pull requests that change this roadmap merge cleanly with this one.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/Suggested.lean` exits 0 with 7 warnings, each `declaration uses sorry`; the file is identical to `main`'s.
- Dependency check: `depcheck: 45 roadmaps, 204 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. No file outside the pull request's six roadmap folders is changed.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change. It adds no owned object; the quotient it cites is owned by ModularCurves §0.10.

Downstream use: not run (an incremental re-review; no statement changed).

Source independence: changed passages only; 2 passages compared with 0 sources (the changed lines are lists of supplier sections and carry no source wording); largest share Kisin 2006 (uncertified, not read); contents not compared, since no layer is added, removed or reordered.

Research link: README summary and sources. The headline targets are Raynaud's finite flat models for `e < p − 1` (Raynaud 1974), Kisin's classification by Breuil–Kisin modules (Kisin 2006) and Fontaine's ramification bound (Fontaine 1985); Layer R07.G develops Mazur's admissible groups over `ℤ[1/P]` (Mazur 1977).

## Not verifiable

- none in the changed passages.

## Source issues

- none

## For the human reviewers

- none
