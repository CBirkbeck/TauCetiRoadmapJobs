# PORT-CrystalsAndSyntomicWindowsPartVII

- Branch: `roadmap/crystals-and-syntomic-windows-part-vii`, from `a2ac4aa` (main `ece7efb` plus the
  worker's supplier-addition commit, which puts the package's unit into
  `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md` as §2.11).
- Head commit: `55cb24f` "CrystalsAndSyntomicWindowsPartVII: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/CrystalsAndSyntomicWindowsPartVII/{README.md,Suggested.lean,metadata.toml}`.
  The port changed nothing outside this folder.

## Build

`lake build TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVII.Suggested`:

```text
warning: TauCetiRoadmap/CrystalsAndSyntomicWindowsPartVII/Suggested.lean:92:8: declaration uses `sorry`
Build completed successfully (5982 jobs).
```

There is 1 warning, the intended `sorry` of `level_lang`.

## Gate

```text
gate CrystalsAndSyntomicWindowsPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The dependency check (`gate --depcheck … --movable`):

```text
depcheck: 164 roadmaps, 1111 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

The section check (`gate --sections … --base origin/main`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); AbelianDualityAndLifting (#9810 at f3fbafb); CrystalsAndSyntomicWindows (#9840 at fb184d9); NeronModelsAndHeights (#9780 at 5ba7b08); CrystalsAndSyntomicWindowsPartVI (#9837 at bf1adea); CrystalsAndSyntomicWindowsPartIII (#9802 at a0af173); CrystalsAndSyntomicWindowsPartIV (#9807 at 50f0c0d)
sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The final gate run read CrystalsAndSyntomicWindows at its newer head `6a693d6` and still had
`section-check=0`.

## Draft pull request body

The finiteness of the Tate–Shafarevich group and the rank and leading-coefficient formula of Birch and
Swinnerton-Dyer for abelian varieties over global function fields are stated in
DivisorClassesOnSurfacesOverFiniteFields given named inputs. One of those inputs says that the formula
follows once one primary part of `Ш` is finite. At the characteristic, its formal proof compares a
geometric Selmer complex modulo `pⁿ` with a square of finite window groups (the syntomic window
comparison of CrystalsAndSyntomicWindowsPartVI). That comparison assumes a tail hypothesis on the local
conditions at the two ends of the punctured line. This seventh part of CrystalsAndSyntomicWindows proves
the tail hypothesis for the deep conditions of a family, and FunctionFieldLeadingTermsPartIII and
FunctionFieldLeadingTermsPartIV join the two.

Over `ℙ¹_(𝔽_p)` and its torus, the roadmap does the following:
- it identifies the completed local rings at the ends `0` and `∞` with `𝔽_p[[X]]` in the chart
  coordinate;
- it builds the pair ring `R[ω]/(ω² − wω)` and the matching relation (a path form of "`x` is the
  exponential of `w·t` modulo `w²`");
- on the tangent module of a Néron model at an end it defines grids, gaps and congruence cells;
- it defines disks with their residue signals, and the deep Selmer condition `deep_b(j)` of a family.

Its general results are these. Complete filtrations of abelian groups have cofinality, image and
extension lemmas. Smooth lifting holds along complete surjections of local rings, and so does
first-order realisation. Over `k[[u]]` with gap `γ` and `j > 3γ`, the congruence cell of depth `j` lies
between the points trivial modulo `u^(j+γ)` and modulo `u^(j−γ)`, is complete, and integers invertible
in `k` act on it bijectively. Disks have Frobenius descent and Lang's theorem. Lang's theorem and
Frobenius descent also hold on the congruence levels of any smooth separated commutative group of finite
type over `K[[u]]`, `K` finite.

The construction at an end has five parts: the sea and fleet probes; tubes and lifts with prescribed
first-order part; bands and their estimates; accurate, eventually faithful and coherent trays; and
collar groups with their exactness. Its headline is that there is a constant `C` with
`Tail(c, deep_b(j), n, j)` for all `n > 0` and `j ≥ C·n`, for every family, every universal vector
extension, every model over the weak completion of `ℤ[T, T⁻¹]` and every package of the model. The same
holds for every admissible choice of gaps.

The roadmap adds §2.11 to NeronModelsAndSemistableAbelianVarieties: the congruence filtration of a smooth
separated group scheme that need not be affine, over a local noetherian ring complete for a nonunit `w`.
The section gives:
- surjective reductions;
- completeness;
- quotients `G_j/G_(j+i) ≅ Lie(G) ⊗ (w^j)/(w^(j+i))` for `1 ≤ i ≤ j`, natural along local
  homomorphisms;
- bijectivity of invertible integers on `G_1`.

`Suggested.lean` states Lang's theorem on congruence levels on Mathlib's group objects of
`Over (Spec K[[u]])`. Its docstring explains why the deep tails, Lang on disks and the cell–level
sandwich are not statable at the pins.

## Roadmaps this one depends on that are still pull requests

- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (§1.1)
- AbelianDualityAndLifting (Conventions, §1.1)
- NeronModelsAndHeights (§§1.1, 2.2, and the Lie-bundle section it adds to Layer 1 of
  NeronModelsAndSemistableAbelianVarieties, §1.13 at its head)
- CrystalsAndSyntomicWindows (§§1.1, 1.2, 2.3)
- CrystalsAndSyntomicWindowsPartIII (§2.2)
- CrystalsAndSyntomicWindowsPartIV (§3.4)
- CrystalsAndSyntomicWindowsPartVI (§§1.1, 2.2, 2.3, 3.6, 3.7)
- AbelianDualityAndLiftingPartII (§§1.1, 1.2, 3.5) is not a pull request yet. It is an accepted board
  design (`packages/AbelianDualityAndLiftingPartII/design/README.md`), earlier in the merge order. Its
  sections 1.1(a), 1.2(c) and 3.5(e) exist there and state what is used.
- Named in prose only, not on any needs line: DivisorClassesOnSurfacesOverFiniteFieldsPartII (§1.1,
  Conventions) and DivisorClassesOnSurfacesOverFiniteFields (the end goal).

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the acceptance-test form, so it is ported byte for
byte:
- three native definitions with real bodies (`pointOver`, `transport`, `congruenceLevel`) and the one
  headline statable at the pins, `level_lang` (2.8(a));
- imports of five individual Mathlib modules, no Tau Ceti import, no `set_option`, no sorry'd data.

I put `#check @pointOver`, `#check @transport`, `#check @congruenceLevel` and `#check @level_lang` in one
scratch file and elaborated it once against the built module. Every elaborated type carries all its
binders. `level_lang` keeps all of the following, which matches the README statement of 2.8(a)
(smoothness and quasi-compactness together give finite type):
- `Fact p.Prime`, `Finite K`, `CharP K p` and `Nat.card K = p ^ e`;
- `IsAlgClosed k` and `Algebra K k`;
- `0 < d` and `e ∣ d`;
- the coefficient law of `τ`;
- `GrpObj`, `IsCommMonObj`, `Smooth`, `IsSeparated` and `QuasiCompact` on `G`;
- `1 ≤ j`.

Nothing changed.

I also checked the instance behind `τ : PowerSeries k →ₐ[PowerSeries K] PowerSeries k`. At the pin it
is Mathlib's `PowerSeries.algebraPowerSeries`, defined as `PowerSeries.map (algebraMap K k)`. So the
algebra structure is the coefficientwise inclusion the README describes. The law
`τ(f)_n^(p^d) = f_n` determines `τ`, because `x ↦ x^(p^d)` is injective on a field.

## Supplier replacements and duplication removals

- **Supplier replacements.** The package cited its supplier addition on the needs lines by layer and
  title ("NeronModelsAndSemistableAbelianVarieties Layer 2 (its section on the congruence filtration of
  a smooth group scheme)"). Those citations now read `NeronModelsAndSemistableAbelianVarieties §2.11`,
  the id the unit has on this branch. This touches the needs lines of 2.2 and 2.8 and two sentences of
  the Layer 2 Dependencies. The Conventions sentence on how additions are cited was rewritten to match.
- **Lie-bundle section kept by layer and title.** The section NeronModelsAndHeights adds to Layer 1 of
  NeronModelsAndSemistableAbelianVarieties is still cited by that layer and its title. Its id §1.13
  exists only at the NeronModelsAndHeights head, so citing it by id would make the section check read
  main's NeronModelsAndSemistableAbelianVarieties, which lacks it.
- **Duplication removals: none.**
  - I searched by object across main and the open roadmap pull requests (`roadmaps grep`). Queries:
    congruence filtration, Frobenius descent, fast filter, joint families, pair ring, congruence cell,
    Lang on congruence levels, "complete from", non-affine smooth group schemes. I opened every hit
    that could be the same object: CompletedCohomologyPartII §5.6, ClassicalArithmeticCompletion near
    line 16507, GrossZagierAndArithmeticHeights §7.45, GlobalGaloisDeformationsPartII §3.5,
    LogicAndDefinabilityInNumberTheory §1.1, ComplexCurveModuli near line 636. None states an object
    of this roadmap.
  - The overlaps tool lists no shared roadmap, no dropped id, no second copy and no second adder of
    §2.11.
  - The comparison sections the README already lists (AlgebraicCurves §5.7, ReductiveGroupsPartII
    §§RG2.0.3 and RG2.3.7, HeightsRationalPointsAndObstructions §§1.15a–b,
    NeronModelsAndSemistableAbelianVarieties §2.6, Tau Ceti's `TauCeti.HopfAlgebra.congruenceQuotientEquiv`
    and `TauCeti.GroupScheme.surjective_langMap`) differ in generality, as the README says.
- **Ownership against open pull requests.** Checked against the files of the 167 listed checkouts. One
  second owner exists: FunctionFieldLeadingTerms §1.27 ("Families over windows", head `6edec2e`)
  states the same notion and theorem as this roadmap's 1.10. FunctionFieldLeadingTerms is later in the
  merge order, so this roadmap is the owner, and FunctionFieldLeadingTerms should cite 1.10. That change
  belongs to that roadmap. The README's Scope already says which way the citation runs.
- **Citations checked at the current heads.** Every cited clause was opened at its supplier's head:
  - CrystalsAndSyntomicWindows §1.1(a), (c), (f)(ii), (g)–(l), §1.2(a) and §2.3(g), at `6a693d6`.
    The move from `fb184d9` only rewrites the route of §2.3(g); the tangent-basis definition is
    unchanged.
  - CrystalsAndSyntomicWindowsPartVI §1.1(g), §2.2(a), (f), §2.3(a), (c), the openings of §3.6 and
    §3.7, §3.7(a) and (e).
  - CrystalsAndSyntomicWindowsPartIII §2.2(a), (c); CrystalsAndSyntomicWindowsPartIV §3.4(e),
    including (L4), (L5) and (N).
  - AbelianDualityAndLifting, its Conventions and §1.1(a3), (b), (g).
  - NeronModelsAndHeights §1.1(a), (b) and §2.2(a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII
    §1.1(a)–(c).
  - AbelianDualityAndLiftingPartII §1.1(a), §1.2(c) and §3.5(e), in its accepted design.

  All exist and state what is used. I also grepped the pins for every Tau Ceti and Mathlib declaration
  the README names. All exist; `TauCeti.FunctorOfPoints.tangentSpace.baseChangeSemilinearMap` is in
  `TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/BaseChange.lean`.

## Other edits

- **Conventions, "Routes and statuses".** The package said 2.8, 3.9, the uniqueness clause of 1.1(c)
  and NeronModelsAndSemistableAbelianVarieties §2.11 "are written here". Now that §2.11 lives in the
  supplier, this reads as a claim about another folder. It now says these "have no such declaration,
  and their statements and routes are this roadmap's own".
- **3.5(b), third Check (reviewer fix).** The Check said "`σ` doubles orders only for `p = 2`". That is
  false at order `0`, where `σ(u⁰) = u⁰` doubles the order for every `p`. It now says "for `j > 0`".
- The README was already in the required order (Summary, How to read the build, Conventions, Layers,
  Downstream consumers, Scope and ownership, Exact supplier contracts, References), so nothing was
  reordered. `metadata.toml` is `topic = "math.AG"`, `core = true`: the roadmap builds algebraic
  geometry and function-field arithmetic.
- The accepted review (`REV-PKG-CrystalsAndSyntomicWindowsPartVII~3`) has no findings, small
  corrections or format notes, so there were no non-blocking remarks to apply.

## Unresolved

1. **AbelianDualityAndLiftingPartII ids are unsigned.** On the needs lines of 3.4 and 3.7 and in the
   Layer 3 Dependencies they are written without `§` (`AbelianDualityAndLiftingPartII 1.1`), and the
   Conventions state this exception. I tried signing them: the section check then reports five
   blocking lines, for example
   `UNRESOLVED: …README.md:975: AbelianDualityAndLiftingPartII §1.1: no roadmap has that name`.
   That roadmap is neither on main nor an open pull request. So I restored the package's form. When
   AbelianDualityAndLiftingPartII opens as a pull request, sign the ids and drop the exception.
2. **FunctionFieldLeadingTerms §1.27 duplicates 1.10** (see above). The repair belongs to
   FunctionFieldLeadingTerms.
3. **§1.13 is cited by layer and title.** Once NeronModelsAndHeights merges, cite the Lie-bundle section
   as NeronModelsAndSemistableAbelianVarieties §1.13.
4. **§2.11 skips §2.10.** The addition takes §2.11 because NeronModelsAndHeights adds §2.10 to the same
   layer at its head. The two pull requests touch adjacent places in Layer 2 of
   NeronModelsAndSemistableAbelianVarieties: whichever merges second needs a rebase, and its ids do not
   collide.

## Adversarial pass (computed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: `φ = a⁻¹` | `p = 2`, `α³ = α + 1` in `𝔽_8` | `a(α) = α²`; `φ(α) = α⁴ = α² + α`; `a(α² + α) = α⁴ + α² = α` | consistent | none |
| Conventions: `ι_∞` | `T + T⁻²` | `ι_∞(T + T⁻²) = T⁻¹ + T²` | consistent with NeronModelsAndHeights §1.1(a) | none |
| 1.1(b) bijectivity criterion | `t ↦ X` and `t ↦ X²` on `k[[t]]` | first bijective; second has image the series in `X²`, so `X` is not hit, though it is local and onto on constants | the hypothesis "takes the value `X`" is needed | none |
| 1.1(d), 1.1(e) jointness of `(start, stop)` | `R = ℤ/4`, `w = 2` | `start(2ω) = 0`, `stop(2ω) = 2·2 = 0`, `2ω ≠ 0` | needs `w` regular, as stated | none |
| 1.1(e) `tangent_g` a ring map | product of `x + yω`, `x′ + y′ω` | `ω`-part `xy′ + x′y + wyy′` maps to `g(xy′ + x′y)` as `g(w) = 0` | holds | none |
| 1.1(e) matching on `𝔾_a`, `𝔾_m` | general `w`; `w = 0`; `w` a unit | `𝔾_a`: `x ∈ wt + w²R`; `𝔾_m`: `x ≡ 1 + wt (w²)`; `w = 0`: `x = 0`, any `t`; unit `w`: all pairs | Checks agree | none |
| 1.1(f) cells of `e = u⁻¹` on `𝔾_a` | `γ = 1`, `j = 0,…,5` | `cell_1(j) = u^(j+1)O + u^(2j−2)O` (for `j ≥ 1`): `O, O, u²O, u⁴O, u⁵O, u⁶O`; gap `1` (not `0`: `u⁰·1` has coordinate `u⁻¹`) | Check correct | none |
| 2.2(a) completeness | `3ⁿℤ`, `3ⁿℤ_3` | partial sums `(3ⁿ − 1)/2` tend to `−1/2 ∉ ℤ`, `∈ ℤ_3` | Check correct | none |
| 2.2(a) (onto) graded hypothesis | `×3` on `ℤ_3` | graded map `0`; `1 ≠ 3x` | hypothesis needed | none |
| 2.2(a) (extension) additivity | the shell-preserving non-additive bijection `ℝ[[t]] → ℝ[t]` | `f(F(n)) = G(n)`, `g(G(n)) = 0`; limit of `Σ_{r<n} tʳ` would be a polynomial with all coefficients `1` | additivity needed | none |
| 2.2(b) `Pair(w)` local | `R` local, `w ∈ 𝔪` | `Pair(w)/𝔪 = κ[ω]/(ω²)`, local | holds | none |
| 2.2(b) domain hypothesis | `k[s, t]_(s,t)/(st)`, `w = a = s` | `0 − s·t = 0`, so `0` matches `t`; `0 ∈ U(s²)`; `t ≠ 0` in `R/s` | hypothesis needed | none |
| 2.2(c) completeness | `x² = 1 + t` over `𝔽_p[t]_(t)`, `p` odd | étale (`2x` a unit); `1 + t` has a simple zero at `t = −1`, not a square | completeness needed | none |
| 2.2(d) completeness (no noetherian) | general local `R`, `w`-complete | compatible values in `R/wⁿ` have limits in `R`; glue by 1.1(d)(ii) | holds as stated | none |
| 2.2(f) sandwich and levels | `γ = 1`, `j = 4`; `𝔾_m` in char `p` | `u⁵O ⊆ cell_1(4) = u⁵O ⊆ u³O`; `(1 + u^l y)^p = 1 + u^(pl) y^p ∈ level(2l)` | holds | none |
| 2.2(f) bijectivity on cells | `(n : k) ≠ 0` | `n·residue(a) = 0 ⇒ residue(a) = 0`, iterate to separatedness | holds; `𝔾_a` with `(n : k) = 0` gives `n·x = 0` | none |
| 2.3(a) | `𝔽_4` | `φ(α) = α² = α + 1 ≠ α` | holds | none |
| 2.3(e) on the arithmetic path | nonempty `I`, `𝔽_p((T))` | `φ = id`, so `x − φ^d x = 0` misses a nonzero disk point | negative control correct | none |
| 2.8(a) graded piece | `𝔾_m`, `j ≥ 1` | `(1 + u^j z)/(1 + u^j φ^d z) ≡ 1 + u^j(z − φ^d z)` mod `u^(2j)`; `y^(p^d) − y = c` has degree `p^d ≥ 2` | onto `k` | none |
| 2.8(a) boundaries | `ℤ/2`, `j = 0`; `d = 0`; `K = 𝔽_4`, `d = 1` | image `{0}` in `ℤ/2`; image `0` misses `u`; `φ(α) = α² ≠ α` | `j ≥ 1`, `d ≥ 1`, `e ∣ d` needed | none |
| 2.8 naturality Check | `𝔾_a/𝔽_2[[u]]`, rescale by `α ∈ 𝔽_4` | `z ↦ α·φ(α⁻¹z) = α²φ(z)` (as `α⁻¹ = α²`, `φ(α²) = α`); at `z = 1`, `α² ≠ 1` | unmarked isomorphism insufficient | none |
| `level_lang` (Lean) | algebra instance; identity transport; zero and unit ideals | `algebraMap = PowerSeries.map (algebraMap K k)`; `x / transport id x = 1`; level at `⊥` is `{1}`, at `⊤` all points | native carriers behave | none |
| 3.4(c) fast filter | `n ≤ j`; `2ⁿ ≤ j` | `C = 1` works; for `C = 10`, `n = 6`: `2⁶ = 64 > 60` | Check correct | none |
| 3.4(d) tube operators | `σ(ω) = w^(p−1)ω`, `δ(ω) = λω` | both sides of `σ(ω²) = σ(wω)` are `w^(2p−1)ω`; both sides of `δ(ω²) = δ(wω)` are `2λwω`; `(x + yω)^p ≡ x^p + w^(p−1)y^pω` | Frobenius lift and relation hold | none |
| 3.5(b) third estimate | `j = 5, 16, 17, 18, 19` | `2⌊3j/4⌋ = 6, 24, 24, 26, 28` against `j + 1 + ⌊j/4⌋ = 7, 21, 22, 23, 24`; holds for every `j ≥ 10` | eventual, as stated | none |
| 3.5(b) correction | `p = 3`, `W_2` | `3r = 0 ⇒ r ∈ 3W_2 ↦ 0 ∈ W_1`; in `W_1`, `3·1 = 0`, `1 ≠ 0` | precision drop needed | none |
| 3.5(b) Check on `σ` and orders | `u⁰`, `u^j` with `j > 0` | `σ(u⁰) = u⁰`, order `0 = 2·0` for every `p`; `σ(u^j) = u^(pj)` | the Check failed at order `0` | reworded to `j > 0` |
| 3.6(a) `key` | `p = 3`, `n = 2`, `D = diag(3, 1)`, `z = (3, 1)` | digit of `3` is `0`, `z = D(1, 1)`; with `diag(1, 3)`, `3y ≡ 1 (9)` is impossible | Check correct | none |
| 3.7(d) (Lang) | general | `f^d(x + i(w)) = x + i(z) + i(α^d w) = x + i(w)` as `w − α^d w = z` | holds | none |
| 3.7(d) (Extension) | general; shear on `ℤ²` | `f^(d·r·N)(x′) − x′ = N·Σ_{i<r} f^(di)(e) = 0`; shear: `f^d(1, 0) = (1, d)` | `N` needed | none |
| 3.9 gaps | lattice `u⁻¹O ⊕ u²O` | `u^γO² ⊆ L` needs `γ ≥ 2`; `u^γL ⊆ O²` needs `γ ≥ 1`; gaps are the `γ ≥ 2`, the same for the arithmetic and geometric grids | Check correct | none |
| 3.7(e), 1.10 | zero family | every group `0`; `a_η = η_w`, `a_U ∘ a_η = j ∘ η_w = η` | degenerate case fits | none |

The routes of 2.2(a) (cofinal), 2.2(d), 2.8(a) and 3.7(d) were re-derived step by step. The supplier
unit §2.11 was reviewed in the package rounds and is not changed by the port.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope, statuses, "Owned elsewhere", Conventions | Summary, Conventions, 1.10, Scope and ownership, Exact supplier contracts | reworded, as in the package. TransferToTheTorus §1(a) (families over a window) moved down to 1.10. NeronModelsAndHeights (A3) followed to the Lie-bundle section it adds to NeronModelsAndSemistableAbelianVarieties Layer 1. The port rewrote the Conventions sentence on citing additions |
| §1(a)–(h), with the addition in its Needs | 1.1(a)–(h), 1.10; NeronModelsAndSemistableAbelianVarieties §2.11 | reworded; corrected: RT-CrystalsAndSyntomicWindowsPartVII~1b/F01 (the family of §1(g) as a dual pair of projective abelian schemes). The addition's clauses (i)–(iv) are as filed. The port changes only the citation of the addition, now by its id §2.11 |
| §2(a)–(f) | 2.2(a)–(f) | reworded; corrected: F01 ((extension): `f` injective and additive, `g` additive). The port changes the needs line's citation of the addition to §2.11 |
| §3(a)–(e) | 2.3(a)–(e) | reworded; remark on Lang's theorem kept; untouched by the port |
| §4(a)–(f) | 3.4(a)–(f) | reworded; untouched by the port |
| §5(a)–(b) | 3.5(a)–(b) | reworded; corrected: F04 (lower bounds for orders add under products). The port rewords one added Check of (b), which is not a filed statement |
| §6(a)–(e) | 3.6(a)–(e) | reworded; untouched by the port |
| §7(a)–(e) | 3.7(a)–(e) | reworded; corrected: F06 (the Lang correction through `i`). The headline and its status are carried as filed; untouched by the port |
| Why it matters (end goal) | first two sentences of the Summary; draft pull request body | reworded in the README's own words: the BSD end goal in DivisorClassesOnSurfacesOverFiniteFields, through CrystalsAndSyntomicWindowsPartVI and FunctionFieldLeadingTermsPartIII/IV |

The statuses are carried as filed: T1/T2 per section, and the closed-term status of 1.1–3.7, of the
deep-tails instance in particular.

## Beyond the filed text

From the package, unchanged by the port:
- 1.10 as a section of this roadmap, with uniqueness of `a_η`, `d_η`;
- the uniqueness clause of 1.1(c);
- 2.8, Lang and Frobenius descent on congruence levels over `K[[u]]`;
- 3.9, the tails for every admissible slack;
- clause (v) of NeronModelsAndSemistableAbelianVarieties §2.11 (naturality);
- `level_lang` with `pointOver`, `transport` and `congruenceLevel`;
- the Checks and the library comparisons.

Added by the port: the two Conventions sentences, and the `j > 0` precision in the third Check of
3.5(b).

## Doubts about the filed text

- I did not open the formal library OAI26lib, at commit `25d68c0`, in this port. The filed status of
  1.1–3.7 rests on it: a declaration with a closed term in that development, and the deep-tails instance
  `Depth.TailPackage.functionBSD`. The package reviews read the named files as text at that commit, and
  nothing was built. The status stays as filed.
- No filed statement is believed false.

## Suspicious text

None found.


Pull request: #9849 (roadmap/crystals-and-syntomic-windows-part-vii at 55cb24f)
