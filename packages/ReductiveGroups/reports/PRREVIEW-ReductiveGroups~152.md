# Review of ReductiveGroups (pull request #2450 at 7b34289)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 332 changed lines since `5dc81d1`. Every passage the change adds or rewords was read in full: the new §3A.8 with its route, its six Checks and its Milne locators, the reworded account of which pinned orbit theorems hold over every field, §3A.2's realising declarations, the citations of §3A.8 from Layer 7, the Kostant toral points comparison, and the removal of one restated theorem from `Suggested.lean`; each cited library declaration was opened at the pins. No finding: accepted, with one small correction and one format note, both about the reduction for groups that are not geometrically reduced and neither blocking. Nothing is left for a human to decide.

## C01 — The reduction of §3A.8 passes from `G_{k′}/H_{k′}` to the restriction of `G/H` to `k′`-algebras without saying so

In the paragraph after the three inputs (line 2388), the second input yields a scheme representing the quotient `G_{k′}/H_{k′}` of the base-changed groups, while the third input is about the restriction to `k′`-algebras of the sheaf `G/H` on `k`-algebras. The sentence "the second and third inputs then give a scheme `Q` representing `G/H`" uses that these two sheaves agree. An implementer finds no provider for that step: the pinned `TauCeti.HopfIdeal.fppfHomogeneousQuotientBaseChangeIso` covers only a linearly reductive subgroup of a geometrically reduced group (its file's variable block), and none of the three inputs states it. Milne states it explicitly in the proof of Proposition 7.20 (milne line 6132).

The step is true and short: the fppf coverings of a `k′`-algebra are `k′`-algebras, so sheafifying the coset presheaf commutes with the restriction. One clause naming it would do, for example "the restriction of `G/H` to `k′`-algebras is `G_{k′}/H_{k′}`, sheafification commuting with this restriction", with the fact added to the `*Needs:*` line among those proved here.

## N01 — The third input of §3A.8's reduction does not repeat that `k′/k` is finite and purely inseparable

The bullet (line 2385) reads alone as a statement about any `k′`; Milne's Lemma 7.21 assumes a finite purely inseparable extension, and the bullet relies on the `k′` of the first bullet. "for `k′/k` finite and purely inseparable" would make it readable alone.

## Previous findings

The previous report had no finding (R); its small correction and its format note are accounted for here.

- C01 (untouched text, the Downstream consumers clause naming QuadraticFormsOverABase) — repaired: the head's README no longer contains that name, and neither does the README at the merge base.
- N01 — not repaired: the third bullet of §3A.8's reduction is unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3A.8: `G/H` is the orbit scheme of a line, quasi-projective, equivariant immersion, linearized ample `O(1)` | `GL₂`, `m = e₁`; `𝔾_m` on `k²` by `(x, ty)`, `m = (1,1)`; `H = G`, `V = k` | Stabilizer `g₂₁ = 0` is `B`, orbit `ℙ¹`, closed. Stabilizer `t = 1`, orbit `ℙ¹` minus two points, open not closed. `ℙ(k) = Spec k` | "immersion", not closed immersion, is what the text claims; matches | none |
| §3A.8, nonreduced Checks | `𝔾_m` by `(x, tᵖy)`; `μ_{p²}` by `(x, ty)`, `m = (1,1)` | Line fixed iff `tᵖ = 1`: stabilizer `μ_p`; `toOrbit` is `t ↦ tᵖ`, free of rank `p`. `k[s] → k[t]/(t−1)^{p²}` onto; `O` of length `p²` | matches; `flat_toOrbit` carries `GeometricallyReduced`, so indeed does not apply to `μ_{p²}` | none |
| §3A.8, Check over `ℝ` | `GL₂` on binary quadratic forms, `m = x² + y²` | Line stabilizer is the similitude group; over `ℂ` one orbit of nondegenerate forms; `GL₂(ℝ)` reaches definite forms only; `[x² − y²]` is a real point missed | matches | none |
| §3A.8 route, geometrically reduced `G` | pinned statements of the two fibre theorems, recognition theorem, ampleness lemmas | Same image iff matrix coefficients differ by a unit iff same left coset; `toOrbit` surjective, flat, finitely presented gives fppf-local lifting; `1` relatively ample iff preimages quasi-affine; `1·f^*O(1)ⁿ` ample, then `of_pow` | each step has its provider | none |
| §3A.8 route, `G` not geometrically reduced | Milne 1.59, 7.20–7.24, 5.25 read; `μ_{p²}` | `G′ = 1`, `H′ = 1` cut out by nilpotent ideals; `q` faithfully flat hence surjective and schematically dominant, so the factorization lemma applies | sound; one step unnamed | C01, N01 |
| §3A.8: action on `ℙ(V) = Proj Sym(V*)` through 3A.6 for `V*` | 3A.6's convention | 3A.6 for `W` acts on `P(W*)` with `H⁰(O(1)) ≅ W`; for `W = V*` this is lines of `V`, equal to the target of `projectiveOrbitMap` (`Proj` of `Sym` of the dual) | consistent | none |
| §3A.2 and the contracts: which orbit theorems need `k` closed | variable blocks of the pinned files | `isLocallyClosed_orbit`, boundary closed and dimension bound: `[Field k]` section. `orbit_inter_closedPoints`, closed-orbit file: `[IsAlgClosed k]`. `flat_toOrbit`: `GeometricallyReduced`. `orbitBaseChangeIso`: two arbitrary fields | the reworded sentences agree with the pin, in the contracts, Scope, Layer 3A and the Lean docstring | none |
| §7.3 (sampled): `G/P` represented by a quasi-projective, hence separated, scheme by §3A.8 | `GL₂/B`; Milne 7.18, 17.15, 17.16 | `ℙ¹`: quasi-projective, separated, complete. Milne 7.18 on p. 143 gives "separated"; 17.15–17.16 on p. 356 | §3A.8 gives more than the cited theorem; no overclaim | none |
| §7.1 (sampled): *Needs* cites §3A.8 for `G/B` | §3A.8's hypotheses against §7.1's | §7.1's `G` is affine of finite type over a field; §3A.8 needs no more | citation resolves | none |
| §9B.0 and contracts: Kostant toral points comparison | the two named declarations | `mapMulEquivOfPresentation` in `CommHopfAlgCat/SchemePoints.lean`, `kostantToralGroupScheme_eq_hopfSpec` in `ToralClosure/Points.lean`; the former name occurs nowhere at the pin | matches | none |
| `Suggested.lean`: `orbit_locallyClosed` removed | pinned `isLocallyClosed_orbit` | Same hypotheses (finite type, quasi-compact, any field, rational point), same conclusion; the docstring now lists it as proved | restatement rightly leaves; README item keeps its statement and names the declaration | none |

Downstream use: QuasicoherentSheavesOnPrestacks §8.4's input "for a closed immersion `H → GL_n` over a field, `GL_n/H` is quasi-projective with a `GL_n`-equivariant immersion into a projective space and a linearized ample `O(1)`", 5 clauses: field and affine finite-type group → §3A.8's hypotheses; closed subgroup by a Hopf ideal → Layer 3 and §3A.8's first sentence; representing scheme → second bullet of §3A.8; equivariant immersion → third bullet, `representedQuotientModObj`; linearized ample `O(1)` → 3A.6 and third bullet.

- Source locators checked against the text: 13, all in Milne's *Algebraic Groups* (2017): Theorem 4.27 (p. 94), Proposition 5.25 (p. 105), Propositions 7.17 and 7.20, Theorem 7.18, Example 7.19, Lemmas 7.21–7.24 (pp. 143–144), 1.59 (p. 23), Corollary 1.39 (p. 18), Proposition 1.65(b) (pp. 26–27), Definition 17.15 and Theorem 17.16 (p. 356). All agree with the README; Conrad–Feng Definition H.1.1 is in untouched text.
- Seeded sample: of the fifteen targets only §§7.1 and 7.3 fall in changed or affected passages (rows above); §§3.1–3.5, 4.1, 4.3, 6.1, 6.2, 7.2, 7.4, 8.1 and 8.2 are untouched and cite nothing the change alters. The README flags no locator as unverified.
- Library declarations opened at the pins (Tau Ceti `9a422c5`): 32 names of the changed passages, each found in the file the README gives, among them `projectiveOrbitMap` (`ProjectiveOrbit/Basic.lean`), the two fibre theorems, `exists_finite_subcomodule_exteriorPower_line_stabilizer` (over `[Field k]`, ideal finitely generated), `exists_fppfHomogeneousQuotient_iso_projectiveOrbitPoints` (`[IsAlgClosed k]`, reduced), `fppfHomogeneousQuotientIsoPointsSheaf`, `representedQuotientModObj`, `locallyClosedImageIsoOfFactorization`, the three `LineBundleClass` lemmas, `SymmetricAlgebra.isAmple_twistingSheaf`; Mathlib `IsQuasiAffine.of_isImmersion` in `Mathlib/AlgebraicGeometry/QuasiAffine.lean`. The pin has no representability of `G/H` beyond the reduced closed-field case, so §3A.8 restates nothing.
- Cross-roadmap citations resolved: QuasicoherentSheavesOnPrestacks §8.4 at this head (its Dependencies and its supplier contract name Layer 1 and §3A.8, with the statement §3A.8 makes). SchemeAndStackFoundations §§0.3 and 2.6 in 3A.6 are untouched.
- Record: against the README at the merge base no heading, layer or item is removed or retitled; §3A.2 keeps its statement and gains its `*In Tau Ceti:*` line; §3A.8 is a new id at the end of Layer 3A.
- Overlap check: read GroupSchemesOverABase, FlagVarieties, ChevalleyGroups; shared object: representability of `G/H`, owned here for affine groups of finite type over a field (Layer 3 and §3A.8); the others consume it or work over a base. No cited id is dropped by an open pull request and this one drops none. Two open pull requests conflict in this README (the tree-wide section-id citation change and the division of large layers into sections); the description orders the first before this pull request and names the second among those rebased by whichever merges second.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the pull request's three roadmap folders the diff against main is empty.
- Automatic checks: all passed at this head. Elaboration with `lake env lean` on `Suggested.lean`: 12 `sorry` warnings and nothing else; no `set_option`, no sorried data; the elaborated signatures show no lost binder. The change adds and restates no declaration, so the one-tactic probe had nothing to try. The description's ReductiveGroups paragraph was read sentence by sentence against the diff and the head: none contradicted, no change left unstated.

Source independence: changed passages only; 9 passages compared with 1 source (milne: the statement, route and three inputs of §3A.8 against Theorems 4.27 and 7.18, Propositions 7.17 and 7.20 and Lemmas 7.21–7.24), none shared beyond the wording the mathematics forces; largest share milne, 96 of the README's 104 counted locators; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3A.8 is Chevalley's theorem on homogeneous spaces as in Milne 2017, Theorem 7.18 and Proposition 7.20; QuasicoherentSheavesOnPrestacks §8.4 uses it for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero (2010). Resting on the README's downstream-consumer sentence and that roadmap's supplier contract.

## Not verifiable

- none

## Source issues

- **Misprint** in milne at Lemma 7.23, p. 144: the source says that if the quotient of `S` by the smaller relation is an algebraic scheme then so is a quotient written with `G`; it should be the quotient of `S` by `R`; affects nothing.

## For the human reviewers

- none
