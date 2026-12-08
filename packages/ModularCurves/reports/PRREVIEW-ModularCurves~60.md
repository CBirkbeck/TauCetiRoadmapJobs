# Review of ModularCurves (pull request #4687 at 608f067)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 190 changed lines since `0a7d567`. Checked: the new §§0.10 and 10.5, the rewritten passages of §§0.2 and 10.1, the changed *Needs:* lines of §§10.3–10.4, the Layer 10 order of proof and the new supplier entries, against the README at the merge base, the pinned Tau Ceti and Mathlib declarations they name and Mazur's Eisenstein-ideal paper, II §§1–2; also the three remarks of the previous review, the citations other roadmaps make of the moved material, the dependency check and the elaboration of `Suggested.lean`. Accepted with no finding: the mathematics of the changed passages holds, no layer, id or statement is lost, and the previous review's two small corrections and its format note are all repaired. There are three small corrections and no format note, none blocking. Left for the human reviewers: Katz–Mazur, the source cited most, could not be read.

## C01 — Three other open pull requests carry an earlier text of §0.10 and conflict with this one, and no order is stated

Pull requests #4186, #4189 and #4349 change `TauCetiRoadmap/ModularCurves/README.md` too, and their heads do not merge with this one. Their text of the roadmap differs from this head in 27 lines, all of them the passages this pull request last corrected: §0.10 there still claims representability "under §0.3's hypotheses" with no class of `G`, and the supplier contracts there lack the five `fppfQuotient…` declarations and the "10.5" in the Mathlib normalisation bullet. Whichever merges second would restore or collide with the older wording.

The description names only one stacked pull request ("the pull request that orders the remaining cycles"). It would help to say that #4186, #4189 and #4349 are rebased on this one before they merge, so that this head's §0.10 and supplier entries are the ones kept.

## C02 — The description does not say that §0.10 changes the representability claim

The description presents §0.10 as "the fppf quotient by a finite locally free normal subgroup (stood on §0.3), which names Tau Ceti's affine quotient declarations and gains a Check". Against `main` the statement itself also changed in two ways a reader of a specification change should be told. On `main`, §0.2 asked for the quotient of a closed finite locally free subgroup "under the representability hypotheses of Layer 0.3"; at this head (§0.10, lines 1151–1163) the subgroup is required to be normal, and representability by a scheme is claimed for `G` affine over `S`, by §0.3 item 3 applied to `G ×_S C ⇉ G` over affine opens of `S`, with the elliptic-curve case sent to §2.2.

A sentence such as "§0.10 requires the subgroup to be normal and states representability of the quotient for `G` affine over `S`" in the ModularCurves bullet would make the description match the head.

## C03 — One roadmap on `main` still cites Layers 0B–0C alone for the representable fppf quotient that is now §0.10

