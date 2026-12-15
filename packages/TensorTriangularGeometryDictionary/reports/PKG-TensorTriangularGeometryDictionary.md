# PKG-TensorTriangularGeometryDictionary

This packages the accepted design. The accepting review is REV-DESIGN-TensorTriangularGeometryDictionary~3: accepted, 0 findings, notes C01, C02, N01, N02 and N03. Files written under `packages/TensorTriangularGeometryDictionary/`:

- `README.md`;
- `Suggested.lean`;
- `metadata.toml` (`topic = "math.CT"`);
- `additions.json` and `additions/compact-objects-thick.md`, which record the plan's one gap. There is no `.lean`, because DGAInfinity's `Suggested.lean` has no Layer 5 declarations;
- `sources.toml`: locators of two entries and `cited_for` of six entries changed (see "Sources").

`design/plan.json` is unchanged.

The README keeps the design's text and order:

- the Summary, with "How to read the build";
- Conventions;
- Layers 0–9, with all 26 targets under their ids;
- Worked examples, Downstream consumers, Scope and ownership, Exact supplier contracts and References.

No target, Check or worked example was dropped. On top of the design text it has:

- the five review notes applied;
- the corrections below;
- the Lean names of `Suggested.lean`, each placed at the item it states;
- four new Checks (two in 3.2, one in 5.1, one extended in 5.3).

## Headline theorems

I listed these from the design's Summary before writing the Lean file.

| headline | README | Lean name | status |
|---|---|---|---|
| The prime thick ⊗-ideals of a tensor-triangulated category form a spectral space | 2.1(iii) | `spectralSpace_spc` (with `IsThickTensorIdeal`, `Spc`) | stated |
| ρ_K: P ↦ {f ∈ End(1) : cone(f) ∉ P} is a continuous map Spc(K) → Spec End(1) | 3.2(i)–(ii), ungraded | `exists_continuous_comparisonMap` (with `CentralRing`) | stated |
| Naturality of ρ_K in tt-functors | 3.2(ii) | — | not stated: it needs Spc(F) of a tt-functor, and that Spc(F) is well defined (F⁻¹ of a prime is prime) is itself a theorem (Balmer2005 Prop 3.6) |
| The graded maps ρ_φ and the 2-ring maps of DellAmbrogioStevenson2014 are spectral and natural | 3.2 | — | not statable. Mathlib has no homogeneous spectrum of a monoid-graded ε-commutative ring (`ProjectiveSpectrum` is ℕ-graded, commutative, relevant primes only), no graded ring on ⨁ₘ Hom(1, φ(m)) (`ShiftedHom` composes but forms no graded ring), and no graded commutative 2-rings |
| Central localization: S⁻¹K ≅ K/J_S, with Spc(S⁻¹K) the primes avoiding S | 4.1 | — | not statable. Mathlib has the pretriangulated localization and `LocalizedMonoidal` on a type synonym, but no shift commutation (`CommShift₂Int`) of the localized tensor product, so the quotient is not a tt-category at the pins |
| Restriction to a quasi-compact open: K(U) = (K/K_Z)^♮, with Spc(K(U)) ≅ U | 4.2 | — | not statable, for the same reason |
| Localization at a set of compact objects: every x has a triangle s → x → l → Σs with s ∈ Loc⟨R⟩ and Hom(R, l) = 0, without representability | 5.3(ii) | `exists_triangle_localizingClosure` | stated |
| Loc⟨R⟩ ∩ T^c is the thick closure of R | 5.3(iv) | `localizingClosure_iff_triangEnvelope` | stated, for a nonempty family (see the adversarial pass) |
| In a rigidly-compactly generated category, Loc⊗⟨A⟩ for A ⊆ T^c is smashing, with idempotent triangle | 6.3(i) | — | not statable. Rigid-compact generation asks the internal hom to be exact in each variable. At the pins that needs a shift commutation of the internal-hom bifunctor compatible with that of ⊗, and Mathlib's `Functor.CommShift₂` has precomposition instances only |
| Balmer–Favi support: Supp(x ⊗ t) = supp(x) ∩ Supp(t) for compact x; Supp(g(P)) = {P} | 7.1(iv) | — | not statable: Spc(T^c) needs the tt-structure on the full subcategory of compact objects, which does not pass to a full subcategory at the pins (same `CommShift₂` limitation) |

