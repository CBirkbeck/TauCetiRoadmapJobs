# Review of QuasiregularMaps (pull request #5316 at 9824995)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 74 changed lines since `d0f41ab`. I read each SobolevMapsBetweenManifolds citation of the 16 changed *Needs* lines and each clause of the six rewritten contract paragraphs against that roadmap on `main`: every cited section exists and states what is used, with hypotheses that cover the use, so there is no finding. There are three small corrections and no format notes, none blocking: one in the changed text (five *Needs* lines no longer point to the supplier's §3.1 for null sets) and two about untouched text (`Suggested.lean` restates four theorems the pinned Tau Ceti proves; the README names none of the Tau Ceti declarations that realise its items). Nothing is left for a human to decide.

## C01 — Five changed *Needs* lines no longer cite SobolevMapsBetweenManifolds §3.1, though their statements compare null sets

The gap token for the weak differential, removed by this change, carried the clause "chartwise null sets are the null sets of `TauCeti.riemannianVolume`". The contract paragraph now assigns that clause to the supplier's §3.1, but the *Needs* lines of §2.1, §2.2, §2.3, §2.6 and §2.8 (README lines 375, 402, 425, 499, 559) cite only §4.2–§4.3 and the sections listed with them. An implementer who reads a target's *Needs* line alone does not learn where the comparison comes from.

These sections use it: the §2.1 bullet that "almost every" does not depend on the metric; the essential supremum for `TauCeti.riemannianVolume` of a weak differential that the supplier's §4.3 fixes only off a chartwise null set (§2.2, §2.3); chart-level null sets read as Riemannian null sets (§2.6, §2.8). The provider is not missing: the Conventions (line 111) and the Layer 2 Dependencies (line 660) cite §3.1. Adding "§3.1" to the SobolevMapsBetweenManifolds citations of these five lines restores the pointer, as the change did for §2.9 by adding §6.2.

## C02 — Untouched text: `Suggested.lean` restates with `sorry` four theorems that the pinned Tau Ceti proves

As acceptance tests these four ask an implementer for nothing new. On a copy of the file that also imports `TauCeti.Analysis.Quasiregular.InnerOuter` and `TauCeti.Analysis.Calculus.ACL.OfWeakDeriv`:

| `Suggested.lean` theorem | line | Tau Ceti theorem | what the copy showed |
|---|---|---|---|
| `ae_hasLineDerivAt_of_hasWeakFDerivOn` | 181 | `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt` | closes with one `exact … hDu hu` |
| `IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow` | 94 | `TauCeti.IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow` | closes in four lines: `TauCeti.isQuasiregularOn_iff` carries this file's `IsQuasiregularOn` to Tau Ceti's, then `simpa` with `LinearMap.minimalStretch_def` |
| `IsQuasiregularOn.of_det_le_mul_minimalStretch_pow` | 110 | `TauCeti.IsQuasiregularOn.of_det_le_mul_minimalStretch_pow` | same statement; a bare `exact` fails only because this file's `IsQuasiregularOn` is a second definition with the same body, and Tau Ceti's body is not exposed |
| `isACLpOn_iff_exists_hasWeakFDerivOn` | 164 | `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn` | same statement on Tau Ceti's own `TauCeti.IsACLpOn` (a structure, arguments in another order) |

Tau Ceti's `LinearMap.minimalStretch` and `TauCeti.IsQuasiregularOn` have the bodies of this file's `minimalStretch` and `IsQuasiregularOn`; `TauCeti.formalDeriv`, `TauCeti.IsACLOn` and `TauCeti.IsACLpOn` are the same notions. Only §5.3's `isQuasiregularOn_iff_isACLpOn` (line 195) has no counterpart at the pin. A separate pull request could drop the four restatements and the duplicated definitions, state `isQuasiregularOn_iff_isACLpOn` on Tau Ceti's carriers, and say in the module docstring that the others are proved in Tau Ceti.

