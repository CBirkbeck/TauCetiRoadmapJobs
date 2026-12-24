# Review of GroupSchemesOverABase (pull request #8589 at fc80de9)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 72 changed lines since `ee1648f`. The change adds §4.10 (Frobenius images and abelian quotients of proper group schemes) and its declaration `exists_abelianQuotient_of_isProper`. I checked both parts of 4.10 against Brion's notes at the cited locators, recomputed the route and the four Checks, resolved all eight supplier citations on main, elaborated the file and probed the new theorem. There are no findings. The route of (i) takes the Frobenius exponent after base change to the perfect closure, and that choice is right: Brion's own proof reads it over `k`, which fails over imperfect fields (Source issues). Accepted with four small corrections and one format note, none blocking. One correction is the clash with another open pull request that also adds a §4.10, and two are about old lines this addition may not edit. Nothing is left for a human to decide.

## C01 — Pull request #7673 adds a different §4.10 to this roadmap, so one of the two additions must be renumbered

At #7673's head, this roadmap gains "4.10 Multiplication by an invertible integer on a connected commutative group scheme" in the same place, and the two heads conflict in both files of this folder. The second to merge renumbers its addition and its citations. The description's merge-order paragraph puts #7673 first. In that order, this section and the citations of GroupSchemesOverABase §4.10 in DivisorClassesOnSurfacesOverFiniteFieldsPartII (the route and *Needs:* line of its §3.6, its Dependencies, its scope paragraph and its supplier contracts) move to §4.11, and so does the label "4.10 (ii)" in the docstring of `exists_abelianQuotient_of_isProper`.

## C02 — Milne's Proposition 1.26 (a) is about algebraic groups, but the route of 4.10 (i) applies it to an algebra

In the route of (i) (README, line 875), the step "a reduced algebra is geometrically reduced (Milne, Proposition 1.26 (a))" is applied to `A ⊗_k k^perf` modulo its nilradical, which is not a group. Milne states 1.26 (a) for an algebraic group `G` over a perfect field. Its proof notes that the fact holds for every algebraic scheme, by the appendix statement it cites. The fact is true. A reader who opens the locator finds a statement about groups, though. "(Milne, Proposition 1.26 (a), whose proof covers every algebraic scheme)" would match the cited text, much as 4.5 already says "whose proof is local on `G`".

## C03 — Untouched text: the guide to the layers (README, line 54) and the module docstring of `Suggested.lean` (lines 17–33) predate 4.10

The guide says Layer 4 "ends with Perrin's approximation", but the layer now ends with 4.10. The docstring's list "Headline theorems stated here" stops at 4.9 and does not name `exists_abelianQuotient_of_isProper`. Both are old lines that an addition to this folder may not change, so the repair belongs to a separate pull request. One clause in each would do: "… and ends with the Frobenius image and the abelian quotient of a proper group scheme (4.10)"; "4.10, `exists_abelianQuotient_of_isProper`".

## C04 — Untouched text: two Dependencies lines and one *Needs:* line list another roadmap's sections in a form the repository's tools misread

In the Dependencies of Layer 6 (README, lines 1121–1122) and the *Needs:* line of 7.5 (line 1192), four lists give a second id with no sign of its own: "ReductiveGroups §8.1, 9B and Layer 9D", "SchubertGeometry S3 and S7", "EquivariantIntersectionTheory 1.1 and 1.3" and "ReductiveGroups §8.2, 9B". The tools that build the merge order may read such an id as one of this roadmap's own, and drop it whenever this roadmap has a section with that number. Section 1.3 exists here, so the edge to EquivariantIntersectionTheory 1.3 is lost today. These lines are on main and this change leaves them alone. The repair belongs to a separate pull request: "ReductiveGroups §§8.1, 9B and ReductiveGroups Layer 9D", "SchubertGeometry §§S3 and S7", "EquivariantIntersectionTheory §§1.1 and 1.3", "ReductiveGroups §§8.2, 9B".

## N01 — The roadmap's own lists were not extended for 4.10

Four lists leave 4.10 out:

- Layer 4's Dependencies (lines 916–922) and the supplier contracts name none of 4.10's new suppliers: SchemeAndStackFoundations §§0.23, 0.29 and 4.12, JacobianChallenge §E.2 (JacobianChallenge is absent altogether), AbelianSchemesAndArithmeticModuli §A3.1, AlgebraicModuliForArithmeticGeometry §1.4, and Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective`.
- `## Downstream consumers` has no entry for DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6.
- `## References` has no entry for Brion's notes.

One line appended to each would keep them complete.

## Previous findings

