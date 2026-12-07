# Review of EquivariantKhovanovHomology (pull request #3774 at f1c32b5)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the three findings of the previous review (the mark slide of §3.4, the gap `s_max = s_min + 2` in characteristic two, the split idempotents of §1.6), and every formula, Check and locator I recomputed or opened is correct. There are two small corrections and three format notes, none blocking. The human reviewers decide whether three planned proofs of the Milnor conjecture are wanted.

## C01 — The canonical colouring of §§5.2–5.3 is the one of the two sources it cites with the colours exchanged

A reader who compares §5.3 with Rasmussen, or §5.2 with Bar-Natan–Morrison, finds the opposite rule and cannot tell whether it is a slip. §5.3 (line 699) gives a circle the colour `α` "exactly when `nest(c) + ccw(c)` is odd" and cites Rasmussen §2.4; §5.2 (lines 671–673) gives the unbounded region the colour `α` and cites Bar-Natan–Morrison, Proposition 1.3, "by this rule".

Rasmussen labels a circle `a` when that sum is even, with `a = v₋ + v₊ = X + 1` (rasmussen2010 lines 171, 190–194); with §1.6's `α = 1`, `β = −1` for Lee's theory, `a` is a multiple of `e_α`. Bar-Natan–Morrison colour the outer region green, `g = (1 − b)/2`, which is `e_β` (barnatanmorrison2006 lines 245, 356–357). The two sources agree with each other, and §§5.2 and 5.3 agree with each other (a counterclockwise outermost circle gets `α` by both), so the README's rule is theirs with `α` and `β` exchanged: its `s_o` is their `s_ō`. No stated result changes, since every statement is symmetric under the exchange. Either say in §5.3 that the rule is Rasmussen's with the two colours exchanged, or give `α` to the even circles and to the region opposite the unbounded one.

## C02 — "The linking numbers `lk(E, L ∖ E)` are determined by Lee homology" does not say what is determined

In §6.3 (lines 806–807) an implementer cannot tell which statement to prove. The ranks of Lee homology by cochain degree give the number of sets `E` with `2·lk(E, L ∖ E) = i` for each `i` (§5.3), that is, the multiset of the numbers `lk(E, L ∖ E)`; they do not say which `E` has which value. For two components this is `lk(K₁, K₂)`. Would "the multiset of the numbers `lk(E, L ∖ E)`, `E` ranging over the sets of components, is determined by the ranks of the homology in each cochain degree" be the statement meant?

## N01 — A stray apostrophe in the first page of §6.2

Line 778: `Khⁱ'ᵖ(D; k)` should read `Kh^{i,p}(D; k)`.

## N02 — The reference list omits Rasmussen's Corollary 3.7

§7.1 (line 863) cites "Corollaries 3.6–3.7"; the entry for Rasmussen (line 1243) lists "Corollaries 1, 3.6".

## N03 — "whose route … the roadmap follows" in the docstring of `sliceGenus_torusKnot`

A roadmap names its route and its inputs and does not say that it follows a source. "whose route through Rasmussen's invariant is the one of README §7.5" would say the same.

## Verified sound

