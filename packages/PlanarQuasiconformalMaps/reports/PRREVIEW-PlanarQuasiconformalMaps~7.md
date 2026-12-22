# Review of PlanarQuasiconformalMaps (pull request #7280 at eae86af)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted (`70d7067`), so this round read the pull request's title and description against the folder's change and ran the checks again at this head. There is no finding. What the description says of this folder is true except for one pointer: its "Left open" bullet names the last item of §2.5 where the item concerned is the first, Mori's theorem. There are two small corrections, both to the description, and no format note. For a human: the books that carry most of the locators could not be read.

## C01 — The description's "Left open" bullet points at the last item of §2.5; the item whose route needs the extension of §7.1 is the first, Mori's theorem

The description says "`PlanarQuasiconformalMaps` 2.5: the route to its last item needs the reflection of 7.1, which its `*Needs:*` line lacks". A later repair that follows this would look at the wrong statement. The previous review raised the same point; the sentence and §2.5 are as they were.

The last item of §2.5 (quasisymmetry, README lines 431–434) and the one before it are about maps of `ℂ` onto `ℂ`, and the route (lines 436–438) applies to them as written: the ring separating `{z₀, z₁}` from `{z₂, ∞}` lies in the domain of `f`. Mori's theorem (line 424) is about a map of `𝔻` onto `𝔻`, which is not defined on that ring; the route reaches it only after `f` is extended to the sphere by `F(1/z̄) = 1/conj(F(z))`, the first item of §7.1. The *Needs:* line (line 440) has §§1.3 and 2.4 only.

The bullet would be right as: "`PlanarQuasiconformalMaps` 2.5: the route to its first item, Mori's theorem, needs the reflection of 7.1, which its `*Needs:*` line lacks; adding the need or giving another route is the author's choice." Adding §7.1 to the line makes no cycle of sections: §7.1 needs §3.3, which needs §§2.3, 3.1 and 3.2, and that chain does not reach §2.5.

## C02 — The description does not say that §§1.2 and 7.1 now rest on another Tau Ceti declaration, nor that a sentence naming two users left Scope and ownership

Of this folder the description states only the two corrected Summary sentences and the open point of §2.5. The change also replaces the Tau Ceti input of §§1.2 and 7.1 and of the contract "From Tau Ceti": `TauCeti.exists_continuousOn_closedBall_bijOn_ball_of_isJordanCurve_frontier` gives way to `TauCeti.exists_homeomorph_closedBall_closure_of_isJordanCurve_frontier` (`TauCeti/Analysis/Complex/Conformal/Jordan/Approach.lean`), which the pin has; and it removes from Scope and ownership the sentence naming GeometricallyFiniteKleinianGroups §10.4 and SurfaceSubgroupsOfHyperbolicThreeManifolds §3.6 as users. A reader who tracks what the roadmap takes from the library, or who arrives from one of those two roadmaps, learns neither from the text.

A sentence such as this would cover it: "In `PlanarQuasiconformalMaps`, §§1.2 and 7.1 take the homeomorphism of closures from Tau Ceti's `exists_homeomorph_closedBall_closure_of_isJordanCurve_frontier`; the contract with Mathlib lists the integral form of the change of variables that §5.1 needs; the Dehn-twist Check of §6.3 assumes `s_j = r_j`; formulas write `conj(…)`; Scope and ownership no longer names two roadmaps that are not on `main` as users."

## Previous findings

- The previous report (of `70d7067`) has no finding. Its one small correction, on §2.5 and the description's pointer to it, is not repaired: "the route to its last item needs the reflection of 7.1"; it is C01 above.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Description: "two Summary sentences dropped a hypothesis that 3.3 and 7.2 carry" — the sentence for §3.3 | `U = ℂ`; `U = 𝔻` | `ℂ`: complement in the sphere is `{∞}`, one point; rings `1 < \|z\| < R` have modulus `→ ∞`, images in `𝔻` bounded modulus: no map onto `𝔻`. `𝔻`: identity works | head has "at least two points"; agrees with §3.3 and Lean `U ≠ univ` | none |
| The same, the sentence for §7.2 | `f = −1/z`; `f = (1+a)x + i(1−a)y`, `0 ≤ a < 1` | `−1/z`: maps `ℍ` onto `ℍ`, `0 ↦ ∞`: no boundary map `ℝ → ℝ`. Affine: fixes `∞`, boundary `x ↦ (1+a)x`, ratio `1` | head has "that fixes `∞`"; agrees with §7.2 | none |
| Description: "the route to its last item needs the reflection of 7.1" (§2.5) | last item, `f : ℂ → ℂ`; first item, `f : 𝔻 → 𝔻` | `ℂ`: ring separating `{z₀, z₁}` from `{z₂, ∞}` lies in the domain. `𝔻`: the ring leaves `𝔻`; `f` undefined there until reflected | first item needs §7.1, last does not | C01 |
| §§1.2, 7.1 Tau Ceti input (C02) | declaration at the pin | `closedBall 0 1 ≃ₜ closure Ω` agreeing with the conformal map on the open ball; the earlier one gave continuity on the closed disc and bijectivity on the open disc only | present at the pin, states what is used | C02 (description only) |

