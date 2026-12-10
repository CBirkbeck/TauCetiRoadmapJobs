# Review of QuasiregularMaps (pull request #5316 at 9824995)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 74 changed lines since `d0f41ab`. I checked every SobolevMapsBetweenManifolds citation in the 16 changed *Needs* lines and the six rewritten contract paragraphs against that roadmap on `main`. Each cited section exists and states what is used, with hypotheses that cover the use, so there is no finding. There are three small corrections and no format notes, none blocking. One is in the changed text: the *Needs* lines that lost the gap token for the weak differential no longer point to §3.1 for null sets. The other two are about untouched text: the pinned Tau Ceti now proves four of the five theorems in `Suggested.lean`, and the README names none of the Tau Ceti declarations that now realise its Euclidean items. Nothing is left for a human to decide.

## C01 — Five changed *Needs* lines no longer cite SobolevMapsBetweenManifolds §3.1, though their statements compare null sets

The gap token for the weak differential, which this change removes, also covered the clause "chartwise null sets are the null sets of `TauCeti.riemannianVolume`". The supplier-contracts paragraph now assigns that clause to the supplier's §3.1. However, the *Needs* lines of §2.1, §2.2, §2.3, §2.6 and §2.8 (README lines 375, 402, 425, 499, 559) cite only the supplier's §4.2–§4.3 and the sections listed with them.

These five sections still use that comparison:
- the §2.1 bullet that "almost every" does not depend on the metric;
- the essential supremum for `TauCeti.riemannianVolume` of a weak differential that is fixed only off a chartwise null set (§2.2, §2.3, as the Conventions bullet says);
- chart-level null sets read as Riemannian-volume null sets (§2.6, §2.8).

The provider is not missing: the Layer 2 Dependencies (line 660) and the Conventions (line 111) cite the supplier's §3.1. Only the pointer on each target is gone. In §2.9 the change made the analogous repair by adding §6.2. Adding "§3.1" to the SobolevMapsBetweenManifolds citations on these five lines would do the same here.

## C02 — Untouched text: `Suggested.lean` restates with `sorry` four theorems that the pinned Tau Ceti proves

As acceptance tests these four declarations ask an implementer for nothing, and a statement the pinned library proves is not restated with `sorry`. I checked this on a scratch copy of the file that also imports `TauCeti.Analysis.Quasiregular.InnerOuter` and `TauCeti.Analysis.Calculus.ACL.OfWeakDeriv`. Three of the theorems close with one `exact` each:

| `Suggested.lean` theorem | line | closed by |
|---|---|---|
| `IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow` | 94 | `TauCeti.IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow` |
| `IsQuasiregularOn.of_det_le_mul_minimalStretch_pow` | 110 | `TauCeti.IsQuasiregularOn.of_det_le_mul_minimalStretch_pow` |
| `ae_hasLineDerivAt_of_hasWeakFDerivOn` | 181 | `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt` |

The fourth, `isACLpOn_iff_exists_hasWeakFDerivOn` (line 164), is `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn`, stated on Tau Ceti's own `TauCeti.IsACLpOn`.

Tau Ceti also has the definitions. `LinearMap.minimalStretch` and `TauCeti.IsQuasiregularOn` have the same bodies as this file's `minimalStretch` and `IsQuasiregularOn`. `TauCeti.formalDeriv`, `TauCeti.IsACLOn` and `TauCeti.IsACLpOn` state the same notions as this file's versions.

Only §5.3's `isQuasiregularOn_iff_isACLpOn` (line 195) has no counterpart at the pin. A separate pull request could drop the four restatements and state `isQuasiregularOn_iff_isACLpOn` on Tau Ceti's carriers. The module docstring would then say that the others are proved in Tau Ceti.

## C03 — Untouched text: README items realised by the pinned Tau Ceti do not name their declarations

A reader of the record cannot see which items are done. Tau Ceti at the pin has declarations realising the following items:

