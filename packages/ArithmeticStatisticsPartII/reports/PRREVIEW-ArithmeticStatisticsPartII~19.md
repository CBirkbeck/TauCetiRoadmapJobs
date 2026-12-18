# Review of ArithmeticStatisticsPartII (pull request #7157 at ef6514f)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 180 changed lines since `84200f8`. Checked: every changed passage of §§1.5–1.7, 1.14, the new §1.17 and "Supporting descent and integral realization", the GenusOneCurvesAndJacobians sections they cite, the new `Suggested.lean` headline, and the locators into Cremona–Fisher, Bhargava–Ho and Bhargava–Shankar. One finding: for d = 5, §1.14 identifies the determinant-one stabilizer with the theta group, but it is a double cover of it. The minimisation routes, the μ-fibre statement of §1.17, its Checks and the Lean statement are correct. There are five small corrections (four carried from the previous review of this same head, one in untouched text) and one format note; nothing is left for a human to decide.

## R01 (P2) — In degree five the determinant-one stabilizer is a double cover of the theta group, not the theta group, so §1.14 misstates the stabilizer for d = 5

An implementer who follows §1.14 for d = 5 would try to prove an isomorphism of central extensions that does not exist. The statement (line 1971) says "Their full linear-group stabilizers are extensions of `Aut(Jac(C))` … by the `θ` group `Θ_{Jac(C),d}`", and the new proof line (line 1975) says "`S_Φ`, the determinant-one part, is the theta group, a central extension of `Jac(C)[d]` by `Z_d ≅ G_m`". Both hold for d = 2, 3, 4 and fail for d = 5.

How I know. In `𝒢_5` the element `[−I₅, I₅]` sends Φ to `(−I)Φ(−I)ᵀ = Φ`, has determinant `(−1)¹⁰ = 1`, is the element t = −1 of `Z_5 = {[tI₅, t⁻²I₅]}`, and acts trivially on `H⁰(C, H)`, the space of the variables. So the map from `S_Φ` to the theta group (the preimage of `E[5]` in `GL(H⁰(C, H))`, as in [12], diagram (35)) is onto with kernel `μ₂`. `Z_5` goes to the scalars by `t ↦ t⁻²`, so the commutator pairing c of `S_Φ`, with values in `Z_5`, satisfies `c⁻² = e₅`, that is `c = e₅²`. An isomorphism of central extensions of `E[5]` by `G_m` would give `c^{±1} = e₅ = c⁻²`, hence `c³ = 1` or `c = 1`, hence c trivial. Nor are the two isomorphic as K-group schemes in general: an isomorphism induces a Galois-equivariant automorphism α of `E[5]` with `det α = ±2`; when the mod 5 image is `GL₂(𝔽₅)`, α is a scalar a, and `a² ∈ {1, 4}` is never ±2. For d ≤ 4, `Z_d` acts on `H⁰(C, H)` by `t ↦ t`, and the map is an isomorphism. The statement's sentence follows [12], Theorem 4.14, which has the same slip (see Source issues). The pull request's description already says "a double cover of it, with kernel `μ₂`, for n = 5", and the commit after this head (`685010f`) rewrites GenusOneCurvesAndJacobians §3.6 to say so; at that tip §1.14 contradicts the section its proof cites.

The smallest change: in the statement, "by the `θ` group `Θ_{Jac(C),d}` for d ≤ 4, and for d = 5 by its double cover with kernel `μ₂ = {[±I₅, I₅]}`"; in the proof, "`S_Φ` is a central extension of `Jac(C)[d]` by `Z_d ≅ G_m`: the theta group for d ≤ 4, a double cover of it for d = 5". Nothing else in §1.14 changes: the quotients by `Z_d`, the `Jac(C)[d]` statements, the orders `2d²` of the Check and the descent section do not use the identification.

## C01 — In degree two, §1.14 identifies its acting group and its forms with all of `𝒢_2` and `X_2`, but they are the `r = 0` subgroup and the models `(0, g)`

