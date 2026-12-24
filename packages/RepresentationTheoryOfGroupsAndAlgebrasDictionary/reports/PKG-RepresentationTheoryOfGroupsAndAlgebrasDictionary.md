# PKG-RepresentationTheoryOfGroupsAndAlgebrasDictionary

Package of the accepted design (REV-DESIGN~3, accepted, 0 findings). Delivered:
`packages/RepresentationTheoryOfGroupsAndAlgebrasDictionary/README.md`, `Suggested.lean`,
`metadata.toml` (`topic = "math.RT"`, `core = true`), `sources.toml` (updated), `additions.json`,
the unit `additions/completed-path-algebra.md` (RepresentationTheory/QuiverRepresentations §0.2) and
this report. `design/plan.json` is unchanged: neither `gaps` entry turned out to be stated already.

## Headline theorems

The roadmap is a dictionary: most of its content is definitions with Checks. Its headline
theorems, the results it proves and a reader would name it by:

| headline | README | Suggested.lean |
|---|---|---|
| the canonical trace of the Iwahori–Hecke algebra of every Coxeter system, over every commutative ring and parameter, has `τ(T_x T_y) = δ_{xy,1}` | §1.2 | stated: `heckeCanonicalTrace_Tw_mul_Tw` (with the definition `heckeCanonicalTrace`) |
| generic degrees of a finite Coxeter group: `D_E(1) = dim E`, `D_1 = 1`, `D_sgn = v^{2N}`; Lusztig families with `{1}`, `{sgn}` among them | §§1.3–1.7 | not statable: needs the split semisimplicity of the Hecke algebra over `ℂ(v)` and Tits' deformation `E ↦ E_v` indexing its simple modules by `Irr(W)`, and induction of Hecke modules from parabolic subalgebras; neither library has them |
| splitting theorem, existence: a quiver with potential with no term of degree below two (up to cyclic equivalence), without loops or in characteristic `≠ 2`, is right-equivalent to trivial ⊕ reduced | §5.7 | stated: `exists_isRightEquivalent_directSumPotential` |
| splitting theorem, uniqueness of both summands up to right-equivalence (the reduced part is well defined) | §5.7 | stated: `isRightEquivalent_of_directSumPotential` |
| the corank `d − rank(∂f₂)` of a potential of order ≥ 2 in `d` loops is the number of loops of every reduced summand | §5.12 | stated: `natCard_arrows_reduced_eq_corank` |

Definitions added to make these statable, all with real bodies on Tau Ceti carriers:
`ArrowQuiver` (with its quiver and finiteness instances), `completedPathAlgebra` (Tau Ceti's
`TauCeti.gradedCompletion` of the path-length grading), `IsCyclicallyEquivalent` (degreewise form),
`IsRightEquivalent`, `directSumPotential` (coefficientwise images under Tau Ceti's
`TauCeti.PathAlgebra.mapAlgHom`, with a short membership proof), `IsTrivialPotential`,
`IsReducedPotential`. Layers 2–4 and 6–7 have no headline theorem of their own (definitions with
Checks; the theorems they rest on are cited); the docstring says so and names the carriers missing
at the pins (finite reductive groups with Frobenius and Deligne–Lusztig characters; stable
presentable categories of sheaves on stacks, loop groups, `Bun_G`, stacks of local systems,
ind-coherent sheaves). The design's summary bullet on rational Cherednik algebras
(`H_{λt,λc} ≅ H_{t,c}`, `H_{0,0} = ℂ[𝔥 ⊕ 𝔥*] ⋊ W`) is a pair of Checks of §4.2, filed as Checks; it
stays a Check and was taken out of the Summary's list of theorems so that the Summary names the
headlines above.

**End goal.** The filed "Why it matters for the library" names no end goal (it says that ten
research papers need these definitions); the Summary names none.

## Supplier additions and the plan's gaps

