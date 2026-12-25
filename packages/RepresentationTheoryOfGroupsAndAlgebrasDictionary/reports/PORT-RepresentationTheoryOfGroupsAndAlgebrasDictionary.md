# PORT-RepresentationTheoryOfGroupsAndAlgebrasDictionary

- Branch: `roadmap/representation-theory-of-groups-and-algebras-dictionary`
- Head commit: `0202fd55a37b517648c654b79fbb3da972536c09`, "RepresentationTheoryOfGroupsAndAlgebrasDictionary:
  roadmap (README, Suggested.lean, metadata)", on top of the worker's supplier-addition commit `83920a4`
  (RepresentationTheory/QuiverRepresentations §0.2), itself on `174e751`.
- Files: `TauCetiRoadmap/RepresentationTheoryOfGroupsAndAlgebrasDictionary/README.md` (2434 lines),
  `Suggested.lean` (241 lines), `metadata.toml` (`topic = "math.RT"`, `core = true`: algebra,
  as the folders of DeligneLusztigTheory and ModularCharactersAndBlocksPartII on main).

## Build

`lake build TauCetiRoadmap.RepresentationTheoryOfGroupsAndAlgebrasDictionary.Suggested`, after the last edit:

```
Build completed successfully (5386 jobs).
```

Warnings: 4, each `declaration uses 'sorry'` (lines 81, 184, 203, 226: the four theorems); no other
warning.

## Gate

```
gate RepresentationTheoryOfGroupsAndAlgebrasDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
```

Dependency check (`gate --depcheck … --movable`):

```
depcheck: 125 roadmaps, 579 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections … --base origin/main`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
sections: 0 finding(s) against 174e751e4418 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Fingerprint check (`check_fingerprint_changes.py --base origin/main`): `0 sections of 0 roadmaps
change fingerprint against origin/main … 0 problems with the record files.`

## Draft pull request body

This adds RepresentationTheoryOfGroupsAndAlgebrasDictionary, a dictionary of the definitions in which
recent work on five subjects states its main theorems: Lusztig's organisation of the characters of
finite reductive groups (Schur elements and generic degrees of Hecke algebras, `a`-invariants,
families and their duals, rational Lusztig series, Jordan decompositions, generalized Gelfand–Graev
characters), Späth's inductive McKay and Alperin–McKay conditions with the orders on character
triples behind them, rational Cherednik algebras of finite linear groups, quivers with potential
(cyclic derivatives, Jacobian algebras, right-equivalence, trivial and reduced parts, mutation,
nondegeneracy, rigidity and corank), and the categories of the global geometric Langlands
correspondence (sheaf theories on stacks and prestacks, singular support, parabolic induction,
convolution, the spherical Hecke category, cuspidality, sheaves with nilpotent singular support,
restricted and de Rham local systems, spectral actions, Whittaker coefficients and tempered parts).
Ten research papers of 2020–2026 need these definitions to state their theorems, and no roadmap
states them; each is given at the generality the papers use, with the existence theorems it rests on
cited and with Checks that separate it from its plausible wrong variants. Its headline theorems are
the canonical trace `τ(T_x T_y) = δ_{xy,1}` of the Iwahori–Hecke algebra of every Coxeter system
over every commutative ring and parameter, which makes generic degrees and `a`-invariants defined;
the splitting theorem for quivers with potential (without loops over any field, with loops in
characteristic other than 2), with both summands unique up to right-equivalence, which makes the
reduced part and mutation well defined; and the corank of a potential as the number of loops of
every reduced summand. It adds the completed path algebra to RepresentationTheory/QuiverRepresentations
as §0.2, where Layer 5 takes it from.

The filed text names no end goal (its "Why it matters" is a census count), so the Summary names
none and the paragraph above opens with what the roadmap builds.

## Roadmaps this one depends on that are still pull requests

- DonaldsonThomasTheoryDictionary (§4.2, the uncompleted Jacobi algebra, for the comparison in §5.3);
  earlier in the merge order.
- QuasicoherentSheavesOnPrestacks (§§2.1, 2.2, 7.4 and Layer 7: prestacks, quasi-coherent sheaves,
  quotients and classifying stacks, for Layers 6 and 7); earlier in the merge order.

