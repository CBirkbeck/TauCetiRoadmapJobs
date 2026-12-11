# Review of GenusOneCurvesAndJacobians (pull request #5442 at ca148cb)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 75 changed lines since `eb02585`. I checked the new §1.6, the shortened §§1.4–1.5, the re-pointed citations in §§2.4, 2.6 and 7.2, the locators of the changed sections against [Fi], [CFS] and [Fi5m], and the record of the merge-base README. Two findings block. First, §1.4 still claims that the normal form `π_n(0, 0, 0, A, B)` is unique, and that claim needs §1.5 (or §1.3), so cutting its *Needs:* to §§1.1–1.2 hides a cycle that is still there. Second, the statements moved into §1.6 lost their sources: their locators stayed in §§1.4–1.5. There are also three small corrections and one format note, and nothing is left for a human to decide.

## R01 (P2) — §1.4 still claims the normal form is unique, which needs §1.5 or §1.3, so its new *Needs:* line hides a remaining cycle

§1.4 (lines 384–388) still says every smooth model over `K̄` is properly equivalent to `π_n(0, 0, 0, A, B)` "for unique A, B". Its *Needs:* line now lists only §§1.1–1.2. Someone working in the stated order cannot prove the uniqueness half from those sections. Listing the real input brings back the cycle this change sets out to remove, because both possible inputs, §1.5 and §1.3, need §1.4.

The source proves uniqueness from §1.5. In [Fi], Proposition 4.13, p. 12, existence comes from Propositions 4.6–4.7, which correspond to §1.2's last item together with `π_n`. Uniqueness is proved in §5.4 (p. 24) through Lemma 5.22, and that lemma's proof uses Proposition 5.19 and Lemma 5.20. Those are the transformation law and the Weierstrass compatibility, the first two items of §1.5. But §1.5 needs §1.4 for `π_n` and its Weierstrass models. The only other route uses the facts that `c₄ = −48A` and `c₆ = −864B` are invariants of weights 4 and 6. That is §1.3, which also needs §1.4.

Sections 1.1–1.2 alone cannot tell properly equivalent models from merely equivalent ones. Take `π_3(0, 0, 0, 1, 0)` and `π_3(0, 0, 0, 16, 0)`. They are equivalent by `γ_3([1/2; 0, 0, 0])`, which has determinant 2. Only `c₄ = −48 ≠ −768` (§1.3), or the factor `det g` on `ω` (§1.5), shows they are not properly equivalent.

The smallest repair is to move "for unique A, B" out of §1.4 into §1.5. It would be stated there as a consequence of that section's first two items, citing [Fi], Lemma 5.22 and the proof of Proposition 4.13, p. 24. §1.4 keeps the existence statement. Every *Needs:* line then stays true and acyclic (§1.3 already needs §1.5). The description's sentence that §1.4 "needs §§1.1–1.2 only" would then be true.

## R02 (P2) — The statements moved into §1.6 have no source, and their locators stayed in §§1.4–1.5, which no longer make them

A reader who wants the source of §1.6 finds none. A reader who follows the locators of §1.4 or §1.5 is sent to results those sections no longer state.

The locator line of §1.4 (lines 390–391) still cites:
- [CFS], Lemmas 3.14–3.15, pp. 15–16: passing between degrees 2 and 3 and between degrees 3 and 4, with the remark on p. 16 that the discriminant is unchanged;
- [Fi5m], Lemma 2.3, p. 4: passing between degrees 4 and 5.

Both are the unprojection and projection statements that now stand in §1.6. The locator line of §1.5 (line 409) still cites [Fi], Proposition 5.23, p. 24. That proposition is exactly the moved item "the geometric invariants of `(C_Φ, ω_Φ)` are `c₄(Φ)`, `c₆(Φ)`". §1.6 itself (lines 418–449) has no locator.

