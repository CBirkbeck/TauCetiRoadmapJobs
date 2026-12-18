# TARGET-ArithmeticGaussianGeometriesPartII: triage report

**Verdict:** `part-ii`. **Name:** ArithmeticGaussianGeometriesPartII (as filed). **Base:** ArithmeticGaussianGeometries.

The brief is `packages/ArithmeticGaussianGeometriesPartII/target.md`, and the manifest is `packages/ArithmeticGaussianGeometriesPartII/sources.toml` (one key, AAC26). No text was requested.

Run 1, 2026-12-18. Content main was at 4c7946ec6, and the open-pull-request index was dated 2026-12-18T02:06:32Z (376 pull requests).

## What I read

- **The filed target.** The full text of board issue #37072, read with `gh issue view`. The brief quotes it only in truncated form. It is byte-identical to the copy saved an hour earlier by the triage job of the base, TARGET-ArithmeticGaussianGeometries. It holds §§5–9, the "Not in this roadmap" paragraph, the known sources and the licence.
- **The base's triage brief.** `packages/ArithmeticGaussianGeometries/target.md`, read from its job's submitted output. It has verdict `design`, T1–T4 = the filed §§1–4, and generality decisions G1–G7. It lists §§5–9 as owned here, and it plans the join form of its extension lemma (its G4) because this target needs it.
- **Supplier READMEs at their pull-request heads,** through `roadmaps show`: CRL #6941, CRL2 #7002, LSRSP #7030, RMRF #7014, EPGM #7099, EPGM2 #7129 and ArithmeticTensorPricesPartII #6991. All are identical to the copies the base's triage read. I also read the accepted board design of RMRF2, and the submitted design README of GMFPP on its job's fork branch.
- **Numbering sources.**
  - The filed→design tables in the DESIGN reports of CRL and CRL2 and in the PKG report of EPGM2.
  - The filed LSRSP issue #36869 (§§5–10 with their parts), matched against the LSRSP README headings.
  - The GMFPP design's "Numbering used by the consumers" table.

  The translation table is in the brief. Each row was checked against a README heading at the head.
- **Every open target and design** listed in the brief: all 28 issue bodies, refetched with `gh issue view`.

## Consolidation (step 0)

I compared the target with every open target and design by object: base change of submodule systems, Gaussian geometries over fields, residue data, places, image defects and existence chains.

