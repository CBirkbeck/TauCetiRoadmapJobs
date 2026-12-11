# Review of ArakelovGeometryAndAbelianHeights (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 132 lines changed since `7633b39`. All of them arrive by the merge of `main` into the branch: §3.7 (the semistable hermitian tangent bundle), §5.10 (cubist models of symmetric ample line bundles), one sentence of the Layer 5 Dependencies, one paragraph of the downstream consumers, and the two generated files `PROGRESS.md` and `STATUS.md`; the pull request's own change to this folder is line for line what the previous review read. Both new sections were checked against Bost and Pazuki at their locators, their Checks recomputed and their supplier citations resolved; nothing is wrong in them. There is no finding and no small correction; three format notes (two carried, one new), none blocking. One question remains for the human reviewers, as before.

## N01 — §1.5b, line 309, cites Roy–Thunder for the heights `H_Ξ` without a locator

DiophantineApproximationAndTranscendence §§2.5a and 2.5c cite §1, Lemma 3.1 and Propositions 4.1–4.2 of the same paper for the same heights; those locators would do here.

## N02 — §5.3, line 2006, calls the extension `ω_G`, while the same sentence writes the extended Hodge line as `ω̄_G`

One notation would do.

## N03 — The first Check of §5.10, line 2224, gives "No power of it is principal" as the reason §5.8 does not apply

§5.8 also covers the powers `M^{⊗r²}` of a principal line `M`, so the reason that closes the argument is that no power of `L` is a power of a principal line: `χ(L^{⊗n}) = 2n²` is never a square `k^{2g} = k⁴`. The conclusion stands; the wording could say this.

## Previous findings

The previous report, of `7633b39`, had no finding (no R-numbered remark) and no small correction. Its format notes and its question:

- N01 (Roy–Thunder without a locator) — not repaired: line 309 unchanged; written again.
- N02 (`ω_G` beside `ω̄_G`) — not repaired: the sentence is unchanged, now at line 2006; written again.
- The question on the bound for `μ̂_max(SymⁿĒ)` is closed: FaltingsFinitenessAndIsogenyTheoremsPartII on main (its line 1150) now takes that bound from RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §4.5 (b2), and asks this roadmap only for §§3.7 and 5.10.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §3.7 metric `h_τ(v,w) = H(w,v)`, `‖v‖² = H(v,v)` | `ℂ/(ℤ+τℤ)`, `L = O(m[0])` | `H(v,w) = m·v w̄/Im τ`; `Im H(1,τ) = −m` integral; covolume of `Λ` for `H` is `m = χ(L)`, as Bost §2.1.2 states (Bost1996 line 118) | agrees |
| §3.7 `t̄(A, L^{⊗m}) = t̄(A, L)(−½ log m)` | §1.1: `Ē(c)` has norms `e^{−c}‖·‖`; `m = 4` | Riemann form `m·H`, norms `×√m = e^{½ log m}`, so `c = −½ log m`; slope changes by `c`: `−log 2` for `m = 4`, the first Check's value | agrees |
| §3.7 Check: `deĝ(t̄^∨)/[K:ℚ] = h(E/K) + ½ log m` | `g = 1`; `11.a2`, `m = 1` | `‖dz‖² = covol/m` against `‖dz‖²_Fal = covol`: `−½ log(covol/m) = −½ log covol + ½ log m`; tangent degree `−h = 0.308`, matching §5.9's `h_st,Fal(11.a2) ≈ −0.308` | agrees |
| §3.7 Check: the semistable extension is needed | `27.a3`, `K′` semistable | Néron map gives `ω_{𝒜′} ⊂ ω_𝒜 ⊗ O_{K′}`, so `Lie(𝒜) ⊗ O_{K′} ⊂ Lie(𝒜′)` properly when `h(E/ℚ) > h_st` (§3.6: difference `≥ log 3/[K′:ℚ]`); degree `−h(E/ℚ) − ½ log m < −h_st − ½ log m` | agrees |
| §3.7 quotient metric on `Sym²` | `e₁, e₂` orthonormal | preimages of least norm: `e₁⊗e₁` (1) and `(e₁⊗e₂ + e₂⊗e₁)/2` (squared norm `½`); values `1, ½, 1` | agrees |
| §3.7 degenerate case | `g = 0`, `n = 0` | `t̄ = 0`; `Sym⁰ = Ō_{K′}`, degree `0` | agrees |
| §3.7 invariance of normalized slopes | `K″/K′` finite | §1.6: degree `× [K″:K′]`, divided by `[K″:ℚ] = [K″:K′][K′:ℚ]`; saturated submodule stays saturated under the flat `O_{K′} → O_{K″}` (quotient projective) | holds |
| §5.10 degree identity `−½h_F + ¼ log(χ(L)/(2π)^g)` | Pazuki Theorem 3.4(v); `g = 1` normalisations | Pazuki: slope `−½h_F(A) + ¼ log(ρ(L)/(2π)^g)`, `h_F` with `i^{g²}(2π)^{−g}∫α∧ᾱ` (Deligne); `g = 1`: `‖dz‖²_Del = covol/π`, so `h_Del = h_Fal + ½ log π`, as §2.7 | agrees |
| §5.10 Check: `E₁ × E₂`, `pr₁^*O(0) ⊗ pr₂^*O(2[0])` | `n ≥ 1` | `χ = 1·2 = 2`; rank `2n²`; `¼ log(2n²/(2π)²) − ¼ log(n²/(2π)²) = ¼ log 2`; `2n² = k⁴` has no solution | agrees (wording: N03) |
| §5.10 Check: `O(2[0])` on an elliptic curve | `P, Q ∈ E[2]`, `e₂(P,Q) = −1` | `#K(L) = 4 = χ(L)²`; lifts satisfy `UV = −VU` on a plane, so a common eigenline `v` would give `UVv = −VUv = UVv`, `v = 0` | agrees |
| Description: "it loses or renumbers no section", the sections and suppliers gained | the folder against `main` at this head | 0 headings removed, 25 added; the pull request's own 679 changed lines equal those at `7633b39` except the Layer 5 Dependencies line, which now ends with main's sentence on §5.10 | holds |
| `Suggested.lean` | elaboration at the pins | 0 declarations, no `set_option`; exit 0, no output; unchanged since `7633b39` | holds |

