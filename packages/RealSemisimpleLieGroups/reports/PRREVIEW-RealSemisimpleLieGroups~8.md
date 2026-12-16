# Review of RealSemisimpleLieGroups (pull request #6774 at 4c4ca03)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 54 changed lines since `8cfa2e6`. The only change is the supplier addition §5.8, quaternionic hyperbolic space. I recomputed its group, the ball-model action and stabiliser, the metric and its normalisation, the Killing constant, the curvature `−1 − 3|v*w|²` and the Ricci value, and all of them are correct. One finding (P2): §5.8 cites no source, and four group-theoretic inputs have neither a route nor a locator. These are the connectedness of `Sp(m, 1)`, which the cited LieGroups Layer 9 model needs as a hypothesis, the centre, the simplicity of `𝔰𝔭(m, 1)` and the Killing form. There are also three small corrections and two format notes, none blocking. The one thing left for a human is that the README's most-cited source has not been tested.

## R01 (P2) — §5.8 cites no source, and four of its claims follow from no section it cites: `Sp(m, 1)` is connected with centre `{±1}`, and `𝔰𝔭(m, 1)` is simple with Killing form `4(m + 2) Re tr(XY)`

These four claims carry the rest of the section, and an implementer is given no way to prove them. §5.8 takes `K̃ × 𝔭 ≅ Sp(m, 1)` and the maximality of `K̃` from "LieGroups Layer 9's matrix model". That model (RepresentationTheory/LieGroups §9.1) applies only to a closed transpose-stable subgroup of `GL_N(ℝ)` with finitely many components. The pinned Tau Ceti versions have the same hypothesis: `Subgroup.existsUnique_unitary_mul_exp_of_isClosed` and `Subgroup.connectedSpace_iff_connectedSpace_unitaryPart` in `TauCeti/Analysis/Matrix/Cartan/Closed/Basic.lean` each take `Finite (ConnectedComponents H)`. So connectedness must be proved before that citation can be used, and the polar decomposition cannot be used to prove it. Two more claims depend on these inputs. The sentence "By §5.3 every `Sp(m, 1)`-invariant Riemannian metric … is a constant multiple of `g_ℍ𝔹`" uses §5.3's hypothesis that `𝔤₀` is simple. The constant `8(m + 2)`, which HyperkahlerAndQuaternionKahlerGeometryDictionary §6.2 imports, rests on the Killing form. §0.4 lists `𝔰𝔭(p, q)` but records no Killing form for it, and §5.8 gives no locator and no derivation for any of the four claims.

All four claims are true. Under `ℍ ⊂ M₂(ℂ)` the complex trace of a quaternionic matrix is twice the real part of its quaternionic trace (`Quaternion.trace_toComplexMatrix`). With `𝔰𝔭(m, 1) ⊗ ℂ ≅ 𝔰𝔭_{2m+2}(ℂ)` and its Killing form `(2m + 4) tr`, this gives `4(m + 2) Re tr`. An element commuting with `K̃` is `diag(r, s·1)` with `r, s` real, and commuting with `lieExp 𝔭` forces `r = s = ±1`. The smallest repair is one sentence of route in §5.8, for example:

- `𝔰𝔭(m, 1) ⊗_ℝ ℂ ≅ 𝔰𝔭_{2m+2}(ℂ)` is simple, with Killing form `(2m + 4) tr`, and the complex trace of a quaternionic matrix is twice the real part of its quaternionic trace;
- `Sp(m, 1)` is connected because it acts transitively on the connected ball with stabiliser `Sp(1) × Sp(m)`, and `Sp(m)` is connected because it acts transitively on the unit sphere of `ℍ^m` with stabiliser `Sp(m − 1)`;
- the centre follows from commuting with `K̃` and with `lieExp 𝔭`.

A verified locator in a source that one of the two READMEs already cites would do instead.

## C01 — The third Check of §5.8 gives a reason that rules out only `g_ℍ𝔹` itself, not its other multiples

The Check says the conformally flat metric "has no plane of curvature `−1`, so it is no multiple of `g_ℍ𝔹`". But `c·g_ℍ𝔹` has curvatures from `−4/c` to `−1/c`, so for `c ≠ 1` it has no plane of curvature `−1` either. The conclusion is still true. The conformally flat metric has constant curvature, while for `m ≥ 2` every positive multiple of `g_ℍ𝔹` has curvatures in a ratio of 4. Alternatively, both metrics equal `|dx|²` at `0`, so `c = 1` is the only candidate. Either sentence would replace the reason.

## C02 — Downstream consumers does not name the roadmap that uses §5.8

