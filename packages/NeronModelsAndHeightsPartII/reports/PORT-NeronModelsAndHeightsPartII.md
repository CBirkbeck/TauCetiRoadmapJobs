# PORT-NeronModelsAndHeightsPartII

- Branch: `roadmap/neron-models-and-heights-part-ii`
- Head commit: `ec8eeec` ("NeronModelsAndHeightsPartII: roadmap (README, Suggested.lean, metadata)"), on top of
  `aa33c1d` (the supplier additions, as the worker applied them).
- Folder: `TauCetiRoadmap/NeronModelsAndHeightsPartII/{README.md,Suggested.lean,metadata.toml}`. Nothing
  outside the folder is changed by the port commit.

## Build

`lake build TauCetiRoadmap.NeronModelsAndHeightsPartII.Suggested`:

```
Build completed successfully (9488 jobs).
```

6 warnings, all `declaration uses `sorry`` (lines 135, 147, 163, 187, 326, 342, the six theorems). No
other warning or message.

## Gate

```
gate NeronModelsAndHeightsPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 71c17c1); NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
```

The first run, before the commit, failed on `dirty=1` only (the folder was untracked). The run above is on the
committed head.

## Dependency check

```
depcheck: 159 roadmaps, 1057 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. In the merge order this roadmap (line 555) comes after all of its
suppliers in the family: DivisorClassesOnSurfacesOverFiniteFields (549), its Part III (550) and Part II (551),
AbelianDualityAndLifting (552) and NeronModelsAndHeights (554).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 71c17c1); NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap serves the Birch–Swinnerton-Dyer theorem for abelian varieties over global function fields:
for every abelian variety `A` over such a field `K`, `Ш(A/K)` is finite and `L(A, s)` has at `s = 1` the
order and the leading coefficient of the formula. DivisorClassesOnSurfacesOverFiniteFields states that
theorem given named inputs. One of those inputs says that the formula follows once one primary part of
`Ш(A/K)` is finite. It has a formal proof through three statements: one on Néron models, made in
NeronModelsAndHeights, and one each on local factors and on heights, made here. FunctionFieldLeadingTerms
then compares them with the objects of the formula. Over the base curves of
DivisorClassesOnSurfacesOverFiniteFieldsPartIII, the roadmap builds four things:

- the Frobenius polynomial of a smooth geometrically connected commutative group over a finite field.
  It is the only monic rational polynomial with nonzero constant term, roots of absolute value at most
  `q^(−1/2)` and the normalized point counts over every finite extension, and it is the characteristic
  polynomial of geometric Frobenius on the rational Tate module;
- the residue tests in equal positive characteristic, which identify the inertia and Frobenius elements
  of a henselian, integrally closed local domain through their action on roots of unity;
- the local polynomial of an abelian variety at every place, by geometric Frobenius on the inertia
  invariants of `H¹(A_K̄, ℚ_ℓ)`. It exists and is unique, with `P(0) = 1`, `P(1) > 0` and local volume
  `P(1)·c_v` on every Néron model, at every reduction type with no semistability, and it is identified
  with the local Euler factor;
- heights of dual triples, characterized by degrees on all good models, with height witnesses, rational
  regulators, the Mordell–Weil package (finite generation, a unique height, a positive regulator) and the
  bounded comparison with heights on proper models.

The pull request also adds six sections to suppliers, each in that roadmap's own generality:

- AbelianVarietiesOverFiniteFields §1.9, Frobenius polynomials of smooth connected commutative groups;
- SchemeAndStackFoundations §3.9, Picard groups of faithfully flat families;
- NeronModelsAndSemistableAbelianVarieties §5.8, torsion of a smooth commutative group over a henselian
  local ring;
- NeronModelsAndSemistableAbelianVarieties §5.9, the local Euler polynomial through the identity component;
- AbelianSchemesAndArithmeticModuli §A4.15, first étale cohomology over a separably closed field;
- HeightsRationalPointsAndObstructions §1.20, the Néron–Tate pairing over a global function field by
  Néron models.

## Dependencies still in pull requests

NeronModelsAndHeights, AbelianDualityAndLifting, DivisorClassesOnSurfacesOverFiniteFields,
DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII. Each is a new
roadmap folder at an open head and comes earlier in the merge order. The cited sections were read at those
heads:

- NeronModelsAndHeights: §§2.2 (a), (b) with clauses (2) and (4), 2.3 (b) and (c), 3.4 (c), and the base tools of
  §1.1 (d);
- AbelianDualityAndLifting: §2.4 with its clauses existence, isogenous, polar, diagonal, injective rows,
  torsion and multiplication, and §1.1;
- DivisorClassesOnSurfacesOverFiniteFieldsPartII: §1.2 (b). The five predicates of `Suggested.lean` have the
  same bodies as at its head.

**Only an open revision defines:** NeronModelsAndSemistableAbelianVarieties §2.10 (finite index of the
sections of the identity component). The pull request of NeronModelsAndHeights adds it, and I read it at that
head. This README cites it only in Scope and ownership and in the contract of NeronModelsAndHeights, on no
needs line. The overlap report also lists SchemeAndStackFoundations §3.9 here. That section is now defined in
this branch by the supplier additions (`aa33c1d`), so this roadmap does not depend on the other pull requests
that also add a §3.9 (next section).

**Two adders of one id:**

- SchemeAndStackFoundations §3.9 is also added by the open pull requests of TwistedBundlesAndHermitianPencilsPartIV,
  TwistedBundlesAndHermitianPencilsPartV, DivisorClassesOnSurfacesOverFiniteFieldsPartIII and
  AbelianDualityOnToriPartII, and by board packages. The second to merge renumbers its addition and its
  citations.
- AbelianSchemesAndArithmeticModuli §A4.15 is also the id of an addition in the board package
  CrystalsAndSyntomicWindowsPartII. The same rule applies.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already meets the Lean form:

- the six headline theorems, each with `sorry`;
- 18 definitions with real bodies on native carriers, each needed to state them. These are the base and
  generic-point notions, fittedness, transport, the rational Tate module, the residue condition, absolute
  degree, height, witness and regulator, and the duality predicate of
  DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b), restated because a roadmap file cannot import
  another;
- no sorry'd data, no `example`, no `set_option`, no `variable`.

The file is byte-identical to the package's. No headline statable at the pins is missing:

- the local factors theorem §2.2 (c), with §§2.2 (d) and 2.8, stays not statable, for the reason the module
  docstring gives (no `ℓ`-adic carrier with a linear action at the pins);
- §2.7 needs the local Euler factor of ArithmeticGaloisRepresentations §6.3, which the pins lack;
- finite generation of `A(K)` is HeightsRationalPointsAndObstructions §5.13b and is not restated.

**Imports.** I appended `#min_imports` temporarily and built once. It printed "Imports are minimal." for the
present header: six `Mathlib.*` and four `TauCeti.*` modules, all public imports, no other package, no
roadmap module.