The rows for every other statement stand as in the previous review, of `7633b39`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.7 | AbelianSchemesAndArithmeticModuli §A5.1 | yes, line 2273 | yes | tangent space and period lattice (`AbelianLattice`) |
| §3.7 | AbelianSchemesAndArithmeticModuli §A5.2 | yes, line 2320 | yes | `H = E(J·,·) + iE`, linear in the first variable, positive |
| §3.7 | AbelianSchemesAndArithmeticModuli §A5.3 | yes, line 2373 | yes | Appell–Humbert: `Pic⁰` has `H = 0`, `L^{⊗m}` has `mH` |
| §3.7 | NeronModelsAndSemistableAbelianVarieties §1.1 | yes, line 156 | yes | the mapping property giving `𝒜′ ⊗ O_{K″} → 𝒜″` |
| §3.7 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes, line 555 | yes | the invariant-differential lattice |
| §3.7 | NeronModelsAndSemistableAbelianVarieties §3.3 | yes, line 1025 | yes | `M⁰ ×_R R′ → N⁰` an isomorphism for semistable `A` |
| §5.10 | AbelianSchemesAndArithmeticModuli §A1.5 | yes, line 471 | yes | theorem of the cube |
| §5.10 | AbelianSchemesAndArithmeticModuli §A2.4 | yes, line 873 | yes | `h⁰ = χ = c₁^g/g!`, hence `χ(L^{⊗n}) = n^g χ(L)` |
| §5.10 | AbelianSchemesAndArithmeticModuli §A3.6 | yes, line 1284 | yes | `ThetaGroup`, `K(L)` and its commutator pairing |
| §5.10 | AbelianSchemesAndArithmeticModuli §A5.2 | yes, line 2320 | yes | the Riemann form whose invariant form is the curvature |
| §5.10 | NeronModelsAndSemistableAbelianVarieties §3.10 | yes, line 1400 | yes | semistable reduction after a finite separable extension |
| Layer 5 Dependencies (new sentence) | AbelianSchemesAndArithmeticModuli §§A1.5, A2.4; NeronModelsAndSemistableAbelianVarieties §3.10 | yes | yes | the same sections as §5.10's needs line |
| Downstream consumers (new paragraph) | FaltingsFinitenessAndIsogenyTheoremsPartII | yes, its lines 1156–1158 | yes | that roadmap's contract asks exactly §3.7 and §5.10 |

