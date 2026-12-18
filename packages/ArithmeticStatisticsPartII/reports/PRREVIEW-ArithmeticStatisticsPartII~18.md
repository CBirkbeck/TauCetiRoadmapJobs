# Review of ArithmeticStatisticsPartII (pull request #7157 at ef6514f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 180 changed lines since `84200f8`. Checked: every changed passage of §§1.5–1.7, 1.14, the new §1.17 and "Supporting descent and integral realization"; the GenusOneCurvesAndJacobians sections they now cite; the new `Suggested.lean` headline; and the narrowed characteristic hypothesis of §1.14 against Bhargava–Ho §4 and against its consumers. The minimisation routes for integral representatives, the μ-fibre statement of §1.17, the new Checks and the Lean statement are all correct, so the folder is accepted with four small corrections and one format note, none blocking, and nothing left for a human to decide.

## C01 — In degree two, §1.14 identifies its acting group and its forms with all of `𝒢_2` and `X_2`, but they are only the `r = 0` subgroup and the models `(0, g)`

A reader who takes the second paragraph of §1.14 (line 1973) literally would apply GenusOneCurvesAndJacobians §3.6 to a larger group than the one acting on binary quartics. The sentence "The acting groups are the groups `𝒢_d` of GenusOneCurvesAndJacobians §1.1" is right for d = 3, 4, 5 (`(γ, λ) ↦ [λ(det γ)⁻¹, γ]` is onto `𝒢_3`). In degree two, `GL₂ × G_m` maps by `(γ, λ) ↦ [λ(det γ)⁻¹, 0, γ]` only onto the subgroup `r = 0` of `𝒢_2 = {[μ, r, M]}`. The same holds for the forms: line 1971 says binary quartics "are the non-singular genus-one models of degree d" of convention 2, but they are the models `(0, g)` of convention 3.

No stated result changes. Substituting `y ← μ⁻¹y + r` into `y² + Py = Q` gives `P' = μ(P + 2r)`, so an element of `𝒢_2` fixing `(0, f)` has `r = 0` when 2 ≠ 0, and the two stabilizers coincide. The route of "Stabilizer of a binary quartic is two torsion" already uses exactly this. One clause would make the text exact: "in degree two the forms are the models `(0, g)` (convention 3) and the acting group is the subgroup `r = 0` of `𝒢_2`, which contains the stabilizer of `(0, g)` because `2 ≠ 0`".

## C02 — The `Res(g, g_6) = Δ(g)³` clause added to the syzygy item has no locator at the place cited

The syzygy statement (line 697) now also asserts `Res(g, g_6) = Δ(g)³`, but its locator is still "[8], Section 1, printed p. 2". That page has the covariants and the syzygy, not the resultant. Cremona–Fisher give the resultant in the proof of Lemma 3, printed p. 3, as `Δ_CF³/3⁹` with `Δ_CF = 4I³ − J² = 27Δ`. This is the same identity: on `x⁴ − y⁴` both sides are `−2²⁴`, and on `x³y − xy³` both are 64. The Conventions paragraph already cites this place. Add "[8], proof of Lemma 3, printed p. 3" to the item's locator.

## C03 — A sentence in "Local integral representatives of soluble quartics" still describes the replaced projection route

Line 1079 says "the factor 4 in `F = f_2^2 + 4 f_1 f_3` is what makes the argument uniform at 2". The new route (line 1083) no longer projects a plane cubic. It minimises the model `(0, f)` and then completes the square with `[2, −P/2, I₂]`, which gives `(0, P² + 4Q)`. The factor that keeps p = 2 integral is now the 4 in `P² + 4Q`. Would "the factor 4 in `P² + 4Q`, produced by `[2, −P/2, I₂]`, is what makes the argument uniform at 2" do?

## C04 — The supplier lists omit the EllipticCurves minimal-model layers that the new routes use

The new route of §1.7 cites "EllipticCurves Layer 4 (minimal models over a DVR)" (line 1085). The new descent route uses "a global minimal model `E_0`" (line 2069), which is EllipticCurves Layer 4.5b. Neither layer appears in the supplier contract "From EllipticCurves Layers 1, 5–8 require …" (line 2157) or in the layer's Dependencies ("EllipticCurves Layers 1, 6 and 7", line 2120). The descent *Needs:* line (2071) lists only Layer 7. Both layers exist on main with this content. Adding "Layer 4 (minimal Weierstrass equations over a DVR)" and "Layer 4.5b (global minimal models)" to those two lists, and Layer 4.5b to the descent *Needs:* line, would make the lists complete.