The repair is to give §1.6 the line "([CFS], Lemmas 3.14–3.15, pp. 15–16; [Fi5m], Lemmas 2.3–2.4, pp. 4–5; [Fi], Proposition 5.23, p. 24.)" and to drop those entries from §§1.4–1.5. [Fi5m] Lemma 2.4 is on p. 5 and is the statement that the two models have the same invariants. §1.4 keeps [Fi] Propositions 4.7 and 4.13, [Fi] §6 and [CFS] Lemmas 3.11–3.12, which give the Weierstrass models.

## C01 — The heading of §1.4 still announces "comparisons between degrees", which now stand in §1.6

A reader who looks for the degree-changing comparisons under §1.4 (line 371) finds only the Weierstrass models, and nothing points on to §1.6. Two repairs would work:
- add one sentence to §1.4 saying that the comparisons between degrees are in §1.6; or
- retitle the section "1.4 Weierstrass models" and put `<a id="14-weierstrass-models-and-comparisons-between-degrees"></a>` on the line before the heading, so that old links still work.

## C02 — §1.6 takes a model "over a field K", but the geometric invariants of §0.2 are defined only over a perfect field

§1.6 (line 429) states its comparison for a model over any field. §0.2 (line 199) defines the geometric invariants only over a perfect field, as [Fi] does throughout (p. 1). The statement is still true over any field. A smooth `C_Φ` has `K^s`-points, and a Weierstrass equation over `K^s` gives Galois-invariant `c₄`, `c₆`; §2.3's proof already argues this way. So either say "perfect" in §1.6, or let §0.2 make its definition over any field through `K^s`. The wording comes from the opening sentence of §1.5 on `main`.

## C03 — §7.2 now cites §1.6 for the unprojection and projection lemmas, but §1.6 states them over a field only, and §7.2 needs them for integral models

The minimisation route in §7.2 (line 1265) needs the integral statements, [CFS] Lemmas 3.9–3.10, p. 13: an integral model for D gives an integral model for `D ± P` with the same discriminant. §1.6 states the correspondence over a field only. Two ingredients are stated nowhere:
- moving P to a coordinate point by `SL_n(O_K)` ([CFS], Lemma 3.13, p. 14);
- the fact that, after this move, the explicit shapes of Lemmas 3.14–3.15 keep integrality.

This gap predates the change, which only made the citation explicit. Adding that sentence to §1.6 or §7.2 would close it.

## N01 — The last paragraph of §1.6 is the former proof sketch, but it no longer reads as one

Lines 433–435 have lost their opening "For the proof," and the sentence now breaks after "The geometric". Restoring "For the proof," and rewrapping the sentence would make clear that it is the route, not a further claim.

