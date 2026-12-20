# Review of TopologicalKTheory (pull request #7220 at 8e9b8ed)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `f50dae0`. The change adds one item, T6.10 (the K-theoretic degree), one sentence of the dependency paragraph and one reference entry; the head is the one the previous review read, and it had no findings to repair. I recomputed the definition, the functoriality laws, the linear-inclusion formula, the restriction identity, the character formula and all five Checks, and read the definition and the character formula in Bryan §3.3: all hold, and there are no findings. Accepted; four small corrections and two format notes, none blocking (the orientation behind the sphere degree, the convention of Bryan's formula, the description's consumer sentence, and a supplier gap inherited in untouched text). One licence question is left for the human reviewers.

## C01 — T6.10 does not say which orientations the degree d(f^C) is taken in, and the restriction identity holds only for the complex ones

In T6.10 (lines 1991–1993) d(f^C) is "the degree of f^C as a map of oriented spheres", and the route (line 1998) takes it from "T4's Bott class on a sphere and the degree"; neither says which orientations are meant, and the *Needs:* line (line 2008) names no provider of the degree. An implementer who orients source and target independently gets a false identity: for G trivial, V = W = ℂ and f the identity, with the target oriented against its complex structure, d(f) = −1 while α_f = 1. The identity is true exactly for the orientations of V^C and W^C given by their complex structures, because those are the ones in which T4's β_k, and so λ_(V^C) and λ_(W^C), are the positive generators.

A clause repairs it: "the degree with respect to the orientations given by the complex structures of V^C and W^C (in dimension 0: 1 if f(0) = 0 and 0 otherwise)". The pinned Tau Ceti has the degree: `TauCeti.homotopyGroupSphereAddEquiv` and `TauCeti.sphereMapOfDegree` with its action on homology (`AlgebraicTopology/Sphere/`); naming one of them on the *Needs:* line, and saying in the route that f ↦ f*β_k is additive for the pinch sum, would make the step from the degree to K-theory checkable.

## C02 — Bryan's Theorem 3.3 is cited for the character formula, but it is stated there in the conjugate Thom-class convention

Lines 1980–1981 cite Bryan's Theorem 3.3 as stating the character formula. Bryan takes λ₋₁β to be the alternating sum of the exterior powers of β itself, and his formula is tr_g(α_f) = d(f^g)·tr_g(λ₋₁(W_g^⊥ − V_g^⊥)) (bryan-1998 lines 330–335), where the README has e(V) = λ₋₁(V*). For V = 0, W = t, the inclusion and g = z ∈ S¹ his right-hand side is 1 − z and the README's is 1 − z̄. Each is correct for its own Bott class, and the last Check (lines 2022–2024) already records the comparison; a reader who opens the source at the citation still meets a different formula. Adding at the citation "(stated there for the Bott class that restricts to λ₋₁(V), which conjugates the characters)" settles it.

## C03 — The description names only BauerFurutaInvariants §4.3 as the consumer of T6.10, and §3.1 uses it as well

The description says "`BauerFurutaInvariants` §4.3 consumes it for the `Pin(2)` representation count". BauerFurutaInvariants §3.1 also uses the restriction identity of T6.10, in its route (`TauCetiRoadmap/BauerFurutaInvariants/README.md` line 540) and on its *Needs:* line (line 551): it is the circle inequality behind the definite-form theorem. Text that would be right: "`BauerFurutaInvariants` §3.1 uses its restriction identity for `S¹`, and §4.3 uses it for the `Pin(2)` representation count."

## C04 — Untouched text: README, T6.1 (line 1656) and the CompactGroups supplier bullet (line 266) still cite `gap:banach-gfinite-density`, which CompactGroupsPartII §2.1 on main now states

The gap was on main before this pull request. CompactGroups on main says, in its scope note on G-finite vectors, that roadmaps citing its Layer 5 under that label find the objects in CompactGroupsPartII, and CompactGroupsPartII §2.1 ("G-finite vectors in Banach representations", `TauCetiRoadmap/RepresentationTheory/CompactGroupsPartII/README.md`) states the predicate, the submodule and the density for a compact group on a Banach space. Citing CompactGroupsPartII §2.1 at both places, in a separate pull request, closes it.

