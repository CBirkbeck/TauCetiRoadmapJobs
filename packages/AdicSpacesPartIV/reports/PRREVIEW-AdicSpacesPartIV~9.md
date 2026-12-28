# Review of AdicSpacesPartIV (pull request #9802 at a0af173)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 141 changed lines since `83e3e2c`. The pull request adds one section to this roadmap, §F1.19, and one sentence under the downstream consumers; both are accepted. The previous review of this head had no finding to repair. I recomputed the definitions (linear growth, sums, weak completeness at `p`, the dagger ring, dagger-finite rings), clauses (i) and (iii), the recorded clause (ii), every step of the route and the four Checks, and found no error. Every Mathlib and Tau Ceti declaration the section names exists at the pins with the hypotheses claimed, and the consumer sentence matches CrystalsAndSyntomicWindowsPartIII §1.1(c). There are three small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## C01 — §F1.19 is stated only for rings over `ℤ` at a natural number `p`, which leaves out part of the layer's own setting for weak completions

The weak completions of §F1.5 and the weak formal schemes of §F1.17 live over any complete discrete valuation ring `O_K` with uniformiser `π`, in any characteristic. A reader who wants the comparison for a scheme projective over a weakly complete finitely generated `O_K`-algebra finds it in §F1.19 only when that algebra is dagger-finite at some natural number. It is for `O_K = ℤ_p` (`ℤ_p⟨X⟩†/J` is a quotient of `ℤ[X]†`) and for `O_K` finite over `ℤ_p`. It is not for `O_K = 𝔽_p[[t]]`: a ring dagger-finite at `p` is a quotient of `B†`, so its reduction modulo `p` is a quotient of `B/pB`, of finite type over `𝔽_p`, and at `p = 0` the ring itself is of finite type over `ℤ`. The same excludes `W(k)` with `k` infinite. The route does not seem to use `ℤ`: over `O_K` the dagger rings are noetherian by *weak-completion-presentation* (b) and `π` lies in their Jacobson radical by (d).

One sentence after clause (iii) would do, saying that the same route gives the comparison for `X` projective over a weakly complete finitely generated `O_K`-algebra, with the weak completions of *weak-completion* as the dagger rings. Otherwise a clause could say why the base is `ℤ`.

## C02 — A second section is planned for the end of Layer F1 under the same id, and it states the same basic facts on dagger rings

The pull request's description says that the AbelianDualityAndLiftingPartII package adds its own section at the end of AdicSpacesPartIV Layer F1, on weak completeness relative to a subring, with the id F1.19. The second to merge renumbers its addition and its citations. That section, as its plan describes it, defines linear growth, sums, weak completeness and the weak completion at every `p`, and states `W/pⁿW = A/pⁿA`, the unique extension, `B† = (B ⊗ ℤ_p)†` for `p` prime and that `R′†` is dagger-finite for `R′` of finite type over a dagger-finite `R`. §F1.19 defines and derives the same in its statement (lines 6447–6458) and in the paragraph "Facts on dagger rings" of its route. Whichever lands second would cite the other for them instead of deriving them again.

## C03 — Untouched text: three lists of PerfectoidSpaces sections in README.md are written without a section sign (lines 1590, 2652 and 2654)

The *Needs:* line at 1590 has "PerfectoidSpaces P1.10 and P2.10", and the Dependencies text of Layer R5 has "PerfectoidSpaces P1.10, P2.9–P2.10 and P3.17a.1–P3.17b" and "PerfectoidSpaces P1.1, P1.30–P1.31 and P3.17a.1–P3.17a.4". The tools that build the merge order from these lines are not sure that an id after the first is PerfectoidSpaces's, and would drop it if this roadmap ever had a section of that number. No section here has such a number today, so no edge is lost. The change does not touch these lines. For a separate pull request: "PerfectoidSpaces §§P1.10 and P2.10", "PerfectoidSpaces §§P1.10, P2.9–P2.10 and P3.17a.1–P3.17b", "PerfectoidSpaces §§P1.1, P1.30–P1.31 and P3.17a.1–P3.17a.4".