| gaps entry | realised as | record |
|---|---|---|
| `completed-path-algebra` | new section `### 0.2 The completed path algebra` at the end of RepresentationTheory/QuiverRepresentations Layer 0 (after §0.1, before the layer's Examples); `additions/completed-path-algebra.md` | `additions.json`: supplier `QuiverRepresentations`, layer `Layer 0: quivers and path algebras`, id `0.2` |
| `hessian-corank` | §5.11 of this roadmap, with the sentence that it belongs in RightEquivalenceOfFormalPowerSeries (whose Conventions define it), a roadmap still in a pull request and not in the merge order | `additions.json`: supplier this roadmap, id `5.11` |

- The id 0.2 is the one the worker's check accepts (`additions.accepted_ids` on main's Layer 0:
  `['0.2']`); no roadmap cites `QuiverRepresentations §0.2` (`roadmaps grep`), and the two open pull
  requests that touch QuiverRepresentations (#2772, #7141) add no 0.2 (`roadmaps resolve`).
- `additions.package_problems`: `[]`. `apply_package` read-only: the unit lands after §0.1 and before
  `### Examples` of Layer 0, old text unchanged.
- QuiverRepresentations' `Suggested.lean` states headline theorems of Layers 3–5 only and carries no
  signatures for Layer 0 sections, so the unit has no `.lean` file.
- The unit cites Derksen, Weyman and Zelevinsky with locators this README gives (Definition 2.2,
  (2.2), (2.3), §2, Proposition 2.4), written out with authors and title, since a package delivers
  the unit alone and the supplier's References list cannot gain an entry from here.
- Needs and Dependencies lines cite the addition in the layer form
  "RepresentationTheory/QuiverRepresentations Layer 0 (its section on the completed path algebra)":
  the section check reads suppliers on main, where §0.2 does not exist yet. Prose, the Layer 5
  opening, Scope and ownership and the supplier contracts cite `QuiverRepresentations §0.2`.

## What the README could not support

- The generic-degree and family statements are not statable in Lean at the pins (above); they stay
  README targets with their cited theorems (Lus03 §§20.1–20.4).
- Lusztig 1984 (§§4.1, 4.2), Digne–Michel, Geck–Malle and Carter stay uncertified (settled in the
  manifest); their statements are checked on instances only.

## Notions moved down

- The Hessian corank of a commutative power series (§5.11) from RightEquivalenceOfFormalPowerSeries
  (open pull request, absent from the merge order). It stays a section of this roadmap with the
  sentence saying where it belongs.

## Duplication sweep

Checked by object against main, the open roadmap pull requests (`roadmaps grep` over 485 heads) and
the pinned libraries:

- Canonical trace of a Hecke algebra: Tau Ceti has the type-A case,
  `TauCeti.TypeAHeckeAlgebra.canonicalTrace` and `TauCeti.TypeAHeckeAlgebra.canonicalTrace_Tw_mul_Tw`
  (TauCeti/Algebra/TypeAHeckeAlgebra/CanonicalTrace.lean, line 122), on the separate carrier
  `TypeAHeckeAlgebra R q n`, used by TypeAHeckeAlgebras §1.4. Nothing states it for
  `CoxeterMatrix.HeckeAlgebra M c` of an arbitrary Coxeter system (the Hecke folder of Tau Ceti:
  Basic, Basis, Matrix, Operator, Reverse; no trace). Kept, as the filed rule "where an existing
  section defines a narrower form, this roadmap states the general one and says so" asks; §1.2,
  Scope and ownership and the Tau Ceti contracts name the type-A declarations.
- Completed path algebra: Tau Ceti's `TauCeti.gradedCompletion` is used as the carrier, not
  restated; the roadmap section is the addition to QuiverRepresentations.
- Cyclic equivalence, right-equivalence, trivial and reduced quivers with potential, the splitting
  theorem: none on main, in the open heads or in Tau Ceti (search for "quiver(s) with potential":
  DonaldsonThomasTheoryDictionary, uncompleted Jacobi algebra only; ZigzagPreprojective, Ginzburg
  algebra only; Tau Ceti: `TauCeti.ginzburgThreeDifferential` only).
- Every other definition: as in the accepted design and REV-DESIGN~3's ownership check (unchanged).

No item was deleted.

## Corrections applied

From REV-DESIGN~3 (non-blocking):

- C01: §7.5 now defines the tautological bundle `V_x` on `LS^restr_H` (image of `V` under the
  universal functor followed by the `*`-fibre at `x`, symmetric monoidal by §6.1; in the de Rham
  context the pullback of the `V_x` of §7.10; AGKRRV §8.4.9), and §7.6 refers to it, with the
  family form AGKRRV §14.3.3.
- C02: §7.6's citation of GLC1 Theorem 1.2.4 and §1.2.5 names the half-twisted category, its
  identification with `D(Bun_G)` (GLC1 (1.1)) and Remark 1.1.6.
- C03: the downstream consumers no longer list suppliers; the relation to DonaldsonThomasTheoryDictionary
  §4.2 and ZigzagPreprojective §6.1 moved to Scope and ownership, and the first bullet no longer names
  ModularCharactersAndBlocksPartII. The plan's `consumers` list, which names the same suppliers, is an
  input and is not edited here.
- N01: §7.8's third Check reads "need not be".
- Question (families of a product): answered in §1.6 as a consequence, with its route (additivity of
  `a`, parabolic subgroups of a product, truncated induction of products), replacing the sentence
  without a locator.

Found at the package stage:

- §1.2: "Prove `τ(T_x T_y) = δ_{xy,1}` … (Lus03, §20.1 (c))" cited the wrong place; the statement is
  Lus03 §10.3 and Lemma 10.4 (a)–(b) (Lus03 line 1950–1973 of the extraction; proof by induction on
  `ℓ(y)` with only the quadratic relation). §1.2 now states it for every Coxeter system, commutative
  ring and parameter, as the Lean does; the finite, `A = ℤ[v, v⁻¹]` case follows.
- Layer 5 prose: the arrow families of the Lean carriers are named `Q₁`, `Q′₁`, since `A` is the
  arrow span there.

## Suggested.lean

Elaboration: `lake env lean` on the file, from the content checkout, after `lake build` of the three
Tau Ceti modules whose object files were missing (TauCeti.RingTheory.GradedAlgebra.Completion,
TauCeti.RepresentationTheory.Quiver.PathAlgebra.Grading, TauCeti.RepresentationTheory.Quiver.PathAlgebra.Map).
Outcome: exactly 4 warnings `declaration uses 'sorry'` (the four theorems), no other message. No
`set_option`, no sorry'd data, imports are six Tau Ceti modules (from `#min_imports`, plus
`CyclicQuotient` and `Grading`, which the file uses by name).