Previous findings at 4dd166e. R01 (mark slide): repaired, §3.4 now reads "`X_p + X_q − h = dH + Hd` … so the slide replaces the action of `X` by that of `h − X`", with the kink Check and KhovanovHomology §5.9 in the *Needs:* line. R02 (characteristic two): repaired, §7.1 gives the involution `X ↦ X + 1` and the action at a mark and cites Lipshitz–Sarkar, Proposition 2.6, which I read (lipshitzsarkar2014 lines 282–313). R03 (split idempotents): repaired, §1.6 reads "are the case `N = 2` of EquivariantGlNLinkHomology §1.3 (recorded in its §1.4)" and keeps only the comultiplication of the idempotents; ownership lists and supplier contract changed to match. C01 of that review (Lee's "Definition 4.1") was mistaken: the definition exists, in §4.3.1 (lee2005 line 842), and defines the homology of `Φ + d`; the README is right and needs no change. C02 repaired (§5.2 states the region-on-the-right rule and cites Proposition 1.3; see C01 above for the colours). C03 repaired (§7.5 applies GlNLinkHomologyFunctoriality §9.3's deduction). N01, N02 repaired. Its question on the parity of §5.3 is settled as C01 above.

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 1.4 Twisting (sample) | `y = 1 − cX` in `A_{0,0}` over `ℤ[c]`; scalar `u` | `ε_y(1) = −c`, `ε_y(X) = 1`, `Δ_y(1) = 1⊗X + X⊗1 + cX⊗X`, dual basis `X, cX+1`; `ε_u = uε` | holds; Khovanov 2000 (13)–(15) identical |
| 1.5 Gradings (sample) | `m, Δ, η, ε` on `A`, on `A⟨1⟩`; `Δ(X)` | `0, −2, 0, +2`; `−1, −1, +1, +1`; `t·1⊗1`: `−4 + 2 = −2 = deg X⊗X` | holds |
| 1.6 Split case (sample) | general roots; Bar-Natan `(1, 0)` | `(e_α⊗e_α)Δ(1) = (2α − h)e_α⊗e_α = (α−β)e_α⊗e_α`; `Δ(1−X) = −(1−X)⊗(1−X)` | holds; supplier §§1.3–1.4 read |
| 1.7 Local relations (sample) | `g = 0..3`; copairing; undecorated `F₂[x]/(x⁴)` | `0, 2, 0, 2(h²+4t)`; both sides `ΣXᵢ − 2h`; iff needs the decorated surfaces the text names | holds |
| 2.2 Edge maps (sample) | `mΔ(1)`, `mΔ(X)`, `m(X⊗X)` | `2X − h`; `X² + t = hX + 2t`; `hX + t` | holds |
| 2.3 Complex (sample) | positive kink | kernel of `m`: `a + dt = 0`, `b + c + dh = 0`; basis as stated; rank 2 | holds |
| 2.5 Ordinary theory (sample) | `h = t = 0` | `A_{0,0} = R[X]/(X²)`, `ε(X) = 1`: the dual numbers with Tau Ceti's trace | holds |
| 2.6 Twists (sample) | split edge, merge edge | `u^{s(S)+1}·u⁻¹Δ = u^{s(S)}Δ`; merge keeps `s`; map goes from the twisted complex | holds |
| 3.2 Local category (sample) | closure to empty boundary | Foams §§2.12, 4.2 and KhovanovHomology §§1.8, 2.7 exist with the cited content | resolves |
| 3.3 Invariance (sample) | kink degrees | `0 + 1 = 1`, `−2 + 1 = −1`: degrees of `1`, `X` in `A⟨1⟩` | holds; Khovanov Prop. 6 read |
| 3.4 Mark slide (R01) | kink, marks on each circle | `X_p a = −b`, `X_q a = b + ha`; sum `ha`; difference `−2b − ha ≠ 0` | holds |
| 3.4 Mirror duality | `φ(a) = ε(a·)` | `m*φ = (φ⊗φ)Δ`; `φ(1) = X*`, `φ(X) = 1* + hX*`: filtered both ways | holds |
| 4.1 Movies (sample) | birth–death; torus; saddle | `ε(1) = 0`; `ε(θ) = 2`, `χ = 0`; `Δ` of degree `−1` | holds |
| 4.2 Projective functor (sample) | genus 0, 1, 3 | `0`; `±2`; `±2(h²+4t)`, degree `−4`; `χ > 0` lands in degree `> 0`, zero | holds |
| 5.2–5.3 Colouring (C01) | ccw outer circle; nested ccw; crossing | `α`, `β` by both rules; arcs at a crossing see regions of opposite colours | consistent; opposite to sources |
| 5.3 Lee's theorem (headline) | orientation reversing `E`; Hopf | degree `n₋(o′) − n₋(o)` = signed count between `E`, `Eᶜ` `= 2·lk`; Hopf `2` | holds; Lee 4.3, Turner 3.1 |
| 6.1 Filtration | `m(X⊗X)`, `Δ(1)`, `Δ(X)` | jumps `2` (`h`), `4` (`t`), `0` otherwise | holds |
| 6.2 Spectral sequence (sample) | trefoil over `ℚ`, `F₂` | `(2,5)→(3,9)` by `d₄`; `(2,5)→(3,7)`, `(2,7)→(3,9)` by `d₂`; `E₁ = H(gr)` | holds; Rasmussen 2.1, Turner 3.2 |
| 6.3 Bounds (headline, C02) | constant `E`; Euler characteristic | `twiceLinkingNumber` of constant `E` is `0` (proved by `simp`); `χ(1) = 2^c` total only | holds |
| 6.4 Graded structure | trefoil over `F₂[h]` | `dx = h·y`, degrees `5 = 7 − 2`: torsion `F₂[h]/(h)` at `7`, `9` | holds |
| 7.1 Definition (R02) | char 2; unknot | `I(X) = 1 − X`; `I − id` raises degree by `2`; `X·(s_o + s_ō) = s_o`; `−1, 1, s = 0` | holds; Lipshitz–Sarkar 2.6 |
| 7.1 Independence | `Y = X − β`; `c = 1/(α−β)`; char ≠ 2 to Lee | `Y² = (α−β)Y`; `A_{1,0}`; `A_{1,0} → A_{0,1/4} → A_{0,1}` with twist `2` | holds |
| 7.3 Mirror, additivity | dual filtration; unknot # unknot | `−s_max + 1 = −s`; `X ⊗_A X = X` of degree `−1`: `−1 = −1 − 1 + 1` | holds |
| 7.4 Cobordism inequality (headline) | granny, square | `4`, `g_s ≥ 2`; `2 − 2 = 0` | holds; Rasmussen 4.1, §4.4 |
| 7.5 Positive knots (sample) | `σ₁³`, `T(2,5)`, `T(3,4)`; closure of `(σ₁⋯σ_{p−1})^q`; `p = 1` | `2, 4, 6`; `(p−1)q − p + 1 = (p−1)(q−1)`; `0` | holds; Rasmussen §5.2 |
| 7.6 Alternating (sample) | both corners; trefoil; figure-eight; over `ℤ` | `n₊ − s_A = δ − 1`; `s_B − n₋ = δ + 1`; `{1,3}`; `{−1,1}`; `ℤ/2` at `(3,7)` on `δ − 1` | holds; Lee 3.6, 3.12–3.13 |
| `sliceGenus_torusKnot` (headline) | `(2,3)`, `(3,4)`; parity | `1`, `3`; coprime `p, q` makes `(p−1)(q−1)` even | true; no tactic closes it |
| `card_le_rank_khovanovHomology`, `two_le_rank_khovanovHomology_zero` | `i` with no `E`; crossing-free circle | `0 ≤ …`; `Kh⁰ = A`, rank `2` | true; no tactic closes them |

