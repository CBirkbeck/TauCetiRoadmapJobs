# Review of CohomologyOfGroupSchemesAndCurrentAlgebras (pull request #7144 at 4c0f596)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 92 lines changed since `397e5be`. Both findings of the previous review are repaired: `Suggested.lean` now states the relative vanishing `Hⁿ(L[t], L; k) = 0` for `n > 0` on Tau Ceti's relative Chevalley–Eilenberg cohomology, and the `*Needs:*` line of 4.4 keeps all thirteen KacMoody sections. Every Tau Ceti declaration that the change moves to "pinned revision" is at the pin. One small correction and one format note remain, both carried over and neither blocking; there is one question for the author. Nothing is left for a human to decide.

## C01 — Two bullets of the module docstring still call absent what the README, as changed here, names at the pin

Carried over from the previous review (its C05); the change makes the contradiction sharper, because Convention 2 and the supplier contracts now say these carriers are pinned. In `TauCetiRoadmap/CohomologyOfGroupSchemesAndCurrentAlgebras/Suggested.lean`, the bullet on 1.5 says "the Hochschild complex of a comodule is absent at the pins" (lines 46–47); the pin has `TauCeti.Comodule.hochschildComplex` (`Algebra/Coalgebra/Comodule/Hochschild/Complex`) and `TauCeti.Comodule.Cohomology.cochainComplex`. The last bullet says "the coordinate Hopf algebra of the positive loop group `L⁺G` is absent at the pins" (line 71); the pin has `TauCeti.HopfAlgebra.positiveLoopHopfAlgebra` (`Algebra/AlgebraicGroup/LoopGroup/Jet`), which the README's contracts list.

A reader of the file concludes that these carriers are still to be built. For 1.5 the other reason given (no convergence of spectral sequences in Mathlib) stands by itself, so deleting the clause makes the bullet true. For 5.4 the reason given is the only one: either name what is still missing, or decide whether the arc-group theorem belongs in the file.

## N01 — Untouched text: the last sentence of Layer 1's Examples draws a conclusion that does not follow