## C03 — Untouched text: README items that the pinned Tau Ceti realises do not name their declarations

The README has no `*In Tau Ceti:*` line, so a reader of the record cannot see which items the library has. At the pin: §1.1 is `LinearMap.minimalStretch`; §1.2–§1.3 are `Orientation.outerDistortion` and `Orientation.innerDistortion` (with `Orientation.orientedJacobian` for `J(A)`); §1.5 is `Orientation.orientedJacobian_wirtingerPartsCLM`; §2.9 is `TauCeti.IsQuasiregularOn` and its API; the Euclidean form of §3.2 is the two theorems of C02; §5.1–§5.2 are `TauCeti.IsACLOn`, `TauCeti.IsACLpOn`, `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn` and `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt`. Each item would keep its statement and gain such a line, in a separate pull request.

## Verified sound

The previous review of this head had no finding; its three small corrections concern text this head still has, and are restated above (C02 with the result of my own elaboration, which differs from the earlier report for lines 94 and 110).

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.2 with supplier §6.1 | `−id`, `n = 2, 3`; `diag(−1, 1)` | `J = (−1)ⁿ`: `q_O = 1` for `n = 2`, `∞` for `n = 3`; reflection `J = −1`, `q_O = ∞` | Pass | None |
| §1.3 with supplier §6.1 (`|J| = normDet`) | `diag(3, 2, 1)`; `K = −1`, `R` | `q_O = 27/6 = 9/2`, `q_I = 6 < 81/4`; `1 ≤ (−1)(−1)` while `q_O(R) = ∞` | Pass | None |
| §1.5 (sample) with §6.1 (`J = det` for `V = W`) | `z + z̄/2`; `z + z̄/3` | `det = 3/4`, `‖A‖ = 3/2`, `q_O = 3`; `(4/3)/(2/3) = 2` | Pass | None |
| §2.1 definition, *Needs* §4.2, §4.3, §5.1, §6.1–§6.3 | fold; identity to `(M, −o)`; `K = 1/2` | `‖DF‖ = 1`, `J = sign x₁`; `J = −1`; `‖Df‖ⁿ ≤ ½J ≤ ½‖Df‖ⁿ` forces `Df = 0` (§6.3) | Pass | None |
| §2.1 bullet on "almost every" | `ℝ` with `dx²`, `e^{2x}dx²` | volumes `dx`, `eˣdx`: same null sets (supplier §3.1); §3.1 absent from the *Needs* line | Pass; pointer missing | C01 |
| §2.2 | `z ↦ z²`; constant | `q_O = 4|z|²/4|z|² = 1` off `0`, `0` at `0`; essential sup `0`, `max(1, 0) = 1` | Pass | C01 |
| §2.3 (sample) | identity; fold; `M = ∅` | `[1, ∞)` both sides; `∅` both sides (`K_O = ∞`); `[1, ∞)` (`K_O = 1`) | Pass | C01 |
| §2.4 with supplier §6.2–§6.3 | radial stretch `a = 1/2`, `n = 3` | `J = ½|x|^{−3/2}`; `∫_{|x|<1} = ½·4π·(2/3) = 4π/3 < ∞`, as `L¹_loc` for `p = n` | Pass | None |
| §2.5 (sample) with supplier §4.5 | shear at `x = 1` | `‖Df‖ = (1 + √5)/2`, `‖Df‖² ≈ 2.618`, `J = 1`; bounded on strips, unbounded on `ℝ²` | Pass | None |
| §2.6 (sample) with supplier §4.2–§4.3 | `max(0, t)`; two balls to two points | `J = 1` on `(0, ∞)`, `0` on `(−∞, 0)`; `Df = 0`, not constant, `M` disconnected | Pass | C01 |
| §2.7 with supplier §4.4, §5.1, §6.2 | `(x³, y)` at `x = 1/2` | `‖df‖ = 1`, `J = 3/4`, `q_O = 4/3 = max(3x², 1)²/(3x²)`; `→ ∞` as `x → 0` | Pass | None |
| §2.8 with supplier §1.2, §4.2, §4.3 | winding map; `|x|^{1/2}` | singular values `2, 1, 1`: `K_O = 8/2 = 4`, `K_I = 2/1 = 2`; `½|x|^{−1/2} ∈ Lᵖ_loc` iff `p < 2` | Pass | C01 |
| §2.9 (sample), *Needs* now §6.2, §7.1 | identity, `o`/`o` vs `o`/`−o`; `a = 2`, `n = 3` | `J = 1` vs `−1`, as supplier §7.1 Check; `K_O = 8/2 = 4 = a^{n−1}`, `K_I = 2/1 = a` | Pass | None |
| §4.1 with supplier §4.5, §5.3, §6.2 | `g' = dx² + 4dy²` on `T²` | `‖dπ‖' = 2`, `ρ_N = 2`, `J' = 2`, `q'_O = 2 ≤ (2/1)² = 4` | Pass | None |
| §4.2 with supplier §6.2 (sign law) | reflection to `(ℝⁿ, −std)` | `J = −det R = 1`, `‖R‖ = 1`: `1`-quasiregular | Pass | None |
| §4.3 (sample) with supplier §3.3, §4.6(a), §6.1 | `θ = R`, `f = id`; `θ` = shear | `J = J(id)J(R) = −1`; `K_θ = ∞` and `id ∘ θ` not quasiregular | Pass | None |
| §4.4 with supplier §4.6(b), §6.1 | stretches `a = 2` after `a = 1/2`, `ℝ³` | `K_O = 4` and `2`; composite identity, `1 ≤ 8` | Pass | None |
| Contract "Jacobian": `J_f ∈ L¹_loc` for `p ≥ n` | supplier §6.3 Check, `n = 2`, `p = 3` | `J_f ∈ L^{3/2}_loc ⊆ L¹_loc`; `|x|^{−1}/2` integrable in the plane | Pass | None |
| Contract "chain rules": submersions used for local diffeomorphisms | `t ↦ e^{2πit}` | `dθ` invertible, so a submersion; preimage of a point `ℤ`, null | Pass | None |
| Contract "norm" §5.3 | `id`, `(ℝ, 4dx²) → (ℝ, dx²)` | `‖Df‖' = 1/2 ∈ [1/(ab), ab] = [1/2, 2]` | Pass | None |
| Contract "Euclidean" §7.1 | fold in `ℝ²` | `Du = diag(sign x₁, 1)`, `‖Du‖ = 1`, `J_f = det Du = sign x₁` | Pass | None |
| Headline §3.2 (Euclidean, `Suggested.lean`) | `diag(3, 2, 1)` | `det = 6 ≤ (9/2)²·1³ = 81/4`; `27 ≤ 6²·6 = 216` | Pass | C02 |
| Headline §5.2 | `|x|^{1/2}` on `(−1, 1)` | `ACL^p` iff weak derivative in `Lᵖ_loc` iff `p < 2` | Pass | C02 |
| Headline §5.3 | identity of `ℝⁿ` | both sides hold for `K ≥ 1`: `‖id‖ⁿ = 1 ≤ K·1` | Pass | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.2 | SobolevMapsBetweenManifolds §6.1 | yes | yes | definition of `J(A)`, sign law, positivity criterion |
| §1.3 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `|J(A)| = normDet A` |
| §1.5 | SobolevMapsBetweenManifolds §6.1 | yes | yes | `J(A) = det A` for `V = W`, one orientation |
| §2.1 | SobolevMapsBetweenManifolds §4.2, §4.3, §5.1, §6.1–§6.3 | yes | yes | class, `Df`, `‖Df‖` (compatible norms cover Riemannian metrics), `J_f`, Hadamard; §3.1 unlisted (C01) |
| §2.2 | SobolevMapsBetweenManifolds §4.2, §4.3, §5.1, §6.2 | yes | yes | chart-measurability of `‖Df‖`, `J_f`; §3.1 unlisted (C01) |
| §2.3 | SobolevMapsBetweenManifolds §4.3, §6.2 | yes | yes | §3.1 unlisted (C01) |
| §2.4 | SobolevMapsBetweenManifolds §6.2–§6.3 | yes | yes | `|J_f| ≤ ‖Df‖ⁿ`, `J_f ∈ L¹_loc` for `p = n` |
| §2.5 | SobolevMapsBetweenManifolds §4.5 | yes | yes | restriction with restricted `Df`; locality for open covers |
| §2.6 | SobolevMapsBetweenManifolds §4.2–§4.3 | yes | yes | chart expression of `Df` is the weak derivative; §3.1 unlisted (C01) |
| §2.7 | SobolevMapsBetweenManifolds §4.4, §5.1, §6.2 | yes | yes | `mfderiv f` a weak differential; `‖Df‖` continuous for `C¹`; `J_f = J(mfderiv f)` |
| §2.8 | SobolevMapsBetweenManifolds §1.2, §4.2, §4.3 | yes | yes | `MemW1pLoc` and the chart definition; §3.1 unlisted (C01) |
| §2.9 | SobolevMapsBetweenManifolds §6.2, §7.1 | yes | yes | iff, `Df = Du`, `J_f = det Du` with one orientation on both sides |
| §4.1 | SobolevMapsBetweenManifolds §4.5, §5.3, §6.2 | yes | yes | metric copies; norm factors and compact comparison; `J' = (ρ_N/ρ_M) J` |
| §4.2 | SobolevMapsBetweenManifolds §6.2 | yes | yes | reversing one orientation negates `J_f` |
| §4.3 | SobolevMapsBetweenManifolds §3.3, §4.6(a), §6.1 | yes | yes | §4.6(a) is for submersions and says to derive local diffeomorphisms; null preimages; `J` multiplicative |
| §4.4 | SobolevMapsBetweenManifolds §4.6(b), §6.1 | yes | yes | no bound on `dg` assumed there |
| Supplier contracts, six paragraphs | SobolevMapsBetweenManifolds §1.2, §3.1, §3.3, §4.2–§4.6, §5.1–§5.3, §6.1–§6.3, §7.1 | yes | yes | each clause read against its section; standing hypotheses (`1 ≤ p ≤ ∞`, Hausdorff, second countable, boundaryless sources) are the supplier's Conventions |

