# Review of FaltingsFinitenessAndIsogenyTheoremsPartII (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `7d85c93`. I checked the four rewritten slope and tangent-metric contracts and the citations in §2.3, §2.4 and the Layer 2 dependencies against RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §§1.3, 1.7, 2.1, 2.2, 2.4, 3.5 on `main` and against the new ArakelovGeometryAndAbelianHeights §3.7. Slope normalization, the meaning of `Ē(c)`, the Riemann-form metric and the scalings all agree, and the bost95 locators in the rewritten lines are correct. The earlier finding about Cartier's theorem is repaired. Accepted, with no findings, two small corrections and one format note, none of them blocking. C01: the symmetric-power gap still asks ArakelovGeometryAndAbelianHeights for a bound on `μ̂_max`, a quantity that roadmap does not define, although SlopesOfHermitianVectorBundles §4.5 (b2) already gives the rank-only constant that Bost's route needs. C02: the description does not mention the new supplier. Nothing is left for a human to decide.

## C01 — The symmetric-power gap asks ArakelovGeometryAndAbelianHeights for a bound on μ̂_max, which that roadmap does not define

After this change the README takes three slope statements from SlopesOfHermitianVectorBundles: the maximal slope, the morphism inequality and metric rescaling. It still addresses the fourth, `gap:hermitian-symmetric-power-slope`, to ArakelovGeometryAndAbelianHeights. That gap is in the supplier contracts (line 1149), and the rewritten *Needs* lines of §2.3 (line 290), §2.4 (line 307) and the Layer 2 dependencies (line 436) all name it. ArakelovGeometryAndAbelianHeights has no maximal slope: `μ̂_max` appears nowhere in its README, and its new §3.7 is about the tangent bundle. The owner of `μ̂_max` and of the bounds for symmetric powers is SlopesOfHermitianVectorBundles (§2.1 and §4.5), and that roadmap itself consumes ArakelovGeometryAndAbelianHeights. When the gap is announced, the supplier would have to define a second `μ̂_max` or consume a roadmap that consumes it.

The constant `2 log r` is also more than this roadmap uses. The statements of §2.3 and §2.4 carry only the unspecified constants `C_g` and `C_(g,d)`. Bost's route needs only a constant that depends on the rank alone (bost95 Proposition A.4, p. 149, bost95 lines 827–828, used in §5.3.4). SlopesOfHermitianVectorBundles §4.5 (b2) gives such a constant for every rank: `log r + (r(r−1)/2)·log 2`. This equals `2 log r` for `r ≤ 2`, and at `r = 3` it is 3.18 against 2.20. Two repairs are possible. One is to cite §4.5 (b2) in the contract and in the three *Needs* lines and drop the gap. The other, if the sharper `2 log r` of gr14 §6.8 (p. 377) is wanted for explicit constants, is to address the gap to SlopesOfHermitianVectorBundles §4.5.

## C02 — The description does not record that this roadmap gains a new supplier

The description's list of new dependencies between roadmaps names only "on the consumer side, AnticyclotomicLocalUnits on AbelianVarietiesOverFiniteFields §4.6". At the merge base this README does not cite SlopesOfHermitianVectorBundles at all; at this head that roadmap supplies §2.3, §2.4 and Layer 2. The description also says "Five gaps looked at here are not closed", yet the pull request's own edit to the downstream-consumers paragraph of SlopesOfHermitianVectorBundles examines and keeps a sixth one, `gap:hermitian-symmetric-power-slope`. The following sentence, or one adjusted to however C01 is settled, would be right: "FaltingsFinitenessAndIsogenyTheoremsPartII now takes the maximal slope, the morphism inequality and metric rescaling from RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §§1.3, 1.7, 2.1, 2.2, 2.4, 3.5 (a new supplier, on `main`) and the semistable tangent bundle from ArakelovGeometryAndAbelianHeights §3.7; its gap:hermitian-symmetric-power-slope stays, since SlopesOfHermitianVectorBundles 4.5 (b2) gives the constant 2 log r only for r ≤ 2."

