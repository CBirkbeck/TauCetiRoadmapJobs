# Review of AdicEtaleGeometry (pull request #8113 at a6d41fb)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `e30fd47`. The change adds one section, A1.17 (uniform approximation over a base), at the end of Layer A1, and no list line. I re-derived both parts of its statement and every step of its route, read A1.0.4, Elkik §0.2 and Gabber–Ramero §5.4 at their locators, recomputed the two Checks, and opened the Mathlib and Tau Ceti declarations involved at the pins. The previous review of this head had no finding to repair, and I found none: accepted, with one small correction (name the Tau Ceti declarations that already carry the Elkik ideal and its base change) and three format notes, two of them on untouched text of `Suggested.lean`. Nothing is left for a human to decide.

## C01 — The route of A1.17 argues a base-change inclusion that the pinned Tau Ceti already proves, and does not name it

In the route of (b), line 6183, the Elkik ideal of `f_1, …, f_q` in `V[X_1, …, X_m]` is said to contain the image of `H` because "its colon ideals can only grow under base change". An implementer would prove this again, although the pinned Tau Ceti has it: `MvPolynomial.map_elkikJacobianIdeal_le` in `TauCeti/RingTheory/Henselian/Approximation/Jacobian.lean`, where the ideal itself is `MvPolynomial.elkikJacobianIdeal` (the supremum over finite subfamilies of the minors ideal times the colon ideal, as A1.0.4 describes it). Adding "Tau Ceti `MvPolynomial.elkikJacobianIdeal`, `MvPolynomial.map_elkikJacobianIdeal_le`" to the *Needs:* line of A1.17 (line 6187) would be enough.

## N01 — A1.17 ends without the note the README's guide says every such target carries

"How to read the build" (lines 84–85) says every target without a Lean declaration ends with "README only (no Lean declaration)". A1.17 has no declaration and no such note; one line after its *Needs:* line would keep the guide's sentence true.

## N02 — Untouched text: `Suggested.lean`, lines 16–17, imports two other roadmaps' modules

The header imports `TauCetiRoadmap.AdicSpacesPartII.Suggested` and `TauCetiRoadmap.SchemeAndStackFoundations.Suggested`; the house form allows only Mathlib modules and individual `TauCeti.*` modules there. The pull request did not write these lines: a point for a separate pull request.

## N03 — Untouched text: `Suggested.lean`, three theorem signatures bind instances with `letI`/`haveI`

`isTateRing_moduleTopology` (lines 362–363), `Pair.Hom.IsFiniteEtale.finite_fibre` (line 422) and `Pair.Hom.IsFiniteEtale.surjective_spaComap_iff` (line 431). Instance binders (for the first, `[TopologicalSpace B] [IsModuleTopology A B]`) would state the same. Also for a separate pull request.

## Verified sound

