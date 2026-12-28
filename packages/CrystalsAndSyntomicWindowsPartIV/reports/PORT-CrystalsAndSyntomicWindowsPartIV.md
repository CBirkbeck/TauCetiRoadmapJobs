# PORT-CrystalsAndSyntomicWindowsPartIV

Branch `roadmap/crystals-and-syntomic-windows-part-iv`, head commit
`c26df87a754c00bde69f6b231790f958aa26cd20` (one commit on `3114d08`, message
`CrystalsAndSyntomicWindowsPartIV: roadmap (README, Suggested.lean, metadata)`). Files:
`TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIV/{README.md,Suggested.lean,metadata.toml}`; nothing
outside the folder.

## Build and gate

`lake build TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIV.Suggested`:

    ✔ [3635/3636] Built TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIV.Suggested (2.9s)
    Build completed successfully (3636 jobs).

Warnings: 0. The file declares nothing, so there is no `sorry` warning either.

Push gate (on the committed head):

    gate CrystalsAndSyntomicWindowsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartIII (#9802 at bf267df)

## Draft pull request body

The result this roadmap serves is the finiteness of the Tate–Shafarevich group, with the rank and
leading-coefficient formula of Birch and Swinnerton-Dyer, for abelian varieties over global function
fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs; the input that the
formula follows once one primary part of Ш is finite has a formal proof whose step at the
characteristic rests on the crystal built here, through CrystalsAndSyntomicWindowsPartV to
CrystalsAndSyntomicWindowsPartVII and FunctionFieldLeadingTermsPartIII and
FunctionFieldLeadingTermsPartIV. This fourth part of CrystalsAndSyntomicWindows builds that crystal of
a universal vector extension, without divided powers and for every prime `p`: free modules
`M(T) = T^(2n)` over weakly complete rings `T` on which `p` is regular, obtained as the values of an
initial *shell* (a system of groups holding the vectors, the points modulo `p` and the first-order
vectors, on which every homomorphism of fibres modulo `p` acts in exactly one compatible way). It
proves that the points of a universal vector extension that stays universal on weakly complete test
rings, glued to the vectors along the weak logarithms of the points trivial modulo `p`, form an initial
shell; passes to retracts and so, given the weak universality of CrystalsAndSyntomicWindowsPartIII, to
every model; and on an initial shell constructs the Frobenius and Verschiebung matrices with
`VΦ = ΦV = p`, the connection `∇ = δ + G`, the display matrix `P` with `ΦP = diag(p, 1)` and
`V = P·diag(1, p)` (the normal representation of a display over the `p`-frame of a Frobenius lift, in
the sense of FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and Lau), the map `d` with
`∇(d q) = θ(q) − V(σ∘θ(q))` when `δσ = pσδ`, the package of a model and the class of crystal theories
with its construction from weak universality. It also proves that initial shells on one base agree at
test rings up to a canonical isomorphism, how the crystal is transported between them, and that the
comparison matrices are morphisms of displays compatible with base change. `Suggested.lean` states
nothing: none of the four headlines is statable at the pins (no groups given by points with universal
vector extensions in cocycle form, no shells, no weak logarithm, and no display over a frame in Tau
Ceti), and its docstring names the missing carriers of each.

## Roadmaps this one depends on that are still pull requests

- CrystalsAndSyntomicWindowsPartIII (an open draft pull request that adds it; the section check read
  its citations at that head).

Not yet pull requests at all (board packages, earlier in the merge order): CrystalsAndSyntomicWindows,
CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII. This roadmap cannot merge before
the four of them. On main: FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and
AbelianSchemesAndArithmeticModuli (comparison only).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already satisfies the Lean form (one module docstring naming
the four headlines with their missing carriers, the namespace, no declaration, no `set_option`, two
Mathlib imports that exist at the pin) and is kept byte for byte. The one statable fragment, the matrix
lemmas of 1.1(f) and the purely matricial part of 3.4(d)(i)–(iii), concerns arbitrary matrices over an
arbitrary ring and names none of the roadmap's objects, so it is not a headline and stays a README
target, as the docstring says. Mechanical `#check @name` comparison: not applicable, the file has no
declaration (the job's `signatures.md` also says so).

## Supplier replacements and duplication removals

- **Added citation, no removal.** The pinned Tau Ceti has `Matrix.isUnit_det_one_add_smul`
  (`TauCeti/LinearAlgebra/Matrix/Determinant/Basic.lean`, line 309: for `r ∈ Ring.jacobson R` and a
  square matrix `D`, `det(1 + r • D)` is a unit). It is exactly 1.1(f)(i) in the case of a reduction
  of a weakly complete ring (`A ≡ 1` modulo `pT` means `A = 1 + p·B`, and `p` is in the Jacobson
  radical). 1.1(f)(i) is a filed statement in the wider form (any surjection whose kernel lies in the
  Jacobson radical, where `A − 1` need not be a multiple of one element), which the library does not
  state, so the target stays; its route now names the Tau Ceti lemma for the reduction case, and the
  lemma is added to the 1.1 *Needs:* line, to Scope ("Already in the libraries") and to `### From Tau
  Ceti`.
- No removal. The duplication sweep (below) found no object this roadmap restates.

## Duplication sweep and ownership against open work

By object, in the pinned libraries and in the roadmaps on main and at the heads of the open roadmap
pull requests (`roadmaps grep` over 467–475 heads and main):

- *Shells, arrows, responses, initial shells, `Q`, packages, crystal theories, transport (1.5, 3.6):*
  no other roadmap, Mathlib or Tau Ceti has them. Owner: this roadmap (the family's design places
  them in Part IV; Parts V–VII cite them).
- *Lifting invertibility and splittings of idempotent matrices along a surjection with kernel in the
  Jacobson radical (1.1(f)):* Mathlib has the determinant criterion, `RingHom.map_det` and
  `Ideal.isUnit_of_sub_one_mem_jacobson`, and lifts idempotents along nil kernels
  (`Mathlib/RingTheory/Idempotents.lean`); Tau Ceti has `Matrix.isUnit_det_one_add_smul` (the
  reduction case of (i), now cited) and lifts idempotents of complex Banach algebras modulo the
  Jacobson radical (`TauCeti.exists_isIdempotentElem_eq_of_ker_le_jacobson`), a different statement
  from (ii), which lifts a given splitting `ba = 1`, `ab = ρ(e)` of a given idempotent `e`.
  ElementarySubgroupsOfChevalleyGroups §1.2 (main) states that `GLₙ(A) → GLₙ(B)` is onto along such a
  map; that is surjectivity, not (i), and (i) is not cited from it. Owner of (i), (ii) in the stated
  form: this roadmap.
- *Frames, normal pairs, tilde module, displays and their base change:* owner
  FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.8, 0.9, 0.11, 0.12 (main), cited;
  Tau Ceti has the frame of a Frobenius lift, normal pairs and the tilde module, cited. PELModuliPartII
  §0.1 (main) owns `O`-frames and their windows; for `O = ℤ_p` its frames are `ℤ_p`-algebras, while the
  frame `F_σ` of 3.4(d) lives on a weakly complete ring that need not be a `ℤ_p`-algebra, so it is not
  the owner of what 3.4(d) uses and is not cited.
- *Crystalline comparison objects (degree-one realization, Grothendieck–Messing, crystalline Dieudonné
  crystal, universal vector extension of an abelian scheme):* AbelianSchemesAndArithmeticModuli
  §§A4.2, A4.6, A4.7, A4.CR.7.2 (main), cited in 3.4(i) as counterparts only.
- *Closest roadmaps* (overlaps report): NeronModelsAndHeights (open) mentions this family only as a
  consumer of its Laurent rings; DivisorClassesOnSurfacesOverFiniteFields (open) states the end goal
  and owns none of this roadmap's objects; FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and
  ShimuraVarietiesPartII (main) share only the frame vocabulary above.
- No `Suggested.lean` declaration exists, so no fully qualified name can collide with another roadmap.
- Overlap report: no open pull request changes this roadmap, drops an id it cites, or adds an id to the
  same supplier; it adds no supplier unit (`additions.json` is empty, the plan declared none).

## Small corrections applied (review remarks and my reviewer read)

From the accepted review (REV-PKG):

- **C02 applied.** The last Check of 3.4(d) called the Dieudonné–Witt frame "Zink's frame"; the
  supplier (FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.3 on main) names it `D_R` and uses
  "Zink" for the coefficient ring of §0.1. Now "the Dieudonné–Witt frame `D_R` over `R = ℤ_2` … (the
  constant of `D_R` is `2` exactly when `4R = 0` …)". The bound to `ℤ_2` was already in place.
- **N03 applied.** The Scope bullet attributed "`1 − pa` a unit" to AbelianDualityAndLiftingPartII
  §§1.1(a)–(c); that section defines weak completeness and the README derives the unit fact itself in
  1.1(f). The bullet now cites the supplier for the notions and says the unit fact is derived above, in
  1.1(f). (I read §1.1(a) at the supplier's reviewed head: a sum of `(xₙ)` is `a ≡ x₀ + p x₁ + ⋯`
  modulo `pⁿ`; so the sum `b` of `(aⁿ)` has `(1 − pa)b ≡ 1` modulo every `pⁿ`, as 1.1(f) says.)
- **C01 applied in part.** The signed ids now stand on the *Needs:* lines for
  CrystalsAndSyntomicWindowsPartIII, which has become readable as an open pull request: 2.2 (§§2.2(b),
  2.2(c), 2.2(f), 4.4(a), 4.4(c)–4.4(g), each written out), 2.3 (§§1.1 and 3.3(c)) and 3.4 (§1.1); the
  Conventions bullet "The family's suppliers" says so. For CrystalsAndSyntomicWindows,
  CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII it cannot be applied yet (see
  Unresolved).
- C03, N01 and N02 were already applied in the package.

From my reviewer read:

- Summary, neighbour clause: "on FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and Tau Ceti for
  frames and displays" claimed displays from Tau Ceti, which has none. Now "on
  FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII for frames, normal pairs and the laws of a display;
  and on Tau Ceti for the frame of a Frobenius lift and the tilde module".
- 3.7 route (b): "the new `Ψ`" → "the base-changed `Ψ`" (wording only).

No statement, hypothesis, section id, clause letter, label or Check changed otherwise.

## Unresolved

- **Signed ids of three family suppliers on the *Needs:* lines (C01).** CrystalsAndSyntomicWindows,
  CrystalsAndSyntomicWindowsPartII and AbelianDualityAndLiftingPartII are neither on main nor in an
  open pull request (`roadmaps resolve` at main `4d6c8b4` and 467 open heads: "no roadmap … on main or
  in an open pull request"). Probe on a scratch copy of the README with
  `CrystalsAndSyntomicWindows §2.3(b); AbelianDualityAndLiftingPartII §1.1(b)` on the 3.7 *Needs:*
  line:

      UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIV/README.md:1050: AbelianDualityAndLiftingPartII §1.1: no roadmap has that name
      UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIV/README.md:1050: CrystalsAndSyntomicWindows §2.3: no roadmap has that name
      sections: 2 finding(s) …

  So these three stay named without ids on the *Needs:* lines of 1.1, 2.2, 2.3, 3.4, 3.6 and 3.7, with
  their ids in each layer's `### Dependencies`, which the dependency check reads (no edge lost). When
  the three are readable, the ids of the Dependencies paragraphs move onto those *Needs:* lines.
- The three suppliers above were read at the heads of their latest board reviews (fetched read-only
  from the jobs repository): CrystalsAndSyntomicWindows at `5b99b0e` (accepted),
  CrystalsAndSyntomicWindowsPartII at `e5b8db3` (accepted), AbelianDualityAndLiftingPartII at `01471a9`
  (its last review: needs changes). Every cited section and clause exists there with the content used
  (table below), but AbelianDualityAndLiftingPartII may still move before it is ported.
- The consumers FunctionFieldLeadingTermsPartIII and FunctionFieldLeadingTermsPartIV, named in the
  Summary's chain and under Downstream consumers, exist on the board as triaged targets only.

## Dependency check

    depcheck: 157 roadmaps, 1028 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: CrystalsAndSyntomicWindowsPartIII (#9802 at bf267df)
    sections: 0 finding(s) against 3114d0804d68 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier citations

FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII and AbelianSchemesAndArithmeticModuli read on main
(`3114d08`); CrystalsAndSyntomicWindowsPartIII at its open head (`bf267df`, same headings and clause
letters as its accepted board package); the other three at the board heads named above.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e), 2.3(g) | yes (board) | yes | 1.1(l): Frobenius lifts, `D`, `E`, `DE = p`, `x ↦ Dx` injective for `p` regular, every `p`; 1.2(a): dual numbers of a test ring are a test ring, every `p` |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | yes (board) | yes | paragraph *Dual numbers*: `p ∣ a + bε` iff `p ∣ a, b`; `r[ε]` a reduction |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c), 1.2(b), 1.2(c) | yes (board) | yes | 1.1(a): weak completeness, sums `x₀ + p x₁ + ⋯`, test rings; the unit `1 − pa` derived here |
| 2.2 | CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e), 2.3(g) | yes (board) | yes | 1.2(i) *Lifting points* |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.1(c) | yes (board) | yes | *Edges* |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c)–(g) | yes (open head) | yes | 4.4(c): arc `(S, ι, λ, ρ, t, δ, L)` with `p·L(δx) = ρ(x) − λ(x)`, for `p` prime; 4.4(f): existence for `p` prime, `G` arc-liftable, a test ring, uniqueness over a test ring; 4.4(g)(ii), (iii): `ε·v` for `jet(v)`, `(0, v)` for `i(v)` |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.2(b), 1.2(c) | yes (board) | yes | |
| 2.3 | CrystalsAndSyntomicWindows §§2.3(a), 2.3(e), 2.3(g) | yes (board) | yes | |
| 2.3 | CrystalsAndSyntomicWindowsPartIII §§1.1, 3.3(c) | yes (open head) | yes | 1.1 the class of weak universality; 3.3(c) coordinates of a model |
| 2.3 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes (board) | yes | 3.5(e) "(H2): models" |
| 3.4 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e), 2.3(g), 2.3(h), 2.3(i) | yes (board) | yes | 2.3(h) the map `pc`; 2.3(i) the lift of Verschiebung |
| 3.4 | CrystalsAndSyntomicWindowsPartII §§1.1(c), 1.1(d), 1.1(e) | yes (board) | yes | edges, fixed points, logarithmic derivative |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes (open head) | yes | |
| 3.4 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes (board) | yes | |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.8, 0.11 | yes (main) | yes | §0.11 is over `D_R`; read over `F_σ` with Lau14 for every frame; §0.3 Check: `2 − [4] = 2` iff `4R = 0` |
| 3.4 | AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7, A4.CR.7.2 | yes (main) | yes, for 3.4(i) only | headings at lines 1720, 1955, 2000, 2018 of that README |
| 3.6 | CrystalsAndSyntomicWindows §1.1(c) | yes (board) | yes | `GW`, the dagger ring of `ℤ[T, T⁻¹]` (Checks only) |
| 3.7 | CrystalsAndSyntomicWindows §2.3(b) | yes (board) | yes | `Fr∘f = f^(p)∘Fr`, `V∘f^(p) = f∘V` |
| 3.7 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.9, 0.11, 0.12 | yes (main) | yes | §0.12 base change of displays through the §0.9 isomorphism |

