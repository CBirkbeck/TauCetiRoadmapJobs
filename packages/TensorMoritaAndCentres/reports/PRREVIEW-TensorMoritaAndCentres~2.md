# Review of TensorMoritaAndCentres (pull request #4743 at e65bb5a)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. The rewritten converse (3.3) is correct and agrees with Ostrik–Utiralova and Coulembier–Stroiński–Zorman at the cited locators, and it settles the dimension-count half of the earlier R01; but the Frobenius–Perron theory it now rests on is taken from TensorFibreFunctorsAndReconstruction, which itself consumes 2.1 of this roadmap, so the two roadmaps supply each other. Still open from the previous review: no target gives `C ⊠ C^rev` its tensor-category structure, the module 2-equivalence of 2.2 is not stated, and the folder has no `Suggested.lean`. There are nine small corrections and three format notes, none blocking; nothing mathematical is left for a human to decide.

## R01 (P1) — The centre construction of 3.1, and now its dimension identities, use a tensor-category structure on `C ⊠ C^rev` that no target provides

An implementer of 3.1 must apply Layer 1 to `C ⊠ C^rev` (line 116: the centre is "the dual of the regular `C ⊠ C^rev` action"), and the sentence added at lines 127–130 asks for the "Deligne-product FP-dimension identities", which need the Grothendieck ring of `C ⊠ C^rev`: in [EGNO] the proof of Proposition 7.16.5(ii) computes in `C ⊠ C^op` with simple objects `X ⊠ Y` and projective covers `P(X) ⊠ P(Y)`. Layer 2.1 builds the finite Deligne product as a linear category with a universal property only. No target here, none in FiniteTensorAndExactModuleCategories at its open head (it has no Deligne product at all), and nothing at the pins states that the product of two finite tensor categories is a finite tensor category.

Smallest change: add to 2.1 (or to 3.1) the target that for finite tensor categories `C`, `D` over the algebraically closed field, `C ⊠ D` is a finite tensor category (monoidal structure, rigidity, simple unit), with its simple objects and projective covers ([EGNO] Proposition 4.6.1 and Corollary 4.6.2), and list it in the *Needs:* line of 3.1.

## R02 (P2) — This roadmap and TensorFibreFunctorsAndReconstruction now supply each other

The sentence added to 3.1 (lines 127–128) takes "the projective-weighted finite-tensor Frobenius–Perron theory of TensorFibreFunctorsAndReconstruction §0.1". That roadmap, at its open head, consumes this one: its 0.2 reads "Consume the finite Deligne product through finite algebra models from TensorMoritaAndCentres §2.1", and its supplier contracts have a subsection "From TensorMoritaAndCentres". Neither roadmap can be placed before the other in the merge order, so neither can merge as written. The automatic check that every supplier is earlier in the merge order than its consumer, and that no two roadmaps supply each other, reports no problem here (47 roadmaps, 199 edges, none flagged), because it reads the *Needs:* lines and this citation stands in the prose of 3.1, not on its *Needs:* line; the cycle is real all the same.

The cycle is only between the roadmaps, not between the sections: that §0.1 needs only FiniteTensorAndExactModuleCategories. Smallest change: move the notion down. State here, as a target before 3.1 (or as a stated contract on FiniteTensorAndExactModuleCategories, which already supplies projective covers and Grothendieck groups), exactly what 3.1 and 3.3 use: the positive dimension character on the Grothendieck ring of a finite tensor category, its additivity on exact sequences and positivity on nonzero objects (3.3 uses them to turn a monomorphism of equal dimension into an isomorphism), `FPdim(C) = Σ_i FPdim(S_i) FPdim(P_i)`, and the dimension of the image under the right adjoint of a surjective tensor functor ([EGNO] Lemma 6.2.4, which the cited §0.1 does not list). Remove the citation of TensorFibreFunctorsAndReconstruction and list the new target on the *Needs:* lines of 3.1 and 3.3.

## R03 (P2) — The module 2-equivalence of 2.2 is still not stated

Lines 106–108 are unchanged: "Prove the module 2-equivalence of [EGNO] Theorem 7.12.16, including functors, transformations and the inverse comparison". A reader cannot tell which 2-categories are compared, under which hypothesis, or on which side the dual acts. At the locator (printed p. 157): for a faithful exact module category `M` over a finite multitensor `C`, `N ↦ Fun_C(M,N)` is a 2-equivalence from exact `C`-module categories to exact module categories over the tensor-opposite of `C*_M`. With the witness `D^rev ≃ C*_M` of the Conventions the target is exact left `D`-module categories; read on the other side it is `D^rev`-modules, a different 2-category. The new 3.3 uses this comparison (line 173, through 3.2), and ConcreteFusionCategories cites "the module 2-equivalence of TensorMoritaAndCentres" as a supplier.