## Verified sound

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| §1.6 projection quartic (moved) | Weierstrass cubic of `y² = x³ + Ax + B` | `(I, J)(F_U) = (c₄, 2c₆)`; model invariants `×2⁴, ×2⁶` | `F_U = 4(x³z + Axz³ + Bz⁴)`: `I = −48A`, `J = −1728B`; `c₄(0,F_U) = 2⁴(−48A)`, `c₆ = 2⁵(−1728B) = 2⁶(−864B)` | agrees; ArithmeticStatisticsPartII §1.7 states the same |
| §1.6 double-cover pair `Q^h` (moved) | `h = x⁴+x²y²+y⁴`; `h = x⁴−y⁴` | `c₄(Q^h) = I(F_{Q^h}) = 16I(h)` | `F = (0,4,4,−16,−16)`: `I = 208 = 16·13`, `J = 4480 = 64·70`; `F = (0,4,0,16,0)`: `I = −192 = 16(−12)`, `J = 0` | agrees; `c₆(Q^h) = 2240 = c₆(0,h)` too |
| §1.6 unprojection 2 → 3, discriminant kept | [CFS] Lemma 3.14 with `f₁ = z`, `f₂ = a₁xz + a₃z²`, `f₃ = x³ + … + a₆z³` | same discriminant | the quartic is `π_2(φ)`, the cubic `π_3(φ)`, `P = (0:1:0)`; both have `Δ(φ)` by `c_i ∘ π_n = c_i` | agrees |
| §1.6 geometric invariants = `c₄(Φ)`, `c₆(Φ)` (moved) | Weierstrass cubic; `λU` | weights 4, 6 | `(E, dx/2y)` gives `(−48A, −864B)` = §1.3 Check; `det[λ, I₃] = λ`, `ω_{λU} = λ⁻¹ω_U`, both sides `×λ⁴` | agrees; perfect-field hypothesis of §0.2 not carried (C02) |
| §1.6 Check, `π_4` | `y² = x³ + Ax + B` | `c₄ = −48A`, `c₆ = −864B` | `det(λA₁ + μA₂) = 4λ³μ + 4Aλμ³ + 4Bμ⁴`; `I = −48A`, `J/2 = −864B` | true |
| §1.6 Check, `π_2` and projection quartic | same | `(−3A, −27B)`; `(2⁴(−3A), 2⁶(−27B))` | `(0,1,0,A,B)`: `I = −3A`, `J = −27B`; `(0,4,0,4A,4B)`: `I = −48A`, `J = −1728B` | true |
| §1.6 Check, `F_{Q^h}` | general `(a,b,c,d,e)` | stated quartic | `2μ·(2λ³ + 2cλ²μ + (2bd−8ae)λμ² + (2ad²+2b²e−8ace)μ³)`; `I = 16(12ae − 3bd + c²)` | true |
| §1.4 normal form, *Needs* §§1.1–1.2 (R01) | `π_3(0,0,0,1,0)`, `π_3(0,0,0,16,0)` | unique A, B under proper equivalence | equivalent by `γ_3([1/2;0,0,0])`, `det = 2`; `c₄ = −48` against `−768` separates them, which is §1.3 | uniqueness needs §1.3 or §1.5 |
| §2.4 route via §1.6 (changed) | Fermat cubic, `(c₄, c₆) = (0, 5832)` | `E_Φ : Y² = X³ − 314928` | `54·5832 = 314928` | agrees |
| §2.6 projection via §1.6 (changed) | plane cubic U | `jacobian C_U ≅ jacobian C_{F_U}`, `β_2` | `E⟨2⁴c₄, 2⁶c₆⟩ ≅ E⟨c₄, c₆⟩` by `u = 2` | agrees |
| §2.6 `C_h → C_{Q^h}` via §1.6 (changed) | `h = x⁴+x²y²+y⁴` | `jacobian C_h ≅ jacobian C_{Q^h}` | `E⟨I(F), J(F)/2⟩ = E⟨208, 2240⟩ = E⟨16·13, 32·70⟩ = E_{(0,h)}` | agrees |
| §7.2 route via §1.6 (changed) | degrees 2 ↔ 3 ↔ 4 ↔ 5 | lemmas keep the discriminant | [CFS] p. 16 remark; [Fi5m] Lemma 2.4 same invariants; integral step is [CFS] Lemmas 3.9–3.10, 3.13 | field part agrees; integral part unstated (C03) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 | AlgebraicCurves §§9.1–9.3, differentials of a function field and their divisors | yes, on main | yes: `dim_F Ω[F⁄k] = 1` with a separating element (§9.1); `Ω[F⁄k] ≃ Ω_F` and `(dx)` of degree `2g − 2` (§9.3) | clause unchanged; section's route shortened |
| §1.5 | JacobianChallenge Layer B (§B.3), genus as `h⁰(Ω¹)` | yes, on main | yes: `dim_k H⁰(X, Ω_{X/k}) = g` for proper curves smooth of relative dimension one; Check names the invariant differential | clause unchanged; section's route shortened |
| §1.6 | ArithmeticStatisticsPartII §1.7, projection of a plane cubic from a rational point | yes, on main | yes: `F_U = f₂² + 4f₁f₃`, `I(F_U) = c₄(U)`, `J(F_U) = 2c₆(U)` | moved from §1.4 |
| §2.6 | ArithmeticStatisticsPartII §1.5, soluble binary quartic forms | yes, on main | yes: `BinaryQuartic.IsSoluble` | clause unchanged |
| §7.2 | RelativeJacobiansAndIntegralCurveModels Layers 0 and 3 | yes, on main | yes: Dedekind models; Néron comparison | clause unchanged |
| §7.2 | EllipticCurves Layer 4 | yes, on main | yes: reduction and minimal models over a DVR | clause unchanged |