**Signature check.** I appended `#check @name` for all 24 declarations in the same build and compared each
elaborated type with its README statement. Every binder the README names is present:

- the good group of §1.6: `[Finite k]`, `SmoothOfRelativeDimension d G.hom`, `GeometricallyConnected`,
  `IsSeparated`, `QuasiCompact`;
- `residueTests`: `HenselianLocalRing O`, `CharP O p`, `IsIntegrallyClosed O`, a finite residue field,
  `IsFractionRing O F`, `IsAlgClosure F Fa`, the scalar tower, and `0 < m`;
- `mordellWeilPackage` and `properHeights`: `SmoothOfRelativeDimension 1 π`, `IsProjective π`,
  `GeometricallyConnected π`, `IsIntegral X` and `Represents A.toOver 1 D.toOver P`.

Nothing changed. I then removed the `#check` and `#min_imports` lines (the file is again identical to the
package's) and rebuilt for the outcome above.

## Changes made in the port, and the review's remarks

- **C01 (needs lines in parentheses): applied.** The six suppliers' sections are applied in this branch, and
  NeronModelsAndHeights and AbelianDualityAndLifting are readable at their open heads, so the needs lines of
  §§1.6, 2.2, 2.7, 2.8, 3.4 and 3.5 now use plain `§` citations. Examples: `AbelianVarietiesOverFiniteFields §1.9`,
  `NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 and 5.8`, `AbelianSchemesAndArithmeticModuli §§A2.5, A2.8
  and A4.15`, `SchemeAndStackFoundations §§3.4 and 3.9`, `HeightsRationalPointsAndObstructions §§1.20 and 5.13b`,
  `AbelianDualityAndLifting §2.4`. The section check resolves all of them (0 findings). The Conventions
  paragraph "Citations of the two base roadmaps of this family" described the old form and is deleted.
- **C02 (SchemeAndStackFoundations §3.9 shared with other additions): no edit.** See "Two adders of one id".
- **N01 (EGA IV₄ missing from the References of SchemeAndStackFoundations): unresolved.** The port edits no
  other roadmap's folder. The applied §3.9 cites EGA IV₄ (Corollaire 21.4.13, Proposition 21.4.9, Corollaire
  21.4.11), and that roadmap's References still list EGA I and EGA IV₃ only. One added line in that README's
  References would settle it.
