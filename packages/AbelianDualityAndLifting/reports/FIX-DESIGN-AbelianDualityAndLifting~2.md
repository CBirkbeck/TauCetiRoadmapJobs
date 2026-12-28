# FIX-DESIGN-AbelianDualityAndLifting~2

Repair of the design of `AbelianDualityAndLifting` after the review `REV-DESIGN-AbelianDualityAndLifting`
(three findings, F01–F03; no small corrections or format notes). Files changed:
`packages/AbelianDualityAndLifting/design/README.md` and `packages/AbelianDualityAndLifting/design/plan.json`;
`sources.toml` is unchanged (no new source).

## F01 (P2) — applied

Old → new: plan target `1.1`, test `zeroGroup`, "G = S: every pairing 0; (S, S, 0) is a dual pair" → "G = S:
Tan(S, s) = 0; every biadditive pairing of S with H is 0 (P(0, y) = 0); an arbitrary pairing need not be
(G = H = S = P^1_k: O(1) is a pairing of degree 1); (S, S, 0) is a dual pair".

Evidence. A pairing of `S` with `H` is any class of `Pic(S ×_S H) = Pic H`. For `S = G = H = ℙ¹_k`,
`P = O(1)` is a pairing with `deg P = 1`, while the zero class has degree `0`. If `P` is biadditive,
`P = P(0, 0)` (the only section of `S` over `S` is `0`, and `P` is its value at the two projections), and
`P(0 + 0, 0) = P(0, 0) + P(0, 0)` gives `P = 2P`, so `P = 0`. The README Check of §1.1 already says exactly
this (biadditive pairings vanish; a pairing need not); only the plan carried the false wording. Pattern: the
plan's `emptyBase` test ("S empty: every pairing is 0") is true, `Pic` of the empty scheme being `0`; the
Checks "A = D = S" of §§3.6 and 3.7 concern biadditive classes and are true. The filed §1 Check carries the
same false clause; it is recorded below as corrected, not restored.

## F02 (P2) — applied

Old → new: §2.3 "Prove the following fourteen statements" → seven clauses cited ((flat), (killed),
(quasi-inverse), (positive degree), (rank), (residue degree), (degree of a composite)), (étale
multiplication) the planned Addition 6, six proved; §2.4: (split), (multiplication) cited, fourteen proved;
§1.1 (a2) cited; ownership sentence limited to the new clauses; plan statements and prerequisites follow.

Evidence, at the pins and on content main `9e6858716`:

- (flat) is Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety.flat_of_surjective`
  (TauCeti/AlgebraicGeometry/AbelianVariety/FaithfullyFlat.lean, line 59: any field `K`, any surjective
  homomorphism of abelian varieties), and AbelianSchemesAndArithmeticModuli §A3.1 surjectiveHom_flat.
- (killed): over a field a finite group is finite locally free of constant rank `N ≥ 1` (one point; zero
  section), and `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`
  (GroupScheme/KilledByRank.lean, line 118) kills it by `N`; ModularCurves §0.2 states the same.
- (quasi-inverse): `TauCeti.GroupScheme.factorisationDual` with `comp_factorisationDual` and
  `factorisationDual_comp` (GroupScheme/Isogeny/FactorisationDual.lean, lines 85, 91, 109) for a locally finitely
  presented isogeny of commutative group schemes of constant degree `n`; `IsogenyOfDegree` asks the degree at
  each point of the base (GroupScheme/Degree.lean, line 225), one point over `Spec k`.
- (multiplication) is AbelianSchemesAndArithmeticModuli §A3.2 (1) (`[n]` finite locally free of rank
  `|n|^{2g}` for `n ≠ 0`, relative dimension `g`; its Suggested.lean `AbelianScheme.mulBy_isAbelianIsogeny` takes
  `SmoothOfRelativeDimension g`); the README now splits `S` into the open and closed loci of constant
  relative dimension (§A1.1).

The repair keeps every clause label and statement, adds to each cited clause the declaration or section that
states it, and replaces its proof route by how the citation covers it.

Pattern (the same duplication elsewhere in the roadmap, found by searching the pinned library by object):

- §2.3 (positive degree), (rank), (degree of a composite): Tau Ceti `TauCeti.GroupScheme.degree_pos`,
  `TauCeti.GroupScheme.finrank_hom_hom_left`, `TauCeti.GroupScheme.degree_comp` (GroupScheme/Degree.lean,
  lines 114, 142, 150), stated for finite flat (surjective) homomorphisms of group schemes over any base; over
  `Spec k` the degree there is the rank at the origin (`TauCeti.GroupScheme.degree_eq_finrank`, line 104).
  They are more general than the filed clauses: (rank) holds for every target, not only abelian varieties.
- §2.3 (residue degree): AbelianSchemesAndArithmeticModuli §A6.1 states that the degree of an isogeny is the
  degree `[K(A) : K(B)]` of the function-field extension, inseparable degree included.
- §2.4 (split): DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b) (at its head `b7db0ce`) states it for
  every finite homomorphism of proper geometrically connected commutative group schemes over `k`; a closed
  immersion is finite.
- §1.1 (a2): Tau Ceti's carrier is a proper geometrically integral group object
  (`TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`, AbelianVariety/Basic.lean, line 226, with
  `toOver = X` by `rfl`), commutative and smooth by the instances `isCommMonObj` and `smooth` (lines 131, 110);
  projectivity is JacobianChallenge §E.2.
- (étale multiplication) of §2.3 is the planned Addition 6 itself; the section now says so rather than listing
  it among the statements it proves.

Kept as this roadmap's own, after the same search: (image) with a target that is any separated finite-type
commutative group (Tau Ceti's `AbelianVariety.image` needs an abelian-variety target), (finite), the two
criteria (Tau Ceti has only the equal-dimension surjectivity criterion), (dim) (no pinned declaration), the
fibrewise criterion over a general base, and in §2.4 every clause comparing the formal library's duality by a
class with the dual abelian variety; (cube) is a consequence of the cube of AbelianSchemesAndArithmeticModuli
§A1.5 for the triple `(x, y, −y)`, not a statement of it, and stays. Changed with it: the layer guide of the
Summary, Scope and ownership (the owned list and two deferral paragraphs), the supplier contracts (Mathlib:
`Scheme.Hom.isLocallyConstant_finrank` dropped, no longer used; Tau Ceti: the new names; AbelianSchemesAndArithmeticModuli
§§A3.2, A6.1; DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6), the Needs lines of §§1.1, 2.3 and 2.4
and the Dependencies of Layer 2 (AbelianSchemesAndArithmeticModuli §A1.1 added to §2.4). The Checks of §§2.3
and 2.4 were recomputed against the citations (adversarial table below): all hold.

## F03 (P2) — applied

Old → new: §1.1 Status "(a2) and (c)–(g) are proved in the collection's Lean development" → the same
"except the last clause of (e), the identification with the dual homomorphism, T1 by the route written there
and not in the formal library"; (e) itself and plan `1.1e` mark that clause "argued here".

Evidence. The OAI26lib file AbelianVarieties/PairAdj.lean (OAI26lib, that file's extraction, lines 32–78) has
`iff_pull`, `comp`, `killed`, `adj_n`, `base`, `Bi.Faithful.hom_ext`, `PairAdj.unique` (inputs: a faithful
pairing and two adjoint pairs) and `Cart.Comm.natural_multiple`, and imports only `Slice` and `Kernel`: no
Poincaré bundle, no dual abelian scheme, no dual homomorphism. The filed §1(e) says "Argued here, not in the
Lean" of this clause. The mathematics and route are unchanged. Pattern: the other "argued here" statements
(§1.1 (a3), §2.4 (comparison), §3.5 (b′), (c′), (d), §3.7 (b)) already carry that status.

## Checks

Dependency check (`gate --candidate … --only AbelianDualityAndLifting`):

```text
candidate: AbelianDualityAndLifting is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1027 edges, 0 problem(s)
```

Section check (`gate --sections …`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 9e685871692e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. `roadmaps resolve` on the edited README
lists the same six leads as before (SchemeAndStackFoundations §3.15, AbelianSchemesAndArithmeticModuli
§§A1.10, A2.11, A2.12, A3.14, A7.10), all planned additions; no Lean name is found nowhere, and every new Tau
Ceti name was opened at the pin (files and lines above). The README scans report nothing but the
`scan_no_imports` hit at line 1, a Lean-file scan that does not apply to a README. The fix lane's report
checks (`parse_findings`, `coverage_problems`, `citation_table_problems`), `board.file_problems` on the four
files and `depgraph.sign_problems` on the README return no problem.

Elaboration: this is a design; there is no `Suggested.lean`, so no `#check @` signature run applies, and none
was made.