Smallest change: state it in the roadmap's words with its hypotheses, source and target 2-categories, the action of `C*_M` on `Fun_C(M,N)` by precomposition, and the form for a Morita witness.

## R04 (P2) — The folder still has no `Suggested.lean`

The folder holds `README.md` and `metadata.toml` only, so nothing records which headline theorems are statable at the pinned libraries. Smallest change, as before: add `TauCetiRoadmap/TensorMoritaAndCentres/Suggested.lean` with the single `import Mathlib`, the namespace `TauCetiRoadmap.TensorMoritaAndCentres` and a module docstring naming each headline (the criterion of 3.2–3.3, the double dual of 1.2, the balanced product of 2.1) and the carrier it lacks; a file that states nothing and says why is acceptable when nothing is statable.

## C01 — The dimension identities of 3.1 are listed in the reverse of the order in which the source derives them, and two locators are missing

Lines 128–131 ask to "prove the Morita-dual and Deligne-product FP-dimension identities of [EGNO] §7.16" and then to "deduce" `FPdim Z(C) = FPdim(C)²` and `FPdim R(𝟙) = FPdim(C)`. At the locator the derivation runs the other way: `FPdim R(𝟙) = FPdim(C)` is Proposition 7.16.5(ii), proved by a count in `C ⊠ C^op`; Theorem 7.16.6 follows from it by Lemma 6.2.4 and surjectivity of the forgetful functor; and the Morita-dual identity (Corollary 7.16.7) is a corollary of Theorem 7.16.6 and Theorem 7.16.1. Section 7.16 has no separately stated Deligne-product identity. An implementer who proves the Morita-dual identity first has no source for it. State the four in the source's order and add Proposition 7.16.5 and Lemma 6.2.4 to the locators.

## C02 — "Not a sum over simple objects" says the opposite of what is meant

Line 131: "The latter is not a sum over simple objects unless `C` is semisimple." The value is `FPdim(C) = Σ_i FPdim(S_i) FPdim(P_i)`, a sum indexed by the simple objects in every case. What fails outside the semisimple case is the sum of squares: for the Sweedler algebra the two simple modules have dimension 1 and projective covers of dimension 2, so `FPdim(C) = 4` and the sum of squares is 2. Text that would be right: "it is `Σ_i FPdim(S_i) FPdim(P_i)`, not the sum of squares of the simple dimensions, unless `C` is semisimple."

## C03 — The fourth Check describes the proof that 3.3 no longer uses

Line 199: "the reverse proof must retain that decomposition". The rewritten 3.3 takes one simple quotient of `F(L)` and keeps no decomposition. A Check for the new route: for `C = D = Rep(G)` in characteristic 0, `F(L)` is the group algebra with the conjugation action, its maximal ideals correspond to the irreducible `V`, `Δ = End(V)`, and `Bimod_C(Δ) ≃ Rep(G)` for every `V`; for `D = Vec_G`, `F(L)` is the function algebra with the regular action, already simple, and `Bimod_C(Δ) ≃ Vec_G`.

## C04 — Three library files the README cites are not in the pinned Tau Ceti

Unchanged (lines 222, 229, 87): `Preadditive/ModCat/Morita.lean`, `Center/Induction/Adjunction.lean` with `Center.forgetInductionAdjunction`, and "the existing split semisimple construction" of the Deligne product are not at the pin. Cite PivotalSpherical 6.4 and 11.1 as the owners, or drop the file names.

## C05 — 2.1 states the balanced product for exact bimodule categories; the cited theorem needs only finite ones

Unchanged (line 80). [DSPS] Theorem 3.3 has no exactness hypothesis on the module categories; keep exactness for the statements that need it.

## C06 — 3.2 cites Proposition 8.5.3 alone for `Z(C) ≃ Z(D)`

Unchanged (line 147). The proposition gives `Z(C*_M) ≃ Z(C)` with reversed braiding; the stated direction also needs [EGNO] Exercise 8.5.2, equation (8.16). The new 3.3 builds `F_Δ` and `I_Δ` "through the Morita comparison of 3.2", so the direction now matters there too; the source of that step is [EGNO] Corollary 7.16.2 and Remark 7.16.3, which would be the locator to add in 3.3.

## C07 — The second Check does not say what it tests

Unchanged (line 195). A separating value for 0.1: with `A = k[ε]/(ε²)` in `Vec_k`, `A ⊗_A A` has dimension 2 and `A ⊗_k A` dimension 4.

