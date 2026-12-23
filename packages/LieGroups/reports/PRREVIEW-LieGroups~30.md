# Review of LieGroups (pull request #6810 at 33290e3)
Folder: `TauCetiRoadmap/RepresentationTheory/LieGroups/`
**Verdict:** needs changes

**Summary.** An incremental re-review of the 119 lines changed since `d1860fd`. The three findings of the previous report are repaired, and §§7.13–7.14 now state their results; but changes are needed for three new findings (P2) in the rewritten §7.13: the stable-torus item is false for a representation that is not faithful; the two-eigenvalue property is asserted on the universal cover `G₁`, where the faithfulness built into its definition can fail; and the *Needs:* line cites LieHighestWeight Layer 3 for the modules `L(λ)` and their weights, which that layer does not state. There are four small corrections and two format notes; one question of placement is left to the human reviewers.

## R01 (P2) — The stable-torus item of §7.13 is false for a representation that is not faithful

The item (line 1735) reads "if `g ∈ G` acts on an irreducible representation with two eigenvalues whose ratio is not `±1`, then `g = g₀z` with `g₀ ∈ G⁰` and `z` in the centralizer of `G⁰`". It speaks of an arbitrary irreducible representation, not of the faithful `V` of the section's first sentence, and an implementer who states it that way states something false.

Take `G = O(2) × SU(2)`, the representation `ℂ²` of the second factor pulled back to `G` (irreducible, kernel `O(2)`), and `g = (s, diag(α, α⁻¹))` with `s` a reflection and `α² ≠ ±1`. Then `g` has exactly the two eigenvalues `α, α⁻¹`, of ratio `α²`. Here `G⁰ = SO(2) × SU(2)` and its centralizer is `SO(2) × {±1}`, which lies in `G⁰`; so `G⁰ · Z_G(G⁰) = G⁰`, and `g ∉ G⁰`. The proof needs the weights of the representation to separate the points of a maximal torus of `G⁰`: only then does "every weight space is preserved" give that `Ad g` fixes the torus pointwise. The source's Lemma 1.3 has the same omission (see Source issues); it applies the lemma to the faithful `V` only.

The smallest change: "if `g ∈ G` acts on a faithful irreducible representation with exactly two eigenvalues, whose ratio is not `±1`, then …" (a finite kernel would do as well).

## R02 (P2) — The two-eigenvalue property is asserted on `G₁`, where the faithfulness of its definition can fail

The section defines the property for a faithful `V` ("Let `G` be a compact Lie group and `V` a faithful irreducible … representation. `(G, V)` has the *two-eigenvalue property* when …"), and the third item (line 1739) concludes that `V` is irreducible for the universal cover `G₁` "with the two-eigenvalue property there". With faithfulness part of the property, that conclusion is false, and the fourth item, read the same way, cannot be applied to it.

Take `G = SO(6)` and `V = ℂ⁶`. The rotation by `θ` in each of three orthogonal planes has eigenvalues `e^{iθ}, e^{−iθ}` (each three times), of ratio `e^{2iθ} ≠ ±1` for `θ ∉ (π/2)ℤ`; it is not central, so its class generates `SO(6)` topologically (a closed normal subgroup is central or everything), and `G/Z(G) = PSO(6)` has dimension 15. Here `G₁ = Spin(6) ≅ SU(4)` and `V = Λ²ℂ⁴`, the pair `(A₃, ϖ₂)` of the list, with kernel `{±1}`: not faithful. The list itself contains pairs that are never faithful on `G₁`, such as `(D_l, ϖ₁)`.

The smallest change is one sentence after the definition: on `G₁`, and in the item on connected simply connected simple groups, the property means its two conditions (the generating class and the eigenvalue condition) without faithfulness, the kernel being finite and central; or define the property by the two conditions alone and keep "faithful" as a hypothesis of the second and third items.

## R03 (P2) — LieHighestWeight Layer 3 does not state the modules `L(λ)` and their weights

