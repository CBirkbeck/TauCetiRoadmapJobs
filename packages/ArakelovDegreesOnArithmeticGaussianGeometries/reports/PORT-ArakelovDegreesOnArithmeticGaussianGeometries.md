# PORT-ArakelovDegreesOnArithmeticGaussianGeometries

- Branch: `roadmap/arakelov-degrees-on-arithmetic-gaussian-geometries`, branched from `c73f8cf`.
- Head commit: `de0636e`, "ArakelovDegreesOnArithmeticGaussianGeometries: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/ArakelovDegreesOnArithmeticGaussianGeometries/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed.

## Checks

**Build.** I ran `lake build TauCetiRoadmap.ArakelovDegreesOnArithmeticGaussianGeometries.Suggested` on the committed file. The outcome line:

    Build completed successfully (6690 jobs).

There were 8 warnings, all `declaration uses sorry`, at lines 912, 1004, 1051, 1089, 1101, 1117, 1151 and 1194. Those are the eight theorems. There was no other warning and no error.

**Gate**, on the committed tree:

    gate ArakelovDegreesOnArithmeticGaussianGeometries: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

**Dependency direction** (`gate --depcheck … --movable`), after all edits:

    depcheck: 47 roadmaps, 160 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

**Signature pass.** I appended `#check @name` for all 73 declarations to a copy of `Suggested.lean`, built it once with the build command above, and then restored the file. A byte comparison confirmed the restore.

- All 73 elaborated. The file has no `variable` or `include` line, so no binder can be lost.
- I compared the 11 statements of this roadmap with their README statements:
  - `IsSaturatedRealisation.imageDefect_cocycle` takes `IsFiniteMassSystem`, `IsClosedSystem`, `IsSaturatedRealisation`, `[Fintype ι] [Fintype κ] [Finite μ]` and `S ∈ DM ι`, with no mass hypothesis. That is 1.1(b) at every mass.
  - `IsArakelovDegree` has the eight clauses (D1)–(D8) with the README's quantifiers.
  - `deg_columnImage_mem_Icc` uses `Finset.univ.gcd v`, the largest `natAbs`, the count of nonzero entries and `Fintype.card ι`, exactly as 2.3 states.
  - The other eight statements also agree with the README.
- Nothing changed in the Lean file, which is byte-identical to the package's.

**Restated supplier definitions.** I compared mechanically, declaration by declaration after normalising whitespace, the 62 supplier definitions the file restates. I compared them with the copies in ArithmeticGaussianGeometriesPartII's `Suggested.lean` at its open head, and with each original supplier's `Suggested.lean` at its open head:

- ContinuousRankLatticesAndFiltrations, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, EntropyProfilesAndGaussianModelsPartII, RealisationOfMatrixRankFunctionals and GaussianModelsFromPlanarPricesPartII.
- All are identical. The single exception is a renamed bound variable (`𝔏` against `L`) in `constFiltration` of LatticeSystemsWithRealScalingAndPlaces.
- `IsSaturatedRealisation` and `IsClosedSystemHom`/`IsClosedSystemIso` are written from the statements of ArithmeticGaussianGeometries §2.1 and RealisationOfMatrixRankFunctionalsPartII §3.1. Neither has a companion file yet. I checked `IsSaturatedRealisation` against (R1)–(R4) of ArithmeticGaussianGeometries §2.1, clause by clause.

**Library names added in the port.** I checked `TauCeti.height2`, `TauCeti.arakelovMulHeight`, `TauCeti.arakelovLogHeight`, `TauCeti.gcd_mul_height2_intCast` and `TauCeti.arakelovMulHeight_of_ne_zero` with `#check` the same way. I temporarily imported `TauCeti.NumberTheory.Height.Arakelov.Basic`, built, and restored the file. All five elaborated at the pin, in `TauCeti/NumberTheory/Height/Arakelov/Basic.lean`.

- `gcd_mul_height2_intCast : ↑(Finset.univ.gcd x) * height2 (Int.cast ∘ x) = √(∑ i, ↑(x i) ^ 2)`.
- `arakelovMulHeight_of_ne_zero : y ≠ 0 → arakelovMulHeight y = height2 y ^ finrank ℚ K`.

## Draft pull request body