## C08 — Supplier citations of FiniteTensorAndExactModuleCategories give no section

Unchanged, and the new text adds one more: the *Needs:* line of 3.3 says "finite algebra-object ideals" with no owner. Two-sided ideals and quotient algebra objects are stated in 3.3 itself; say so, and cite the supplier by section elsewhere (its 0.1, 0.2, 1.2, 2.1, 2.2, 3.1, 3.2). The step "an indecomposable commutative exact algebra in a braided finite tensor category is simple" (line 153) is [OU] Proposition 5.6(2); the *Needs:* line lists Theorem 5.13 and Corollary 5.14 only.

## C09 — The description still speaks of a change this pull request does not make

"Three new directories pass the repository metadata topic checker; each is math.QA. The centre amendment changes only its existing README." The head adds one directory and amends nothing. The "Sources" paragraph names [EGNO] and [DSPS] only; the head also cites [CSZ] and [OU] (the correction paragraph does name them). Text that would be right: "Adds one new roadmap folder (README and metadata, no `Suggested.lean`); sources are EGNO, DSPS, CSZ and OU."

## N01 — Item numbers written as sections

Unchanged: "§§7.11.3–7.11.6" in 0.2 are Lemma 7.11.3 to Proposition 7.11.6.

## N02 — File names without their library

Unchanged: `Monoidal/Bimod.lean` exists in both pinned libraries; give the library with each path.

## N03 — "Lagrangian" is used in 3.3 without a definition

[OU] §5.5 defines it: an indecomposable commutative exact algebra `A` in a factorizable braided finite tensor category with `FPdim(A)² = FPdim` of the category. One clause in 3.3 would do. The two new reference entries are bullets where the first two are not, and [CSZ] is given without the theorem number the *Needs:* line has.

## Previous findings

- R01 — partly repaired: the dimension count is replaced by the route of [OU] Theorem 5.13 and Corollary 5.14 and the identities are targets of 3.1 (but see R02); "the dual of the regular `C ⊠ C^rev` action" still has no tensor structure (R01).
- R02 — not repaired: "Prove the module 2-equivalence of [EGNO] Theorem 7.12.16, including functors, transformations and the inverse comparison" (now R03).
- R03 — not repaired: the folder holds `README.md` and `metadata.toml` (now R04).
- C01 — not repaired (now C04). C02 — not repaired (C05). C03 — not repaired (C06). C04 — not repaired (C07). C05 — not repaired (C08). C06 — not repaired (C09). N01, N02 — not repaired.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 3.1 `FPdim Z(C) = FPdim(C)²`, `FPdim R(𝟙) = FPdim(C)` | `Vec_G`; Sweedler `H`, `C = Rep(H)` | `Vec_G`: `|G|²`, `|G|`. Sweedler: `FPdim(C) = 1·2+1·2 = 4`, squares give 2; `dim D(H) = 16 = 4²` | true; EGNO Prop. 7.16.5(ii), Thm 7.16.6 | C01, C02; R01, R02 for inputs |
| 3.3 simple ⇒ exact; exact ⇔ radical 0 ⇔ no nilpotent ideals ⇔ product of simples | `A = k[ε]/ε²` in `Vec`; `A = k×k` | `k[ε]/ε²`: ideal `(ε)` nilpotent, modules not all projective; `k×k`: no nilpotent ideal, exact | agrees with CSZ Thm 7.1, 6.16, Prop. 6.12 | none |
| 3.3 indecomposable commutative exact ⇒ simple | `Fun(G)` regular in `Rep(G)`; `Fun(G)` conjugation | regular: only `G`-stable ideals 0 and all; conjugation: decomposable over classes, not simple, hypothesis fails | agrees with OU Prop. 5.6(2) | C08 (locator) |
| 3.3 route `L → I_Δ(1)` iso, `D ≃ Bimod_C(Δ)` | `C = Vec`; `C = D = Rep(G)`; `C = Rep(G)`, `D = Vec_G` | `Vec`: `Δ = 1`. `Rep(G)`: `F(L) = k[G]`, `Δ = End(V)`, bimodules `≃ Rep(G)`, both dimensions `|G|`. `Vec_G`: `Δ = Fun(G)`, bimodules `≃ Vec_G` | agrees with OU Thm 5.13, Cor. 5.14 | C03 |
| 3.3 "restriction from an exact `C ⊠ C^rev` action … is false in general" | regular `C ⊠ C^rev`-module restricted to `C` | as `C`-module it is `C ⊠ N`, `N = C^rev` as a linear category; `P ⊗ (X ⊠ n)` projective iff `n` projective; exact iff `C` semisimple | true | none |
| 3.1 `C ⊠ C^rev` as tensor category | EGNO Prop. 4.6.1, Cor. 4.6.2; supplier head | source: stated; README, supplier, pins: absent | unowned | R01 |
| 2.2 module 2-equivalence | EGNO Thm 7.12.16 | source: modules over tensor-opposite of `C*_M`, i.e. `D`-modules; README: not stated | unstated | R03 |