SmallRamificationAndAbelianVarietyBaseCases, in its supplier table (line 150), cites "`ModularCurves`, Layers 0B–0C" for "Finite locally free closed subgroups, representable fppf quotients and exactness". With this change the quotient by a closed finite locally free subgroup and its exactness are §0.10's; §0.2 keeps only a pointer to it. The citation still resolves through that pointer, so nothing breaks, but the pull request updates the same citation in three other roadmaps and leaves this one. Adding "and 0.10" to that row would complete the set; the Downstream consumers paragraph of this README (line 4821) would then name it beside FiniteFlatGroupsAndIntegralPadicHodgeTheory.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Previous C01: §0.10's pointer to the supplier contracts | `### From Tau Ceti` bullet and Scope paragraph at this head; pin files | all 5 names now listed with files (lines 5638–5643); Scope names the sheaf, projection, kernel, torsor square (§0.10); Mathlib bullet reads "§§9.5, 10.1, 10.5" | repaired | none |
| Previous C02: class of `G` for representability | §0.10 lines 1153–1163 | "for `G` affine over `S`, prove that the quotient is represented by a scheme"; route by §0.3 item 3; elliptic case §2.2 | repaired | none |
| Previous N01: indentation in Scope and ownership | line 4975 | begins with two spaces, as its neighbours | repaired | none |
| §0.2: `Qᴰ ≅ ker(Gᴰ → Cᴰ)` for a given exact `0 → C → G → Q → 0` | `C = 0`; `C = G`; `0 → μ_p → μ_{p²} → μ_p → 0` over `𝔽_p` | `ker(Gᴰ → 0) = Gᴰ`; `ker(id) = 0`; `ker(ℤ/p² → ℤ/p) = pℤ/p² ≅ ℤ/p = (μ_p)ᴰ` | holds | none |
| §0.10: fppf quotient by a closed finite locally free normal `C`; scheme when `G` is affine over `S` | `C = 1`, `C = G`; `G` affine over affine `U ⊆ S`; `E[N] ⊆ E` | `G/1 = G`, `G/G = S`; `G_U ×_U C_U ⇉ G_U` has finite locally free projections on an affine scheme, §0.3 item 3 applies and `R = X ×_{X/R} X` gives the fppf sheaf; `E` not affine, sent to §2.2 | holds | none |
| §0.10: Tau Ceti's affine quotient needs only a normal Hopf ideal | `Fppf/Quotient/Basic.lean`, signature of `fppfQuotientSheaf` | arguments `(H : CommHopfAlgCat R) (I : HopfIdeal R H) (hI : I.IsNormal)`; docstring: no representability claim | agrees with the README | none |
| §0.10 Check: `𝔾_m/μ_p ≅ 𝔾_m` by `t ↦ t^p` over `𝔽_p` | `p = 2`, `p = 3` | bases `{1, t}`, `{1, t, t²}` of `𝔽_p[t^{±1}]` over `𝔽_p[t^{±p}]`; kernel `𝔽_p[t]/((t − 1)^p)`, one point; quotient of points would have degree 1, not `p` | true, separates | none |
| §10.1: `X_H` proper over `ℤ[1/N]`, being finite over `ℙ¹_j`; `X_H` over `𝔸¹_j` is `Y_H` | `N = 5`, `H = Δ`; `Y_H → 𝔸¹_j` finite | `X₀(5) → ℙ¹_j` finite of degree 6, `ℙ¹` proper, composite proper; relative normalisation in a finite source is the source; no smoothness or Cartier divisor used | holds; *Needs:* without §§0.1, 10.2 is right | none |
| §10.5: `X_H` smooth over `ℤ[1/N]` (interior §6.4, boundary §10.2) | `N = 5`, `N = 11`; fibre at `N` | `Y_H` open, `Cusps_H` its closed complement, the two loci cover `X_H`; Mazur p. 66 uses smoothness of `X₀(N)` for `char k ≠ N`; fibre at `N` excluded | holds | none |
| §10.5: `Norm_{ℙ¹_k}(Y_{H,k}) → X_{H,k}` iso, `k` algebraically closed, `char k ∤ N` | Mathlib `normalizationPullback` with `f : Y_H → ℙ¹_j`, `g : ℙ¹_k → ℙ¹_{ℤ[1/N]}`; `D(t) ↪ Spec k[t]` | type `(pullback.snd f g).normalization ⟶ pullback f.fromNormalization g`: source `Norm(Y_{H,k})`, target `X_{H,k}`; `D(t)` at `t = 0`: `∅ → Spec k` | direction and hypotheses as stated | none |
| §10.5: naturality under `Scheme.Hom.normalizationMap` | `φ = id`; `Y₁(N) → Y₀(N)`; diamond automorphisms; `w_N` | `normalizationMap (φ) (hφ : φ ≫ g = f)` needs `φ` over the base; the first three are over `ℙ¹_j`; `w_N` is not and is not claimed (§10.2 treats it apart) | holds | none |
| §10.5 Check 1: density of `Y₀(N)_k` | `N = 5`; `V(t) ⊂ Spec k[t]` | `[∞] + 5[0]`, degree `6 = N + 1`, agrees with §10.2's `Cusps₀(N) = [∞] + N[0]` and rank `(N² − 1)/(2·|H|) = 6`; `k[t]/(t)` is torsion over `k[t]`, not flat | true | none |
| §10.5 Check 2: normality of source and target | interior and cusp points over algebraically closed `k` | `Y_{H,k}` smooth gives the source normal; a curve over such `k` is normal exactly where it is smooth, so the target needs the boundary | true | none |
| §10.2 (sampled; one phrase changed to §10.5) | Mazur II §1, p. 64; `N = 5` | Mazur: the stack map is unramified at `∞`, ramified at `0`; cusps are sections after any base change; widths `2·1 + 2·5 = 12`, `1 + 5 = 6` | agrees with source | none |
| §10.3 (sampled; now needs §10.5) | Mazur II §2, Table 1 and Def. 2.2, p. 64; p. 66 | `k` algebraically closed, `char ≠ N`; cusps unramified; six rows; the different-degree argument on p. 66 uses that `X₀(N)` is smooth | agrees; the added §10.5 is the right need | none |
| §10.4 (now needs §10.5) | `N = 11, 13, 37`; Mazur Cor. 2.3, p. 67 | `n = 5, 1, 3`; order of `H` `1, 6, 6`; `n · ord H = 5, 6, 18 = (N − 1)/2` | holds | none |
| §0.2 (sampled; quotient sentence moved out) | consumers of §0.2 inside the README | no *Needs:* line cites §0.2 for a quotient construction; §0.3 needs §0.2, §0.10 needs both, §0.2 needs neither | acyclic | none |
| Layer 10 order of proof | *Needs:* lines at the head | 10.1 ← 10.2 ← 10.5 ← 10.3 ← 10.4; §10.2's normality of `X_H` comes from normality of `Y_H`, not from §10.5 | acyclic | none |
| Headline: `X_H` smooth and proper over `ℤ[1/N]`, reduced cusps finite étale of rank `(N − 1)/ord H` | `N = 5`, `H = 1` and `H = Δ` | ranks `4` and `2`; supplied by §§10.1, 10.2, 10.5; not in `Suggested.lean`, whose docstring names the missing diamond action | holds | none |
| C03: SmallRamificationAndAbelianVarietyBaseCases supplier table | line 150 of its README on `main`; the three roadmaps this pull request updates | row cites "Layers 0B–0C"; the other three now add "0.10" | resolves through §0.2's pointer | C03 |

