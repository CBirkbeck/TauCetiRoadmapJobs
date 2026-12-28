# PKG-AbelianDualityOnTori

Package of the accepted design of AbelianDualityOnTori (review `REV-DESIGN-AbelianDualityOnTori~2`,
accepted, 0 findings, five small corrections C01–C05 and two notes N01–N02).

Files written: `packages/AbelianDualityOnTori/README.md`, `Suggested.lean`, `metadata.toml`
(`topic = "math.AG"`, `core = true`, as the family's ADL, CSW and NMAH packages), `additions.json`, four
units under `additions/`, this report; `sources.toml` updated (`cited_for` of MilneADT and Stacks).
`design/plan.json` is unchanged: no `gaps` entry turned out to be stated already.

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| The assembly lemma: a pairing `d : X → Hom(Y, ℚ/ℤ)` with `Y` finitely generated and `Lock(d, d, ℓ, ℓ)` at every prime `ℓ` splits | 2.6 (d) | stated: `TauCetiRoadmap.AbelianDualityOnTori.splits_of_forall_prime_lock`, with the definitions `Splits` and `Lock` |
| The calibrated trace: for every `p` and every proof `h` of goodness, a trace calibrated for `h` exists, and calibrated traces are rich | 3.11 (d), (e) | not statable: needs `C(F)` of a pocket, the compact frame of a commutative group with `cup_n` and its end classes (CrystalsAndSyntomicWindowsPartVI §1.1), none at the pins |
| The step away from the characteristic: lock at `ℓ ≠ p`, and the conditional test at `ℓ` | 3.12 (d) | not statable: the same carriers, plus biextensions by `𝔾_m` with row extensions (AbelianDualityAndLifting §3.6) and the abelian étale sheaf of points of a commutative group scheme (DIV-III §1.2); the pins have that sheaf only for `𝔾_m` and `μ_n` |
| The comparison `H^i(C(F)) ≅ H^i_c(U_p, F_U)` and the top class | 1.13, 2.14 | not statable: `C(F)` and étale `RΓ_c` (EtaleCohomologyFoundations §F.2.5) are not at the pins |
| The tame class (every abelian scheme over `U_p`, and `𝔾_m`, tame for `n` prime to `p`) | 1.3 (d), (e) | not statable without an ad hoc encoding: needs the abelian sheaf of points `A_s` over every `s : X → U_p` with its stalks and pull-back maps (DIV-III §1.2), not at the pins |

The duality class (3.9 (e)) is a definition, proved in AbelianDualityOnToriPartII; it needs the same
carriers as the calibrated trace. The module docstring says all of this.

## The review's notes, applied

- **C01 (3.12 (c) wider than filed).** Applied. (c) now assumes "the extension criteria and the isogeny
  class in the formal library's forms"; the paragraph on the criteria states them over `Spec k`, `k` a
  commutative ring with `Spec k` locally noetherian, as filed. It adds that AbelianDualityAndLifting
  §3.6 (e), which is stated over every scheme, has this form as its case `S = Spec k`, and that the route
  uses the criteria and (étale multiplication) only over the affine noetherian `U_p`. The Conventions
  bullet on named statements says the same.
- **C02 (Needs of 1.3 and 3.11).** Applied in the README: 1.3 needs §§1.1 and 1.2, and 3.11 needs
  §§3.9 and 3.10, on their lines of needs and in the Dependencies. Not applied to `plan.json`, which
  this lane may change only to remove an entry already stated elsewhere. The section check finds no
  cycle.
- **C03 (which route 3.11 (e) rests on).** Applied, by the first option. 3.11 (e) is now the case
  `U = U_p` of ArithmeticGaloisDuality §R02.4.10, read through the dictionary, which is written out as
  the route of (e). Its line of needs cites that section by layer and title, and the Dependencies by
  id. The direct route of (e) (Hochschild–Serre, Stacks 0DV3) now sits inside the unit §R02.4.10. So
  the plan's `neededBy` (3.11c, 3.11e) is now true. The route of (c) stays the formal library's route.
- **C04 (Hochschild–Serre for the complex `𝔾_m/n`).** Applied in the unit §R02.4.10 (a). The sheaf
  statement is applied to the two torsion cohomology sheaves of `n : 𝔾_m → 𝔾_m`, the kernel and the
  cokernel, and assembled by the five lemma.
- **C05 (module clause of §F.0.A3).** Applied: for a noetherian ring `Λ`, "finitely generated stalks"
  gives "locally constant of finite type", as in Stacks Lemma 59.75.6 (Tag 0GKC; Stacks extraction
  lines 6249–6255).
- **N01 (consumer sentences inside the units).** Applied: the units say nothing about this roadmap.
  The EtaleHomotopyTypes §3.8a remark is in the Status of 1.2; "existence only" stays in §R02.4.10 as a
  statement about that unit.
- **N02 (Check headings).** Applied: the heading "Calibration adds the orders at the two ends" (3.9), and
  1.5's last Check ends "the base need not be a field", with nothing after `Pic(ℤ) = 0`.

## Supplier additions

| slug | supplier, layer | id | file | why this id |
| --- | --- | --- | --- | --- |
| specialization-criterion | EtaleCohomologyFoundations, Layer EC.2 | F.0.A3 | `additions/specialization-criterion.md` | last unit F.0.A2 |
| compact-support-henselian-fibre | EtaleCohomologyFoundations, Layer EC.5 | F.9 | `additions/compact-support-henselian-fibre.md` | `additions.next_ids` after F.3a |
| open-curve-top-duality | ArithmeticGaloisDuality, Layer R02.4 | R02.4.9 | `additions/open-curve-top-duality.md` | last unit R02.4.8 |
| open-curve-gm-trace | ArithmeticGaloisDuality, Layer R02.4 | R02.4.10 | `additions/open-curve-gm-trace.md` | next after R02.4.9 |

- All ids were computed with the worker's `additions.next_ids` on content main `eb05099`.
- `additions.package_problems` returns `[]`. `additions.write_package` into a scratch shared clone of
  content at `eb05099` gave `problems []` and id map `{}`: every unit lands under its own id.
- Gating EtaleCohomologyFoundations and ArithmeticGaloisDuality in that clone gives 0 on every count,
  section-needs and section-check included. The only exception is `outside-folder=3`, which comes from
  this roadmap's folder sitting in the same clone; it is a simulation artifact.
- Each unit cites only sections of its own roadmap, SchemeAndStackFoundations, EtaleCohomologyFoundations
  (for the ArithmeticGaloisDuality units; it is earlier in the order) and pinned Tau Ceti declarations.
  It cites no section of GaloisActionOnEtaleCohomology (later than ArithmeticGaloisDuality in the
  order) and no section not on main.
- The sources the units cite are Milne ADT (II Prop 2.3 (d), Lemma 2.4, Prop 2.6, Thm 3.1, Cor 3.3) and
  Stacks (59.75, 59.75.3, 59.75.5, 59.75.6, 59.57.6), with locators this README also gives.
- **No `.lean` for the units.** Each supplier's `Suggested.lean` states only its headlines. The units'
  carriers are not at the pins: specialization maps of étale stalks, étale `RΓ_c`, and
  compact-support cohomology of `𝔾_m`.
- **Two adders of one id.** TwistedBundlesAndHermitianPencilsPartIV (open, #8224) adds another `F.9`, on
  another subject, to EtaleCohomologyFoundations. The second to merge renumbers its addition and its
  citations. The overlap report's lead "EtaleCohomologyFoundations §F.9: #8224 defines it … must merge
  first" comes from this collision. It is not a dependency.
- **Lines of needs.** The four units are cited by layer and title, for example
  "EtaleCohomologyFoundations Layer EC.2 (its section on specialization maps and finite locally
  constant sheaves)". Exact ids appear in Dependencies, routes, Status lines and contracts. Exact ids
  on lines of needs are UNRESOLVED against main until the units are applied. The full gate on the
  clone with the units applied gives `section-check=0`.

## Duplication sweep and removals

Each object was checked against the roadmaps on main, the open heads (`roadmaps grep`) and the pinned
libraries:

- the Stacks tags 0GJ7 and 0GKC, and specialization maps;
- `H³_c` statements, Artin–Verdier duality and Frobenius coinvariants;
- compact support through henselian local fields;
- the splitting and lock vocabulary;
- `IsLocallyConstantIn`, compact support and sheaves of points in Tau Ceti.

Results:

- **Removed and cited (Tau Ceti).** The kernel clause of 1.2 (b), "the kernel of a map of lisse sheaves
  is lisse", follows from Tau Ceti `CategoryTheory.Sheaf.IsLocallyConstantIn.kernel`
  (CategoryTheory/Sites/LocallyConstant/Module.lean:250). That lemma covers sheaves of `Λ`-modules,
  locally constant of finite type, `Λ` noetherian, on any site with `WEqualsLocallyBijective`. With
  `Λ = ℤ` its values are finitely generated, and finite as subgroups of finite stalks. The clause stays
  in its list as filed, with this citation in its route, and Scope lists it under "already in the
  library". Difference: Tau Ceti's lemma needs no noetherian hypothesis on `X`.
- **Replaced in the units.** The design's route for §R02.4.9 used ArithmeticGaloisDuality §R02.2.3a
  (`H¹` of a procyclic group, imported there from PadicPeriodRings §0.1). The units cite the pinned Tau
  Ceti `TauCeti.zHat.h1AddEquivCoinvariants` instead: `H¹(Ẑ, M)` is the coinvariants for discrete torsion
  `M`, Coinvariants/Basic.lean:458.
- **Not duplicated inside the package.** The direct route of 3.11 (e) and the unit §R02.4.10 had proved
  the same statement twice (C03). The route now lives in the unit only.
- **No gaps entry is stated elsewhere.** No roadmap on main or at an open head, and neither pinned
  library, states the specialization criterion, compact support as a fibre over the henselian local
  fields, top-degree étale duality on an open curve, or a trace on `H³_c(U, 𝔾_m)`. ArithmeticGaloisDuality
  has only the Galois forms (lines 3666, 5693–5702 of its README). So `plan.json` keeps its four
  entries.
- All other objects stay as in the accepted design: (RE) is SchemeAndStackFoundations §2.28; goodness is
  GaloisActionOnEtaleCohomology §2.7 (a); Pic of a PID is in Mathlib and Tau Ceti; character modules are
  in Mathlib.

## Ownership against open work, and overlaps

- `scratch/overlaps.md`: no other open pull request changes this roadmap, and no cited id is dropped.
  The one "only an open revision defines" lead is the `F.9` collision above.
- The README cites in prose two ids that only DivisorClassesOnSurfacesOverFiniteFieldsPartIII's open
  pull request (#8864) defines: SchemeAndStackFoundations §2.28 and GaloisActionOnEtaleCohomology §2.7
  (a). They appear in the Conventions and in Scope; 1.4 also cites §2.7 (a). That pull request adds
  this roadmap's supplier DivisorClassesOnSurfacesOverFiniteFieldsPartIII, so it merges first anyway;
  the merge-order paragraph should name it.
- Closest roadmaps (DIV-III, DIV-II, TBHP III, DIV, TBHP II; EtaleCohomologyFoundations,
  DeligneWeightsAndPurityPartII, TateShafarevichFiniteness on main): none states the duality class, the
  calibrated trace, Splits or Lock, or the four units. The sheaf of points belongs to DIV-III §1.2.
  Local constancy, compact support and curve duality belong to EtaleCohomologyFoundations.
- `Suggested.lean` gives no declaration the qualified name of a declaration in another roadmap.

## What the README could not support

- The family suppliers CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindows,
  NeronModelsAndHeights and AbelianDualityAndLifting are board-only: no content pull request
  (`roadmaps list`). Their sections are therefore named on the lines of needs with no id ("the
  sections of … that the Dependencies of this layer list for this section"). The Dependencies give
  the signed ids, and a Conventions bullet says so. Signed ids on those lines give "no roadmap has that
  name" in the section check.
- A control placed this roadmap above those suppliers in a scratch merge order. The dependency check
  then printed `moved: … right after its last supplier CrystalsAndSyntomicWindowsPartVI
  (AbelianDualityAndLifting, NeronModelsAndHeights, CrystalsAndSyntomicWindows also came after it)`.
  So all four edges are seen.
- When these suppliers reach content pull requests, the lines of needs should take the signed ids.
- I read the ids at the heads of their board package pull requests: CrystalsAndSyntomicWindows #48300,
  AbelianDualityAndLifting #48261 and NeronModelsAndHeights #48244. CrystalsAndSyntomicWindowsPartVI has
  no package yet, so I read its accepted design on board main.

## Notions moved down

None.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes (accepted design on board main) | yes | opening (fibre `d(x, y) = (dx, f x − dy)`, connecting map `y ↦ (0, −y)`), (a) frames and goodness, (b) cup, (c) naturality, (e) pockets and `C`, (f) pocket of a group and `tip_v`, (i) compact frame and end classes |
| 1.1, 1.4, 1.5 | CrystalsAndSyntomicWindows §1.1 | yes (package head #48300) | yes | (a) `k`, returning series `ℓ = L_k`, `φ = a⁻¹`; (b) `K[T, T⁻¹]` a PID |
| 1.1, 1.5, 1.13, 3.11 | NeronModelsAndHeights §1.1 | yes (package head #48244) | yes | (a) `G_p`, `L_p`, `sgn`, `ι_e`; (b) torus in `ℙ¹`, ends closed of degree one |
| 1.2, 1.3, 2.8, 3.9, 3.12 | AbelianDualityAndLifting §1.1 | yes (package head #48261) | yes | groups over a base (Conventions, (a)), (a3) projective abelian schemes, (b) dual pairs |
| 3.12 | AbelianDualityAndLifting §2.3 | yes | yes | (étale multiplication), for smooth groups and `n` invertible |
| 3.9, 3.10, 3.12 | AbelianDualityAndLifting §3.6 | yes | yes | biextensions, flips, classes; (b) bends over `(f, g)`, directions as 3.10 uses them; (d) row extensions, maps along bends, Baer sum; (e) (divide), (realize) over every scheme, formal library's form at `S = Spec k` |
| 1.1, 1.2, 1.3, 1.5, 2.7, 2.8, 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes (#8864 head f01f9a3) | yes | `A_s`, sections, stalks `A(O^sh)` (a), functoriality (b), pull-back (c) |
| 1.2 | EtaleCohomologyFoundations §§F.0.1, F.0.2 | yes (main) | yes | locally constant sheaves, geometric points and stalks; finite étale covers |
| 1.2 | EtaleCohomologyFoundations §F.0.A3 (Layer EC.2 on the line of needs) | added by this package | yes | the criterion, locally noetherian case |
| 1.13 | EtaleCohomologyFoundations §F.2.5 | yes (main) | yes | `RΓc` through a compactification, on torsion coefficients |
| 1.13 | EtaleCohomologyFoundations §F.9 (Layer EC.5 on the line of needs) | added by this package | yes | `X = ℙ¹_(𝔽_p)`, points `0`, `∞` |
| 1.13 | DefectOfValuedFields §4.1 | yes (main) | yes | henselian field separably closed in its completion, Krasner-type approximation |
| 1.13 | SchemeAndStackFoundations §2.15 | yes (main) | yes | `etale_galois_comparison` |
| 1.5 | SchemeAndStackFoundations §2.11 | yes (main) | yes | `hilbert90` |
| 2.7 | SchemeAndStackFoundations §2.1 | yes (main) | yes | inverse and direct image adjunction |
| 2.14 | EtaleCohomologyFoundations §F.3 | yes (main) | yes | `affineArtinVanishing` |
| 2.14 | ArithmeticGaloisDuality §R02.4.9 (Layer R02.4 on the line of needs) | added by this package | yes | `U = U_p`, prime `ℓ ≠ p` |
| 3.11 | SchemeAndStackFoundations §2.16 | yes (main) | yes | `H^q(X, 𝔾_m) = 0`, `q ≥ 2`, smooth curve over algebraically closed field |
| 3.11 | ArithmeticGaloisDuality §R02.4.10 (Layer R02.4 on the line of needs) | added by this package | yes | `U = U_p`, degrees `1`, `Pic(U_k̄) = 0` |
| 1.3, 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | yes (main) | yes | `[n]` finite locally free of rank `n^(2g)`, étale where `n` is invertible |

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.6 (d), Lean `splits_of_forall_prime_lock` | `Y = 0`; `X = 0`, `Y = ℤ/3`; `X = 0`, `Y = ℚ`; `X = ℚ/ℤ`, `Y = ℤ`, `d` the iso | locks ⇔ `X` `ℓ`-divisible for all `ℓ`, Splits ⇔ `X` divisible; lock at 3 fails (`χ = 1/3` needs `x` with `d x = χ`, only `0`); all locks hold (`ℓ` bijective on `ℚ`) but `Hom(ℚ, ℚ/ℤ) ≠ 0`; lock `x = d⁻¹χ` with `ℓx = x′`, Splits with kernel `0` | true; finite generation needed and present (`[AddGroup.FG Y]`) | Check "Finite generation is needed in (d)" added |
| Lean binders | `#check @` of the three declarations | `AddGroup.FG Y` in the theorem's own signature; `Splits`, `Lock` carry only their `AddCommGroup` binders | README generality = Lean | none |
| 2.6 (d) `n = 1` case of the route | `Lock(d, d, id, id)` | `d x′ = χ` gives `x = x′` | trivially true; induction base fine | none |
| 1.2 (d) second clause (fields written out) | `𝔾_m`, `n = ℓ ≠ p`; `n = p`; `n = 1` | `x^ℓ − c` derivative a unit, finite free rank `ℓ`; derivative `p·x^(p−1) = 0`, not étale; identity | statement as filed, no forward need on 1.3 | reworded to break the 1.2 ↔ 1.3 cycle |
| 1.2 (b) kernel clause via Tau Ceti | `ℓ` on constant `ℤ/ℓ²` | kernel constant `ℤ/ℓ`, finite | consistent with `IsLocallyConstantIn.kernel` (`Λ = ℤ`) plus finiteness | citation added |
| 1.2 (c) Check | `X = S ⊔ S` over separably closed `k` | 2 lifts, exactly 1 with `a ∘ u = v` | uniqueness needs the marked lift | Check sharpened |
| 1.3 Check (`𝔾_m` not tame for `p`) | stalk at a geometric generic point | units of the strict henselisation of `𝔽_p(T)` = separable closure; `T^(1/p)` inseparable | (surjective) fails for `n = p` | wording corrected (strict henselisation, not "separable closure" alone) |
| 3.11 (e) via §R02.4.10 | `U = 𝔾_m` over `𝔽_p`: points `0`, `∞` | degrees `1, 1`, gcd `1`; `Pic(k[T, T⁻¹]) = 0`; `(T, 1)` order sum `1`, trace `1/n`; `(T, T⁻¹)` sum `0`, `∂ = 0` | dictionary consistent with calibration and richness | route replaced (C03) |
| §R02.4.10 (a) `h/n` | constant `ℤ` on `Spec 𝔽_q` | `H^i(Ẑ, ℤ) = ℤ, 0, ℚ/ℤ`; mod `n`: `H¹ = H² = ℤ/n`, `H³ = 0`; fibre of `1 − φ = 0` on `ℤ`: `H⁰ = H¹ = ℤ`, mod `n`: `H¹ = H² = ℤ/n`, `H³ = 0` | `h/n` quasi-iso although `h` is not (`H²`: `ℚ/ℤ` vs `0`) | none |
| §R02.4.10 (b) cocycle | fibre convention; `n = 3`, `deg z = 1`; `y ↦ (0, y)` convention | `d(a₂, −u₂) = (n a₁, n u₁ − z)`, `δ_h(z) = −n t`, `tr = 1/3`; other convention: `∂` flips, `cup_n` and `tr` do not, formula `−Σ/n` | sign pinned | Check added in the unit |
| §R02.4.10 torsion of `H²_c` | `U_p` | `H²(U_p, 𝔾_m) = H²(Ẑ, k^×) ⊕ H²(Ẑ, ℤ) = 0 ⊕ ℚ/ℤ` | torsion, nonzero | 3.11 Check added |
| §R02.4.10 (c) | points of degree `2`, `3`, orders `−1`, `1` | total degree `1` | gcd `1` suffices, no rational point needed | none |
| §R02.4.9 | `(p, ℓ) = (3, 2), (5, 3), (7, 3)`, `F = ℤ/ℓ`; `F = μ_3` over `𝔽_5`; `ℓ = 1`; `φ` vs `φ⁻¹` | `#H³_c = gcd(ℓ, p − 1) = 2, 1, 3` and `#μ_ℓ(𝔽_p) = 2, 1, 3`; `#H³_c(U, μ_3) = 3`; all zero; `(1 − φ⁻¹)M = (1 − φ)M` | holds; direction of `φ` irrelevant | 2.14 Check `(7, 3)` added; unit Check on the twist |
| §R02.4.9 two columns | trivial `ℤ/2` of `Ẑ` | `H⁰ = H¹ = ℤ/2`, `H² = 0` | needs the vanishing in degree 2 | Check kept |
| §F.9 | `r = 0`; `𝔸¹ ⊂ ℙ¹`, `ℤ/ℓ`, `k` separably closed | forget-supports; `H⁰_c = 0`; `H¹(K^h_∞, ℤ/ℓ) = ℤ/ℓ`, `H²_c = ℤ/ℓ` | consistent with §F.2.5's Checks and Poincaré duality | Checks in the unit |
| §F.0.A3 | `j_!(ℤ/2)` on `𝔸¹`; `Spec k`; constant sheaf on an infinite set; constant `ℤ` for the module clause | sp `0 → ℤ/2`; finite Galois sets; sp bijective, stalks infinite; stalks `ℤ` f.g., sp bijective | both clauses as Stacks states them; finiteness hypothesis is part of the criterion | module clause fixed (C05) |
| 3.12 (c) (C01) | formal library's form at `S = U_p = Spec G_p` | `G_p` noetherian, `Spec G_p` affine | the hypotheses of (c) are the filed ones; conclusion unchanged (and (d) holds without them) | wording |
| 3.12 Check (one lock) | `X = 0`, `Y = ℤ/3`, `ℓ = 2` | `χ ∘ 2 = 0` forces `χ = 0`; `d = 0` misses 2 of 3 characters | the test must be conditional | Check added |
| Conventions (RE) as SSF §2.28 | `Spec K[T, T⁻¹]`, `d = 1`; `Spec 𝔽_q`, `ℤ`, `d = 0` | no point of closure dimension `> 1`; `H²(𝔽_q, ℤ) = ℚ/ℤ` torsion, `H⁰ = ℤ` not (`0 ≤ d`) | the case holds | "so it holds" added |
| Summary, compact supports | (v) of Top with `#H³(C(M)) = ℓ` | maps `F → M` ↔ `Hom(H³(C(F)), H³(C(M)))` | wording now matches 1.4 (v) | reworded |

## Elaboration

`lake env lean packages/AbelianDualityOnTori/Suggested.lean` (run from the content checkout) prints
exactly one message, `Suggested.lean:75:8: warning: declaration uses `sorry``, and nothing else. The
imports are `Mathlib.GroupTheory.Finiteness` and `Mathlib.Topology.Instances.AddCircle.Defs`, as
`#min_imports` printed them; the file elaborates with that header. There is no `set_option`. All three
declarations take their binders in their own signatures. A scratch `#check @` file gave:

```text
Splits : {X Y} [AddCommGroup X] [AddCommGroup Y] → (X →+ Y) → Prop
Lock : {X Y X' Y'} [AddCommGroup ×4] → (X →+ Y →+ AddCircle 1) → (X' →+ Y' →+ AddCircle 1) → (X →+ X') → (Y' →+ Y) → Prop
splits_of_forall_prime_lock : ∀ {X Y} [AddCommGroup X] [AddCommGroup Y] [AddGroup.FG Y] (d : X →+ Y →+ AddCircle 1),
  (∀ ℓ, Nat.Prime ℓ → Lock d d (ℓ • AddMonoidHom.id X) (ℓ • AddMonoidHom.id Y)) → Splits d
```

Nothing changed after the comparison.

A second scratch file checked the 28 Mathlib and Tau Ceti names that the README and the units cite. Four
Tau Ceti modules were built first with `lake build` (Laurent/PrincipalIdealRing, Etale/PointedAffine/Basic,
Finite/GaloisZHat, ZHat/CohomologicalDimension). The file gave no error.

## Mechanical checks

Dependency check (as briefed):

```text
depcheck: 178 roadmaps, 1074 edges, 0 problem(s)
```

The first run, before the last README edit, read `179 roadmaps, 1075 edges, 0 problem(s)`. The edges of
this roadmap, listed with `depgraph.supplier_edges`, are the same ten suppliers in both:
AbelianDualityAndLifting, AbelianSchemesAndArithmeticModuli, ArithmeticGaloisDuality,
CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, DefectOfValuedFields,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII, EtaleCohomologyFoundations, NeronModelsAndHeights,
SchemeAndStackFoundations. None goes to a later roadmap.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Full gate on a scratch shared clone of content at `eb05099`, with the units applied by
`additions.write_package` and the package folder committed:

```text
gate AbelianDualityOnTori: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

`additions.package_problems`: `[]`.

`roadmaps resolve` lists seven leads, all expected:

- the four board-only family roadmaps;
- `EtaleCohomologyFoundations §§F.0.A3`, `ArithmeticGaloisDuality §§R02.4.9` and `§R02.4.10`, which are
  this package's units.

It reports no Lean name missing. It did not check names outside TauCetiRoadmap; I checked those with the
scratch file above.

## Sources

Nothing was fetched; no text is missing. In `sources.toml`, `cited_for` now matches the README:

- MilneADT: 1.1, Scope, contracts, Provenance and the three units that cite it;
- Stacks: 1.2, contracts and the units §F.0.A3 and §R02.4.10.

Locators were checked in the cached extractions. Milne: II Prop 2.3 at MilneADT line 6177, page marker
174 = printed 166; Lemma 2.4 at line 6207 (p. 167); Prop 2.6 at line 6257 (p. 169); Thm 3.1 and Cor 3.3
at lines 6539, 6564 (p. 177). Stacks: 0GJ7 at line 6219, 0GKC at line 6249, 0GJ5 at line 6195, 0DV3 at
line 4191.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Scope paragraph | Summary; Scope and ownership; Downstream consumers | reworded; end goal as filed (Birch–Swinnerton-Dyer over global function fields, DivisorClassesOnSurfacesOverFiniteFields) |
| Statuses paragraph | Conventions, Statuses | reworded |
| Notation | Conventions | reworded; roadmap abbreviations written out; library files in Provenance |
| Owned elsewhere | Conventions; 1.1; Scope; supplier contracts | cited: NeronModelsAndHeights §1.1 (a), (b); CrystalsAndSyntomicWindows §1.1 (a), (b); CrystalsAndSyntomicWindowsPartVI §1.1 (opening, (a)–(c), (e), (f), (i)); AbelianDualityAndLifting Conventions, §§1.1 (a3), (b), 2.3, 2.4, 3.6 (a)–(e). DIV-III "§2" → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2; "(RE), its SSF §2.14 addition" → SchemeAndStackFoundations §2.28; "GAEC §2.5 addition" → GaloisActionOnEtaleCohomology §2.7 (a), the names and numbers that text has now at #8864's head; the bridge (e) is not needed on Mathlib's site |
| Deep terms | Conventions (named statements); Provenance | reworded |
| §1 | §1.1 (recalled); Comparison kept; its identification is §1.13 | moved; the addition is EtaleCohomologyFoundations §F.9 (unit written); the step to the completions is step 4 of §1.13 |
| §2 | §1.2 | reworded. The second clause of (d) writes out the three fields of tameness in place of "tame for `n` (§3(b))", so that 1.2 needs nothing from 1.3; the content is the same. The kernel clause also has Tau Ceti `CategoryTheory.Sheaf.IsLocallyConstantIn.kernel`. The addition is EtaleCohomologyFoundations §F.0.A3, under Stacks' hypothesis (locally noetherian is a case of it), with the module clause of C05. The EtaleHomotopyTypes §3.8a remark is kept |
| §3 | §1.3 | same; (d) a theorem with its route, the formal library's closed term recorded in Provenance (filed "(d) cited") |
| §4 | §1.4; §2.14 | same (definitions; "where it is known" kept); the addition is ArithmeticGaloisDuality §R02.4.9 (unit written), statement as filed, route through SchemeAndStackFoundations §2.15 and pinned Tau Ceti `Ẑ` declarations; (c) "applied, not proved" kept in Status, and §2.14 proves it |
| §5 | §1.5 | same ((c) over `Spec K` locally noetherian, as filed) |
| §6 | §2.6 | corrected: F02 (filed "f : K → X onto the n-torsion of X" and "g : X → L … onto with kernel nX" → "an additive `f`" and "an additive `g`"); filed `p` of (b) renamed `q` |
| §7 | §2.7 | same |
| §8 | §2.8 | same; (e) under (RE) as filed, (RE) noted as a case of SchemeAndStackFoundations §2.28 |
| §9 | §3.9 | same; filed Check kept; the remark on `h` in the Conventions |
| §10 | §3.10 | same |
| §11 | §3.11 | reworded; (a)–(d) as filed; (b) "carried by the bridge" dropped; the second addition is ArithmeticGaloisDuality §R02.4.10 (unit written); "the known statement" paragraph is now the route of the added clause (e) |
| §12 | §3.12 | same; (c) under the classes in the formal library's forms, the criteria "for Spec k locally noetherian" as filed (C01) |
| The manuscript | Provenance, *The manuscript* | reworded |
| Why it matters | Summary | end goal reworded; the four additions described |

## Beyond the filed text

- §1.13, §2.14, 1.3 (e), 3.11 (e), 3.12 (d): these come from the accepted design. 3.11 (e) now rests on
  ArithmeticGaloisDuality §R02.4.10.
- The Lean headline `splits_of_forall_prime_lock` with the definitions `Splits` and `Lock`.
- New Checks:
  - 2.6: finite generation is needed in (d);
  - 2.14 and Examples: Top(7, 3);
  - 3.11: `H²(U_p, 𝔾_m) = 0 ⊕ ℚ/ℤ`;
  - 3.12: one lock does not give onto-ness;
  - 1.2 (c): the marked lift;
  - the Checks of the four units.
- The citation of Tau Ceti `CategoryTheory.Sheaf.IsLocallyConstantIn.kernel` in 1.2, and of Tau Ceti
  `AlgebraicGeometry.Scheme.muEtale` for `μ_ℓ`.
- A Conventions bullet on how the board-only family roadmaps are cited.

## Doubts about the filed text

- **Slips followed to the present text**, as in the design: "SSF §2.14 addition" (DIV-III §8) is
  SchemeAndStackFoundations §2.28 at #8864's head; §2.14 on main is the Nisnevich section. "DIV-III
  §2(c)" for stalks of points is DIV-III §1.2 (a). "The first clause of the GAEC §2.5 addition" is
  GaloisActionOnEtaleCohomology §2.7 (a).
- **Dual pairs.** The filed dual pairs are the formal library's projective ones; this roadmap keeps
  that reading (ADL §1.1 (b) with projective `A`, `D`).
- **Filed §2 (d) and §3 (b).** Filed §2 (d) uses "tame" from §3 (b). Read section by section, this makes
  a cycle (§2 needs §3, and §3 (d) needs §2 (d)). The clause is carried with the definition written out.
- No filed statement was found false. The formal library's closed terms were read as text, not checked
  by a kernel.
