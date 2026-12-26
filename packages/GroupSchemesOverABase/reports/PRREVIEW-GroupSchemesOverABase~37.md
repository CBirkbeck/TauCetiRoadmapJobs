# Review of GroupSchemesOverABase (pull request #8589 at 6b03e1e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 72 changed lines since `ee1648f`. The change is §4.10 (Frobenius images and abelian quotients of proper group schemes) with its declaration `exists_abelianQuotient_of_isProper`; this folder is the same at this head as at the head the previous review read. I read both parts of 4.10 against Brion's notes at the cited locators, recomputed the route and the four Checks, opened the eight supplier sections it cites, elaborated the file and probed the new theorem. There are no findings. Accepted with four small corrections and one format note, none blocking; two of the corrections are about old lines that this addition may not edit. Nothing is left for a human to decide.

## C01 — Pull request #7673 adds a different §4.10 to this roadmap, so the second to merge renumbers its addition and its citations

At #7673's head this roadmap gains "4.10 Multiplication by an invertible integer on a connected commutative group scheme" at the same place, and the two heads conflict in both files of this folder. The description already says that whichever merges later renumbers. If that is this pull request, the section becomes §4.11, and with it the citations of GroupSchemesOverABase §4.10 in DivisorClassesOnSurfacesOverFiniteFieldsPartII (the route and *Needs:* line of its §3.6, its Dependencies, its scope paragraph and its supplier contracts) and the label "4.10 (ii)" in the docstring of `exists_abelianQuotient_of_isProper`.

## C02 — Milne's Proposition 1.26 (a) is stated for algebraic groups, but the route of 4.10 (i) applies it to an algebra

In the route of (i) (README, line 875), "a reduced algebra is geometrically reduced (Milne, Proposition 1.26 (a))" is applied to `A ⊗_k k^perf` modulo its nilradical, the ring of an affine open of a group and not of a group. Milne states 1.26 (a) for an algebraic group over a perfect field; its proof is one line saying that the fact holds for every algebraic scheme. The fact used is true, but a reader who opens the locator finds a statement about groups. "(Milne, Proposition 1.26 (a), whose proof covers every algebraic scheme)" would match the text, as 4.5 already writes "whose proof is local on `G`".

## C03 — Untouched text: the guide to the layers (README, line 54) and the module docstring of `Suggested.lean` (lines 17–33) stop before 4.10

The guide says Layer 4 "ends with Perrin's approximation"; the layer now ends with 4.10. The docstring's list "Headline theorems stated here" stops at 4.9 and does not name `exists_abelianQuotient_of_isProper`. Both are old lines an addition to this folder may not change, so the repair belongs to a separate pull request. One clause in each would do: "… and ends with the Frobenius image and the abelian quotient of a proper group scheme (4.10)"; "4.10, `exists_abelianQuotient_of_isProper`".

## C04 — Untouched text: two Dependencies lines and one *Needs:* line list another roadmap's sections in a form the repository's tools misread

In the Dependencies of Layer 6 (README, lines 1121–1122) and on the *Needs:* line of 7.5 (line 1192), four lists give an id with no sign of its own: "ReductiveGroups §8.1, 9B and Layer 9D", "SchubertGeometry S3 and S7", "EquivariantIntersectionTheory 1.1 and 1.3", "ReductiveGroups §8.2, 9B". The tools that build the merge order read such an id as possibly this roadmap's own and drop it when this roadmap has a section of that number; sections 1.1 and 1.3 exist here, so the edge to EquivariantIntersectionTheory is lost today. These lines are on main and the change leaves them alone, so the repair belongs to a separate pull request: "ReductiveGroups §§8.1, 9B and ReductiveGroups Layer 9D", "SchubertGeometry §§S3 and S7", "EquivariantIntersectionTheory §§1.1 and 1.3", "ReductiveGroups §§8.2, 9B".

## N01 — The roadmap's own lists were not extended for 4.10