This roadmap defines Arakelov degrees on arithmetic Gaussian geometries and proves that every such geometry carries one. An arithmetic Gaussian geometry is a Gaussian geometry over ℚ with, at every prime ℓ, a closed system over ℤ satisfying the scalar condition at ℓ and a saturated realisation in it. The image defects of integer matrices are bounded summed over all primes. An Arakelov degree is a real function on the step-generated subspaces of every power W^ι with these properties:

- it is nonpositive, additive on direct sums, and invariant under permutations of coordinates and under the renaming group;
- it is at least −h(rank U) on step subspaces, where h is the binary entropy;
- it satisfies two inequalities, in terms of the global image defect, for injective integer images and for cuts into a projection and a slice.

The roadmap proves:

- **Cocycle identity.** For every saturated realisation r of a finite-mass system, of any mass, over a commutative ring, ldef_r(st, S) + ldef_r(t, S ∩ ker(st)) = ldef_r(s, tS) + ldef_r(t, S) in [0, ∞]. It also proves the calculus of join defects and elimination maps.
- **Lines.** For a nonzero integer vector v with gcd d, largest entry m in absolute value and z nonzero entries, the degree of the line v·W lies in [−log(m/d) − z·log 2, −log(m/d) + n·log 2].
- **Finiteness.** The global image defect of every integer matrix on every step-generated subspace is finite. The proof goes through elimination chains, an entropy estimate for row allocations and the domination of step-generated subspaces by products of step subspaces.
- **Separation over ℤ.** Two separation theorems are proved, both by a maximal-submonoid argument rather than Hahn–Banach:
  - an additive function above a submonoid of V × ℝ, for every abelian group V;
  - an invariant version for groups whose finitely generated subgroups are finite.
- **Existence.** Every arithmetic Gaussian geometry, on every coordinate alphabet, has an Arakelov degree. The degrees form a convex set closed under pointwise limits, and through the chain from a binary model an arithmetic Gaussian geometry with an Arakelov degree exists unconditionally. The route is an amplification lemma over direct-sum powers and a cancellation in the Grothendieck group, which together show that the degree inequalities are consistent.

Three blocks are stated here in sections of their own, because their natural owners are not yet on main:

- the defect calculus for every saturated realisation (1.1–1.3), which belongs with ArithmeticGaussianGeometriesPartII Layer 3;
- the entropy estimate for row allocations (3.3), which belongs with EntropyProfilesAndGaussianModels Layer 8;
- the induction principle for generated families over ℚ (4.1), which belongs with ContinuousRankLatticesAndFiltrations Layer 9.

## Roadmaps this one depends on that are still pull requests

Open roadmap pull requests, all earlier in the merge order:

- ArithmeticGaussianGeometriesPartII (Conventions, §§1.1, 3.1, 3.2, 5.1, 5.3, 6.2)
- ContinuousRankLatticesAndFiltrations (§§3.2, 9.1–9.4, 10.1, 10.2, 12.1, 13.3)
- LatticeSystemsWithRealScalingAndPlaces (§§3.1, 3.3, 4.1, 4.2, 7.2)
- EntropyProfilesAndGaussianModels (§§1.1, 2.2, 4.4, 8.2, 8.5, 10.3)
- EntropyProfilesAndGaussianModelsPartII (§§3.1, 5.1–5.3)
- GaussianModelsFromPlanarPricesPartII (§§3.2, 5.2, 11.2, 11.3)

One supplier is not yet a pull request:

- ArithmeticGaussianGeometries, cited for §§1.2 and 2.1. It is earlier in the merge order, and its package is under review on the board. Its pull request has to exist and merge before this one.
- The board-packages index of this job lists no head, so I read §§1.2(c) and 2.1(a), (d), (e) in its design README on the board. They state what is used: the truncation identity, the kernel law, r(W^ι) = o^ι and r(t⁻¹B) = o^ι ∩ t⁻¹r(B) at mass 1, and mass ≤ 1.
- The citation resolver reports "ArithmeticGaussianGeometries §2.1: no roadmap … on main or in an open pull request". That is the reason, not a missing section.

The only roadmap on main that is cited is ArakelovGeometryAndAbelianHeights §1.3, in the Conventions and the scope.

Two more suppliers are named only in `Suggested.lean` docstrings, as the provenance of restated definitions: RealisationOfMatrixRankFunctionals 1.3 for `colSpan`, and RealisationOfMatrixRankFunctionalsPartII 3.1 for `IsClosedSystemHom`/`IsClosedSystemIso`. They enter only through ArithmeticGaussianGeometriesPartII §5.1, and the README does not cite them. RealisationOfMatrixRankFunctionalsPartII is not yet a pull request either.