Both cited sections were read at those heads (DonaldsonThomasTheoryDictionary §4.2, "Stacks of
representations and of filtered representations", names the Jacobi algebra `kQ/(∂_a W)`;
QuasicoherentSheavesOnPrestacks §§2.1, 2.2, 7.4 and Layer 7 exist with the subjects cited). Neither
is dropped by an open pull request (overlaps: none).

## What the port changed

The package README was already in the order the brief asks for (overview, How to read the build,
Conventions, Layers 1–7, Downstream consumers, Scope and ownership, Exact supplier contracts,
References). Changes:

1. **Opening overview.** At 650 words it exceeded the guideline. The per-layer paragraph was moved
   whole into `## How to read the build` (which follows the overview directly), and the overview now
   ends with a one-sentence guide to the seven layers that points there; two sentences were
   shortened. No claim was added; the three headline theorems, the standing objects and the
   nearest neighbours are unchanged. Overview length now 561 words.
2. **Review remarks of the accepted review (REV-PKG~4), all non-blocking, applied:**
   - C01: §2.4 now defines `𝔤(λ, ≥ i) = ⊕_{j ≥ i} 𝔤(λ, j)`, which §2.5's Kawanaka conditions use
     (the projection `π` of §2.5 was already defined in the package).
   - C02: §3.7's bullet "a strong iAM-bijection is an iAM-bijection" now cites Ruh25, Remark 9.2,
     only for the relation `≥_b`, and derives the condition on central characters from `≥_c` (the
     scalars of `P` and `P′` at `zZ ∈ C_{H/Z⋊Γ_χ}(H/Z)`, `z ∈ Z(H)`, agree and are the central
     characters of `χ` and `Ψ(χ)` at `z`).
   - N01: §5.12 now cites "BW25, Remark 4.4, which derives this formula from BW25, Definition 4.3,
     where the corank is `dim J/J²` for the Jacobson radical `J` of `Jac(f)`"; the Lean docstring of
     `natCard_arrows_reduced_eq_corank` likewise.
   - N02: the docstring of `natCard_arrows_reduced_eq_corank` says that `h₀`, `h₁` also follow from
     `e` on a one-vertex quiver and are stated to match README §5.12.
   - N03: the six citations "RepresentationTheory/QuiverRepresentations Layer 0 (its section on the
     completed path algebra …)" (*Needs:* of §§5.1, 5.3, 5.4, 5.6, 5.7 and the Layer 5
     Dependencies) now read `RepresentationTheory/QuiverRepresentations §0.2`, the unit the worker
     applied in `83920a4`.
3. No other edit. The upstream reviewer's read of the whole README (the adversarial table below)
   found nothing further to fix.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the acceptance-test form: four headline theorems
(`heckeCanonicalTrace_Tw_mul_Tw`, `exists_isRightEquivalent_directSumPotential`,
`isRightEquivalent_of_directSumPotential`, `natCard_arrows_reduced_eq_corank`) and the eight
definitions and instances they need, all with real bodies, a module docstring naming what is not
statable (generic degrees and families: no split semisimplicity of the generic Hecke algebra over
`ℂ(v)`, no Tits deformation, no induction of Hecke modules; the `𝔪/𝔪²` clause of the corank theorem:
no continuous cyclic derivative or topology on `TauCeti.gradedCompletion`), no `set_option`, no
sorry'd data. Only the one docstring changed (N01, N02).

Imports: the six `TauCeti.*` modules of the package, all present at the Tau Ceti pin `f98bd9c`.
`#min_imports` (appended temporarily, then removed) reported "Imports are minimal, but can be
normalized": `TauCeti.Algebra.Algebra.CyclicQuotient` and
`TauCeti.RepresentationTheory.Quiver.PathAlgebra.Grading` are reached through the others. They are
kept, as the file uses `TauCeti.commutatorSubmodule` and `TauCeti.PathAlgebra.grade` directly. No
Mathlib module needs a line of its own: every Mathlib declaration used comes through these imports,
and `#min_imports` proposed none.