The rows for the other statements stand as in the previous review, of `70d7067`: the folder does not differ between that head and this one.

- Description against the change, sentence by sentence for this folder: the table row (from #7223, 3 blocking, 5 small) agrees with the history of the folder on main and with the text (two Summary sentences corrected, §2.5 open: 19 blocking in the column sums, 18 corrected); 83 small in the column sums; 22 roadmap files changed plus the record file; "No section id and no `*Needs:*` id is renumbered" holds (0 headings removed or added, 7 layers kept); `Suggested.lean` of this folder is unchanged, as "Lean files change in docstrings only, except five" implies.
- Supplier citations of changed sections: none to table, since no section changed since `70d7067`.
- Library declarations opened at the pins: 2 (Tau Ceti `TauCeti.exists_homeomorph_closedBall_closure_of_isJordanCurve_frontier`, `TauCeti/Analysis/Complex/Conformal/Jordan/Approach.lean`; Mathlib `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`, `Mathlib/MeasureTheory/Function/Jacobian.lean`).
- Automatic checks: all passed at this head. `depcheck: 80 roadmaps, 293 edges, 0 problem(s)`; `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`; `signs: 0 problem(s)`. No supplier gap. `metadata.toml` has `math.CV` and `core = true`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PlanarQuasiconformalMaps/Suggested.lean` gives 16 `sorry` warnings and no error.
- Fingerprint record: every unit of this folder is classified and read as recorded; `strengthened` for §§1.2, 6.3 and 7.1 (stronger library input, a Check gaining a hypothesis), `editorial` for the rest (the overview sentences and the `conj(…)` notation), which matches the text.
- Overlap check: read QuasiregularMaps, QuasiconformalDeformationsOfRationalMaps (main, both changed by this pull request); FatouComponentsOfRationalMaps not read again since the folder is unchanged; nothing shared beyond what the previous review records (the boundary values of §7.2, owner this roadmap). No other open pull request changes this folder.
- Filed text: none found.
- Source independence: changed passages only; none changed since `70d7067`, so 0 passages compared this round. Largest share: Ahlfors, *Lectures on Quasiconformal Mappings*, 13 of 40 citing lines (not readable). Contents not compared, since no layer is added, removed or reordered.
- Research link: §§4.3 and 6.2 are the fundamental lemma of quasiconformal surgery (Shishikura 1987) and Rickman's lemma as Douady and Hubbard (1985) use it; Layers 3–6 are what QuasiconformalDeformationsOfRationalMaps applies to rational maps. This rests on the README overview and its sources list.
- Scope: mainstream mathematics — corrections only; no section, target or source added. Headlines rest on Ahlfors, Lectures on Quasiconformal Mappings (AMS, 2006), Lehto–Virtanen (Springer, 1973), Beurling–Ahlfors (Acta Math. 96, 1956), Shishikura (Ann. Sci. ÉNS 20, 1987) and Douady–Hubbard (Ann. Sci. ÉNS 18, 1985); the last two verified on Numdam.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample's locators into Ahlfors' *Lectures*, Lehto–Virtanen, Branner–Fagella and Beurling–Ahlfors 1956: paywalled texts, not in the sources cache; no locator changed since the previous review.
- C01: the proof of Mori's theorem in Ahlfors, Chapter III, Section C could not be read; the remark rests on the route the README gives.
- The description's counts for the other fourteen folders and its account of their changes: each has a review of its own and they were not checked here beyond the column sums.

## Source issues

- none

## For the human reviewers

- The source with the largest share of locators, Ahlfors' *Lectures on Quasiconformal Mappings* (13 of 40 citing lines), and the other books cited (Lehto–Virtanen, Branner–Fagella) could not be read legally; wording and arrangement were not compared with them.
