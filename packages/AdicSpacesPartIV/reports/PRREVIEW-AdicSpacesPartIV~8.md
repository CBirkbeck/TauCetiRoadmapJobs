# Review of AdicSpacesPartIV (pull request #9802 at a0af173)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 141 changed lines since `83e3e2c`. The pull request adds one section to this roadmap, §F1.19, and one line under the downstream consumers. Both are accepted. I recomputed the definitions of weak completeness at `p`, the dagger ring and dagger-finite rings, clauses (i) and (iii), the recorded clause (ii), the whole route and the four Checks, and found no error. That includes the reduction of noetherianity to primes (prime powers, coprime products, `p = 0` and `p = 1`). Every Mathlib and Tau Ceti declaration the section names exists at the pins with the hypotheses claimed. The new consumer line matches how CrystalsAndSyntomicWindowsPartIII §1.1(c) uses the section. There are two small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## C01 — §F1.19 is stated only for rings over `ℤ` at a natural number `p`, which is narrower than the layer's own setting for weak completions

The weak completions of §F1.5 (*weak-completion*, *weak-completion-presentation*) and the weak formal schemes of §F1.17 live over any complete discrete valuation ring `O_K` with uniformiser `π`, in any characteristic. A reader of this roadmap who wants the comparison for a scheme projective over a weakly complete finitely generated `O_K`-algebra therefore finds nothing in §F1.19 for many such `O_K`. Take `O_K = 𝔽_p[[t]]`. It is not dagger-finite at any natural number: at `p` it would be a quotient of `B†/pB† = B/pB`, which is finitely generated over `𝔽_p`, and at `0` a quotient of a ring of finite type over `ℤ`. The same holds for `W(k)` with `k` infinite and perfect. The route seems to go through over `O_K` unchanged: the dagger rings of finite-type algebras are noetherian by *weak-completion-presentation* (b), and the uniformiser lies in their Jacobson radical by (d).

If the author agrees, one sentence after clause (iii) would do. It would say that the comparison, with the same route, holds for `X` projective over a weakly complete finitely generated `O_K`-algebra, with the weak completions of *weak-completion* as the dagger rings. Alternatively, a clause could say that the base `ℤ` at `p` is chosen for the roadmaps that use the section.

## C02 — Two pull requests add a section with the id F1.19 to this layer

The AbelianDualityAndLiftingPartII package plans a section at the end of AdicSpacesPartIV Layer F1, on weak completeness relative to a subring. The pull request's description says that section takes the same id, F1.19. The second to merge renumbers its addition and its citations. As planned, that section also defines linear growth, sums, weak completeness at `p` and the weak completion. It also states `A†/pⁿA† = A/pⁿA`, the extension property and `B† = (B ⊗ ℤ_p)†`. §F1.19 defines and derives the same things in its statement and its route (lines 6447–6458 and the paragraph "Facts on dagger rings"). Whichever section lands second would cite the other for these facts, by the rule that an addition first checks what the supplier already states.

## N01 — The structure morphism of (i) is named `π`, a letter the layer reserves for a fixed element of `K` outside §§F1.5, F1.17 and F1.18

This is in clause (i), line 6469, against the layer's opening, line 2746. A name such as `q : X → Spec R` would remove the clash.

## N02 — A negative-control Check would show that the hypothesis "dagger-finite" cannot be dropped

Take `R = ℤ`, `p` prime and `ι` a point. Both complexes sit in degree `0`, as `ℤ` and `ℤ† = ℤ_p` (every integer sequence has linear growth with `s = {1}`), so they are not quasi-isomorphic. `ℤ` is not dagger-finite at `p`, since it is not weakly complete (`1 − p` is not a unit for `p ≥ 3`, and `1 − 4` is not one for `p = 2`). The present Checks test only cases where the comparison holds.

## N03 — The route uses Krull's intersection theorem without naming it