No citation depends on a revision's numbering. The overlap report lists no dropped id and no id that only an open revision defines.

## What moved from the Lean file to the README

Nothing moved. The package's `Suggested.lean` already has the required form:

- It states every headline theorem of the Summary with `sorry`: 1.1(b), 2.3, 4.3, 5.1, 5.2, 7.1, 7.2 and 7.3. The module docstring rightly names none as not statable.
- Its three definitions of this roadmap's own have real bodies: `imageDefect`, `totalImageDefect` and the structure `IsArakelovDegree`.
- It has no sorry'd data, no padding (no API lemma, boundary case, mirrored Check or value-computing example), no `set_option` and no `lemma`.

Its other 62 definitions restate supplier definitions the statements use. The suppliers cannot be imported because they are still pull requests, and the bodies are identical to the suppliers' companion files (above). They are kept, in this roadmap's namespace, so no declaration has the fully qualified name of a declaration in a readable roadmap. The file is unchanged, imports included, and the gate reports `imports=0`.

## Supplier replacements and duplication removals

None was needed. I swept by object over main, the open roadmap pull requests at their heads (`roadmaps grep` over 411 heads) and the 49 checkouts the brief lists. The objects were:

- image defects and their cocycle identity, join defects, elimination maps;
- Arakelov degrees in this sense;
- maximal-submonoid separation and locally finite groups;
- elimination chains and row allocations;
- induction over generated families.

Results:

- "image defect" occurs only in ArithmeticGaussianGeometriesPartII. Its scope keeps subadditivity (§3.2(b)) and says that this roadmap states the cocycle identity. No statement is shared.
- "join defect" and "maximal submonoid" occur nowhere else, and neither does "finitely generated subgroups are finite".
- "locally finite group" occurs only in EtaleHomotopyTypes, about stalks of étale sheaves, an unrelated use.
- "Arakelov degree" elsewhere is the degree of a hermitian bundle: ArakelovGeometryAndAbelianHeights §1.3, and Tau Ceti `TauCeti/Examples/NumberTheory/NumberField/HermitianBundle/Degree/`. The README's Conventions and scope already separate the two.
- "row allocation" occurs in EntropyProfilesAndGaussianModels §8.2, whose definition is cited and not restated, and in its consumers. No roadmap states the bound of 3.3.
- "cocycle identity" hits elsewhere are group-cohomology cocycles.

At the pins:

- Mathlib has no predicate for locally finite groups and no separation theorem over abelian groups. `riesz_extension` and `exists_extension_of_le_sublinear` are real-vector-space statements, already recorded as a boundary of 5.1.
- Tau Ceti has no submodule systems, saturated realisations, image defects or Arakelov degrees in this sense.
- Tau Ceti does have Euclidean heights of tuples (`TauCeti.arakelovMulHeight`, `TauCeti.arakelovLogHeight`). These are a different object, not a target here. The port now names them as a boundary and uses them in one Check (below).

## Supplier additions

The three planned supplier statements are sections of this roadmap, as `additions.json` records:

- `defect-calculus-of-saturated-realisations`: 1.1–1.3;
- `entropy-estimate-for-row-allocations`: 3.3;
- `induction-principle-for-generated-families`: 4.1.

Their natural suppliers are ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModels and ContinuousRankLatticesAndFiltrations. All three are open pull requests and not on main, so the statements are stated here, each with its sentence "belongs with … Layer k". No unit was written for another folder, and there is no gap wording anywhere (`gaps=0`).

## README changes made in the port (upstream-reviewer read)

The package README already had the target order: Summary, How to read the build, Conventions, Layers 1–7, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No reordering was needed. The review's one format note (N01, the Check "A step subspace" of 4.2) is already in the text: "with μ empty the only chain of (U, (0)) is (X, y) = (0, 0)…".

Changes:

1. **2.3, new Check "The height of the line"** (agreement with a library notion). For nonzero v ∈ ℤ^ι, the logarithmic Euclidean height H(v) of Tau Ceti satisfies log(m/d) ≤ H(v) ≤ log(m/d) + (1/2)·log z. This uses `TauCeti.gcd_mul_height2_intCast` and m² ≤ Σ v_i² ≤ z·m². So 2.3 gives −H(v) − z·log 2 ≤ deg(v·W) ≤ −H(v) + n·log 2 + (1/2)·log z: up to an error bounded in terms of n, the degree of a line is minus its height. The worked value: v = (3, 4) has H = log 5 ∈ [log 4, log 4 + (1/2)·log 2], and deg(v·W) ∈ [−4·log 2, 0]. The *Needs:* line of 2.3 gains "and in a Check Tau Ceti `TauCeti.arakelovLogHeight`, `TauCeti.height2`, `TauCeti.gcd_mul_height2_intCast`".
2. **Scope and ownership, *Nearby names*.** A new sentence says that Tau Ceti's `TauCeti.arakelovMulHeight` and `TauCeti.arakelovLogHeight` are Euclidean heights of tuples, not functions on subspaces of a system, and enter only in that Check. The duplication sweep found these by name, so an implementer could otherwise confuse them with this roadmap's degrees.
3. **Exact supplier contracts, From Tau Ceti.** A new entry lists `TauCeti/NumberTheory/Height/Arakelov/Basic.lean` with the four declarations and what is used from them.
4. **Summary, invariant separation.** The sum condition now says "with n_p ∈ ℕ and only finitely many n_p nonzero". Before, it left the finiteness of the families n implicit, while 5.2 and the Lean hypothesis `hK : ∀ n : 𝒞 →₀ ℕ, …` require it.
5. **`metadata.toml`.** I added `core = true`, so the file reads `topic = "math.NT"` and `core = true`. The roadmap builds algebra and number theory: lattice systems over ℤ with primes, image defects, separation over abelian groups, and degrees on arithmetic geometries. CLAUDE.md asks for the key on a core roadmap. The sibling open pull requests of this family omit it, and the worker may want to keep the family consistent.

Nothing a mathematician would flag as wrong, vacuous or unsourced remained after the computations below.

## Supplier citations checked

Every section cited on a *Needs:* line, in a Dependencies paragraph or in the supplier contracts exists at the cited roadmap's current head. ArithmeticGaussianGeometries is the exception: there I used its board design README. Each states what is used:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | LatticeSystemsWithRealScalingAndPlaces §3.3 | yes (open head) | yes | (a): rel(Y, D) = rel(pY, pD) + rel(Y ∩ ker p, D ∩ ker p) for distinguished D ⊆ Y in a lattice system |
| 1.1 | ContinuousRankLatticesAndFiltrations §10.1 | yes | yes | axioms (i)–(iv); (iii) along C ⊆ B ⊆ A |
| 1.1, 1.3 | ArithmeticGaussianGeometries §2.1 | design README on the board | yes | (a) kernel law and r(0) = 0; (d) r(W^ι) = o^ι, r(t⁻¹B) = o^ι ∩ t⁻¹r(B) at mass 1; (e) mass ≤ 1 |
| 1.2 | ArithmeticGaussianGeometriesPartII §§3.1, 3.2 | yes | yes, at mass 1 | 3.1(b): r(tS) = t·r(S) if st = 1 over A; 3.2(a), (e) |
| Layer 1 Checks | LatticeSystemsWithRealScalingAndPlaces §7.2 | yes | yes | rel(o^ι, p·o^ι) = v(det p) for det p ≠ 0 |
| 1.4, 2.3, 6.2 | ArithmeticGaussianGeometriesPartII §5.3 | yes | yes | (a): gdef(q·t, S) = gdef(t, S) + rank(tS)·log abs(q) for q ≠ 0 |
| 2.1, 3.4 | ArithmeticGaussianGeometriesPartII §5.1 | yes | yes | (A5), (A13), (A14) with ρ, n, U_j, v, S_i as used; ldef_ℓ and gdef |
| 3.1 Check | ArithmeticGaussianGeometries §1.2 | design README | yes | (c): rel(S′, trunc_φ S) = φ·(lr S′ − lr S) for pure S ⊆ S′ |
| 3.3, 3.4 | EntropyProfilesAndGaussianModels §8.2 | yes | yes | row allocation: w ≥ 0, zero where v is, row sums 1, column sums sh; E(v, w) |
| 4.1 | ContinuousRankLatticesAndFiltrations §9.4 | yes | yes | the least family containing 𝒰 and 0, closed under ∩, +, images, preimages |
| Conventions, 2.2, 4.2 | EntropyProfilesAndGaussianModels §§8.5, 10.3 | yes | yes | finitely supported filtrations satisfy the closure conditions; F(zero) = const_0 under the chain law |
| Conventions | EntropyProfilesAndGaussianModels §4.4; ContinuousRankLatticesAndFiltrations §§9.3, 12.1 | yes | yes | 𝒢 preserves finite support; rank-preserving morphisms commute with the operations |
| 7.1 | EntropyProfilesAndGaussianModels §2.2 | yes | yes | (c): 𝒢 is locally finite |
| 7.2 | GaussianModelsFromPlanarPricesPartII §§5.2, 11.2, 11.3 | yes | yes | model clauses, binary model (M, Θ, Δ), existence |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | yes | yes | "a binary model is a seed model on the binary alphabet"; same clauses, including (prime defect) |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | yes | yes | (c): a binary seed model gives an arithmetic Gaussian geometry on the mixed alphabet |
| 2.1, 6.1 | EntropyProfilesAndGaussianModelsPartII §§5.1–5.3 | yes | yes | clauses (equivariance), (chain); the step family is mapped onto itself; F(zero) = const_0 |
| Conventions | ArakelovGeometryAndAbelianHeights §1.3 (main) | yes | yes | the Arakelov degree of a hermitian bundle, named as a different object |