Plan: `lanes.design.validate_plan` on the edited plan returns no problem; `design_summary` reads "3 layers,
7 targets, 40 tests, 8 gaps (8 for suppliers)", as before.
Target-level prerequisites of `1.1`, `2.3` and `2.4` were edited with their statements: three Tau Ceti names
added to `1.1`, seven to `2.3` (`mathlib:AlgebraicGeometry.Scheme.Hom.isLocallyConstant_finrank` removed),
`roadmap:AbelianSchemesAndArithmeticModuli §A1.1` added to `2.4`. The `gaps` entries are unchanged.

Ownership against open pull requests: checked through the tools for the clauses touched (DivisorClassesOnSurfacesOverFiniteFieldsPartII
§3.6 read at its head `b7db0ce`; AbelianSchemesAndArithmeticModuli read on main). No new owner of the clauses
kept as this roadmap's own was found.

## Citation table

Rows for the sections whose text changed and that cite another roadmap (§§1.1, 2.3, 2.4).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes: "Points, commutative group schemes, Lie algebras and line classes" (open head b7db0ce) | yes: points, Lie algebra, `h¹` convention, the formal library's objects | unchanged |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes: "Neutral and based families and the representing predicate" (open head b7db0ce) | yes: representing predicate, duality by `P`, consequences (c) (i)–(v) | unchanged |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.1 | yes: "Line packages and étale packages" (open head a9f7fc6) | yes: the definition of a projective morphism through `Proj ℤ[x_i]` | unchanged |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes: "The function-field notions of the statement file" (open head a9f7fc6) | yes: abelian varieties of the statement file | unchanged |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.1 | yes: "Abelian schemes" | yes: the carrier, points API, field equivalence | unchanged |
| 1.1 | AbelianSchemesAndArithmeticModuli §A0.3 | yes: "Picard inputs for abelian schemes" | yes: (1), `O_T → (π_T)_*O` an isomorphism for every `T` | unchanged |
| 1.1 | AbelianSchemesAndArithmeticModuli §A1.2 | yes: "Rigidity over arbitrary bases" | yes: (2) commutativity | unchanged |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.2 | yes: "The dual abelian scheme and the Poincaré bundle" | yes: Poincaré bundle, dual homomorphisms | unchanged; the clause of (e) using it is now marked argued here (F03) |
| 1.1 | AbelianSchemesAndArithmeticModuli §A2.10 | yes: "The Néron–Severi group" | yes: `Pic⁰` as the kernel of `L ↦ φ_L` | unchanged |
| 1.1 | JacobianChallenge §E.2 | yes: "Abelian varieties and projectivity" | yes: every Tau Ceti abelian variety is projective | now the citation carrying (a2) (F02) |
| 1.1 | FunctorOfPoints §4.4 | yes: "LRS-schemes and FOP schemes are equivalent" | yes: the functor of points of a scheme | unchanged |
| 1.1 | FunctorOfPoints §5.1 | yes: "Tangent spaces via dual numbers" | yes: `tangentSpace` and its module structure | unchanged |
| 1.1 | SchemeAndStackFoundations Layer 3 | yes: "Layer 3: curves, divisors and Picard objects"; its new section §3.15 is a planned addition | planned addition (gap `tangent-modules-group-scheme-over-base`) | unchanged |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.1 | yes: "Isogenies over a base" | yes: surjectiveHom_flat (faithful flatness of surjective homomorphisms over a field) | now with (flat) a citation (F02) |
| 2.3 | AbelianSchemesAndArithmeticModuli §A3.2 | yes: "Multiplication maps and prime-to-characteristic torsion density" | yes: (1), `[n]` étale where `n` is invertible, for the abelian case of (étale multiplication) | unchanged |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.1 | yes: "The degree of a homomorphism" | yes: degree of an isogeny `= [K(A) : K(B)]`, multiplicativity in equal dimensions | now the citation of (residue degree) and (degree of a composite) (F02) |
| 2.3 | AbelianSchemesAndArithmeticModuli §A6.3 | yes: "Images of homomorphisms over the original field" | yes: abelianImage, the image factorisation | unchanged |
| 2.3 | GroupSchemesOverABase §4.9 | yes: "Quasi-compact group schemes over a field" | yes: `exists_flat_closedImmersion_factorization` | unchanged |
| 2.3 | GroupSchemesOverABase Layer 5 | yes: "Layer 5: smooth group schemes over a base"; its new section §5.6 is a planned addition | planned addition (gap `multiplication-etale-over-base`) | (étale multiplication) now said to be this addition (F02) |
| 2.3 | ModularCurves §0.2 | yes: "Finite locally free group schemes and Cartier duality" | yes: a finite locally free commutative group scheme of rank `N` is killed by `N` | now with (killed) a citation (F02) |
| 2.3 | ModularCurves §0.10 | yes: "Quotients by finite locally free subgroups" | yes: fppf quotient, exact as fppf sheaves | unchanged; named as the route behind the cited factorisation dual |
| 2.3 | JacobianChallenge §E.7 | yes: "Multiplication and characteristic `p`" | yes: `[n]` étale iff `n ≠ 0` in `k`, positive dimension | unchanged |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes: "Neutral and based families and the representing predicate" (open head b7db0ce) | yes: (c) (ii), (iv), (v), (d) | unchanged |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.3 | yes: "Representability for smooth projective pointed varieties" (open head b7db0ce) | yes: `exists_represents` by `Pic⁰` | unchanged |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §2.4 | yes: "The tangent space of a representing group" (open head b7db0ce) | yes: `Lie(D) ≅ H¹(X, O_X)` | unchanged |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 | yes: "Abelian quotients and splitting of finite homomorphisms" (open head b7db0ce) | yes: (b) `exists_comp_eq_zpow_of_isFinite`, proper geometrically connected commutative groups, finite `f` | now the citation of (split) (F02) |
| 2.4 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes: "The function-field notions of the statement file" (open head a9f7fc6) | yes: the duality predicate of the statement file | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.1 | yes: "Products, base change and relative dimension" | yes: the relative dimension `g_A : S → ℕ` is locally constant | new: splits `S` for (multiplication) (F02) |
| 2.4 | AbelianSchemesAndArithmeticModuli §A1.5 | yes: "The theorem of the cube and multiplication pullbacks" | yes: relativeCube, `[2]^*L ≅ L³ ⊗ [−1]^*L` | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.1 | yes: "Raynaud's representability theorem" | yes: `Pic⁰_(A/S)` smooth proper of the relative dimension of `A` | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.2 | yes: "The dual abelian scheme and the Poincaré bundle" | yes: dual, Poincaré bundle, biduality, products, classifying maps | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.3 | yes: "The Mumford map and biextension identities" | yes: `(id × φ_L)^*P` the Mumford bundle | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.4 | yes: "Ample cohomology, Riemann–Roch and the degree of `φ_L`" | yes: `deg φ_L = χ(L)²` | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.5 | yes: "Polarizations" | yes: polarizations from ample bundles | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §A2.10 | yes: "The Néron–Severi group" | yes: `NS(A) = Pic(A)/Pic⁰(A)` | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes: "Multiplication maps and prime-to-characteristic torsion density" | yes: (1) for `n ≠ 0`, `[n]` finite locally free of rank `|n|^{2g}`, an isogeny | now the citation of (multiplication) (F02) |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.5 | yes: "Poincaré complete reducibility" | yes: complements of abelian subvarieties | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli §A6.16 | yes: "Finiteness of the Néron–Severi group" | yes: `NS(A)` torsion-free | unchanged |
| 2.4 | AbelianSchemesAndArithmeticModuli Layer A2 | yes: "Layer A2: Duality, polarizations and ample classes"; its new section §A2.11 is a planned addition | planned addition (gap `duality-locus-open-closed`) | unchanged |
| 2.4 | JacobianChallenge §E.1 | yes: "Cube and square" | yes: the cube over a field | unchanged |
| 2.4 | JacobianChallenge §E.2 | yes: "Abelian varieties and projectivity" | yes: ample bundles exist (projectivity) | unchanged |
| 2.4 | JacobianChallenge §E.3 | yes: "The higher-dimensional Picard functor and dual" | yes: the dual abelian variety | unchanged |
| 2.4 | JacobianChallenge §E.5 | yes: "Polarizations and theta" | yes: `φ_L`, polarizations from ample `L` | unchanged |

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| plan `zeroGroup` (F01) | `S = G = H = ℙ¹_k`, `P = O(1)`; same with `P` biadditive | `deg P = 1 ≠ 0 = deg 0`; biadditive: `P = P(0,0) = 2P(0,0)`, so `P = 0` | old test false, new test true | test restated |
| §1.1 (a2), cited | `Spec k`; elliptic `E`; constant `S₃` | `Spec k`: proper, geometrically integral, dimension 0; `E`: dimension 1; `S₃`: 6 geometric components, not geometrically integral, so excluded (and `(12)(23) ≠ (23)(12)`) | Tau Ceti carrier and JC §E.2 cover exactly these inputs | carried as citation |
| §2.3 (killed), cited | `μ_p` over `𝔽_p`; constant `ℤ/3`; `Spec k` | ranks `p`, `3`, `1`; `[p] = 0`, `[3] = 0`, `[1] = 0` on the zero group | rank `N ≥ 1` always (zero section) | carried as citation |
| §2.3 (quasi-inverse), cited | `F : E → E^(p)`; `[2]` on `E`; `id` of `Spec k` | degrees `p`, `4`, `1`; factorisation duals `V`, `[2]`, `id`; composites `[p]`, `[4]`, `[1]` | `n = deg f ≠ 0`; Check "`n = 1` is not always possible" still holds (`V∘F = [p]`) | carried as citation |
| §2.3 (positive degree), (rank), cited | `ℤ/4 → ℤ/2` constant over `k` (disconnected target); `F` on `E` | ranks `2,2` at both points; `p` at every point; degrees `2`, `p > 0` | the cited rank theorem holds for a disconnected target, wider than the filed clause | carried as citation |
| §2.3 (degree of a composite), cited | `[2]` then `[3]` on `E`; `id ∘ id` on `Spec k` | `deg[6] = 36 = 4·9`; `1 = 1·1` | Check "Degrees multiply" agrees | carried as citation |
| §2.3 (residue degree), cited | relative Frobenius of `E` | `[K(E) : K(E)^p k] = p = deg F`; generic point maps to generic point | Check "Inseparable degrees count" agrees with ASAM §A6.1 | carried as citation |
| §2.4 (split), cited | `E → E × E`, `x ↦ (x, 0)`; `A = B = Spec k`; projection `E × E → E` (not a closed immersion) | `r = pr₁`, `n = 1`; `n = 1`; DIV-II Check: no `r` with `r ∘ f = n·1` for the non-finite projection | closed immersion ⇒ finite, so the cited (b) applies | carried as citation |
| §2.4 (multiplication), cited | `S = Spec k ⊔ Spec k′`, `A = E ⊔ Spec k′`; `n = 0, 1, −1, 2` | ranks on the two loci for `n = 2`: `4` and `1`; `n = ±1`: `1`, `1`; `n = 0` on `E`: kernel of dimension 1, not finite (excluded) | constant-dimension splitting needed and sufficient | citation with the §A1.1 splitting |
| §1.1 (e) last clause, status (F03) | Poincaré class, `f = [2]` on `E` | both sides `2P`; unique adjoint `[2] = [2]^∨` | mathematics unchanged; provenance corrected | status restated |
| §2.3 (flat), cited | projection `E × E → E`; `[2]` on `E` | flat and surjective, kernel dimension `1`; flat, rank `4` | exact statement of `flat_of_surjective` | carried as citation |