Stratification (7.2), cohomological stratification (8.3) and cosupport (Layer 9) are definitions and dictionary items on Spc(T^c) and on the graded centre. They are not headline theorems. The module docstring of `Suggested.lean` names them among the not statable items, with what each lacks. Layer 8 also needs the graded centre Z*(T), which no library has (LocalizationOfDGCategories §0.3 plans it).

## Review notes applied

### REV-DESIGN~3/C01 (small correction): applied

- 1.2(ii) no longer cites HoveyPalmieriStrickland1997 Thm 2.1.3(d); it keeps BalmerFavi2011 Hypotheses 1.1.
- 6.1(ii) now reads "Compact and rigid objects coincide (HoveyPalmieriStrickland1997 Thm 2.1.3(d), as used in BalmerFavi2011 Hypotheses 1.1)".
- 1.1 and the reference list cite "Appendix A", not "Appendix A.2".
- `sources.toml`: HPS locator `Thm 2.1.3(d), Thm 3.3.3, Appendix A`; `cited_for` changed from 1.1, 1.2, 6.3 to 1.1, 6.1, 6.3.

### REV-DESIGN~3/C02 (small correction): applied

7.2's Remark now reads "… being Thomason (Remark 9.2); in particular the property holds when the spectrum is noetherian (BarthelCastellanaHeardNaumannPol2025 Remark 2.18(a))". The reference list and `sources.toml` carry "Remark 2.18(a)".

### REV-DESIGN~3/N01 (format note): applied

3.2(v) reads "the homogeneous non-units of the ring R•_φ form its unique maximal homogeneous ideal". The reviewer's witness is now a Check of 3.2: constant ℕ-family over a field, R•_φ = k[t], t an isomorphism of K but not a unit, maximal homogeneous ideal (t).

### REV-DESIGN~3/N02 (format note): applied

9.2 opens with "Let T be rigidly-compactly generated with Spc(T^c) weakly noetherian, with g(P) and Cosupp as in 9.1."

### REV-DESIGN~3/N03 (format note): applied, differently

MotivicHomotopyAndCobordismDictionary exists only as a DESIGN package on the board, and its README does not cite this roadmap. TriangulatedGenerationAndDecompositionsDictionary exists nowhere: not on main, not in the open pull requests, not on the board. The README therefore names neither as a consumer.

`## Downstream consumers` now says which sections a roadmap proving each literature result would cite, keyed by source:

- BHS spectral Mackey functors: 6.1, 7.1–7.2, 8.3;
- BCHNP Quillen stratification: 3.2, 8.1–8.3;
- Balmer–Gallauer permutation modules: 0.1, 3.1–3.2, 4.1;
- BCHS costratification: Layer 9;
- Vishik's motivic spectra: 2.1–2.2;
- Hopkins–Neeman–Thomason and BIK modular representations.

`plan.json` still lists the two planned consumers, since the plan is not edited.

## Corrections made at the package stage

