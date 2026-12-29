# PORT-AbelianDualityAndLiftingPartII

Branch `roadmap/abelian-duality-and-lifting-part-ii`, head `e1bce95`
("AbelianDualityAndLiftingPartII: roadmap (README, Suggested.lean, metadata)"), on `2386f75`, the worker's
commit of the eight supplier units on top of main `c622521` (Tau Ceti pin `9843f4f`).

The commit touches only `TauCetiRoadmap/AbelianDualityAndLiftingPartII/README.md`, `Suggested.lean` and
`metadata.toml`.

## Build

`lake build TauCetiRoadmap.AbelianDualityAndLiftingPartII.Suggested`:

    Build completed successfully (11020 jobs).

There are 3 warnings, all `declaration uses 'sorry'` (lines 108, 122 and 142), and nothing else.

## Gate

    gate AbelianDualityAndLiftingPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK

The gate's note: the section check read the citations of roadmaps not on main at the heads of the pull
requests that add them: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce),
AbelianDualityAndLifting (#9810 at 49522a4) and DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6).

Dependency check (`gate --depcheck … --movable`):

    depcheck: 168 roadmaps, 1155 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

Section check (`gate --sections …`), run on the final *Needs:* lines:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); AbelianDualityAndLifting (#9810 at 49522a4); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
    sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

This roadmap serves the finiteness of the Tate–Shafarevich group, with the rank and leading-coefficient
formula of Birch and Swinnerton-Dyer, for abelian varieties over global function fields, which
DivisorClassesOnSurfacesOverFiniteFields states given named inputs. It reaches that result through
CrystalsAndSyntomicWindows and its Parts, AbelianDualityOnToriPartII and FunctionFieldLeadingTermsPartIII
and IV. Those roadmaps take from it the universal vector extensions of abelian schemes and the models of
abelian varieties over weakly complete rings, on the formal route to the finiteness of one primary part
of Ш. It continues AbelianDualityAndLifting, and it builds:
- universal vector extensions in cocycle form, with the theorem that an abelian scheme over a ring `K` has
  one exactly when `H¹(A, O_A)` is a free `K`-module;
- weakly complete rings, test rings and reductions;
- the embedded deformation theory that lifts a projectively embedded abelian scheme along a henselian
  surjection, with the criterion of full embeddings, separation of `p`-torsion and the direction lemma.

Its lifting theorems hold over every henselian pair:
- a polarised abelian scheme whose polarisation has degree invertible on `R/I` lifts;
- when `R/I` is Noetherian and `p ≥ 1` vanishes there, an abelian scheme with a relatively ample line bundle
  and a class whose Mumford kernel has trivial `p`-torsion on every fibre lifts to a projective abelian
  scheme.

It deduces models over henselian pairs `(R, pR)`: retracts of the reduction of a projective abelian scheme
with a universal vector extension. It also states the formal library's classes (BC), (UV), (Hilb) and
(Mod), each with its route. The general statements it needs from its suppliers are added as new sections
at the ends of their layers: AbelianSchemesAndArithmeticModuli §§A1.10 and A2.11, SchemeAndStackFoundations
§§1.35, 4.27, 4.28 and 5.14, AdicSpacesPartIV §F1.19 and PadicDifferentialEquationsAndRigidCohomology
§RD.3.56.

## Roadmaps this one depends on that are still pull requests

- AbelianDualityAndLifting (Part I): its Conventions (the class (Rig)), §§1.1, 1.2 and 2.4.
- DivisorClassesOnSurfacesOverFiniteFieldsPartII: §1.1.
- DivisorClassesOnSurfacesOverFiniteFields: §10.1, on *Needs:* lines; §§10.6 and 10.7 appear in prose
  only.

All three are earlier in the merge order. I reopened each cited section at those heads: Part I's
Conventions bullet "Instance arguments" (Rig), §1.1, §1.2 (b) (the lower bound), and §2.4 ((existence),
(pair), (swap), (polar), the "sixteen" statements); DIV-II §1.1; DIV §§10.1, 10.6 and 10.7. Each states what
is used.

The overlap report lists seven "ids this README cites that only an open revision defines". None is a
dependency: the ids are this roadmap's own supplier units, which `2386f75` places on this branch. The open
revisions #6898, #7915, #8113, #9802, #9810 and #9840 use the same numbers for other sections.

## What moved from the Lean to the README

Nothing. `Suggested.lean` already met the Lean form, and the port leaves it byte-for-byte the package's file:
- three headline theorems: 3.5(b) (H1) for the Tau Ceti objects, 3.8 and 3.9;
- the four definitions they need: `translationDifference`, `SeparatesTorsion`, `SeparatesTorsionOnFibres`,
  and the instance `abelianSchemeOver`, which gives `H¹(B, O_B)` its `R`-module structure;
- no padding, no sorry'd data and no `set_option`.

Its docstring names the headlines that are not statable at the pin `9843f4f`, and I rechecked each:
- 1.6 and (UV): there is no vector extension of an abelian scheme;
- 3.5(e) and (Mod): the same;
- 3.5(c): there are no dual pairs;
- 3.7: there is no dual abelian scheme or polarisation. A search of the pin for polarisations, duals and
  universal vector extensions of abelian schemes finds none.

**Signature check.** I appended `#check @name` for all seven declarations and `#min_imports` to the file,
built it once with the brief's build command, and removed the lines again. `cmp` confirms the file is
identical to the package's. Every elaborated binder matches the README statement:
- H1: Noetherian `R`, a domain and principal ideal ring `S`, surjective `π`, `HenselianRing R (ker π)`,
  `0 < p`, `p = 0` in `S`, projective `G`;
- 3.8: `HenselianRing R I`, Noetherian `R ⧸ I`, a relatively ample class;
- 3.9: the henselian pair `(R, pR)`, Noetherian `R/pR`, the finite-projective-is-free hypothesis, relatively
  ample classes on `A` and `D`, a projective `B` with `Module.Free R (H¹)`, and `i ≫ r = 𝟙 A`;
- `SeparatesTorsionOnFibres`: on `AbelianScheme S` over any `S`, as 3.5(a) says.

No binder is lost, and nothing changed. `#min_imports` printed "Imports are minimal." for the header
(`Mathlib.RingTheory.Henselian` and four `TauCeti.*` modules), so the header is unchanged.

## Supplier replacements and duplication removals

None. The Tau Ceti pin moved to `9843f4f` after the package was accepted, so I rechecked at the new pin,
with file and namespace, every library name the README cites:
- Tau Ceti: `AdicCompletion.faithfullyFlat_of_le_jacobson`, `TauCeti.Dagger.weakCompletion`,
  `TauCeti.Dagger.IsWeaklyCompleteFG`, `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection`,
  `TauCeti.henselianRing_iff_forall_comp_surjective`, `RingHom.henselianRing_of_surjective`,
  `Ideal.henselianRing_radical`, `Ideal.henselianRing_of_le`, the four `TauCeti.Henselization.*`
  declarations, `TauCeti.AlgebraicGeometry.FiniteFlatCommGroupScheme.pow_eq_one_of_finrank`,
  `TauCeti.GroupScheme.mumfordPicardMap`, `TauCeti.AlgebraicGeometry.AbelianScheme` with `baseChange` and
  `prod`, `TauCeti.AlgebraicGeometry.IsProjective`, `TauCeti.AlgebraicGeometry.LineBundleClass` with
  `pullback` and `IsRelativelyAmple`, `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` and
  `AlgebraicGeometry.Scheme.Modules.cohomologyBaseModule`;
- Mathlib: `AdicCompletion.flat_of_isNoetherian`, `Module.free_of_finite_type_torsion_free`,
  `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot` and `CategoryTheory.Hom.group`.

All exist.

**Sweep by object.** I searched main and the open heads for lifting of abelian schemes along henselian
pairs, for universal vector extensions, and for separation of `p`-torsion and `K(L)[p]`. No second owner
was found:
- the only other owner of universal vector extensions is AbelianSchemesAndArithmeticModuli §A4.2 (`E(A)`),
  which this roadmap already cites;
- the open bulk revisions that mention the phrase only touch that section.

**Ownership against open work.** I checked the 170 open heads in the job's list, including the five closest
by vocabulary (CrystalsAndSyntomicWindows and its Parts II, III and V, and AbelianDualityAndLifting).
Board packages were searched through the index only.

**Tau Ceti partial result.** Tau Ceti has the smooth-section lifting over a henselian pair only when
`R/I` is local, or the restricted differentials are free (`TauCeti.HenselianRing.comp_surjective_of_isLocalRing`,
`TauCeti.HenselianRing.exists_comp_eq_of_free`). That is not the general statement 2.3(a) uses, which
stays on SchemeAndStackFoundations §0.14.

## Changes made in the port

**The *Needs:* lines cite the supplier units by id.** At the package stage they named each unit by its
layer and title, because the units were not yet in their suppliers. Commit `2386f75` puts them there, so:
- 1.1: AdicSpacesPartIV §§F1.5 and F1.19;
- 1.2: SchemeAndStackFoundations §§1.15, 1.35, 2.3, 2.6, 2.9 and 2.10;
- 1.6: SchemeAndStackFoundations §1.35;
- 2.3: SchemeAndStackFoundations §§0.14, 1.31, 4.2, 4.14, 4.27 and 4.28;
- 2.4: AbelianSchemesAndArithmeticModuli §§A1.10, A2.3, A3.6 and A4.4, and SchemeAndStackFoundations
  §§4.27, 4.28 and 5.14;
- 3.5: AdicSpacesPartIV §F1.19 and PadicDifferentialEquationsAndRigidCohomology §RD.3.56;
- 3.7: AbelianSchemesAndArithmeticModuli §§A0.1, A1.1, A2.5, A2.6, A2.11 and A3.6.

This applies the red-team format notes (RT~1a/N02 and RT~1b/C03) that the package deferred until the ids
were final. The section check resolves all of them (0 findings).

**Reviewer fix (Summary, *Models* bullet).** The bullet said "every abelian scheme over `k` with a
relatively ample line bundle and a dual with one". That is not the hypothesis 3.9 states. It now states
3.9's hypotheses:
- abelian schemes `A`, `D` over `k` with relatively ample line bundles;
- a line bundle `P` on `A × D` whose Mumford kernel has trivial `p`-torsion on every fibre, as for a dual
  pair;
- every abelian variety when `k` is a field.

The Summary now runs to 520 words.

**Not changed.** The README already had the upstream order (Summary, Conventions, Layers, Downstream
consumers, Scope and ownership, Exact supplier contracts, References). The accepted review's one remark
(C01) asks for no edit; it concerns which change renumbers at merge (below). `metadata.toml` keeps
`topic = "math.AG"` and `core = true`, which is right for algebraic geometry and matches the folders on main.

## Unresolved

Two pull requests and three board packages use some of this roadmap's supplier-unit numbers for other
sections. Whichever merges second renumbers its unit and its citations; nothing here can settle that before
then.
- **AbelianDualityAndLifting (#9810)** adds its own §A1.10 and §A2.11 to AbelianSchemesAndArithmeticModuli.
  Part I is a supplier and earlier in the merge order, so if it reaches main first, this roadmap's two units
  and every citation of them move to the next free ids. In this README that means:
  - §A1.10: the 2.4 route and *Needs:*, the Layer 2 Dependencies, the Scope and the supplier contracts;
  - §A2.11: the 3.7 route, Status and *Needs:*, the Layer 3 Dependencies, the Scope, the supplier contracts
    and References.
- **AdicSpacesPartIV §F1.19:** #9802 and the CrystalsAndSyntomicWindowsPartIII package also use it.
- **SchemeAndStackFoundations:**
  - §4.27: #7915 and #9840 also use it, as do the packages CrystalsAndSyntomicWindows,
    DivisorClassesOnSurfacesOverFiniteFieldsPartII, ResolutionInPositiveCharacteristic and
    TwistedBundlesAndHermitianPencilsPartII/PartV.
  - §5.14: #6898, #8113 and two packages also use it.
  - §§1.35 and 4.28: packages only.

**`roadmaps resolve` leads.** It still lists SchemeAndStackFoundations §1.35 and
PadicDifferentialEquationsAndRigidCohomology §RD.3.56 as found nowhere. It reads main at `c622521`, which
lacks the units; both headings are on this branch (SchemeAndStackFoundations line 4678,
PadicDifferentialEquationsAndRigidCohomology line 6626).

**Downstream consumers.** The list names FunctionFieldLeadingTermsPartIII, which has no open pull request in
the job's list. It is cited only as a consumer, so nothing depends on it.

No suspicious instruction was found in any text read.

## Adversarial mathematics pass

Recomputed on the ported text. The package's four reviews and two red-team rounds hold computed rows for
every statement; the rows below are the ones I recomputed myself, and every change this port makes has a row.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions, cocycle sign | `X = Spec ℤ`, `t_R = 1` on fields, `0` otherwise; `φ : ℤ → ℚ` | `c_t(x, φ) = t_ℚ − φ(t_ℤ) = 1 − 0 = 1`; `φ_*(x, 0) = (x, 0 + 1) = (x, t_ℚ)`; opposite sign gives `(x, −1)` | the Check separates the two signs | none |
| Conventions, separation sign | `E`, `L = O(m·0)`, `m = 1, 2, 3` | `φ_L = [m]`, `K(L) = E[m]`; `m = 1`: `K = 0` | δ independent of `x` exactly on `K(L)` | none |
| 1.1(a)(i) `p = 0` in `A` | `A = 𝔽_p`, `A = 0`; `p = 0`, `p = 1` | `pⁿA = 0` for `n ≥ 1`, `⋂ = 0`, sum `= x₀`; `p = 1`: `⋂ 1ⁿA = A`, so only `A = 0` | holds; matches the Checks at `p = 0, 1` | none |
| 1.1 Checks, `ℤ` not weakly complete | `p = 2, 3, 5` | `1 − 2·2 = −3`, `1 − 3 = −2`, `1 − 5 = −4`: non-units; `Σ_k 2^(2k+1) = 2/(1 − 4) = −2/3 ∉ ℤ` | holds | none |
| 1.1 Checks, `ℤ_(p)` | `xₙ = 1` at squares | `1 − pa ∈ ℤ_(p)ˣ` for all `a`; `Σ p^(k²)` has non-periodic digits, so is not in `ℚ` | unit condition does not characterise weak completeness | none |
| 1.1(iv) finite residue set | `T = ℤ_p`, `s = {0, …, p − 1}`; `p = 0`, `T` finite | `a = Σ pⁿ aₙ` with digits in `s`, image of `Σ pⁿ X_(aₙ)`; at `p = 0`, `s = T` forces `T` finite and `ℤ[X_b]† = ℤ[X_b]` | holds | none |
| 1.1(b) reduction | `ℤ_p → 𝔽_p` at `p` and at `p²` | at `p`: kernel `pℤ_p`; at `p²`: `π(p) = 0` but `p ∉ p²ℤ_p` | the Check is right | none |
| 1.1(d) free flat | `ℤ[√−5]`, `(2, 1 + √−5)` | norm `2`; `a² + 5b² = 2` has no integer solution, so not principal | Dedekind domains need not have free flat modules | none |
| 1.1 Comparison with `TauCeti.Dagger.weakCompletion` | its definition at the pin (degree `≤ c(j + 1)` in a finite generating family) | degree `≤ c(n + 1)` in `s` equals "at most `n + 1` factors" in `s′ = {products of ≤ c elements of s}` | same subring of the completion | none |
| 1.2(a) cocycle of a rule | general `t` | `c_t(x, ψφ) = t(ψφ_*x) − ψφ(t(x))`; `ψ(c_t(x, φ)) + c_t(φ_*x, ψ)` gives the same | `c_t` is a cocycle | none |
| 1.2(d) cokernel formula | `K = [R →t R]`, `R = k[t]`, `i = 0` | `W = R/(t)`; at `(t)`: `H⁰(K ⊗ k) = k = Tor₁(R/(t), k)`; at `t ≠ 0`: both `0` | the formula holds; `h⁰` jumps, so (BC)'s hypothesis fails | none |
| 1.2(d) `i < 0` | `i = −1` | `Hⁱ = 0`; hypothesis only for `n = 0` | trivially true | none |
| 1.2(c) constancy clause | `A × A` over `R` | natural `f : A × A → 𝔾_a` is a global function, pulled back from `Spec R` (§A0.3(1)) | `f(x, y) = f(0, 0)` | none |
| 1.6 | `K = 0`; `K = k × k` with `E ⊔ (E × E)` | `H¹ = 0` free; `H¹ = k × k²`, ranks `(1, 2)` | free exactly when the relative dimension is constant and `H¹` free | none |
| 2.3(a) | `ℤ_(5) → 𝔽_5`, `P = ℤ_(5)[T]/(T² + 1)`, `g(T) = 2` | `2² + 1 = 5 ≡ 0`; discriminant `−4` a unit, so `P` étale; no root in `ℚ` | Jacobson condition alone fails; Tau Ceti has the lifting only when `R/I` is local (`TauCeti.HenselianRing.comp_surjective_of_isLocalRing`), so the general case stays on SchemeAndStackFoundations §0.14 | none |
| 2.3(b) small extension | `k[x]/(x³) → k[x]/(x²) → k`; `k[x]/(x³) → k` | `x · x² = 0`; `x · x = x² ≠ 0` | first small, second not | none |
| 2.4(a) step (2), primitivity | `V` of dimension 2, char `2` and `3`; general `∧^d V` | `e₁ ∧ e₂ ↦ e₁ ⊗ e₂ − e₂ ⊗ e₁ ≠ 0`; the coefficient of `e_(i₁) ⊗ e_(i₂) ∧ ⋯ ∧ e_(i_d)` (`i₁ < ⋯ < i_d`) is `± a_I` | the coproduct component is injective in every characteristic | none |
| 2.4(c1) | `E × E` with the Poincaré class | `φ_P` an isomorphism, `K(P) = 0`; `P|_(E × 0)` trivial | separation without ampleness | none |
| 2.4(c2) | `E`, `L = H = O(0)`, `p = 2, 3` | `K(O((p + 1)·0)) = E[p + 1]`, `E[p + 1][p] = E[gcd(p, p + 1)] = 0`; with `H` in place of `p·H` at `p = 2`: `E[2][2] = E[2] ≠ 0` | holds; the twist must be by `p·H` | none |
| 2.4 Check (d) | plane cubic, `p = 2, 5`; `char k = 0` | `K(O(3·0)) = E[3]`, `E[3][p] = 0` for primes `p ≠ 3`; `H¹(E, O(3·0)) = 0` | `β` a bijection of lines | none |
| Layer 2 Example | Weierstrass cubic, `p = 3` | `H¹(E, L)³ = 0` and `H²(E, O) = 0`, so `H¹(E, i^*T_ℙ) = 0` | full for every `p` | none |
| 3.5(b) route (1), acyclicity on fibres | `K` with `Hⁱ(K) = 0` for `i > 0` | `Z¹ = im d⁰` is a summand of `K¹`; after `⊗ k`, `d⁰ ⊗ k` is onto `Z¹ ⊗ k` | stays exact in positive degrees | none |
| 3.5 Check, composite `p` | `p = 6`, `S = 𝔽₂[t]`; `O(3·0)`, `O(0)` | `K[6] = 0 ⟺ K[2] = K[3] = 0` (`6z = 0 ⇒ 3z ∈ K[2]`); `E[3][3] ≠ 0`; `K(O(0)) = 0` | holds | none |
| 3.7 Checks | `y² = x³ + x`, `y² = x³ + x + 5` over `ℤ_5` | `Δ = −16·4 = −64`, `−16·(4 + 675) = −16·679`, `679 = 7·97`; `j = 1728`, `1728·4/679 = 6912/679` | both lifts, not isomorphic | none |
| 3.7 Check, non-Noetherian pair | `R = (ℤ_5[x₁, x₂, …])^∧`, `I = 5R`, `R_α = ℤ[1/2]` | `I ∩ ℤ[1/2] = 5ℤ[1/2]`, `S_α = 𝔽_5`; `−64` a unit in `ℤ[1/2]` | the reduction step applies | none |
| 3.8 route (3) | `ℓ = char κ(s)`, `p = 6`, `ℓ = 2`; `p = 1` | `ℓ ∣ p`, `K[ℓ] ⊆ K[p] = 0`; rank `N = ℓᵃm`, `K = K[m]` étale of order `N` prime to `ℓ`; `p = 1` forces `S = 0`, `R = 0` | `d(s)` invertible; `p = 1` empty | none |
| 3.8 Check | `E/𝔽_p`, `L = O((1 + pn)·0)`; `P = O(p·0)`, `E` supersingular | `deg φ_L = (1 + pn)²`, prime to `p`; `K(P)[p] = E[p] ≠ 0` with no nonzero field points | the condition is on the group scheme | none |
| 3.9 Checks | `ℤ_p[[x, y]]`; `𝔽_p × 𝔽_p` | first: `p`-adically complete (Noetherian, complete for `(p, x, y) ⊇ (p)`), `k` local not a PID; second: `𝔽_p × 0` has ranks `(1, 0)` | 3.9 wider than (Mod); freeness hypothesis needed | none |
| Summary, *Models* bullet | 3.9's hypotheses | old text: "every abelian scheme with a relatively ample line bundle and a dual with one"; 3.9 asks for `A`, `D` with ample bundles and `P` on `A × D` with `K(P_s)[p] = 0` | the bullet now states 3.9's hypotheses, with dual pairs as the example and every abelian variety over a field | reworded |
| Lean `SeparatesTorsion` | `p = 0`; `p = 1`; constant `S₃`, `C₃` with trivial `L`, `p = 2` | `z⁰ = 1` always, so it says `K(L) = 0`; `p = 1`: `z = 1` forced, always true; `S₃`: a transposition squares to `1`, fails; `C₃`: holds | matches 2.4(c) and its Checks | none |
| Lean 3.9, `p = 1` | `Ideal.span {1} = ⊤` | `R ⧸ ⊤ = 0`; `HenselianRing R ⊤` forces `1 ∈ Jac R`, so `R = 0`; `B` empty, `H¹ = 0` free | vacuous, consistent | none |

## Filed text

Board issue 45397, one target. This port changes the wording of no filed statement; it changes the *Needs:*
lines (ids for the supplier units), and the Summary's *Models* bullet. Statuses are carried as filed (T1 as
"complete route", T2 as "the library's route").

| filed section | in the roadmap | outcome |
|---|---|---|
| Scope, headlines (H1), (H2), the part's layers | Summary, 3.5(b), 3.5(e) | reworded |
| Statuses T1, T2 | Conventions (Routes and statuses), each *Status* | reworded |
| Instance arguments: (Rig), class of the dual, lower bound, (BC), (UV), (Hilb), (Mod) | Conventions (Named classes), 1.2(d), (e), 2.3(c), 3.5(e) | same |
| Conventions (universes, finite type, abbreviations) | Conventions; References (OAI26lib) | reworded |
| §1(a) weak completeness, test rings, weak completion, dagger-finite, two further cases, flatness | 1.1(a) (i)–(v) | reworded; cited: AdicSpacesPartIV §F1.19 for the clauses of Addition 5(a), (b) |
| §1(b) reductions | 1.1(b) | same |
| §1(c) homomorphisms after base change | 1.1(c) | same |
| §1(d) free flat modules | 1.1(d) | same |
| §1 Comparison | 1.1 Comparison | reworded |
| §1 Check | 1.1 Checks | same |
| Addition 5 (filed home AdicSpacesPartIV §F1.5) | AdicSpacesPartIV §F1.19 | moved (a new section at the end of Layer F1) |
| §2(a)–(c) cocycles, vector extensions with coordinates, universality | 1.2(a)–(c) | same |
| §2(d) (BC) | 1.2(d) | same |
| §2(e) existence and (UV) | 1.2(e) | same |
| §2 Comparison | 1.2 Comparison | same |
| §2 Check | 1.2 Checks | same |
| Addition 7 (filed home SchemeAndStackFoundations §1.15) | SchemeAndStackFoundations §1.35 | moved |
| §3(a) henselian surjections | 2.3(a) | same |
| §3(b) small extensions, liftable, unobstructed | 2.3(b) | same |
| §3(c) (Hilb) | 2.3(c) | same |
| §3 Check | 2.3 Checks | same |
| Addition 2 (filed home SchemeAndStackFoundations §4.6) | SchemeAndStackFoundations §4.27 | moved |
| Addition 3 (filed home SchemeAndStackFoundations §4.14), clauses (b), (c) | SchemeAndStackFoundations §4.28(a), (b) | moved |
| Addition 3, clause (a) (tangent space `H⁰(Z, N)`) | 2.3(c) | cited: AlgebraicModuliForArithmeticGeometry §8.4 (`Hom(I_C, O_C)`, which is `H⁰(C, N)` for a regular immersion; stated there for separated finitely presented morphisms of algebraic spaces) |
| §4(a) full embeddings unobstructed | 2.4(a) | same |
| §4(b) criterion, nearest sections | 2.4(b) | same |
| §4(c) separation, (c1), (c2) | 2.4(c), (c1), (c2); Lean `SeparatesTorsion` | same |
| §4(d) direction lemma, (d1), (d2) | 2.4(d) | same |
| §4 Check | 2.4 Checks | same |
| Addition 1 (filed home AbelianSchemesAndArithmeticModuli §A1.2, clauses (6), (7)) | AbelianSchemesAndArithmeticModuli §A1.10, clauses (1), (2) | moved |
| Addition 4 (filed home SchemeAndStackFoundations §5.4) | SchemeAndStackFoundations §5.14 | moved |
| §5(a) separation on the fibres | 3.5(a); Lean `SeparatesTorsionOnFibres` | same |
| §5(b) (H1) | 3.5(b); Lean `exists_lift_of_separatesTorsionOnFibres_of_isPrincipalIdealRing` | same |
| §5(c) exported case | 3.5(c) | same |
| §5(d) weakly complete rings give henselian pairs | 3.5(d) | same |
| §5(e) (H2), models, (Mod) | 3.5(e) | same |
| §5 Check | 3.5 Checks | same |
| Addition 6 (filed home PadicDifferentialEquationsAndRigidCohomology §RD.3.38) | PadicDifferentialEquationsAndRigidCohomology §RD.3.56 | moved |
| The manuscript | References (OAI26TCD) | same |
| Why it matters (end goal) | Summary, first two sentences; the pull request body | reworded |

Citations as filed. "Part I §§1, 2, 4" and its paragraph on instance arguments follow that text to its ids at
the head of the pull request that adds it: AbelianDualityAndLifting §§1.1, 1.2, 2.4 and its Conventions. "DIV-II
§1(b), (c)" follow to DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1. "The top's §1(a)" and "§5(b)" follow
to DivisorClassesOnSurfacesOverFiniteFields §§10.1 and 10.6. Each of these is the same text under its present
numbering, not a different roadmap. EllipticSurfacesAndUniruledness §0.4 is cited in the unit
AbelianSchemesAndArithmeticModuli §A1.10, where the filed route uses it.

## Beyond the filed text

From the accepted package, unchanged here: sections 1.6 and 3.7–3.9 (the general forms); the three Lean
theorems with their definitions; the converse direction of the `K(L)` description in 2.4(c); the residue-field
remark of 3.5(a); the Checks the package added; the eight supplier units, among them
AbelianSchemesAndArithmeticModuli §A2.11, which the filed text does not have.

Added by this port: the *Models* bullet of the Summary now states 3.9's hypotheses, a class on `A × D` with
trivial `p`-torsion in its Mumford kernel on the fibres, with dual pairs and abelian varieties over a field as
the cases named.

## Doubts about the filed text

None new. The package's two remain:

- The filed additions name homes inside existing sections ("ASAM §A1.2, clauses (6), (7)", "SSF §1.15, a
  clause", and so on). A supplier's existing units cannot be changed, so each is a new section at the end of
  its home's layer (ids above). This changes the place, not the statement.
- OAI26lib was not reopened in this port. If a locator there does not bear out a filed status, the status
  stays as filed, and the accepting review's reading of the locators stands.


Pull request: #9941 (roadmap/abelian-duality-and-lifting-part-ii at e1bce95)