Earlier findings: the previous review of this head raised none (one small correction and three format notes, which stand as C01 and N01–N03 above); the head is unchanged.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| A1.17(a): `A[1/p]` smooth over `R[1/p]` ⇒ some `p^h ∈ H + J` | `ℤ[X]/(X²−7)`, `p = 14, 2`; `p = 1`; `p = 0`; `J = 0` | `14 = X·2X − 2(X²−7)`, `h = 1`; `p = 2`: mod 7, `H+J = (X) ∌ 2^h`; `p = 1`: `H+J = (1)`; `p = 0`: `h ≤ 1`; `J = 0`: `H = Ann(0) = (1)`, `h = 0` | holds | none |
| route of (a): for a prime `P ⊇ J`, `A_P` smooth ⟺ `P ⊉ H`, any base | `R` arbitrary, `J` finitely generated; `α = ∅` | ⇒: split conormal gives `f_α`, minor `δ ∉ P`; Nakayama on `J_P/(f_α)_P` gives `g ∉ P`, `gJ ⊆ (f_α)`; ⇐: `A_{gδ}` standard smooth; `α = ∅`: `J_P = 0` | holds without noetherian hypothesis | none |
| `V(H+J) ⊆ V(p)` | `P ⊇ J`, `p ∉ P` | `A_P` is a localisation of `A[1/p]`, smooth over `R[1/p]`, which is a localisation of `R` | holds | none |
| A1.17(b), unit step | `h = 0, n = 1`; general `h < n` | `p^h = η + pⁿv` ⇒ `η = p^h(1 − p^(n−h)v)`; `p^(n−h)v ∈ pV ⊆ Jac(V)` (Mathlib `HenselianRing.jac`) so the factor is a unit | holds | none |
| A1.17(b), hypotheses of A1.0.4 with `t = p`, `I = V` | general `V` | `F ≡ F(a)` mod `p_a` gives `p^h ∈ H·V[X] + p_a` and `f_j ∈ p_a + pⁿV[X]`; `n > 2h`; `(V, pV)` henselian; conclusion `b − a ∈ p^(n−h)V^m`, `J(b) = 0` | hypotheses met; lift agrees with `ψ` mod `p^(n−h)` since `n − h ≤ n` | none |
| image of `H` lies in the Elkik ideal over `V` | `R → V` | minors map to minors; `((f_α):J)·V[X] ⊆ ((f_α)V[X] : JV[X])`; Tau Ceti `MvPolynomial.map_elkikJacobianIdeal_le` states it | holds | C01 |
| A1.0.4 *henselian-approximate-solutions* against its source | GR Prop. 5.4.13 (GR02 line 5868), condition (5.4.9) (GR02 line 5804), Lemma 5.4.6 (GR02 line 5786) | GR uses the intrinsic `H_R(F,J)`, which contains Elkik's ideal by Lemma 5.4.6; so A1.17's hypothesis implies GR's under either reading of "Jacobian ideal" | holds | none |
| Check 1 | `p = 14`, `p = 2` | `H = Ann(J) + (2X) = (2X)`; disc `28` is a unit in `ℤ[1/14]`; `14 ∈ H+J`; at `p = 2`, fibre at 7 is `𝔽_7[X]/(X²)`, `(2X, X²) = (X)` | true | none |
| Check 2 | `(V, V)` henselian | `1 ∈ Jac(V)` ⇒ `1 − 1 = 0` a unit ⇒ `V = 0`; `p = 1`: `1 ∈ H+J` iff unit ideal | true | none |
| consumer use, TwistedBundlesAndHermitianPencilsPartIII §22.4 steps (1)–(3) | `R = O(U)`, `A = A_α/(x)`, `V = A″^h`, `p ↦ q` | `A_α/(x)` finitely presented, smooth over `O(U)[1/p]`; `q` nonzerodivisor on `V` by flatness; `(V, qV)` henselian; `N ≥ 2h_α + 1 > 2h_α`; agreement mod `q^(N−h_α)` | hypotheses met | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A1.17 | A1.0.4 (*henselian-approximate-solutions*) | yes, same roadmap, Layer A1 | yes: `(R, tI)` henselian, `t` a nonzerodivisor, `t^h ∈ H + p_a`, `J ⊆ p_a + tⁿIF`, `n > 2h` ⇒ `b − a ∈ t^(n−h)I·R^N`, `J ⊆ p_b` | own section; the change cites no other roadmap |
| A1.17 | A1.0.4 (the Elkik ideal) | yes | yes: `Σ_α Δ_α·((f_α):J)`, `α = ∅` term `Ann(J)` | own section |

