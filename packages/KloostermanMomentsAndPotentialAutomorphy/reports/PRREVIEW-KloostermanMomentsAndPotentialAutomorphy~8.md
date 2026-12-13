# Review of KloostermanMomentsAndPotentialAutomorphy (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The change makes the proof sketch of the slope theorem at the coefficient prime `2` in §11.2 cite AutomorphicGaloisRepresentationsPartII §AG2.6.27 instead of Layer AG2.6. I checked that §AG2.6.27 on `main` states the full Frobenius-semisimple Weil–Deligne comparison at places above `ℓ` for regular algebraic essentially self-dual cuspidal representations over a totally real field, with the normalisation and the premise `ExtremelyRegularIrreducibility n` that the sentence uses, that ModularityAndLanglandsExtensions §2.43 still discharges that premise without a cycle, and that §11.2's locators and Checks hold. There is no finding. There are four small corrections, none blocking. One is about the change: the contract list still cites the layer that the proof sketch now cites by section. Two are about untouched text and are carried over from the previous review. One is about untouched text in §§10.3 and 11.2, which cite ArithmeticGaloisRepresentations §2.7 for Weil–Deligne local constants, although that section states only the constants of characters. There is one format note, and nothing is left for a human to decide.

## C01 — The supplier-contract entry and the *Needs* line of §11.2 still cite Layer AG2.6 for the theorem the proof sketch now cites as §AG2.6.27

The description says that "Citations elsewhere that name a single section's title or object now name that section". In this folder only the proof sketch changed. The entry under "From TauCetiRoadmap.AutomorphicGaloisRepresentationsPartII" (line 3025) opens "Layer AG2.6, totally real polarized coefficient-prime descent", which is the title of §AG2.6.27. The *Needs* line of §11.2 (lines 2380–2381) still reads "Layers AG2.5–AG2.6". The citations are not wrong, since the layer contains the section. However, a reader who goes from the proof sketch to the contract list finds the dependency recorded at a coarser grain than the sketch, and the description's sentence does not hold for line 3025. Writing "§AG2.6.27, totally real polarized coefficient-prime descent" at line 3025 and "Layer AG2.5; §AG2.6.27" in the *Needs* line would make the three places agree. Optionally, line 3019 could cite the premise `ExtremelyRegularIrreducibility n` as defined in §AG2.6.6.

## C02 — Untouched text: README.md still declares six supplier gaps that it already had on `main`

Each is a statement of this roadmap that rests on a contract no supplier states:

- gap:toric-exponential-sum-hodge-bound and gap:toric-exponential-sum-ordinarity, used in §1.7 (lines 532–560), with contracts on PadicDifferentialEquationsAndRigidCohomology Layer RD.6 (lines 2810, 2823);
- gap:irregular-stationary-phase, used in §§4.1, 5.4 (lines 1044, 1065, 1267, 1288), with its contract on MixedHodgeModulesAndIrregularHodgeTheory (line 2876);
- gap:nori-weight-filtration, used in §§4.4, 7.4 (lines 1146, 1773), with its contract on MotivesAndAlgebraicCycles (line 2961);
- gap:higher-thickness-picard-lefschetz, used in §9.1 (lines 2043, 2060), with its contract on PadicDifferentialEquationsAndRigidCohomology §RD.7.20 (line 2804);
- gap:orthogonal-motive-root-number, used in §11.3 (lines 2394, 2406), with its contract on MotivesAndAlgebraicCycles (line 2966).

The repair belongs in a separate pull request: state each one in its supplier as a new section at the end of the named layer and cite it from here, or state it in this roadmap if it is special to it.

## C03 — Untouched text: the contract of gap:irregular-stationary-phase is false as written, because a part of slope strictly between 0 and 1 at `∞` makes the transform singular at `τ = 0`

