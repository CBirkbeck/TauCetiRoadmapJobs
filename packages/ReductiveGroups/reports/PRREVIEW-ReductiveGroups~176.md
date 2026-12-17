# Review of ReductiveGroups (pull request #2450 at 92bb039)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 335 changed lines since `3102341`. The pull request's own change to this folder is the text the previous review read plus one repair, the sentence of §3A.8 that identifies `G_{k′}/H_{k′}` with the restriction of `G/H` to `k′`-algebras; the rest of what moved since then came from `main` and touches none of the changed passages. The new §3A.8 with its route, Checks and Milne locators, the reworded account of which pinned orbit theorems hold over every field, the citations of §3A.8 from Layer 7 and the removal of one restated theorem from `Suggested.lean` were read again, and every cited library declaration was opened at the pins, which have moved since the previous review. No finding: accepted, with one format note, not blocking. Nothing is left for a human to decide.

## N01 — The third input of §3A.8's reduction does not repeat that `k′/k` is finite and purely inseparable

The bullet (line 2397) reads alone as a statement about any `k′`; Milne's Lemma 7.21 assumes a finite purely inseparable extension, and the bullet relies on the `k′` of the first bullet. "for `k′/k` finite and purely inseparable" would make it readable alone.

## Previous findings

The previous report had no finding (R); its small correction and its format note are accounted for here.

- C01 (the reduction passed from `G_{k′}/H_{k′}` to the restriction of `G/H` without saying so) — repaired: §3A.8 now reads "so the second input represents `G_{k′}/H_{k′}`. This is the restriction of `G/H` to `k′`-algebras: the fppf coverings of a `k′`-algebra are `k′`-algebras, so sheafifying the pointwise coset presheaf commutes with the restriction", and the `*Needs:*` line lists the fact among those proved here. The argument is correct and is the step of Milne's proof of Proposition 7.20 (milne line 6132).
- N01 — not repaired: the third bullet of the reduction is unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3A.8: `G/H` is the orbit scheme of a line, quasi-projective, equivariant immersion, linearized ample `O(1)` | `GL₂`, `m = e₁`; `𝔾_m` on `k²` by `(x, ty)`, `m = (1,1)`; `H = G`, `V = k` | `g·e₁ = (g₁₁, g₂₁)`: stabilizer `g₂₁ = 0`, orbit `ℙ¹`. `(1, t) ∈ A·(1,1)` iff `t = 1`; orbit `ℙ¹` minus two points, not closed. `Proj k[x] = Spec k` | matches "immersion", not closed immersion | none |
| §3A.8, nonreduced Checks | `𝔾_m` by `(x, tᵖy)`; `μ_{p²}` by `(x, ty)`, `m = (1,1)` | Stabilizer `tᵖ = 1`, `k[s, s⁻¹] → k[t, t⁻¹]`, `s ↦ tᵖ`, free of rank `p`. `k[s] → k[t]/(t^{p²} − 1)` onto, kernel `((s − 1)^{p²})` | matches; `flat_toOrbit` needs `GeometricallyReduced` at the pin | none |
| §3A.8, Check over `ℝ` | `GL₂` on binary quadratic forms, `m = x² + y²` | Over `ℂ` one orbit of nondegenerate forms; `GL₂(ℝ)` reaches `±` definite forms only; `[x² − y²]` is a real point of the orbit that is missed | matches | none |
| §3A.8 reduction, repaired sentence | `μ_{p²}`; Milne 7.20–7.24 | An fppf covering of a `k′`-algebra `A` consists of `A`-algebras, hence `k′`-algebras, so both sheafifications use the same coverings; `μ_{p²}`: `G′ = 1` | true; each step now has a provider | none |
| §3A.8 route, geometrically reduced `G` | pinned statements of the fibre theorems, recognition theorem, ampleness lemmas | Same image iff coefficients differ by a unit iff same left coset; surjective, flat, finitely presented gives fppf-local lifts; `IsAmple.of_pow` needs `0 < n` | each step has its provider at the pin | none |
| §3A.8: action on `ℙ(V) = Proj Sym(V*)` through 3A.6 for `V*` | 3A.6's convention | 3A.6 for `W` gives `H⁰(O(1)) ≅ W` on `P(W*)`; for `W = V*` sections are `V*`, so the space is lines of `V` | consistent | none |
| §3A.2 and the contracts: which orbit theorems need `k` closed | variable blocks of the pinned files | `isLocallyClosed_orbit`, boundary theorems, `Orbit/Scheme`, `Flat`, `Proper`, `Stabilizer`: `[Field k]`. `orbit_inter_closedPoints`, `ClosedOrbit.lean`, `smooth_orbitClosureToBase_of_isClosed`: `[IsAlgClosed k]`. `orbitBaseChangeIso`: two fields | reworded sentences agree with the pin | none |
| §7.3 (sampled): `G/P` represented by a quasi-projective, hence separated, scheme by §3A.8 | `GL₂/B`; Milne 7.18, 17.15, 17.16 | `ℙ¹` quasi-projective and separated; Theorem 7.18 on p. 143 gives "separated"; 17.15–17.16 on p. 356 | §3A.8 gives more than the cited theorem; no overclaim | none |
| §7.1 (sampled): *Needs* cites §3A.8 for `G/B` | hypotheses of the two sections | §7.1's `G` is affine of finite type over a field; §3A.8 asks no more | citation resolves | none |
| §9B.0 and contracts: Kostant toral points comparison | the two named declarations | `mapMulEquivOfPresentation` in `CommHopfAlgCat/SchemePoints.lean`; `kostantToralGroupScheme_eq_hopfSpec` in `ToralClosure/Points.lean`; the former name occurs nowhere at the pin or in the folder | matches | none |
| `Suggested.lean`: `orbit_locallyClosed` removed | pinned `isLocallyClosed_orbit` | Pinned theorem sits in a `[Field k]` section with the same finiteness and a rational point; the docstring lists it as proved | restatement rightly leaves; §3A.2 keeps its statement and names the declaration | none |