Mechanical binder check: a scratch copy with `#check @name` for all twelve declarations was
elaborated; every type carries its binders in its own signature (`[CommRing R]`, `[DecidableEq W]`,
`[Field k]`, `[Finite V]`, the arrow finiteness instances, `hk`, `h₀`, `h₁`), and each matches its
README statement; nothing changed.

Library names: all 58 backticked Mathlib and Tau Ceti names of the README and of the unit were
elaborated with `#check @` at the pins (three more Tau Ceti modules were built for it): 0 errors. The
type-A trace names, added last, were confirmed in the pinned source.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.2 `τ(T_x T_y) = δ_{xy,1}` (any Coxeter system, ring, `c`) | `S₂`, `S₃`, `c = 0, 3, −7/2`; trivial group; zero ring | all 4 and 36 pairs: 0 failures (script); `τ(T_1²) = 1`; zero ring `0 = 0` | holds | locator corrected, generality stated |
| §1.2 new Check (coordinate on `T_s`) | `A₁`, `c = 0, 3` | form on `(T_1, T_s)`: `(0 1; 1 0)`, `(0 1; 1 3)`, against `(1 0; 0 1)` for `τ` | tells them apart | added |
| §1.6 families of a product | `A₁ × A₁`; `A₁ × A₂` | `j(1_{⟨s₁⟩}) = 1⊠1` (`a = 0` vs `1⊠sgn` with `a = 1`), `j(sgn_{⟨s₁⟩}) = sgn⊠1`; four singletons; `A₁ × A₂`: `j(1⊠E) = 1⊠E` through `W_J = 1 × S₃`, six singletons | products of families | sentence replaced by a bullet with its route |
| `IsCyclicallyEquivalent` (degreewise) | one loop; loops `x, y`; `a : 1 → 2` | `{U, U} = 0` in `k[[x]]`; `xy − yx` a commutator; `a = e₂a − ae₂` | agrees with §5.1 | Lean name added |
| `IsRightEquivalent` | `x²`, `x² + x³`, characteristic `0` and `2` | `φ(x) = x(1 + x)^{1/2}`: `φ(x²) = x² + x³` exactly; char 2: `P(x²) = k[[x]]`, `∂(x² + x³) = x²`, `P = k[[x]]/(x²)` | agrees with §5.4 | Lean name added |
| `directSumPotential` | `a : 1 → 2`, `b : 2 → 1` with `ab`, loop `c` with `c³` | image `ab + c³`; inclusion of arrows has weight 1, so degrees are kept | agrees with §5.7 Check 2 | added |
| `IsTrivialPotential` | `ab`; `a, b` with `0`; loop `x²` in char 3 and 2; `xy + x²y` | spans `{b, a}` = `A`; `0`; `2x ≠ 0` spans; `2x = 0` does not; `x²y` not a commutator, so not trivial (only right-equivalent to one) | agrees with §5.5 | added |
| `IsReducedPotential` | `abc`; `ab`; loop `W = x`; `abab` | coefficients 0–2 zero; `ab` not a commutator; `x` not a commutator; `abab` reduced with a 2-cycle | agrees with §5.6, excludes the degree-one counterexample | added |
| §5.7 existence (Lean) | loop `x²`, char 3; char 2 loop `x²`; empty `V`; `xy + x²y`, char `≠ 2` | `B = {x}`, `C = ∅`; `hk` fails, excluded; zero algebra, `B = C = ∅`; `B = {x, y}`, `C = ∅` through `x ↦ x − x² + 2x³ − …` | holds; hypothesis `h₀` needed (constant terms are invariant, both summands have none) | stated |
| §5.7 uniqueness (Lean) | over `ℝ`: `W = x²` with `x²` vs `λu²`; `x² − y²` vs `xy` | `λu² ∼ x²` forces `λ = c² > 0`; both forms of signature `(1, 1)`, isometric, hence right-equivalent | consistent; trivial summands isometric through the linear part | stated |
| §5.12 corank (Lean) | `x² + y³` char 0; `x²y`; `xy + yx` char 3 and 2; `d = 0` | ranks 1, 0, 2, 0, 0; coranks 1, 2, 0, 2, 0; reduced summands with 1, 2, 0, 2, 0 loops (`xy + yx = [x, y]` in char 2, so reduced) | holds in every characteristic; `d − rank` never truncates | stated; the README bullet now says "every characteristic" |
| §7.5 `V_x` on `LS^restr_H` | `X = pt`; trivial `V`; `V ⊗ W` | `QLisse(pt) = Vect`, `V_x = V` on `pt/H`, equal to §7.10's on `LS_H(pt) = pt/H`; `O`; `V_x ⊗ W_x` | consistent | added (C01) |
| §7.6 GLC1 citation | GLC1 (1.1), Remark 1.1.6, Theorem 1.2.4 | read at GLC1 lines 469–506 | as cited | C02 |
| §7.8 Check wording | `⊔_n Spec e`, zero section | `Hom(c, ⊕δ_n) = ∏ e` against `colim = ⊕ e` | "need not be" is what is shown | N01 |
| §0.2 unit | one loop; two loops; acyclic `A₂`; `x ↦ x + x²`; `x ↦ 1 + x` | `k[[x]]`; `Σ(xy)^d ∉ kQ`; `f_d = 0` for `d ≥ 2`; inverse `x − x² + 2x³ − 5x⁴ + …`; `Σxⁿ ↦ Σ(1 + x)ⁿ`, constant term `Σ 1` diverges | Checks true; the unit argument for `φ(𝔪) ⊆ 𝔪′` holds corner by corner | written |
| Summary bullets | against §§1.2–1.3, 5.7, 5.12 | same hypotheses (ring and parameter; no loops or char `≠ 2`; order ≥ 2) | agree | rewritten |