The *Needs:* line of §7.13 (line 1756), the Layer 7 Dependencies sentence (line 1800) and the supplier contract (line 2557, "Layer 3 (the modules `L(λ)` and their weights)") cite LieHighestWeight Layer 3 for the highest-weight modules. That layer, on `main` and at this head, consists of §3.1 (PBW, its Rees algebra and the linear Poisson bracket) and §3.2 (ordered and symmetrized first-order products, with the induced-tensor presentation of the Verma module); LieHighestWeight's own guide says "Layer 3 adds the presentation and first-order bracket of the native PBW Rees algebra. The native highest-weight inputs are listed in the supplier contracts". So §7.13 is scheduled behind a layer it does not use, and the provider of what it does use is not named. The previous report's wording pointed at this layer; that pointer was mistaken.

What §7.13 uses is in the pinned Tau Ceti: `TauCeti.IsHighestWeightVector` and `TauCeti.IsDominantIntegral` (`TauCeti/Algebra/Lie/HighestWeight/Basic.lean`) and the classification `TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible` (`TauCeti/Algebra/Lie/HighestWeight/Existence.lean`). Replace "Layer 3" in the three places by these Tau Ceti declarations (in the contracts, under the Tau Ceti heading), and keep LieHighestWeight §6.2 for the torus characters.

## C01 — §7.13 uses the Bourbaki numbering of RootSystems without citing it on its *Needs:* line

The classification is stated "in the Bourbaki numbering of RootSystems" (line 1742), but the *Needs:* line names no section of RootSystems, and the contract for RootSystems says only "through the declarations listed above". RootSystems fixes the numbering in its Conventions and compares it with the native data in §4.3 (numbered family comparisons); citing `RepresentationTheory.RootSystems §4.3` on the line and in the contract would give the numbering an owner a reader can open.

## C02 — The pull request has no fingerprint record for the fourteen units its change re-fingerprints

The sentence added to the Layer 7 Dependencies paragraph changes the fingerprint of Layer 7, of §§7.1–7.12 and of the unit the tools read at `C2.0`, and the pull request carries no record file, so all fourteen are unclassified. No statement of those units changed (the layer gained two sections and a Dependencies sentence), so each is `editorial`; `tauceti-roadmap fingerprints --pr 6810 --kinds FILE` writes the record.

## C03 — The route of §7.13 says the weights lie in two cosets; it is their values at a lift of the element

