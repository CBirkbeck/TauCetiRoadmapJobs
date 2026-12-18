# Review of TopologicalKTheory (pull request #7220 at 8e9b8ed)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `f50dae0`. The change adds one item, T6.10 (the K-theoretic degree), a sentence in the dependency paragraph and a reference entry. I recomputed every statement of T6.10 and all five of its Checks: the definition, functoriality, the formula for linear inclusions, the restriction identity and the character formula. All of them hold. I read the definition and the character formula against Bryan §3.3, Theorem 3.3. There are no findings. There are four small corrections and three format notes, none blocking: the orientation and provider of the sphere degree in T6.10, the convention of Bryan's formula, the description's consumer sentence, and an inherited supplier gap in untouched text. One licence question is left for the human reviewers.

## C01 — T6.10 does not say which orientation the degree d(f^C) uses, or what provides it, and the restriction identity is false for the other orientation

In T6.10 (lines 1991–1993) d(f^C) is "the degree of f^C as a map of oriented spheres". The route takes it from "T4's Bott class on a sphere and the degree" (line 1998). The *Needs:* line (line 2008) names no provider for the degree. The orientation matters. Take G trivial, V = W = ℂ and f the identity. Orient the source by its complex structure and the target the other way. Then d(f) = −1 while α_f = 1, so the identity would read 1 = −1. Only the complex orientations make it true: they are the ones under which T4's β_k, and so the Thom classes λ_(V^C) and λ_(W^C), are the positive generators.

The pinned Tau Ceti has what is needed. `TauCeti.homotopyGroupSphereAddEquiv` (`AlgebraicTopology/Sphere/HomotopyGroup.lean`) identifies π_m(S^m) with ℤ for m ≥ 2, depending on a chosen orthonormal basis. `TauCeti.sphereMapOfDegree` and its homology action (`AlgebraicTopology/Sphere/SelfMapDegree.lean`) give the degree in singular homology. A clause would repair it: "the degree with respect to the orientations given by the complex structures of V^C and W^C (for dimension 0, 1 or 0 according as f(0) = 0 or not)". Add the Tau Ceti declaration to the *Needs:* line. The step that f* multiplies T4's β_k by the degree is the additivity of f ↦ f*β_k for the pinch sum on π_(2k)(S^(2k)). The route could name it in a few words.

## C02 — The README cites Bryan's Theorem 3.3 for the character formula, but Bryan states it in the other Thom-class convention

At lines 1980–1981, Bryan's Theorem 3.3 is cited as the statement of the character formula. Bryan defines λ₋₁β as the alternating sum of exterior powers of β, with no dual. His formula is tr_g(α_f) = d(f^g)·tr_g(λ₋₁(W_g^⊥ − V_g^⊥)) (bryan-1998, §3.3, lines 330–335 of the extraction). So his Bott class restricts at the origin to λ₋₁(V), not λ₋₁(V*). For V = 0, W = t, the inclusion and g = z ∈ S¹, his right-hand side is 1 − z, while the README's is 1 − z̄. Both are correct in their own conventions, and the last Check (lines 2022–2024) already gives the comparison. Adding "(stated there for the Bott class restricting to λ₋₁(V), which conjugates the characters)" at the citation would save a reader checking the source from suspecting a misprint.

## C03 — The description names only §4.3 as the consumer of T6.10, but BauerFurutaInvariants §3.1 uses it too

The description says "`BauerFurutaInvariants` §4.3 consumes it for the `Pin(2)` representation count". BauerFurutaInvariants §3.1 also cites T6.10 in its route (`TauCetiRoadmap/BauerFurutaInvariants/README.md` line 540) and on its *Needs:* line (line 551). That use is the circle inequality behind the definite-form theorem, which is the pull request's main point. Suggested wording: "`BauerFurutaInvariants` §3.1 uses its restriction identity for `S¹`, and §4.3 its character formula for the `Pin(2)` count."

## C04 — Untouched text: T6.1 (line 1656) and the CompactGroups supplier bullet (line 266) still cite `gap:banach-gfinite-density`

This supplier gap was already on main. CompactGroups on main now says that the G-finite vectors, their submodule and the density theorem belong to CompactGroupsPartII §2.1 (`TauCetiRoadmap/RepresentationTheory/CompactGroups/README.md`, the note on G-finite vectors). That section, on main, defines `IsGFinite` and `gFiniteSubmodule` and states the density for a compact Hausdorff group acting on a complex Banach space with continuous orbit maps. Citing CompactGroupsPartII §2.1 at both places, in a separate pull request, would close the gap.