Library declarations opened at the pins (Mathlib `9a422c5b43`, Tau Ceti `f98bd9c3c208`):
`RingHom.map_det` (Determinant/Basic.lean:320), `Ideal.isUnit_of_sub_one_mem_jacobson`
(Jacobson/Ideal.lean:282), `Ring.mem_jacobson_iff` (:294), `Matrix.isUnit_iff_isUnit_det`
(NonsingularInverse.lean:125), `Matrix.mulVec_surjective_iff_isUnit` (:347), `DualNumber`
(Algebra/DualNumber.lean:46), `Derivation` (Derivation/Basic.lean:48);
`TauCeti.DeltaRing.IsFrobeniusLift` (DeltaRing/Basic.lean:148), `TauCeti.DisplayFrame.ofFrobeniusLift`
(DisplayFrame/FrobeniusLift.lean:85, hypotheses `IsRegular (p : S)`, `(p : S) ∈ Ring.jacobson S`),
`isPFrame_ofFrobeniusLift` (:132), `Hom.ofFrobeniusLift` (:148), `Submodule.NormalDecomposition`
(NormalPair.lean:97), `TauCeti.NormalPair` (:420), `TauCeti.DisplayFrame.Tilde` (Tilde.lean:125),
`TauCeti.DisplayFrame.tildeBasis` (:589), `Matrix.isUnit_det_one_add_smul`
(LinearAlgebra/Matrix/Determinant/Basic.lean:309). No display or window over a frame and no
universal vector extension exist in Tau Ceti at the pin (grep of `structure|class|def …Display|Window`
and of "universal vector extension").

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `D = diag(p, 1)`, `E = diag(1, p)` | `n = 1`, `p = 3`, `v = (1, 1)` | `Dv = (3, 1)`, `Ev = (1, 3)`, `DE = diag(3, 3) = 3`; modulo 3, `Dv = (0, 1)` | as stated | none |
| Conventions: good test ring at `p = 0, 1` | `p = 0`; `p = 1` | `0` regular only on the zero ring; at `p = 1`, `⋂ 1ⁿT = T` forces `T = 0` | vacuous, harmless | none |
| Frobenius lift | `ℤ_p`, `σ = id`; `σ₁(a + bε) = σ(a)` on `T[ε]` | `x^p ≡ x` mod `p`; `σ₁(a + bε) − (a + bε)^p = p(t − a^(p−1)bε)` | lifts | none |
| 1.1(a) base, `ker π ⊆ pR` | `ℤ → ℤ/p²`; `ℤ[x] → ℤ`, `x ↦ 0`; `π = id`; `p = 1` | `p²ℤ ⊆ pℤ`; `x ∈ ker`, `x ∉ pℤ[x]`; `0 ⊆ pR`; `pR = R` | holds, fails, holds, holds | none |
| 1.1(b) arrows | `p = 0` in `T`, `ρ = id`; `f[ε]` | `ker id = 0 = pT`, arrows = homomorphisms of fibres at `s_id`; `e₀∘c = id`, `m_a∘c = c` | as stated | none |
| 1.1(c) (S5) | `p = 0` in `T ≠ 0`, `n = 1`, `ρ = id` | `ker H(id) = 0`, `vec(M(T)) ≅ T² ≠ 0`; kernel of `H(ρ)` is `vec(ker ρ^Idx) = vec(p·M(T))` | inclusion, not equality | none |
| 1.1(c) vectors alone | `H = M`, `vec = id`, `A(s_id) ∋ a ≠ 0` | (S8) forces `q(x) = 0` for every `x`, `q` onto | no shell | none |
| 1.1(d)(iv) | `u ∈ M(T[ε])` with `ρ[ε]∘u = 0` | `u = p(a + εb)`; `H(e₀)` gives `vec(pa) = 0`, `pa = 0`, `u = ε·pb` | route closes | none |
| 1.1(e) initial, shape modulo `p` | `n = 0`; `f = p·id` | zero maps unique; `L = p·1`, first block `Tan(p·id) = 0` modulo `p`; shape `[[Tan f, 0], [∗, L_f]]` | consistent | none |
| 1.1(f)(i) | `ℤ → 𝔽_p`, `1 + p`; `ℤ_p → 𝔽_p`; reduction case | `1 + p` not a unit of `ℤ` (`Jac ℤ = 0`); unit of `ℤ_p`; `A = 1 + p·B`, `det = 1 + p(…)` unit | kernel condition needed; reduction case = Tau Ceti lemma | citation added |
| 1.1(f)(ii) | `p = 3`, `c = 1`, `e = [[1,0],[1,0]]`, `a = (1, 1̄)ᵀ`, `b = (1, 0)` | `e² = e`, `ba = 1`, `ab = ρ(e)`; naive `a₀ = (1, 4)ᵀ`: `a₀b₀ = [[1,0],[4,0]] ≠ e`; `i₀ = e·a₀ = (1, 1)ᵀ`, `d = 1`, `j₀ = (1, 0)`, `i₀j₀ = e`, `j₀i₀ = 1` | holds | none |
| 1.1(g) `Q`, `ins` | `T = 𝔽_p`; `E` in place of `D` | `Q(s) ≅ E(s_id)`, `ins(1, 0) = vec(p, 0) = 0`; `{v : vec v ∈ Q} = {v₁ ∈ pT} = D·M(T)`, `vec(E(1,0)) = vec(1, 0) ∉ Q` | (iii) needs `p` regular; `D` forced | none |
| 1.5 rescaled shell | `n = 1`, `p = 2`, `T = ℤ_2`, `N₀ = 1` | `W = 3·1`, `U_s = W⁻¹ = 1/3 ≠ 1`, `U_s ≡ 1` mod 2; (S12) `jet′(pv) = vec(ε·pWv) = vec′(ε·pv)` | `U` need not be 1; 1.5(b) holds | none |
| 2.2(a) lifting base | `K = R`, `π = id` | `ker π = 0 ⊆ pR` | a base | none |
| 2.2(b) `Rel(s)` | `p = 0` in `T`; `T = ℤ_p`, `x` trivial mod `p` with `p·x = 0`; pushout without trivial points | `Rel = {(i(u), −(0, u))}`; `p·v` and `0` both weak logs of `0`, so `p·v = 0`, `v = 0`; `κ°(y)` dies mod `p` but `κ°(y) = vec°(w)` forces `q(y) = 0` | Checks hold | none |
| 2.2(c) fibre of `Γ` over `0` | `x = i(u)` | `H′(ρ)(y) − sp(f̃_ρ(i(ρu))) ∈ vec`, `sp(i(·)) = vec(0, ·)` by (S7), so `H′(ρ)y ∈ vec`, `y ∈ vec(M_Y(T))` by 1.1(d)(ii) | as stated | none |
| 2.2(d) Step 5 | arc at `p = 2` and odd `p` | `right∘w(y) = w(p·x) = p·w(x)`, `left∘w(y) = w(0) = 0`, `p·ℓ(δ w(y)) = 0`; `p` regular gives `w(x) = 0` | holds for every prime | none |
| 2.3(a) retract matrices | `X = Y`, `ι = r = id`; trace | `e = 1`, `I = J = 1`; `tr(e) = tr(IJ) = tr(JI) = 2n_X` | holds | none |
| 2.3(b) shell of a retract | `I = J = 1`; `eI` | `pr_s = id`, `H_X = H`; `eI = IJI = I` | holds | none |
| 2.3(c) model | rank 0, `A = Spec k`, `B = Spec R`, `j = r = id` | `H_m = 0`; `ker π = pR` gives 1.1(a); `ι = [j]`, `[r]∘ι = [r∘j] = [id]` | holds | none |
| 3.4(a) `C` | `g = p·id`; isomorphism `g` | `C = p·1`, `ρ(p·1) = 0` = tangent of `p·id`; `C(g⁻¹)C(g) = C(id) = 1` | holds | none |
| 3.4(b) shapes | `n = 1`, `Tan V = b = 1`, `a = M = 0` | `Φ ≡ [[0,0],[b,M]]`, `V ≡ [[Tan V,0],[a,0]]`: `VΦ ≡ 0`, `ΦV ≡ [[0,0],[1,0]] ≠ 0` | shapes alone do not give `ΦV ≡ 0`, as the Check says | none |
| 3.4(b)(i) | arrows `Ver_s∘Fr_s`, `Fr_s∘Ver_s` | components `p·id`; `L = p·1`; `VΦ = L(Ver)L(Fr) = p`, `ΦV = p` | holds | none |
| 3.4(c) `pδ` qualifies, `δ` need not | `T = GW`, `s = id`, `δ = T d/dT` | `j(a + pδ(a)ε) = j(a)`; `δ(T) = T ∉ pGW`, so `(1 + εδ)(T) − c(T) = Tε ≠ 0` mod `p` | Check holds | none |
| 3.4(c)(iii) `∇ = δ + G` | constant basis vector `e_i`; `v ↦ pv` | `∇(e_i) = Ge_i`; `∇(pv) = p∇(v)` as `δ(p) = 0` | holds | none |
| 3.4(d)(i)–(iii), (vii), (x) | general | `Φ(V·Dv/p) = Dv`; `Φv = Du′ = ΦPu′`; `ΦV = DE = ΦPE`; `Φ(Dv − Pσv) = ΦDv − Dσv`; `Φ∇(dq) = Φθ(q) − pσθ(q) = Φ(θ(q) − Vσθ(q))` | hold | none |
| 3.4(d) `P ≠ Φ⁻¹` | `n ≥ 1`, `T ≠ 0` weakly complete | first block of `Φ` ≡ 0 mod `p`, so `det Φ ∈ pT ⊆ Jac`, not a unit; `T = 0` excluded | Check holds | none |
| 3.4(d) display laws | `F = Vσ`, `F₁(Dx) = Pσx` | `F(Dx) = PEDσx = p·F₁(Dx)`; `F₁(pa·x) = PEσ(a)σx = σ(a)F(x)`; `F(x₁,0) + F₁(0,x₂) = Pσx`; `ΦF₁(Dx) = σ(Dx)` | display over `F_σ`; `P` = `Ψ`; `Φ` = `V♯`, `V` = `F♯` | none |
| 3.4(d) `p = 2` Check | `D_R` over `ℤ_2`, `ℤ/4`, `𝔽_2`; `F_σ` over `ℤ_2` | ghost of `2 − [4]`: `2 − 4^(2ⁿ)` = `−2, −14, −254`; `4R = 0` gives `[4] = 0`; `σ(2a) = 2σ_div(2a)` | true as bounded | name `D_R` (C02) |
| 3.4(d) normal decomposition | `n = 1` | `D·M = pT × T`, `E·M = T × pT` | swap differs | none |
| 3.4(e) three-term complex | composite at `x`; `n = 0` | `∇(Dx − Pσx) − ∇(Dx) + PEσ∇(Dx) = −∇(Pσx) + Vσ∇(Dx) = 0` by (L7); `Q(s) = 0` at good test rings | holds | none |
| 3.4(f) package of an initial shell | (M3) from (d)(xi) | (d)(xi) has no `δσ = pσδ`; (M3) assumes it | law weaker than the theorem, consistent | none |
| 3.4(g) (C4) direction; `p` not prime | `T = ℤ_p`, `S = 𝔽_p`, `σ = id`; `p = 4` | `r_y = Frob∘r_x = r_x`, `y = x`; no model at `p = 4`, empty comparison | consistent | none |
| 3.4(h) (C1) | `f = id` | `C(id) = L([id]) = L(id) = 1` | holds | none |
| 3.6(a)–(e) transport | `U = u·1`; rescaled shell over `GW`, `U = (1 + pT)·1`, `p = 2` | `G′ = G − u⁻¹δ(u)`, `∇′(ue_i) = uGe_i`; `V′Φ′ = UVσ(U)⁻¹σ(U)ΦU⁻¹ = p`; `WE = Eσ(U)⁻¹`, `P′E = V′`; swapped `V′Φ″ = 2(1 + 2T)²/(1 + 2T²)² ≠ 2` | holds; Check discriminates | none |
| 3.6 last Check | rank-0 model, `R[1/p]` | `R ≠ 0`, `1 − p·(1/p) = 0` not a unit, so not weakly complete; `Q = 0`, `Q′ = ℤ/2` | holds | none |
| 3.7(a) | `n = 1`, `C = [[a, b], [c, d]]` | `D⁻¹CD = [[a, b/p], [pc, d]]`; `Φ_Y P_Y σ(D⁻¹CD) = Dσ(D⁻¹CD) = σ(C)D = Φ_Y C P_X`; `CF(x) = F(Cx)`, `CF₁(Dx) = F₁(CDx)` | morphism of displays | none |
| 3.7(b) | `φ = id`; strictness | `φ(σ_div(pa)) = φσ(a) = σ′φ(a) = σ′_div(φ(pa))`; `Ψ′` has matrix `φ(P)`, equal to `P` at `φ = id` | holds | wording |
| Layer 3 Example | `p = 3`, `P = [[0,1],[1,0]]`, `σ = id` | `D(1,1) = (3,1)`, `F₁(3,1) = P(1,1) = (1,1)`, `P(3,1) = (1,3)` | `P` is not `F₁` | none |
| Zero ring | `T = 0` | test ring; `M(0) = 0`; every statement trivial | no failure | none |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 Bases, arrows, shells, responses, initial shells and the group Q, (a)–(g), with (S1)–(S13), (R1)–(R4) | 1.1(a)–(g) | reworded; (f) in the filed general form (any ring, surjection with kernel in the Jacobson radical), its route now also naming Tau Ceti `Matrix.isUnit_det_one_add_smul` for a reduction; statuses as filed |
| §2 The lifted case, (a)–(d) | 2.2(a)–(d) | reworded; Steps 1–5 kept; statuses as filed (definition; T2) |
| §3 Retracts, and the initial shell of a model, (a)–(c) | 2.3(a)–(c) | reworded; filed `P_s` written `pr_s`; statuses as filed ((c) T1 given the class of weak universality) |
| §4 Frobenius, Verschiebung and connection; the package; the class of crystal theories, (a)–(i), with (L1)–(L7), (D1)–(D4), (M1)–(M3), (N), (C1)–(C4) and the three-term complex | 3.4(a)–(i) | reworded; headline (g), (h) as filed; the frame form of (d) as filed, with Lau14 and FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §0.8 added |
| Why it matters: end goal | Summary, first two sentences | reworded |
| Not in this entry | Scope and ownership, "Not in this part" | same |

