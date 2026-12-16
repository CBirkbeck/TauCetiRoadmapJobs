# Review of AutomorphicFormsOnReductiveGroups (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 89 lines changed since `b02b7ee`. The two supplier gaps the README inherited from `main` are closed by citations of sections that exist on `main` and state what is used: CompactGroupsPartII §2.1 for the orbit-span predicate and Banach density, and LieHighestWeight §9.2 for the reductive centre and Harish-Chandra isomorphisms; the new derivation of `χ_λ=χ_μ ⟺ μ∈Wλ` in the supplier contract is correct. Accepted with one small correction (a sentence of CompactGroupsPartII that this change leaves out of date) and no format note; nothing is left for a human to decide.

## C01 — CompactGroupsPartII's consumer paragraph still says that this roadmap records the density theorem as a supplier gap

In CompactGroupsPartII's Downstream consumers (lines 1351–1357 of its README, which this pull request does not change) the entry for this roadmap reads "It records that contract as the supplier gap (gap:banach-gfinite-density)". At this head the README of AutomorphicFormsOnReductiveGroups has no such gap: §2.1, its *Needs:* paragraph and the supplier contract cite CompactGroupsPartII §2.1 directly, so a reader who follows that sentence finds nothing. The rest of the entry (the names `IsGFinite`, `gFiniteSubmodule`, `gFinite_add`, `gFinite_smul`, `gFinite_map`, `gFiniteSubmodule_dense`) stays true. The sentence would read "It cites §2.1 for that contract: the predicate …"; it lies in another roadmap's old text, so it is for a revision of CompactGroupsPartII and does not block this folder.

## Previous findings

The previous report (of `b02b7ee`) had no finding; its small correction is accounted for here.

- C01 — repaired: no `gap:` token and no "must provide" remains; lines 23, 25, 279–301, 325–329, 510, 1347 and the contract paragraphs at 1389 and 1391 cite CompactGroupsPartII §2.1 and LieHighestWeight §9.2, both on `main`.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| Supplier contract for LieHighestWeight §9.2 (changed): `χ_λ=χ_μ` exactly when `μ∈Wλ`, `χ_λ` the central character of the Verma module of highest weight `λ−ρ` | `sl₂`, `ρ=1`: `λ=1`, `μ=−1`; `gl₁` (`𝔤'=0`); `gl₂` with central coordinates differing | Pinned dot action `w·ν=w(ν+ρ)−ρ`, so `w·(λ−ρ)=wλ−ρ`. `sl₂`: highest weights `0`, `−2`; `s·0=−2`; Casimir `ν(ν+2)` gives `0`, `0`. `gl₁`: `W=1`, `χ_λ=χ_μ ⟺ λ=μ` | true; the `ρ`-shift matches the pin |
| Same paragraph: `χ_λ` is evaluation at `λ|_𝔷` on `S(𝔷)` tensored with the central character for `𝔤'` | two characters `ψ₁⊗ψ₂`, `ψ₁'⊗ψ₂'` of `S(𝔷)⊗Z(U(𝔤'))` | restricting to `a⊗1` and `1⊗b` separates the factors: equal iff `λ|_𝔷=μ|_𝔷` and `μ|_𝔥'∈W λ|_𝔥'`; `W` fixes `𝔷`, so iff `μ∈Wλ` | true in both directions |
| Supplier contract for CompactGroupsPartII §2.1 (changed): `gFiniteSubmodule_dense` for compact Hausdorff `K`, complex Banach `E`, continuous orbit maps | that section's hypotheses; `ℤ` on `ℓ²(ℤ)` as non-compact control; rotations on `C(S¹)` | section assumes compact Hausdorff `G`, complete complex normed `E`, orbit maps continuous, no operator-norm continuity; point mass on `ℤ` has infinite orbit span; `‖R_θ−1‖=2` yet trigonometric polynomials dense | hypotheses agree with the contract as written |
| Headline `compactFinite_dense_locallyConvex` (docstring of the module changed, statement not) | elaboration at this head | one warning, `sorry` at 47:8; the declaration's lines are not in the diff | unchanged |