## Adversarial mathematics pass (recomputed in the port)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) route | X = t·r(S), Y = r(tS) | X ∩ ker s = t·(r(S) ∩ ker(st)) = t·r(S ∩ ker(st)); Y ∩ ker s = r(tS ∩ ker s) = r(t(S ∩ ker(st))); sum of (iii) and §3.3(a) gives the identity with nothing subtracted | holds at every mass | none |
| 1.1 Check "correction term" | mass 1, ℓ, t = diag(1, ℓ), s = (1 0), S = W² | st = (1 0): rel(o, o) = 0; ldef(s, W²) = 0; ldef(t, W²) = rel(o², o ⊕ ℓo) = 1; S ∩ ker(st) = 0 ⊕ W, ldef = rel(o, ℓo) = 1; 0 + 1 = 0 + 1 | holds | none |
| 1.2(a) | factor F: 1.1(b) with s = F; factor E′: s := t, t := E′, S := ES | ker(Ft) = ker t, ldef(t, S ∩ ker t) = rel(r(0), ·) = 0, ldef(F, tS) = 0; ES ∩ ker(tE′) = E(S ∩ ker t), ldef(E′, ES″) = rel(r(S″), E′E·r(S″)) = 0 | holds | none |
| 1.2 Check "join defect" | S = W ⊕ 0, S′ = (1, ℓ)·W | r(S) + r(S′) = {(a + w, ℓw)} = o ⊕ ℓo; rel(o², o ⊕ ℓo) = v(ℓ) = 1; S ∩ S′ = 0 | holds | none |
| 1.3 identities | Z ⊆ o^ι; Z ⊆ o^κ | x ∈ o^ι, M_u x = M_u z ⇒ x − z = e(u)·(x − z)_k ∈ e(u)·o; x with M_u x = z + u′w ⇒ x − Ru′w ∈ o^ι ∩ M_u⁻¹Z | both identities hold, no closedness needed | none |
| 1.3 transport of rel | P ∩ Q ⊆ P | P ∩ ker M_u = P ∩ Q ∩ ker M_u = o^ι ∩ ker M_u, so the kernel term is rel(X, X) = 0; M_u P = Y₁ via R | holds | none |
| 1.3 Check "one elimination" | u = (q), q ≠ 0; q = 0 control | left rel(o², o ⊕ qo) = v(q), right rel(o, qo) = v(q); q = 0 gives S + e(u)·W = W ⊕ 0 ≠ W², so q ≠ 0 is needed (stated) | holds | none |
| 1.4 Check "projection of a line" | v = (q, 1)ᵀ, pr = (1 0) | log abs(q) + gdef(v, 0) = gdef(pr, vW) + 0, so gdef(pr, vW) = log abs(q) | holds | none |
| 2.1, zero family | (D8) at (5, 1)·W; (D7) at (1, q)·W with g = [[q, −1], [0, q]], q = 7 | 0 ≥ log 5 − 2·log 2 = log(5/4) false; g·(1, q)ᵀ = (0, q²)ᵀ, gdef(g, S) = 2·log q, max = 7, cost = log 3 + log 2; 0 ≥ log(7/6) false | zero family excluded twice | none |
| 2.1, c·rank | W | (D2): c ≤ 0; (D6): c ≥ −h(1) = 0 | only c = 0 | none |
| 2.2(a) | ι empty; U = W, U = 0 | 2·deg S = deg S ⇒ 0; 0 = −h(1) ≤ deg W ≤ 0; 0 = −h(0) ≤ deg 0 ≤ 0 | holds | none |
| 2.3 lower bound | (D7), g = v, S = W | cost(v) = z·log 2 (one entry per row); gdef(v, W) = gdef(v′, W) + log d = log d; deg ≥ 0 + log d − log m − z·log 2 | holds | none |
| 2.3 upper bound | (D8) at u·W, u = P_e v with abs(v_(i₀)) = m | flat = 0, pr = W; gdef(pr, uW) = log m − log d from the cocycle; 0 ≥ deg + log(m/d) − n·log 2 | holds | none |
| 2.3 Checks | v = (q, 1); v = (0, 1); v = e₁; v = (1, q) in (D7) with q ≥ 7 | [−log abs(q) − 2·log 2, −log abs(q) + 2·log 2]; [−log 2, 2·log 2] ∋ 0; [−log 2, n·log 2] ∋ 0; right side of (D7) ≤ −log q + 2·log 2 + 2·log q − log q − log 6 = log(2/3) < 0 | holds | none |
| 2.3 new Check (height) | v = (3, 4); general v | d = 1, m = 4, ‖v‖₂ = 5: log 4 ≤ log 5 ≤ log 4 + (1/2)·log 2 (1.386 ≤ 1.609 ≤ 1.733); deg ∈ [−4·log 2, 0] from 2.3; m² ≤ Σ v_i² ≤ z·m² | holds | Check added |
| 3.1 Checks | ι = {k}; W ⊕ U with v = (q) | X = 0, y = a_k·rank U − log(1 + c_k); X = Σ_ℓ log ℓ·v_ℓ(q)·(1 − u) = (1 − u)·log abs(q), y = a₁u + a₂ − log 2 | holds | none |
| 3.2 y formula, induction | (E1) step | rank T₁ − rank T₀ = rank M_v S + 1 − rank S; n_k = 1; c_j + n_j(v) = c′_j + n_j(v′); new y = y′ + a_k·(rank S − rank M_v S) − log(1 + c_k) | holds | none |
| 3.2 Check, two coordinates | v = [[1, 0], [q, 1]] | X = Σ log ℓ·rel(o², o ⊕ (r(U) + qo)) = (1 − u)·log abs(q); y = a₁ + a₂ − a₁(1 − u) − log 1 − log 2 | agrees with 3.1 | none |
| 3.3 | ρ = κ = 1, v = (q); v = (1 1), u = 0; row with n_j = 0 | both sides h(u) + (1 − u)·log abs(q); E = log 2 = h(0) + log 2; u_j = 1 contributes h(1) = 0 and log c_j ≥ 0 by c_j + n_j ≥ 1 | holds, sharp | none |
| 3.4 Check | chain on W ⊕ U | X + y ≤ E ⟺ (1 − u)(log abs(q) − a₁ + a₂) ≤ log 2 + h(u); left ≤ 0 under the (E1) bound | holds | none |
| 3.5(b) Check | g = (q), S = W, b = 0, a = log abs(q) | direct chain on W ⊕ 0: X = rel-sum of (o, qo) = log abs(q), y = 0 − log 2 | equality with the claimed bounds | none |
| 4.1 | preimage formula; diagonal control | flat(G(S ⊕ S′)) with G(x, z) = (tx − z, x) is {x ∈ S : tx ∈ S′}; G injective on integers; a product containing all (w, w) is W² ≠ diagonal when W ≠ 0 | holds; (iv) needed | none |
| 4.2 Check "A scalar" | W, g = (q), r = log abs(q) | 0 + log abs(q)·1 + cost((q)) = log abs(q) + log 2 | holds | none |
| 5.1 route | x, −x ∉ N | k′(s + kx) + k(s′ − k′x) = (0, k′ε + kε′) ∈ N, positive: contradiction; f(−v) = −f(v) from (−v, −t) ∈ N for t > f(v) and f(v) + f(−v) ≤ f(0) = 0 | holds | none |
| 5.1 Checks | ℤ with ℕ(1, 0) + ℕ(−1, −1); ℤ/2; ℕ(0, 1) on 0; (H2) control | c ∈ [0, 1] from b = 0 and a = 0, and c(a − b) + b = ca + (1 − c)b ≥ 0; t ≤ 0 from (0, 2t); 1 ≤ f(0) = 0 fails; no f(1) bounds every real t | holds; both hypotheses needed | none |
| 5.2 trace | (0, t) ∈ M₀, H = ⟨s⟩ | Σ_h (e_(hgb) − e_(hb)) = 0 since h ↦ hg permutes H; Σ_p n′_p γ(p) = card(H)·t ≤ 0 | holds | none |
| 5.2 Checks | one basis element; ℤ/2 swapping b₁, b₂ | (K) ⟺ x + y ≤ 0, f(b) ∈ [x, −y]; solutions [0, 1]², invariant (1/2, 1/2) | holds | none |
| 6.1(b) dictionary | each kind of pair | (neg) ⟺ deg ≤ 0; (add) + (sub) ⟺ (D3); (step), (image), (cut) ⟺ (D6), (D7), (D8) | holds | none |
| 6.2 | g = (q, 1)ᵀ on W; (S, 2g, 2R) | 0 + 0 − log abs(q) − 2·log 2; gdef(2g, S) = gdef + rank S·log 2 cancels log(2R) − log R | holds | none |
| 6.3 Step B | the arithmetic of the induction | Σ_(k+1) = L^(k+1) + (L − 1)·Σ_k; Step A's value equals α·L^(k+1)·rank S + val·Σ_(k+1) + L^k·H | exceeds the claim by L^k·H ≥ 0, as stated | none |
| 6.3 Step C | L = 2k, j < k | (1 − 1/L)^j ≥ 1 − j/L ≥ 1 − (k − 1)/(2k) > 1/2, so the sum is ≥ k·L^k/2 | holds | none |
| 6.4 Checks | cut of W ⊕ W plus add; line image + cut + neg | c = 0, γ = −2·log 2; c = 0, γ = (−log abs(q) − 2·log 2) + (log abs(q) − 2·log 2) = −4·log 2 | holds | none |
| 7.1 (Sp) at a line, three controls | rank-sum and N(S) = Σ_i rank(π_i S) − rank S | without (neg) all c have Σ c·rank ≥ 0 against −1; without (step) ≤ 0 against +1; without (image) Σ c·N ≤ 0 (N additive, 0 on Sub(1), N(flat) + N(pr) − N(S) = Σ_κ (rank π_k flat S − rank π_k S) ≤ 0) against N(L_q) = 1 | holds | none |
| 7.3 | data where (D1) fails; scaling | empty set is convex and closed; t·deg(L_5) → 0 > log(4/5) as t → 0 | holds | none |
| Conventions witnesses | transposition on W ⊕ 0; g = [[2, 0], [1, −3]]; E((W), (a)) | e·(W ⊕ 0) = 0 ⊕ W under y ↦ y ∘ e; n = (1, 2), cost = log 6, max = 3; E = a·1 + h(1) = a | holds; README and Lean agree | none |