The contract (line 2876) allows "parts of slope different from one" alongside the factors `E^{c_i t} ⊗ R_i` and asserts that the inverse transform is smooth on `𝔸¹ ∖ {c_i}`. Take `π(x) = x²` and `M = π_+E^x ⊕ E^t`. At `∞`, `π_+E^x` has the factors `e^{±t^{1/2}}`, of slope `1/2`. The phase `tτ + t^{1/2}` is critical at `t^{1/2} = −1/(2τ)`, with critical value `−1/(4τ)`, so the transform carries `E^{−1/(4τ)}` at `τ = 0`. The only `c_i`, however, is `1`. The roadmap applies the contract only to `⊕_j E^{2(2j−k)t} ⊗ L_{−1}^{⊗k}` (§5.2), so requiring the extra parts to have slope greater than one, or dropping the clause, keeps every use. The previous review made the same remark, and the text has not changed.

## C04 — Untouched text: §§10.3 and 11.2 cite ArithmeticGaloisRepresentations §2.7 for local constants of Weil–Deligne representations, which that section does not state

A reader who follows the citation in the first proof sketch of §11.2 (line 2310, "§2.7 (equality of local constants)"), or the contract entry (line 2978, "local constants and their invariance under the same filtration"), finds only constants of characters. On `main`, §2.7 of ArithmeticGaloisRepresentations contains Tate's character constants by Gauss sums, the standard-test-function evaluations, the root-number product formula and finite-order character globalisation. Its scope paragraph assigns the higher-rank Deligne–Langlands constants and their Weil–Deligne extension to ArtinRepresentations §2.4. That section, also on `main`, constructs `ε(V, ψ, dx)` for complex Weil representations with finite inertia image, proves it multiplicative in exact sequences, and extends it to pairs `(r, N)` by the factor `det(−r(Φ) | V^I/(ker N)^I)`. With the `ker N` statement of ArithmeticGaloisRepresentations §2.6, this gives the equality §11.2 claims. §10.3 (lines 2153, 2195) uses "the local constants of ArithmeticGaloisRepresentations §2.7" for higher-rank parameters in the same way.

A separate pull request would fix this by citing ArtinRepresentations §2.4 for the Weil–Deligne constant and its multiplicativity in §§10.3 and 11.2, and in the contract list. ArithmeticGaloisRepresentations §2.7 would stay cited for the character constants and the conventions. ArtinRepresentations is on `main` and cites nothing of this roadmap.

## N01 — In the changed sentence (line 2327), "its Layer AG2.5" now has §AG2.6.27 as its antecedent