| README item | Tau Ceti declarations |
|---|---|
| §1.1 | `LinearMap.minimalStretch` and its API (`minimalStretch_eq_norm_iff`, `minimalStretch_pos_iff`, `minimalStretch_mul_le_minimalStretch_comp`, `minimalStretch_pow_le_normDet`) |
| §1.2–§1.3 | `Orientation.outerDistortion`, `Orientation.innerDistortion`, `Orientation.outerDistortion_comp_le`, `Orientation.ofReal_innerDistortion_le_outerDistortion_pow`, `Orientation.outerDistortion_le_ofReal_innerDistortion_pow` |
| §1.5 | `Orientation.orientedJacobian_wirtingerPartsCLM` |
| §2.9 | `TauCeti.IsQuasiregularOn` and its API |
| §3.2, Euclidean form | the two theorems listed in C02 |
| §5.1–§5.2 | `TauCeti.IsACLOn`, `TauCeti.IsACLpOn`, `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn` |

The README carries no `*In Tau Ceti:*` line anywhere. Each item would keep its statement and gain such a line naming its declarations, in a separate pull request.

## Verified sound

The previous report had no finding and no small correction, so there was nothing to re-check.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.1 definition, *Needs* now SobolevMaps §4.2, §4.3, §5.1, §6.1–§6.3 | fold of ℝ²; identity `(ℝ², std) → (ℝ², −std)` | fold: `‖DF‖ = 1`, `J = sign x₁`; identity: `J = −1` (§6.1 sign law); neither quasiregular, as the Checks say | Pass | None |
| §2.1 bullet: "almost every" does not depend on the metric | ℝ with `dx²` and `e^{2x}dx²` | volumes `dx` and `eˣdx` have the same null sets (supplier §3.1 Check); §3.1 not on the *Needs* line | Pass; pointer missing | C01 |
| §2.2 `K_O` as an essential supremum for Riemannian volume | `z ↦ z²`; a constant map | `q_O = 4|z|²/4|z|² = 1` off `0`, `0` at `0`, so `K_O = 1`; constant: `max(1, 0) = 1` | Pass | C01 |
| §2.3 attainment | identity; fold; `M = ∅` | `[1, ∞)`; empty set with `K_O = ∞`; essential supremum `0`, `K_O = 1`, set `[1, ∞)` | Pass | C01 |
| §2.4 (sample) with SobolevMaps §6.2–§6.3 | radial stretch `a = 1/2`, `n = 3` | `J = ½|x|^{−3/2}`; `∫_{|x|<1} |x|^{−3/2} = 4π·2/3 = 8π/3 < ∞`, matching §6.3's `L¹_loc` for `p = n` | Pass | None |
| §2.5 (sample) with SobolevMaps §4.5 | shear `(x, y + x³/3)` at `x = 1` | `‖Df‖ = (1+√5)/2`, `‖Df‖² = (3+√5)/2 ≈ 2.618`, `J = 1`: bounded on strips, unbounded on ℝ² | Pass | None |
| §2.6 (sample) with SobolevMaps §4.2–§4.3 | `max(0, t)` on ℝ; two disjoint balls | `Df = 1` on `t > 0`, `0` on `t < 0`, so `J > 0` on a set of positive measure; balls: `Df = 0`, not constant | Pass | None |
| §2.9 (sample), *Needs* now §6.2, §7.1 | identity of ℝ²: `o` on both sides vs `o` on `Ω`, `−o` on `E` | `J = det Du = 1` vs `J = −det Du = −1`; the iff needs one orientation on both sides, as stated and as §7.1 assumes | Pass | None |
| §1.2 with SobolevMaps §6.1 | `−id`, `n = 2, 3` | `J = (−1)ⁿ`: `n = 3` gives `q_O = ∞`; `n = 2` gives `‖·‖² = 1 = J`, `q_O = 1` | Pass | None |
| §1.5 with §6.1 (`J = det` for `V = W`) | `A z = z + z̄/2` | `det = 1 − 1/4 = 3/4`, `‖A‖ = 3/2`, `q_O = (9/4)/(3/4) = 3 = (3/2)/(1/2)` | Pass | None |
| §4.1 with SobolevMaps §5.3, §6.2 | `g'_N = 9 g_N`, `n = 2` | `‖A‖' = 3‖A‖`, `ρ_N = 9`, `J' = 9J`, so `q'_O = q_O`; factor `(bβ/aα)ⁿ = 1` | Pass | None |
| §4.3 with SobolevMaps §3.3, §4.6(a), §6.1 | `θ = R` a reflection, `f = id` | `J = J(id)·J(R) = −1`: not quasiregular, so orientation preservation is used | Pass | None |
| Contract "chain rules": §4.6(a) for submersions, used for local diffeomorphisms | covering `t ↦ e^{2πit}` | `dθ` invertible, so a submersion; preimage of a point is `ℤ`, null (supplier §3.3 Check) | Pass | None |
| Contract "norm": §5.3 bounded factors | `id`, source `(ℝ, 4dx²)` vs `dx²` | `‖Df‖ = 1`, `‖Df‖' = 1/2 ∈ [1/(ab), ab]` with `a = 2`, `b = 1` | Pass | None |
| Contract "Euclidean": §7.1 | fold in ℝ², one orientation | `Du = diag(sign x₁, 1)`, `‖Du‖ = 1`, `J_f = det Du = sign x₁` a.e. | Pass | None |
| Headline §3.2 (Euclidean, `Suggested.lean`) | radial stretch `a = 1/2` in ℝ³; `diag(3, 2, 1)` | `K_O = 2`, `K_I = 4 = K_O²`; `q_I = 6 < (9/2)² = 81/4`, `q_O = 9/2 < 36` | Pass | C02 |
| Headline §5.2 | `|x|^{1/2}` on `(−1, 1)` | derivative `½|x|^{−1/2} ∈ Lᵖ` iff `p < 2`; `ACL^p` iff `W^{1,p}_loc` iff `p < 2` | Pass | C02 |
| Headline §5.3 | identity of ℝⁿ | `ACLⁿ`, `f′ = id`, `‖id‖ⁿ = 1 ≤ K·1` on both sides for `K ≥ 1` | Pass | None |
| Headline §6.4 | identity simplicial map of a triangulated flat torus | simplexwise `q_O = 1`, so `K_O = max(1, 1) = 1` | Pass | None |
| Headline §7.2–§7.3 | `g' = 4g` on a closed `N`; both orientations reversed | `‖Df‖' = 2‖Df‖`, `J' = 2ⁿJ`, quotient unchanged; `J` unchanged | Pass | None |
| Headline §7.6–§7.7 | `ℝ²/ℤ²` | `π`: `‖dπ‖ = 1`, `J = 1`, `K_O = 1`, non-constant: `1`-quasiregularly elliptic | Pass | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `J(A)`, sign law, `J > 0` iff invertible and orientation preserving |
| §1.3 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `|J(A)| = normDet(A)` |
| §1.5 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `J(A) = det A` for `V = W` with one orientation |
| §2.1 | SobolevMapsBetweenManifolds §4.2 | yes | yes | the continuous class; constant maps via §4.4 |
| §2.1 | SobolevMapsBetweenManifolds §4.3 | yes | yes | `Df`, unique almost everywhere |
| §2.1 | SobolevMapsBetweenManifolds §5.1 | yes | yes | stated for compatible norms; Riemannian metrics are the specialisation it proves |
| §2.1 | SobolevMapsBetweenManifolds §6.1–§6.3 | yes | yes | `J_f` and `J_f ≤ ‖Df‖ⁿ` |
| §2.2 | SobolevMapsBetweenManifolds §4.2, §4.3, §5.1, §6.2 | yes | yes | measurability of `q_O(Df)`; §3.1 unlisted (C01) |
| §2.3 | SobolevMapsBetweenManifolds §4.3, §6.2 | yes | yes | §3.1 unlisted (C01) |
| §2.4 | SobolevMapsBetweenManifolds §6.2–§6.3 | yes | yes | `J_f ∈ L¹_loc` for `p = n`; `normDet` through §6.1 via §2.1 |
| §2.5 | SobolevMapsBetweenManifolds §4.5 | yes | yes | restriction with restricted `Df`; locality for open covers |
| §2.6 | SobolevMapsBetweenManifolds §4.2–§4.3 | yes | yes | chart formula of `Df` |
| §2.7 | SobolevMapsBetweenManifolds §4.4, §5.1, §6.2 | yes | yes | `mfderiv f` is a weak differential |
| §2.8 | SobolevMapsBetweenManifolds §1.2, §4.2, §4.3 | yes | yes | chart definition of the class and `MemW1pLoc` |
| §2.9 | SobolevMapsBetweenManifolds §6.2 | yes | yes | definition of `J_f` |
| §2.9 | SobolevMapsBetweenManifolds §7.1 | yes | yes | iff, `Df = Du`, `J_f = det Du`, one orientation on both sides |
| §4.1 | SobolevMapsBetweenManifolds §4.5, §5.3, §6.2 | yes | yes | metric copies; norm factors; `J' = (ρ_N/ρ_M) J`; uniform comparison on compact sets |
| §4.2 | SobolevMapsBetweenManifolds §6.2 | yes | yes | reversing one orientation negates `J_f` |
| §4.3 | SobolevMapsBetweenManifolds §3.3, §4.6(a), §6.1 | yes | yes | §4.6(a) is for submersions and says to derive local diffeomorphisms; null preimages |
| §4.4 | SobolevMapsBetweenManifolds §4.6(b), §6.1 | yes | yes | no bound on `dg` assumed |
| Supplier contracts, six paragraphs | SobolevMapsBetweenManifolds §3.1, §3.3, §4.2–§4.6, §5.1–§5.3, §6.1–§6.3, §7.1 | yes | yes | each clause read against its section; the 15 Lean names cited are declared in its `Suggested.lean` |