- Downstream use: Lee's theorem (summary; SkeinLasagnaModules consumes §§5.3–5.4), 8 clauses: ring → Mathlib; split roots → Conventions 6; planar code → Tau Ceti `OrientedPDCode`, `PDCode.IsPlanar`; complex → §2.3; homology → Mathlib; orientations → Tau Ceti `OrientedPDCode.Component`; `lk` → Conventions 8, `twiceLinkingNumber`; `[s_o]` → §5.3. Not statable in Lean: the complex is absent at the pin, as the docstring says.
- Downstream use: the cobordism inequality (GeometricTopologyPartII §12.3 consumes §§7.4–7.5), 7 clauses: field → Mathlib; knots → Tau Ceti `SmoothCircleEmbedding (𝓡 3)`; `s^F` → §§7.1–7.2; `cobordismDistance` → Tau Ceti; movie → KhovanovHomology §§7.1, 7.5; filtered movie maps → §§4.1, 6.1; generators → §5.4.
- Downstream use: the Milnor conjecture (`sliceGenus_torusKnot`), 4 clauses: `torusKnot`, `sliceGenus` → Tau Ceti; `s^F(T(p, q))` → §7.5 with GeometricTopology §4.11; slice-torus bounds → §§7.2, 7.4; deduction → GlNLinkHomologyFunctoriality §9.3 (`sliceGenus_torusKnot_of_isSliceTorusBound` at its head).
- Source locators checked against the text: 56 (Rasmussen 19, Lee 11, Khovanov *Frobenius extensions* 7, Bar-Natan–Morrison 5, Mackaay–Turner–Vaz 4, Khovanov 2000 3, Turner 2, Bar-Natan 2, Piccirillo 2, Lipshitz–Sarkar 1).
- Library declarations opened at the pins: all names of the Tau Ceti supplier list located by file; read `OrientedPDCode.crossingSign`, `orientation_crossing_of_add_two_eq` (KnotTheory/PDCode/Basic.lean), `Component`, `componentOfOutgoing` (KnotTheory/PDCode/Oriented/Component.lean). The pin has no proof of the slice genus of torus knots and no alternating-diagram predicate.
- Cross-roadmap citations resolved: KhovanovHomology (every cited section exists; §§2.7, 5.7, 5.9, 5.11 read), Foams §§0.8, 2.11 read and §§1.3, 1.4, 2.12, 4.2 located, SpectralSequencesAndConvergence §§3.4, 5.1, 5.3, GeometricTopology §§4.3, 4.11, 6.1, 6.3, CombinatorialHeegaardFloer §§3.7, 3.10, on main; EquivariantGlNLinkHomology Conventions 2, §§1.1–1.4, 5.1–5.3, 6.2, 7.1 and GlNLinkHomologyFunctoriality §§7.1, 9.3–9.4 at their open heads. Neither lists this roadmap in a *Needs:* line.
- Overlap check: read EquivariantGlNLinkHomology, GlNLinkHomologyFunctoriality, KhovanovHomology, Foams, GeometricTopology, AnnularKhovanovHomology, KhovanovArcAlgebras. Split idempotents of the rank-two algebra: EquivariantGlNLinkHomology (§§1.3–1.4), cited. Rank-two Frobenius structure: Foams (§§0.8, 2.11), cited. `s_N`, `s₂ = s` and the slice-torus deduction: GlNLinkHomologyFunctoriality (§§9.3–9.4), cited; `s^F` over every field: here. The others consume this roadmap or share nothing.
- Dependency check: `depcheck: 47 roadmaps, 208 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Automatic checks: all passed. Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings and nothing else. `#check @` of the five declarations compared with the README: no binder lost, generality equal. The one-tactic probe (`simp`, `rfl`, `omega`, `infer_instance`, `exact?`) closes none of the three theorems.
- Source independence: 12 passages compared with 6 sources, none shared beyond formulas and standard names; largest share rasmussen2010, 19 of 56 locators; contents compared with rasmussen2010 §§2–6: independent (only the order within Layer 7 resembles its §§3–5, and the *Needs:* lines of §§7.2–7.5 force it).
- Research link: Layer 7 is Rasmussen's `s` (Rasmussen 2010) on Lee's deformation (Lee 2005), by Bar-Natan–Morrison's proof (2006) over Khovanov's rank-two Frobenius extensions (2006), in characteristic two after Lipshitz–Sarkar (2014); it reproves Kronheimer–Mrowka (1993) and feeds Piccirillo's Conway-knot argument (2020). Rests on the README and the sources read.