- The previous report (of pull request #7673 at `2c3f882`, another addition to this folder) had no finding. Its C01, on the citation lists at lines 1121–1122 and 1192, has not been repaired: those lines are on main and this change does not touch them. It is written again above as C04. Its C02 and N01 concerned #7673's own §4.10, which is not at this head; the same points for this head's 4.10 are C03 and N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.10 (i), smooth Frobenius image | `μ_p/𝔽_p`, `n = 1`; `𝔾_a`; `E` an elliptic curve | `Q = Spec 𝔽_p`; `k[x^p]`, all of `𝔾_a^(p)`; `F_E` finite flat onto `E^(p)` | holds | none |
| 4.10 (i), exponent read over `k^perf` | `G = {Y^p = tX^p}`, `t ∉ k^p` | index 1 over `k`, `p` over `k^perf`; `n = 0` gives `Q = G`, not smooth; `n = 1` gives image `k[X^p]` | README's bound needed and right | none |
| same, second witness | `G = {Y^(p²) = t^p X^(p²)} ⊂ 𝔾_a²` | index `p` over `k`, `p²` over `k^perf`; `n = 1`: nilpotent `Y^p − tX^p ≠ 0` in image; `n = 2`: image `k[X^(p²)]` | README right; Brion's proof bound fails | source issue |
| route of (i), ring of the image | `k[x]`, `k` imperfect, `n = 1` | `k`-subalgebra `k[x^p]` against Frobenius image `k^p[x^p]`: equal only over perfect `K`, as the route says | holds | none |
| route of (i), subgroup | `G × G → Q × Q` over a field | `O_Q ⊗ O_Q → O_G ⊗ O_G` injective, so the group law of `G^(pⁿ)` maps `Q × Q` into `Q` | holds | none |
| 4.10 (ii), abelian quotient | `μ_p/𝔽_p`; `α_p × E`; `E` | `A = 0`, `q` structure map; `q = F_E ∘ pr`, fibre `α_p × ker F_E` of rank `p²`, radicial; `n = 0`, `q = id` | holds | none |
| 4.10 (ii), hypotheses | constant `ℤ/2` (not geometrically connected); `𝔾_a` (not proper) | two points onto a connected `A`: not injective; `Q = 𝔾_a^(p)` not proper | both hypotheses needed, present | none |
| route of (ii), flatness and projectivity | `G_k̄ → Q_k̄`, `Q_k̄` integral | `G(k̄) → Q(k̄)` onto, so translates of the generic-flat open cover all closed points; `q` affine, preimage of affine `Q_s` affine | holds | none |
| `exists_abelianQuotient_of_isProper` | `#check`; probes `simp`, `infer_instance`, `rfl`, `trivial`, `exact ⟨inferInstance, sorry⟩` | binders `Field`, `CharP k p`, `p` prime, `IsProper`, `GeometricallyConnected`; nothing closes it; `IsProjective` not inferable | the existence form of the README's (ii), implied by it | none |
| Checks of 4.10 | the four as stated | `k`-algebra of `p`-th powers of `μ_p` is `𝔽_p`; `k[x^p]`; `F = (0, F_E)` on `α_p × E`; image `k[X^p]` | all true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.10 | GroupSchemesOverABase §§4.5, 4.6 | yes | yes: reduced over perfect `k` is geometrically reduced; connected group is geometrically irreducible | own sections |
| 4.10 | SchemeAndStackFoundations §0.23 | yes, on main | yes: a universal homeomorphism carries an `IsIntegralHom` instance | |
| 4.10 | SchemeAndStackFoundations §0.29 | yes, on main | yes: relative Frobenius and iterates, universal homeomorphism, naturality, *frobenius_prod*; homomorphism property follows from the last two | Brion, Prop. 2.9.2 (1), states it |
| 4.10 | SchemeAndStackFoundations §4.12 | yes, on main | yes: `generic_flatness` for finite type over an integral base | |
| 4.10 | JacobianChallenge §E.2 | yes, on main | yes: `AbelianVariety` is smooth, proper, geometrically connected; every one is projective | |
| 4.10 | AbelianSchemesAndArithmeticModuli §A3.1 | yes, on main | yes, as a route: `surjectiveHom_flat`'s argument (generic flatness, translations, descent) | reused for a non-smooth source; holds there |
| 4.10 | AlgebraicModuliForArithmeticGeometry §1.4 | yes, on main | yes: `amplePowersAndFixedTwists`, closed embedding in some `ℙⁿ` over an affine base | |
| 4.10 (prose) | GeometricSatakeAndFusion §4.9 | yes, on main | yes: the algebraically closed case of (i) | comparison, not on the *Needs:* line |

- Source locators checked against the text: 4. BRI16 Lemma 2.9.1 and Proposition 2.9.2 (printed p. 26, BRI16 lines 1227–1247); Theorem 5.2.2 and the proper case of its proof (printed pp. 44–45, lines 2069–2086); Milne Proposition 1.26 (a) and Example 1.27 (printed pp. 13–14 of the author's 2017 text). Each is where cited; the venue series is on BRI16's front page.
- Library declarations opened at the pins: Mathlib `AlgebraicGeometry.smooth_of_grpObj` (`Mathlib/AlgebraicGeometry/Group/Smooth.lean`, for `GeometricallyReduced`, `LocallyOfFiniteType` and `GrpObj`), `AlgebraicGeometry.UniversallyClosed.of_comp_surjective` (`Morphisms/UniversallyClosed.lean`), `UniversallyInjective`, `IsFinite.iff_isIntegralHom_and_locallyOfFiniteType`. Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety` (`AbelianVariety/Basic.lean`: a proper, geometrically integral group object, dimension zero allowed) and `TauCeti.AlgebraicGeometry.IsProjective` (`Morphisms/Projective.lean`).
- Cross-roadmap citations resolved: 8, all to roadmaps on main. No open pull request drops any of them.
- Automatic checks: all passed at this head. Run here: `depcheck: 119 roadmaps, 542 edges, 0 problem(s)` and `sections: 0 finding(s) against ee1648fd958d`. The two roadmaps already cited each other on main (5.5 cites AbelianSchemesAndArithmeticModuli A0.1, whose layer A7 cites 2.1 and 2.3). The new edge from 4.10 to §A3.1 closes no cycle of sections.
- Elaboration of `Suggested.lean`: 26 `sorry` warnings, no error. The new declaration stands outside every section, so it has no section binders. Its elaborated type has every hypothesis of the README's (ii).
- Record: 72 insertions and 0 deletions; one heading, one declaration and one import added. No layer or item removed, no fingerprint changed, no change outside the pull request's folders. The added text has no hidden characters, no gap wording and no record line.
- Pull request's text: "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes" holds for this folder: one section, plus its declaration and the import it needs. No sentence about this folder is contradicted.
- Filed text: none found.

Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (a) in characteristic `p` (its README's route), 8 clauses:
- field of characteristic `p` → `CharP k p`, `Fact p.Prime`
- group scheme of finite type, proper → `Grp (Over (Spec k))`, Mathlib `IsProper`
- geometrically connected → Mathlib `GeometricallyConnected`
- commutative → not needed: 4.10 assumes none
- abelian variety → Tau Ceti `AbelianVariety`
- homomorphism → morphism of `Grp`
- finite, flat, surjective, universally injective → Mathlib's classes
- projective → Tau Ceti `IsProjective`

Overlap check: read ReductiveGroups, PurityForFlatCohomology and ReductiveGroupsPartIII (on main and at the open heads) and GeometricSatakeAndFusion §4.9. Nothing is shared, except that GeometricSatakeAndFusion §4.9 states the algebraically closed case of 4.10 (i). 4.10 names it, and this roadmap owns the general statement. Pull request #7673 adds a different §4.10 (C01). Pull request #6810 also changes this roadmap and merges cleanly with this one.

Source independence: changed passages only. I compared 6 passages (the statements of (i) and (ii), the two routes, the Checks and the docstring) with 2 sources (BRI16 and Milne). The longest shared run is 7 words, a mathematical phrase ("the `k`-subalgebra generated by the `pⁿ`-th powers"). The route of (i) departs from Brion's proof. The change adds 4 locators of BRI16 and 1 of Milne. Arrangement not compared: no layer added, removed or reordered.

Research link: 4.10 is Brion's structure theory of algebraic groups (Brion 2017: Lemma 2.9.1, Proposition 2.9.2, proof of Theorem 5.2.2), within the roadmap's SGA 3 relative theory (Demazure–Grothendieck 1970). It supplies the abelian quotient used by DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 towards Jacobian retracts and the finiteness of Ш over global function fields. This rests on the README, BRI16 and the consumer's README.

Scope: mainstream mathematics — 4.10 is stated in Brion, *Some structure theorems for algebraic groups*, Proc. Sympos. Pure Math. 94, AMS, 2017. I read the series on the arXiv v3 front page; volume and year are as the references give them. The roadmap rests on SGA 3 (Springer LNM, 1970). No cited author matches the pull request's author.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- **Error** in BRI16 at Lemma 2.9.1 (2), proof, p. 26: the source says the exponent can be read from the nilradical over `k`, and then the image is reduced and, by extending the field, geometrically reduced; it should be read after base change to the perfect closure: for `G = {Y^(p²) = t^p X^(p²)}` in `𝔾_a²`, `t ∉ k^p`, the bound over `k` gives `n = 1`, whose image contains the nilpotent `Y^p − tX^p`; affects the proof.

## For the human reviewers

- none