"shows that the weights of `V` lie in two cosets not differing by a half-integer" (lines 1748–1749): the weights are characters, and what lies in two cosets of `ℤ` is the set of their values `χ(g̃)` at a lift `g̃ ∈ X_*(T) ⊗ ℝ` of the torus element (the source's proof of Theorem 1.5). "shows that the values of the weights of `V` at a lift of that element lie in two cosets of `ℤ` not differing by a half-integer" would say it.

## C04 — Untouched text: four supplier lists in `README.md` open without a section sign (lines 1112, 1347, 1923 and 2021)

In §6.2's *Needs:* line and the Layer 6 Dependencies ("SmoothBundlesConnections B1.1 and B1.4"), and in §8.4's *Needs:* line and the Layer 8 Dependencies ("ComplexComparisonPartII C-1.1, C0.1, C0.3–C0.5, C1.9"), the ids after the first carry no sign, so the reader of these lines would drop them if this roadmap ever gained a section of the same number. `SmoothBundlesConnections §§B1.1 and B1.4` and `ComplexComparisonPartII §§C-1.1, C0.1, C0.3–C0.5 and C1.9` are the safe forms. This pull request did not write these lines; it is a matter for a separate change.

## N01 — The new supplier citations mix a layer and a section under one name

"RepresentationTheory.LieHighestWeight Layer 3, §6.2" (line 1756; also line 1800) names the roadmap once for two kinds, and "CompactGroups §2.1–2.3" has `§` for a range. Both are read correctly today; the house form is the name before each kind and `§§` for a range (`RepresentationTheory.CompactGroups §§2.1–2.3`). After R03 only `RepresentationTheory.LieHighestWeight §6.2` remains.

## N02 — The reference gives the arXiv version only

The article is published: Communications in Mathematical Physics 228 (2002), 177–199. Adding the journal to the entry, with the note that the numbers cited are those of arXiv v1, would help a reader who holds the printed version.

## Previous findings

- R01 — repaired: "the complexified Lie algebra of `G` is simple of type `A_l`, `B_l`, `C_l` or `D_l` and the highest weight of `V` is a fundamental weight `ϖ_i`"; §7.11 is on the *Needs:* line. The Layer 3 citation it added is R03 above.
- R02 — repaired: the sentence on the finite subgroups of `PU(2) ≃ SO(3)` is gone from §7.13; the description says the consuming roadmap cites SatoTateGroups §6.2.
- R03 — repaired: "*finite products:* a closed subgroup of `G₁ × ⋯ × G_k` … is the whole product" and "*finite index:* … the closure of `Γ` has finite index in the closure of `H`"; the dimension 5 and 8 exclusions left this roadmap.

The small corrections C01–C03 and the format notes N01–N02 of the previous report were all applied (the reference entry with its numbers, `Subgroup.goursat_surjective` named, the three lists updated, the sections placed before Examples, code spans and Checks).

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
| --- | --- | --- | --- |
| §7.13 cyclic blocks | `n = 2`, `U` swapping two lines; conjugation by `diag(ζ^i)` on the blocks | conjugate of `U` is `ζU`, so the spectrum is `ζ`-stable; swap: `±1`; source Lemma 1.2 (flw-two-eigenvalue line 166) | holds |
| §7.13 stable-torus reduction (R01) | `G = O(2) × SU(2)`, `ℂ²` of `SU(2)`, `g = (s, diag(α, α⁻¹))`; `N(T) ⊂ SU(2)` on `ℂ²` | first: ratio `α²`, `G⁰Z_G(G⁰) = G⁰ ∌ g`; second: `wT` has `±i`, ratio `−1`, excluded | false without faithfulness |
| §7.13 third item (R02) | `(SO(6), ℂ⁶)`, triple rotation by `θ`; `(U(2), ℂ²)` | `SO(6)`: `e^{±iθ}` ×3, `G₁ = SU(4)`, `V = Λ²ℂ⁴`, kernel `±1`; `U(2)`: `G₁ = SU(2)`, faithful | simplicity and `G = G⁰Z(G)` hold; "property there" fails if faithful is included |
| §7.13 list by type | source Theorems 1.1, 1.5 (lines 147–156, 231–238); `l` at the bounds | `A_l` all `i`, `l ≥ 1`; `B_l`, `i = l`, `l ≥ 2`; `C_l`, `i = 1`, `l ≥ 3`; `D_l`, `i ∈ {1, l−1, l}`, `l ≥ 4`: equal on both sides | holds |
| §7.13 Check, `2I · U(1) ⊂ U(2)` | class of `zg`, `g` of order 10, `z` of infinite order | eigenvalues `z e^{±πi/5}`, ratio `e^{2πi/5}`; class generates (`2I` perfect, `z` dense); `G/Z(G) ≅ A₅`; `[G⁰, G⁰] = 1` | holds |
| §7.13 Check, `Sym⁴(ℂ²)` | `β = α²`: eigenvalues `β², β, 1, β⁻¹, β⁻²` | exactly two distinct forces `β² ∈ {1, β}`, so `β = −1`, ratio `−1` | holds |
| §7.14 closed Goursat | `Subgroup.goursat_surjective` at the pin; `K` closed in compact Hausdorff `G₁ × G₂` | range of `K` in the product of quotients equals the graph of `e`; `{g : (g, 1) ∈ K}` closed; compact-to-Hausdorff bijection is a homeomorphism | holds |
| §7.14 finite products | `k = 1`; `SU(5) × SU(8)`; `U(1) × U(1)` with graph of `z ↦ z²`; diagonal of `G × G` | `K⁰` maps onto each `G_i`; subalgebra of a product of pairwise non-isomorphic simple algebras onto each factor is everything; controls: `ℝ` not simple, `𝔤 ≅ 𝔤` | holds |
| §7.14 finite index | `Γ = nℤ·θ ≤ H = ℤ·θ` in `U(1)`, `θ` irrational; `Γ = 1 ≤ H` finite | closures both `U(1)`; index 1; finite case: closure `Γ = 1 ⊇` identity component of finite `H` | holds |

The rows of the previous review for untouched statements stand as in the previous review, of `d1860fd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.13 | CompactGroups §§2.1–2.3 | yes (lines 210, 223, 241 of its README) | yes: invariant complements, complete reducibility, Schur's lemma | now in the contracts |
| §7.13 | LieHighestWeight Layer 3 | yes (line 418 of its README) | no: PBW Rees algebra, first-order products and the Verma presentation; `L(λ)` and weights are Tau Ceti's | R03 |
| §7.13 | LieHighestWeight §6.2 | yes (line 908 of its README) | yes: evaluation of a finite character on the torus with weight multiplicities | — |

- Source locators checked against the text: 5 (Lemma 1.2, Lemma 1.3, Theorems 1.4, 1.5, 1.1 of arXiv math/0103200v1; flw-two-eigenvalue lines 98–139, 147–297), with the definition of the property and the route of Theorem 1.5.
- Library declarations opened: `Subgroup.goursatFst`, `Subgroup.goursatSnd`, `Subgroup.goursat_surjective` (`Mathlib/GroupTheory/Goursat.lean`); `TauCeti.IsHighestWeightVector`, `TauCeti.IsDominantIntegral` (`TauCeti/Algebra/Lie/HighestWeight/Basic.lean`), `TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible` (`.../Existence.lean`).
- Cross-roadmap citations resolved: 3 (table above), plus the own sections §§2.2, 5.1, 5.2, 5A.1, 6.1, 6.3, 6.5, 7.4, 7.11, all present; the new citations are read as written (LieHighestWeight §6.2 is attached to LieHighestWeight, not to this roadmap's §6.2).
- Record: 11 layers at the merge base, none removed or retitled; 2 headings added; no Lean declaration changed. Fingerprints: 14 units unclassified, no record file (C02).
- Description and title against the head: the paragraph on this folder holds ("stated by Lie type and fundamental weight", "closed Goursat kernels, finite products, finite index", "placed before the Layer 7 Examples"); nothing changes outside the pull request's three folders.
- Automatic checks: all passed. Dependency check: `depcheck: 104 roadmaps, 462 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against bca30b5814e4 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, 26 warnings, each `declaration uses sorry`; no `set_option`.
- Seeded sample: none of its fifteen targets lies in or is cited by the changed text. Filed text: none found.

Overlap check: read LieGroupsPartII, RealSemisimpleLieGroups and HamiltonianReduction (main); nothing shared with them. By object: the highest-weight modules are Tau Ceti's (R03); the finite subgroups of `SO(3)` stay SatoTateGroups §6.2's and are no longer stated here; the two-eigenvalue theorem and the compact subdirect-product statements are stated nowhere else on `main` or at an open head.

Source independence: changed passages only: 6 passages compared with 1 source (flw-two-eigenvalue: the definition, the four items and the route), none shared beyond what the mathematics forces (the cyclic-block item, a statement of a dozen words). No layer added, removed or reordered, so contents not compared.

Research link: §7.13 is the two-eigenvalue theorem of Freedman–Larsen–Wang (Comm. Math. Phys. 228, 2002), which they use, with Goursat's lemma (§7.14), to prove density of the Jones representations and universality of the `SU(2)` level-3 modular functor. Rests on the source read and on the description of this pull request.

Scope: mainstream mathematics — §7.13 is Theorems 1.1, 1.4, 1.5 of Freedman–Larsen–Wang, Communications in Mathematical Physics 228 (2002), 177–199 (Springer; venue read from the Crossref record of DOI 10.1007/s002200200636); §7.14 is Goursat's lemma (Mathlib) for compact groups. None of the article's authors is the pull request's author.

## Not verifiable

- The published version of the Freedman–Larsen–Wang article was not read; the numbers checked are those of arXiv v1, which the README says it cites.
- The other two folders of the pull request and the description's sentences about them were not checked; each has its own review.

## Source issues

- **Error** in flw-two-eigenvalue at Lemma 1.3, p. 6: the source says the decomposition holds for an element with two eigenvalues of ratio not ±1 in any irreducible representation; it should be assumed faithful (or of finite kernel), as `O(2) × SU(2)` shows; affects a stated result.
- **Misprint** in flw-two-eigenvalue at the proof of Theorem 1.4, p. 7: the source says the pair on the universal cover has the two-eigenvalue property; it should be its two conditions without faithfulness, the kernel being finite and central; affects nothing.

## For the human reviewers

- Placement: §7.13 is the main theorem of one article (Freedman–Larsen–Wang, arXiv math/0103200, Theorem 1.1) and is used by one roadmap, added in the same pull request; whether it belongs in LieGroups Layer 7 or in that roadmap is yours to decide.