## N01 — The structure morphism of clause (i) is named `π`, a letter the layer fixes for an element of `K` or the uniformiser of `O_K`

Clause (i), line 6469, against the layer's opening (line 2746). Another letter, say `q : X → Spec R`, would remove the clash.

## N02 — A negative-control Check would show that "dagger-finite" cannot be dropped

Take `R = ℤ`, `p` prime, `ι` a point. Both complexes sit in degree `0`, as `ℤ` and `ℤ† = ℤ_p` (every integer sequence has linear growth with `s = {1}`), and `ℤ → ℤ_p` is not bijective. `ℤ` is not dagger-finite at `p`: `1 − p·1` would be a unit, and `1 − p` is not one for `p ≥ 3`, nor `1 − 2·2 = −3` for `p = 2`. The four Checks present test only cases where the comparison holds.

## N03 — The route uses Krull's intersection theorem without naming it

It is what makes the ideals of a noetherian ring with `p` in its Jacobson radical `p`-adically closed (line 6498, and again for `A†/IA†` in the reduction to the chart rings). The *Needs:* line could name Mathlib `IsHausdorff.of_le_jacobson`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Linear growth, sum, weakly complete at `p` | `p = 0`; `p = 1`; `ℤ` at `p ≥ 2` | `p = 0`: `0ⁿA = 0` for `n ≥ 1`, sum `= x_0`, every ring qualifies. `p = 1`: `⋂ 1ⁿA = A`, only `0`. `ℤ`: `1 − p` or `−3` a non-unit. | consistent with Checks 3, 4 | none |
| `A†` as a subring of `∏ A/pⁿA` | `p = 0`, `p = 1`, `A = ℤ`; closure under product | `A† = A`; `0`; `ℤ_p`. Coefficient of `p^N` in a product of two series: products of ≤ `N + 2` elements, so ≤ `N + 1` of `s ∪ s·s`. | a subring | none |
| Agreement with Tau Ceti `weakCompletion` over `ℤ` | degree ≤ `c(j+1)` against ≤ `n+1` factors | Degree ≤ `c(j+1)` monomial is a product of ≤ `j+1` monomials of degree ≤ `c`; conversely `s` of degree ≤ `D` gives degree ≤ `D(n+1)`. The pin assumes only `[CommRing O] (π : O)`, `[Algebra.FiniteType O S]`. | holds | none |
| `A†` weakly complete; unique extension | double series; two extensions | Product of `k ≤ n+1` sums, coefficient of `p^M`: ≤ `M + k` factors, so total coefficient of `p^N` has ≤ `N + 1`. `ψ(z) ≡ φ(σ_n)` mod `pⁿ` and the target is separated. | holds | none |
| `B† = (B ⊗ ℤ_p)†`, `p` prime | digits of `P_j = Σ_k pᵏ P_{j,k}` | `deg P_{j,k} ≤ c(j+1) ≤ c(j+k+1)`; regrouped coefficient of `p^N` has degree ≤ `c(N+1)` | holds | none |
| `1 − pr` a unit of `B†`, every `p` | `r` arbitrary | `(1 − pr)·Σ_{k<n} pᵏrᵏ = 1 − pⁿrⁿ ≡ 1` mod `pⁿ`; `(rⁿ)` has growth for `s = {r}` | holds | none |
| Noetherianity at `p = q^h` | `p = 4` | `Σ_{j<h} qʲ y_{hn+j}`: ≤ `h(n+1)` factors of `s`, so ≤ `n+1` of products of ≤ `h` | holds | none |
| Noetherianity at `p = p₁p₂` coprime | `p = 6` | `ρ_{n+1} − ρ_n ≡ σ_{n+1} − σ_n ≡ 0` mod `p₁ⁿ`, likewise mod `p₂ⁿ`; in `ℤ[S]` divisible by `pⁿ`, quotient of degree ≤ `n+1` | holds | none |
| `C† = D` dagger-finite | `C = R[Y]/J` | Both maps `B† → C†` extend `B → C†`, equal; `C† → D ⊆ C†` extends `C → C†`, the identity | holds | none |
| `B† = A† ⊗_A B` | Tau Ceti `quotientAlgEquiv` | `(R†/I·R†) ≃ₐ (R/I)†` under `[IsNoetherianRing (weakCompletion π R)]`, the hypothesis the route states | holds | N03 |
| `A → A†` flat | `M → N` injective over `A` | `Â ⊗_{A†}(A† ⊗_A M) = Â ⊗_A M` injective; `Â` faithfully flat over `A†` (`p` in the Jacobson radical) | holds | none |
| (iii) | `ℙ¹_R`, `O`, `O(−2)`; `ι` a point; `ι = ∅`; `F` an infinite sum | `H⁰ = R`, `H¹ = 0` both sides (constant term of a series has linear growth in `R`, `R† = R`); `O(−2)`: `H¹ = R·t₀⁻¹t₁⁻¹` both sides; `R′ = R′†`; `∅` | holds | none |
| (i) | `ℙ¹_R`; `p = 0` | degree `0` and `1` surjectivity of (iii) for `F = O_X`; a tautology at `p = 0` | holds | none |
| (ii), recorded | `Spec k → ℙ¹` meeting both charts | `k × k → k`: kernel the diagonal, onto; chart preimages affine since `ℙ^ι` is separated | holds | none |
| Resolution (Stacks Tag 01Q3 (5)) | ample `O(1)` on `ℙ^ι_R` | images of `Γ(F ⊗ Lⁿ) ⊗ L⁻ⁿ → F`, `n ≥ 1`, sum to `F`: a quotient of a sum of `O(−n)`, `n ≥ 1` | as cited | none |
| Checks 1–4 | point; `ℙ¹_R`; `p = 0`; `p = 1` | `R′ → R′†` bijective; kernel `R`, onto; `A† = A`; `X = ∅` | all true | N02 |
| Consumer sentence (lines 6718–6720) | CrystalsAndSyntomicWindowsPartIII §1.1(c) | (i) used on `A ×_K Spec R` and on `Spec(Alg†)`, (ii) on `Spec Alg` and `Spec T`; (iii) not used | true, names only the use | none |
| Closing remark on *dagger-analytification* and *weak-formal-scheme* (a) | lines 4368, 6361–6366 | F1.8 is over a complete field; the route of F1.17 (a) uses an affine Čech sequence modulo `π^e` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| F1.19 | (no other roadmap on its *Needs:* line) | — | — | it cites §F1.5 and the pinned libraries only |
| consumer sentence | CrystalsAndSyntomicWindowsPartIII §1.1 | yes, in this pull request, step (c) | yes | clauses (i) and (ii), as the sentence says |