Not repaired (same head). Line 1973 says "The acting groups are the groups `𝒢_d` of GenusOneCurvesAndJacobians §1.1". For d = 3, `(γ, λ) ↦ [λ(det γ)⁻¹, γ]` is onto `𝒢_3`; for d = 2, `(γ, λ) ↦ [λ(det γ)⁻¹, 0, γ]` reaches only the elements `[μ, r, M]` with `r = 0`. Likewise line 1971 calls binary quartics "the non-singular genus-one models of degree d" of convention 2, where they are the models `(0, g)` of convention 3.

No stated result changes: `y ← μ⁻¹y + r` turns `(P, Q)` into `P' = μ(P + 2r)`, so an element fixing `(0, f)` has `r = 0` when 2 ≠ 0. One clause would do: "in degree two the forms are the models `(0, g)` and the acting group is the subgroup `r = 0` of `𝒢_2`, which contains the stabilizer of `(0, g)` because `2 ≠ 0`".

## C02 — The `Res(g, g_6) = Δ(g)³` clause of the syzygy item has no locator at the place cited

Not repaired. The item (line 697) asserts the resultant, with locator "[8], Section 1, printed p. 2" (line 703). That page has the covariants and the syzygy only ([8] lines 43–53). The resultant is in the proof of Lemma 3, printed p. 3 ([8] line 109), as `Δ_CF³/3⁹` with `Δ_CF = 4I³ − J² = 27Δ`, which is `Δ³`. Add "[8], proof of Lemma 3, printed p. 3".

## C03 — A sentence of "Local integral representatives of soluble quartics" still describes the replaced projection route

Not repaired. Line 1079 says "the factor 4 in `F = f_2^2 + 4 f_1 f_3` is what makes the argument uniform at 2". The new route (line 1083) projects no plane cubic: it minimises `(0, f)` and completes the square with `[2, −P/2, I₂]`, giving `(0, P² + 4Q)`. Would "the factor 4 in `P² + 4Q`, produced by `[2, −P/2, I₂]`, is what makes the argument uniform at 2" do?

## C04 — The supplier lists omit the EllipticCurves minimal-model layers that the new routes use

Not repaired. The new route of §1.7 cites "EllipticCurves Layer 4 (minimal models over a DVR)" (line 1085) and the new descent route uses "a global minimal model `E_0`" (line 2069), which is EllipticCurves Layer 4.5b. The contract "From EllipticCurves Layers 1, 5–8 require …" (line 2157), the layer's Dependencies ("EllipticCurves Layers 1, 6 and 7", line 2120) and the descent *Needs:* line (2071, Layer 7 only) name neither. Both layers are on main with this content. Add Layer 4 and Layer 4.5b to the two lists and Layer 4.5b to the descent *Needs:* line.

## C05 — Untouched text: `README.md`, "Downstream consumers" paragraph (line 2124), cites a roadmap that does not exist

"QuadraticFormsOverABase §§1.1–1.3 treats the half-discriminant …" names a roadmap that is neither on main nor in any open pull request, so the pointer leads nowhere. The change does not touch or affect this sentence; it is for a separate pull request: name the roadmap that now owns the half-discriminant, or drop the sentence.

## N01 — Three new `Suggested.lean` definitions are not named in the README

`BinaryQuartic.sexticCovariant`, `BinaryQuartic.coveringX` and `BinaryQuartic.coveringY` are declared but named nowhere in the README. Natural places: the covariants item of §1.5 and the covering-map sentence of §1.17.

## Verified sound

Previous review (same head `ef6514f`, accepted): no finding to repair; its C01–C04 and N01 stand unrepaired and are carried above, each rechecked. R01 is new: the earlier pass took the theta-group sentence from GenusOneCurvesAndJacobians §3.6 without testing d = 5.

**Adversarial table.**