- Source locators checked against the text: [Elkik] §0.2, printed p. 555 (noetherian `A`; the image in `B` of `Σ K(α)Δ(α)` has support the singular locus; stability under base change), read on Numdam; [GR] Def. 5.4.1, Lemma 5.4.2, (5.4.5), Lemma 5.4.6, Lemma 5.4.8, Prop. 5.4.13 and (5.4.24)–(5.4.26) in the proof of Claim 5.4.22, arXiv v3 pp. 117–122. The locator is one the README's reference list already gives.
- Library declarations opened at the pin: Mathlib `Algebra.FormallySmooth.iff_split_injection` (`Mathlib/RingTheory/Smooth/Basic.lean`), `Algebra.smoothLocus` and `Algebra.IsSmoothAt` (`Mathlib/RingTheory/Smooth/Locus.lean`), `Algebra.Smooth`, `HenselianRing` (field `jac`); Tau Ceti `MvPolynomial.elkikJacobianIdeal`, `MvPolynomial.map_elkikJacobianIdeal_le`, and the Newton file, which has the complete case only (no statement of A1.17's form).
- Record: 41 inserted lines, all inside the new unit, placed after the last unit of Layer A1 and before its `### Examples`; `A1.17` did not occur in the README on `main`; no layer, item or old line changes; no list line added; no record line on the new section; no fingerprint of an existing unit moves; `metadata.toml` has `core = true`. No file outside the pull request's own folders changes.
- Automatic checks: `depcheck: 129 roadmaps, 618 edges, 0 problem(s)`; `sections: 0 finding(s) against e30fd475c4c3 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap. `Suggested.lean` (unchanged) elaborates with exit 0 and 76 warnings, each `declaration uses sorry`; no declaration was added, so no binder comparison was due.
- Duplication: searched Mathlib, Tau Ceti and the roadmaps on main and at the open heads for the Elkik ideal and for approximation uniform in the henselian algebra; A1.0.4 states the fixed-ring form, SchemeAndStackFoundations §0.14 the `h = 0` lifting, and none states A1.17.
- Seeded sample: none of the 15 sampled targets lies in the changed or affected text; none was rechecked.
- Pull request's text: its description names the addition to AdicEtaleGeometry and says nothing else in the folder changes; the head agrees.
- Filed text: none found.

Downstream use: TwistedBundlesAndHermitianPencilsPartIII §22.4 step (3), 6 clauses: finitely presented `O(U)`-algebra smooth after inverting `p` → A1.17 hypothesis; `h_α` fixed by the presentation → A1.17(a); `V` the henselisation along `q` → SchemeAndStackFoundations §0.12; `q` a nonzerodivisor on `V` → SchemeAndStackFoundations §§0.13–0.14; `(V, qV)` henselian → SchemeAndStackFoundations §0.12; lift modulo `q^(N−h_α)` → A1.17(b).

Overlap check: read AdicSpacesPartII, PerfectoidSpaces, ClassicalAdicEtaleCohomology, AdicSpacesPartIII, AdicSpacesPartIV, PerfectoidTowers; nothing shared (henselian approximation through the Elkik ideal has one owner, AdicEtaleGeometry A1.0.4 and A1.17). The other open pull requests that touch this folder do not touch Layer A1's end.

Source independence: changed passages only; 3 passages of A1.17 (statement, route, Checks) compared with 2 sources ([Elkik] §0.2, [GR] §5.4), none shared beyond forced formulas and one clause of under a dozen words on colon ideals; largest share [KL I] (untouched text); contents not compared, as no layer is added, removed or reordered.

Research link: Layer A1 carries the étale geometry of analytic adic spaces used for Scholze's comparison with diamonds (Kedlaya–Liu 2015, Scholze 2017, README summary and references). A1.17 is the uniform form of the approximation of Elkik (1973) and Gabber–Ramero (2003, §5.4, read), used by TwistedBundlesAndHermitianPencilsPartIII toward the Tate conjecture for divisors.

Scope: mainstream mathematics — A1.17 is the uniform approximation step in Gabber–Ramero, Almost ring theory (Springer LNM 1800, 2003), §5.4, proof of Prop. 5.4.21, which refines Elkik (Ann. Sci. ÉNS (4) 6, 1973). I read GR on arXiv; its venue is as the README records it. Elkik's DOI resolves to Numdam.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