Layer 4's Dependencies and the supplier contracts name none of 4.10's suppliers (SchemeAndStackFoundations §§0.23, 0.29 and 4.12, JacobianChallenge §E.2, AbelianSchemesAndArithmeticModuli §A3.1, AlgebraicModuliForArithmeticGeometry §1.4, Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective`); `## Downstream consumers` has no entry for DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6; `## References` has no entry for Brion's notes. One line appended to each would keep them complete.

## Previous findings

- The previous report (this pull request at `fc80de9`) had no finding. This folder has not changed since, so its four small corrections and its format note stand as they were and are written again above under the same numbers.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.10 (i), smooth Frobenius image | `μ_p/𝔽_p`, `n = 1`; `𝔾_a`; `α_p` | `k·A^p = 𝔽_p`, `Q = Spec 𝔽_p`; `k[x^p]`, all of `𝔾_a^(p)`; `Q = Spec k` | holds | none |
| 4.10 (i), exponent read over `k^perf` | `G = {Y^p = tX^p}`, `t ∉ k^p` | reduced over `k`; over `k^perf` `(Y − t^(1/p)X)^p = 0`, index `p`; `n = 1`: image `k[X^p, Y^p] = k[X^p]`, the line `Y = tX` in `G^(p)` | README's bound right | none |
| same, second witness | `G = {Y^(p²) = t^p X^(p²)}` | index `p` over `k`; `n = 1`: image `k[U, V]/((V − tU)^p)`, `V − tU = Y^p − tX^p ≠ 0`, not reduced; index `p²` over `k^perf`, `n = 2` reduced | bound over `k` fails, README's holds | source issue |
| route of (i), image ring over perfect `K` | `a ⊗ c ↦ a^(pⁿ)c` on `A_K` | `c = d^(pⁿ)` in perfect `K`, so image `= {b^(pⁿ)} ≅ A_K/{b^(pⁿ) = 0}`; kernel is the nilradical once `pⁿ ≥` index | holds | none |
| route of (i), nilradical over `K` | `N` nilradical of `A ⊗ k^perf` | `(A ⊗ k^perf)/N` reduced over a perfect field, so `⊗ K` reduced; nilradical of `A_K` is `N ⊗ K`, same index | holds | none |
| 4.10 (ii), abelian quotient | trivial group; `μ_p`; `α_p × E`; `E` | `A = 0`, `q = id`; `A = 0`, `q` the structure map; `q = F_E ∘ pr`, radicial fibre; `n = 0`, `q = id` | holds | none |
| 4.10 (ii), hypotheses | constant `ℤ/2`; `𝔾_a` | two points onto connected `A`: not injective; `Q = 𝔾_a^(p)` not proper | both needed, both present | none |
| route of (ii), flatness | `q ∘ t_g = t_{q(g)} ∘ q` over `k̄` | `G(k̄) → Q(k̄)` onto, so translates of the flat open contain every closed point of `Q_k̄` | holds; same argument as §A3.1, which does not use smoothness of the source | none |
| route of (ii), projectivity | `L` ample on `Q`, `q` affine | `q⁻¹(Q_s) = G_{q*s}` affine and covering, so `q*L` ample; closed embedding by §1.4's theorem on powers | holds | none |
| `exists_abelianQuotient_of_isProper` | `#check`; `simp`, `infer_instance`, `trivial`, `rfl`, `exact ⟨inferInstance, sorry⟩` | binders `Field k`, `Fact p.Prime`, `CharP k p`, `IsProper`, `GeometricallyConnected`; no probe closes it; `IsProjective` not synthesized | existence form of README's (ii), with all its hypotheses | none |
| Checks of 4.10 | the four as stated | `Q = 1` for `μ_p`; `k[x^p]`; `F = (0, F_E)` on `α_p × E`; `Spec k[X^p]` | all true, the fourth a negative control | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | GroupSchemesOverABase §§4.5, 4.6 | yes | yes: the non-smooth reduced group of the Check; connected groups are geometrically irreducible | own sections |
| 4.10 | SchemeAndStackFoundations §0.23 | yes, on main and at this head | yes: a universal homeomorphism has an `IsIntegralHom` instance | |
| 4.10 | SchemeAndStackFoundations §0.29 | yes | yes: relative Frobenius, its iterates and twists, universal homeomorphism, naturality | |
| 4.10 | SchemeAndStackFoundations §4.12 | yes | yes: `generic_flatness`, finite type over an integral base | |
| 4.10 | JacobianChallenge §E.2 | yes, on main | yes: `AbelianVariety k` is smooth, proper, geometrically connected; each is projective | |
| 4.10 | AbelianSchemesAndArithmeticModuli §A3.1 | yes, on main | yes, as a route: *surjectiveHom_flat* (generic flatness, translations, descent along `K̄/K`) | cited for the argument, applied to a source that need not be smooth |
| 4.10 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, on main | yes: `amplePowersAndFixedTwists`, closed embedding in a finite `Pⁿ` over an affine base | |
| 4.10 (prose) | GeometricSatakeAndFusion §4.9 | yes, on main | yes: the algebraically closed case of (i) | comparison, not on the *Needs:* line |

- Source locators checked against the text: 4. BRI16 Lemma 2.9.1 and Proposition 2.9.2 (printed p. 26, BRI16 lines 1227–1248); Theorem 5.2.2 and the proper case of its proof (printed p. 44, lines 2069–2086, the proof running on to p. 45); Milne Proposition 1.26 (a) and Example 1.27 (printed pp. 13–14 of the author's 2017 text). Each is where cited. The consumer's README gives the same BRI16 locators, and this README's references give Milne's.
- Library declarations opened at the pins: Mathlib `AlgebraicGeometry.smooth_of_grpObj` (`Mathlib/AlgebraicGeometry/Group/Smooth.lean`, from `GeometricallyReduced`), `AlgebraicGeometry.UniversallyClosed.of_comp_surjective` (`Morphisms/UniversallyClosed.lean`), `UniversallyInjective` (`Morphisms/UniversallyInjective.lean`), `GeometricallyConnected` (`Geometrically/Connected.lean`); Tau Ceti `TauCeti.AlgebraicGeometry.IsProjective` (`AlgebraicGeometry/Morphisms/Projective.lean`) and `AbelianVariety` (`AbelianVariety/Basic.lean`).
- Cross-roadmap citations resolved: 8, all on main; no open pull request drops one. Duplication by object: no roadmap on main and nothing in the pinned libraries states (ii); `AbelianScheme.exists_abelianQuotient` of AbelianSchemesAndArithmeticModuli is the quotient of an abelian scheme by a finite flat subgroup, another theorem.
- Automatic checks: all passed at this head. Run here: `depcheck: 139 roadmaps, 693 edges, 0 problem(s)` and `sections: 0 finding(s) against ee1648fd958d`.
- Elaboration of `Suggested.lean`: 26 `sorry` warnings, no error. The new declaration stands outside every section and carries all its binders itself.
- Record: 72 insertions, 0 deletions; one heading, one declaration and one import added; no layer or item removed or renumbered; no fingerprint of this folder changed; nothing changed outside the pull request's own folders and its record file. The added text has no hidden character, no gap wording and no record line.
- Pull request's text: for this folder the description says a new section §4.10 at the end of a layer, the declaration `exists_abelianQuotient_of_isProper` and its import, and that another open pull request adds a §4.10 too. The head agrees with each.
- Filed text: none found.

Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (a) in characteristic `p`, 7 clauses: field of characteristic `p` → `CharP k p`, `Fact p.Prime`; proper group scheme of finite type → `Grp (Over (Spec k))`, Mathlib `IsProper`; geometrically connected → Mathlib `GeometricallyConnected`; abelian variety → Tau Ceti `AbelianVariety`; homomorphism → a morphism of `Grp`; finite, flat, surjective, universally injective → Mathlib's classes; projective → Tau Ceti `IsProjective`. Commutativity, which the consumer has, is not asked by 4.10.

Overlap check: read ReductiveGroups, PurityForFlatCohomology and ReductiveGroupsPartIII, and GeometricSatakeAndFusion §4.9; nothing shared, except that GeometricSatakeAndFusion §4.9 states the algebraically closed case of 4.10 (i), which 4.10 names while owning the statement over every field. Pull request #7673 adds another §4.10 (C01); #6810 also changes this roadmap and merges cleanly with this one.

Source independence: changed passages only; 6 passages (the statements of (i) and (ii), the two routes, the Checks, the docstring) compared with 2 sources (BRI16, Milne), none shared beyond a seven-word mathematical phrase; the route of (i) differs from Brion's proof. The change adds 4 locators of BRI16 and 1 of Milne. Arrangement not compared: no layer added, removed or reordered.

Research link: 4.10 is from Brion's structure theory of algebraic groups (Brion 2017: Lemma 2.9.1, Proposition 2.9.2, proof of Theorem 5.2.2), within the roadmap's SGA 3 relative theory (Demazure–Grothendieck 1970). It supplies the abelian quotient used by DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 towards Jacobian retracts and finiteness of Ш over global function fields. This rests on the README, BRI16 and the consumer's README.

Scope: mainstream mathematics — 4.10 is stated in Brion, *Some structure theorems for algebraic groups*, Proc. Sympos. Pure Math. 94, AMS, 2017. I read the series on the arXiv v3 front page; volume and year are as the references give them. The roadmap rests on SGA 3 (Springer LNM, 1970). No cited author matches the pull request's author.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- **Error** in BRI16 at Lemma 2.9.1 (2), proof, p. 26: the source says an exponent read from the nilpotent elements over `k` makes the image reduced, and extends the field afterwards; it should be read after base change to the perfect closure: for `{Y^(p²) = t^p X^(p²)}` in `𝔾_a²`, `t ∉ k^p`, `n = 1` leaves the nilpotent `Y^p − tX^p` in the image; affects the proof.

## For the human reviewers

- none