"AutomorphicGaloisRepresentationsPartII Layer AG2.5" would read unambiguously.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §11.2 slope theorem, via §AG2.6.27 (changed) | `k = 3`, `p = 2`, rank one | `M₃(2;T) = 1 + 4T`, root `−4`, `v₂ = 2`; Hodge slope `2`; rank one by local class field theory (§AG2.6.10), no premise | holds |
| same | `k = 5`, `p = 2`, `n_i = 2` | `1 − 4T + 64T²`, roots `2 ± 2u`, `u² = −15` in `ℚ₂`; `(1+u)(1−u) = 16`, slopes `2, 4` = Hodge `2, 4`; premise from ML §2.43 | holds |
| same, degenerate | `k = 1` | `M₁ = 1`, `V_{1,ℓ} = 0`: no slope asserted; §AG2.6.27 not invoked | holds |
| Normalisation, §11.2 against §§AG2.6.10, AG2.6.27 | `n = 1, 2` | supplier `ι⁻¹rec(Π_v|det|^{(1−n)/2})`; §11.2 `rec(π_{i,v}|det|^{(1−n_i)/2})`; twist trivial at `n = 1`, `|det|^{−1/2}` at `n = 2` | agree |
| Premise `ExtremelyRegularIrreducibility n` (§AG2.6.6) | labels `{0,1,3,7}`, `{0,1,2,3}` | a proposition over all CM `F₁`, independent of `π_i`; `0+3 = 1+2` excludes the second; ML §2.43 uses only §AG2.6.3, so no cycle | holds |
| §11.2 Corollary (`p = 2`, `k` odd) and Checks | `k = 3, 5`; `k = 6` | moments over `𝔽₂, 𝔽₄, 𝔽₈`: `3, −17, 63` → `1+3T−4T²`; `−5, 111, 703` → `1−5T+68T²−64T³`; `Z₆ = 1+7T−8T²` | Checks agree |
| Headline `momentSeries_weights` | `k = 3`, `p = 2` | `Q = 1 + 4T`, root `−1/4`, `|−1/4| = 2^{−2} = p^{−(k+1)/2}` | holds |
| Headline `momentSeries_eq_intPolynomial` | `p = 2`, `k = 1, 2, 3, 4, 5, 6` | `momentDegree`: `1, 1, 2, 1, 3, 2`; computed degrees `1, 1, 2, 1, 3, 2`, constant term `1` | holds |
| Headline `momentSeries_coeff_dvd` | `k = 5`, `p = 2` | `c_n = 1, −5, 68, −64, 0` against `2^{n(n−1)} = 1, 1, 4, 64, 4096` | holds |
| Headline `oddMoment_functionalEquation` | `k = 1`; `k = 3` | `Θ⁻` empty, `N₁ = 1`, `d = 0`, `Z₁ = 1−T`, `Λ₁ ≡ 1`; `N₃ = 3`, `d = 1` | holds |
| Headline `evenMoment_functionalEquation` | `k = 2` | `middleDim 2 = 0`, `N′₂ = 1`, `Z₂ = 1 − T` at every `p`; `r = 0`, `P = 1`, `ε = 1` (§11.5 Check) | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §11.2 (slope theorem, proof sketch) | AutomorphicGaloisRepresentationsPartII §AG2.6.27 | yes, on `main`; README identical at this head | yes: de Rham, full Frobenius-semisimple WD comparison at `v | ℓ` for RAESDC `π` over totally real `F`; `n ≥ 2` assumes the premise | normalisation through §AG2.6.10 |
| §11.2 (same sentence) | ModularityAndLanglandsExtensions §2.43 | yes, on `main` | yes: proves `ExtremelyRegularIrreducibility n` for every `n ≥ 2` (BLGGT Thm 5.5.2) | unchanged text |
| §11.2 (same sentence) | AutomorphicGaloisRepresentationsPartII Layer AG2.5 | yes, on `main` | yes: §§AG2.5.2–AG2.5.3 away-prime comparison | unchanged text |
| §11.2 (*Needs*; local factors) | ArithmeticGaloisRepresentations §2.5 | yes, on `main`; identical at this head | yes: the local `L`-factor of a Weil–Deligne representation through the supplied Frobenius semisimplification, which keeps `N` | untouched text |
| §11.2 (first proof sketch) | ArithmeticGaloisRepresentations §2.6 | yes, on `main` | yes: "purity from a pure graded" gives `WD(r)` pure of weight `w`, `L(r, X) = L(r̄, X)`, and says `ker N` induces `ker N̄` | untouched text |
| §11.2 (first proof sketch, "equality of local constants") | ArithmeticGaloisRepresentations §2.7 | yes, on `main` | no: rank-one Tate constants, test-function evaluations, root-number product formula, character globalisation; Weil–Deligne constants are ArtinRepresentations §2.4's | untouched text; C04 |
| §11.2 (*Needs*; conductor) | ArithmeticGaloisRepresentations §3.3 | yes, on `main` | yes: `a(r, N)`, `a(ρ) = a(WD ρ)` for `ℓ ≠ p`, invariance under Frobenius semisimplification | untouched text |
| §11.2 (slope theorem, proof sketch) | ArithmeticGaloisRepresentations §5.3 | yes, on `main` | yes: equal Frobenius polynomials on a density-one set give `W₁^ss ≅ W₂^ss`, coefficients in a common Hausdorff field | sentence before the change, untouched |
| §11.2 (slope theorem and corollary sketches) | PadicHodgeTheory §3.2 | yes, on `main` | yes: the sign dictionary, de Rham weight `h` counting `gr^{−h}`, `HT(χ_p) = +1` | untouched text |
| §11.2 (slope theorem, proof sketch) | PadicHodgeTheory §5.3 | yes, on `main` | yes: `D_pst` on potentially semistable `V` with exactness, over every `p`-adic field, `p = 2` included | untouched text |
| §11.2 (slope theorem, proof sketch) | NoncommutativeAndEquivariantIwasawa §F.6.3 | yes, on `main` | yes: de Rham iff potentially semistable, every finite-dimensional continuous representation, every `p`-adic field, `p = 2` included | `deRham_iff_potentiallySemistable` is a name proposed there, undeclared at the pin |
| §11.2 (corollary sketch) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.2 | yes, on `main` | yes: weak admissibility iff Newton polygon on or above Hodge polygon for every `φ,N`-stable subobject, equal endpoints | untouched text; name proposed there |
| §11.2 (corollary sketch) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.3 | yes, on `main` | yes: `D_st(V)` weakly admissible for semistable `V` over a `p`-adic field with perfect residue field (§R07.3.1), every rank | untouched text; name proposed there |

