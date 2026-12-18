# Review of CohomologyOfGroupSchemesAndCurrentAlgebras (pull request #7144 at 3de13b1)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 115 changed lines since `84200f8`. I recomputed the new cohomological form of 4.4 with coefficients in finite type: the signs of the duality in step (i), the Chevalley twist in (ii), the contravariant dual in (iii), and the new rank-one Check. They are correct, and so is the move of Kostant's theorem here from ArithmeticLocallySymmetricSpaces with the supplier cycle broken. One finding: the change correctly records that relative Chevalley–Eilenberg cohomology is in the pinned Tau Ceti. `Suggested.lean` still says it is not, and on that ground omits the relative vanishing `Hⁿ(𝔤[t], 𝔤; k) = 0`, which elaborates at the pin. There are four small corrections (two are about which Tau Ceti declarations the files say are missing from the pin; one is in untouched text) and two format notes. Nothing new is left for a human to decide.

## R01 (P2) — The relative vanishing `Hⁿ(𝔤[t], 𝔤; k) = 0` is statable at the pins, as the change itself establishes, but `Suggested.lean` omits it for a reason the change contradicts

The README now says, in Convention 3 and in "From Tau Ceti (pinned revision)", that `relativeCochains` and `relativeCohomology` are in the pinned Tau Ceti. That is right: they are in `Algebra/Lie/Cohomology/Relative/Basic`. The module docstring of `Suggested.lean` (lines 54–56) still says the relative vanishing of 4.5, Hochschild's theorem for connected groups (3.4) and the jet-group comparison (5.2) are about "relative Chevalley–Eilenberg cohomology, which neither pinned library has". The acceptance test therefore lacks a headline consequence the Summary lists (`H^*(𝔤[t], 𝔤; k) = k`).

The statement below elaborates at the pin with the file's own `currentAlgebra` and one simple definition; `infer_instance` and `simp` do not close it. It is 4.5's second corollary in the model with all cochains. That corollary is true: the relative complex is the product over weights of finite-dimensional complexes, each of positive weight is acyclic after taking `𝔤`-invariants, and weight zero contributes only `k` in degree zero.

```lean
noncomputable def constantCurrents : LieSubalgebra k (currentAlgebra k L) :=
  (LieAlgebra.ExtendScalars.map (Algebra.ofId k k[X]) (LieHom.id : L →ₗ⁅k⁆ L)).range

theorem subsingleton_relativeCohomology_currentAlgebra [CharZero k] [FiniteDimensional k L]
    [LieAlgebra.HasTrivialRadical k L] (n : ℕ) (hn : 0 < n) :
    Subsingleton (TauCeti.LieModule.Cohomology.relativeCohomology k
      (TrivialLieModule k (currentAlgebra k L) k) (constantCurrents k L) n) :=
  sorry
```

The smallest repair is to add it, importing `TauCeti.Algebra.Lie.Cohomology.Relative.Basic`, and remove the relative vanishing from that bullet. For 3.4 and 5.2 the bullet's reason no longer holds either. Either state them or name the carrier that is still missing; I did not test them.

## C01 — Convention 10 and the Summary, both edited here, still say that declarations which are in the pinned Tau Ceti are missing from it

The change moves the Chevalley–Eilenberg cochains to "pinned revision". It keeps the rest of the list: "the cohomology of comodules (…), the jet and positive-loop Hopf algebras, Hopf algebra direct limits and the faithful-flatness theorems of 2.1" (Convention 10, lines 145–150). The Summary (line 69) still says the jet and positive-loop Hopf algebras "are later than its pinned revision".

Every name in "From Tau Ceti (later than the pinned revision)" is at the pin, for example:
- `TauCeti.Comodule.Cohomology.cochainComplex` and `δ` (`Algebra/Coalgebra/Comodule/Cohomology/Basic`, `LongExactSequence`);
- `exactAt_hochschildComplex_cofree` (`Comodule/Hochschild/Cofree`);
- `TauCeti.HopfAlgebra.jetHopfAlgebra`, `positiveLoopHopfAlgebra` and `positiveLoopPointsMulEquiv` (`Algebra/AlgebraicGroup/LoopGroup/Jet`);
- `DirectLimit.instHopfAlgebra` (`Algebra/HopfAlgebra/DirectLimit`);
- `TauCeti.CommHopfAlgCat.faithfullyFlat_of_forall_finiteType` and `faithfullyFlat_of_injective_of_charZero` (`CommHopfAlgCat/Injective`).