- Source locators checked against the text: 4, all in Mazur 1977 (II §1 cusp sections and ramification of the stack map, p. 64; II §2 Table 1 and Definition 2.2, p. 64; the different argument, p. 66; Corollary 2.3, p. 67).
- Library declarations opened at the pins: 9 (Tau Ceti `Fppf/Quotient/` `Basic.lean`, `Projection.lean`, `Exact.lean`, `Torsor.lean`; `Normalization/Basic.lean`, `Normalization/Finite.lean`; `Quotient/EquivalenceRelation.lean`; Mathlib `AlgebraicGeometry/Normalization.lean`).
- Cross-roadmap citations resolved: the §0.10 citations of CyclotomicClassGroupsAndStickelberger, FiniteFlatGroupsAndIntegralPadicHodgeTheory and LubinTateFormalModulesAndQuasiCanonicalLifts at this head; the Layer 0B/0C and Layer 10 citations of ten roadmaps on `main` (all at layer level or through §0.2's pointer; one remark, C03).
- Record: 11 layers at the merge base and at the head, none removed or retitled; the statements taken out of §§0.2 and 10.1 stand in full in §§0.10 and 10.5, with pointers left behind; `Suggested.lean` unchanged.
- Other open pull requests changing this roadmap: 8; five carry this head's text, three an earlier one (C01).
- Automatic checks: all pass; no file changed outside the pull request's own folders. Dependency check output: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` exits 0 with 32 warnings, all `declaration uses sorry`; one `import Mathlib` plus `TauCeti.*` modules, no `set_option`.
- Wording: 7 changed passages (§0.10 statement and Check, §0.2 comparison, §10.1 properness, §10.5 smoothness, §10.5 comparison, §10.5 Checks) compared with Mazur II §§1–2; no shared runs.

Downstream use: `X_H` is a smooth proper relative curve over `ℤ[1/N]` for prime `N ≥ 5` and `H ≤ Δ`, 5 clauses: `X_H` → §10.1 (Mathlib `Scheme.Hom.normalization`); proper → §10.1 (Tau Ceti `projectiveLine`, `isFinite_fromNormalization_of_isJapanese`); smooth on `Y_H` → §6.4 through §10.5; smooth along the cusps → §10.2 through §10.5; `Y_H` with its `j`-map → §§6.2–6.5.

Overlap check: read SchemeAndStackFoundations (on main and at its open head), JacobianChallenge, PurityForFlatCohomology, and AbelianSchemesAndArithmeticModuli §A3.3, whose title §0.10 shares. Finite locally free group schemes and the affine quotient by a finite locally free equivalence relation are owned by ModularCurves (SchemeAndStackFoundations names it as owner, PurityForFlatCohomology consumes Layer 0.2); quotients of abelian schemes are owned by AbelianSchemesAndArithmeticModuli §A3.3; JacobianChallenge shares nothing. Nothing is newly shared by this change.

Source independence: changed passages only; 7 passages compared with 1 source (Mazur 1977), none shared; largest share KM (Katz–Mazur 1985), by far the most locators, text not readable; contents not compared (no layer added, removed or reordered).

Research link: Layer 10's compactified curves, cusps, ramification table and Shimura covering are the geometric inputs of Mazur, *Modular curves and the Eisenstein ideal* (1977), II §§1–2; Layers 0–9 build the moduli theory of Katz–Mazur (1985). Rests on the README's summary and Mazur interface, and on the Mazur text read.

## Not verifiable

- Katz–Mazur, *Arithmetic Moduli of Elliptic Curves* (1985): Notes Added in Proof (pp. 508–509) and 8.5, cited in the text moved to §10.5, and the Katz–Mazur locators of the sampled sections. The book is not among the texts held, and has no open copy.
- SGA 3, Exposé V, Théorème 4.1, on which §0.10's representability route rests through §0.3 item 3: not opened; the statement used was read in Tau Ceti's `Quotient/EquivalenceRelation.lean` at the pin instead.

## Source issues

- none

## For the human reviewers

- Not tested: Katz–Mazur, the source with the largest share of the locators, could not be read legally. The changed passages that cite it (§10.5: Notes Added in Proof, 8.5) were not compared with it.
