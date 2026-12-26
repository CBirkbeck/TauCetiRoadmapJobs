# Review of PlanarQuasiconformalMaps (pull request #7280 at cc81feb)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted (`eae86af`), so this round read the pull request's title and description against the folder's change and ran the checks again at this head. There is no finding. Both small corrections of the previous review, each to the description, are repaired: the "Left open" bullet now names the first item of §2.5, Mori's theorem, and a paragraph now states the change of Tau Ceti input in §§1.2 and 7.1 and the sentence that left Scope and ownership. There is no small correction and no format note. For a human: the books that carry most of the locators could not be read.

## Previous findings

- The previous report (of `eae86af`) has no finding. Its two small corrections are repaired in the description:
- C01 — repaired: "`PlanarQuasiconformalMaps` 2.5: the route to its first item, Mori's theorem, needs the reflection of 7.1, which its `*Needs:*` line lacks; adding the need or giving another route is the author's choice."
- C02 — repaired: "§§1.2 and 7.1 and the contract with Tau Ceti cite `TauCeti.exists_homeomorph_closedBall_closure_of_isJordanCurve_frontier` … Scope and ownership no longer names GeometricallyFiniteKleinianGroups and SurfaceSubgroupsOfHyperbolicThreeManifolds".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Description: §§1.2, 7.1 "use a homeomorphism of the closures, which the first gives and the second … does not" | the declaration at the pin; `Ω = 𝔻` | Pin: `∃ g`, continuous on `closedBall 0 1`, bijective `ball 0 1 → Ω`, and `e : closedBall 0 1 ≃ₜ closure Ω` with `e z = g z`. `𝔻`: `g = id`, `e = id` | true; README lines 189, 1012, 1163 cite it; the old name occurs nowhere in the folder | none |
| Description: "two Summary sentences dropped a hypothesis that 3.3 and 7.2 carry" | `U = ℂ`; `f = −1/z` on `ℍ` | `ℂ`: complement `{∞}`, one point; no quasiconformal map onto `𝔻` (moduli of `1 < \|z\| < R` unbounded, images bounded). `−1/z`: `0 ↦ ∞`, no boundary map `ℝ → ℝ` | Summary has "at least two points" and "that fixes `∞`" | none |
| Description: "the Dehn-twist Check of §6.3 assumes `s_j = r_j`, which its formula … needs" | `s₂ = 2r₂`, `s₁ = r₁` | `H` maps onto `{s₁ < \|w\| < s₂}`, so `\|H(r e^{iθ})\| ≠ r` near the outer circle; the formula `r e^{i(θ + 2πτ)}` has modulus `r` | true; Check at lines 984–986 has the hypothesis | none |
| Description: "the route to its first item, Mori's theorem, needs the reflection of 7.1" (§2.5) | first item, `f : 𝔻 → 𝔻`; last item, `f : ℂ → ℂ` | `𝔻`: the ring separating `{z₀, z₁}` from `{z₂, ∞}` leaves `𝔻`, `f` undefined there until reflected. `ℂ`: ring lies in the domain | true as written; *Needs:* line 440 has §§1.3, 2.4 | none (left open, as the description says) |
| Description: counts | table columns; files of the change | blocking `0+1+0+0+1+0+4+4+1+3+0+0+0+2+3 = 19`; small `5+3+10+2+1+5+13+7+5+5+5+4+1+7+10 = 83`; 22 roadmap files and the record file; 6 `Suggested.lean` files | agree with "19 blocking and 83 small", "in 22 files", "Six Lean files change" | none |

The rows for the other statements stand as in the previous review, of `eae86af`: the folder does not differ between that head and this one.

- Description against the change, sentence by sentence for this folder: contract with Mathlib gains `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul` (line 1131; the *Needs:* line of §5.1 cites it, line 820); `conj(…)` replaces the overline in 25 lines; Scope and ownership keeps the ownership of §§7.2 and 6.1 and drops the sentence naming two users; "No section id and no `*Needs:*` id is renumbered" holds (0 headings removed or added, 7 layers kept); `Suggested.lean` of this folder is unchanged and is not among the six Lean files the description lists.
- Supplier citations of changed sections: none to table, since no section changed since `eae86af`.
- Library declarations opened at the pins: 2 (Tau Ceti `TauCeti.exists_homeomorph_closedBall_closure_of_isJordanCurve_frontier`, `TauCeti/Analysis/Complex/Conformal/Jordan/Approach.lean`; Mathlib `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`, `Mathlib/MeasureTheory/Function/Jacobian.lean`).
- Automatic checks: all passed at this head. `depcheck: 154 roadmaps, 796 edges, 0 problem(s)`; `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`. No supplier gap. `metadata.toml` has `math.CV` and `core = true`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PlanarQuasiconformalMaps/Suggested.lean` gives 16 `sorry` warnings and no other message.
- Fingerprint record: 33 units of this folder, all classified and read as recorded; `strengthened` for §§1.2, 6.3 and 7.1 (stronger library input, a Check gaining a hypothesis), `editorial` for the other 30 (the overview sentences and the `conj(…)` notation), which matches the text.
- Overlap check: read QuasiregularMaps, QuasiconformalDeformationsOfRationalMaps (main, both changed by this pull request); FatouComponentsOfRationalMaps not read again since the folder is unchanged; nothing shared beyond what the earlier reviews record (the boundary values of §7.2, owner this roadmap). One other open pull request touches this folder and merges cleanly with this head.
- Filed text: none found.
- Source independence: changed passages only; none changed since `eae86af`, so 0 passages compared this round. Largest share: Ahlfors, *Lectures on Quasiconformal Mappings*, 13 of 40 citing lines (not readable). Contents not compared, since no layer is added, removed or reordered.
- Research link: §§4.3 and 6.2 are the fundamental lemma of quasiconformal surgery (Shishikura 1987) and Rickman's lemma as Douady and Hubbard (1985) use it; Layers 3–6 are what QuasiconformalDeformationsOfRationalMaps applies to rational maps. This rests on the README overview and its sources list.
- Scope: mainstream mathematics — corrections only; no section, target or source added. Headlines rest on Ahlfors, Lectures on Quasiconformal Mappings (AMS, 2006), Lehto–Virtanen (Springer, 1973), Beurling–Ahlfors (Acta Math. 96, 1956), Shishikura (Ann. Sci. ÉNS 20, 1987) and Douady–Hubbard (Ann. Sci. ÉNS 18, 1985); the last two verified on Numdam.

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample's locators into Ahlfors' *Lectures*, Lehto–Virtanen, Branner–Fagella and Beurling–Ahlfors 1956: paywalled texts, not in the sources cache; no locator changed since the previous review.
- The description's account of the other fifteen folders: each has a review of its own; here only the column sums and the file counts were checked.

## Source issues

- none

## For the human reviewers

- The source with the largest share of locators, Ahlfors' *Lectures on Quasiconformal Mappings* (13 of 40 citing lines), and the other books cited (Lehto–Virtanen, Branner–Fagella) could not be read legally; wording and arrangement were not compared with them.