Carried over (the previous review's N03). README, Layer 1, Examples (line 318): "so nothing in Layer 1 sees the characteristic" follows a clause showing that the value depends on the characteristic. Presumably: Layer 1's statements hold in every characteristic while the values differ.

## Questions for the author

- The docstring's new reason for not stating the comparison of 5.2 is the absence of Levi complements of arbitrary smooth connected groups. For `G` reductive the README takes `𝔩 = 𝔤`, the constant jets, and needs no Levi complement. Is the reductive case, say `Hⁿ(J_N SL₂, k) ≅ Hⁿ(𝔰𝔩₂[t]/t^N, 𝔰𝔩₂; k)`, statable against `relativeCohomology` at the pin? I did not write the statement, so I do not know what else it would need.

## Previous findings

- R01 — repaired: `subsingleton_relativeCohomology_currentAlgebra` and `constantCurrents` are in `Suggested.lean` with the import of `Relative/Basic`; the docstring bullet now covers 3.4 and 5.2 only, for want of Levi complements of smooth connected groups.
- R02 — repaired: "KacMoody §§0.1–0.2 (…), KacMoody §§1.1–1.4 (…), KacMoody §§2.1–2.3 (…), KacMoody §§3.1–3.4 (…)"; the citation reader drops none of them at this head.
- C01 — repaired: Convention 10 reads "A Tau Ceti declaration named in this README is in the pinned revision"; the "later than the pinned revision" heading and the clauses of the Summary and Convention 2 are gone.
- C02 — repaired: the 4.4 bullet names "the Levi subalgebras and nilradicals of a parabolic other than the Borel, or Lie algebra homology"; the Garland bullet no longer says "degrees at most two".
- C03 — repaired: "the adjoint action on `Λ^p 𝔲_J`" and "a finite-dimensional `𝔭_J`-module `V`".
- C04 — repaired: "For the Serre presentation of a given split semisimple Lie algebra, the case ArithmeticLocallySymmetricSpaces ALS.4.5 uses, the identification is Serre's theorem (`TauCeti.serreLiftEquiv`)".
- C05 — not repaired: the docstring bullets on 1.5 and on 5.4–5.5 are unchanged (C01 here).
- N01 — repaired: "(Kostant 1961, Theorem 5.14)".
- N02 — repaired: "and with Theorem 9.11 alone in arXiv:2312.02584".
- N03 — not repaired: untouched text (N01 here).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| `subsingleton_relativeCohomology_currentAlgebra` (new) | `L = 𝔰𝔩₂`, `n = 1, 2`; weight `0` | weight `d` piece is `Hⁿ(tL[t])_d^L`; `Hⁿ(t𝔰𝔩₂[t]) = L(2n)`, invariants `0` for `n ≥ 1`; weight `0`, `n > 0`: `Λⁿ_0 = 0` | true |
| same, degree zero (docstring: "it is `k`") | `n = 0` | `relativeCohomologyZeroEquiv`: `H⁰ = M^{L[t]} = k`, not subsingleton; excluded by `0 < n` | sound |
| same, one-tactic probe | `infer_instance`, `simp`, `exact inferInstance`, `subsingleton` | all four fail | not padding |
| `constantCurrents` (new) | `1 ⊗ x` | member, proved in a scratch copy from `(1 : k) ⊗ x` by `simp`; the map is `a ⊗ x ↦ a·1 ⊗ x`, range `1 ⊗ L` | the intended object |
| `relativeCochains` at the pin against Convention 3 | definition opened | conormal to `H` (vanish with one argument in `H`) and `⁅y, ω⁆ = 0` for `y ∈ H`: both clauses of Convention 3 | agrees |
| elaborated signature of the new theorem | `#check` output | binders `[CharZero k] [FiniteDimensional k L] [HasTrivialRadical k L] (n) (0 < n)`, none lost | agrees with 4.5 |
| Convention 10, "pinned revision" (changed) | 34 declaration names of the folded list and the docstring | each found at the pin in the file the contracts give | sound |
| docstring: no Levi complements of smooth connected groups; no parabolic of a Kac–Moody algebra but the Borel; no Lie algebra homology | pin searched by object | `Dynamic/LeviDecomposition` (cocharacter only), `Lie/LeviDecomposition/Solvable` (Lie algebras), `KacMoody/Borel` only; no homology definition under `Algebra/Lie` | sound |
| 4.4 `*Needs:*` line (changed) | citation reader at this head | 145 citations read, 145 kept; KacMoody 0.1, 0.2, 1.1, 1.4, 2.1, 2.3, 3.1, 3.4 read as range ends, none dropped | R02 repaired |
| 4.4 "adjoint action on `Λ^p 𝔲_J`" (changed) | `A = (2)`, `J = ∅`, `p = 1` | `h` acts on `e` by `+2`, on `Hom(ke, L(n))` by weight `−2` shift: `H¹` of weight `−n−2 = s·n` | sound |

The rows for untouched statements stand as in the previous review, of `397e5be`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | KacMoody §0.1 | yes, main | yes: symmetrizable data, restriction to `J` | — |
| 4.4 | KacMoody §0.2 | yes, main | yes: rational realizations, enlargements | — |
| 4.4 | KacMoody §1.1 | yes, main | yes: presented algebra, Levi embeddings, central splitting | kept by the reader now |
| 4.4 | KacMoody §1.2 | yes, main | yes: triangular decomposition, root spaces | — |
| 4.4 | KacMoody §1.3 | yes, main | yes: invariant form and its transport | — |
| 4.4 | KacMoody §1.4 | yes, main | yes: Chevalley involution | — |
| 4.4 | KacMoody §2.1 | yes, main | yes: Weyl group as a Coxeter group | kept by the reader now |
| 4.4 | KacMoody §2.2 | yes, main | yes: inversion sets | — |
| 4.4 | KacMoody §2.3 | yes, main | yes: minimal coset representatives | — |
| 4.4 | KacMoody §3.1 | yes, main | yes: Verma and simple highest-weight modules | kept by the reader now |
| 4.4 | KacMoody §3.2 | yes, main | yes: integrability | — |
| 4.4 | KacMoody §3.3 | yes, main | yes: category `O`, complete reducibility | — |
| 4.4 | KacMoody §3.4 | yes, main | yes: restricted and contravariant duals | — |
| 4.4 (Setting, finite type) | ArithmeticLocallySymmetricSpaces ALS.4.5 | yes, at this head | consumer, not supplier: its `*Needs:*` cites §4.4 | — |
| `Suggested.lean` docstring | ReductiveGroups Layer 6A | yes, at this head | yes: Levi complements in characteristic zero (6A.4) | — |

- Source locators checked against the text: none new; the change alters two locators' wording only (Kostant 1961, Theorem 5.14, already in the References; the note on arXiv:2312.02584, as the previous review read it).
- Library declarations opened at the pin: 34 names of the contracts and the docstring located; `relativeCochains`, `relativeCohomologyZeroEquiv`, `positiveLoopHopfAlgebra`, `KacMoody/Borel` and `Dynamic/LeviDecomposition/Basic` read.
- Cross-roadmap citations resolved: KacMoody §§0.1–3.4 on `main`; ALS.4.5 and ReductiveGroups Layer 6A at this head.
- Dependency check: `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f08197e432f6 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: five warnings, all `sorry`; no error. The worker's automatic checks all passed. The signature comparison flags `tangentLieAlgebra` and `differentiatedModule` as losing `[Module.Flat R A]`, which neither uses: untouched, as in the previous review.
- No file outside the three roadmap folders of the pull request is changed; no layer or item of the README at `f08197e` is removed, retitled or renumbered.
- The pull request's title and description, read against this head for this folder: the folded "pinned revision" list, Convention 10, the relative vanishing with `constantCurrents`, the reason for 3.4 and 5.2, and the Gabber–Kac and Serre sentences all agree with the text. The conflict with the pin-bump pull request in this folder's README is stated in the merge-order paragraph.
- Duplication: `constantCurrents` and the relative vanishing are declared in no other roadmap's `Suggested.lean` and are not in the pinned libraries.

Overlap check: read KacMoody, ReductiveGroups, AffineLieAlgebras and ArithmeticLocallySymmetricSpaces; Kostant's theorem for nilradicals is owned here (4.4) and consumed by ALS.4.5; the Serre presentation, its Gabber–Kac transport, Weyl groups and highest-weight modules are KacMoody's; nothing else shared.

Source independence: changed passages only; 5 passages compared (the finite-type sentence of the Setting of 4.4, the cohomological form's route, the sentence added to 4.5, the two new docstrings, the rewritten docstring bullets) with 1 source read (A1509.01976 §2.7), none shared; Kac's book, Gabber–Kac 1981 and Kostant 1961 could not be read. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 is Garland and Lepowsky's theorem (1976, Theorems 8.5–8.6) by Kostant's Laplacian in Kumar's form (1984, 2002), resting on the Gabber–Kac theorem (1981); its finite-type case, Kostant 1961, is consumed by ArithmeticLocallySymmetricSpaces ALS.4.5 for boundary cohomology. Rests on the README's References and that roadmap.

Scope: mainstream mathematics — the change adds no target; its new source is Gabber–Kac, Bull. Amer. Math. Soc. (N.S.) 5 (1981), verified from its Crossref record; Kostant, Ann. of Math. 74 (1961) and Garland–Lepowsky, Invent. Math. 34 (1976) as the previous review verified them. The pull request's author matches no cited author.

## Not verifiable

- Kac, *Infinite-dimensional Lie algebras*, Proposition 1.7 and Theorem 9.11; Gabber–Kac 1981; Kostant 1961, Theorem 5.14; Kumar 1984, 2002: not read (no legal copy), as in the previous review.
- The seeded sample (1.3–1.5, 2.1, 2.4–2.6, 3.3, 4.2–4.4, 5.1, 5.2, 5.4, 5.5): the change alters no locator in these sections (in 4.4 it adds "Theorem 5.14" to a citation of Kostant 1961 that the References already carry); their locators were not re-read.

## Source issues

- none

## For the human reviewers

- none
