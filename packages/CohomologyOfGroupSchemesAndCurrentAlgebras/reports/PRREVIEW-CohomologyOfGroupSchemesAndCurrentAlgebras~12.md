# Review of CohomologyOfGroupSchemesAndCurrentAlgebras (pull request #7144 at 397e5be)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 162 changed lines since `f08197e`. I checked the paragraph on the Gabber–Kac identification added to 4.4 since the previous review, against KacMoody 1.1 and 1.3 and a published restatement of the theorem, and recomputed the cohomological form of Kostant's theorem and its rank-one Check: the mathematics is sound. Two findings remain. The previous review's finding is not repaired: `Suggested.lean` still omits the relative vanishing `Hⁿ(𝔤[t], 𝔤; k) = 0`, for a reason this change contradicts. And the `*Needs:*` line of 4.4, which this change rewrites, is written so that the repository's tools drop its citations of KacMoody §§1.1, 2.1 and 3.1. There are five small corrections (three carried over from the previous review, one in untouched text) and three format notes. Nothing is left for a human to decide.

## R01 (P2) — The relative vanishing `Hⁿ(𝔤[t], 𝔤; k) = 0` is statable at the pins, as this change itself records, but `Suggested.lean` still omits it for a reason the change contradicts

This is the previous review's R01; it is not repaired (`Suggested.lean` is unchanged since the head that review read). The module docstring, lines 54–56, still gives as the reason for stating neither the relative vanishing of 4.5, nor 3.4, nor the comparison of 5.2: "they are statements about relative Chevalley–Eilenberg cohomology, which neither pinned library has". Convention 3 and "From Tau Ceti (pinned revision)", as this change writes them, say the opposite, and they are right: `TauCeti.LieModule.Cohomology.relativeCochains` and `relativeCohomology` are in the pinned `Algebra/Lie/Cohomology/Relative/Basic`. So the acceptance test lacks a consequence the Summary lists among the headlines (`H^*(𝔤[t], 𝔤; k) = k`), and a reader is told that its carrier is missing.

I elaborated the statement below at the pin, inside the file's `Currents` section, with one added import (`TauCeti.Algebra.Lie.Cohomology.Relative.Basic`). It elaborates; `infer_instance` and `simp` do not close it. The statement is true with all cochains: the relative complex is the product over `t`-weights of finite-dimensional complexes `Hom_𝔤(Λ^n(t𝔤[t])_d, k)`, whose cohomology is `Hⁿ(t𝔤[t], k)_d^𝔤`, and Garland's theorem leaves only `w = 1`.

```lean
noncomputable def constantCurrents : LieSubalgebra k (currentAlgebra k L) :=
  (LieAlgebra.ExtendScalars.map (Algebra.ofId k k[X]) (LieHom.id : L →ₗ⁅k⁆ L)).range

theorem subsingleton_relativeCohomology_currentAlgebra [CharZero k] [FiniteDimensional k L]
    [LieAlgebra.HasTrivialRadical k L] (n : ℕ) (hn : 0 < n) :
    Subsingleton (TauCeti.LieModule.Cohomology.relativeCohomology k
      (TrivialLieModule k (currentAlgebra k L) k) (constantCurrents k L) n) :=
  sorry
```