## Unresolved, and notes for the maintainer

- **ArithmeticGaussianGeometries** is not yet a pull request. Its §§1.2 and 2.1 may move before it reaches main, and the citations of this roadmap would have to follow. Of the board's copies I read only the design README.
- **Downstream consumers.** Four of the roadmaps the README names under Downstream consumers exist nowhere yet: not on main, not in the merge order, not on the board. They are RankDimensionComparisonAndPrimeVanishingPartIII, PrimePowerFiltrationSystemsPartII, FrobeniusPrimeSumBoundsFromArithmeticGaussianGeometry and HeightsOfFilteredBinaryFormsPartII. HeightsOfFilteredBinaryForms and ArakelovDegreesOnArithmeticGaussianGeometriesPartII are on the board. The section says they are "planned roadmaps of this family", and ArithmeticGaussianGeometriesPartII names the same set, so I kept it. The depcheck reads no edge from it.
- **Length of the Summary.** It is about 535 words, slightly over the guide's "about 500". I did not trim it: every sentence states a hypothesis or a headline.
- **`core = true`** is set here, while the six sibling open pull requests of this family leave it out. See README change 5.
- **Ownership against open work** was checked against main, every open roadmap head through `roadmaps grep`, the 49 listed checkouts and the board's packages.
- **Suspicious text.** None found in the package, the reviews or the roadmaps read.


Pull request: #7270 (roadmap/arakelov-degrees-on-arithmetic-gaussian-geometries at de0636e)