**Signatures.** `#check @name` for all 12 declarations, elaborated once in the build: each
elaborated type was compared with its README statement. Every binder the statements need is in the
signature (`[CommRing R]`, `[DecidableEq W]` for the `if`; `[Finite V]`, `[∀ i j, Finite (A i j)]`,
`(2 : k) ≠ 0 ∨ ∀ i, IsEmpty (A i i)`, `coeff 0 W = 0`, `coeff 1 W ∈ commutatorSubmodule` for the
splitting theorem; `coeff 0 f = coeff 1 f = 0` and finite arrow types for the corank theorem). No
section `variable` is used, so nothing can drop out. Nothing changed.

## Supplier replacements and duplication removals

- At the port: none needed. Every backticked library name of the README was checked at the pins
  (49 names: the Tau Ceti Hecke, Coxeter, path-algebra, cyclic-quotient, graded-completion,
  character-table, Clifford-theory and cluster declarations, and the Mathlib names); all exist, for
  instance `CoxeterMatrix.HeckeAlgebra.lift` and `.basisTw` in
  `TauCeti/GroupTheory/Coxeter/Hecke/Basic.lean` and `Basis.lean`, `TauCeti.IceQuiver.mutation` in
  `TauCeti/Algebra/Cluster/IceQuiver/Mutation.lean`, `TauCeti.IsProjectiveInertiaExtension.tensorRep`
  in `TauCeti/RepresentationTheory/Induction/Clifford/TensorFactorization.lean`,
  `Representation.finrank_dvd_card` in `TauCeti/RepresentationTheory/CharacterTable/Degree/Basic.lean`,
  `LinearMap.BilinForm.exists_orthogonal_basis` in `Mathlib/LinearAlgebra/QuadraticForm/Basic.lean`.
  No canonical trace of `CoxeterMatrix.HeckeAlgebra` exists at the pin (the Hecke files are `Basic`,
  `Basis`, `Matrix`, `Operator`, `Reverse`; only the type-`A` `TauCeti.TypeAHeckeAlgebra.canonicalTrace`
  exists), so `heckeCanonicalTrace_Tw_mul_Tw` restates nothing.
- Carried from the package (already recorded in Scope and ownership): Deligne–Lusztig induction and
  geometric Lusztig series (DeligneLusztigTheory §§1.2, 1.7, 1.8), Gelfand–Graev representations
  (ReductiveGroups Layer 7i; RiemannHypothesisForDirichletLFunctions/FiniteReductiveGroups §2.1;
  `TauCeti.gelfandGraev`), the rank-one Cherednik algebra (McKaySkewGroup §§5.1, 5.3), the type-`A`
  canonical trace (TypeAHeckeAlgebras §1.4), the uncompleted Jacobi algebra
  (DonaldsonThomasTheoryDictionary §4.2), Ginzburg algebras (ZigzagPreprojective §6.1), quiver
  mutation (ClusterAlgebras §1.1, `TauCeti.IceQuiver.mutation`), Betti constructible complexes
  (MixedHodgeModulesAndIrregularHodgeTheory §1.2), D-modules on smooth varieties
  (SpringerResolutionAndCharacteristicCycles Layers 8–9).