## Dependency check

```
depcheck: 109 roadmaps, 508 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:`
line. The roadmap and edge counts move between runs with the open-pull-request index and the board's
merge order: the design README gave 113/522 at the start of this job and 109/515 an hour later. The
supplier set read from the package README equals the design's (`depgraph.package_suppliers`: no
supplier lost; the only extra entry is the roadmap's own namespace in `Suggested.lean`).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
sections: 0 finding(s) against 6631a9de7099 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other gate scans (read-only, worker's own functions)

`scan_process_residue` README and unit: `[]`; `scan_private_paths`: `[]`;
`readme_identifiers_missing`: `[]`; `lean_text_hits`: all empty; `scan_lean_imports`: `[]`;
`scan_dropped_names` (13 never-cite names) on README, Lean and unit: `[]`; `sources check`:
0 problems. `roadmaps resolve`: one lead, `QuiverRepresentations §0.2`, the addition of this package.

## Ownership against open pull requests

Checked by `roadmaps grep` over the heads of the open roadmap pull requests and `roadmaps overlaps`:
no open pull request changes this roadmap, drops an id it cites, or is the only definer of one. The
open pull requests touching QuiverRepresentations (#2772, #7141) add no §0.2. Closest roadmaps by
vocabulary (DonaldsonThomasTheoryDictionary, DeligneLusztigTheory, FiniteReductiveGroups,
TannakaDualityForStacks, SpringerResolutionAndCharacteristicCycles, ModularCharactersAndBlocksPartII,
KloostermanSheavesAndBesselIsocrystals): the shared objects are as in REV-DESIGN~3's overlap check;
the new Lean objects of Layer 5 have no other owner (duplication sweep above). No declaration of
`Suggested.lean` uses the fully qualified name of a declaration of a roadmap.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Generic degree | §1.3 (with §§1.1–1.2) | reworded: every finite Coxeter group with equal parameters, the filed Weyl case kept; Checks 1–3 same |
| Lusztig a-invariant of a character | §1.4 | same; Checks 1–3 same |
| Lusztig family of Weyl-group representations | §1.6 (with §1.5) | reworded: every finite Coxeter group, the Weyl case kept; F-stable families as σ-stable families; Checks 1–3 same |
| Dual Lusztig family | §1.7 | same; Checks 1–4 same |
| Parabolic induction of sheaves | §6.4 | moved (Layer 1 → Layer 6); reworded: unnormalized functor, shifts left to each user as filed |
| Jordan decomposition of characters | §2.3 | moved (Layer 1 → Layer 2); same statement, Out(G^F)-equivariance defined; Check 1 read for `(G, F)` identified with its dual |
| Generalized Gelfand–Graev character | §2.6 (with §§2.4–2.5) | moved; same, "a characteristic admitting Kawanaka's construction" read as `p` good, `G` proximate with a Kawanaka datum |
| Inductive McKay condition | §3.5 | moved (Layer 2 → Layer 3); same |
| Inductive Alperin–McKay condition | §3.7 (general form §3.6) | moved; same |
| Rational Cherednik algebra | §4.2 (with §4.1) | moved (Layer 3 → Layer 4); reworded: every finite linear group, the filed case kept; Checks 1–4 same |
| Cyclic derivative | §5.2 | moved (Layer 4 → Layer 5); same |
| Jacobian algebra of a quiver with potential | §5.3 | moved; same; Check 2 kept in characteristic 0 |
| Right-equivalence of quivers with potential | §5.4 | moved; same |
| Trivial quiver with potential | §5.5 | moved; same |
| Reduced quiver with potential | §5.6 | moved; reworded: the filed "i.e." clause (`W ∈ 𝔪³` up to cyclic equivalence) as the definition |
| Reduced part of a quiver with potential | §5.7 | corrected: F02 (FIX-DESIGN~2). Filed: the splitting theorem cited for loops when `char k ≠ 2`; now cited from DWZ08 Theorem 4.6 without loops and a target with its route with loops; Checks 1–3 same; the package adds the Lean statements of existence and uniqueness |
| Mutation of a quiver with potential | §5.8 | moved; reworded: no loop at `k` |
| Non-degenerate quiver with potential | §5.9 | moved; reworded: for quivers without loops |
| Rigid quiver with potential | §5.10 | moved; same |
| Corank of a potential | §5.12 (with §5.11) | moved; same; the filed "when char k ≠ 2 …, the number of loops of the reduced part" carried, with the statement for every decomposition in every characteristic beside it (Lean) |
| Convolution of D-modules | §6.5 | moved; reworded: `G((t))` through Raskin's D-modules; Check 3 locator GlobalShtukasAndFunctionFieldLanglands §1.5 → §1.7 (plain slip) |
| Cuspidal automorphic D-module | §7.3 (with §7.2) | moved; same |
| Spherical Hecke category | §7.1 | moved; same |
| Restricted local system prestack | §7.5 | moved; reworded: connected `X` of finite type and affine `H`, the filed case named; `V_x` on it defined (C01) |
| Sheaves with nilpotent singular support | §§6.3, 7.4 | corrected: F03 (FIX-DESIGN~2). Filed Check 1: "the lisse objects (ind-local systems)"; now `QLisse(Y)`, with the ℙ¹ Check |
| Spectral action | §7.6 | moved; same; compatibility read through `V_x` on `LS_Ǧ` (§7.10) or `LS^restr_Ǧ` (§7.5); GLC1 citation made precise (C02) |
| Whittaker coefficient functor | §7.7 | moved; same |
| Tempered part of a spherical module category | §7.9 (with §7.8) | moved; same |

Filed citations: as in the design's report, with these package-stage rows.

| Filed citation | Status |
|---|---|
| RepresentationTheory/QuiverRepresentations (the complete path algebra unit after §0.1) | written: QuiverRepresentations §0.2, the unit of this package at the end of its Layer 0 |
| NoncommutativeAndEquivariantIwasawa (the adic topology unit after §0.5) | refused: no such unit; the `𝔪`-adic closures are stated in QuiverRepresentations §0.2 |
| RightEquivalenceOfFormalPowerSeries (pr 4675; commutative corank) | not a supplier (absent from the merge order); §5.11 states the notion with the sentence that it belongs there |
| InfinityCategoryTheory (pr 2270) | not a supplier (absent from the merge order); EnhancedDerivedSheaves cited |
| SpringerResolutionAndCharacteristicCycles §11.3 | cited; §1.2's general canonical trace is stated on Tau Ceti's Hecke algebra |
| every other filed citation | as in the design report: cited by section where used |

## Beyond the filed text

- Package-stage additions: the general canonical-trace theorem of §1.2 with its Lean statement and
  a Check; the families-of-a-product bullet of §1.6; the Lean carriers and statements of §§5.1, 5.4–5.7
  and 5.12; `V_x` on `LS^restr_H` (§7.5); the section QuiverRepresentations §0.2 with three Checks.
- From the design (unchanged): the prerequisite sections the filed "No gaps" rule forces, the general
  forms beside the filed ones, the added Checks and comparisons listed in the design report.

## Doubts about the filed text

- As in the design report (Jordan decomposition Check 1, reduced part with loops in odd
  characteristic, reducedness with a degree-one term, mutation and nondegeneracy with loops,
  `G((t))` not of ind-finite type). No new doubt. The filed text names no formal development, so no
  status was checked against one.

## Final gate runs

On the delivered README, after the last edit:

```
depcheck: 109 roadmaps, 508 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610); QuasicoherentSheavesOnPrestacks (#2450 at 409f0a4)
sections: 0 finding(s) against 6631a9de7099 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`additions.package_problems`: `[]`; `scan_process_residue`, `readme_identifiers_missing` and
`scan_private_paths` on the delivered README: `[]`.