1. **Summary generality.** The design's Summary required an essentially small category and the full shift compatibilities of 1.1 for the spectrum and the comparison map. Balmer's definition (Balmer2010 Def 1.2, Balmer2010 line 266) and the proofs of Balmer2005 Prop 2.9/2.14/Cor 2.15/Prop 2.18 and Balmer2010 Thm 5.3/Cor 5.6 use neither. The Summary and a new Conventions bullet ("Tensor triangulated in Balmer's sense") state the generality the Lean file has. Essential smallness only makes Spc(K) a set (README 2.1).
2. **1.2(i) duplicated the library.** "1 is rigid with dual 1" and "rigid objects are closed under ⊗" are Mathlib `CategoryTheory.exactPairingUnit` and `CategoryTheory.ExactPairing.tensor`. "Left and right duals agree" is `CategoryTheory.exactPairing_swap`. 1.2 cites them, and 1.2(i) keeps only the facts not in the library: invertibles, finite sums, shifts.
3. **3.1 commutativity of R_K** is Tau Ceti `TauCeti.scalar_comm`. 3.1 cites it, and `CentralRing` uses it.
4. **3.2 cone choice.** A sentence says why "cone(f) ∉ P" does not depend on the choice of cone (primes are closed under isomorphisms, via retracts).
5. **6.2 Remark misattribution.** The design said the finite chromatic localizations "are smashing in GeneralAlgebraicKTheoryPartII §4.5". §4.5 defines them and says "the finite kernels and smashing property are theorems, not parts of the notation"; the smashing statement is §4.6. The Remark, the 6.2 `*Needs:*`, the Layer 6 Dependencies and the supplier contract now cite §4.5 for the definition and §4.6 for smashing.
6. **6.3 `*Needs:*` cited EnhancedDerivedSheaves §E5:presentability.3 "for Checks", but no 6.3 Check uses it.** Removed from 6.3. It is still cited where it is used, by the 5.3 Check and the Layer 5 Dependencies. GeneralAlgebraicKTheoryPartII §4.6 is now also in the 6.3 line of the Layer 6 Dependencies.
7. **3.1's Check on k[ℤ/2]-stable modules uses HopfologicalAlgebra §2.2, but 3.1's `*Needs:*` did not cite it.** Added to the `*Needs:*` and to the Layer 3 Dependencies.
8. **6.4 Remark.** The clause "its finite acyclics are the finite p-local spectra of type at least n + 1" now carries the GeneralAlgebraicKTheoryPartII §4.6 citation that the `*Needs:*` line already named.
9. **Scope and ownership.**
   - New "Already in the library" block: `TauCeti.scalar_comm`; the three Mathlib rigidity names; Tau Ceti localizing/colocalizing closures; `TrWLocalization.isZero_obj_iff`, `trW_isInvertedBy_iff`.
   - New bullet: LocalizationOfDGCategories §3.3 is the DG-module case of 5.3(vi).
   - The EnhancedDerivedSheaves bullet now names its stable subcategories and thick tensor closures (§E5:abstract.4, `thickTensorClosure`) among the ∞-level counterparts.
10. **New Checks.**
    - 3.2: Perf(ℤ) values of ρ_K, and the refuted opposite reading.
    - 3.2: the N01 witness.
    - 5.1: the set-valued reading of compactness makes nothing compact.
    - 5.3: R = ∅, where (iv) still holds because both sides are the zero objects.

## What the README could not support

- 1.1's second item (shift compatibilities of the associator, unitors and symmetry, and the Koszul sign) is not encoded in `Suggested.lean`. No stated theorem needs it, and the README now says which statements use it: graded central rings, 3.1(i) and (iii), and ε_(Σ1) = −1 in 1.1(ii).
- The naturality clause of 3.2(ii) is not in the Lean statement (see the table).
- In Lean, compactness is "`preadditiveCoyoneda.obj (op x)` preserves colimits of every `Discrete J`, J in the morphism universe". The README says so in 5.1, and the theorems quantify over a family `G : ι → T` with ι in that universe. A set R of compact objects closed under Σ^(±1) is the special case G = R, so nothing is lost.
- `localizingClosure_iff_triangEnvelope` needs `[Nonempty ι]`. The README's 5.3(iv) says why: Mathlib's `triangEnvelope` of an empty family is empty, while Loc⟨∅⟩ is the class of zero objects. It also notes that adding 0 to R changes neither side.

No notion was moved down from a later roadmap.

## The gap record

The plan has one gap, `compact-objects-thick`, owed to DGAInfinity "Layer 5: derived modules, twisted complexes, and perfect envelopes".

- `additions.json`: `{"slug": "compact-objects-thick", "supplier": "DGAInfinity", "layer": "Layer 5: derived modules, twisted complexes, and perfect envelopes", "id": "5.6", "title": "Compact objects form a thick subcategory"}`.
- The id 5.6 is free:
  - on main, DGAInfinity Layer 5 ends with `### 5.5 Triangulated closure, perfect modules and compact objects`, followed by `### Examples` and `### Dependencies`;
  - "5.6" occurs in DGAInfinity only after GrothendieckEulerForms, not as a DGAInfinity section;
  - no open head that touches DGAInfinity has a §5.6;
  - the only other board addition to DGAInfinity is WrappedFukayaCategoriesDictionary's §2.5, in Layer 2.