- **Added (reviewer's read):** a comparison under `### From Tau Ceti`. Tau Ceti's
  `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction` and
  `WeierstrassCurve.localPolynomial_eq_of_not_hasGoodReduction` (in
  `TauCeti/AlgebraicGeometry/EllipticCurve/LocalPolynomial.lean`) give Mathlib's elliptic local polynomial as
  `1 − aT + qT²` at good reduction and `1 − aT` at bad reduction, `a` the trace of the reduced minimal model
  with its singular point counted (`frobeniusTrace`, `TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean`).
  The values agree with the Checks of §§2.2 and 2.7. This is a comparison, not a supplier of any statement.
- **Added (adversarial pass):** a negative-control Check in §3.6. For `S = Spec ℤ_p` (Dedekind, with function
  field `ℚ_p` not finitely generated over `ℚ`), an elliptic curve over `ℤ_p` has `E(ℤ_p) = E(ℚ_p)` uncountable,
  so the hypothesis on the function field is needed.
- Nothing else in the README changed. The package was already in the TauCetiRoadmap order: Summary, "How to
  read the build", Conventions, Layers 1–3, Downstream consumers, Scope and ownership, Exact supplier
  contracts, References. The Summary opens with the end goal and the chain to it, as the filed text gives
  them. The overview runs to about 520 words, a little over the guide's "about 500"; I left it, since every
  sentence carries a headline hypothesis.
- `metadata.toml`: `topic = "math.NT"`, `core = true`, as for HeightsRationalPointsAndObstructions on main.
  Number theory is a core area.

## Supplier replacements and duplication removals

None in the port. The package had already cited every restated statement to its owner, as Scope and
ownership records:

- the Euler-factor facts and the real regulator: DivisorClassesOnSurfacesOverFiniteFields §§4.3–4.5;
- finite generation: HeightsRationalPointsAndObstructions §5.13b;
- the count `#N_k(k) = #Φ_A(k)·#N⁰_k(k)`: RelativeJacobiansAndIntegralCurveModels §4.1 with
  NeronModelsAndSemistableAbelianVarieties §2.2.

**Sweep (by object), at main and at the 469 open heads, with `roadmaps grep`:**

- "fitted to the counts" and "weak Mordell–Weil hypothesis": no match outside this roadmap.
- "finitely generated" sections of abelian schemes: no match.
- The residue tests: the only matches are other uses of the phrase (Tate's algorithm in
  NeronModelsAndSemistableAbelianVarieties, residue tests of differentials and power series).
- Height witnesses: matches in CertifiedModularFunctionComputation, ConvexLifting and
  TensorProductCombinatorics, all on other subjects.
- The regulator of a pairing: only PadicHodgeRegulators, on another object.
- "Local polynomial": the matches are elliptic or automorphic local polynomials. The pinned Tau Ceti has
  `WeierstrassCurve.localPolynomial_*` (elliptic curves only), the elliptic Néron–Tate regulator
  (`TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/Regulator/Basic.lean`, Weierstrass curves only), and no
  Frobenius polynomial of a group scheme. None is a match: each is a more special statement.

The library near-matches of the job had no hit for any declaration.

**Ownership against open work:** checked against the open roadmap pull requests the brief lists, with
`roadmaps grep`, and against the board packages of the family. FunctionFieldLeadingTerms and its Parts,
TransferToTheTorus and CrystalsAndSyntomicWindowsPartV cite this roadmap by section and own none of its
objects. No declaration of `Suggested.lean` has the fully qualified name of a declaration in another roadmap.
The five duality predicates stand under this roadmap's namespace, with the bodies of
DivisorClassesOnSurfacesOverFiniteFieldsPartII.

## Supplier citations of the changed needs lines

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.6 | AbelianVarietiesOverFiniteFields §1.9 | this branch (supplier commit) | yes | (a) uniqueness and existence, (b) finiteness of `ℓ`-torsion and the characteristic polynomial, (c) degree `2g` and `P(0) = q^(−g)` |
| 2.2 | NeronModelsAndHeights §§2.2 and 3.4 | open head | yes | §2.2 (a) `c_v` and its component counts, `c_v ≥ 1`; (b) (4) bijectivity along `O_v → R`; §3.4 (c) the volume |
| 2.2 | AbelianDualityAndLifting §2.4 | open head | yes | existence, isogenous, injective rows, torsion, multiplication |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 and 5.8 | main; §5.8 this branch | yes | §5.8: `G(R)[n] → G(k)[n]` bijective over a henselian local `R`, hence on `V_ℓ` |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 and 5.9 | main; §5.9 this branch | yes | §5.9: `P_v(A, T) = det(1 − qT·Frob_q | V_ℓ M_k⁰(k̄))`, every reduction type |
| 2.8 | AbelianDualityAndLifting §2.4 | open head | yes | (d) of §2.2, which §2.8 takes |
| 2.8 | AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.15 | main; §A4.15 this branch | yes | §A4.15 (2), (3): `Hom(V_ℓ A, ℚ_ℓ) ≅ V_ℓ A(−1)`, equivariant over a field of definition of `A` and the polarization |
| 3.4 | SchemeAndStackFoundations §§3.4 and 3.9 | main; §3.9 this branch | yes | §3.9: the kernel of `Pic X → Pic X_η` is `π^* Pic S` for smooth `π` with geometrically integral fibres over a regular integral base |
| 3.4 | HeightsRationalPointsAndObstructions §§1.20 and 5.13b | main; §1.20 this branch | yes | §1.20 (a), (b), (d); §5.13b: `A(E)` finitely generated for `E` finitely generated over its prime field |
| 3.5 | HeightsRationalPointsAndObstructions §§0.34 and 1.20 | main; §1.20 this branch | yes | §1.20 (c), the bound on proper models; §0.34, model and local heights agree |

The library declarations named in the README were checked at the pins (Tau Ceti `f98bd9c`, Mathlib
`9a422c5`):

- Tau Ceti: `TauCeti.TateModule`, `AbelianVariety`, `AbelianScheme`, `LineBundleClass.eulerDegree`,
  `IsProjective`, `TauCeti.AlgebraicGeometry.IsRegular.of_smooth`
  (`AlgebraicGeometry/Scheme/Regular/Scheme.lean`), `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`
  (`RingTheory/RegularLocalRing/UniqueFactorization.lean`), `weilToLineBundleClassHom_surjective`
  (`AlgebraicGeometry/CartierDivisor/Factorial.lean`), `pullback_genericFiberι_eq_one_iff`
  (`AlgebraicGeometry/SpecialFiber/Picard.lean`), `TauCeti.GroupScheme.surjective_langMap`,
  `Sheaf.H.pullback`, `smallEtalePullbackConstantSheafIso`;
- Mathlib: `EllAdicCohomology` (`AlgebraicGeometry/Sites/ElladicCohomology.lean`).

The Lean names are confirmed by the build.

## Adversarial pass (instances of my own, values computed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, Frobenius | `q = 3`, `ℓ = 2`, `Ω = 𝔽̄_3` | geometric `σ = φ⁻¹` sends `i ∈ μ_4 ⊂ 𝔽_9` to `i^3 = −i`, that is `ζ ↦ ζ^(3⁻¹)` with `3·3 ≡ 1 mod 4`; on `T_2 μ` it is multiplication by `3⁻¹`, so `V_2 𝔾_m` has eigenvalue `q⁻¹` | true | none |
| 1.1 (a) fittedness | `𝔾_m/𝔽_3`; `X·(X − 1/3)` | `P = X − 1/3`: `n = 1`: `2/3 = 2/3`; `n = 2`: `8/9 = 8/9`; `|α|² = 1/9 ≤ 1/3`. `X(X − 1/3)` has the same products for `n ≥ 1` (`0^n = 0`) and is excluded only by `P(0) ≠ 0`; `n = 0` is vacuous (no field has one element) | true; `P(0) ≠ 0` needed for uniqueness | none |
| 1.1 (d) arithmetic polynomial | supersingular `E/𝔽_3`, `a = 0`; `𝔾_m/𝔽_3` | `P = X² + 1/3`, arithmetic `3·(X²·P(1/X)) = X² + 3`, value `4 = #E(𝔽_3)`; `𝔾_m`: `X − 3` at `1` is `−2 ≠ 2` | true; the value at `1` holds for abelian varieties only, as stated | none |
| 1.1 (d) extension | `𝔾_m`, `𝔽_3 → 𝔽_9`; `E/𝔽_2`, `a = 1`, `𝔽_4` | root `1/3 ↦ 1/9`, `P = X − 1/9 = P_(𝔾_m/𝔽_9)`; squares of the roots of `P_E`: sum `−3/4`, product `1/4`, `P_(E′)(1) = 2 = 8/4` | true | none |
| 1.6, `existsUnique_isFittedToCounts` | `𝔾_a × 𝔾_m/𝔽_2`, `d = 2`; `ℤ/2` | counts `2^n(2^n − 1)/4^n = 1 − 2^(−n)`, so `P = X − 1/2`; `ℤ/2`: count `2` against `∏(1 − α^n) → 1` | true; geometric connectedness needed | none |
| `charpoly_rationalTateModule` | `𝔾_a/𝔽_p`, `ℓ = p`; `𝔾_m/𝔽_3`, `ℓ = 2` | `𝔾_a(Ω)[p] = Ω` infinite, so `(ℓ : k) ≠ 0` is needed; `σ_*(u) = σ(u)` on `𝔾_m(Ω) = Ω^×`, eigenvalue `1/3`, charpoly `X − 1/3 = P` | true | none |
| `isFittedToCounts_abelianVariety` | `d = 0`; `E/𝔽_2`, `a = 1` | `P = 1`: degree `0`, `P(0) = 1 = 2^0`; `P = X² − X/2 + 1/2`: degree `2`, `P(0) = 1/2` | true | none |
| 2.1, `residueTests` | `𝔽_2[[t]]`, `σ: t^(1/3) ↦ ωt^(1/3)`; `𝔽_3[[t]]`, `m = 3`; `ℤ_3` with `ζ_9`; `m = 0` | tame `σ` trivial on residues and on `𝔽̄_2`: both tests pass for `m = 1`. `1 ⊗ φ⁻¹` on `ζ ∈ 𝔽_9`: `(ζ³)³ = ζ` (`φ⁻¹ = φ` on `𝔽_9`). `[ℚ_3(ζ_9) : ℚ_3] = 6`, totally ramified, so an inertia element moves `ζ_9` and the root test fails in characteristic `0`. `m = 0`: `x = 0` makes `1 − 0` a unit and `ω ≠ 1` in `𝔽̄_p`, so both sides are false and the equivalence holds trivially | true; characteristic `p` needed; `0 < m` not needed for truth | none (kept as filed, "for `m ≥ 1`") |
| 2.2 (b), (c) | nonsplit `I_4/𝔽_5`; additive type IV over `𝔽_7`, trivial action on `ℤ/3`; zero variety; `𝔾_m` | `I_4`: `−1` on `ℤ/4` fixes `{0, 2}`, `c_v = 2`, `#G⁰ = 6`, `P = 1 + t/5`, `#G(k) = 12`, volume `12/5 = (6/5)·2`. IV: `c_v = 3`, `P = 1`, volume `21/7 = 3`. Zero: `P = 1`, `1 = 1·1`. `𝔾_m`: `1 − t`, value `0` at `1` | true; `P(1) > 0` for abelian varieties only | none |
| 2.2 (d) | `K = K_v = 𝔽_q`, `E` with arithmetic roots `α`, `ᾱ` | `σ_*` has eigenvalues `α⁻¹`, `ᾱ⁻¹`; `q·α⁻¹ = ᾱ`, `q·ᾱ⁻¹ = α`, the eigenvalues of geometric Frobenius on `H¹` | true | none |
| 2.2 (e1), (g) | place of degree `2` on `ℙ¹/𝔽_2`, `q_v = 4` | roots of unity of `K_v^alg` lie in `𝔽̄_2 ⊂ F`, so inertia fixes `F`; `τ(x) = x^4` on `𝔽_16` (`4·4 ≡ 1 mod 15`), `τ(x)^4 = x^16 = x` | true | none |
| 2.7 (a) | nonsplit, `q = 5` | reverse of `X + 1/5` is `1 + X/5`, at `5T` it is `1 + T`, which is Mathlib's nonsplit factor and Tau Ceti's `1 − aT` with `a = −1` | true | none |
| 2.7 (b) | type IV over `𝔽_7`, trivial action on `ℤ/3` | `#N⁰_k(k) = 7`, `#Φ_A(k) = 3`, `#N_k(k) = 21`; `P_v(A, 1/7)·3 = 3 = 21/7`; `P_v(A, 1/7) = 7/7 = 1 > 0` | true | none |
| 2.8 | good `E/𝔽_5`, `a = 2` | `P(t) = 1 − (2/5)t + (1/5)t²`; `P_v(t/5) = 1 − 2t/5 + 5t²/25`, equal | true | none |
| 3.3 (a), `absDeg` | `ℙ¹/𝔽_9` | `Nat.log 3 9 = 2`; `O(1)` has absolute degree `2`; a place of degree `2` has `q_v = 81`, `log_3 81 = 4 = 2·2`; with natural logarithms `4 log 3`, not an integer | true | none |
| 3.3 (c) witness | `m = 2`, `n = 3` | `6(h − h′)(x, y) = 0` gives `(h − h′)(x, y) = 0` in `ℚ`; with values in `ℤ/6` it would not | true | none |
| 3.3 (d), `IsRegulator` | Gram `[[2,1],[1,2]]` on `ℤ²`; change of basis `x₁ ↦ x₁ + x₂`; `h = 0` of rank `1`; `ℤ` against `ℤ²` | `r = 3`; new rows `(3, 3)`, `(1, 2)`, determinant `3`; `h = 0` gives the regulator `0`, so `r > 0` in §3.4 (b) is not vacuous; different ranks give no common `n`, so no regulator | true | none |
| 3.4 (b), `mordellWeilPackage` | `A = D = 0`; constant `E₀` with `X = E₀` | zero: `Represents` holds with the trivial class, `h = 0` is unique, witness `G = H = X`, `n = 0`, `r = 1 > 0`. `E₀`: `id` has infinite order (`n·id = [n] ≠ 0`) and is not constant; constant points lie in the finite `E₀(k)` | true | none |
| 3.5, `properHeights` | `A = D = 0`; twist by `π^*O(v)`, `deg_k v = 3` over `𝔽_4`; disjoint union with a closed point | `C = 0`; shift `log_2 64 = 6` for every section, the limit over `n²` unchanged; no section meets the extra point (`X` connected, a section is onto `X`) | true | none |
| 3.6 | `E₀ × 𝕋_p`; `S = E₀`, `n = 0`; `S = Spec ℤ_p` | `A(𝕋_p) = E₀(𝔽_p)`, finite; the diagonal has infinite order; `E(ℤ_p) = E(ℚ_p)` uncountable | true; finite generation of the function field needed | negative-control Check added |
| Tau Ceti comparison added under `### From Tau Ceti` | split, nonsplit, additive, good | `pointCount` of the reduced model with its node: split `q`, so `a = 1`, `1 − T`; nonsplit `q + 2`, `a = −1`, `1 + T`; additive `q + 1`, `a = 0`, `1`; good `1 − aT + qT²` | agrees with §§2.2 and 2.7 | comparison added |

## Anything unresolved

- **N01, outside this folder.** SchemeAndStackFoundations' References lack EGA IV₄, which its applied §3.9
  cites. The port may not edit that folder.
- **The Frobenius row of AbelianVarietiesOverFiniteFields' Conventions, outside this folder.** The row reads
  "Geometric Frobenius never appears except as `π_A⁻¹` on `V_ℓ A` in 2.1". That roadmap's own §1.5 and the
  applied §1.9 both go beyond it. §1.9 says so itself. Correcting the row is that roadmap's revision.
- **Licence question for the human reviewers, carried from the accepted review.** `IsRegulator`, `IsHeight`,
  `IsHeightWitness` and `absDeg` follow, in name and in the shape of the statement, files of OAI26lib
  (Apache-2.0), restated on Mathlib and Tau Ceti carriers.
- **Dependencies still at open heads.** The cited sections of NeronModelsAndHeights and AbelianDualityAndLifting
  were read at their open heads. If those roadmaps are renumbered before they merge, the citations here follow.
- No passage of the package, the reports or the roadmaps I read asked for an action outside the job.

## Filed text

| filed section (board issue 45399) | where in the roadmap | status |
| --- | --- | --- |
| Scope, statuses, notation | Summary, Conventions (bases, commutative groups, Tate modules, dual triples, statuses), Downstream consumers, Scope and ownership | reworded. The family labels follow their sections: "DIV-III §1(a)–(b)" → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; "DIV-III §2(b)" → its Conventions and AbelianDualityAndLifting §1.1; "DIV-II §2(b)" → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 (b); "ADL §4" → AbelianDualityAndLifting §2.4; "Part I §§1(d), 2, 3, 4(c)" → NeronModelsAndHeights §§1.1 (d), 2.2, 2.3, 3.4 (c) |
| §1 (a) | §1.1 (a); Lean `IsFittedToCounts` | reworded |
| §1 (b) | §1.1 (b) | reworded |
| §1 (c) | §1.1 (c) | reworded; status (a hypothesis with a closed term) kept |
| §1 (d), its route and Check | §1.1 (d) and Checks | reworded; T1 given the theorem for `G` kept |
| §1 Needs, addition (1) | AbelianVarietiesOverFiniteFields §1.9 (applied in this branch) | moved (filed "addition to AVFF §1.2", placed at the end of Layer 1 under the next free id) |
| §1 Needs, addition (2) | SchemeAndStackFoundations §3.9 (applied) | moved (filed "addition to SSF §3.4"); the general EGA IV₄ form, with the filed case as its "in particular" |
| §1 Needs, addition (3) | NeronModelsAndSemistableAbelianVarieties §5.9 (applied); its "read with (1)" sentence is §2.7 (a) | moved |
| §1 Needs, clause (3b) | AbelianSchemesAndArithmeticModuli §A4.15 (applied) | moved |
| §1 Needs, clause (3c) | NeronModelsAndSemistableAbelianVarieties §5.8 (applied) | moved |
| §1 Needs, addition (4) | Conventions label *addition (4)*; route of §2.7 (b); contract of RelativeJacobiansAndIntegralCurveModels | cited: RelativeJacobiansAndIntegralCurveModels §4.1 (`N_k(k) → Φ_A(k)` onto for a henselian `R` with finite `k`, which covers the filed complete `R`) and NeronModelsAndSemistableAbelianVarieties §2.2 (kernel `N⁰_k`, `Φ_A(k)` the Galois-fixed components), as the repair of finding F01 of the second package review settled it; the count is stated in the route of §2.7 (b), and its "read with (1), (3)" sentence is §2.7 (b) |
| §1 Needs, addition (5) | HeightsRationalPointsAndObstructions §1.20 (applied) | moved (filed "new HRPO §1.11a", placed at the end of Layer 1); clauses (a)–(c), (e) and the first half of (d) same; the second half of (d) (kernels the torsion, positive determinant) cited: DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)–(d), as the earlier package repair settled it |
| §1 Source, Status | §1.1 locators and (c) | reworded |
| §2 (a), (b) | §2.2 (a), (b) | reworded; every field, every map of fields, every commutative group |
| §2 (c) | §2.2 (c) | reworded; T2 and "proved in the collection's Lean development" kept; not statable in Lean (module docstring) |
| §2 (d) | §2.2 (d) | reworded; T2, "given the class of the dual" kept |
| §2 (e) | §2.2 (e) | reworded; T2; step (e5) cites ReductiveGroupsPartII §RG2.3.7 (c) with NeronModelsAndSemistableAbelianVarieties §2.2 and NeronModelsAndHeights §2.2 (a) for "Lang's theorem, addition (4)" |
| §2 (f) | §2.2 (f) | reworded |
| §2 (g) | §2.2 (g), with its route through §2.1 | reworded; T1 and the closed term kept |
| §2 Comparison | §2.8 | moved; T1 given (d) kept |
| §2 The manuscript | §2.8, last paragraph | reworded |
| §2 Source, Status | §2.2 locators | reworded |
| §3 (a)–(d), Checks, comparison | §3.3; Lean `absDeg`, `IsHeight`, `IsHeightWitness`, `IsRegulator` | reworded; T1 |
| §4 (a) | §3.4 (a) | reworded; hypothesis status kept; §3.6 beside it |
| §4 (b) and its route (1)–(7) | §3.4 (b); Lean `mordellWeilPackage` (height, witness and regulator clauses; finite generation cited: HeightsRationalPointsAndObstructions §5.13b) | reworded; T2 for the library's route and "proved in the collection's Lean development" kept |
| §4 Check | §3.4 Checks | reworded |
| §5 | §3.5; Lean `properHeights` | reworded; T2 and the closed term kept |
| Not in this part | Scope and ownership, last paragraph | reworded |
| Why it matters (end goal) | Summary, first two sentences; first paragraph of the draft pull request body | reworded |

