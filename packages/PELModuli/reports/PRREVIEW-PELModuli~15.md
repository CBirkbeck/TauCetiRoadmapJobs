# Review of PELModuli (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines since `61d121e`: three *Needs:* lines (M0.9, M2.5, M6.5) now cite ModularCurves by its present section numbers, §0.5, §7.4 and §6.5, in place of the former labels §0E, §7D and §9E. The three lines came in with the merge of main and are main's text; each new number was read in ModularCurves and states what the section uses. Against main the folder still differs only by the M2.5 citation of SchemeAndStackFoundations §4.3, as the description says. No findings and no small corrections; two format notes in text this pull request did not write, and one fact about a reference link for the human reviewers.

## N01 — Untouched text: `ArtinLocalAlg` in M2.5 and M2.6 (lines 2050, 2073, 2087, 2095) is the pinned Tau Ceti's name, not one SchemeAndStackFoundations §4.2 uses

§4.2 calls the category `C_Λ`; the name is Tau Ceti's `TauCeti.Deformation.ArtinLocalAlg`, which realises it. Writing "§4.2's Artinian coefficient category `C_Λ` (Tau Ceti `TauCeti.Deformation.ArtinLocalAlg`)" at the first occurrence would let a reader find it. For a separate pull request.

## N02 — Untouched text: six citations of ModularCurves keep the former labels beside the new numbers

In M0.9 the body says "ModularCurves §0E" (line 560) and its *Needs:* line §0.5 (line 588); likewise §7D in the Check of M2.5 and the M2 Dependencies (lines 2079, 2536) against §7.4 (line 2073), §9E in the Check of M6.5 and at line 3951 against §6.5 (line 3718), and §0E in the supplier contracts (line 4088). The former labels still resolve through the table of former labels in ModularCurves (Layer 0E is 0.5, 7D is 7.4, 9E is 6.5 and 9.6), so nothing is broken; one numbering throughout would read better. For a separate pull request.

## Previous findings

- No finding was open in the previous report. Its format note N01 is unchanged text and is written again above.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| M0.9 (1), cocycle/torsor bijection by affine Galois descent, citing ModularCurves §0.5 (line 588) | `G = μ₂` over `ℚ`, `K = ℚ(√d)`; `G = G_m`; infinite `K = k^sep` | torsor `Spec ℚ[x]/(x² − d)`, class `d ∈ ℚ^×/ℚ^{×2}`; `G_m`: trivial (Hilbert 90). §0.5: descent of schemes affine over `S′` along affine flat `p`; `Spec K → Spec k` is such | §0.5 states what is used | none |
| M2.5, universal deformation, citing ModularCurves §7.4 (line 2073) | `g = 1`, `E₀/k`, `k` algebraically closed of characteristic `p` | M2.5: tangent dimension `g² = 1`, polarized `g(g+1)/2 = 1`; §7.4: universal deformation over `W(k)[[T]]`, one parameter | agree | none |
| M6.5, coarse space of `𝔄_1`, citing ModularCurves §6.5 (line 3718) | `g = 1` over `ℤ`; `j = 0`, `1728` over `ℚ̄` | M6.5 Check: coarse space `𝔸¹_ℤ`; §6.5: `M([Γ(1)]) = Spec ℤ[j]`; automorphism groups of order 6 and 4 still give one point each | agree | none |
| Former labels against the new numbers | ModularCurves' table of former labels | Layer 0E → 0.5; Layer 7D → 7.4; Layer 9E → 6.5 (coarse `j`-line) and 9.6 (Borel formula for `Y₀(N)`); M6.5 uses the `j`-line, so 6.5 | three of three correct | N02 |

The rows for the untouched statements, the three headline theorems of `Suggested.lean` among them, stand as in the previous review, of `61d121e`.