Krull's theorem is what makes ideals of a noetherian ring with `p` in its Jacobson radical `p`-adically closed. The route uses it at line 6499 and again at line 6531, for the quotient `A†/IA†`. The *Needs:* line could name Mathlib `IsHausdorff.of_le_jacobson`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Linear growth, sums, weakly complete at `p` (line 6448) | `p = 0`, `p = 1`, `ℤ` at `3`, `ℤ` at `2`, `ℤ_p` | `p = 0`: `⋂0ⁿA = 0`, every sequence has sum `x_0`, so every ring qualifies. `p = 1`: `⋂1ⁿA = A`, only `0`. `ℤ`: `1−3 = −2` and `1−4 = −3` are non-units. | holds; matches Checks 3 and 4 | none |
| Dagger ring `A†` ⊆ `∏ A/pⁿA` | `p = 0`, `p = 1`, `A = ℤ`; products | `p = 0`: elements `(0, x₀, x₀, …)`, so `A† ≅ A`. `p = 1`: `0`. `ℤ† = ℤ_p`. A Cauchy product's terms are products of ≤ `n+2` elements of `s`, hence ≤ `n+1` of `s ∪ s·s`. | a subring; holds | none |
| Comparison with Tau Ceti `weakCompletion` | degree `≤ c(j+1)` vs products of ≤ `n+1` | Monomials of degree `≤ ⌈c⌉` serve as `s`; conversely degree `≤ D(n+1)`. Tau Ceti assumes only `[CommRing O] (π : O)`, `[Algebra.FiniteType O S]`. | holds | none |
| Dagger-finite at `p` | `ℤ/p²`, `ℤ`, `ℤ_p[√p]` | `ℤ/p² = ℤ_p/p²` is dagger-finite; `ℤ` is not (not weakly complete); `ℤ_p[√p]` is a quotient of `ℤ[x]†` via `x ↦ √p` | holds | N02 |
| (iii) quasi-isomorphism | `ℙ¹_R` with `O(−1)`, `O(−2)`; `ι` a point; `ι = ∅` | `O(−2)`: `H¹ = R·t₀⁻¹t₁⁻¹` on both sides (one all-negative monomial). `O(−1)`: `H⁰ = H¹ = 0` on both. Point: `R′ = R′†`. `ℙ^∅ = ∅`. | holds | none |
| (i) H⁰- and H¹-surjectivity | `ℙ¹_R`, `F = O_X`; `p = 0` | Both sides give `H⁰ = R` (constants; `R` weakly complete) and `H¹ = 0`; at `p = 0` the statement is a tautology | holds; follows from (iii) | none |
| (ii), recorded as the library's | `R = k`, `g` into both charts of `ℙ¹` | Čech complex `k × k → k`: kernel the diagonal `= k`, surjective so `H¹ = 0`. Preimages of charts are affine (`ℙ^ι` is separated). | holds | none |
| `A†/pⁿA† = A/pⁿA` | `A = ℤ/p²`, a general `A` | Tail `y_m = x_{n+m}` has linear growth for `s ∪ {products of ≤ n+1}`, so `z = σ_n + pⁿz′`; for `A = ℤ/p²`, `A† = A` | holds | none |
| `1 − pr` is a unit in `B†` | any `p` | `(1−pr)·Σ_{k<n} pᵏrᵏ = 1 − pⁿrⁿ ≡ 1` mod `pⁿ`; then `⋂pⁿB† = 0` | holds | none |
| Prime power `p = q^h` | `p = 4`, `q = 2` | `x_n` goes to place `hn`; `y` gives `Σ_{j<h} qʲ y_{hn+j}`, which is a product of ≤ `h(n+1)` elements of `s`, so ≤ `n+1` of `s^{≤h}` | holds | none |
| Coprime `p = p₁p₂` | `p = 6`, `ε₁ = 3` | `ρ_{n+1} − ρ_n ≡ 0` mod `p₁ⁿ` (as `ε_{n+1} ≡ ε_n ≡ 1`) and mod `p₂ⁿ`, so mod `pⁿ` in `ℤ[S]`, with degree ≤ `n+1` | holds | none |
| `C† = D` dagger-finite | `C = R[Y]/J` | Two extensions `B† → C†` agree (uniqueness, since `C†` is separated); `C† → D ⊆ C†` is the identity | holds | none |
| `B† = A† ⊗_A B` | Tau Ceti `quotientAlgEquiv` | `(R†/I·R†) ≃ₐ (R/I)†` under `[IsNoetherianRing (weakCompletion π R)]`, as claimed | holds | N03 |
| `A → A†` flat | noetherian `A` | `Â ⊗_{A†} (A† ⊗_A M) = Â ⊗_A M`. Mathlib instance `AdicCompletion.flat_of_isNoetherian`; Tau Ceti `faithfullyFlat_of_le_jacobson` needs flatness and `J ≤ jacobson`. | holds | none |
| Resolution (Stacks Tag 01Q3 (5)) | ample `O(1)` | (5): the images of `Γ(F⊗Lⁿ)⊗L⁻ⁿ`, `n ≥ 1`, sum to `F`, so `F` is a quotient of `⊕O(−n)`, `n ≥ 1` | holds | none |
| Negative twists | degree `−m`, `|ι|` variables | All-negative monomials exist iff `m ≥ |ι|`, finitely many. Tau Ceti `isZero_homology` (`0<q`, `q+1<card κ` or `−card κ<m`); `topHomologyIso` gives the free module on `negativeExponents`. | holds | none |
| Checks 1–4 | point; `ℙ¹_R`; `p = 0`; `p = 1` | `R′ → R′†` bijective; kernel `R` and onto; `A† = A`; `X = ∅` | all true | N02 |
| Consumer line (line 6718) | CrystalsAndSyntomicWindowsPartIII §1.1(c) | (i) is used on `X = A ×_K Spec R` and on `Spec(Alg†)`, (ii) on `Spec Alg` and `Spec T`; (iii) is unused | true; names only the use | none |
| Remark on *dagger-analytification* | F1.8, line 4368 | That unit states GAGA `H^i(X,F) ≅ H^i(X^†,F^†)` for proper `X` over a complete field | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| F1.19 | (no other roadmap on its *Needs:* line) | — | — | the line cites only §F1.5 and the pinned libraries |
| consumer line | CrystalsAndSyntomicWindowsPartIII §1.1 | yes, at this head, step (c) | yes | clauses (i) and (ii) are used, as the line says |