## N01 — In T6.10 the letter K names a closed subgroup (line 1986) beside K-theory, and the letter g names a map (line 1984) and later a group element (line 2004). Using C or H for the subgroup and h for the map would remove both clashes.

## N02 — Untouched text: `Functor.RepresentableBy` at line 888 still lacks its namespace, while the *Needs:* line at 897 writes `CategoryTheory.Functor.RepresentableBy`.

## N03 — Untouched text: the AlgebraicTopology supplier bullet (lines 215–218) names Stage 5.5 only, although T1.6a also uses Stage 4.7 (lines 887 and 896).

## Questions for the author

- T6.10 cites Furuta "§5, the Definition and Lemma 5.2, and Appendix (A.3) to (A.5)". The consumer's reference list gives Proposition 5.1 and Lemmas 5.2 to 5.4, but not the Appendix equations. Do (A.3)–(A.5) state the Thom class, its restriction to the zero section and its multiplicativity, as the reference entry says? I could not open Furuta's paper legally, so I could not check this.

## Verified sound

Previous review (of this folder at an earlier head): it had no findings and no small corrections. Its N01 (line 888) and N02 (lines 215–218) are not repaired. They lie in untouched text and are carried as N02 and N03.

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| T6.10 definition f*λ_W = α_f·λ_V | G = 1, V = W = ℂ; f = id, f = constant ∞ | f* on K̃(S²) = ℤ is ×1, ×0; α = 1, 0 | holds |
| Composition and smash product | S¹: 0 ⊂ t ⊂ 2t; (0→t)∧(0→t) | (1−t⁻¹)·(1−t⁻¹) = (1−t⁻¹)² = e(2t), the direct inclusion 0 → 2t | holds |
| Linear inclusion, α = e(Q) | S¹, 0 → t; G = 1, ℂ → ℂ² | 1−t⁻¹, rank 0 = degree of S⁰→S² (dimensions differ); e(ℂ) = 1−1 = 0 = degree S²→S⁴ | holds |
| Restriction to a closed subgroup | S¹ → 1, mt ⊂ nt | (1−t⁻¹)^(n−m) ↦ 1 if m = n, 0 otherwise = non-equivariant degree | holds |
| Restriction identity | C = S¹, m ≤ n; C = 1; C = ℤ/k | (1−t⁻¹)^(n−m)·(1−t⁻¹)^m = (1−t⁻¹)^n; C = 1: α\|₁ = d(f); ℤ/k true but has zero divisors | holds |
| Unequal dimensions by ψ² | (a,b) = (1,2), (0,1) | 2−4 = −2, 1−2 = −1, nonzero in ℤ, so f* = 0; S⁰→S² pointed is null (S² connected) | holds |
| Sign of d(f^C) | G = 1, V = W = ℂ, f = id, target oriented oppositely | α = 1 against d = −1; with complex orientations d = 1 | C01 |
| Character formula | g = z ∈ S¹ generic, mt → nt; g = j ∈ Pin(2), reps of BauerFurutaInvariants §4.3 | (1−z̄)^(n−m) on both sides; χ_e(c̃)(j) = 1+1 = 2, χ_e(h)(j) = 1−0+1 = 2, ratio 2^(b−2k) | holds |
| Against Bryan Thm 3.3 | V = 0, W = t, inclusion, g = z | Bryan 1−z (λ₋₁(W)); README 1−z̄ (λ₋₁(W*)); conjugate | C02 |
| Check 3 (m > n) | m = 1, n = 0; general | S²→S⁰ pointed is constant at ∞; in the domain ℤ[t,t⁻¹], α(1−t⁻¹)^(m−n) = d gives d = 0 at t = 1 | holds |
| Check 5 (convention) | wedge-only class (−1)^r det(V)·λ_V (Conventions) | (−t)^(n−m)(1−t⁻¹)^(n−m) = (1−t)^(n−m) | holds |
| Dependency sentence "uses T6.7 and nothing after it" | *Needs:* line | T2.5, T4, T5, T6.2, T6.7, all at or before T6.7 | true |
| `nonempty_homotopyGroup_orthogonalGroup_mulEquiv` (untouched headline) | i = 0, 1, 2, 6, 7 | index (i+1)%8 gives ℤ/2, 0, ℤ, ℤ, ℤ/2 = π₁, π₂, π₃, π₇, π₈ of O(n) | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| T6.10 | T2.5 (this roadmap) | line 1255 | yes: ψᵏβ_n = kⁿβ_n including n = 0, naturality under pullback, transport to Kred | — |
| T6.10 | T4 (this roadmap) | line 1536 | yes: all sphere groups, Bott generator | degree comparison: C01 |
| T6.10 | T5 (this roadmap) | line 1551 | yes: zero-section restriction λ₋₁(E*), direct sums | — |
| T6.10 | T6.2 (this roadmap) | line 1676 | yes: R(G), restriction maps | — |
| T6.10 | T6.7 (this roadmap) | line 1933 | yes: R(G) ≃ K_(G,c)(V) with nontrivial action | — |