## Maintainer notes

- No name another roadmap cites changed: every clause label of §§1.1, 2.3 and 2.4 stays, with its statement.
  The downstream consumers listed (all planned) cite clauses by these labels.
- The cited clauses now rest on Tau Ceti declarations at the pin and on AbelianSchemesAndArithmeticModuli
  §§A3.1, A3.2, A6.1 (main) and DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b) (open head
  `b7db0ce`), all of which the design already named as suppliers; no new supplier and no new gap.
- The F02 repair goes beyond the four clauses the review named, by the pattern rule: §1.1 (a2), §2.3
  (positive degree), (rank), (residue degree), (degree of a composite) and §2.4 (split) were each found
  stated already (evidence under F02).

## Beyond the filed text

The citations of the cited clauses name Tau Ceti `TauCeti.GroupScheme.degree`, `degree_eq_finrank`,
`degree_pos`, `finrank_hom_hom_left`, `degree_comp`, `comp_factorisationDual`, `factorisationDual_comp` and
`TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`, `isCommMonObj`, `smooth`, and
AbelianSchemesAndArithmeticModuli §A1.1 for the splitting by relative dimension; the plan's `zeroGroup` test
adds the `ℙ¹` instance. No new target, layer, supplier or source.

## Doubts about the filed text

None beyond the correction of F01, recorded below.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 Check ("G = S (the zero group): Tan = 0, every pairing 0, …") | §1.1 Checks; plan `1.1` test `zeroGroup` | corrected: F01 — filed "every pairing 0" → "every biadditive pairing of `S` with `H` is 0; a pairing need not be (`O(1)` on `ℙ¹_k`)" |
| §1(e), "Argued here, not in the Lean" clause | §1.1 (e) and Status; plan `1.1e` | same: the filed status distinction restored (F03) |
| §1(a), coverage | §1.1 (a2) | cited: Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety.ofGeometricallyIntegral`, `isCommMonObj`, `smooth`, and JacobianChallenge §E.2; the citation is for Tau Ceti's carrier, the filed statement for the library's abelian varieties, identified by §1.1 (a1) |
| §3 (flat) | §2.3 (flat) | cited: Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety.flat_of_surjective`; same statement |
| §3 (killed) | §2.3 (killed) | cited: Tau Ceti `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`, ModularCurves §0.2; stated for finite locally free groups of constant rank, which a finite group over a field is |
| §3 (quasi-inverse) | §2.3 (quasi-inverse) | cited: Tau Ceti `TauCeti.GroupScheme.factorisationDual` with both composites; stated over any base for constant degree, with `n` the degree |
| §3 (positive degree), (rank), (degree of a composite) | §2.3, same labels | cited: Tau Ceti `TauCeti.GroupScheme.degree_pos`, `finrank_hom_hom_left`, `degree_comp`; stated for group schemes over any base, so (rank) for every target, wider than the filed abelian-variety target |
| §3 (residue degree) | §2.3 (residue degree) | cited: AbelianSchemesAndArithmeticModuli §A6.1; same statement through `K(A) = κ(x)`, `K(B) = κ(f x)` |
| §4 (split) | §2.4 (split) | cited: DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.6 (b); stated for every finite homomorphism of proper geometrically connected commutative groups, wider |
| §4 (multiplication) | §2.4 (multiplication) | cited: AbelianSchemesAndArithmeticModuli §A3.2 (1); stated in constant relative dimension, applied on each open and closed locus of constant dimension (§A1.1) |