- Source locators checked against the text: 14. [Fi]: Proposition 4.7 p. 10, Proposition 4.13 p. 12 with its proof p. 24, Lemmas 5.20–5.22 and Proposition 5.23 p. 24, Proposition 5.19 p. 22, Theorem 4.4(iii) p. 9, Proposition 2.3 p. 4, "perfect field throughout" p. 1. [CFS]: Lemmas 3.9–3.15 pp. 13–16, Theorem 2.8(iii) p. 6. [Fi5m]: Lemmas 2.3–2.4 pp. 4–5, Theorem 1.1(iii) p. 2. All page numbers printed. Fi lines 17, 139, 339–345, 373–380, 469–481, 910–913, 1025–1058; CFS lines 225–232, 496–602; Fi5m lines 53–62, 129–156.
- Record: every line of the merge-base README is still in the head, apart from the re-pointed citations and rewrapped lines; no layer or item is removed and no id changes subject. Base needs graph: §1.3 → §1.4 → §1.3 (cycle). Head graph as written: acyclic; R01 adds the edge it omits.
- Dependency check: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the pull request's own folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives 15 `sorry` warnings and nothing else. The file is unchanged by this pull request, so the earlier padding probe and the signature comparison still hold (its elaborated signatures show no lost binder).
- Other roadmaps citing §§1.4–1.6 of this roadmap: none on main or at the open heads. #5417 leaves this README unchanged.
- Previous review (of an earlier pull request) had no findings; its question on §3.2 concerns text this change does not touch.
- Headline theorems: the change touches no statement of a headline, only the routes of §2.4 (Jacobian theorem) and §7.2 (minimisation). The downstream-use check is not repeated in a review of a change.

Overlap check: read ArithmeticStatisticsPartII, ArithmeticStatisticsPartI and EllipticSurfacesAndUniruledness (main), and #5417's copy of this roadmap. The projection quartic and its `(I, J)` belong to ArithmeticStatisticsPartII §1.7 and are cited. The identification of the curves, the double-cover pair and the unprojection between degrees belong to this roadmap; I found them nowhere else. Nothing is owned twice.

Source independence: changed passages only. I compared 7 passages with 3 sources ([Fi], [CFS], [Fi5m]) and with the supplier ArithmeticStatisticsPartII §1.7. Nothing is shared beyond the dozen-word statement of [Fi] Proposition 5.23, which the mathematics forces. The largest share of citations is [Fi], 23 of 186 bracketed citations. The change adds a section inside Layer 1 but adds, removes or reorders no layer, so I did not compare the contents again.

Research link: Layers 1–2 are the invariant theory of Fisher (2008) and Cremona–Fisher–Stoll (2010), and §2.7 is Fisher (2018). Layer 4 is the obstruction map of Cremona–Fisher–O'Neil–Simon–Stoll (2008) used in explicit n-descent, and Layer 7 is their minimisation and reduction. The new §1.6 holds the changes of degree used in those minimisation proofs. This rests on the README and on the texts I read.

## Not verifiable

- Sampled targets outside the changed passages (§§0.1, 0.3, 2.3, 3.4, 3.5, 4.3, 4.4, 5.2, 5.6, 6.2): the change does not touch them, and I did not read them again.
- [We] (§2.6, on a changed line): resolves only to a paywalled page; the citation carries no theorem number.

## Source issues

- **Misprint** in Fi at the proof of Lemma 4.14, p. 12: the source writes "uniquess" for the uniqueness statement of Proposition 4.13; it should be "uniqueness"; affects nothing.

## For the human reviewers

- none