- **Duplication sweep** after the edits, by object, over main and the heads of the open roadmap pull
  requests (`roadmaps grep -i --readme-only`, 32 patterns): Schur element, generic degree,
  `a`-invariant, Lusztig families, truncated induction, Jordan decomposition, rational Lusztig series,
  Gelfand–Graev, Kawanaka, Springer isomorphism, associated cocharacter, character triple, inductive
  McKay, inductive Alperin–McKay, Cherednik, quivers with potential, Jacobian algebra,
  right-equivalence, cyclic derivative, spherical Hecke, constant term, cuspidal, restricted local
  systems, nilpotent singular support, spectral action, Whittaker coefficient, tempered, IndCoh,
  parabolic induction, strong action, de Rham local system, Hessian. No second owner: PSHAlgebras'
  "abstract Schur element" is another object; DeligneLusztigTheory §1.11 has Gelfand–Graev
  characters and geometric series, cited, and no rational series, Jordan decomposition of
  characters or generalized Gelfand–Graev characters; DAHAQuantumInvariants and
  MacdonaldParkingFunctions treat double affine Hecke algebras, not rational Cherednik algebras;
  the "Jacobian algebra" of AlgebraicTopologyPartII is the commutative Milnor algebra; the
  "spherical Hecke" hits (GlobalShtukasAndFunctionFieldLanglands at its open revision, the automorphic
  roadmaps) are spherical Hecke algebras of functions; the "spectral action" hits
  (AutomorphicGaloisRepresentationsPartII AG2.6, ExcursionOperatorsAndSpectralActionPartII,
  ModularityAndLanglandsExtensions, HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration)
  are the Fargues–Scholze action over the Fargues–Fontaine curve, which §7.6 compares with and cites;
  LanglandsParameterStacks §§1.16–1.17 (nilpotent singular support on classical parameter stacks) is
  cited in §7.8; FormalConnectionsOpers §3.4's `Loc_G(D×)` is the local stack on the punctured disc,
  not `LS_H(X)`; RightEquivalenceOfFormalPowerSeries (open, not in the merge order) defines the
  commutative Hessian corank, which §5.11 states and says belongs there. Nothing removed.