## N01 — Three new `Suggested.lean` definitions are not named in the README

`BinaryQuartic.sexticCovariant`, `BinaryQuartic.coveringX` and `BinaryQuartic.coveringY` are declared in `Suggested.lean` but named nowhere in the README. The natural places are the bullet "Evaluation of `g_6`" in §1.5 and the covering-map sentence of §1.17.

## Verified sound

Previous review: the earlier report of this folder (of another pull request's change, at `d6ad8f0`) had no finding, small correction or format note, so nothing was carried over to repair.

**Adversarial table.**

| Statement | Instances and computed values | Result |
|---|---|---|
| §1.17 covering image = μ-fibre (headline) | `y²=x³−43x+42`, `P=(−3,12)`: `q(P)=(1,0,1/2,−4/9,145/1296)`, `g₄(1,0)=−4`, `g₆(1,0)=−32/9`, `π(1:0:−1)=(−3,12)=P` | Holds |
| same, μ side | roots 1, 6, −7; `μ(P)`: `(−4,−9,4)`→`(−1,−1,1)`; `G(1,0)=(−4/9)(3+T)`: `(−16/9,−4,16/9)`→`(−1,−1,1)` | Classes agree |
| same, degenerate | `P=O`: `q(O)(1,0)=0`, `z=0`, image O; quartic with rational root: image `2E(K)`, `z=1`; F₅ with an admissible point allowed | Holds |
| π_g lands on `E_{I,J}` | syzygy ⇒ `Y²−X³+27IX+27J = 27(27g₆²−g₄³+48Ig²g₄+64Jg³)/(64z⁶)`; 27·48=1296, 27·64=1728; checked in Lean | Holds |
| §1.17 solubility ⇔ `C_g(K)≠∅` | `x³y+y⁴` at `(1:0:0)`: `g(1,0)=0`; `(0:0:1)` not on `C_g` since `z²=1≠0=g(0,0)` | Holds |
| §1.5 covariance laws | `g=x⁴−y⁴`, `γ=diag(2,1)`: `g₄(γ*g)=48x²y²=¼·48(2x)²y²`; `g₆(γ*g)=−128x⁵y−8xy⁵=⅛g₆(g)(2x,y)` | Holds |
| §1.5 Hessian relation | `x⁴−y⁴`: `−(g_xx g_yy−g_xy²)=144x²y²=3·48x²y²` | Holds |
| Syzygy + `Res(g,g₆)=Δ³` | `x³y−xy³`: `g₆` values 1, 1, −8, −8, product 64 = `4³`; `x⁴−y⁴`: product `−2²⁴=(−256)³` | Holds |
| §1.6 stabilizer aside via G1 §3.6 | `[μ,r,M]` on `(0,f)`: `P'=2μr` ⇒ r=0; `μ det M=1` ⇒ `[(det M)⁻¹,0,M]`; modulo `Z_2` this is PGL₂ | Holds |
| §1.7 local integral route, levels | `Δ(0,f)=2⁴Δ(f)=−2¹⁶(4A³+27B²)=(2u₀)¹²Δ(E₀)`; ℓ=`v(2u₀)`; level 0 ⇒ `v(det g)=−v(2u₀)` | Holds |
| same, rescaling | `[2,−P/2,I₂]`: `P'=2(P−P)=0`, `Q'=4(Q+P²/2−P²/4)=P²+4Q`; `v(δ)=v(u₀)≥0`; `det h=δ·2·det g=1` | Holds |
| same, instance | `y²=x³−2` over ℚ₂: `Δ=−1728`, minimal, `u₀=1`, level 1, δ a unit; invariants `(0,3456)` as in its Check | Holds |
| Descent transport | `E⟨16I,32J⟩: Y²=X³−432IX−1728J`; `6⁴/3=432`, `6⁶/27=1728` | Holds |
| Descent global step | `(det g·u₀)¹²=1` ⇒ ±1, even weights keep `(c₄,c₆)`; det −1 fixes: `−1·1`, `det diag(−1,1)`, `1²·(−1)⁵` | Holds |
| §1.14 hypothesis char ∉ {2,3,5} | Bhargava–Ho §4, p. 24, assumes it; ASP3 §§2.19–2.20 use real stabilizers, ASP6 uses ℚ₅; no consumer needs char 5 | Holds |
| §1.14 dictionary | `det[λ(det γ)⁻¹,0,γ]=λ`; `Z_2↔(tI₂,1)`; `[−1,0,I₂]↔(I₂,−1)`, acts by `λ²=1`; `Z_4`, `Z_5`: (mixing, congruence) `=(t⁻²,t)`, `ab²=1` | Holds (C01 for d=2 wording) |
| §1.14 Check over F₇ | `Δ=−16·31≡1`; `j=6·4/3≡1`; `1728≡6`; orders `2d²` = 8, 18, 32, 50 | Holds |
| §1.7 ternary cubic via `π₃(0,0,0,A,B)` | `π₃ = y²z−x³−Axz²−Bz³`; `c₄=−24b₄=−48A`, `c₆=−216b₆=−864B` | Holds |

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 covariants | GenusOneCurvesAndJacobians §1.7 | yes (new, this PR) | yes: g₄, g₆, covariance, Hessian relation | formulas match [8] p. 2 |
| §1.5 covariants | ArithmeticStatisticsPartI §0.3 binary quartic form | yes, main | yes | |
| §1.5 syzygy | GenusOneCurvesAndJacobians §1.7 | yes | yes: syzygy and `Res(g,g₆)=Δ³` | |
| §1.6 stabilizer (route aside) | GenusOneCurvesAndJacobians §§1.1, 3.6 | yes | yes: `[(det γ)⁻¹,0,γ]`; `S_Φ(K)/Z_n(K)≅E(K)[n]`, char ∉{2,3,5} | aside only |
| §1.7 primitive vectors | GenusOneCurvesAndJacobians §1.6 | yes | yes: PID, every m ≥ 2, prescribed column j | |
| §1.7 ternary cubic invariants | GenusOneCurvesAndJacobians §§1.3, 1.4 | yes | yes: Fisher normalisation, ten coordinates, `c_i∘π_n=c_i`, `π₃` | |
| §1.7 invariance | GenusOneCurvesAndJacobians §1.3 | yes | yes: `(det M)⁴`, `(det M)⁶` for every 3×3 M | |
| §1.7 projection | GenusOneCurvesAndJacobians §1.6; ArithmeticStatisticsPartI §0.3 | yes | yes: `F_U=f₂²+4f₁f₃`, `I=c₄`, `J=2c₆` | f₁, f₂, f₃ agree |
| §1.7 local integral | GenusOneCurvesAndJacobians §§1.1, 7.1, 7.2 | yes | yes: level law `ℓ(gΦ)=ℓ(Φ)+v(det g)`; soluble ⇒ level 0, any residue char | |
| §1.7 local integral | EllipticCurves Layer 4 | yes, main | yes: minimal equations over a DVR | not in contracts (C04) |
| §1.14 | GenusOneCurvesAndJacobians §§1.1, 3.6 | yes | yes: `Z_n`, `Stab_Φ/Z_n≅Aut(C,H)`, theta group | |
| §1.17 solubility | GenusOneCurvesAndJacobians §2.6 | yes | yes: `C_g≅E_{I,J}` iff soluble, char ≠ 2, 3 | |
| §1.17 covering image | GenusOneCurvesAndJacobians §§3.1, 3.4, 3.5 | yes | yes: equivariance with `β_{det g}`, `π_g(1:0:−1)=P`, coset | |
| Descent | GenusOneCurvesAndJacobians §§3.1, 3.6, 4.3, 4.5, 7.3 | yes | yes: det −1 elements, soluble/Selmer classes for char ∤ 6n, global minimisation n ≤ 5 | |

Downstream use: `covering_image_eq_μ_fibre`, 10 clauses: field of char ≠ 2, 3 → `NeZero 2`, `NeZero 3`; quartic → `Fin 5 → K` with `form`/`eval`; invariants → `invI`, `invJ`; nonsingular → `NeZero (4I³−J²)` with `curveIJ_isElliptic`; soluble → `IsSoluble` (§1.5); `C_g(K)` → triples with `(x,y)≠0`, `z²=g` (§1.17); `π_g` → `coveringX`, `coveringY`, O on `z=0` (G1 convention 9); `E_{I,J}(K)` → Mathlib `WeierstrassCurve.Affine.Point` of `curveIJ`; admissible point and `z(g)` → `irrationalCovariant`, `cubicInvariantAt` (§1.5); μ → Tau Ceti `WeierstrassCurve.Affine.μ`.

- Source locators checked against the text: [8] §1 p. 2 (covariants, syzygy), proof of Lemma 3 p. 3, Theorem 13 p. 10 and Remark (3) p. 11; [12] §4 opening p. 24, Theorem 4.1 and Remark 4.3 p. 26; [9] Lemma 3.2 p. 9, Theorem 3.4 p. 10, Theorem 3.8 p. 12. These are all the sampled targets that fall in the changed text (§§1.5, 1.6, 1.7, 1.14, 1.17); the other sampled sections are untouched by this change.
- Library declarations opened at the pin: Tau Ceti `WeierstrassCurve.Affine.μ` and `WeierstrassCurve.Affine.ker_μ_eq` (`MordellWeil/XSubT.lean`; field, `IsCharNeTwoNF`, `IsElliptic`).
- Cross-roadmap citations resolved: 14 rows above, all found with the content used. GenusOneCurvesAndJacobians at this head cites ArithmeticStatisticsPartII only as a consumer. EllipticCurves Layer 4 and ArithmeticStatisticsPartI §0.3 were read on main.
- Record kept: no heading or bold unit removed between `84200f8` and this head; two units and one heading added (§1.17). The API bullets dropped from §§1.5 and 1.7 repeat facts the items still state. Anchors linked by ArithmeticStatisticsPartVI (`#17-…`, `#114-…`, `#supporting-descent-…`) are unchanged.
- Elaboration: `lake env lean` on `Suggested.lean` gives ten `sorry` warnings (lines 174, 184, 195, 204, 215, 224, 233, 240, 264, 278) and nothing else. `#check @` of the four new declarations shows the binders of the README statement, and no section binder was lost. The syzygy for `sexticCovariant` and the curve equation for `coveringX`/`coveringY` were proved in Lean against this file's definitions. The new headline is not one-tactic padding.
- Automatic checks: all passed. The bare `import Mathlib` note is form only. Dependency check: `depcheck: 41 roadmaps, 143 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Overlaps: #4629 conflicts textually with this pull request in this README, and the pull request's merge-order paragraph says the second to merge rebases. #5417 merges cleanly. No cited id is dropped, and no id is defined only by an open revision.
- Copy check: an 8-gram comparison of every added line against [8], [12], [9] and [1] shared only the coefficient string of `g₄`, which the mathematics forces.

Overlap check: read ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI. GenusOneCurvesAndJacobians owns the genus-one models, the covariants `g₄`, `g₆`, the ternary cubic invariants and projection, the stabilizer schemes, the soluble and Selmer classes and minimisation, and this part keeps its items as corollaries citing it. The μ-fibre statement now has one owner, §1.17 here, which GenusOneCurvesAndJacobians no longer states. ArithmeticStatisticsPartI owns the binary quartic carrier and the twisted action. ArithmeticStatisticsPartIII and ArithmeticStatisticsPartVI consume §§1.7, 1.14 and the descent section and are unaffected.

Source independence: changed passages only; 15 passages compared with 4 sources ([8], [12], [9], [1]), none shared beyond the forced `g₄` coefficient formula; largest share [2], 39 of 184 bracketed locators; no layer added, removed or reordered, so contents not compared.

Research link: §§1.6 and 1.17 are the Cremona–Fisher dictionary between 2-coverings, binary quartics and the explicit 2-descent map ([8] Theorem 13 and Remark (3)). Bhargava–Shankar ([1] Theorems 3.2 and 3.5) use it to parametrise 2-Selmer elements and bound the average rank of elliptic curves over ℚ. This line rests on the README's statement of purpose and on [8] and ref-1 as read.

Scope: mainstream mathematics — number theory; the added §1.17 headline is Cremona–Fisher, J. Symbolic Comput. 44 (2009) 673–682 (Theorem 13, Remark (3)), venue checked on Crossref (DOI 10.1016/j.jsc.2008.09.004) and text read on an author's page; the roadmap's headlines rest on Bhargava–Shankar, Annals 181 (2015); no cited author is the pull request's author.

## Not verifiable

- The heads of #4629 and #5417 were not given as checkouts, so their own changes to this README were not read. The overlap report computed their mergeability.

## Source issues

- none

## For the human reviewers

- none