- Source locators checked against the text (3 sources, all supporting): MartioRickmanVaisala1969 2.20 with (2.21)–(2.22), printed p. 14 (lines 409–419), and (2.25) (line 438); Prywes2019 §1, p. 1 (lines 22–26); HeikkilaPankka2025 §1, (1.1) (lines 22–27; it assumes `n ≥ 2`, the README's convention extends to `n ≥ 1`).
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): `Orientation.orientedJacobian`, `Orientation.orientedJacobian_comp` (`TauCeti/Analysis/InnerProductSpace/OrientedJacobian.lean`), `Orientation.outerDistortion`, `Orientation.innerDistortion` (`…/InnerProductSpace/LinearDistortion.lean`), `LinearMap.minimalStretch`, `LinearMap.minimalStretch_def` (`…/SingularValues/Least.lean`), `TauCeti.IsQuasiregularOn`, `TauCeti.isQuasiregularOn_iff` (`TauCeti/Analysis/Quasiregular/Euclidean.lean`), the two theorems of `…/Quasiregular/InnerOuter.lean`, `TauCeti.IsACLOn`, `TauCeti.IsACLpOn`, `TauCeti.formalDeriv` (`TauCeti/Analysis/Calculus/ACL/Basic.lean`), the two theorems of `…/ACL/OfWeakDeriv.lean`, `Orientation.orientedJacobian_wirtingerPartsCLM` (`TauCeti/Analysis/Complex/Wirtinger/LinearDistortion.lean`).
- Cross-roadmap citations resolved: 30 citations of SobolevMapsBetweenManifolds sections in the README; its README is identical on `main` and at this head; all 18 Lean names the contract paragraphs attribute to it are declared in its `Suggested.lean`.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line; the merge order lists SobolevMapsBetweenManifolds directly before QuasiregularMaps.
- Elaboration of `TauCetiRoadmap/QuasiregularMaps/Suggested.lean`: five `declaration uses sorry` warnings (lines 94, 110, 164, 181, 195), nothing else. The file is unchanged since `d0f41ab`; the elaborated signatures show no dropped binder.
- Probe on a copy: line 181 closes with one `exact`; line 94 in four lines through Tau Ceti's theorem; lines 110 and 164 match Tau Ceti theorems up to the duplicated definitions; line 195 stays open (C02).
- Record: no layer, heading or item removed, retitled or renumbered against `d0f41ab`; no Lean declaration changed; no `gap:` token or "must provide" contract remains in the README. Outside the three roadmap folders of this pull request nothing changes.
- Pull request text against the head: the title, "6 of sections that `main` already had", the list of cited sections, "README files only (3)" and the note on `Orientation.orientedJacobian` agree with the head (the list of sections omits §1.2, which §2.8 cites; no contract clause rests on it alone).

