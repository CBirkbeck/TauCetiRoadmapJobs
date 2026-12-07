# Review of EquivariantKhovanovHomology (pull request #3774 at 4dd166e)

**Verdict:** needs changes

**Summary.** Changes are needed, for three findings: §3.4 says the homotopy class of the action of `X` at a mark does not depend on the mark, which is false (across a crossing `X_p + X_q ≃ h`); §7.1 rests `s_max = s_min + 2` in Bar-Natan's theory on Rasmussen's argument, which uses the grading modulo 4 of Lee's theory and is unavailable in characteristic two; and §1.6 states again, as its own, the split idempotents that EquivariantGlNLinkHomology §§1.3–1.4 states for the same algebra. The three findings of the previous review are repaired, and every other formula and Check I recomputed is correct. There are three small corrections and two format notes, none blocking. The human reviewers decide whether three planned proofs of the Milnor conjecture are wanted.

## R01 (P2) — §3.4 says the action of `X` at a mark is independent of the mark up to homotopy; across a crossing it changes to `h − X`

An implementer is asked to prove a false statement, and a consumer of the `A`-module structure (the connected sum of the same bullet, KhovanovArcAlgebras) would use the wrong action. The connected-sum bullet of §3.4 (lines 567–569) reads: "the action of `X` at a mark is a chain map, its homotopy class is independent of the mark within a component".

For any `A_{h,t}`, `Δ(ab) = (a ⊗ b)·Δ(1)`, so `Δ∘m = X⊗1 + 1⊗X − h` on `A ⊗ A`. Hence for marks `p`, `q` on the two sides of a crossing the reverse-saddle homotopy gives `X_p + X_q − h = dH + Hd`, that is `X_q ≃ h − X_p`, and not `X_q ≃ X_p`. The positive kink of this README's own §2.3 shows the difference on homology. With `a = X⊗1 − 1⊗X` and `b = X⊗X − hX⊗1 − t·1⊗1` the basis of `ker m`, the mark on the first circle gives `X_p·a = −b` and the mark on the second gives `X_q·a = b + h·a`. These are equal only if `2b + ha = 0`, which fails over `ℤ` already at `h = t = 0`. KhovanovHomology §5.9 on main states exactly this for the dual numbers: `X_p + X_q = dH + Hd`, with a Check that `X_p − X_q` is not null-homotopic unless `2 = 0`. §3.4 here cites §§5.7 and 5.10–5.11 but not §5.9.

The repair is to replace the clause by the true statement: for marks separated by one crossing, `X_p + X_q − h` is null-homotopic (from `Δm = X⊗1 + 1⊗X − h`; KhovanovHomology §5.9 at `h = 0`), so the action depends on the mark through the conjugation `X ↦ h − X`, which exchanges `α` and `β`. Add §5.9 to the *Needs:* line.

## R02 (P2) — In characteristic two, §7.1's `s_max = s_min + 2` is not supported by the source it cites, and no route is given

"Rasmussen's invariant over every field, including fields of characteristic two" is what the summary says is particular to this roadmap, and the mirror formula of §7.3 and `s^F = δ(D)` in §7.6 both use `s_max = s_min + 2`. §7.1 (lines 840–843) cites for it, and for the filtration degrees of `[s_o] ± [s_ō]`, "Rasmussen, §3, Proposition 3.3, Lemma 3.5 and Corollary 3.6, in Bar-Natan's theory".

Rasmussen obtains `s_max ≠ s_min` (Corollary 3.7) and the degree of `s_o` (Corollary 3.6) from Lemma 3.5, the splitting of Lee's complex by quantum degree modulo 4, which holds because Lee's differential raises the quantum degree by `0` or `4` (rasmussen2010 lines 266–293). §6.1 here says the jumps are `0`, `2` and `4`, and only `0` and `4` when `h = 0`. A split separable pair has `h² + 4t = (α − β)²` a unit, so in characteristic two `h ≠ 0` and the splitting modulo 4 does not exist. The independence bullet cannot import the result either, since Mackaay–Turner–Vaz's Proposition 3.1 assumes characteristic different from two, and they define `s` as the mean of `s_min` and `s_max` without proving the gap. Lipshitz and Sarkar say this in so many words and supply the argument (*A refinement of Rasmussen's s-invariant*, arXiv:1206.3532v2, Proposition 2.6; its text, lines 282–313).