- Source locators checked against the text, all supporting the statements:
  - MartioRickmanVaisala1969: Definition 2.20 and (2.21)–(2.22), printed p. 14 (lines 409–419).
  - Prywes2019: §1, p. 1, with `J_f = det Df` (lines 22–26).
  - HeikkilaPankka2025: §1, p. 1, (1.1) (lines 20–27). This source states the definition for `n ≥ 2`; the README's convention extends it to `n ≥ 1`.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, Mathlib `9a422c5`):
  - Tau Ceti, `TauCeti/Analysis/InnerProductSpace/OrientedJacobian.lean`: `Orientation.orientedJacobian` (line 131) and `orientedJacobian_comp` (line 399), which confirms the description's library claim.
  - Tau Ceti, `TauCeti/Analysis/Quasiregular/`: `TauCeti.IsQuasiregularOn` (`Euclidean.lean`:81); `InnerOuter.lean` lines 140 and 151.
  - Tau Ceti, `TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.lean`: lines 561 and 587.
  - Tau Ceti: `LinearMap.minimalStretch` (`SingularValues/Least.lean`:86); `TauCeti.IsNullSet.chartwise`, `.iUnion`, `.interior_eq_empty` (`Geometry/Manifold/Measure.lean`:70, 108, 155); `LocallyLipschitzOn.hasWeakFDerivOn_fderiv` (`Sobolev/WeakDeriv/Lipschitz.lean`:139); `LocallyLipschitzOn.ae_differentiableAt_of_mem` (`Calculus/Rademacher.lean`:74); `TauCeti.W1p.exists_value_ae_eq_const_of_gradient_eq_zero` (`Sobolev/Poincare/Wirtinger/W1p.lean`:612).
  - Mathlib `Orientation.volumeForm_robust`, `volumeForm_neg_orientation`, `volumeForm_map` (`Analysis/InnerProductSpace/Orientation.lean`:200, 225, 292); `LinearMap.normDet_eq_prod_singularValues` (`NormDet.lean`:375).