Downstream use: QuasicoherentSheavesOnPrestacks §8.4's input "for a closed immersion `H → GL_n` over a field, `GL_n/H` is quasi-projective with a `GL_n`-equivariant immersion into a projective space and a linearized ample `O(1)`", 5 clauses: field and affine finite-type group → §3A.8's hypotheses; closed subgroup by a Hopf ideal → Layer 3 and §3A.8's first sentence; representing scheme → second bullet of §3A.8; equivariant immersion → third bullet, `representedQuotientModObj`; linearized ample `O(1)` → 3A.6 and third bullet.

- Source locators checked against the text: 13, all in Milne's *Algebraic Groups* (2017): Theorem 4.27 (p. 94), Proposition 5.25 (p. 105), Propositions 7.17 and 7.20, Theorem 7.18, Example 7.19, Lemmas 7.21–7.24 (pp. 143–144), 1.59 (p. 23), Corollary 1.39 (p. 18), Proposition 1.65(b) (pp. 26–27), Definition 17.15 and Theorem 17.16 (p. 356). All agree with the README.
- Seeded sample: of the fifteen targets only §§7.1 and 7.3 fall in changed or affected passages (rows above); §§3.1, 3.2, 3.3, 3.5, 4.1, 4.2, 4.3, 6.1, 6.2, 6.3, 7.2, 7.4 and 8.2 are untouched and cite nothing the change alters. The README flags no locator as unverified.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`): 34 names of the changed passages, each in the file the README gives, with the hypotheses it states; Mathlib `IsQuasiAffine.of_isImmersion` in `Mathlib/AlgebraicGeometry/QuasiAffine.lean`. The pin's only representability of `G/H` by a projective orbit is still the reduced, algebraically closed case, so §3A.8 restates nothing.
- Cross-roadmap citations resolved: QuasicoherentSheavesOnPrestacks §8.4 at this head (its Dependencies and supplier contract name §3A.8 with the statement §3A.8 makes).
- Record: against the README at the merge base no heading, layer or item is removed or retitled; §3A.2 keeps its statement and gains its `*In Tau Ceti:*` line; §3A.8 is a new id at the end of Layer 3A. The text merged from `main` since the previous review touches none of the changed passages.
- Overlap check: read GroupSchemesOverABase, FlagVarieties, ChevalleyGroups; shared object: representability of `G/H`, owned here for affine groups of finite type over a field (§3.3 and §3A.8); GroupSchemesOverABase §4.1 says the affine case is this roadmap's and extends it to groups of finite type, FlagVarieties consumes the pinned closed-field case, ChevalleyGroups states nothing on it. No cited id is dropped by an open pull request and this one drops none. Three open pull requests conflict in this README; the description's shared-folders paragraph names each and says the later to merge is rebased on the earlier.
- Dependency check: `depcheck: 41 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the pull request's three roadmap folders the diff against main is empty.
- Automatic checks: all passed at this head. Elaboration with `lake env lean` on `Suggested.lean`: 12 `sorry` warnings and nothing else; no `set_option`, no sorried data; the elaborated signatures show no lost binder. The change adds and restates no declaration, so the one-tactic probe had nothing to try. The description's ReductiveGroups paragraph was read against the diff and the head: no sentence contradicted, no change left unstated.

Source independence: changed passages only; 10 passages compared with 1 source (milne: the statement, route, three inputs and repaired sentence of §3A.8 against Theorems 4.27 and 7.18, Propositions 7.17 and 7.20 and Lemmas 7.21–7.24), none shared beyond the wording the mathematics forces; largest share milne; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3A.8 is Chevalley's theorem on homogeneous spaces as in Milne 2017, Theorem 7.18 and Proposition 7.20; QuasicoherentSheavesOnPrestacks §8.4 uses it for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero (2010). Resting on the README's downstream-consumer sentence and that roadmap's supplier contract.

Scope: mainstream mathematics — the one added target, §3A.8, is stated in J. S. Milne, *Algebraic Groups*, Cambridge Studies in Advanced Mathematics 170, Cambridge University Press 2017 (Theorem 7.18, Proposition 7.20), the venue read from the copy's own front matter; no cited work is the pull request author's.

## Not verifiable

- none

## Source issues

- **Misprint** in milne at Lemma 7.23, p. 144: the source says that if the quotient of `S` by the smaller relation is an algebraic scheme then so is a quotient written with `G`; it should be the quotient of `S` by `R`; affects nothing.

## For the human reviewers

- none