HyperkahlerAndQuaternionKahlerGeometryDictionary §6.2 builds `ℍH^m` and its quotients on §5.6 and §5.8. The list under `## Downstream consumers` (line 1209) names only ShimuraData, NoncompactQuantumSymmetry and some topics. The rules for a supplier addition allow a sentence appended to that list, and one would tell a reader of this roadmap who consumes §5.8.

## C03 — Four old passages still end Layer 5 at §5.7

These are:

- the overview: "Layer 5 is the geometry of G/K, ending with complex hyperbolic space" (line 53);
- Layer 5's Examples: "worked through §§5.2–5.7" (line 1188);
- the Ordering paragraph, which has no clause for §5.8 (line 1205);
- the Layer 5 entry of Scope and ownership (lines 1249–1251), which lists complex but not quaternionic hyperbolic space among the objects this roadmap owns.

A supplier addition leaves old lines as they are, so the update belongs in a separate pull request. It would read: "ending with complex and quaternionic hyperbolic space", "§§5.2–5.8", "§5.8 needs §5.3 and §5.7", plus a clause for §5.8 in the scope list.

## N01 — In §5.8's Ricci sentence, "the orthonormal planes through a unit `v` being the three planes `span(v, vq)` and `4m − 4` planes `span(v, w)`" counts the planes spanned by `v` and the other vectors of an orthonormal basis `v, vi, vj, vk, w₁, …, w_{4m−4}`. Saying so would make the counts exact, since there are infinitely many planes `span(v, vq)`.

## N02 — §5.8 uses `⟨·,·⟩` for the indefinite form on `ℍ^{m+1}`, and also for the positive form `Σ x̄_l u_l` on `ℍ^m` in the metric and the third Check. A separate symbol for the second would avoid the clash.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.8 stabiliser of `o`, fixed group of `Θ` | `g = [[d, c], [0, A]]`; scalar `i·1` | `g*Jg = J` gives `\|d\| = 1`, `c = 0`, `A*A = 1`; `i·1 = diag(i, i·1) ∈ K̃` acts by `x ↦ ixi⁻¹` | holds | none |
| §5.8 kernel `{±1}`, centre `{±1}` | `−1`, `i·1`, `diag(r, s·1)` | `−1` fixes every `x`; `i·1` moves `x = j`; commuting with `lieExp 𝔭` forces `r = s`, `r² = 1` | holds; centre has no route | R01 |
| §5.8 `𝔭` and its `K̃`-action | dimension; `m = 1` | `dim 𝔭 = (m+1)(2m+3) − 3 − m(2m+1) = 4m`; `m = 1`: `10 − 6 = 4`; `kY_vk⁻¹ = Y_{Ava⁻¹}` | holds | none |
| §5.8 chart and action | `z = (1, x)`, `g = [[d, c], [b, A]]`, `zλ` | `gz = (d + cx, b + Ax)`, chart point `(Ax + b)(cx + d)⁻¹`; `zλ` gives the same point | holds | none |
| §5.8 Killing form `4(m + 2) Re tr(XY)` | complexification; `m = 1` | `(2m + 4)·tr_ℂ`, `tr_ℂ = 2 Re tr_ℍ`; `m = 1`: Killing curvature `−4/24 = −1/6`, §5.3's `SO₀(4, 1)` gives `−1/6` | holds; no route | R01 |
| §5.8 metric `g_ℍ𝔹`, normalisation | `x = 0`; `u = xλ`; `m = 1`; `ℂ^m` | `\|dx\|²` at `0`; `\|u\|²/(1 − \|x\|²)²`; `m = 1`: `\|dx\|²/(1 − \|x\|²)²`; on `ℂ^m`, `½g_𝔹` of §5.7 | holds | none |
| §5.8 Killing metric `8(m + 2)·g_ℍ𝔹` | `Y_v` at `o` | `B(Y_v, Y_v) = 4(m + 2)·2\|v\|² = 8(m + 2)\|v\|²`; `g_ℍ𝔹(v, v) = \|v\|²` | holds | none |
| §5.8 curvature `−1 − 3\|v*w\|²` | general; `m = 2`: `(e₁, e₂)`, `(e₁, e₁i)` | `Re tr([Y_v, Y_w]²) = −2 − 6\|α\|²`; scaled `−(1 + 3\|α\|²)/(8(m + 2))`; values `−1`, `−4` | holds | none |
| §5.8 Ricci `−4(m + 2)·g_ℍ𝔹` | `m = 1, 2`; general | `−(12 + 4m − 4)`: `−12`, `−16`; `−½·8(m + 2) = −4(m + 2)` | holds | N01 |
| §5.8 third Check | `m = 2`, `x = (½, 0)` | squared-length factors `16/9` on `xℍ`, `4/3` on its complement; flat-conformal metric constant `−4` vs `[−4, −1]` | conclusion holds, reason incomplete | C01 |
| §5.3 curvature formula, cited by §5.8 | `SL₂(ℝ)`; `SO₀(4, 1)` | `B = 4 tr`: Killing curvature `−½`; `B = 3 tr`: `−1/6` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.8 | LieGroups Layer 9 (§§9.1–9.2, matrix model) | yes, on main | partly: `K_H × 𝔭_H ≅ H` and maximal `K_H` for closed transpose-stable `H` with finitely many components | `Sp(m, 1)` meets the hypothesis only through its unsupported connectedness (R01) |
| §5.8 | §0.4 | yes | yes: `θ = −X*` is Cartan on `𝔰𝔭(p, q)`; no Killing form recorded | R01 |
| §5.8 | §5.2 | yes | yes: `G/K`, `dπ_1\|𝔭 ≅ T_oX` | — |
| §5.8 | §5.3 | yes | yes: curvature `B([Y, Z], [Y, Z])`, `Ric = −½B\|𝔭`; uniqueness needs simple `𝔤₀` | R01 |
| §5.8 | §5.7 | yes | yes: `g_𝔹`, its complex-line curvature `−2` | — |