## N01 — In T6.10 the letter K is a closed subgroup (line 1986) beside K-theory, and g is a map (line 1984) and then a group element (line 2004); H for the subgroup and h for the map would remove both clashes.

## N02 — Untouched text: README, T1.6a (line 888) writes `Functor.RepresentableBy` without its namespace, while its *Needs:* line (line 897) writes `CategoryTheory.Functor.RepresentableBy`.

## Questions for the author

- T6.10 cites Furuta "§5, the Definition and Lemma 5.2, and Appendix (A.3) to (A.5)" for the Thom class, its restriction to the zero section and its multiplicativity. Do (A.3)–(A.5) state those three facts? No legal copy of Furuta's paper could be read, so the locators are unchecked.

## Verified sound

Previous review (same head): no findings. Its small corrections and format notes were not repaired (the head has not changed); those I verified again are carried above.

Seeded sample: T2.0 and T7.0 lie in untouched text that the change does not affect, so they were not re-read at their sources in this review of the change.

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| T6.10 definition f*λ_W = α_f·λ_V | G = 1, V = W = ℂ: f = id, f = constant ∞ | f* on K̃(S²) = ℤ is ×1, ×0; α = 1, 0 | holds |
| Composition, smash product | S¹: 0 ⊂ t ⊂ 2t; (0→t)∧(0→t) | (1−t⁻¹)(1−t⁻¹) = (1−t⁻¹)² = e(2t) for 0 → 2t | holds |
| Linear inclusion, α = e(Q) | S¹: mt → nt; G = 1: ℂ → ℂ² | λ_W = λ_V⊠λ_Q restricts to e(Q)λ_V: (1−t⁻¹)^(n−m); e(ℂ) = 1−1 = 0 = f* on S²→S⁴ | holds |
| Restriction identity | C = S¹, m ≤ n; C = 1; constant map | (1−t⁻¹)^(n−m)(1−t⁻¹)^m = (1−t⁻¹)^n, d = 1; C = 1: α|₁ = d(f); 0·e(V) = 0·e(W) | holds |
| Unequal dimensions via ψ² | (a,b) = (1,2), (0,1), (2,1) | (2ᵃ−2ᵇ)c = 0 with 2ᵃ−2ᵇ = −2, −1, 2 ≠ 0 in ℤ, so c = 0; T2.5 gives ψᵏβ_n = kⁿβ_n incl. n = 0 | holds |
| Orientation of d(f^C) | G = 1, V = W = ℂ, f = id, target reversed | α = 1, d = −1; complex orientations d = 1 | C01 |
| Character formula | g = z ∈ S¹ generic, mt → nt; g = 1 | both sides (1−z̄)^(n−m); g = 1: C = 1, V_C^⊥ = 0, χ_α(1) = d(f) | holds |
| χ_(e(V_C^⊥))(g) ≠ 0 | g with eigenvalues μ ≠ 1 on V_C^⊥ | Π(1−μ̄) ≠ 0; V^C = V^g since C is the closure of ⟨g⟩ | holds |
| Against Bryan Thm 3.3 | V = 0, W = t, g = z | Bryan 1−z (λ₋₁W); README 1−z̄ (λ₋₁W*) | C02 |
| Check 3 (m > n) | m = 1, n = 0; general | f(0) = 0 gives d = 1; α(1−t⁻¹)^(m−n) = 1 fails at t = 1 (0 ≠ 1) | holds |
| Check 5 (convention) | m = 0, n = 1 | λ₋₁(t) = 1−t against λ₋₁(t*) = 1−t⁻¹; conjugates | holds |
| Dependency sentence "uses T6.7 and nothing after it" | the *Needs:* line | T2.5, T4, T5, T6.2, T6.7: all at or before T6.7; T2.5 needs T5, no cycle | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| T6.10 | T2.5 (this roadmap) | line 1255 | yes: ψᵏ(β_n) = kⁿβ_n including n = 0, naturality under pullback | — |
| T6.10 | T4 (this roadmap) | line 1536 | yes: sphere groups and the Bott generator | degree: C01 |
| T6.10 | T5 (this roadmap) | overview and line 1551 | yes: restriction to the zero section is λ₋₁(E*) | — |
| T6.10 | T6.2 (this roadmap) | T6 item 2 | yes: R(G) and restriction | — |
| T6.10 | T6.7 (this roadmap) | line 1933 | yes: R(G) ≃ K_(G,c)(V) for nontrivial actions | — |

