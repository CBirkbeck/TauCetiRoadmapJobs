# Review of HeegaardFloer (pull request #10441 at 54a3e06)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `9f7510f`. The one changed sentence, in step 2 of F2.7 (§4.7), re-points the link for the weak maximum principle from an anchor the PDE roadmap does not have to the heading of PDE §3.2 (C13); the new anchor resolves, §3.2 states the principle the image bound uses, the argument was recomputed on an explicit disc, and both fingerprint changes are rightly recorded as editorial. There is no finding, so the roadmap folder is accepted; four small corrections, all in untouched text and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: three *Needs:* and Dependencies lines still cite "PDE Lane C.13", an id no heading of PDE carries

The change repairs the prose link in step 2 of §4.7, but the *Needs:* line of the same section (README line 3577), the *Needs:* line of the Liouville no-escape section (line 3645) and Layer 4's Dependencies (line 3692) still write `PDE Lane C.13`. PDE has no "Lane C": its maximum principles are `### 3.2 Maximum principles, the Hopf lemmas and the Aleksandrov–Bakelman–Pucci estimate (C13)` in Layer 3. A reader following those lines finds no such lane. In a separate change each would read `PDE §3.2`.

## C02 — Untouched text: the supplier contract credits CerfTheory §2.2 with the conversion to M.5's halved normal form

Under "From TauCetiRoadmap.CerfTheory" (lines 184–187), §2.2 is cited "with its conversion to the halved normalization of M.5". That comparison is item 7 of CerfTheory's Conventions, not §2.2. The line would say so.

## C03 — Untouched text: Layer 1's Dependencies do not name CerfTheory, which M.5 needs

The Dependencies paragraph of Layer 1 (line 1458) lists seven suppliers and omits CerfTheory, although M.5's *Needs:* line cites CerfTheory §§2.2 and 2.5. Add "CerfTheory §§2.2 and 2.5".

## C04 — Untouched text: F4.A takes "M.5's Cerf/handle comparisons", which M.5 only consumes

F4.A (§6.1, line 3738, and its *Needs:* line 3762) cites M.5 for the Cerf and handle comparisons; M.5 consumes the Cerf theorem from CerfTheory §2.5 and owns only the Morse chain changes, and the handle events and moves are CerfTheory §§3.4–3.5. F4.A could cite those directly.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Step 2 of F2.7: `πa=∫₀^(2π)e^(iθ)u(e^(iθ))dθ`, hence \|a\|≤2R | n=1, `u=a z̄/2+h(z)`, h holomorphic (so `u_s+iu_t=a`) | ∫e^(iθ)(a/2)e^(−iθ)dθ=πa; ∫e^(iθ)h dθ=0 by Cauchy; π\|a\|≤2πR | holds | none |
| Step 2: on {\|u\|>C} u is harmonic, \|u\|² subharmonic, so \|u\|≤C (the sentence the changed link serves) | u=z² on \|z\|≤r; wrong sign 1−\|z\|² | Δ\|z\|⁴=16\|z\|²≥0, max r⁴ on the frontier; Δ(1−\|z\|²)=−4, interior max 1 > frontier 0 | the cited principle is the right one and the sign matters | none |
| Fit of PDE §3.2's pinned principle to the use | K = closure of a component of {\|u\|>C}, f=\|u\|², m=C² | K compact inside the open disc since \|u\|≤R<C on ∂D; f smooth there; Δf=2\|∇u\|²≥0; f=C² on frontier K | hypotheses of `TauCeti.le_of_mul_le_laplacian_add_fderiv_le_frontier` (b=0, c=0, m≥0) met | none |
| New link anchor | GitHub slug of PDE's heading at line 1507 | `32-maximum-principles-the-hopf-lemmas-and-the-aleksandrovbakelmanpucci-estimate-c13` on both sides | resolves | none |
| Old link anchor | `lane-c-maximum-principles-and-potential-theory` in PDE | 0 headings with "Lane C"; Layer 3 is "Layer 3: maximum principles and potential theory" | stale, as the description says | none |
| *Needs:* lines "PDE Lane C.13" (3577, 3645, 3692) | headings of PDE | "Lane C" 0 times; "(C13)" once, on §3.2 | label not a heading id | C01 |
| Fingerprint records 4.7 and 4.7.2, `editorial` | sentence at base and head | differ only in link text "PDE Lane C.13's" → "PDE C13's" and the URL fragment | editorial is right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.7 (F2.7), step 2 and *Needs:* | PDE §3.2 (C13), written "PDE C13" in the prose and "PDE Lane C.13" on the *Needs:* line | yes, PDE README `### 3.2 … (C13)` | yes: the classical weak maximum principle on a compact set and the comparison principle for the Laplacian, pinned | PDE at this head equals PDE on main; C01 for the *Needs:* spelling |
| 4.7 | AlgebraicTopology Stages 2.3, 2.6, 6.1 and 6.3 (§§2.6, 6.1, 6.3; Stage 2 item 3 by its former-numbering table) | yes, on main: `### 2.6 Local systems`, `### 6.1 Direct local-system cochains`, `### 6.3 Homological orientation and fundamental classes`; Stage 2 item 3 is mapped there to Tau Ceti's pair and triple sequences (`TopPair.singularHomologyδ_naturality`) | yes: the long exact sequence of a pair, naturality in coefficient-system morphisms (§2.6), coefficient maps along ring homomorphisms (§§6.1, 6.3), the twisted relative fundamental class with the outward-first boundary (§6.3) | untouched *Needs:* text of the changed section; the folder is not changed by this pull request |