- Downstream use: CrystalsAndSyntomicWindowsPartIII §1.1(c), every probe H¹-surjective for rings weakly complete at `p` over `s : K → R`, 5 clauses: `R` dagger-finite → §F1.19's definition; `X` closed in `Spec R × ℙ^ι` → the consumer; chart 1-cocycle and local function → §F1.19's definitions; `c = a + b(j) − b(i)` → §F1.19 (i); vanishing and one element on affines → §F1.19 (ii), Tau Ceti `homologyCechComplexIsoCohomology` and `subsingleton_cohomologyOn_succ_of_isAffineOpen`.
- Library declarations opened at the pins, 12: Tau Ceti `TauCeti.Dagger.weakCompletion` (RingTheory/Dagger/WeakCompletion/Basic.lean), `weakCompletion.quotientPowEquiv`, `weakCompletion.algHom_ext` (…/Quotient.lean), `weakCompletion.quotientAlgEquiv` (…/Presentation.lean), `AdicCompletion.faithfullyFlat_of_le_jacobson` (RingTheory/AdicCompletion/Flat/Basic.lean), `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` (AlgebraicGeometry/Cohomology/Cech/Basic.lean), `…subsingleton_cohomologyOn_succ_of_isAffineOpen` (AlgebraicGeometry/Cohomology/Affine.lean), `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf` (…/TwistingSheaf/GlobalGeneration.lean), `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology`, `topHomologyIso` (…/ProjectiveSpace/LaurentCech.lean); Mathlib `AdicCompletion.flat_of_isNoetherian` (RingTheory/AdicCompletion/AsTensorProduct.lean), `IsHausdorff.of_le_jacobson` (RingTheory/AdicCompletion/Noetherian.lean).
- Source locators checked, 1: Stacks Tag 01Q3, condition (5) (tag 01Q8), read in the Properties chapter (Stacks line 1942 of that chapter's text); the consumer's README gives the same locator and the supplier's References list has the Stacks project. The seeded sample lies in text the change neither touches nor affects.
- Record kept: 141 insertions, no deletion; no heading, layer, item or Lean declaration removed, retitled or renumbered; the new unit stands after §F1.18's Checks and before the layer's Examples with the next free id; no fingerprint changes.
- Automatic checks: the dependency check gives `depcheck: 168 roadmaps, 1150 edges, 0 problem(s)`, no UPWARD or CYCLE line; the section check gives `sections: 0 finding(s) against 83e3e2c0d9d9`; no supplier gap in the added text; nothing changed outside the pull request's two roadmap folders.
- Elaboration: `lake env lean` of `TauCetiRoadmap/AdicSpacesPartIV/Suggested.lean` exits 0 with 43 warnings, each `declaration uses 'sorry'`; the pull request does not change the file, and adds no declaration, so no signature was to compare.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry, AdicSpacesPartII, and for §F1.19's objects the plan of the AbelianDualityAndLiftingPartII package; shared: weak completeness at `p`, the dagger ring, dagger-finite rings, whose statement on main after this merge is AdicSpacesPartIV §F1.19; the package's planned Layer F1 section states them relative to a subring (C02). Nothing else shared.
- Filed text: none found.

Source independence: changed passages only; 6 passages compared with 2 sources (Stacks Tag 01Q3 and the docstrings of the cited Tau Ceti files), none shared beyond formulas and standard names; largest share Stacks, 1 of 1 locators in the change; arrangement not compared, no layer added, removed or reordered.

Research link: Layer F1 is Grosse-Klönne's dagger geometry (J. reine angew. Math. 519 (2000); Duke Math. J. 113 (2002)) and Monsky–Washnitzer weak completion (Ann. of Math. 88 (1968)). §F1.19 compares Zariski Čech cohomology with its weakly complete counterpart over dagger-finite bases, used by CrystalsAndSyntomicWindowsPartIII §1.1(c) toward function-field BSD (README; consumer README).

Scope: mainstream mathematics — the headline targets are carried by Grosse-Klönne, J. reine angew. Math. 519 (2000) (verified from the arXiv journal reference); Birkbeck–Heuer–Williams, Ann. Inst. Fourier 73(4) (2023) (verified on the journal's page); and Huber, Vieweg 1996 (publisher page unavailable). A maintainer has ruled the pull request in scope.

## Not verifiable

- The venue of Huber96 was not read from its publisher's page; it carries untouched headline text only.

Automatic checks set aside as false positives: the check that every backticked name the README presents as this roadmap's own is declared in `Suggested.lean` flagged `TauCeti.Dagger.weakCompletion.algHom_ext`, which §F1.19 cites as a Tau Ceti declaration and which the pinned Tau Ceti declares in RingTheory/Dagger/WeakCompletion/Quotient.lean.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