The port changed no filed statement. Its edits to the text are the citation forms of six needs lines, the
deletion of a Conventions paragraph on those forms, one comparison under `### From Tau Ceti` and one Check in
§3.6.

## Beyond the filed text

- As in the accepted package:
  - §§1.6, 2.1, 2.7 and 3.6;
  - the route through the tree for §3.4 (b);
  - the general form of addition (2);
  - the Lean acceptance test with its supporting definitions;
  - the Checks;
  - the Tau Ceti declarations on the route of §3.4 (b) and of HeightsRationalPointsAndObstructions §1.20.
- This port:
  - the Tau Ceti comparison `WeierstrassCurve.localPolynomial_eq_of_hasGoodReduction` /
    `_of_not_hasGoodReduction` under `### From Tau Ceti`;
  - the §3.6 Check with `S = Spec ℤ_p`.

## Doubts about the filed text

None new. Those the package reported stand:

- §1 (c) and §4 (a) say that no part of the family proves the two hypotheses. §1.6 and §3.6 derive them, and
  both stay hypotheses as filed.
- Plain slips corrected: "RPC §3" → DivisorClassesOnSurfacesOverFiniteFields §10.6. The manuscript's line
  numbers are replaced by printed numbers.
- The filed homes of the additions are carried as new sections at the ends of those layers, with the next free
  ids.

The proof files of OAI26lib named for routes were not opened in this port: the statuses stay as filed and as
the accepted review verified them against the class and closed-term files.


Pull request: #9835 (roadmap/neron-models-and-heights-part-ii at ec8eeec)