## Not verifiable

- Lewark–Lobb, Theorem 1.2, and Lewark, Proposition 2.6 (§7.1, the comparison with `s₂`): not in the texts available to this review; not opened.
- Kronheimer–Mrowka: recorded as uncertified, cited for attribution only.
- The published versions of Rasmussen, Lee, Khovanov and Bar-Natan–Morrison (the README names arXiv v3 of the last): only the arXiv texts were read, Bar-Natan–Morrison in v4.

## Source issues

- **Misprint** in khovanov2006frob at the paragraph after Corollary 1, p. 4: the source says `(1 + cX)(1 − cX) = 0` in `A₂`; it should be `= 1`, since `X² = 0` there; affects nothing.
- **Error** in mtv2007 at Proposition 3.2 and Theorem 4.2: the source claims that the Rasmussen invariants over `ℚ` and over `F_p` agree; the proof of Proposition 3.2 fails and the equality is open; affects nothing; corrected in print at the erratum on p. 1 of arXiv v2 (2012).

## For the human reviewers

- Three roadmaps plan a proof of the slice-genus Milnor conjecture: CombinatorialHeegaardFloer §3.10 on main (through `τ`), GlNLinkHomologyFunctoriality §9.3 (through `s_N`) and §7.5 here, with `sliceGenus_torusKnot` in `Suggested.lean`. README lines 62–64 call this deliberate.
- The source with the largest share of locators (rasmussen2010) was checked in its arXiv version only; the published text is paywalled.