The statement is true, so the repair is a route and a locator. In characteristic two the change of variable `X ↦ X + 1` of §1.3 (`a = 1` sends `A_{1,0}` to `A_{−1,0} = A_{1,0}`) is a filtered involution of `C(D; A_{1,0})`. It exchanges `e_α = X` and `e_β = 1 − X`, hence `[s_o]` and `[s_ō]`, and it induces the identity on the associated graded complex. So `[s_o]` and `[s_ō]` have the same filtration degree, which is then `s_min`, and a cycle `z` of degree `s_min` representing `s_o` has `z + I(z)` of degree at least `s_min + 2`. The bound `s_max ≤ s_min + 2` follows from the action of `X` at a mark, which is filtered of degree `−2` and sends `s_o + s_ō` to one of the two generators. Cite Lipshitz–Sarkar, Proposition 2.6, for characteristic two, and keep Rasmussen with the independence bullet for the other characteristics.

## R03 (P2) — §1.6 states the split idempotents of `A_{h,t}` as its own target, although EquivariantGlNLinkHomology §§1.3–1.4 states them for the same algebra

Two owners of one object give two proofs and leave a consumer unsure which to cite. §1.6 (lines 311–323) asks to prove that `e_α`, `e_β` are orthogonal idempotents with `Xe_α = αe_α`, that `A_{h,t} ≅ R × R` by Mathlib's `Ideal.quotientInfRingEquivPiQuotient`, and that `ε(e_α) = (α − β)⁻¹`. Its *Needs:* line names §1.1 and Mathlib only. Scope and ownership (lines 992 and 1037–1039) lists "the split separable case" among what Layer 1 owns and adds.