- **ArithmeticGaussianGeometries (#37071).** The base. Its brief and this target split the development at §4/§5 with no shared statement: base §§1–4 are imported here by number. It is not a merge, because the two were filed as consecutive parts with a clean boundary. Merging would recombine what the filer deliberately split, and both triages agree on the split.
- **ArakelovDegreesOnArithmeticGaussianGeometries (#37110).** Its "Owned elsewhere" names this roadmap's §7 (the conditions, ldef, gdef and their consequences). Its §1 adds join defects, restriction, the cocycle identity, coordinate invariance and the global forms. The cocycle identity (§1(b)) implies the subadditivity of filed §7(c). I record that as a boundary: this roadmap keeps the inequality its routes use. No shared statement, no merge.
- **FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry (#37662).**
  - It uses §5 (the matrices λ_b of (B4)), §6(a) with K = ℚ, K′ = L, §7(c), §7(e), §8 and §9(i).
  - Its §3 "restriction-of-scalars data" M_L has module W^(n_L), L-subspaces with distinguished underlying ℚ-subspaces, and rank_M/n_L. By the computation in the brief (G5), this is the explicit base change of M along L/ℚ, although #37662 says it is not.
  - It is a consumer, later in the family. Base change is assigned to this roadmap by CRL's Scope. So I record the boundary and leave the import to #37662's own triage. No merge: the restriction-of-scalars theorem of #37662 (its (a)–(d), on step generation, defects at primes and reductions over 𝓞_L) is not planned here.
- **The other consumers.** #37111, #37138, #37139, #37161, #37162, #37240 and #37663 cite §§5–9 as owned elsewhere and plan different objects: degree calculus, binary forms, prime-power filtration systems and multi-prime packages.
  - #37138's Frobenius pullbacks and Frobenius limits concern binary forms over perfect fields. They are not ranks of base-changed subspaces.
- **The planar-price strand.** GMFPP (design) and GMFPP2 (#37051) build a binary model. This target uses that only through GMFPP2 §22(c), as an input.
- **Unrelated.** The remaining targets (Artin, ZeroFree, EffectiveMordell, EffectiveRoth, PrimeVanishing, EffectiveAbc, RankDimension I/II, PolynomialsInWitt, EntireCurves) share no object.

## Ownership searches (step 1)

`roadmaps grep -i` over main and every open head, with these patterns:

- `base change of (a )?(finite-mass|submodule|measured) system`: one hit, CRL README line 1317 (Scope and ownership). It lists "base change of finite-mass systems along algebraic field extensions" among the items planned for later roadmaps, "ArithmeticGaussianGeometriesPartII for the third". This is an assignment, not a second owner.
- `arithmetic Gaussian geometr`: five hits, in CRL2, RMRF and LSRSP, all deferring to this family. LSRSP line 1260 leaves saturated realisations and arithmetic Gaussian geometries to later roadmaps.
- `residue (Gaussian )?geometr`: one hit, EPGM2 line 516, which says residue geometries are "in the consumers".
- `ArithmeticGaussianGeometries`: eight hits, all downstream-consumer or Scope lines (CRL 1313, EPGM 1240/1242, EPGM2 1181–1212). EPGM2 1181 plans this Part II's use of 3.1, 4.3, 7.2, 9.5, 10.3, 11.4, 11.5, 5.1, 5.2, 5.5 and 8.5.
- `rank[- ]preserving morphism`: 24 hits, all inside the family's suppliers, with CRL 12.1 as the owner.
- No match for these patterns:
  - `Frobenius rank invarian`;
  - `finite-mass system over (an? )?(algebraic closure|F̄|𝔽̄)`;
  - `extension of scalars.{0,60}(finite-mass|submodule system|rank function)`;
  - `reduced filtration`;
  - `Sylvester rank function.{0,80}(base change|extension)`.
- `transport lemma` and `λ_b\(t\)|matrix of multiplication by`: 320 and 193 hits, all in unrelated roadmaps (planar topology, Gorenstein algebra, field-theory roadmaps), none on submodule systems or Gaussian geometries.

**The pinned libraries.** `/usr/bin/grep` for `SubmoduleSystem|GaussianGeometr|IsClosedSystem|RankLattice` over the pinned Tau Ceti and Mathlib finds nothing. The Mathlib carriers the brief names were checked at the pin:

- `Algebra.leftMulMatrix` (LinearAlgebra/Matrix/ToLin.lean:1033);
- `FiniteField.frobeniusAlgEquivOfAlgebraic` (FieldTheory/Finite/Basic.lean:363, with `coe_frobeniusAlgEquivOfAlgebraic` the P-th power at :366);
- `IntermediateField.finiteDimensional_adjoin` (FieldTheory/IntermediateField/Adjoin/Basic.lean:621);
- `IntermediateField.equivMap` (FieldTheory/IntermediateField/Basic.lean:809);
- `Module.Basis` and `Module.Basis.map` (LinearAlgebra/Basis/Defs.lean:88, :167);
- `IsAlgClosure` (FieldTheory/IsAlgClosed/Basic.lean:279);
- `padicValInt` (NumberTheory/Padics/PadicVal/Basic.lean:88).

The name ArithmeticGaussianGeometriesPartII is used by no roadmap on main, no open pull request and no other board package: `roadmaps list`, `ls content/TauCetiRoadmap` and the board package index all came back empty. `roadmaps overlaps` replies that no such roadmap exists, as expected.

## Why `part-ii`

The base and this target are one development filed in two parts. The base ends with the prime defect bound and the local data of a power-invariant model at each prime. This target begins by base-changing the residue systems that those local data produce, and then packages everything into the definition of an arithmetic Gaussian geometry. It goes in the base's direction, imports its T1–T4 by number, and starts where the base stops. The base is a triaged target, not yet designed. The precedent is GaussianModelsFromPlanarPricesPartII, triaged `part-ii` on a base that was also only a board design.

## Generality decisions (step 3), with the evidence

The source files are cited as `AAC26 (file) line N` of the worker's extractions at 91ea0fd.

- **G1. Transport over commutative rings.** The source's transport data and theorem are stated for `[Field K] [Field K']` (AAC26 (CardIdentity2.lean) line 44; the structure at lines 46–55, the Gaussian geometry at line 59). The route never divides, and EPGM2 5.1 already defines Gaussian geometries over a commutative ring. #37662 needs K′ = L.
- **G2. Base change of a Gaussian geometry.** The source has it as a separate private lemma: a Gaussian geometry over K, a base change B and a compatible action give transport data, with `pair` from B preserving meets and rank and `power` from the congruence lemma (AAC26 (AppEqRel.lean) line 35; also AAC26 (PrimesEqRed.lean) lines 39–50).
- **G3. Residue data relative to (M, F, ·; T, r).**
  - The source's residue-data structure is parametrised by a Gaussian geometry over ℚ, a closed system T, a saturated realisation b, and an arbitrary field K. Its five laws are those of (A16)–(A21), with the defect bound read through b (AAC26 (NumberFieldFinrankCondition.lean) lines 20–31).
  - Extension along any algebraic extension is the source's `appEqRel`, under `[Algebra.IsAlgebraic K K']` (AAC26 (AppEqRel.lean) lines 33, 48).
  - The F_P construction uses local data. Its inner lemmas are stated for a general saturated realisation b with the reduction r: pair from exactness at line 46, power through the local-rank formula at line 54 (AAC26 (IntCastSurjectiveAct.lean) lines 26–60).
  - The F̄_P step is AAC26 (SurjectiveEqCone.lean) lines 21–24.

  The hypotheses (H1)–(H4) are what the filed route uses.
- **G4. Galois invariance.**
  - The source proves it only for Frobenius and base changes from F_P to its algebraic closure (AAC26 (AppRange.lean) lines 19–21), and defines Frobenius rank invariance at AAC26 (Pair.lean) lines 56–59.
  - The filed route conjugates λ_b by a change-of-basis matrix.
  - The brief's route applies (B4) to the image field σ(E) with basis σ∘b. Multiplication by σ(c) in σ∘b has the matrix of multiplication by c in b, since σ fixes K. So λ_(σ∘b)(σ(t)) = λ_b(t) exactly, for every K-automorphism σ.
  - (B4) is stated in the source for every intermediate field with any finite basis (AAC26 (BaseChange.lean) lines 27–31), so σ(E) qualifies.
- **G5. Explicit finite base change, and uniqueness.**
  - The source's construction describes K′-subspaces over finite intermediate fields with a basis (AAC26 (Length.lean) lines 29–31). It shows that the size is independent of the description by passing to the compositum F₀ ⊔ F (lines 44–61), and then completes (AAC26 (BaseChange.lean) lines 34–57).
  - For K′ = E finite, the described subspaces are the λ_b(c)-stable distinguished X ⊆ W^(ι×n). The brief checks closure, completeness, (B4) by block conjugation, and (B5) with equality through the matrix of the b_m.
  - Uniqueness is (d) with ψ = id. The source's (d) is at AAC26 (BaseChange.lean) lines 97–125.
- **G6. Existence from every stage.** The source's chain is binary → mixed seed → represented → power-invariant → arithmetic Gaussian geometry (AAC26 (ExistsArithmeticGeometryWithFrobeniusAndStepJoins.lean) lines 17–23). EPGM2 4.3, 9.5 and 11.4 state the first three links as separate theorems. The unconditional T8(b) uses GMFPP2 T22(c), which the filed Needs already list.
- **G7. The rank identity and the pairing bound at one prime.** The filed routes of §7(e), (f) use, at the prime P, only (A3)–(A11), (A5) and (A16)–(A21).

The definition of an arithmetic Gaussian geometry was checked condition by condition against AAC26 (ArithmeticGaussianGeometry.lean) lines 30–67: prod, dense, place, B = univ, scalar condition, realisation, agreement, purity and local rank, ⊕, preimages, lax images, local action, equivariance, prime defect bound, residue geometry, reductions, ranks, steps, action, ⊕, and images with the defect bound. The definition of base change was checked against AAC26 (BaseChange.lean) lines 20–33, and (B1)–(B5) match.

Both defects are kept in [0, ∞], as filed; the source has their real parts too (AAC26 (ArithmeticGaussianGeometry.lean) lines 71–73). Filed §7(b) is the source's one-line corollary of the fixed-filtration theorem (line 86), which supports citing EPGM2 5.5 rather than restating it.

## Consumers (step 5)

Read from the 28 refetched issue bodies, with a script that extracts the section after each occurrence of the bare name. Earlier hits inside the longer name ArakelovDegreesOnArithmeticGaussianGeometriesPartII were removed.

| Consumer | Sections cited |
| --- | --- |
| #37110 | §7, §7(c), §8(b), (A14) |
| #37111 | §7, §7(a)–(d) |
| #37138, #37139 | §7, §7(c), §7(d) |
| #37161, #37162 | §7: (A2), (A15), reduced filtrations |
| #37240 | §§6–8, §8(a), §8(b) |
| #37662 | §5 (B4), §6(a), §7, §7(c), §7(e), §8, §9, §9(i) |
| #37663 | §9(ii), named in a route only |

All cite filed numbers, so the brief asks the design for a filed→design table.

## Suppliers and the dependency graph

I ran the worker's `depgraph.supplier_edges` on the seven READMEs read at their heads (the six suppliers CRL, CRL2, LSRSP, EPGM, EPGM2 and ArithmeticTensorPricesPartII, plus RMRF) and on the board design READMEs of RMRF2 and GMFPP, with ArithmeticGaussianGeometries and its Part II as known names. No edge points to either. CRL README line 1317 and EPGM2 lines 1181–1212 name this roadmap, but not in supplier statements. So no false cycle is expected when the design cites its suppliers.

## Sources

AAC26 is the single key, the same key as the base and LSRSP, EPGM2 and RMRF2. The repository head is still 91ea0fd (committed 2026-12-16). All 26 files named by the filed target were fetched through the sources service into scratch manifests, with the author-page class and the URL naming Sutherland. Their extractions run from 16 to 315 lines, and a search for `sorry` and `axiom` finds neither in any of them. The package manifest records one entry, with a folder-level locator (under 1000 characters) and BaseChange.lean as the fetched file. No identifier of the development is used as a mathematical name, and no passage is quoted.

## Checks before submission

The worker's own submission checks were run with its Python, and each returned an empty list:

- `lanes.target.triage_problems` on target.md;
- `board.file_problems` on the three deliverables, with them as the allowed set;
- `gates.manifest_text_problems` on sources.toml.

## Suspicious text

None. No issue, README or fetched file contained an instruction addressed to the worker.