## N01 — Untouched text: README, throughout: source locators given as extraction line numbers, and library declarations given with file line numbers

The README contains 83 locators of the form "bost95 lines 598–603". Four of them are in the rewritten lines of §2.3 (lines 286 and 290), but this change did not add them. It also gives 13 library declarations with a file line number, for example "`Mathlib/MeasureTheory/Group/GeometryOfNumbers.lean`, line 65" under From Mathlib. A reader cannot resolve the first kind, and the second goes stale with the next commit. Each one already has the theorem and page, or the declaration's name and file, so the line numbers can simply be dropped.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Contract: attained μ̂_max with −h(e)≤μ̂_max and invariance under finite extension (Slopes §2.1, §3.5) | ℤ⊕(ℤ,e^(−c)\|·\|), c>0, vectors e₁, e₂; Gaussian ideal (1+i) | μ̂_max=c, attained on ℚe₂; −h(e₂)=c≤c and −h(e₁)=0≤c; normalized degree −½ log 2 over ℚ(i) and over a quadratic extension | Agrees with §2.1 and §3.5 as stated |
| Contract: μ̂_min(Ē)≤μ̂_max(F̄)+h(φ) with μ̂_min=−μ̂_max(Ē∨) (Slopes §2.4 (a), §2.2, §1.3) | ×2 on Ō_ℚ; identity Ō_ℚ(i)→(O,2\|·\|); projection with ‖e₁‖=e^(−c) | h=log2−log2=0, giving 0≤0; h=log 2, giving 0≤−log2+log2; μ̂_min=0=−μ̂_max(Ē∨), giving 0≤0+0 | Agrees, finite places included |
| Contract: squared norms ×c₀ shift μ̂_max by −½ log c₀ (Slopes §2.1, ArakelovGeometryAndAbelianHeights §1.3 law) | Trivial line, c₀=4 and c₀=2 | Norm ×2 means c=−log 2 in the e^(−c) law, so the degree gains −log 2; slope −log 2. For c₀=2: −½ log 2 (dual +½ log 2) | Agrees, both signs |
| Contract: semistable Néron tangent bundle with Riemann metric, isometric base change (ArakelovGeometryAndAbelianHeights §3.7) | ℂ/(ℤ+iℤ), L=O([0]) and L⁴; law t̄(L^m)=t̄(L)(−½ log m) | H(1,1)=1, so length 1; L⁴ gives length 2 and slope −log 2=−½ log 4; E(i,1)=Im H(i,1)=1 as in the Conventions | Agrees with this README's Conventions and Checks (lines 1163, 1165) |
| §2.3 symmetrization sentence | E, L=O([0]), L⊗[−1]*L=O(2[0]) | Riemann form 2H; ‖γ‖²: 1→2; Δ(E): 1→2=2¹; tangent slope −½ log 2 | Agrees |
| §2.3 h(W) through §3.7 | Rank 0; rank-b subspace with L→L⁴; degree-two extension | h(0)=0; normalized degree −b log 2, so h rises by b log 2; unnormalized degree and [K′:ℚ] both double | Agrees with the Check at line 297 |
| §2.4 period theorem, reduction to symmetric L (Needs rewritten) | G=E, L=O([0]), ω≠0 | d: 1→2; q: q→2q; Δ(G_ω): 1→2; the factor 2^κ is absorbed into C_(g,2^g d) | Reduction valid |
| C01: symmetric-power gap against Slopes §4.5 (b2) | r=1, 2, 3; Sym³(ℤ³) | Constant of (b2): 0, 1.386, 3.178; 2 log r: 0, 1.386, 2.197; maximal slope ½ log 6=0.896, within 6.59 and 9.53 | The two differ for r≥3 only; bost95 Prop. A.4 needs a constant C(r) only |
| Earlier finding: Cartier attribution | Supplier contract on EllipticCurveModularityPartII §6.0f, line 1214 | Now reads "its existence, which needs characteristic zero, is proved there" | Repaired |