- Previous review (pull request #5304 at `840ca8d`, accepted, no finding). Its C01 is repaired: the *Needs* line of §6.1 reads "AnalyticToricGeometryPartII §§0.3, 0.5, 0.8 and 0.11" (line 1427), and the contract list has a §0.8 entry (line 2938). Its C02 and C03 are not repaired and lie in untouched text: here they are C02 and C03.
- Merge base against head: 12 layers at both. No heading, layer, item or Lean declaration was removed, added or renamed; one line changed. `main` has moved to `519cb88`, but neither this folder nor the supplier's README changed between `66d1f26` and `519cb88` (only the supplier's PROGRESS.md and STATUS.md did).
- Source locators checked against the text, 6, all in §11.2 (the seeded target that falls in the change): FSY Lemma 5.40, p. 58 (FSY line 2629); Remark 5.41, p. 59 (FSY lines 2660–2679); Corollary 5.27 and Remark 5.28, pp. 51–52 (FSY lines 2294–2323); Haessig-Hecke Theorem 1.1, p. 1 (line 52), and Theorem 4.1, p. 5 (line 339). The printed running heads agree with the page markers. The other sampled targets are untouched and unaffected.
- Cross-roadmap citations resolved: 12 (table above, read on `main`; the READMEs of ArithmeticGaloisRepresentations, PadicHodgeTheory, NoncommutativeAndEquivariantIwasawa and FiniteFlatGroupsAndIntegralPadicHodgeTheory are identical at this head), plus the scope bullet (line 2673) and the contract bullets (lines 3019, 3025, 3031) against the supplier sections. RD.7.21–RD.7.22 of PadicDifferentialEquationsAndRigidCohomology, which state the odd-`p` coefficient bound, are already cited by §9.1 (lines 2033–2060), so there is no second owner.
- Elaboration with `lake env lean`: five "declaration uses `sorry`" warnings and nothing else. `Suggested.lean` and the pins are unchanged since the merge base, so the one-tactic probe and the binder comparison were not repeated. All automatic checks passed (one note on form, the bare `import Mathlib`; six inherited gaps, see C02).
- Dependency check: `depcheck: 35 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line. AutomorphicGaloisRepresentationsPartII is on `main` and earlier in the merge order (line 179 against 337).
- Overlaps: pull request #5417 also changes this folder and merges cleanly with this one. No id cited here is dropped by an open pull request, and this pull request drops none. The description's count of 87 changed READMEs matches the diff.

Overlap check: read KloostermanSheavesAndBesselIsocrystals, MixedHodgeModulesAndIrregularHodgeTheory, PadicDifferentialEquationsAndRigidCohomology; nothing shared by the change. Coefficient-prime local–global compatibility is owned by AutomorphicGaloisRepresentationsPartII (scope bullet, line 2673), and none of the three claims it.

Source independence: changed passages only. 2 passages (the changed sentence and the proof sketch it stands in) were compared with 1 source (FSY Lemma 5.40 and Remark 5.41, which argue through strict compatibility after Patrikis–Taylor rather than a coefficient-prime descent); none is shared. Largest share FSY, 62 of 70 parenthesised locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap proves the theorems of Fresán–Sabbah–Yu (2018/2022) on the motives, Hodge numbers and functional equations of the `L`-functions of symmetric-power moments of Kloosterman sums, by potential automorphy (Patrikis–Taylor) after Yun (2013). The changed citation supplies the coefficient-prime comparison behind FSY Remark 5.41. This rests on the README summary and on FSY.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