A reader would conclude that these carriers have yet to be built. The repair:
- fold that subsection into "From Tau Ceti (pinned revision)";
- shorten Convention 10 to its first sentence;
- drop the clause about the pinned revision from the Summary and from Convention 2 (line 101), which cites Convention 10.

The open pin bump (#5447) renames two of these declarations, so whichever of the two pull requests merges second adjusts the names.

## C02 — Two reasons the module docstring gives for unstatable headlines name as absent what the pin has

The 4.4 bullet, rewritten here (lines 59–62), says neither pinned library has "the Weyl group of a realization with its minimal coset representatives". The pinned Tau Ceti has:
- `TauCeti.CartanRealization.weylGroup` (`LinearAlgebra/Matrix/Cartan/Realization/Weyl`);
- its Coxeter system with length, `TauCeti.CartanRealization.weylCoxeterSystem` (`Weyl/Coxeter`);
- `CoxeterSystem.parabolic` and `CoxeterSystem.IsMinimalCosetRep` (`GroupTheory/Coxeter/Parabolic/Basic`);
- the `J = ∅` nilradical, `TauCeti.KacMoody.positiveSubalgebra`.

The bullet on Garland's decomposition (line 65) says "the pinned Chevalley–Eilenberg complex exists only in degrees at most two". That contradicts Convention 3 as this change writes it. Both headlines stay unstatable for the other reasons (for instance, no Levi subalgebras or nilradicals of a Kac–Moody parabolic for `J ≠ ∅`, and no Lie algebra homology). Naming only what is actually missing makes the docstring true.

## C03 — The `𝔤_J`-structure in the new cohomological form is stated loosely

Step (i) takes "a finite-dimensional `𝔲_J`-module `V`" and calls the pairing "`𝔤_J`-equivariant". That needs `V` to be a `𝔭_J`-module, as `L(λ)` is. The statement has `𝔤_J` act by "the coadjoint action on `Λ^p 𝔲_J`". The action on `Λ^p 𝔲_J` is the adjoint one; the contragredient arises on `Hom(Λ^p 𝔲_J, L(λ))`. Writing "a finite-dimensional `𝔭_J`-module `V`" and "the adjoint action on `Λ^p 𝔲_J`" fixes both. The mathematics is otherwise right: I checked that `d = −∂ᵀ` in degrees 0 and 1.

## C04 — Untouched text: two other docstring reasons in `Suggested.lean` cite carriers that are at the pin

Untouched text, for a separate pull request: in the module docstring of `TauCetiRoadmap/CohomologyOfGroupSchemesAndCurrentAlgebras/Suggested.lean`, the bullet on 1.5 says "the Hochschild complex of a comodule is absent at the pins" (line 45). The pin has `TauCeti.Comodule.hochschildComplex` (`Comodule/Hochschild/Complex`). The bullet on 5.4 and 5.5 says the coordinate Hopf algebra of `L⁺G` is absent (line 67). The pin has `TauCeti.HopfAlgebra.positiveLoopHopfAlgebra`. Once these reasons are corrected, it is worth deciding whether the arc-group theorem `H^*(L⁺G, k) = k` belongs in `Suggested.lean`.

## N01 — The new ownership claim cites "(Kostant 1961)" with no theorem number

In 4.4, "Finite type" (line 853), the citation has no theorem number. The References give Theorem 5.14, and step 3 of the route cites it with that number. The same number at this claim would serve.

## N02 — Untouched text: the last sentence of Layer 1's Examples still draws a conclusion that does not follow

Untouched text, README Layer 1, Examples (lines 323–324): "so nothing in Layer 1 sees the characteristic" follows a clause showing that the value depends on the characteristic. The previous review raised this as a format note. The meaning is presumably that Layer 1's statements hold in every characteristic while the values differ.

## Verified sound

Earlier findings: the previous review (r8) had none. Its C01 (`trivialComodule`), C02 (`G ≠ 1` in the Summary) and C03 (theorem numbers for Hochschild 1961, Hochschild–Serre 1953, Cline–Parshall–Scott, Takeuchi 1979, Kumar 1984) are repaired on `main`. Its N01 is not repaired and is N02 here.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.4 cohomological form, finite type (new) | `A = (2)`, `J = ∅`, `λ = nω` | `H⁰ = ker e`, weight `n`; `H¹ = (ke)^* ⊗ L(n)/eL(n)`, weight `−n−2 = s·n` | sound |
| same | `𝔰𝔩₃`, `J = ∅`, `λ = 0` | dims `1,2,2,1` = lengths in `S₃`; cochain Euler `1−3+3−1 = 0 = 1−2+2−1` | sound |
| same | `𝔰𝔩₃`, `J = {1}`, `λ = 0` | `ᴶW = {1, s₂, s₂s₁}`; `s₂·0 = −α₂` (dim-2 `L_J` = `𝔲_J^*`); `s₂s₁·0 = −α₁−2α₂` = weight of `Λ²𝔲_J^*` | sound |
| same | `J = I` | `𝔲_I = 0`, `H⁰ = L(λ) = L_I(λ)` | sound |
| route (i) sign | `p = 0, 1` | `⟨v, ∂(x⊗φ)⟩ = −φ(xv)`; `⟨c, ∂(a∧b⊗φ)⟩ = −φ((dc)(a,b))`: uniform `−1` | sound; C03 wording |
| route (ii) | `ω` on `x ⊗ φ` | `∂(ωx ⊗ φ) = ω(ωx)φ = xφ`; `z` on source ↦ `ω(z)` on target | sound |
| route (iii) | `(L^*)^ω` vs contravariant dual, `σ = −ω` | both `y·φ = −φ(ω(y)·)`; `(M^ω)^* = (M^*)^ω` | sound |
| new Check, rank one with coefficients | `n = 0, 1` | weights `0, −2` and `1, −3`; `s·nω = −(n+2)ω` | sound |
| "Finite type" paragraph | `A₁` on `ℚ²` | `𝔰𝔩₂ ⊕ ℚz` (KacMoody 1.1); `w·λ|_Z = λ|_Z` since `αᵢ|_Z = 0` | sound |
| 3.1 Check (attribution removed) | `𝔤 = k` | cochain dims `1, 1, 0`, `d = 0`: `H⁰ = H¹ = k`, `H² = 0` | sound |
| Convention 3 differential | Tau Ceti `d_succ_apply` | signs `(−1)^i`, `(−1)^{i+j}`, bracket first: agree | sound |
| Convention 10, Summary pin status | 27 names "later than the pin" | all found at the pin | C01 |
| docstring 4.4 bullet (new) | Weyl group, cosets, `𝔫⁺` at pin | `weylGroup`, `weylCoxeterSystem`, `IsMinimalCosetRep`, `positiveSubalgebra` found; no Levi data, no homology | C02 |
| docstring relative bullet (affected) | probe at pin; `infer_instance`, `simp` | elaborates; neither closes | R01 |
| 4.5 Garland (cites 4.4) | `𝔰𝔩₂`, `n = 1, 2` | `s₀·0 = α−δ`, weight 1, `L(2)`; `s₀s₁·0 = −3α₀−α₁ = 2α−3δ`, weight 3, `L(4)` | sound |
| Lean `exists_nontrivial_rationalCohomology_jetSL₂` | unchanged | elaborates; `N = 1` excluded by `2 ≤ N` | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4, cohomological form with coefficients | KacMoody 1.4 | yes, main | yes: involutive automorphism `ω` exchanging `𝔤_α`, `𝔤_{−α}` | — |
| 4.4, cohomological form with coefficients | KacMoody 3.4 | yes, main | yes: contravariant dual via the anti-involution, form nondegenerate on `L(λ)` | — |
| 4.4, finite type | KacMoody 0.2 | yes, main | yes: finite-type minimal realization, `H_Q = H'_min ⊕ Z` | — |
| 4.4, finite type | KacMoody 1.1 | yes, main | yes: central splitting of the algebra | — |
| 4.4, finite type; Summary; Scope | ArithmeticLocallySymmetricSpaces ALS.4.5 | yes, at this head | consumer, not supplier | derives the algebraic-group form from 4.4 |
| 3.1 | Tau Ceti `cochainComplex`, `relativeCochains`, `relativeCohomology`, `cochainMap` | yes, at the pin | yes | — |

- Library declarations opened at the pin: about 50, among them the Chevalley–Eilenberg, relative, base-change and continuous files; the Kac–Moody presentation, triangular, irreducible and Weyl files; `CoxeterSystem.IsMinimalCosetRep`; and the comodule-cohomology, jet, direct-limit and faithful-flatness files.
- Cross-roadmap citations resolved: KacMoody 0.2, 1.1, 1.4, 3.4 on `main`; ALS.4.5 and ALS.F.5 at this head (`W^P` there is `{w : w⁻¹α > 0}` for the simple roots of `M`, which is `ᴶW` here).
- Dependency check: `depcheck: 40 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line. The README no longer names ArithmeticLocallySymmetricSpaces as a supplier.
- Elaboration of `Suggested.lean`: four warnings, all `sorry`; no error. The automatic checks all passed. The probe for R01 elaborated against `Relative/Basic` (built for it).
- README at `84200f8` against this head: no layer or item removed, retitled or renumbered. The only heading removed is the supplier subsection "From ArithmeticLocallySymmetricSpaces".
- Other open pull requests on this roadmap: #5417 leaves its README unchanged; #5447 renames comodule-cohomology and faithful-flatness names for a newer pin. Both merge cleanly with this one.
- Downstream use: 4.4 with coefficients as ALS.4.5 consumes it, 7 clauses: finite-type `A` and realization → KacMoody 0.2; `𝔤(A)` → KacMoody 1.1 (Tau Ceti `PresentedLieAlgebra`); `𝔤_J`, `𝔲_J` → 4.4; `L(λ)`, `L_J(μ)` → KacMoody 3.1; `ᴶW`, `ℓ` → KacMoody 2.1–2.3; `H^p` → Tau Ceti `cohomology`; isomorphism → 4.4 (i)–(iii) with Garland–Lepowsky.

Overlap check: read KacMoody, ReductiveGroups, AffineLieAlgebras, ArithmeticLocallySymmetricSpaces and LocallyAnalyticRepresentationsOfLocalGroups (4.6). Kostant's theorem for nilradicals is now owned here (4.4). ALS.4.5 derives the form for algebraic Levi representations and cites 4.4. LocallyAnalyticRepresentationsOfLocalGroups 4.6 and its other consumers cite ALS.4.5. KacMoody owns the algebras, Weyl groups and modules. Nothing else is shared.

Source independence: changed passages only. I compared four passages (the cohomological form with its route, the finite-type paragraph, the new Check and the docstring bullet); the one source they cite, Kostant 1961, could not be read, and they consist of formulas and a duality route in the roadmap's own notation. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 is Garland and Lepowsky's theorem (1976, Theorems 8.5–8.6) by Kostant's Laplacian in Kumar's form (1984, 2002). Its finite-type case, Kostant 1961, is now owned here and consumed by ArithmeticLocallySymmetricSpaces ALS.4.5 for the cohomology of boundary strata. This rests on the README's References and that roadmap.

Scope: mainstream mathematics — the added target is Kostant's theorem, Ann. of Math. 74 (1961), the finite-type case of Garland–Lepowsky, Invent. Math. 34 (1976). I verified both venues from Crossref records; the pull request's author matches no cited author.

## Not verifiable

- Kostant 1961, Theorem 5.14: paywalled; only its bibliographic record was read.
- Kumar 2002, §§3.2 and 3.4, and Kumar 1984: not read this round.
- The seeded sample (1.1–1.5, 2.1–2.3, 3.3, 4.1, 4.2, 4.5, 5.3–5.5) lies in text this change does not touch or affect in substance. Its locators were not re-read this round; the previous round read Garland–Lepowsky, Takeuchi 1972, Jantzen's preprint and Fishel–Grojnowski–Teleman. The earlier question on Jantzen I.4.17 (1.3) still stands.

## Source issues

- none

## For the human reviewers

- none