- Change since `7633b39`: 62 lines of the README (§3.7, §5.10, one Dependencies sentence, one consumers paragraph), all identical to the text on `main`; `PROGRESS.md` and `STATUS.md` new and generated; `Suggested.lean` identical.
- Source locators checked against the text: 6. Bost1996 (the Numdam file, whose first page is a cover sheet, so printed page = page marker + 113): §2.1.2 on pp. 117–118 (lines 104–120), §4.2 and Théorème 4.2 on pp. 128–130 (lines 398–453), §5.1.1 on pp. 132–133 with `g ≥ 2` and `L` symmetric (lines 503–516), the quotient metrics on symmetric powers on p. 149 (lines 822–825, 836–838). Pazuki (arXiv v2): Definition 3.1 on p. 11 (line 504), Theorem 3.4 on pp. 12–13 (lines 528–575).
- Seeded sample: of the seeded sections only §3.7 lies in the changed passages; its three Bost locators are among the six. §5.10, not seeded, was checked in full as a changed passage.
- Library declarations opened at the pin: `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.symmetricPower` (`TauCeti/AlgebraicGeometry/VectorBundle/SymmetricPower/Basic.lean`), `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.pullbackSymmetricPowerIso` (`…/VectorBundle/SymmetricPower/Pullback.lean`), `TauCeti.AlgebraicGeometry.tildeSymmetricPowerIso` (`TauCeti/AlgebraicGeometry/Modules/SymmetricPower/Affine.lean`): all three exist under the names §3.7 gives.
- Cross-roadmap citations resolved: 13 (the table above), each on main and unchanged by this pull request.
- Description against the head: read as it stands on the pull request. Its sentences on this folder ("gains … (§1.2a) … (§§5.1a–5.1d); it loses or renumbers no section. It gains five suppliers …") hold: §§3.7 and 5.10 are on `main` already and are no change of this pull request, so the description rightly does not list them.
- Automatic checks: every check passed. The dependency check prints `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. `lake env lean` on `Suggested.lean`: exit 0, no output.
- Overlaps: one other open pull request changes this roadmap (a meta change marking core roadmaps) and merges cleanly with this one; no cited id is dropped, no id of this roadmap is dropped.

Overlap check: read RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles, ArakelovGeometryAndAbelianHeightsPartII and FaltingsFinitenessAndIsogenyTheoremsPartII; the semistable tangent bundle (§3.7) and the cubist models with their section lattices (§5.10) are owned here and cited by FaltingsFinitenessAndIsogenyTheoremsPartII; the bound for `μ̂_max(SymⁿĒ)` is owned by SlopesOfHermitianVectorBundles §4.5; slopes, the Harder–Narasimhan filtration and good metrics stand as before; nothing else shared.

Source independence: changed passages only; 7 passages (the statements, the routes and the source lines of §§3.7 and 5.10, and the first Check of each) compared with 2 sources (Bost1996 lines 104–120, 398–453, 503–516, 822–838; Pazuki lines 457–575), none shared: the README states, in English and in its own order, facts the sources give in French prose or as a numbered list, with extra content (base change of the lattice, the dependence on `L`) the sources lack. Largest share Gaudron2008, 42 of the 105 named locators of the pull request's added text, as before. The change adds two sections and no layer, so the arrangement was not compared again.

Research link: Layers 1A–1B are Bost's slope method (Bost 1996; Bost 2001), used in the period and isogeny theorems of Bost and of Gaudron–Rémond (2014) that FaltingsFinitenessAndIsogenyTheoremsPartII consumes; §§5.1a–5.1d are Mumford's good metrics (1977), behind the modular height of Layer 5. Rests on the README's Downstream consumers paragraph and Bost1996 Appendice A.

## Not verifiable

- Bost1996, the displayed formulas of §2.1.3 and of Théorème 4.2 (ii) (the slope (4.4)): the text extraction drops displays. The slope formula and the normalisation of `h_F` were read in Pazuki, Theorem 3.4(v) and §2.2, instead.
- The isometric action of `K(L)` on `π_*ℒ` over a semistable model with disconnected fibres: Bost1996 proves it in good reduction and, on p. 130, refers to his "Intrinsic heights of stable varieties and abelian varieties", 4.3.1–4.3.2, for the general case; that paper was not opened. Pazuki's Theorem 3.4(v) states the semistability that the action yields, for every Moret–Bailly model.
- Roy–Thunder (J. reine angew. Math. 476, De Gruyter, paywalled): cited in §1.5b without a locator (N01); not opened.

## Source issues

- none

## For the human reviewers

- RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles states §§1.5a–1.6a and 1A.1–1A.5 of this roadmap again, labelled "Corollary of: ArakelovGeometryAndAbelianHeights", under the convention the description proposes.
- The two recorded decisions (the move out of GeneralizedRiemannHypothesisFromWindowBounds; family sections moved to general roadmaps) concern removals from other folders; this folder removes nothing, so neither had to be applied here.
- Every line changed in this folder since the last review is text of `main` brought in by a merge (§§3.7 and 5.10 among it); the pull request's own change to the folder is unchanged.