- Cross-roadmap citations resolved: SobolevMapsBetweenManifolds is the same on `main` (`8d192db`), the merge base and the head (README identical). All 15 Lean names the contract paragraphs attribute to it are declared in its `Suggested.lean`.
- Automatic checks: every check passed. Dependency check output: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. The merge order lists SobolevMapsBetweenManifolds (line 442) directly before QuasiregularMaps (line 443).
- Elaboration: `lake env lean` on `TauCetiRoadmap/QuasiregularMaps/Suggested.lean` gives five `declaration uses sorry` warnings (lines 94, 110, 164, 181, 195) and nothing else. The file is unchanged since `d0f41ab`, and its elaborated signatures show no dropped binder.
- One-tactic probe on a scratch copy: lines 94, 110 and 181 close with one `exact` of a Tau Ceti theorem; lines 164 and 195 remain open (C02).
- Record: no layer, heading or item is removed, retitled or renumbered against `d0f41ab`; no Lean declaration changes; no `gap:` token or "must provide" contract remains. Outside the three folders the brief names, nothing changes.
- Pull request text against the head: title and description checked, including the 6 gap declarations closed here, the list of cited sections, "README files only (3)" and the `Orientation.orientedJacobian` note. The head contradicts none of it.

Downstream use: `K`-quasiregular map between oriented Riemannian `n`-manifolds (§2.1, from the README overview and HeikkilaPankka2025 (1.1)), 6 clauses:
- continuity → §2.1 itself;
- `f ∈ W^{1,n}_loc(M, N)` → SobolevMapsBetweenManifolds §4.2;
- `Df` → its §4.3;
- `‖Df‖` → its §5.1;
- `J_f` → its §6.2 (with §6.1);
- "almost every `x`" for `TauCeti.riemannianVolume` → its §3.1 (Conventions and Layer 2 Dependencies; not on the §2.1 *Needs* line, C01).