Downstream use: `K`-quasiregular map between oriented Riemannian `n`-manifolds (§2.1; from the README overview and HeikkilaPankka2025 (1.1)), 6 clauses: continuity → §2.1; `f ∈ W^{1,n}_loc(M, N)` → SobolevMapsBetweenManifolds §4.2; `Df` → its §4.3; `‖Df‖` → its §5.1; `J_f` → its §6.2 with §6.1; "almost every `x`" for `TauCeti.riemannianVolume` → its §3.1 (Conventions and Layer 2 Dependencies; not on the §2.1 *Needs* line, C01).

Overlap check: read SobolevMapsBetweenManifolds (on `main`; its five open revisions drop no cited id), TeichmullerGeometry and GeometricMeasureTheory; the Sobolev class, weak differential, norm and oriented Jacobian are owned by SobolevMapsBetweenManifolds and cited here; planar quasiconformal maps by TeichmullerGeometry, cited here; nothing shared with GeometricMeasureTheory. The change adds no object. No other open pull request changes this folder.

Source independence: changed passages only; 7 passages (the six rewritten contract paragraphs and the §2.9 *Needs* line) compared with 3 sources, none shared (they paraphrase the supplier's sections, not a source); largest share MartioRickmanVaisala1969, 26 of 86 source mentions; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition (Heikkilä–Pankka 2025, (1.1); Prywes 2019, §1) under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the de Rham cohomology of closed quasiregularly elliptic manifolds, after Gromov's 1981 question; rests on the README and on Prywes2019 §1 and HeikkilaPankka2025 §1, both read.

## Not verifiable

- Rickman1993, Ch. I (cited in the sampled §2.5, §2.6, §4.3) and Ahlfors2006, Ch. I (sampled §1.5): settled as uncertified, cited by locator only; the change touches none of these locators.
- The sampled targets 1.1, 2.10, 3.2, 6.1–6.3, 7.2, 7.5 and 7.7 lie in text the change neither touches nor affects; their locators were not re-read.

Automatic checks set aside as false positives: no automatic check failed. The search for citations and names found nowhere gave four leads, all false: it read a source key followed by a section sign (Heikkilä–Pankka 2025, §1) as a roadmap name, and it reported three names (the two precomposition-by-submersion lemmas and the integrability of the oriented Jacobian) that SobolevMapsBetweenManifolds declares in its `Suggested.lean`, which that search does not read.

## Source issues

- none

## For the human reviewers

- none