EquivariantGlNLinkHomology, which this README names as a supplier, states the same in its §1.3 for every `N` (pull request #3924, `TauCetiRoadmap/EquivariantGlNLinkHomology/README.md` lines 178–209): the evaluation isomorphism `R[x]/(P) ≅ R^Σ`, the Lagrange idempotents with `x e_λ = λe_λ` and `ε(e_λ) = ∏(λ − μ)⁻¹`, their compatibility with comultiplication, by the same Mathlib theorem. Its Check gives `e_α = (x − β)/(α − β)` and `ε(e_α) = (α − β)⁻¹` at `N = 2`, and its §1.4 (line 214) records the rank-two case, adding that nothing at `N = 2` is constructed separately. Through the identification of §1.1 here, that is the algebra of §1.6.

The repair follows what §1.3 here already does for the changes of variable: cite EquivariantGlNLinkHomology §§1.3–1.4 for the isomorphism, the idempotents and their traces, transported through §1.1, and keep as this roadmap's own what is not there, namely the explicit `Δ(e_α) = (α − β)·e_α⊗e_α` and `m(e_α⊗e_β) = 0` on the `AdjoinRoot` carrier. Add §§1.3–1.4 to the *Needs:* line and to the supplier contract, and drop "the split separable case" from the two ownership lists.

## C01 — Lee's paper has no Definition 4.1

§1.3 (line 248) and the reference list (line 1185) cite "the differential `Φ + d` of Definition 4.1". In arXiv:math/0210213v3 the map `Φ` is defined in subsection 4.1, whose title is "Definition (on chain level)"; there is no numbered definition. Write "§4.1".

## C02 — The colouring rule of §5.2 is not defined for the arcs of a tangle, and the bijection with orientations is Proposition 1.3

§5.2 (lines 657–660) colours the oriented smoothing of a tangle "by the checkerboard rule of §5.3", but the rule of §5.3 counts the circles that separate a circle from infinity and its sense of rotation, neither of which an arc has. The citation is to Bar-Natan–Morrison's Theorem 1.2, which is indexed by alternately coloured smoothings; the correspondence with orientations is their Proposition 1.3, proved in their §5 by giving each oriented arc the checkerboard colour of the region on its right. State that rule in §5.2, say that it agrees with §5.3 on closed diagrams, and add Proposition 1.3 to the citation.

## C03 — §7.5 deduces the Milnor conjecture from the slice-torus bounds again; GlNLinkHomologyFunctoriality §9.3 states that deduction for every such invariant

§7.5 (lines 934–941) goes from `s^F(T(p, q)) = (p − 1)(q − 1)` and the slice-genus bound to `g_s(T(p, q))` through GeometricTopology §§4.3 and 6.1. GlNLinkHomologyFunctoriality §9.3, already cited in the same paragraph, proves that step once for every real-valued invariant with these bounds (`sliceGenus_torusKnot_of_isSliceTorusBound` in its `Suggested.lean`). Would it be simpler to say that §7.5 shows `s^F` has the slice-torus bounds and applies that statement? The target `sliceGenus_torusKnot` stays as it is.

## N01 — The *Needs:* line of §7.1 omits sections its bullets use

The independence bullet uses the change of variable, the rescaling and the scalar twist (§§1.3, 1.4, 2.6, named in the bullet itself), and the route of R02 uses the action at a mark (§3.4). Line 865 lists §§5.3, 6.1 and 6.4 only.

## N02 — "an `c`-component link"

Line 24 of the summary: "a `c`-component link".

## Questions for the author

- §5.3 gives a circle the colour `α` when `nest(c) + ccw(c)` is odd and cites Rasmussen §2.4, who labels a circle `a` when that sum is even; in Lee's theory `a = 1 + X` is a multiple of the idempotent of the root `+1`. Is the reversal intended? It exchanges `s_o` and `s_ō` and changes no stated result. I could not settle it because the README does not say which root plays Rasmussen's `a`. (Asked in the previous review; the text is unchanged.)

## Verified sound

Previous findings at 91199df: R01 (sorry'd data) repaired, the file now has two definitions with real bodies and three theorems; R02 (Foams' rank-two algebra planned again) repaired, §1.1 "Equip `A_{h,t}` with the Frobenius coalgebra that Foams §0.8 reconstructs" and the coefficient change of `A_(1,2)`; R03 repaired, §4.2 "Those with `χ > 0` act by zero … `ℤ[h, t]` being zero in positive degrees". C01 repaired except Lee's "Definition 4.1" (C01 above); C02 repaired (§7.6 runs the induction over `R`); C03–C04 moot, the declarations are gone; C05 moot, the supplier is now GlNLinkHomologyFunctoriality and §§5.2, 7.1 consume it; N01–N03 repaired.

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 1.1 Frobenius structure (sample) | dual basis; Foams §2.11 at `N=2, a=1, σ=1` | Gram `[[0,1],[1,h]]`, det `−1`; dual `(X−h, 1)`; Foams gives `(x−e₁, 1)`, `ε(x)=σ` | holds; Khovanov (5), Prop. 5 match |
| 1.2 universal pair (sample) | `ε(1)=0, ε(x)=u` | Gram `[[0,u],[u,uh]]`, det `−u²`; Khovanov Prop. 4 gives unique `h′, t′` | holds |
| 1.3 change of variable | `Y = X − a`; `a = h/2`; char 2, `a = 1` | `Y² = (h−2a)Y + t+ha−a²`; `A_{0,t+h²/4}`; `A_{1,0} → A_{−1,0}` | holds |
| 1.4 twisting (sample) | `y = 1 − cX` over `ℤ[c]` | `ε_y(1) = −c`, `Δ_y(1) = 1⊗X+X⊗1+cX⊗X`; Khovanov 2000 (13)–(15) identical | holds |
| 1.5 gradings (sample) | `m, Δ, η, ε` on `A` and on `A⟨1⟩` | `0, −2, 0, +2`; `−1, −1, +1, +1`; `t·1⊗1`: `−4+2 = −2` | holds |
| 1.6 split case (sample) | Bar-Natan `α=1, β=0`; general | `Δ(e_α) = e_α⊗(X−β) = (α−β)e_α⊗e_α`; `Δ(1−X) = −(1−X)⊗(1−X)` | true; ownership R03 |
| 1.7 local relations | `g = 0..3`; copairing | `0, 2, 0, 2(h²+4t)`; both sides `ΣXᵢ − 2h` | holds |
| 2.3 positive kink | kernel of `m` | `a+dt = 0`, `b+c+dh = 0`; rank 2 | holds |
| 2.4 quantum grading (sample) | unknot; Tau Ceti Euler theorem | `(q+q⁻¹)/((1−q⁻²)(1−q⁻⁴))`; pin states `(T+T⁻¹)·J(−T)` for `0 < componentCount` | holds |
| 2.6 twists (sample) | split edge `S → T`; count of splits | `u^{s(S)+1}u⁻¹ = u^{s(S)}`; `s = (|S|+c(S)−c(∅))/2` | holds |
| 3.4 mirror duality (sample) | trace-pairing map `A → A*` | `(ε⊗ε)((b⊗c)Δ(a)) = ε(abc)`: `m* ↔ Δ`; `X ↦ 1* + hX*` degree `−1` | holds |
| 3.4 action at a mark (sample) | positive kink, two marks | `X_p a = −b`, `X_q a = b + ha`; sum `h·a` | R01 |
| 3.4 connected sum shift | unknot # unknot | `A⟨1⟩⊗_A A⟨1⟩ = A⟨2⟩`, shifted `⟨−1⟩` gives `A⟨1⟩` | holds |
| 4.2 projective functor (sample) | `S²`, torus, genus 3 | `ε(1)=0`; `±2`; `±2(h²+4t)`, degree `−4` | holds |
| 5.1 coloured saddles | `mΔ(e_α)`, `mΔ(e_β)` | `(2α−h)e_α = (α−β)e_α`; `−(α−β)e_β` | holds |
| 5.2 degeneration (sample) | positive Hopf | ranks `4,4,4`, 4 survive, 8 cancelled; degrees `0,0,2,2` | holds; C02 |
| 5.3 Lee's theorem | Hopf, one component reversed; pairs `(S, λ)` | all-1 state, degree `2 − 0 = 2 = 2·lk`; `2^k` orientations per state, `2^k` colourings | holds |
| 5.3 against supplier | EquivariantGlNLinkHomology §5.3 | degree `Σ_{c(i)≠c(j)} 2·lk(K_i,K_j)` = `2·lk(E, L∖E)` | consistent |
| 6.1 filtration (sample) | `m(X⊗X)`, `Δ(1)`, `Δ(X)` | jumps `+2` (`h`), `+4` (`t`), else `0` | holds |
| 6.2 spectral sequence (sample) | trefoil over `ℚ`, over `F₂` | `(2,5)→(3,9)`; `(2,5)→(3,7)`, `(2,7)→(3,9)`; `d_r = 0` for odd `r` | holds; Turner 3.2, Rasmussen 2.1 |
| 6.3 bounds (sample) | empty code; knot; Hopf | `1 ≤ 1` at `i=0`; `2` at `i=0`; `2, 2` at `i = 0, 2` vs `Kh` ranks `2, 2` | holds |
| 6.4 graded structure | char 2, `X² = t` | `X ↦ X+√t` gives dual numbers: free rank `dim Kh ≥ 2^c`, as the text says | holds |
| 7.1 definition (sample) | unknot; char 2 | `s_min=−1, s_max=1`; mod-4 splitting needs `h=0`, impossible in char 2 | R02 |
| 7.3 mirror | dual filtration | `s_min(mK) = −s_max(K)`, so `s(mK) = −s_min(K) − 2 + 1 = −s(K)` | holds given R02 |
| 7.4 cobordism bound | granny, square | `|4 − 0| ≤ 2·2`; `2 − 2 = 0` | holds |
| 7.5 positive formula | trefoil, `T(2,5)`, `T(3,4)`; Bar-Natan generators | `2, 4, 6`; lowest term of `e_α, e_β` is `X`: degree `n − O` | holds |
| 7.6 alternating (sample) | both corners; trefoil; figure-eight | all-`A`: `j−2i = n₊−s_A = δ−1`; all-`B`: `s_B−n₋ = δ+1`; `δ = 2`, `0` | holds; Lee 3.6, 3.12–3.13 |
| `twiceLinkingNumber` | Hopf, `E` = one component; knot | `1 + 1 = 2`; `0` for both `E` | matches Conventions 8 |
| `card_le_rank_khovanovHomology` | `i` with no `E`; empty code | `0 ≤ …`; `1 ≤ 1` | true; not closed by `simp` |
| `two_le_rank_khovanovHomology_zero` | crossing-free circle | `Kh⁰ = A`, rank `2` | true; not closed by `simp` |
| `sliceGenus_torusKnot` | `(2,3)`, `(3,4)` | `1`, `3`; `(p−1)(q−1)` even for coprime `p, q` | true; not closed by `omega` |

- Downstream use: Lee's theorem (summary; SkeinLasagnaModules consumes §5.3), 8 clauses: ring → Mathlib; split roots → Conventions 6; planar code → Tau Ceti `OrientedPDCode`, `PDCode.IsPlanar`; complex → §2.3; homology → Mathlib; orientations → Tau Ceti `OrientedPDCode.Component`; `lk` → Conventions 8, KhovanovHomology §5.5; `[s_o]` → §5.3 with KhovanovHomology §§8.2–8.3. Not statable in Lean: the complex is absent at the pin, as the docstring says.
- Downstream use: the cobordism inequality (GeometricTopologyPartII consumes §7.4), 7 clauses: field → Mathlib; knots → Tau Ceti `SmoothCircleEmbedding (𝓡 3)`; `s^F` → §§7.1–7.2 (uses `s_min` only); `cobordismDistance` → Tau Ceti; movie → KhovanovHomology §§7.1, 7.5; filtered movie maps → §§4.1, 6.1; generators → §5.4.
- Downstream use: the Milnor conjecture (`sliceGenus_torusKnot`), 4 clauses: `torusKnot`, `sliceGenus` → Tau Ceti; `s^F(T(p,q))` → §7.5; upper bound → GeometricTopology §§4.3, 4.11, 6.1; lower bound → §7.4.
- Source locators checked against the text: Rasmussen 19, Lee 10, Khovanov (*Frobenius extensions*) 7, Bar-Natan–Morrison 4 (read in arXiv v4), Mackaay–Turner–Vaz 3, Turner 2, Khovanov 2000 2, Bar-Natan 2, Lewark–Lobb 1, Lewark 1; Lipshitz–Sarkar Proposition 2.6 read for R02.
- Library declarations opened at the pins: all 47 names of the Tau Ceti supplier list located; read in full `OrientedPDCode.crossingSign` and `orientation_crossing_of_add_two_eq` (KnotTheory/PDCode/Basic.lean), `Component`, `componentOfOutgoing` (PDCode/Oriented/Component.lean), `PDCode.componentCount` (PDCode/Components.lean), `khovanovHomology`, `khovanovEulerChar_eq_mul_eval₂_jonesPolynomial` (Khovanov/EulerCharacteristic.lean); Mathlib `AdjoinRoot.powerBasis'`, `Ideal.quotientInfRingEquivPiQuotient`.
- Cross-roadmap citations resolved: KhovanovHomology (every cited section, §§5.4–5.11 read), Foams §§0.8, 1.3, 1.4, 2.11, 2.12, 4.2, SpectralSequencesAndConvergence §§3.4, 5.1, 5.3, GeometricTopology §§4.3, 4.11, 6.1, 6.3 and its scope, CombinatorialHeegaardFloer §§3.7, 3.10, on main; EquivariantGlNLinkHomology Conventions 2, §§1.1–1.4, 5.2–5.3, 6.2, 7.1 and GlNLinkHomologyFunctoriality §§7.1, 9.1–9.4 at their open heads. Neither names this roadmap as a supplier.
- Overlap check: read EquivariantGlNLinkHomology, GlNLinkHomologyFunctoriality, KhovanovHomology, Foams, GeometricTopology, AnnularKhovanovHomology, KhovanovArcAlgebras. The split idempotents of the rank-two algebra are EquivariantGlNLinkHomology's (§§1.3–1.4; R03). The rank-two Frobenius structure is Foams' (§§0.8, 2.11), cited. `s_N` and `s₂ = s` are GlNLinkHomologyFunctoriality's (§§9.3–9.4), cited; its scope leaves `s^F` over every field here. The Milnor conjecture has three planned proofs (for the human reviewers). The others consume this roadmap or share nothing.
- Dependency check: `NOT IN ORDER: EquivariantKhovanovHomology (insert it after its last supplier)`; `depcheck: 50 roadmaps, 247 edges, 1 problem(s)`. No UPWARD or CYCLE line; the placement is the board's.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with three `sorry` warnings and nothing else. `#check @` of the five declarations compared with the README: no binder lost, generality equal. One-tactic probe (`rfl`, `simp`, `infer_instance`, `omega`) closes none of the three theorems.
- Source independence: 15 passages compared with 9 sources, none shared beyond formulas and standard names; largest share rasmussen2010, 19 of about 53 locators; contents compared with rasmussen2010 §§2–6: independent (only the order within Layer 7 resembles its §§3–5, and the *Needs:* lines of §§7.3–7.5 force it).
- Research link: Layer 7 is Rasmussen's `s` (Rasmussen 2010) on Lee's deformation (Lee 2005), by Bar-Natan–Morrison's proof (2006) over Khovanov's rank-two Frobenius extensions (2006); it reproves Kronheimer–Mrowka (1993) and feeds Piccirillo's Conway-knot argument (2020) and the `sl(N)` invariants of Lewark–Lobb (2016). Rests on the README and the sources read.

## Not verifiable

- The published versions of Rasmussen (Invent. Math. 2010), Lee (Adv. Math. 2005), Khovanov (Fund. Math. 2006) and Bar-Natan–Morrison (arXiv v3, which the README names): only the arXiv texts were read, Bar-Natan–Morrison in v4.
- Kronheimer–Mrowka (recorded as uncertified) and Piccirillo's Proposition 1.4 and Theorem 1.5: not opened, outside the sample and cited only for attribution and scope.
- The merge order does not list this roadmap; the dependency check places it after its last supplier, which is not a defect of the pull request.

## Source issues

- **Misprint** in khovanov2006frob at the paragraph after Corollary 1, p. 4: the source says `(1 + cX)(1 − cX) = 0` in `A₂`; it should be `= 1`, since `X² = 0` there; affects nothing.
- **Error** in mtv2007 at Proposition 3.2 and Theorem 4.2: the source claims that the Rasmussen invariants over `ℚ` and over `F_p` agree; the proof of Proposition 3.2 fails and the equality is open; affects nothing; corrected in print at the erratum on p. 1 of arXiv v2 (2012).

## For the human reviewers

- Three roadmaps plan a proof of the slice-genus Milnor conjecture: CombinatorialHeegaardFloer §3.10 on main (through `τ`), GlNLinkHomologyFunctoriality §9.3 (through `s_N`) and §7.5 here with `sliceGenus_torusKnot` in `Suggested.lean`. README lines 62–64 call this deliberate.
- The source with the largest share of locators (rasmussen2010) was checked in its arXiv version only; the published text is paywalled.