The changed text cites no other roadmap.

- Source locators checked against the text: Bryan §3.3 and Theorem 3.3, and the attribution to tom Dieck pp. 254–255 (bryan-1998 lines 311–342). Furuta and tom Dieck could not be read.
- Library declarations opened at the pinned Tau Ceti: `TauCeti.homotopyGroupSphereAddEquiv` (`AlgebraicTopology/Sphere/HomotopyGroup.lean`) and `TauCeti.sphereMapOfDegree` with its homology action (`AlgebraicTopology/Sphere/SelfMapDegree.lean`).
- Ownership: no roadmap on main, no other open pull request and nothing at the pins states the K-theoretic degree or tom Dieck's character formula. I searched for "K-theoretic degree", "tom Dieck", "representation sphere" and "character formula". BauerFurutaInvariants, in this pull request, gives it to TopologicalKTheory T6.
- Record: against the merge base, no heading, layer, item or Lean declaration is removed, renumbered or retitled (54 insertions, 1 deletion). Item 10 is appended at the end of T6 with the next free number.
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all pass; the gate listed one gap inherited from main (C04). Elaboration of `TauCetiRoadmap/TopologicalKTheory/Suggested.lean`: exit 0, with the single warning `60:8: declaration uses sorry`. The file is unchanged and its one declaration has no section binder.
- Pull-request text: the TopologicalKTheory sentence ("T6, item 10") agrees with the head. Nothing in this folder is removed or renumbered, and no supplier is added. The consumer list is incomplete (C03).
- No change lies outside the four roadmap folders the pull request owns. The other open pull request that touches this folder leaves its README identical to main's.

Overlap check: read CharacteristicClasses (main and open), GeneralizedCohomology (main and open) and HomotopySpheres (main). None of them plans equivariant K-theory, the K-theoretic degree or its character formula, so nothing is shared. TopologicalKTheory owns T6.10.

Source independence: 5 passages compared with 1 source (changed passages only): the definition, the fixed-point set-up, the character formula, the reference entry and the Checks, against Bryan §3.3–3.4. The longest shared run is 4 words ("Let V and W be"), and the formulae are forced by the mathematics. The change adds 5 locators (Bryan 2, Furuta 2, tom Dieck 1), and the largest share is unchanged from the previous review. Contents were not compared, because no layer is added, removed or reordered.

Research link: the roadmap builds bundle K-theory, complex and real Bott periodicity (Atiyah–Bott 1964; Atiyah 1966) and equivariant Thom isomorphisms (Segal 1968), which the index theorem uses (Atiyah 1968). T6.10 is the tom Dieck degree that Bryan (1998) and Furuta (2001) use for the 10/8 inequality. This rests on the README's overview and references and on Bryan §§3.3–3.4.

Scope: mainstream mathematics — headlines carried by Atiyah–Bott, Acta Math. 112 (1964); Segal, Publ. Math. IHÉS 34 (1968), verified from the Numdam copy; Atiyah, Quart. J. Math. 17 (1966). The addition rests on tom Dieck, LNM 766 (Springer, 1979), and Bryan, Math. Res. Lett. 5 (1998), whose arXiv text I read (venue as the README states it). The cited authors do not include the pull request's author.

## Not verifiable

- Furuta, *Monopole equation and the 11/8-conjecture*, Math. Res. Lett. 8 (2001): the publisher's DOI landing page refused access and there is no open copy, so §5 and Appendix (A.3)–(A.5) were not checked.
- tom Dieck, *Transformation Groups and Representation Theory*, LNM 766, pp. 254–255: paywalled. The attribution is confirmed only through Bryan §3.3.
- Bryan's journal venue and pages: the arXiv record has no journal reference, so they are taken from the README.

## Source issues

- **Misprint** in bryan-1998 at the bibliography, reference [12] (arXiv v1, p. 16): the source dates tom Dieck's LNM 766 to 1970; it should be 1979; affects nothing.

## For the human reviewers

- **Licence.** T6.10 (README lines 1980–1981 and the reference entry) cites Bryan 1998, Furuta 2001 and tom Dieck 1979. `packages/TopologicalKTheory/sources.toml` has no entry for any of them. Furuta's text could not be read from a legal source.