Rows for the untouched statements stand as in the previous review, of `777960d`.

- Source locators checked against the text: [CSZ] Theorem 7.1, Theorem 6.16, Proposition 6.12, Theorem 5.9, §§2–7 (v2); [OU] §5.5, Theorem 5.1, Proposition 5.6, Theorem 5.13, Corollary 5.14, Remark 5.15 (v2); [EGNO] Lemma 6.2.4, Proposition 7.16.5, Theorem 7.16.6, Corollary 7.16.7, Corollary 7.16.2, Proposition 4.6.1, Corollary 4.6.2, proof of Theorem 8.12.3. All resolve; none flagged unverified by the README.
- Seeded sample: 3.1 and 3.3 fall in the changed passages and were checked in full; 3.2 as cited by 3.3; the other six targets are untouched.
- Cross-roadmap citations resolved: TensorFibreFunctorsAndReconstruction §0.1 (open, new folder; exists, and cites this roadmap's 2.1), FiniteTensorAndExactModuleCategories (open, new folder), PivotalSpherical (main).
- Dependency check output: `depcheck: 47 roadmaps, 199 edges, 0 problem(s)`; no UPWARD or CYCLE line. The mutual citation of R02 was found by reading both READMEs.
- Automatic checks: one hit, the missing `Suggested.lean`, real (R04). No elaboration, no one-tactic probe and no `#check` comparison: there is no Lean file. Nothing changed outside the folder.
- Overlap check: read TensorFibreFunctorsAndReconstruction, FiniteTensorAndExactModuleCategories, PivotalSpherical; the finite-tensor Frobenius–Perron character is owned by TensorFibreFunctorsAndReconstruction and cited here, the finite Deligne product is owned here and cited there (R02); nothing else shared. No other roadmap states the simple-algebra exactness theorem.
- Source independence: changed passages only; 7 passages compared with 3 sources (CSZ, OU, EGNO), none shared (longest common run 6 words, in the choice of the maximal ideal, OU line 1202); largest share EGNO as before; no layer added, removed or reordered, so the arrangement was not compared again.
- Research link: Layer 3 is the centre criterion of [EGNO] Theorem 8.12.3, whose converse is now proved as in Ostrik–Utiralova (2026, Corollary 5.14) from the simple-algebra theorem of Coulembier–Stroiński–Zorman (2025); Layer 2.1 is the balanced product of Douglas–Schommer-Pries–Snyder (2014). Rests on the sources read.

## Not verifiable

- The "EGNO errata" the description refers to: not read; the gap was checked instead in [OU] Remark 5.15 and in the proof itself.
- Whether any headline is statable at the pins with a few simple definitions: not probed by elaboration.

## Source issues

- **Error** in EGNO at the proof of Theorem 8.12.3, printed p. 223: the source says the category of `L`-modules in `C` is exact because it is exact over `C ⊠ C^op`; it should not restrict exactness to `C`, which fails when `C` is not semisimple; affects the proof; corrected in print at Ostrik–Utiralova, arXiv:2602.10519, Corollary 5.14 and Remark 5.15.
- **Error** in EGNO at the proof of Theorem 8.12.3, printed p. 223: the source says that for `Rep(G)` the forgotten algebra is the function algebra with components indexed by conjugacy classes; it should be the group algebra under conjugation, with components the blocks; affects nothing.
- **Misprint** in EGNO at the proof of Theorem 7.16.6, printed p. 168: the source says Proposition 7.16.5(i) gives the dimension of `I(1)`; it should be 7.16.5(ii); affects nothing.
- **Misprint** in OU at Corollary 5.14: the source says the algebra `Δ` in the unbraided category is commutative; it should be an indecomposable exact algebra, as in Theorem 5.13; affects nothing.
- **Misprint** in EGNO at the proof of Theorem 8.12.3, printed p. 224: the source says the final functor is between fusion categories; it should be finite tensor categories; affects nothing.

## For the human reviewers

- [DSPS], [CSZ] and [OU] are cited in their arXiv versions only; [OU] (arXiv:2602.10519v2, 2026) is a preprint, and the converse of the headline criterion now rests on it and on [CSZ].
- The description states that no Lean was run and that drafting and the source review were assisted by another tool; the folder has no `Suggested.lean` (R04).
