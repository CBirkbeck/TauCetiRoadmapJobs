# Review of SingularHermitianMetricsAndL2Methods (pull request #6706 at 750d48d)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SingularHermitianMetricsAndL2Methods/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 79 changed lines since `2eed295`. I checked every pairing the new scope and contract text makes between a section here and a general section of ComplexComparisonPartII, ComplexKahlerGeometry, PDE and ArakelovGeometryAndAbelianHeights, by reading both sections at this head, and ran the dependency check and the elaboration. The pairings with ComplexComparisonPartII, ComplexKahlerGeometry and PDE are correct and repair the previous finding for those three roadmaps. One finding remains: the text hands Layer 5 to ArakelovGeometryAndAbelianHeights §§5.1a–5.1d, which exist neither at this head nor on `main`. There are three small corrections and no format notes; nothing new is left for a human to decide.

## R01 (P1) — The scope and the supplier contracts cite ArakelovGeometryAndAbelianHeights §§5.1a–5.1d, which do not exist at this head or on `main`

A reader who follows the citation finds nothing, and the text gives the general theorems of Layer 5 (Poincaré growth, good forms, good metrics, their Chern forms) to sections that are not there, so after the merge those theorems would have no owner that can be read.

The citation stands in three places of the README: the Layer 5 bullet of Scope and ownership ("ArakelovGeometryAndAbelianHeights §§5.1a–5.1d state 5.1–5.4 for `X̄` smooth projective, 5.4 for the Chern forms", line 2497); the list of what is left to named roadmaps (the bullet at line 2536); and the new subsection `### From TauCetiRoadmap.ArakelovGeometryAndAbelianHeights` (lines 2637–2641). At this head, Layer 5 of `TauCetiRoadmap/ArakelovGeometryAndAbelianHeights/README.md` runs from "5.1 Hermitian metrics with logarithmic singularities" (line 1306) to 5.10, and no id 5.1a, 5.1b, 5.1c or 5.1d occurs in the file (0 occurrences at this head, 0 on `main`). This pull request's only change to that folder is one locator line. The pull request's own description says the same: §§5.1a–5.1d "stay in #3027 and are not carried here", because they restate results that this roadmap's §§5.1–5.4 own on `main`. Only the open #3027 defines them, and a roadmap on `main` cites its suppliers as they are on `main`.

The smallest repair is to take the three passages out again, so that Layer 5 stays this roadmap's own, as the description says it is: delete the sentence at line 2497, the bullet at lines 2536–2537, and the subsection at lines 2637–2641 (or keep the subsection for §5.1 alone, the logarithmic-growth predicate that the Layer 5 bullet, 2.5 and 5.3 already use, which does exist). The pairing with §§5.1a–5.1d belongs to the part of #3027 that adds those sections.

## C01 — The description does not say that this README's scope and supplier contracts were revised

The description lists one change to this roadmap: "SingularHermitianMetricsAndL2Methods, Notation: the citation of the definition of Nakano positivity follows that definition from ComplexKahlerGeometry §6.1 to the new §4.2a". At this head the README changes by 79 lines: the overview sentence on ComplexComparisonPartII, the preamble and the Layer 0–8 bullets of Scope and ownership, the list of what is left to named roadmaps, and the contracts with ComplexComparisonPartII, ComplexKahlerGeometry and PDE now name the general sections as owners of the general theorems. A sentence such as "Its Scope and ownership and its supplier contracts name, section by section, the general sections of ComplexComparisonPartII (§§C5.4a–C5.4j, Layer C7), ComplexKahlerGeometry (§§3.5a, 4.2a) and PDE (§§3.2a, 3.4a) that state its theorems in general; no section of the roadmap is removed or renumbered" would cover it. The description's sentence "Every citation resolves on main or in this part" is true again once R01 is repaired.

## C02 — Four pairings are written without a qualifier although the general section covers only part of the section here, or has a narrower hypothesis

Most bullets say exactly which part is covered ("0.3 (a), (b), (d)", "3.10 (a)", "7.3 for compact `X`", "the first form of 4.2"), so a reader takes an unqualified pairing as full coverage. Four are not:

- "3.3 in §C7.4". §C7.4 gives a complete Kähler metric on `X ∖ Z` only on relatively compact sublevel sets, or when the exhaustion is strictly plurisubharmonic outside a compact set. 3.3 (a) asserts it for every weakly pseudoconvex Kähler `X`, and 3.3 (b) (`X` complete Kähler, `Z` compact) has no counterpart: `X = ℙ² ∖ {p}`, `Z = {q}` is covered by 3.3 (b) and by no clause of §C7.4, since `X` has no plurisubharmonic exhaustion (the README's own example in Layer 3).
- "3.8 in §C7.2". §C7.2 takes `φ` smooth; 3.8 takes `φ` of class `C²` and adds Stein Riemann domains. `φ = |z|^{5/2}` on `ℂ` (Laplacian `(25/4)|z|^{1/2} ≥ 0`, of class `C²` and not `C³`) is in 3.8 only.
- "6.4 in §C7.10, 6.5 in §C7.11 and 6.6 in §C7.12". The three general sections are for plurisubharmonic `φ` (§C7.10 for any submanifold); the sections here are for quasi-plurisubharmonic `φ`, and 6.6 proves `n = 1`. `φ = log|z₁|² − |z|²` is in 6.4 only.
- "0.4 in §C5.4b". §C5.4b (b) has the `L¹`-compactness and the bound of the supremum by the mean for closed `γ` on compact Kähler `X`, and `L¹`-boundedness for a Hermitian form; 0.4 (b) states both for every continuous `γ` on a compact connected `X`.

The preamble's clause "what the section here states beyond it … is this roadmap's own" makes none of this false. A few words in each bullet would make it exact, for instance "3.3 (a) on sublevel sets and for exhaustions strictly plurisubharmonic outside a compact set in §C7.4", "3.8 for smooth `φ` in §C7.2", "6.4–6.6 for plurisubharmonic `φ` in §§C7.10–C7.12", "0.4 (a), and (b) for closed `γ` on compact Kähler `X`, in §C5.4b".

## C03 — ComplexKahlerGeometry §§3.5a and 4.2a and ComplexComparisonPartII §C7.12, cited by the new text, are added by #3027 as well

Two open pull requests add these ids to the same roadmaps; the second to merge renumbers its addition and its citations. The description says that #3027 no longer carries these files once this part is merged and `main` is merged there, so nothing in this folder needs to change while that holds.

## Verified sound

Previous review (at bc395f8), finding by finding:

- R01 (two owners for most theorems of Layers 0–8): repaired for ComplexComparisonPartII, ComplexKahlerGeometry and PDE. The preamble now reads "that section states the theorem in general and owns the general theorem: the part of the section here that it covers is a corollary of it", each Layer 0–4 and 6–8 bullet names the general sections, and the contracts list them; the clause "sub-bundles, quotients and second fundamental forms are this roadmap's 3.2a" is gone. Not repaired for ArakelovGeometryAndAbelianHeights: the sections cited no longer exist at this head (R01 above); with the sections gone the duplication there is gone too.
- C01 (file count): the diff now has 18 files and the description says 18; settled. The description still omits this README's revision (C01 above).
- C02 (two adders): unchanged, repeated as C03.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Layer 5 bullet and contract: ArakelovGeometryAndAbelianHeights §§5.1a–5.1d state 5.1–5.4 | the supplier README at this head and on `main` | ids 5.1a–5.1d: 0 occurrences at head, 0 on `main`; Layer 5 headings there are 5.1–5.10 | cited sections absent: R01 |
| 0.1–0.3 (a), (b), (d) ↔ §C5.4a | `log|z|` on the disc; two disjoint discs with `0` and `−∞` | circle means `log r → −∞ = u(0)` both; §C5.4a (b) also asks "not `≡ −∞` on any component" | same statements; 0.3 (c) rightly not paired |
| 0.3a ↔ PDE §3.4a | `u = log|z|` on the unit disc | `μ = 2πδ₀`, `P[u] = 0`, `G(x,0) = (2π)⁻¹log(1/|x|)`: `u(x) = log|x|` in both | (a) same; (b) here has `sup_K`, there pointwise `limsup` |
| 0.4 ↔ §C5.4b | `γ = −ω_FS` on `ℙ¹`; `u_a` on `ℙ¹` | `∫γ < 0`: class empty in both; (b) there needs closed `γ`, Kähler `X` | partial: C02 |
| 0.5 ↔ §C5.4c, 0.6 ↔ §C5.4d | `ℝ ⊂ ℂ`; cone `{xy = z²}` | same definition with connected `W`; same (a), (b) with disc condition | same; countable unions only here |
| 1.1–1.3 ↔ §C5.4e (a)–(f), (g)–(j), (k) | `c·log|z|²`, `c·log|z₁|²` on `ℂⁿ` | `ν = 2c`; exponents `n/c = 2n/ν` and `1/c = 2/ν` in both | same, same normalisation `e^{−u}` |
| 2.1–2.4, 2.6 ↔ §C5.4f | `h = 1/|s|²`; `O(1)` on `ℙ¹` | `(i/π)∂∂̄log‖s‖_h = (i/2π)∂∂̄log|s|²_h`; both give `c₁ = [div s]`, mass 1 | same; (c) ↔ 2.2, (b) ↔ 2.3, (a) ↔ 2.4, (d) ↔ 2.6 |
| 3.1 ↔ §C7.1 | `ℂ`, `φ = |z|²`, `g = dz̄`, `c = 1` | `u = z̄`: `∫|z|²e^{−|z|²} = π = ∫e^{−|z|²}`; norms `|dz̄| = 1` in both | same, equality attained |
| 3.2 ↔ §C7.3; 3.5 ↔ §C7.5; 3.10 (a) ↔ §C7.6 | `η ≡ 1`; `α → ∞`, `q = min(n, p−1)` | operator `[iΘ, Λ]` both; constant `1/(qε)` both; `α/(α−1)` both | same; 3.2 (b)'s `L²_loc` clause only here |
| 3.3 ↔ §C7.4 | `X = ℙ² ∖ {p}`, `Z = {q}` | 3.3 (b) applies; no clause of §C7.4 does (no psh exhaustion) | partial: C02 |
| 3.8 ↔ §C7.2 | `φ = |z|^{5/2}` on `ℂ` | `Δφ = (25/4)|z|^{1/2}`, `C²` not `C³`: in 3.8, outside §C7.2's "smooth" | partial: C02 |
| 3.2a Notation, (a), (b) ↔ ComplexKahlerGeometry §4.2a | `O(−1) ⊂ ℂ²` over `ℙ¹`, flat `E` | `θ_E = 0`, `θ_S = −|β|²` by the same formula in both; same `W` hypothesis in (b) | same; (c) only here |
| 3.4 ↔ ComplexKahlerGeometry §3.5a | `u = 1/z`, `Z = {0}` | `∫_{|z|<1}|z|⁻² = ∞`, so excluded by `L²_loc` in both; §3.5a allows `v ∈ L¹_loc ⊇ L²_loc` | §3.5a implies 3.4 |
| 4.1 ↔ §C7.7; 4.2 first form ↔ §C7.8 (a) | disc of radius `r`; `q = 0` case | `c_D(0) = 1/r`, constant `πr²` both; same two curvature hypotheses and `C_r` | same |
| 6.1 ↔ §C5.4g; 6.2 ↔ §C7.9; 6.3 (a), (c), (d) ↔ §C5.4h (a)–(c) | `c·log|z₁|²`; `a = (x²)`, `c = ½` | `J = (z₁^{⌊c⌋})`; `ν = 2c ≥ 2` iff `J ≠ O` (`n = 1`); both sides `(x)` | same; 6.3 (b) rightly not paired |
| 6.4–6.6 ↔ §§C7.10–C7.12 | `φ = log|z₁|² − |z|²`, `H = {z₂ = 0}` | `J(φ|_H) = (z₁) = J(φ)·O_H`; `φ` quasi-psh, not psh | general sections psh only: C02 |
| 7.1 ↔ §C7.13; 7.2 ↔ §C7.14; 7.3 (compact) ↔ §C7.15 | `m → ∞` | `ν(φ) − 2n/m ≤ ν(φ_m) ≤ ν(φ)` in all three pairs; `ν(T) = ν(φ)/2` both | same |
| 7.5 ↔ §C5.4j (a), (c); 7.6 ↔ §C5.4i | compact Kähler `(X, ω)` | Kähler form is a positive continuous form: 7.5 (a) is a case of (a); (b) = (c) | general section wider |
| 8.1–8.3 ↔ §§C7.16–C7.18 | `ℂ`, `φ = |z|²`, `q = 1`, `ε = 1` | bound `1/(qε)` attained by `u = z̄` (`π = π`); same `ε⁻¹` form; same surjection | same |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Overview; Scope, Layers 0–2, 6, 7 bullets; contract | ComplexComparisonPartII §§C5.4a–C5.4j | yes, at this head (added by this pull request) | yes, pairing by pairing as in the table above | 0.4 partial (C02) |
| Scope, Layers 3, 4, 6–8 bullets; contract | ComplexComparisonPartII §§C7.1–C7.14, C7.15, C7.16–C7.18 | yes, at this head | yes | 3.3, 3.8, 6.4–6.6 partial (C02); §C7.15a rightly excepted, nothing here is paired with it |
| Scope, Layer 3 bullet; left-to list; contract | ComplexKahlerGeometry §3.5a | yes, at this head | yes: `u ∈ L²_loc`, `v ∈ L¹_loc`, nowhere dense `Z`; local | also added by #3027 (C03) |
| 3.2a Notation; Scope, Layer 3 bullet; left-to list; contract | ComplexKahlerGeometry §4.2a | yes, at this head | yes: Griffiths and Nakano forms, (a), (b) | also added by #3027 (C03) |
| Scope, Layer 0 bullet; left-to list; contract | PDE §3.2a | yes, at this head | yes: local integrability, monotone means, maximum principle | §C5.4a derives 0.2 from it, as the contract says |
| Scope, Layer 0 bullet; left-to list; contract | PDE §3.4a | yes, at this head | yes: Riesz representation on balls of `ℝⁿ`, Hartogs' lemma | |
| Scope, Layer 5 bullet; left-to list; contract | ArakelovGeometryAndAbelianHeights §§5.1a–5.1d | no: not at this head, not on `main` | no | R01 |
| Scope, Layer 5 bullet (untouched) | ArakelovGeometryAndAbelianHeights §5.1 | yes, on `main` and at this head | yes: logarithmic growth | |

- Source locators checked against the text: [AMAG] Cor. 5.3 (p. 35), Lemma 5.6 (pp. 35–36), Prop. 5.7 (p. 37), Th. 5.11 (p. 39), Cor. 5.12 (p. 40), Th. 14.2, Th. 14.12; [CADG] I 5.5, 5.8, 5.11, 5.22, 5.24. These are the locators the paired sections on both sides give for the seeded targets 0.3, 6.2, 7.3, 8.1; both sides cite the same theorem in each case.
- Seeded sample: the changed text names twelve of the fifteen seeded sections only through their pairings (0.3a, 2.4, 3.1, 3.4, 3.10, 6.1–6.4, 6.6, 7.3, 7.5, 8.1), each checked in the table; 5.5 and 9.3 are untouched and unaffected; no section body changed apart from the citation in 3.2a's Notation.
- Record: no layer, heading or item removed or retitled; the 10 layer ids stand as at the merge base; one contract heading added.
- Cross-roadmap citations resolved: 8 groups (table above), 7 found, 1 absent.
- Dependency check: `depcheck: 39 roadmaps, 148 edges, 0 problem(s)`. It reads roadmap names, not section ids, so it does not see R01.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: no output, exit 0; the file is unchanged and declares nothing, so there was nothing to probe with one tactic and no signature to compare.
- Overlap check: read ComplexComparisonPartII (this head and #3027), HeightsForLogSingularMetrics, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties and ComplexHessianEquations (`main`). Plurisubharmonic functions, Lelong numbers, singular metrics, multiplier ideals and the `L²` theory in general: owner ComplexComparisonPartII, the forms here corollaries, as the head now says. Sub-bundle curvature and `∂̄`-extension: owner ComplexKahlerGeometry. Subharmonic functions and the Riesz representation: owner PDE. Good forms and metrics (Layer 5): owner this roadmap at this head (R01). Log-log regularisation (7.7, 7.8): owner this roadmap, cited by HeightsForLogSingularMetrics. Nothing shared with the other two.
- Source independence: changed passages only; 5 passages compared (the overview sentence, the scope preamble, the layer bullets, the left-to list, the contracts) with 2 sources (DemaillyAMAG, DemaillyCADG) at the locators above, none shared (the passages hold no source statement); largest share DemaillyAMAG, 18 bracketed citations against 6 for DemaillyCADG; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: Layers 3, 4 and 6–8 state the `L²` methods of Hörmander, Skoda (1972), Demailly (1982, 1992), Ohsawa–Takegoshi, Nadel and Guan–Zhou (2015), in the forms that the formal proof of the Riemann hypothesis for Dirichlet L-functions announced in 2026 uses; rests on the README's References ([FormalProof], [Announcement]).

## Not verifiable

- none. (Ownership against open pull requests was checked for #3027 and the roadmaps named in the overlap line only.)

## Source issues

- none

## For the human reviewers

- none