- `additions/compact-objects-thick.md` is the unit `### 5.6 Compact objects form a thick subcategory`, in DGAInfinity's style: statement paragraph, then `*Needs:*`, then `**Checks.**`. It states:
  - the setting: a pretriangulated T with coproducts indexed by the morphism universe, and compactness as in §5.5 (bijectivity of ⊕ᵢ Hom(X, Yᵢ) → Hom(X, ⊕ᵢ Yᵢ) in abelian groups);
  - the claim: the compact objects contain 0 and are closed under isomorphisms, X ↦ X[±1], extensions (two-out-of-three in a distinguished triangle) and direct summands;
  - the proofs: shifts are equivalences; the five-term exact ladder Hom(Y[1], −) → Hom(X[1], −) → Hom(Z, −) → Hom(Y, −) → Hom(X, −), summed and compared, with the five lemma; a retract of a bijection is a bijection.
- The unit cites Neeman1992 Def 0.2, p. 548, which this README already gives in 5.1(i). I checked the locator at Neeman1992 line 88: Definition 0.2, "an épaisse subcategory". The marker of that page is 4, and the next page prints 549 (line 95). The citation is written inline in DGAInfinity's style, with author, title and journal, because DGAInfinity's References do not list Neeman. The unit has no record line and no gap wording.
- Checks in the unit, each computed:
  - the cone of 0 : k → k is k ⊕ k[1], and ⊕_ℕ k is not compact;
  - Hom(ℤ/p, ⊕_ℕ ℤ/p) = ⊕_ℕ ℤ/p in D(ℤ), since ℤ/p is finitely generated;
  - read with sets instead of abelian groups, the empty coproduct is 0 and Hom(X, 0) is a point, not ∅, so no object would be compact.
- README citations: 5.1(i) "(DGAInfinity §5.6; Neeman1992 Def 0.2, p. 548)", the 5.1 `*Needs:*`, the Layer 5 Dependencies, Scope and ownership, and the DGAInfinity supplier contract (used in 5.3 and 6.1).
- The worker's check (`additions.package_problems` against the content checkout's `TauCetiRoadmap/`) reports `0 problems`.

## Duplication sweep

I searched with `roadmaps grep` at main and the indexed open heads, and in the board packages, by object:

- the Balmer spectrum, tensor-triangulated categories, thick tensor ideals;
- compact objects forming a thick subcategory;
- smashing, Bousfield and Brown representability, in the design stage's sweep, repeated here for the first three.

Findings:

- **No other roadmap owns the Balmer spectrum, tt-categories, thick ⊗-ideals of a triangulated category, comparison maps, Balmer–Favi support or tt-stratification.** The general pattern `balmer spectrum|tensor[- ]triangulated|thick tensor ideal|thick ⊗-ideal` matches:
  - EnhancedDerivedSheaves §E5:abstract.4 (main; also at #1330, #5451, #5481): `stableClosure`/`thickTensorClosure` for stable ∞-categories. This is the ∞-level carrier, not the triangulated one; the Scope bullet now names it;
  - GeneralAlgebraicKTheoryPartII §8.2: standing hypotheses "⊗ exact in each variable" for a descent statement;
  - MotivesAndAlgebraicCycles / MotivesAndAlgebraicCyclesPartII: DM_gm as a thick subcategory, descendability;
  - PeriodsAndSpecialValues: DMT(F);
  - RefinedTraceMethods: induced R[C_p]-modules as a thick tensor ideal;
  - QuantumGroupsAtRootsOfUnity §9.1: negligible modules, an additive monoidal category, not triangulated;
  - HopfologicalAlgebra: the tt-structure on H-StMod, cited by a 3.1 Check;
  - QuasicoherentSheavesOnPrestacks, ChromaticHomotopyTheory: passing uses;
  - LocalizationOfDGCategories §5.1 (a supplier).

  All of these are uses in specific categories, or ∞-level counterparts.
- **Compact objects thick**: no roadmap states it for a general triangulated category. DGAInfinity §5.5 proves Perf(C) = D(C)^c for DG categories only, hence the addition.
- **Library**: `TauCeti.scalar_comm`, the three Mathlib rigidity names, and Mathlib `ObjectProperty.triangEnvelope` with its `IsTriangulated` instance are used and not restated (corrections 2–3).
- LocalizationOfDGCategories §3.3 applies Neeman's comparison to DG modules. 5.3(vi) is the general triangulated statement, so the two are not duplicates; Scope says so.

`Suggested.lean` declares nothing that another roadmap or library declares. Its seven names live in `TauCetiRoadmap.TensorTriangularGeometryDictionary`, and none is the fully qualified name of a declaration in a roadmap I can read.

## Ownership against open pull requests

I checked this with `roadmaps grep` over the open roadmap pull requests at their indexed heads (307, index of 2026-12-15) and main. The overlap list the tools produced shows no overlap changing this roadmap; the closest is LocalizationOfDGCategories (#3788). This roadmap owns the tt-notions because no open head states them (sweep above).

Open-PR suppliers:

- **LocalizationOfDGCategories, open pull request #3788** (a new roadmap; not in `merge-order/ORDER.txt`). §0.3 (graded centres; cited by 3.1 and 8.1) and §5.1 (central localization; a 4.1 Check) are present at its head. The dependency check reports no problem for this edge. The design-stage depcheck (FIX-DESIGN~2) printed the note that this supplier must be inserted before this roadmap in the merge order; today's run prints only the summary line.

Every other cited roadmap is on main.

## Supplier citations

One row per roadmap citation in a `*Needs:*` clause, plus the 5.1 prose citation of DGAInfinity §6.4. I opened each cited section and compared it with the use.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 (Checks) | EnhancedDerivedSheaves §E5:abstract.4 | yes, main ("Stable monoidal structures") | yes | homotopy category tt; "the symmetry on two classes of degree one carries the sign −1" |
| 1.1 (Checks) | SchemeAndStackFoundations §2.18 | yes, main ("Derived categories of quasi-coherent complexes") | yes | `derivedTensor` on D(O_X) |
| 3.1 | LocalizationOfDGCategories §0.3 | yes, at the head of #3788 ("Graded centres of categories") | yes | Z*(T) with `s_{X⟦1⟧} = (−1)^n (s_X)⟦1⟧` |
| 3.1 (Check) | HopfologicalAlgebra §2.2 | yes, main ("The stable category `H-StMod`") | yes | tensor product descends to the stable category, symmetric monoidal; citation added to `*Needs:*` at this stage |
| 4.1 | GeneralAlgebraicKTheory §11.4a | yes, main ("Triangulated idempotent completion") | yes | Karoubi shift and triangles, octahedral axiom, cofinality comparisons |
| 4.1 (Check) | LocalizationOfDGCategories §5.1 | yes, at the head of #3788 ("Central localization of triangulated categories") | yes | J_S thick, Hom of T/J_S = S⁻¹Hom |
| 5.1 | DGAInfinity §5.5 | yes, main | yes | defines compact objects of a triangulated category with coproducts |
| 5.1(i) (used in 5.3, 6.1) | DGAInfinity §5.6 | supplier addition in this package (`additions/compact-objects-thick.md`) | yes | thickness of compact objects |
| 5.1 (prose) | DGAInfinity §6.4 | yes, main ("Compact generators") | yes | "generation as the vanishing of the objects right orthogonal to all shifts of the generators" |
| 5.3 | GeneralAlgebraicKTheory §11.4a | yes, main | yes | idempotent completion in 5.3(vi) |
| 6.1 (Remarks) | EnhancedDerivedSheaves §E5:presentability.1 | yes, main ("Compact generation and Ind-completion") | yes | compact generation |
| 6.1 (Remarks) | EnhancedDerivedSheaves §E5:presentability.4 | yes, main ("Dualizable, compactly assembled and rigid categories") | yes | the Remark says only that this rigidity is a different notion |
| 6.2 (Remarks) | AnalyticStacks §2.5 | yes, main ("Idempotent algebras, the smashing spectrum and immersions") | yes | |
| 6.2 (Remarks) | BordismFormalGroups §6.1 | yes, main ("Spectral Bousfield localization") | yes | |
| 6.2 (Remarks) | GeneralAlgebraicKTheoryPartII §4.5 | yes, main ("Finite chromatic localizations") | yes, for the definition | before this package it was cited for smashing, which §4.5 defers to a theorem (correction 5) |
| 6.2 (Remarks) | GeneralAlgebraicKTheoryPartII §4.6 | yes, main ("Finite localization kernels") | yes | "this localization is smashing"; citation added at this stage |
| 6.3 (Check) | GeneralAlgebraicKTheoryPartII §4.6 | yes, main | yes | kernel generated by finite p-primary spectra of type ≥ n + 1 |
| 6.4 (Remark) | BordismFormalGroups §6.4 | yes, main ("Johnson–Wilson classes, smashing and fracture") | yes | "Prove the Hopkins–Ravenel smashing theorem" |
| 6.4 (Remark) | GeneralAlgebraicKTheoryPartII §4.6 | yes, main | yes | finite acyclics of type ≥ n + 1 |
| 8.1 | LocalizationOfDGCategories §0.3 | yes, at the head of #3788 | yes | Z*(T) and its action on Hom* |

The 5.3 Check cites EnhancedDerivedSheaves §E5:presentability.3 ("Verdier quotients, compactness and group actions": "the compact objects are the retract closure of C/D"). It is named in the Layer 5 Dependencies and the supplier contract, not in the 5.3 `*Needs:*` line; found on main, and it states what the Check uses.

## Adversarial pass

Every row has at least one computed value.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsThickTensorIdeal` | Perf(k), k a field; one-sided closure; iso-closure | a nonzero perfect complex over k is ⊕ Σ^(nᵢ) k, so k is a summand of a shift of it, and its thick closure is all of Perf(k): the ideals are {0} and Perf(k). x ⊗ y ≅ y ⊗ x by the symmetry, and retract-stability includes iso-closure, so closure under x ⊗ − gives closure under − ⊗ x | two-sided in the symmetric setting the theorems assume | 1.3 sentence lists what the predicate contains |
| `Spc`, its topology | K = 0; Perf(k); Perf(ℤ) | K = 0: every object is zero, so an ideal containing 0 is ⊤ and `ne_top` fails: Spc = ∅. Perf(k): dim H*(x ⊗ y) = dim H*(x) · dim H*(y), so {0} is prime and is the only proper thick ideal. Perf(ℤ): P_(p) = complexes acyclic at (p), P_(0) = torsion homology; the basic open {P : ℤ/p ∈ P} is every prime except P_(p) | U(x) = complement of supp(x), as Balmer2005 | 2.1 sentence (definition for every tt-category) |
| `spectralSpace_spc` | the three instances above | ∅ is spectral (compact, T0, quasi-sober, quasi-separated, prespectral vacuously); a point; Spec ℤ | holds | Conventions bullet on Balmer's sense |
| `CentralRing`, its `CommRing` | Perf(k), Perf(ℤ), K₁ × K₂; Mathlib's order of multiplication | End(1) = k, ℤ, R₁ × R₂. At the pin `End` is a structure with `a * b = .of (b.asHom ≫ a.asHom)`, so `mul_comm a b` is `scalar_comm b.asHom a.asHom` through `End.homEquiv.injective`; a scratch file with this elaborates | holds | `abbrev`, and the theorem quantifies over `f : 𝟙_ C ⟶ 𝟙_ C` with `End.of f` |
| `exists_continuous_comparisonMap` | Perf(ℤ) at P_(p) and P_(0); Perf(k); the opposite reading; K = 0 | cone(n) = ℤ/n for n ≠ 0, cone(0) = ℤ ⊕ ℤ[1]. ℤ/n ∉ P_(p) ⟺ p ∣ n, so ρ(P_(p)) = (p); ℤ/n ∈ P_(0) for n ≠ 0, so ρ(P_(0)) = (0). Perf(k): ρ({0}) = (0). {f : cone(f) ∈ P} contains 1, since cone(id) = 0, so it is never proper. K = 0: Spc = ∅ and Spec of the zero ring = ∅ | holds; the clause determines ρ | two Checks in 3.2 |
| 3.2(v) | constant ℕ-family over k | R•_φ = k[t]; t: 1 → φ(1) is an isomorphism of K but not a unit; maximal homogeneous ideal (t); "isomorphisms of K" would give (0), not maximal | N01 wording needed | Check in 3.2 |
| `exists_triangle_localizingClosure` | D(ℤ), G = (ℤ/p), X = ℤ; ι empty; X = 0 | S = Σ⁻¹(ℤ[1/p]/ℤ) → ℤ → ℤ[1/p] → ℤ[1/p]/ℤ. Hom(ℤ/p, ℤ[1/p]) = 0 and Ext¹(ℤ/p, ℤ[1/p]) = ℤ[1/p]/p = 0, so Hom(Σⁿ ℤ/p, L) = 0 for all n. ℤ[1/p]/ℤ = colim ℤ/p^k, iterated extensions of ℤ/p and a homotopy colimit, lies in Loc⟨ℤ/p⟩. ι empty: S = 0, L = X, triangle 0 → X → X → 0 | holds; ι empty is harmless here | none |
| `localizingClosure_iff_triangEnvelope` | ι empty with X = 0; D(ℤ), G = (ℤ/p), X = ℤ, ℤ/p², ℤ/p^∞ | ι = `Empty`: `(ofObj G).localizingClosure 0` holds (`ObjectProperty.prop_of_isZero`), while `¬ (ofObj G).triangEnvelope X` for every X (each closure step of ⊥ is ⊥; Mathlib's `IsTriangulated` instance for `triangEnvelope` asks `[P.Nonempty]`). Both proved in a scratch file, which elaborates with no message. So the statement is false for empty ι. X = ℤ: Hom(ℤ, ℤ[1/p]) ≠ 0 with ℤ[1/p] ∈ ⟨Σⁿℤ/p⟩^⊥, so ℤ ∉ Loc, and both sides are false. ℤ/p² (extension of ℤ/p by ℤ/p): both sides true. ℤ/p^∞ ∈ Loc but not compact (hX fails), and not in the thick closure (no p^N kills it) | `[Nonempty ι]` and `hX` both needed | hypothesis `[Nonempty ι]`; 5.3(iv) sentence; R = ∅ Check |
| compactness reading (5.1) | sets instead of abelian groups | empty family: coproduct 0, Hom(x, 0) = point ≠ ∅, so no object is compact; in abelian groups both sides are 0 | abelian-group reading needed | Check in 5.1 |
| DGAInfinity §5.6 (addition) | D(k); D(ℤ) with ℤ/p; set-valued reading | cone(0: k → k) = k ⊕ k[1] compact; ⊕_ℕ k not compact; Hom(ℤ/p, ⊕_ℕ ℤ/p) = ⊕_ℕ ℤ/p; Hom(X, 0) = point | holds | Checks in the unit |

## Elaboration

I ran `lake env lean` on `packages/TensorTriangularGeometryDictionary/Suggested.lean` from the content checkout, after the last change to the file. Output: exactly **4** warnings `declaration uses 'sorry'`, at lines 110, 138, 158 and 174 (`spectralSpace_spc`, `exists_continuous_comparisonMap`, `exists_triangle_localizingClosure`, `localizingClosure_iff_triangEnvelope`). No other message, no error.

The file:
- first line `module`;
- 10 Mathlib modules and 2 Tau Ceti modules (`TauCeti.CategoryTheory.Monoidal.Scalar`, `TauCeti.CategoryTheory.Triangulated.LocalizingClosure`), all as `public import`;
- `@[expose] public section`, because the module system otherwise does not unfold `CentralRing` downstream;
- a module docstring naming the stated and the not-statable headlines;
- `/-! ## Layer k: … -/` comments, and a docstring on every declaration;
- no `set_option`, no sorry'd data, `theorem` throughout.

`TauCeti.CategoryTheory.Triangulated.LocalizingClosure` had no olean, so I ran `lake build TauCeti.CategoryTheory.Triangulated.LocalizingClosure` from the content checkout (success).

`#check @` comparison: a scratch copy of the file with `#check @` of all eleven declarations and fields, under `pp.funBinderTypes`. I compared each elaborated type with the README statement:

- every instance binder is present as intended, including:
  - `IsTriangulated C`, `MonoidalPreadditive C`, `SymmetricCategory C`;
  - `(curriedTensor C).CommShift₂Int`;
  - both families `((curriedTensor C).obj X).IsTriangulated` and `((curriedTensor C).flip.obj X).IsTriangulated`;
  - `HasCoproducts.{v}`, `Nonempty ι`;
- `hG`/`hX` quantify over `J : Type v`;
- the comparison clause reads `{ asHom := f } ∈ (ρ P).asIdeal ↔ ¬P.carrier Z` for every distinguished `Triangle.mk f g h`.

Nothing was lost or auto-bound, and nothing changed after the comparison.

## Checks run

Dependency check (the brief's command, after the last README edit):

    depcheck: 33 roadmaps, 132 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. TensorTriangularGeometryDictionary is in `merge-order/ORDER.txt` (line 369). LocalizationOfDGCategories is not there; see "Ownership".

Full gate on a scratch copy (`README.md`, `Suggested.lean`, `metadata.toml`), after the last edit:

    gate TensorTriangularGeometryDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

`git=1` is the only failure, because the scratch copy is not a git repository.

Other checks:

- **Additions check.** `additions.package_problems`, run with the worker's Python: `0 problems`.
- **Resolver.** `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name missing anywhere.
- **Library names.** The resolver does not check library names, so a script read every backticked name in the README and found its last component declared in Mathlib or Tau Ceti at the pins, or in `Suggested.lean`. None was missing. I checked the namespaces of the less common ones by hand: `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`/`instRigidCategory`/`instPretriangulated`, `TauCeti.scalar_comm`, `CategoryTheory.exactPairingUnit`, `CategoryTheory.ExactPairing.tensor`, `CategoryTheory.exactPairing_swap`. Every name declared in `Suggested.lean` appears in the README.
- **Summary.** 498 words.

## Sources

- **No fetch at this stage.** No `needs-references.toml` was written.
- **Locators checked:**
  - Neeman1992 line 88 (Definition 0.2, p. 548);
  - Neeman1992 lines 203–400 (Def 1.4 to Lemma 2.2, pp. 551–556) for the hypotheses of 5.3(ii) and (iv): only coproducts, and R compact and closed under Σ^(±1);
  - Balmer2010 line 266 (Def 1.2) and lines 434–499 (Prop 2.13, Thm 2.15), for the Balmer's-sense convention.
- **Manifest changes:**
  - HoveyPalmieriStrickland1997 locator and `cited_for` (C01);
  - BarthelCastellanaHeardNaumannPol2025 locator "Remark 2.18(a)" (C02);
  - `cited_for` aligned with the sections that cite each source: Balmer2005 drops 4.2, BalmerFavi2011 adds 5.1, BarthelHeardSanders2023Strat drops 6.2, BensonIyengarKrause2011 adds 3.1, BalmerGallauer2025 drops 1.1. These mismatches were in the design manifest; no citation was removed from the README to produce them.
- **HoveyPalmieriStrickland1997** stays uncertified with no text, cited by locator as settled.
- **Source issue, carried over from the review.** Balmer2010 Prop 4.2 needs K ≠ 0. README 2.1(vi) already says "For K ≠ 0 … (Balmer2010 Prop 4.2, whose step from the last condition back needs K ≠ 0)".

## Untrusted text

None of the texts I read addressed an instruction to the worker:

- the roadmap READMEs (DGAInfinity, EnhancedDerivedSheaves, GeneralAlgebraicKTheory, GeneralAlgebraicKTheoryPartII, BordismFormalGroups, AnalyticStacks, SchemeAndStackFoundations, HopfologicalAlgebra on main; LocalizationOfDGCategories at its head);
- the `roadmaps grep` hits;
- the design reviews;
- the source extractions.