- Previous review (of `9a938c5`): accepted with no open finding, so there was nothing to check for repair.
- Scope of the change: §5.8 added before Layer 5's Examples, with the next free id; 54 insertions, 0 deletions; no list line, no Lean change; no seeded-sample target falls in changed or affected text.
- Library declarations opened at the pin: `Quaternion.trace_toComplexMatrix` (`TauCeti/Algebra/Quaternion/ComplexMatrix.lean`); `Subgroup.existsUnique_unitary_mul_exp_of_isClosed`, `Subgroup.connectedSpace_iff_connectedSpace_unitaryPart` (`TauCeti/Analysis/Matrix/Cartan/Closed/Basic.lean`); `TauCeti/Algebra/Lie/IndefiniteUnitary.lean` (`𝔲(p, q)` only, nothing quaternionic).
- Duplication: no roadmap on main or open, and neither Mathlib nor Tau Ceti at the pins, states quaternionic hyperbolic space or `Sp(p, q)`. SpecialFunctionsRankOneSymmetricSpaces assigns the geometry of `Sp(n, 1)/(Sp(n) × Sp(1))` to this roadmap.
- Consumer citations: HyperkahlerAndQuaternionKahlerGeometryDictionary cites §5.8 four times (§6.2, its Dependencies, the supplier contract); every clause it uses is stated in §5.8.
- Elaboration of `Suggested.lean` (unchanged by the diff): exit 0, 12 `sorry` warnings, no other message. The signatures are as in the previous review, where `groupRealRank` needs none of the binders it omits.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read LieGroupsPartII, RepresentationTheory/LieGroups, BallQuotientsAndComplexHyperbolicLattices, HigherTeichmullerTheoryDictionary and SpecialFunctionsRankOneSymmetricSpaces. Quaternionic hyperbolic space is shared with none of them; RealSemisimpleLieGroups owns it, and HyperkahlerAndQuaternionKahlerGeometryDictionary consumes it. The open revision that marks the core roadmaps changes only metadata here and merges cleanly.

Source independence: changed passages only. Six passages of §5.8 (the group paragraph, the ball model, the normalisation, the curvature route, two Checks) were compared with 2 sources, Humbert arXiv:2409.11197v3 §2.3 (extraction lines 583–652) and Eschenburg §1, Example 3 (lines 90–99): nothing shared beyond formulas. §5.8 carries no locator. Knapp2002 has the largest share of the README's citations, 18 of 55 named-source citations before the References. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §5.8 fixes the ball model and the `[−4, −1]` curvature normalisation of the quaternionic hyperbolic quotients in Humbert's entropy-rigidity work (arXiv:2409.11197, 2026, §2.3.2). HyperkahlerAndQuaternionKahlerGeometryDictionary §6.2 builds on it. This rests on that README and Hum26 §2.3, which I read.

## Not verifiable

- Knapp2002, Warner1972, BorelJi2006, BourbakiLieIV and Borel1991 are settled as uncertified, and Helgason and Eberlein have no legal copy; §5.8 cites none of them.
- Goldman, Ch. 3, the source of §5.7's `g_𝔹` that §5.8 compares with, has no legal copy; the comparison was checked by computation against §5.7's formula.

Automatic checks set aside as false positives: my rerun of the folder checks counted the three files of the pull request's own new roadmap folder (HyperkahlerAndQuaternionKahlerGeometryDictionary) as changes outside this folder. That folder belongs to the pull request, and the worker's run passed.

## Source issues

- none

## For the human reviewers

- **Not tested:** Knapp2002, the README's most-cited source (18 of 55 named-source citations), is uncertified and was not compared. §5.8 cites no source; its wording was compared only with Humbert arXiv:2409.11197v3 §2.3 and Eschenburg §1.