Overlap check: I read SobolevMapsBetweenManifolds, TeichmullerGeometry and GeometricMeasureTheory on `main`, which make up the three closest-roadmap lists; the open SobolevMapsBetweenManifolds revisions were not read in full, and none of them drops a cited id.
- The Sobolev class, weak differential, norm and oriented Jacobian are owned by SobolevMapsBetweenManifolds and cited here. The linear oriented Jacobian is now also in Tau Ceti.
- Planar quasiconformal maps are owned by TeichmullerGeometry §7.4 and cited here.
- GeometricMeasureTheory shares nothing: its Jacobians are `normDet`s of rectangular maps.
- The change adds no object.
- Ownership against the open pull requests listed with files: none is in this area.

Source independence: changed passages only. I compared 7 passages (the six rewritten contract paragraphs and the §2.9 *Needs* line); they cite and paraphrase no source, and none shares wording with one. The largest share is MartioRickmanVaisala1969, with 26 of 86 mentions of the README's twelve sources. Contents were not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition, Heikkilä–Pankka (2025) (1.1) and Prywes (2019) §1, under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the de Rham cohomology of closed quasiregularly elliptic manifolds, answering Gromov's 1981 question; §7.6–§7.7 are their torus examples. This rests on the README and on HeikkilaPankka2025 §1 and Prywes2019 §1, both read.

## Not verifiable

- Rickman1993, Ch. I (the locators of §2.4, §2.5 and §2.6 in the sample) is settled as uncertified and cited by locator only; the change touches none of these locators.
- The sampled targets 1.1, 3.2, 6.1–6.4, 7.1, 7.3, 7.4, 7.6 and 7.7 lie in text that the change neither touches nor affects, so their locators were not re-read in this review.

Automatic checks set aside as false positives: none of the automatic checks failed on this head (the text scanners, the dependency check and the targeted build of `Suggested.lean` all passed). The search for cross-roadmap citations and Lean names that are found nowhere gave four leads, and all four are false:
- it read a source key followed by a section sign (Heikkilä–Pankka 2025, §1) as a roadmap name;
- it reported as found nowhere three names, the two precomposition-by-submersion lemmas and the integrability of the oriented Jacobian, that SobolevMapsBetweenManifolds declares in its `Suggested.lean` (lines 229, 241, 406). The resolver does not search roadmap Lean files.

## Source issues

- none

## For the human reviewers

- none