- Source locators checked against the text: 6. bost95 Lemma 5.4 is on pp. 136–137 (lines 598–603), Proposition 5.3 on pp. 134–135, §4.2 on p. 130 (lines 450–453), the start of §5.3 on p. 138 and Proposition A.4 on p. 149; gr14 §6.8 is on p. 377 (line 1420 running head; the bound at lines 1437–1442).
- Cross-roadmap citations resolved: SlopesOfHermitianVectorBundles §§1.3, 1.3a, 1.7, 2.1, 2.2, 2.4 (a), 3.5 and 4.5; `main` has the same text as this head apart from two consumer paragraphs, and `main` has not changed since the merge base. Also resolved: ArakelovGeometryAndAbelianHeights §3.7, which this pull request adds, and SuccessiveMinima 1.5 on `main`. No open pull request renumbers any of these, and #3027 adds no Arakelov §3.7.
- Dependency check: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`, with no UPWARD or CYCLE line. SlopesOfHermitianVectorBundles is on `main`. Neither it nor any of its suppliers consumes this roadmap; HeightsForLogSingularMetrics only compares with §2.3.
- Elaboration of `Suggested.lean`: two `sorry` warnings (lines 47 and 68) and nothing else. The diff changes no Lean, so the signatures and the padding probe stand as in earlier reviews.
- Automatic checks: all passed. The bare `import Mathlib` note is not raised.
- Declared gaps: four slugs (maximal-slope existence, morphism, metric rescaling, tangent metric) are closed by citation, and five remain in the README with named suppliers. The design plan's gap list still contains the four closed slugs.
- The change against the merge-base README: no layer and no item removed or retitled. The renamed contract heading carries no section tag, and no roadmap links to its old anchor.
- Overlap check: read ArakelovGeometryAndAbelianHeights, SlopesOfHermitianVectorBundles and FaltingsFinitenessAndIsogenyTheorems. The maximal slope, the slope inequality and rescaling are owned by SlopesOfHermitianVectorBundles §§2.1–2.4, and are cited. The semistable Hermitian tangent bundle is owned by ArakelovGeometryAndAbelianHeights §3.7, and is cited. The symmetric-power slope bound is owned by SlopesOfHermitianVectorBundles §4.5, but this roadmap requests it from ArakelovGeometryAndAbelianHeights (C01). FaltingsFinitenessAndIsogenyTheorems shares no slope object with this roadmap.

Source independence: changed passages only; 6 passages compared with 2 sources (bost95, gr14), none shared; largest share mw95, 40 citations by source id; contents not compared (no layer added, removed or reordered).

Research link: Layer 2 is Bost's proof (bost95, 1996) of the Masser–Wüstholz period theorem, and the later layers are the Masser–Wüstholz isogeny and endomorphism estimates (mw93-isog-preprint, mw94-preprint, mw95). Richard–Yafaev (ry25, 2025) use the uniform integral Tate bounds of Layers 7–8. This rests on the README's summary and references.

## Not verifiable

- mw93-periods and mw95-refine (waived), and igusa and fw84 (uncertified): no changed passage adds a locator into them.
- Gaudron–Rémond's paper on slopes of tensor powers, which gr14 §6.8 cites for the constant 2 log g, was not read. C01 relies only on bost95 Proposition A.4 and SlopesOfHermitianVectorBundles §4.5.

Automatic checks set aside as false positives: the overlap report says that SuccessiveMinima §1.5 is defined only by an open revision. On `main`, 1.5 is a numbered item of Layer 1 (`exists_successiveMin_witnesses`) and has no heading of its own, so the citation resolves.

## Source issues

- none

## For the human reviewers

- none