The rows of the previous reports for untouched statements stand as in the previous review, of `b02b7ee`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 (and How to read the build, Layer 2 Dependencies, Downstream consumers, Scope and ownership, supplier contract) | CompactGroupsPartII §2.1 | yes, on `main` ("2.1 G-finite vectors in Banach representations") | yes | defines `IsGFinite`, `gFiniteSubmodule`, proves `gFiniteSubmodule_dense`; names the three API facts as this roadmap's names for them |
| §2.1 | CompactGroups Layer 5 (Peter–Weyl approximation) | yes, on `main` ("Layer 5: the Peter-Weyl theorem") | yes | the clause is now separate from the density citation |
| §2.1 | ArithmeticLocallySymmetricSpaces ALS.F.5 | yes, on `main` ("ALS.F.5 Lie algebra cochains, relative cochains and invariant forms") | yes | gives the pair of a real Lie algebra with a compact Lie group acting on it and the `(𝔤, K)`-modules over it; ALS.F.7 calls them the compatible modules of ALS.F.5 |
| §2.1 | LieGroups Layers 0 and 2 | yes, on `main` ("Layer 0: the exponential map and one-parameter subgroups", "Layer 2: the closed-subgroup (Cartan) theorem") | yes | Layer 0 gives `lieExp` and smoothness of continuous one-parameter subgroups; Layer 2 §2.3 extends the Lie map to every continuous homomorphism, which is the infinitesimal criterion used |
| §2.2 (and How to read the build, Layer 2 Dependencies, Scope and ownership, Tau Ceti contract, supplier contract) | LieHighestWeight §9.2 | yes, on `main` and at this head (this pull request changes other sections of that README, none in §9.2) | yes | `U(L)≃Sym(z(L))⊗U([L,L])`, its restriction to centres, the reductive raw/dot and translated/ordinary isomorphisms, both filtration directions, central-character evaluations with their diagrams |
| §2.2 | LieHighestWeight §§7.1, 7.2 | yes | yes | §7.1 states the dot-orbit theorem and names `TauCeti.vermaCentralCharacter_eq_iff` |
| §2.2 | ArithmeticLocallySymmetricSpaces ALS.F.7 | yes, on `main` ("ALS.F.7 Algebraic weights and cohomological representations at infinity") | yes | its API lists `LocallySymmetric.cohomologicalRepresentation.finiteInfinitesimalCharacter` as the finite-fibre theorem, the name §2.2 cites |

- Library declarations opened at the pin: `TauCeti.vermaCentralCharacter_eq_iff` in `TauCeti/Algebra/Lie/HighestWeight/CentralCharacter/Isomorphism.lean` (`χ_lam=χ_mu ↔ ∃ w, dotAction … w lam = mu`, with `w·lam=w(lam+ρ)−ρ`).
- Source locators: the diff adds or changes none; no target of the seeded sample (§§0.1a, 1.1, 2.3, 2.5, 4.1, 4.4, 4.5, 5.5, 6.4, 6.5, 6.7, 6.8, 7.3, 7.3a, 7.7) lies in a changed passage.
- Cross-roadmap citations resolved: 7 (the table).
- Record check: against the merge base the folder changes README (39 lines) and `Suggested.lean` (8 lines, docstring only); 0 headings and 0 declarations added, removed or retitled; 8 layers on both sides. `PROGRESS.md` and `STATUS.md` changed only through the merge of `main`.
- Changes outside the folder: every file the pull request changes against `main` lies in a roadmap folder the pull request owns.
- Automatic checks: all passed (the bare `import Mathlib` note is not a remark). Dependency check: `depcheck: 38 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. CompactGroupsPartII is on `main`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (47:8).
- Pull request text: the live description was read in full. Its paragraph on this roadmap ("the two supplier gaps of its README on main close …") agrees with the diff clause by clause: the places it lists are the places changed, CompactGroupsPartII is named as a new supplier, and the derivation through `TauCeti.vermaCentralCharacter_eq_iff` is the one in the contract. The list entry "no layer is divided" still holds.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, GL2AutomorphicRepresentationsAndTransfer; nothing shared (the change adds no object: the orbit-span predicate and Banach density are CompactGroupsPartII §2.1's, the reductive centre isomorphisms LieHighestWeight §9.2's, and this roadmap keeps only the locally convex extension; no cited id is dropped by an open pull request and this pull request drops none here).

Source independence: changed passages only; 3 passages compared (the two contract paragraphs and the module docstring) with the two supplier sections they cite and no external source, none shared; largest share Bernstein–Krötz, 22 of about 90 named locators (count carried from the earlier review); no layer added, removed or reordered, so contents not compared.

Research link: Layer 2's Casselman–Wallach globalization follows Bernstein–Krötz (2014); Flath factorization (§3.5) and Clozel's rationality theorem (1990, §5.7) feed the rationality argument of Allen–Calegari–Caraiani–Gee–Helm–Le Hung–Newton–Scholze–Taylor–Thorne (2023, §7.1) that AutomorphicGaloisRepresentationsPartII §AG2.0.9 states. Rests on the README's references and §AG2.0.9 as read.

## Not verifiable

- Borel–Jacquet, §1.1, p. 189 (cited in §2.2 "for the role of the centre", untouched by the diff) and §4.1, p. 194 (§4.1): no readable copy, as in the previous reviews.
- The description's totals (unresolved-citation and cycle counts) were not recounted.

## Source issues

- none

## For the human reviewers

- none