Filed citations followed to the suppliers' ids by the family's short form (Part I `§3(b)` is
CrystalsAndSyntomicWindows §2.3(b), Part III `§4(c)` is CrystalsAndSyntomicWindowsPartIII §4.4(c),
AbelianDualityAndLiftingPartII `§1(a)` is §1.1(a), `§5(e)` is §3.5(e)), as the package did; no cited
name was re-pointed. No filed statement was corrected by a repair (no `corrected:` row in the
package's reports). NOT CARRIED: none.

## Beyond the filed text

- Sections 1.5 (uniqueness of initial shells on one base), 3.6 (transport of the crystal) and 3.7
  (functoriality and base change of the display), with their Checks, as in the accepted package.
- Citations added in the package: Lau14; FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.8, 0.9,
  0.12; Tau Ceti `TauCeti.DisplayFrame.*`, `TauCeti.NormalPair`, `Submodule.NormalDecomposition`.
- Added in this port: Tau Ceti `Matrix.isUnit_det_one_add_smul` in the route of 1.1(f)(i), on the 1.1
  *Needs:* line, in Scope and in `### From Tau Ceti`; the signed CrystalsAndSyntomicWindowsPartIII ids
  on the *Needs:* lines of 2.2, 2.3 and 3.4.

## Doubts about the filed text

- None. The filed statuses rest on the OpenAI formal library (OAI26lib), which the package and its
  reviews read as text; nothing of it was built, here or earlier.

## Other notes

- `metadata.toml`: `topic = "math.AG"`, `core = true` (arithmetic geometry, a core area), the form of
  the folders on main.
- Untrusted text: nothing read in the suppliers, reports or sources asked for any action outside this
  job.


Pull request: #9807 (roadmap/crystals-and-syntomic-windows-part-iv at c26df87)