- Previous review (of another pull request on this folder): it had no finding. Its small corrections on the CerfTheory contract, Layer 1's Dependencies and F4.A are not repaired and lie in untouched text: C02–C04. Its fourth concerned the PseudoIsotopy roadmap, not this folder, and was not re-checked.
- Changed passages: one sentence (README line 3539). `Suggested.lean` is identical to the merge base; 9 layers at the merge base, none removed, retitled or added; no heading changed.
- Seeded sample: none of the fifteen targets lies in the changed or an affected passage; the changed sentence cites no source.
- Library declarations opened at the pin: `TauCeti.le_of_mul_le_laplacian_add_fderiv_le_frontier` (TauCeti/Analysis/InnerProductSpace/Laplacian/LowerOrderMaximumPrinciple.lean), `TauCeti.le_of_laplacian_le_of_le_frontier` (TauCeti/Analysis/InnerProductSpace/Laplacian/Comparison.lean).
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1144 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 9f7510f0781b`.
- Elaboration of `TauCetiRoadmap/HeegaardFloer/Suggested.lean` with `lake env lean`: six `sorry` warnings (lines 69, 82, 114, 125, 149, 172), nothing else.
- Outside the folder the pull request changes only its own fingerprint record. The two other open pull requests that change this folder merge cleanly with this one; no cited id is dropped and none is dropped here. `metadata.toml` has `core = true`.
- Pull request text: title and description agree with the head (the old anchor is absent from PDE; §3.2 (C13) names the pinned weak maximum principle).
- Filed text: none found.

Overlap check: read DGFloer, FukayaTheory, PseudoholomorphicCurveAnalysis; nothing shared by the change. The weak maximum principle is owned by PDE §3.2 and only cited here; none of the three states a maximum principle of its own.

Source independence: changed passages only: 1 passage changed, it cites no source and adds no wording beyond a link label; no layer is added, removed or reordered, so no share or arrangement was computed.

Research link: the roadmap builds integral Morse homology and the Fredholm and holomorphic-curve foundations for the Heegaard Floer invariants of Ozsváth–Szabó (2001) and Perutz's handleslide invariance (2008); F2.7 is Gromov's (1985) forced-disc theorem for compact Lagrangians in ℂⁿ. This rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. The headline sources are as the README's references give them, and these match standard records: Ozsváth–Szabó, Ann. of Math. 159 (2004); Gromov, Invent. Math. 82 (1985); Sard, Bull. Amer. Math. Soc. 48 (1942). Venues not re-fetched this round.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