The smallest repair: add it (or the author's own form of it) and take the relative vanishing out of that bullet. For 3.4 and 5.2 the bullet's reason no longer holds either: state them, or name the carrier that is still missing. I did not test those two.

## R02 (P2) — The `*Needs:*` line of 4.4 lists KacMoody's sections after a bare opener, and the tools drop §§1.1, 2.1 and 3.1 from it

The line this change rewrites (lines 868–871) reads "KacMoody 0.1–0.2 (Levi datum, enlargements), 1.1–1.4 (algebra, …), 2.1–2.3 (…), 3.1–3.4 (…)". This roadmap has sections 1.1, 2.1 and 3.1 of its own, so the ids that follow the first range carry no sign and are ambiguous to the tools that schedule work from these lines. I ran the repository's section graph on this head: the edges it records out of 4.4 are KacMoody 0.1, 0.2, 1.2, 1.3, 1.4, 2.2, 2.3, 3.2, 3.3, 3.4 and this roadmap's 3.1. KacMoody 1.1 (the presented algebra, on which the new Gabber–Kac paragraph rests), 2.1 (the Weyl group) and 3.1 (`L(λ)`) are missing, with no warning.

The repair is the same line with the roadmap's name and a sign before each range: "KacMoody §§0.1–0.2 (…), KacMoody §§1.1–1.4 (…), KacMoody §§2.1–2.3 (…), KacMoody §§3.1–3.4 (…)". I checked that wording with the citation reader on a scratch copy: it drops none of the thirteen sections.

## C01 — Convention 10 and the Summary, both edited here, still say that declarations which are in the pinned Tau Ceti are missing from it

Carried over from the previous review; not repaired. The change moves the Chevalley–Eilenberg cochains to "pinned revision" and keeps the rest of Convention 10's list (lines 145–150): "the cohomology of comodules (…), the jet and positive-loop Hopf algebras, Hopf algebra direct limits and the faithful-flatness theorems of 2.1". The Summary (line 69) still calls the jet and positive-loop Hopf algebras "later than its pinned revision".

These are at the pin, for example `TauCeti.Comodule.hochschildComplex` (`Comodule/Hochschild/Complex`), `TauCeti.HopfAlgebra.jetHopfAlgebra` and `positiveLoopHopfAlgebra` (`Algebra/AlgebraicGroup/LoopGroup/Jet`), and `TauCeti.CommHopfAlgCat.faithfullyFlat_of_forall_finiteType` (`CommHopfAlgCat/Injective`). A reader would conclude that these carriers are still to be built. The repair: fold "From Tau Ceti (later than the pinned revision)" into "From Tau Ceti (pinned revision)", shorten Convention 10 to its first sentence, and drop the clause from the Summary and from Convention 2 (line 101).

## C02 — Two reasons the module docstring gives for unstatable headlines name as absent what the pin has

Carried over; not repaired. The 4.4 bullet, written by this change (lines 57–62), says neither pinned library has "the Weyl group of a realization with its minimal coset representatives". The pin has `TauCeti.CartanRealization.weylGroup` (`LinearAlgebra/Matrix/Cartan/Realization/Weyl`), `weylCoxeterSystem` and `CoxeterSystem.IsMinimalCosetRep`. The bullet on Garland's decomposition (line 65) says "the pinned Chevalley–Eilenberg complex exists only in degrees at most two", which Convention 3 as changed here contradicts. Both headlines stay unstatable for the other reasons given (no Levi subalgebras or nilradicals of a parabolic for `J ≠ ∅`, no Lie algebra homology); naming only those makes the docstring true.

## C03 — The `𝔤_J`-structure in the cohomological form of 4.4 is stated loosely

Carried over; not repaired. Step (i) (line 850) takes "a finite-dimensional `𝔲_J`-module `V`" and then calls the pairing "`𝔤_J`-equivariant", which needs `V` to be a `𝔭_J`-module, as `L(λ)` is. The statement (line 849) has `𝔤_J` act by "the coadjoint action on `Λ^p 𝔲_J`"; the action on `Λ^p 𝔲_J` is the adjoint one, and the contragredient arises on `Hom(Λ^p 𝔲_J, L(λ))`. "A finite-dimensional `𝔭_J`-module `V`" and "the adjoint action on `Λ^p 𝔲_J`" fix both.

## C04 — `TauCeti.serreLiftEquiv` identifies the Serre presentation with a given split semisimple Lie algebra; it does not by itself give the finite-type identification the new paragraph cites it for

The paragraph added to the Setting of 4.4 ends (lines 758–759): "In finite type the identification is Serre's theorem, which Tau Ceti proves (`TauCeti.serreLiftEquiv`), and Gabber–Kac is not needed." At the pin (`Algebra/Lie/Presentation/Serre/Injective`) that declaration takes a finite-dimensional Lie algebra `L` with nondegenerate Killing form, a splitting Cartan subalgebra and a base `b`, and gives `Matrix.ToLieAlgebra K b.cartanMatrixᵀ ≃ₗ⁅K⁆ L`. For a finite-type matrix `A` given abstractly, as in 4.4, one also needs a split semisimple algebra whose Cartan matrix is `A`; only then does the equivalence show that the Serre presentation has no ideal meeting `H` trivially. Nothing in 4.4 is unsupported by this, since KacMoody 1.3 supplies the nondegenerate pairings for every symmetrizable `A`. The sentence would be exact as: "For the Serre presentation of a split semisimple Lie algebra, the case ArithmeticLocallySymmetricSpaces ALS.4.5 uses, the identification is Serre's theorem (`TauCeti.serreLiftEquiv`), and Gabber–Kac is not needed."

## C05 — Untouched text: two other docstring reasons in `Suggested.lean` cite carriers that are at the pin

Untouched text, for a separate pull request: in the module docstring of `TauCetiRoadmap/CohomologyOfGroupSchemesAndCurrentAlgebras/Suggested.lean`, the bullet on 1.5 says "the Hochschild complex of a comodule is absent at the pins" (line 45); the pin has `TauCeti.Comodule.hochschildComplex`. The bullet on 5.4 and 5.5 says the coordinate Hopf algebra of `L⁺G` is absent (line 67); the pin has `TauCeti.HopfAlgebra.positiveLoopHopfAlgebra`. Once these are corrected it is worth deciding whether the arc-group theorem belongs in the file.

## N01 — The ownership claim in 4.4 cites "(Kostant 1961)" with no theorem number

Carried over. "Finite type" (line 863): the References and step 3 of the route give Theorem 5.14; the same number would serve here.

## N02 — Of the two restatements the References name for the Gabber–Kac locator, only the first gives both numbers

The entry for Kac's book says the theorem is "restated with this locator by T. Marquis, arXiv:1509.01976, and in arXiv:2312.02584". Marquis (§2.7) cites Proposition 1.7 and Theorem 9.11; arXiv:2312.02584 cites Theorem 9.11 alone.

## N03 — Untouched text: the last sentence of Layer 1's Examples draws a conclusion that does not follow

Untouched text, README Layer 1, Examples (lines 323–324): "so nothing in Layer 1 sees the characteristic" follows a clause showing that the value depends on the characteristic. Presumably: Layer 1's statements hold in every characteristic while the values differ.

## Verified sound

Earlier remarks at this head: R01 not repaired (R01 here); C01, C02, C03 not repaired (same numbers here); C04 untouched text (C05 here); N01 not repaired; N02 untouched text (N03 here). The only change to the folder since the head the previous review read is the Gabber–Kac text of 4.4 (Setting, step 2, the `*Needs:*` gloss, the KacMoody contract, two reference entries).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.4 Setting: Serre presentation = Kac's `𝔤(A)` for symmetrizable `A` (new) | `A = (2)`; `A₁ × A₁` | `A₁`: no Serre relator, `ñ⁺ = ke`, radical `0`. `A₁×A₁`: `[e₁,e₂] ≠ 0` in the auxiliary algebra, `[f_i,[e₁,e₂]] = 0`, killed exactly by the relator `(ad e₁)¹e₂` | sound |
| "without it the form would vanish on the radical" (new, step 2) | `A₁ × A₁`, auxiliary algebra | `([e₁,e₂],[f₂,f₁]) = (e₁,[h₂,f₁]) = −a₂₁(e₁,f₁) = 0` | sound |
| step 2 positivity on `𝔫⁻` | `A = (2)`, `x = f` | `ω₀f = −e`; `−(ω₀f, f) = (e,f) = 1 > 0` | sound |
| Gabber–Kac hypotheses | characteristic `p`; non-symmetrizable | excluded by the Setting (`char k = 0`, `A` symmetrizable); A1509.01976 lines 539–541 says it fails in characteristic `p` | sound |
| "In finite type … `serreLiftEquiv`" (new) | declaration at the pin | needs `L` with `IsKilling`, splitting Cartan, base `b`; conclusion `ToLieAlgebra K b.cartanMatrixᵀ ≃ L` | C04 |
| 4.4 cohomological form, finite type | `A = (2)`, `J = ∅`, `λ = nω`, `n = 0, 1` | `H⁰ = ker e`, weight `n`; `H¹ = (ke)^* ⊗ L(n)/eL(n)`, weight `−n−2`; `s·n = −(n+1)−1 = −n−2` | sound |
| same | `J = I` | `𝔲_I = 0`, `ᴶW = {1}`, `H⁰ = L(λ) = L_I(λ)` | sound |
| 4.4 `*Needs:*` line (changed) | section graph at this head; the repaired wording | edges: KacMoody 0.1, 0.2, 1.2–1.4, 2.2, 2.3, 3.2–3.4; missing 1.1, 2.1, 3.1; repaired wording (citation reader, scratch copy): none dropped | R02 |
| docstring, relative bullet (affected) | statement elaborated at the pin; `infer_instance`, `simp` | elaborates; neither closes it | R01 |
| 4.5 relative vanishing (R01's statement) | `𝔰𝔩₂`, `n = 1, 2` | `Hⁿ(t𝔰𝔩₂[t]) = L(2n)`: invariants `0` for `n ≥ 1`; weight `0`: `k` in degree `0` | true |
| 3.1 Check (attribution removed) | `𝔤 = k` | cochain dims `1, 1, 0`, `d = 0`: `H⁰ = H¹ = k`, `H² = 0` | sound |
| Convention 3 (pin status changed) | `d`, `cochainComplex`, `cochainMap`, `cohomologyMap`, `relativeCochains`, `relativeCohomology`, `cochainComplexBaseChangeIso`, `continuousCochain` | all in `Algebra/Lie/Cohomology` at the pin | sound |
| Convention 10, Summary pin status | `hochschildComplex`, `jetHopfAlgebra`, `positiveLoopHopfAlgebra`, `faithfullyFlat_of_forall_finiteType` | all at the pin | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | KacMoody 0.1 | yes, main | yes: symmetrizable data, restriction to `J` (Levi datum) | — |
| 4.4 | KacMoody 0.2 | yes, main | yes: rational realizations, central enlargements | — |
| 4.4 | KacMoody 1.1 | yes, main | yes: Chevalley–Serre presentation, Cartan injectivity by Kac Theorem 9.11, Levi embeddings, central splitting | dropped by the tools: R02 |
| 4.4 | KacMoody 1.2 | yes, main | yes: triangular decomposition, root spaces, finite multiplicities | — |
| 4.4 | KacMoody 1.3 | yes, main | yes: invariant form "transported to the Serre presentation through Theorem 9.11", nondegenerate `𝔤_α × 𝔤_{−α}` | — |
| 4.4 | KacMoody 1.4 | yes, main | yes: Chevalley involution | — |
| 4.4 | KacMoody 2.1 | yes, main | yes: Weyl group as a Coxeter group, length | dropped by the tools: R02 |
| 4.4 | KacMoody 2.2 | yes, main | yes: inversion sets, cardinality `ℓ(w)` | — |
| 4.4 | KacMoody 2.3 | yes, main | yes: minimal coset representatives `W^J` | — |
| 4.4 | KacMoody 3.1 | yes, main | yes: Verma and simple highest-weight modules | dropped by the tools: R02 |
| 4.4 | KacMoody 3.2 | yes, main | yes: integrability of `L(λ)` for dominant integral `λ` | — |
| 4.4 | KacMoody 3.3 | yes, main | yes: category `O`, complete reducibility | — |
| 4.4 | KacMoody 3.4 | yes, main | yes: restricted and contravariant duals, contravariant form | — |
| 4.4, Summary, Scope | ArithmeticLocallySymmetricSpaces ALS.4.5 | yes, at this head | consumer, not supplier: its `*Needs:*` cites §4.4 | — |

- Source locators checked against the text: the Gabber–Kac locator (Kac, Proposition 1.7 and Theorem 9.11) against its restatement, A1509.01976 lines 531–533 (§2.7); A2312.02584 line 200 (Theorem 9.11 only). The bibliographic record of Gabber–Kac 1981 (Bull. Amer. Math. Soc. 5, 185–189) from Crossref.
- Library declarations opened at the pin: about 20, among them `TauCeti.serreLiftEquiv` (`Algebra/Lie/Presentation/Serre/Injective`), the Chevalley–Eilenberg, relative, base-change and continuous files, `CartanRealization.weylGroup`, `hochschildComplex`, `jetHopfAlgebra`, `positiveLoopHopfAlgebra`.
- Cross-roadmap citations resolved: KacMoody 0.1–3.4 on `main` (unchanged by this pull request); ALS.4.5 at this head.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f08197e432f6 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: four warnings, all `sorry`; no error. The worker's automatic checks all passed. The statement of R01 elaborated in a scratch copy.
- README at `f08197e` against this head: no layer or item removed, retitled or renumbered; the one heading removed is the supplier subsection "From ArithmeticLocallySymmetricSpaces". No file outside the three roadmap folders of the pull request is changed.
- The pull request's description, read against this head for this folder: the cohomological form, the ownership of Kostant's theorem, the Tau Ceti Chevalley–Eilenberg complex and the Gabber–Kac sentence all agree with the text.
- Duplication: no roadmap on `main` or in an open pull request states Kostant's theorem for nilradicals or the Garland–Lepowsky theorem besides this one and ALS.4.5, which derives its form from 4.4.

Overlap check: read KacMoody, ReductiveGroups, AffineLieAlgebras and ArithmeticLocallySymmetricSpaces; Kostant's theorem for nilradicals is owned here (4.4) and consumed by ALS.4.5; the Serre presentation, its Gabber–Kac transport, Weyl groups and highest-weight modules are KacMoody's; nothing else shared.

Source independence: changed passages only; 5 passages compared (the Gabber–Kac paragraph, the parenthesis of step 2, the route of the cohomological form, the finite-type paragraph, the docstring bullet) with 1 source read (A1509.01976 §2.7), none shared beyond the statement the mathematics forces; Kac's book, Gabber–Kac 1981 and Kostant 1961 could not be read. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 is Garland and Lepowsky's theorem (1976, Theorems 8.5–8.6) by Kostant's Laplacian in Kumar's form (1984, 2002), resting on the Gabber–Kac theorem (1981); its finite-type case, Kostant 1961, is consumed by ArithmeticLocallySymmetricSpaces ALS.4.5 for boundary cohomology. Rests on the README's References and that roadmap.

Scope: mainstream mathematics — the change adds no target; its new source is Gabber–Kac, Bull. Amer. Math. Soc. (N.S.) 5 (1981), verified from its Crossref record; Kostant, Ann. of Math. 74 (1961) and Garland–Lepowsky, Invent. Math. 34 (1976) as the previous review verified them. The pull request's author matches no cited author.

## Not verifiable

- Kac, *Infinite-dimensional Lie algebras*, Proposition 1.7 and Theorem 9.11: no legal copy; the locator was checked through Marquis's restatement only, as the description also says.
- Gabber–Kac 1981: the publisher's page refused the request; only its bibliographic record was read.
- Kostant 1961, Theorem 5.14, and Kumar 1984, 2002: not read.
- The seeded sample (1.1, 1.3–1.5, 2.1, 2.3–2.5, 3.3, 4.1, 4.2, 5.2–5.4) lies in text the change does not touch or affect; its locators were not re-read. In 3.1 the change removes an attribution and alters no locator.

## Source issues

- none

## For the human reviewers

- none