The changed text cites no other roadmap.

- Source locators checked against the text: 3 (Bryan §3.3; Theorem 3.3; the attribution to tom Dieck pp. 254–255), at bryan-1998 lines 311–342. Furuta and tom Dieck not readable.
- Library declarations opened at the pinned Tau Ceti: `TauCeti.homotopyGroupSphereAddEquiv`, `TauCeti.sphereMapOfDegree` (`AlgebraicTopology/Sphere/`).
- Cross-roadmap: the consumer's citations of T6.10 (BauerFurutaInvariants §§3.1, 4.3 and its supplier contract) agree with the item as stated; no other roadmap, on main or open, states the K-theoretic degree (searched "K-theoretic degree", "tom Dieck").
- Record: against the merge base no heading, item or Lean declaration is removed, renumbered or retitled (54 insertions, 1 deletion); item 10 takes the next free number of T6.
- Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Section check: `sections: 0 finding(s) against f50dae0cdcdd`; two non-blocking NO-NEEDS lines (T2.5, T6.7), both untouched text of a roadmap on main.
- Automatic checks all passed; elaboration of `TauCetiRoadmap/TopologicalKTheory/Suggested.lean`: exit 0, only warning `60:8: declaration uses sorry`. The file is unchanged; its one declaration has no section binder.
- Pull-request text: the TopologicalKTheory sentence agrees with the head except for the consumer list (C03); nothing in the folder is removed or renumbered, no supplier added; no change outside the four folders the pull request owns.

Overlap check: read CharacteristicClasses (main and open), GeneralizedCohomology (main and open), IndexTheory (main); nothing shared: none states equivariant K-theory of representation spheres or the K-theoretic degree, which TopologicalKTheory T6.10 owns.

Source independence: 5 passages compared with 1 source (changed passages only: the definition, the fixed-point set-up, the character formula, the reference entry, the Checks, against bryan-1998 §3.3), none shared beyond a 4-word run; the change adds 5 locators (Bryan 2, Furuta 2, tom Dieck 1) and the largest share is unchanged; contents not compared, since no layer is added, removed or reordered. Furuta and tom Dieck could not be read.

Research link: the roadmap builds bundle K-theory, Bott periodicity (Atiyah–Bott 1964; Atiyah 1966) and the equivariant Thom isomorphism (Segal 1968) used by the index theorem (Atiyah 1968); T6.10 is tom Dieck's degree that Bryan (1998) and Furuta (2001) use for the 10/8 inequality. Rests on the README's overview and references and on Bryan §§3.3–3.4.

Scope: mainstream mathematics — headlines carried by Atiyah–Bott, Acta Math. 112 (1964); Segal, Publ. Math. IHÉS 34 (1968), verified from the Numdam copy; Atiyah, Quart. J. Math. 17 (1966). The addition rests on tom Dieck, LNM 766 (Springer, 1979), and Bryan, Math. Res. Lett. 5 (1998), whose arXiv text I read (venue as the README states it). The cited authors do not include the pull request's author.

## Not verifiable

- Furuta, *Monopole equation and the 11/8-conjecture*, Math. Res. Lett. 8 (2001): the sources service found no legal copy; §5 and Appendix (A.3)–(A.5) unchecked.
- tom Dieck, LNM 766, pp. 254–255: paywalled; the attribution is confirmed only through Bryan §3.3.
- Bryan's journal venue and pages: the arXiv text carries no journal reference; taken from the README.

## Source issues

- **Misprint** in bryan-1998 at the bibliography, reference [12] (arXiv v1, p. 16): the source says tom Dieck's Lecture Notes in Mathematics 766 appeared in 1970; it should be 1979; affects nothing.

## For the human reviewers

- **Licence.** T6.10 (README lines 1980–1981 and the reference entry) cites Bryan 1998, Furuta 2001 and tom Dieck 1979; the roadmap's source manifest records none of them, and Furuta's text could not be read from a legal place.