- Downstream use: CrystalsAndSyntomicWindowsPartIII §1.1(c), "every probe is H¹-surjective for rings weakly complete at `p` over `s : K → R`, `R` dagger-finite", 6 clauses: `R` dagger-finite → §F1.19's definition; `X` closed in `Spec R × ℙ^ι` → the consumer (base change of projectivity); chart 1-cocycle for weakly complete rings → §F1.19's definition; `c = a + db` → §F1.19 (i); vanishing on the affine `Spec Alg` → §F1.19 (ii) (Tau Ceti `homologyCechComplexIsoCohomology`, `subsingleton_cohomologyOn_succ_of_isAffineOpen`); `Alg†` dagger-finite with a compatible function given by one element → §F1.19's route (`C†` dagger-finite) together with (i) and (ii).
- Library declarations opened at the pins: Tau Ceti `TauCeti.Dagger.weakCompletion` (WeakCompletion/Basic.lean), `weakCompletion.quotientPowEquiv`, `weakCompletion.algHom_ext` (WeakCompletion/Quotient.lean), `weakCompletion.quotientAlgEquiv` (WeakCompletion/Presentation.lean), `AdicCompletion.faithfullyFlat_of_le_jacobson` (AdicCompletion/Flat/Basic.lean), `AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` (Cohomology/Cech/Basic.lean), `…subsingleton_cohomologyOn_succ_of_isAffineOpen` (Cohomology/Affine.lean), `AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf` (TwistingSheaf/GlobalGeneration.lean), `TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology` and `topHomologyIso` (ProjectiveSpace/LaurentCech.lean); Mathlib `AdicCompletion.flat_of_isNoetherian` (AdicCompletion/AsTensorProduct.lean) and `IsHausdorff.of_le_jacobson` (AdicCompletion/Noetherian.lean). That makes 12 declarations.
- Source locators checked: Stacks Tag 01Q3 (Properties, Proposition 28.27.13, condition (5)), read on the Stacks project's site; the consumer's README gives this locator. It is the only source locator in the changed text. The seeded sample lies wholly in text this change neither touches nor affects, so it was not checked.
- Record kept: the folder changed by 141 insertions and no deletions; no heading, layer, item or Lean declaration was removed, retitled or renumbered; the new unit sits after §F1.18's Checks and before the layer's Examples, with the next free id. No unit's fingerprint changes.
- Automatic checks: the dependency check reported 163 roadmaps, 1094 edges and 0 problems, with no UPWARD or CYCLE line. The section check reported 0 findings against `83e3e2c`. My full gate run with supplier gaps set to "add" found no gap and failed only on the two false positives listed under Not verifiable.
- Elaboration: `lake env lean` of `Suggested.lean` exits 0 with 43 warnings, all `declaration uses 'sorry'`; this pull request does not change the file.
- Overlap check: read AdicSpacesPartIII, AdicEtaleGeometry and AdicSpacesPartII (the closest lists), and, for §F1.19's objects, the AbelianDualityAndLiftingPartII package's design, CrystalsAndSyntomicWindows (open head) and AbelianDualityAndLifting (open head). Shared: weak completeness at `p`, the dagger ring and dagger-finite rings. Their owner is AdicSpacesPartIV §F1.19, the only roadmap on main to state them. The package's planned Layer F1 section states them relative to a subring (C02). Nothing else is shared.
- Filed text: none found.

Source independence: changed passages only; 6 passages compared with 2 sources (Stacks Tag 01Q3 and the docstrings of the cited Tau Ceti files), with no wording shared beyond formulas and standard names. The one source locator is Stacks Tag 01Q3 (1 of 1). Arrangement not compared: no layer is added, removed or reordered.

Research link: Layer F1 is Grosse-Klönne's dagger geometry (J. reine angew. Math. 519 (2000); Duke Math. J. 113 (2002)) and Monsky–Washnitzer weak completion (Ann. of Math. 88 (1968)). §F1.19 compares Zariski Čech cohomology with its weakly complete counterpart over dagger-finite bases, used by CrystalsAndSyntomicWindowsPartIII §1.1(c) toward function-field BSD (README; consumer README).

Scope: mainstream mathematics — the headline targets are carried by Grosse-Klönne, J. reine angew. Math. 519 (2000) (verified from the arXiv journal reference); Birkbeck–Heuer–Williams, Ann. Inst. Fourier 73(4) (2023) (verified on the journal's page); and Huber, Vieweg 1996 (publisher page unavailable). A maintainer has ruled the pull request in scope.

## Not verifiable

- The venue of Huber96: the publisher's page returned an error. It carries untouched headline text only.

Automatic checks set aside as false positives: the check that every backticked name the README presents as this roadmap's own is declared in `Suggested.lean` flagged `TauCeti.Dagger.weakCompletion.algHom_ext`, which §F1.19 cites as a Tau Ceti declaration and which exists in the pinned Tau Ceti; the check for changes outside the folder, in my own gate run, flagged the three files of CrystalsAndSyntomicWindowsPartIII, a roadmap folder that this pull request adds as its own.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