| Statement | Instances and computed values | Result |
|---|---|---|
| §1.14 theta-group identification | d = 5: `[−I₅, I₅]` fixes Φ, det 1, trivial on `H⁰(C,H)`; pairing `c = e₅²`; d ≤ 4: `Z_d` acts by t | Fails for d = 5 (R01) |
| §1.14 dictionary | `det[λ(det γ)⁻¹,0,γ] = λ`; `[−1,0,I₂] ↔ (I₂,−1)`; `Z_4 = [t⁻²I₂,tI₄]`, `Z_5 = [tI₅,t⁻²I₅]`: mixing·congruence² = 1 | Holds (C01 for d = 2) |
| §1.14 Check over F̄₇ | `Δ = −496 ≡ 1`; `j = 6·4/3 ≡ 1`; `1728 ≡ 6`; orders `2d²` = 8, 18, 32, 50 | Holds |
| §1.17 π_g lands on `E_{I,J}` | `X³−27IX−27J = 27(g₄³−48Ig²g₄−64Jg³)/(64z⁶) = 27²g₆²/(64z⁶) = Y²` | Holds |
| Syzygy (Lean `sexticCovariant`) | proved by `ring` against the file's `hessian`, `invI`, `invJ`; `x⁴−y⁴`: `g₄ = 48x²y²`, `g₆ = −32xy(x⁴+y⁴)`, both sides `1024x²y²(x⁴+y⁴)²·27` | Holds |
| `Res(g, g₆) = Δ³` | `x⁴−y⁴`: `Δ = −256`; `∏ g₆(roots) = 64⁴·(−1) = −2²⁴ = (−256)³` | Holds |
| §1.17 covering image = μ-fibre | `y² = x³−43x+42`, `P = (−3,12)`: `−27+129+42 = 144`; roots 1, 6, −7; `μ(P) = (−4,−9,4) → (−1,−1,1)` | Holds |
| same, degenerate | rational root: point with `z = 0` goes to O, coset `2E(K)`, `z(g) = 1`; sign of `g₆` irrelevant since the fibre is stable under `−1`; insoluble g: left side empty, `hsol` needed | Holds |
| §1.17 solubility Checks | `2x⁴−34y⁴`, `z = 2w`: `2w² = x⁴−17y⁴` (Lind–Reichardt); `x³y+y⁴` at `(1:0:0)`: `g = 0`, `z = 0` | Holds |
| §1.7 local integral, levels | `c₄(0,f) = 16I = 2⁴(−48A)`; `Δ(0,f) = 2⁴Δ(f) = −2¹⁶(4A³+27B²) = 2¹²Δ(E_{A,B}) = (2u₀)¹²Δ(E₀)` | Holds |
| same, rescaling | `[2,−P/2,I₂]`: `P' = 2(P−P) = 0`, `Q' = 4(Q+P²/2−P²/4) = P²+4Q`; `v(δ) = −v(2)+v(2u₀) = v(u₀) ≥ 0`; `det h = δ·2·det g = 1` | Holds |
| Descent transport | `−48A = 16I ⇒ A = −I/3`; `−864B = 32J ⇒ B = −J/27`; `27·16 = 432`, `54·32 = 1728`; `6⁴/3 = 432`, `6⁶/27 = 1728` | Holds |
| Descent global step | `λ¹² = ±1 ⇒ λ = ±1`; `(det g)⁴c₄ = c₄`, `(det g)⁶c₆ = c₆ ⇒ det g = ±1`; `det[−1,I₃] = −1`, `det[diag(−1,1),I₄] = −1`, `det[I₅,−I₅] = (−1)⁵` | Holds |
| §1.6 stabilizer aside | `P' = μ(P+2r)`: `(0,f)` fixed ⇒ `r = 0`; `μ det M = 1 ⇒ [(det M)⁻¹,0,M]`; char 5 kept on the Cremona–Fisher route | Holds |

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 covariants | GenusOneCurvesAndJacobians §1.7 | yes (this PR) | yes: `g₄`, `g₆`, covariance, Hessian relation | formulas agree with [8] p. 2 |
| §1.5 covariants | ArithmeticStatisticsPartI §0.3 | yes, main | yes: binary quartic form | |
| §1.5 syzygy | GenusOneCurvesAndJacobians §1.7 | yes | yes: syzygy and `Res(g,g₆) = Δ³` | |
| §1.6 stabilizer | GenusOneCurvesAndJacobians §§1.1, 3.6 | yes | yes: `[(det γ)⁻¹,0,γ]`; `S_Φ(K)/Z_n(K) ≅ E(K)[n]`, char ∉ {2,3,5} | aside only |
| §1.7 primitive vectors | GenusOneCurvesAndJacobians §1.6 | yes | yes: PID, every m ≥ 2, prescribed column | |
| §1.7 ternary cubic invariants | GenusOneCurvesAndJacobians §§1.3, 1.4 | yes | yes: ten coordinates, polynomials over ℤ, `c_i ∘ π_n = c_i`, `π_3` | |
| §1.7 invariance | GenusOneCurvesAndJacobians §1.3 | yes | yes: `(det M)⁴`, `(det M)⁶` for every 3 × 3 M | |
| §1.7 projection | GenusOneCurvesAndJacobians §1.6 | yes | yes: `F_U = f₂²+4f₁f₃`, `I = c₄`, `J = 2c₆` | |
| §1.7 projection | ArithmeticStatisticsPartI §0.3 | yes, main | yes: form and invariants | |
| §1.7 local integral | GenusOneCurvesAndJacobians §§1.1, 7.1, 7.2 | yes | yes: `ℓ(gΦ) = ℓ(Φ)+v(det g)`; soluble ⇒ integral of level 0 | |
| §1.7 local integral | EllipticCurves Layer 4 | yes, main | yes: minimal equations over a DVR | not in contracts (C04) |
| §1.14 | GenusOneCurvesAndJacobians §§1.1, 3.6 | yes | partly: `Z_n`, `Stab_Φ/Z_n ≅ Aut(C,H)`, `S_Φ/Z_n ≅ E[n]`; theta-group clause false for n = 5 | R01 |
| §1.14 | ArithmeticStatisticsPartI §0.22 | yes, main | yes: symmetric pencil | unchanged citation |
| §1.17 solubility | GenusOneCurvesAndJacobians §2.6 | yes | yes: `C_g ≅ E_{I,J}` iff soluble, char ≠ 2, 3 | |
| §1.17 covering image | GenusOneCurvesAndJacobians §§3.1, 3.4, 3.5 | yes | yes: equivariance with `β_{det g}`, `π_g(1:0:−1) = P`, single coset | |
| Descent | GenusOneCurvesAndJacobians §§3.1, 3.6, 4.3, 4.5, 7.3 | yes | yes: det −1 elements, soluble and Selmer classes for char ∤ 6n, global minimisation n ≤ 5 | |
| Descent | EllipticCurves Layer 7 | yes, main | yes: `Sel_n`, Kummer sequence | |