Supplier citations of the changed sections (their *Needs:* lines):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| M0.9 | ModularCurves §0.5 | yes, on main, "Effective descent and spreading out" | yes: effective descent of affine schemes, group objects and torsors along flat covers | changed line |
| M0.9 | AdelicAlgebraicGroups §4.1 | yes, at this head, "Weak approximation and torsors" | yes: torsor classes, local triviality, real Hasse principle | unchanged text |
| M0.9 | ClassFieldTheory Layer 13 | yes, on main, "norm theorems and class fields" | yes: `isGlobalNorm_iff_isLocalNormEverywhere` | unchanged text |
| M0.9 | ReductiveGroups Layer 6 | yes, at this head, "reductive and semisimple groups" | yes: derived group, simply connected groups | unchanged text |
| M0.9 | SchemeAndStackFoundations §§1.15, 2.3 | yes, on main | yes: torsors and torsor classes; torsors and first cohomology | unchanged text |
| M0.9 | ShimuraVarieties §P.5 | yes, at this head | yes: `real_approximation_tori`, density of `G(ℚ)` in `G(ℝ)` | unchanged text |
| M2.5 | ModularCurves §7.4 | yes, on main, "Universal deformations of elliptic curves" | yes: universal marked deformation over `W(k)[[T]]` | changed line |
| M2.5 | SchemeAndStackFoundations §§4.2, 4.3, 4.4, 4.6; AbelianSchemesAndArithmeticModuli A4.7; AlgebraicModuliForArithmeticGeometry Layer 8 | yes | yes, as in the previous review | unchanged text |
| M6.5 | ModularCurves §6.5 | yes, on main, "The coarse `j`-line" | yes: `M([Γ(1)]) = Spec R[j]` | changed line |
| M6.5 | SchemeAndStackFoundations §1.23 | yes, on main | yes: `keel_mori`, `IsCoarseModuliSpace` | unchanged text |
| M6.5 | AlgebraicModuliForArithmeticGeometry Layer 5 | yes, at this head, "rigidification and finite correspondences" | yes: `levelRemovalQuotient`, `coarse_finite` | unchanged text |

- Diff since `61d121e`: three README lines (588, 2073, 3718), no Lean change. All three came with the merge of main; against main the folder differs by one line (M2.5, the citation of §4.3). ModularCurves is not changed by this pull request.
- Cross-roadmap citations resolved: 11 rows above; ModularCurves §§0.5, 6.5, 7.4 and its table of former labels read in full at the cited places.
- Automatic checks: all pass at 382c87f (one note about `import Mathlib`, not a remark). Dependency check output: `depcheck: 36 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PELModuli/Suggested.lean` gives three warnings, all `declaration uses sorry` (lines 62, 70, 80). The four elaborated types are unchanged from the previous review; no binder lost.
- Seeded sample: the six targets lie outside the changed and affected passages; the README flags no locator as unverified; the changed lines carry no source locator.
- Record: 7 layers at the merge base, none removed or retitled; no heading or Lean declaration removed or added.
- Overlaps: no id cited here is dropped by an open pull request, and this pull request drops none of this roadmap. Other open pull requests change this README; the description lists them for this folder and states that no open pull request must merge first, which holds now that the renumbered citations are on main.
- Description: "PELModuli M2.5 (adds SchemeAndStackFoundations §4.3)" and "PELModuli and ShimuraVarieties are changed in these lines only" read against the folder's diff with main: exact. The live description was read, since the quoted copy is cut short.

Overlap check: read AbelianSchemesAndArithmeticModuli, IgusaVarietiesAndTorsionConcentration, ShimuraCompactifications (on main; the open list repeats AbelianSchemesAndArithmeticModuli); the objects the changed lines cite (effective descent, universal deformations of elliptic curves, the coarse `j`-line) have one owner, ModularCurves on main; nothing shared.

Source independence: changed passages only; 3 passages compared (the three renumbered citations, which carry no prose and no source locator), none shared; largest share Lan's thesis (Kottwitz next), not recounted; contents not compared, since the diff adds, removes or reorders no layer.

Research link: M2's representability and deformation theory of PEL moduli problems are those of Kottwitz (1992, §5) and Lan (2008/2013, Ch. 1–2), the integral models on which current work on unitary and Siegel Shimura varieties is built. Rests on the README's summary and References.

## Not verifiable

- None. The changed lines have no source locator, and the seeded targets lie outside the changed and affected passages, so no source text was needed.

## Source issues

- none

## For the human reviewers

- **Licence (text not changed by this pull request).** README References, line 4295: the link for Kottwitz, J. Amer. Math. Soc. 5 (1992), points to a copy in another mathematician's course-reference folder on an IMJ-PRG host, neither the publisher's page nor the author's.