- Ownership against open pull requests: checked through that sweep of their heads (the 127 sibling
  checkouts and the tool's 496 heads).

## Adversarial mathematics pass

Recomputed on the port's text, every row with its values.

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| §1.1 Schur elements, group algebra | `S₃`, `τ(g) = δ_{g,1}` | dual basis `(g⁻¹)`; `Σ_g χ(g)g⁻¹` acts by `|G|/dim E`: `6, 6, 3` | holds | none |
| §1.1 Schur elements, matrix algebra | `M_n(K)`, `τ = trace`, `n⁻¹·trace`, `n·trace` | `Σ_{ij} tr(E_{ij}) E_{ji} = 1` gives `1`; `n`; `1/n`; regular character over `dim A` is `trace/n` for every `τ`, so `n` twice | holds; wrong model excluded | none |
| §1.2 canonical trace (headline) | `A₁`; coordinate on `T_s` in `A₂` | `τ(T_s²) = τ(cT_s + 1) = 1`; `T_t·T_{ts} = cT_{ts} + T_s` (coordinate 1) vs `T_{ts}·T_t = T_{tst}` (0) | holds; wrong model not a trace | none |
| §1.2 Schur elements `A₁` | `1_v`, `sgn_v` | `1 + v·T_s ↦ 1 + v²`; `1 + (−v⁻¹)T_s ↦ 1 + v⁻²` | holds | none |
| §1.3 generic degree | sign; `A₁`; `S₃`; `B₂` | `Σ_w v^{−2ℓ(w)} = t^{−N}P_W`, `D = t^N`; `(1+t)/(1+t⁻¹) = t`; `(1+t)(1+t+t²)/(t⁻¹+1+t) = t + t²`, `1 + 2(t+t²) + t³ = P_W`; `1 + t(t+1)² + t(t²+1) + t⁴ = 1+2t+2t²+2t³+t⁴ = (1+t)(1+t+t²+t³)` | holds | none |
| §1.4 `a(E) = 0` only for `1` | trace of `T_s` with multiplicities `m₊, m₋` | `m₊v − m₋v⁻¹ ∈ ℂ[v]` forces `m₋ = 0` | holds | none |
| §1.5 truncated induction | `B₂`, `Ind_{⟨s⟩}(sgn)` | constituents `sgn, ε, ρ` (dims 1+1+2 = 4), `a = 4, 1, 1` against `a(sgn_{⟨s⟩}) = 1`; `j = ρ + ε` | holds | none |
| §1.6 families | `S₃` with and without the `⊗ sgn` clause | `j(1_{⟨s⟩}) = 1`, `j(sgn_{⟨s⟩}) = ρ`; classes `{1}, {ρ}, {sgn}` both ways | holds; the filed Check 3 tests little, as the README says | none |
| §1.7 dual families | `B₂` | `ρ ⊗ sgn ≅ ρ` with `a = 1`, `N − a = 3 ≠ 1` | holds | none |
| §2.1 duality | `SL₂`, `PGL₂` | both orders `q(q² − 1)`; character lattice `ℤ²/ℤ(1,1)` = cocharacter lattice of `PGL₂` torus | holds | none |
| §2.2 unipotent characters, disconnected | `N_{PGL₂}(T)`, `T` split | `H^F/T^F ≅ (H/T)^F = ℤ/2`: two characters over `1_{T^F}` | holds | none |
| §2.3 Jordan decomposition | `SL₂(q)`, `s` = image of `diag(1, −1)` | `|SL₂(q)|_{p′} = q² − 1`, `|N(T*)^F| = 2(q − 1)`, degree `(q + 1)/2`, two characters | holds | none |
| §2.4 associated cocharacters | `GL₂`, `e = E₁₂` | `diag(t, t⁻¹)` and `diag(t², 1)` both give weight `2`; only the first lies in `SL₂` | holds | C01 notation added |
| §2.6 GGGC degrees | `e = 0`, `e` regular in `GL₂(q)`; `ζ(1)` | `q(q−1)²(q+1)`; `(q−1)²(q+1)`; `q^d = q^{d/2}ζ(1)` gives `ζ(1) = q^{d/2}` | holds | none |
| §3.2 `≥` vs `≥_c` | `(C₂, C₂, 1)`, `(C₂, C₂, sgn)` | `C_A(X) = C₂ ≤ H`, factor sets trivial, `P(c) = 1 ≠ −1 = P′(c)` | `≥` strictly weaker | none |
| §3.3 `≥_b` | `(S₃, S₃, 1)`, `(S₃, S₃, sgn)`, `ℓ = 5` | `Z(S₃) = 1` gives `≥_c`; blocks of defect zero are singletons, so `bl(sgn) ≠ bl(1)` | `≥_b` strictly finer | none |
| §3.4–3.5 McKay counts | `A₅`, `ℓ = 2, 5` | `1, 3, 3, 5` vs `A₄`: `1, 1, 1, 3`; `1, 3, 3, 4` vs `D₁₀`: `1, 1, 2, 2`; degree-4 character has defect zero (`4 = |A₅|₂`) | holds | none |
| §3.7 strong iAM ⇒ iAM (C02) | `z ∈ Z(H)` | `P(zZ) = ω_χ(z)`, `P′(zZ) = ω_{Ψ(χ)}(z)`, equal under `≥_c` | holds; citation narrowed | C02 applied |
| Layer 3 Examples | `SL₂(5)`, `ℓ = 5` | `N(S)` of order 20 = `C₅ ⋊ C₄` (kernel `±1`): degrees `1,1,1,1,2,2,2,2`; `SL₂(5)` `5′`-degrees `1,2,2,3,3,4,4,6`; faithful: `2,2,4,6` (squares 60) and two linear plus two of degree 2 (squares 10) | holds | none |
| §4.1 roots and coroots | `ℤ/2`; `ℤ/3` | `s(y) = y − ½·2·1·2y = −y`; `λ_s = ζ⁻¹` and `ζ`; `s(α^∨) = λ_s⁻¹α^∨` | holds | none |
| §4.2 relation | `S₂` on `ℂ²`; rank one; `y ↦ λy` | `[y₁,x₁] = t − c s`, `[y₁,x₂] = c s`; `⟨y,α⟩⟨α^∨,x⟩ = 2`, `z = −t + 2Σc(s)s`, trivial `2c − t`, sign `−2c − t`; `[λy, x] = λt − Σλc(…)s` | holds | none |
| §5.2 cyclic derivative | `x²y`; `xy − yx`; `abc`; head and tail of `∂_a f` | `xy + yx`, `x²`; `y − y = 0`; `bc, ca, ab`; first factor's head `t(a) = i`, last factor's tail `h(a) = j`: paths from `j` to `i` | holds | none |
| §5.3 Jacobian algebra | `x^{n+1}`; `xyz − xzy`; `x² − x³` | `(n+1)xⁿ`; commutators `yz − zy, zx − xz, xy − yx`; `x(2 − 3x)`, `k × k` uncompleted vs `k` | holds | none |
| §5.4 right-equivalence | `x²`, `x² + x³` in char 0 and 2 | `x²(1 + x)`; char 2: `∂ = 0` vs `x²`, `k[[x]]` vs `k[[x]]/(x²)` | holds | none |
| §5.7 splitting (headline) | `W = x² + xw`, `w = xy + y²`; `xy + x²y`; `±x²` over `ℝ` | `φ(w) = w − wy/2`; `φ(W) ∼ x² − xwy/2 − w²/4 + w²y/4`, `S₁ = −w²/4 − ½w(−wy/2)`; inverse `x − x² + 2x³ − …`; `c²x² ≠ −x²` | holds; both terms of `S_{1,l}` needed | none |
| §5.8 mutation | linear `A₃` at 2; the 3-cycle at 1 | `[ba]: 1→3, a*: 2→1, b*: 3→2`, `[ba]a*b*` composable; `c(b* + a**[ba]*)`, `b* ↦ b* − a**[ba]*` gives `cb*`; remainder `3 → 1 → 2` | holds | none |
| §5.9–5.10 | 3-cycle with `W = 0` and `abc` | `[bc]: 1 → 3` opposite `a: 3 → 1`, potential cubic; `(abc)ⁿ = (abc)^{n−1}a·bc` | holds | none |
| §5.11–5.12 corank (headline) | `x² + y³`, `x²y`, `xy + yx` in char ≠ 2 and 2 | `∂_k f₂ = Σ_j (c_{kj} + c_{jk}) x_j`; ranks `1`, `0`; `C + Cᵀ = (0 2; 2 0)` rank `2` / `0`; commutative `2xy` same; `Jac(x² + y³) = k[y]/(y²)` | holds | N01 locator |
| `natCard_arrows_reduced_eq_corank` (N02) | one vertex: degree-0 and degree-1 commutators | `[e, x] = 0`, so commutators have no degree 0 or 1 part; `φ(𝔪) ⊆ 𝔪` forces `f^{(0)} = 0`, then `φ^{(1)}(f^{(1)}) = 0` with `φ^{(1)}` injective | `h₀, h₁` follow from `e`; kept | docstring |
| §6.1 `Shv ⊊ D` | `D_{𝔸¹}` | compact and not holonomic; a compact filtered colimit is a retract of a stage | holds | none |
| §6.3 singular support | `δ_0`, `O`, `D/D(x∂ − ½)` on `𝔸¹`; `pt/G` | symbol `xξ`: `{x = 0} ∪ {ξ = 0}`; `μ⁻¹(0)/G = pt/G` | holds | none |
| §6.4 parabolic induction | `GL₂`, `P = B` | fibres of `G̃_B → G`: 2 points (regular semisimple), 1 (regular unipotent), `ℙ¹` at `1` (dimension 2) | holds | none |
| §7.4 irregular cone | `GL₂` | irregular nilpotent elements of `gl₂`: `{0}` | holds | none |
| §7.7 Whittaker, `PGL₂` | `Bun_N^Ω` | `α(2ρ̌(Ω^{1/2})) = Ω`; `H¹(X,Ω) = k`, `H⁰ = k^g`: dimension `1 − g`, shift `g − 1` | holds | none |
| §7.10 `LS` vs `LS^restr` | `d + tω` on `𝔸¹ × X`, `g ≥ 1` | `(t − t′)ω = d log f`, `f` constant on proper connected `X`, so `t = t′` | holds | none |

## Unresolved

- RepresentationTheory/QuiverRepresentations, the supplier of the unit `0.2` applied in `83920a4`: its
  `## References` (line 1094) has no entry for Derksen, Weyman and Zelevinsky, *Quivers with
  potentials and their representations I: mutations*, Selecta Math. 14 (2008), which the unit cites
  inline, and its `## Downstream consumers` (line 739) has no entry for this roadmap. Both are list
  lines the addition rule allows (REV-PKG~4 N03 asked for the References entry); the port edits no
  other folder, so the worker adds them when it applies the unit, or leaves them for the review.
- `roadmaps resolve` lists `QuiverRepresentations §0.2` as found nowhere: main (`a46663d` at the
  index) lacks it; it is the unit of `83920a4` on this branch. Not a defect.
- `origin/main` in the worktree is `174e751`; the tool index sees main at `a46663d`. The branch is
  based on `174e751`; a rebase is the worker's.
- Questions for the human reviewers, carried from REV-PKG~4 and not changed by the port: §5.7 states
  the splitting theorem with loops (characteristic other than 2, any finite quiver) as this roadmap's
  own target, with a route through DWZ08's proof; §6.5 states as a target that `D(H/K)^K` is monoidal
  and acts on `C^K` for `K` with a Levi decomposition; Lus84, DM20, GM20 and Car85 were not readable
  in earlier rounds.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Generic degree | §1.3 (with §§1.1–1.2) | reworded: every finite Coxeter group with equal parameters, the filed Weyl case kept; Checks 1–3 same |
| Lusztig a-invariant of a character | §1.4 | same; Checks 1–3 same |
| Lusztig family of Weyl-group representations | §1.6 (with §1.5) | reworded: every finite Coxeter group, the Weyl case kept; `F`-stable families as `σ`-stable families; Checks 1–3 same (Check 3 with a clause on what it tests) |
| Dual Lusztig family | §1.7 | same; Checks 1–4 same |
| Parabolic induction of sheaves | §6.4 | moved; reworded: the unnormalized functor, shifts fixed by each use as filed |
| Jordan decomposition of characters | §2.3 | moved; same statement; Check 1 read for `(G, F)` identified with its dual (see Doubts) |
| Generalized Gelfand–Graev character | §2.6 (with §§2.4–2.5) | moved; same; "a characteristic admitting Kawanaka's construction" read as `p` good and `G` proximate with a Kawanaka datum; the port added only the notation `𝔤(λ, ≥ i)` in §2.4 (C01) |
| Inductive McKay condition | §3.5 | moved; same |
| Inductive Alperin–McKay condition | §3.7 (general form §3.6) | moved; same; the port changed only the citation of the bullet "strong iAM ⇒ iAM", not a filed statement (C02) |
| Rational Cherednik algebra | §4.2 (with §4.1) | moved; reworded: every finite linear group, the filed case kept; Checks 1–4 same; rank one cited from McKaySkewGroup §§5.1, 5.3 as filed |
| Cyclic derivative | §5.2 | moved; same |
| Jacobian algebra of a quiver with potential | §5.3 | moved; same; Check 2 in characteristic 0 as filed, other characteristics added |
| Right-equivalence of quivers with potential | §5.4 | moved; same |
| Trivial quiver with potential | §5.5 | moved; same |
| Reduced quiver with potential | §5.6 | moved; reworded: the filed "i.e." clause as the definition |
| Reduced part of a quiver with potential | §5.7 | corrected: F02 (FIX-DESIGN~2). Filed: the splitting theorem cited, with loops when `char k ≠ 2`; now cited from DWZ08, Theorem 4.6, without loops and a target with its route with loops; Checks 1–3 same |
| Mutation of a quiver with potential | §5.8 | moved; reworded: no loop at `k`; independence of the representative stated for quivers without loops |
| Non-degenerate quiver with potential | §5.9 | moved; reworded: for quivers without loops |
| Rigid quiver with potential | §5.10 | moved; same |
| Corank of a potential | §5.12 (with §5.11) | moved; same; the filed "when char k ≠ 2 …, the number of loops of the reduced part" carried with the every-characteristic statement beside it; Check 3's citation of RightEquivalenceOfFormalPowerSeries carried as §5.11, which names that roadmap as where the notion belongs (it is outside the merge order); the port changed only the BW25 locator (N01) |
| Convolution of D-modules | §6.5 | corrected: F01 (FIX-PKG~2). Filed: "a `K`-equivariant object on `H/K` convolves with an object on `X`"; now an object on `H/K` convolves with a `K`-equivariant object on `X`, and `G((t))` is handled through `D^*`; Check 3's locator GlobalShtukasAndFunctionFieldLanglands §1.5 carried as §1.7 (plain slip) |
| Cuspidal automorphic D-module | §7.3 (with §7.2) | moved; same |
| Spherical Hecke category | §7.1 | moved; same |
| Restricted local system prestack | §7.5 | moved; reworded: a connected scheme of finite type and an affine group, the filed curve and reductive `H` named as the applications |
| Sheaves with nilpotent singular support | §§6.3, 7.4 | corrected: F03 (FIX-DESIGN~2). Filed Check 1: "the lisse objects (ind-local systems)"; now `QLisse(Y)`, with the `ℙ¹` Check |
| Spectral action | §7.6 | moved; same |
| Whittaker coefficient functor | §7.7 | moved; same; `k` algebraically closed as the de Rham context requires |
| Tempered part of a spherical module category | §7.9 (with §7.8) | moved; same |

Filed citations: every roadmap of the filed "Builds on" list is cited by section where used, as the
design report records, except: RepresentationTheory/QuiverRepresentations ("the complete path algebra
unit after §0.1") is now `RepresentationTheory/QuiverRepresentations §0.2`, the unit applied in
`83920a4`; NoncommutativeAndEquivariantIwasawa ("the adic topology unit after §0.5") names no such
unit, and the `𝔪`-adic closures are stated in that §0.2; RightEquivalenceOfFormalPowerSeries (open,
outside the merge order) is refused by the dependency rule and its notion is §5.11 here;
InfinityCategoryTheory (open, outside the merge order) is replaced by EnhancedDerivedSheaves E3.1
and E5:presentability.1–3 on main; RepresentationTheory/RootSystems is not used (Weyl groups enter
as Coxeter systems and through Mathlib's `RootPairing`); DerivedAlgebraicStacks ("proposed") names
no roadmap, and derived prestacks are QuasicoherentSheavesOnPrestacks §2.1. DeligneLusztigTheory,
cited by the filer as a pull request, is now on main and cited there.

The filed rule "Suggested.lean declares the definitions that the pinned libraries can already
express, and the checks as statements where they are short" is not followed: the binding principle
makes `Suggested.lean` the acceptance test (headline theorems and only the definitions they need), so
the definitions and Checks stay in the README. This is the accepted design's choice, unchanged.

## Beyond the filed text

- From the design and the package, unchanged by the port: the prerequisite sections the filed
  "No gaps" rule forces (§§1.1, 1.2, 1.5, 2.1, 2.2, 2.4, 2.5, 3.1–3.4, 3.6, 4.1, 5.1, 5.11, 6.1–6.3,
  7.2, 7.8, 7.10, and RepresentationTheory/QuiverRepresentations §0.2); the general forms beside the
  filed ones (finite Coxeter groups, every finite linear group, iAM-bijections for every finite
  group, `dim A_red`, `LS^restr` for connected `X` and affine `H`); the canonical-trace theorem of
  §1.2 with its Lean statement; the families-of-a-product bullet of §1.6; the Lean carriers and
  statements of §§5.1, 5.4–5.7 and 5.12; the Checks and comparisons listed in the design and package
  reports; the target of §6.5 on `D(H/K)^K`.
- Added by the port: the definition of `𝔤(λ, ≥ i)` in §2.4; the derivation of the central-character
  condition from `≥_c` in §3.7; the docstring sentence on `h₀`, `h₁`; the one-sentence layer guide at
  the end of the overview.

## Doubts about the filed text

- Jordan decomposition, Check 1 ("`J_1` can be the identity"): meaningful only once `(G, F)` is
  identified with its dual; carried in that form (for `GL_n`), a plain slip.
- Reduced part with loops in characteristic `p ≠ 2`: no source read states the splitting theorem in
  this generality (DWZ08 without loops; BW25, Theorem 4.5, one vertex over `ℂ`); it is a target with
  its route (corrected: F02).
- The filed scope says the splitting theorem is "cited or left out" and that the roadmap states no
  theorem whose proof is a research result; the accepted design makes the splitting theorem with
  loops a target and states three headline theorems in `Suggested.lean`. Carried as accepted.
- Reducedness with a degree-one term, mutation and nondegeneracy with loops, `G((t))` not of
  ind-finite type: as the design report says; carried with the hypotheses the README states.
- The filed text names no formal development, so no status was checked against one.
- No text read during the port contained an instruction; nothing suspicious to quote.


Pull request: #8817 (roadmap/representation-theory-of-groups-and-algebras-dictionary at 0202fd5)