Downstream use: `covering_image_eq_μ_fibre`, 10 clauses: char ≠ 2, 3 → `NeZero 2`, `NeZero 3`; quartic → `Fin 5 → K` with `form`, `eval`; invariants → `invI`, `invJ`; nonsingular → `NeZero (4I³−J²)` with `curveIJ_isElliptic`; soluble → `IsSoluble` (§1.5); `C_g(K)` → triples with `(x,y) ≠ 0`, `z² = g` (§1.17); `π_g` → `coveringX`, `coveringY`, O on `z = 0` (GenusOneCurvesAndJacobians convention 9); `E_{I,J}(K)` → Mathlib `WeierstrassCurve.Affine.Point` of `curveIJ`; admissible point and `z(g)` → `irrationalCovariant`, `cubicInvariantAt` (§1.5); μ → Tau Ceti `WeierstrassCurve.Affine.μ`.

- Source locators checked against the text (the sampled targets that fall in the changed text: §§1.5, 1.6, 1.14, 1.17): [8] §1 p. 2 (lines 43–53), proof of Lemma 3 p. 3 (line 109), Theorem 13 p. 10 and Remark (3) p. 11 (lines 448–496); [12] §4 opening p. 24, diagram (35) p. 25, Theorem 4.1 and Remark 4.3 p. 26, Theorem 4.14 p. 31 (arXiv v1 lines 1113–1438); ref-1 Theorem 3.2, second paragraph, p. 23 (lines 1251–1261).
- Library declarations opened at the pin: Tau Ceti `WeierstrassCurve.Affine.μ` and `WeierstrassCurve.Affine.ker_μ_eq` (`AlgebraicGeometry/EllipticCurve/MordellWeil/XSubT.lean`), `WeierstrassCurve.Affine.card_ker_nsmul_two` (`MordellWeil/TwoTorsion.lean`).
- Cross-roadmap citations resolved: 17 rows above. GenusOneCurvesAndJacobians at this head names ArithmeticStatisticsPartII only as a consumer, so the edge runs one way.
- Record kept: no heading or bold unit removed between `84200f8` and this head; §1.17 with its two units added.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings and nothing else. `#check @` of the four new declarations shows the README's binders. The syzygy for `sexticCovariant` was proved in Lean against this file's definitions; the new headline does not close by one tactic.
- Automatic checks: all passed on this folder; the bare `import Mathlib` note is form only. Dependency check: `depcheck: 45 roadmaps, 159 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Overlaps: #4629 conflicts textually with this pull request in this README, and the merge-order paragraph says the second to merge rebases; #5417 merges cleanly. No cited id is dropped and none is defined only by an open revision.
- Pull request text: its sentences about this folder agree with this head. The branch tip is one commit past this head (`685010f`, GenusOneCurvesAndJacobians only); this folder is identical at both.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI. GenusOneCurvesAndJacobians owns the genus-one models, `g₄`, `g₆`, the ternary cubic invariants and projection, stabilizer schemes, soluble and Selmer classes and minimisation; this part keeps its items as corollaries citing it. The μ-fibre statement has one owner, §1.17 here. ArithmeticStatisticsPartI owns the binary quartic carrier and twisted action. Parts III and VI consume §§1.7, 1.14 and the descent section.

Source independence: changed passages only; 9 passages compared with 3 sources ([8], [12], ref-1), none shared beyond the coefficient formulas of `g₄` and `g₆`, which the mathematics forces; largest share [2], 39 of 184 bracketed locators; no layer added, removed or reordered, so contents not compared.

Research link: §§1.6 and 1.17 are the Cremona–Fisher (2009) dictionary between 2-coverings, binary quartics and the explicit 2-descent map ([8], Theorem 13 and Remark (3)), which Bhargava–Shankar (2015; ref-1, Theorem 3.2) use to parametrise 2-Selmer elements and bound the average rank. Rests on the README's statement of purpose and on [8] and ref-1 as read.

Scope: mainstream mathematics — number theory; the added §1.17 headline is Cremona–Fisher, J. Symbolic Comput. 44 (2009) 673–682 (Theorem 13, Remark (3)), venue checked on Crossref (DOI 10.1016/j.jsc.2008.09.004) and text read on an author's page; the roadmap's headlines rest on Bhargava–Shankar, Annals 181 (2015); no cited author is the pull request's author.

## Not verifiable

- The heads of #4629 and #5417 were not read; only whether they merge with this pull request was checked.
- The published version of [12] (Cambridge J. Math. 4, 2016) was not read; Theorem 4.14 was read in arXiv v1.

## Source issues

- **Error** in [12] (Bhargava–Ho, Coregular spaces and genus one curves, arXiv:1306.4424v1) at Theorem 4.14, p. 31: the source says the stabilizer in `GL(V) × GL(W)` of a nondegenerate element is an extension of `Aut(Jac(C))` by the degree-5 Heisenberg group; it should be by a double cover of that group, since `(1, −1)` acts trivially on `V ⊗ ∧²W`; affects a stated result.

## For the human reviewers

- none
