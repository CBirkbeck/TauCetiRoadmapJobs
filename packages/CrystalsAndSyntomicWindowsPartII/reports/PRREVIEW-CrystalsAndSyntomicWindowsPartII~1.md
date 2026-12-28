# Review of CrystalsAndSyntomicWindowsPartII (pull request #9836 at f95e1f4)
**Verdict:** needs changes

**Summary.** Changes are needed for two findings. First, clause (1) of the class (Cart), exactness of the Cartier sequence at its first place, can be stated against the pinned libraries (I elaborated it) but is missing from `Suggested.lean`, whose docstring gives a reason that does not apply to that clause. Second, the filed property that `tick` commutes with ring maps has been dropped. Everything else I checked holds up: the sampled statements, their sources, the three supplier additions and the three Lean theorems are true, and none of the theorems is padding. There are four small corrections (the description, a stale consumer bullet, an id shared with another pull request, an unneeded "ordinary") and one format note. The only item for the human reviewers is a licence fact.

## R01 (P2) — Clause (1) of (Cart) can be stated at the pins but is missing from `Suggested.lean`, and the docstring's reason does not apply to it

`Suggested.lean` is the acceptance test for the Cartier sequence. It states clauses (5)–(10) but leaves out clause (1), that `A(Frob) : A(s) → A(s′)` is injective when `Frob ∘ s = s′`. The module docstring (lines 30–37) puts clauses (1)–(4) among the statements that cannot be stated, because "they need a commutative group over a scheme with its groups of points over ring points and its tangent modules there". Clause (1) needs no tangent module and no group law. Commutative groups over a scheme and their points over a ring point are already Mathlib's group objects of `Over S`, the carrier that the Conventions of AbelianDualityAndLifting name.

The statement below elaborates against the pinned Mathlib and Tau Ceti, with `sorry` as the only warning. It needs four extra imports: `Mathlib.AlgebraicGeometry.Pullbacks`, `Mathlib.CategoryTheory.Monoidal.Cartesian.Over`, `Mathlib.CategoryTheory.Monoidal.Cartesian.CommGrp_` and `Mathlib.Algebra.CharP.Frobenius`. Mathlib's `frobenius` needs `[CharP R p]`, which says `p = 0` in a nonzero ring.

```lean
attribute [local instance] CategoryTheory.Over.cartesianMonoidalCategory in
open CategoryTheory AlgebraicGeometry in
theorem cartier_frob_injective {p : ℕ} [Fact p.Prime] {k R : Type} [CommRing k] [CommRing R]
    [CharP R p] {t : R} (h : HasUnitPBasis p t) (A : Over (Spec (CommRingCat.of k)))
    [GrpObj A] [IsCommMonObj A] (s : k →+* R) :
    Function.Injective (fun x : Over.mk (Spec.map (CommRingCat.ofHom s)) ⟶ A =>
      (Over.homMk (U := Over.mk (Spec.map (CommRingCat.ofHom ((frobenius R p).comp s))))
        (V := Over.mk (Spec.map (CommRingCat.ofHom s)))
        (Spec.map (CommRingCat.ofHom (frobenius R p)))
        (by simp [← Spec.map_comp, ← CommRingCat.ofHom_comp]) : _ ⟶ _) ≫ x) := sorry
```

The form for every scheme `X`, `Function.Injective (fun x : Spec R ⟶ X => Spec.map (frobenius R p) ≫ x)`, also elaborates; it is the injectivity half of 1.2(f), and clause (1) follows from it. The smallest change is to add one of these theorems and to narrow the first bullet of the docstring to clauses (2)–(4) and 2.7. Those do need tangent modules, tangent bases and `dlog`.

## R02 (P2) — The filed property that `tick` commutes with ring maps has been dropped

The filed text, §5 (Data), board issue 45402, says that `tick(u) = a⁻¹b` "is additive in u, commutes with ring maps and vanishes on units of R". The README defines `tick` (Conventions, *Frames*, line 74) and keeps additivity and vanishing as a Check (line 127), but naturality appears nowhere. The README relies on it all the same. The first law of an ink note (line 816) and the law (move) of 3.5(c) carry `tick` values along `φ`, and step 4 of the route of 3.5(d) derives (move) "from the laws of `N` and `B`", which needs `tick(φ[ε](a + bε)) = φ(a)⁻¹φ(b) = φ(tick(a + bε))`. The smallest change is to line 74: "`tick(u) = a⁻¹b ∈ R`; it is additive in `u`, commutes with ring maps (`tick(φ[ε](u)) = φ(tick(u))` for `φ : R → R′`) and vanishes on units of `R`."

## C01 — The description does not say that two suppliers are not yet pull requests, and two of its sentences contradict the head

The description says that "everything else named in the README is a consumer, not a prerequisite". In fact two suppliers named in the README are neither on main nor in an open pull request: CrystalsAndSyntomicWindows (§§1.1, 2.3, 3.4) and AbelianDualityAndLiftingPartII (§§1.1(b), 1.2(b)–(e)). This pull request cannot merge before they do, and the merge-order paragraph does not list them.

The validation paragraph of the description also says that no file outside the roadmap folder changes, although the change adds sections to three supplier folders (AbelianSchemesAndArithmeticModuli, GaussManinAndKatzPCurvature, ReductiveGroupsPartII), so a reader would not look at those additions, which are part of the work under review. It says that `Suggested.lean` states "the three ring-level clauses", but the file states six clauses, (5)–(10), in three theorems. Suggested wording for the three sentences:

- "CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII, earlier in the merge order, are not yet pull requests and must reach main first."
- "Outside the roadmap folder only the three supplier sections change."
- "the ring-level clauses (5)–(10) of the Cartier sequence, in three theorems"

## C02 — The consumer bullet on Parts V and VII describes citations that are not there

Downstream consumers, lines 1023–1024: "CrystalsAndSyntomicWindowsPartV and CrystalsAndSyntomicWindowsPartVII name this part only in the list of the family's headlines." Part V's `README.md` at its open head never names CrystalsAndSyntomicWindowsPartII, and the design of Part VII on the board does not either. Drop the bullet, or say that neither part cites this one.

## C03 — Another open pull request also adds AbelianSchemesAndArithmeticModuli §A4.15

The NeronModelsAndHeightsPartII pull request (#9835) also adds a section §A4.15 to AbelianSchemesAndArithmeticModuli, titled *First étale cohomology over a separably closed field*. Whichever of the two merges second must renumber its addition and every citation of it, including the ones in lines 98, 819–837, 919, 972–979, 997, 1066, 1107–1110, 1136–1139 and 1289–1298 here.

## C04 — The Layer 2 example restricts to an ordinary elliptic curve, though 2.8 does not need ordinarity

Examples of Layer 2, line 787: "For an ordinary elliptic curve `E` over `𝔽_p` … (Cross) holds for `J = dV` by 2.8". 2.8 gives (Cross) with `J = dV` for every smooth commutative group. For a supersingular `E`, both sides are `0` (`dV = 0` and `v^[p] = 0`), so the exactness of 2.4 holds there too. A reader may infer that ordinarity is needed. Drop "ordinary", or say that the example holds for every elliptic curve.

## N01 — Several *Needs:* lines cite suppliers indirectly, so the scheduler loses those section edges

The *Needs:* lines of 1.2, 1.6, 2.3, 2.4, 2.8 and 3.5 do not cite some suppliers by id:

- CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII appear only as "the sections … that the Dependencies of this layer list".
- DerivedDeRhamCohomology §0.27 and its section *p-bases of rings* are cited as "Layer 0".
- AbelianSchemesAndArithmeticModuli §A2.12 is cited as "Layer A2".

When those sections reach main or an open pull request, move their signed ids onto the *Needs:* lines.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: sign of `dlog` | `𝔾_m`, `D = T·d/dT`, `x = T` | `(T + εT)/T = 1 + ε`, so `dlog = 1`; reversed difference `−1` | holds | none |
| Conventions: `tick` (R02) | `(a + bε)(c + dε)`; ring map `φ` | `tick = b/a + d/c`; `tick(φa + φb·ε) = φ(a)⁻¹φ(b) = φ(tick)` | true, naturality not stated | R02 |
| 1.1(b) chain formula | `p = 3`; `a = x`, `E = d/dx`, `x_0 = x` on `𝔽_p[x]` | `D³x_0 = a³x_3 + 3aDa·x_2 + D²a·x_1`; `(x·d/dx)^p(x) = x` vs `x^p·E^p(x) = 0` | correction term needed | none |
| 1.1(b) vs OAI26lib `iterate_prime_chain` | sequence `ℕ → R`, `hp : (p : R) = 0` | library: `D^[p](x 0) = a^p·x p + D^[p−1] a·x 1`; README same, finite form by own route | matches | none |
| 1.2(a)(b): `π`, `δ` | `x = T/(1+T)` in `𝔽_p[T^(±1), (1+T)⁻¹]`, `p = 2, 3` | `π(x) = x` (c_0 = T/(1+T)); `δ^(p−1)x`: `T/(1+T)²` (p=2), `T(1−T)/(1+T)³` (p=3); `x − (πx)^p` gives the same | holds | none |
| 1.2 (PB) degenerate | zero ring; perfect field | singletons on both sides; `t = (t^(1/p))^p·1 = 1^p·t` two expansions | zero ring ok, perfect excluded | none |
| 1.2 *Lifting* | `R = ℤ[T^(±1), X]` | `g(X)` free to be `0` or `p` with `g(T) = u` fixed | one-element basis needed | none |
| 1.6 finite unit p-bases | `(T, T²)`, `p = 2`; `k[T_1^±, T_2^±]` | `T² = T²·1 = 1²·t_2`; `ker δ_1 ∩ ker δ_2 = k[T_1^(±p), T_2^(±p)]`, `ker δ_1` larger | Checks agree | none |
| 2.3(c), (e) restricted power | `𝔾_m`, `F = r·z·d/dz` on `R[z^±]`; `𝔾_a` | `F^p z = r^p z`, so `v^[p] = v^p`; `𝔾_a`: `0` | zero model and identity model both excluded | none |
| 2.3(b) scaling formula | `𝔾_a`, `D = d/dT`, `a = T`, `v = 1` | LHS `(TD)^(p−1)(T) = T`; RHS `T^p·0 + T = T`; without correction `0` | correction needed | none |
| 2.3(c) vs OAI26lib `Restricted.lean` | `rpower`, `rpower_smul`, `rpower_map`, `Cart.rpower_tan` | `pAction` at `0`; `(a•v)^[p] = a^p•v^[p]`; naturality in ring maps, homs, Cartesian arrows | matches | none |
| 2.4 (Cart) vs OAI26lib `CartierSpec.lean` | ten fields | injective (no basis); exact_dlog; C_dlog with Cross; exact_C with Cross, StrictHenselian, Smooth; surjective with no e/Cross | hypotheses placed as in README | none |
| 2.4(3), (8) | `𝔾_m`, `a = T, T^p, T⁻³, 1+T` | `dlog = 1, 0, −3, T/(1+T)`; `(π−1)` of each `= 0`; `J = 0`: `π(1) = 1 ≠ 0` | (Cross) needed | none |
| 2.4(4) smoothness | `μ_p`, `J = id`, reduced strictly henselian `R` | `μ_p(R) = 1`, `dlog = 0`; `C(1) = π(1) − 1 = 0` | ker C ≠ im dlog without smoothness | none |
| 2.4(2), `𝔾_a`, `J = 0` | `x` with `πx = 0` | `δ(Σ_(i≠0) i⁻¹c_i^p t^i) = x − c_0^p = x`; `ker δ = R^p = im Frob` | exact for every (PB) ring | none |
| `cartier_surjective` | `I = ∅`; `I = Fin 1`, `L = id`; `𝔽_p[T^±]` | singleton; `y = x^p`, `x^p − x = −c` gives `πy − y = c`; Laurent: constant term `0`, misses `1` | henselian needed for `L = id` | none |
| `cartier_units_complex` | zero ring; units `cT^n` of `𝔽_p[T^±]` | zero ring: all three conjuncts trivial; `a⁻¹·euler a = n`, zero iff `p ∣ n` iff `p`-th power; `π(n) = n` | true | none |
| `cartier_units_exact` | strictly henselian `R` | `(π−1)(x^p) = x − x^p = c`; (9) from PCurvature §2.3 with `D = t⁻¹δ` | true | none |
| (Cart)(1) in Lean (R01) | statement for commutative group object `A` over `Spec k`; form for every scheme | both elaborate, `sorry` the only warning; no tangent module or group law used | docstring reason fails | R01 |
| one-tactic probe | `simp`, `aesop`, `rfl`, `infer_instance`, `exact?` on the three theorems | all fail on all three goals | not padding | none |
| 2.7 étale form | `R′ = R[x]/(x^p − x + 1)` over `𝔽_p[T^±]` | derivative `−1` (étale); `π(x^p) − x^p = x − x^p = 1` | exact as sheaves, not on sections | none |
| 2.8 `v^[p] = Frob_*(dV v)` | `𝔾_m` (`V = id`), `𝔾_a` (`V = 0`), `v = T` | `T^p = T^p`; `0 = 0`; untwisted `dV v = T ≠ T^p`; `d^(⊗p)∘N = p!·d^(⊗p)`: `2`, `6` vanish | twist needed | none |
| 2.8 map `λ` | free `M` with basis `e_i` | non-constant orbit sums lie in `im N` (stabiliser order prime to `p`); `TS^p/N` free on `e_i^(⊗p)` | `λ` bijective, flat by Lazard | none |
| 3.5(c), (d) rank zero | `X = Y = 0`, `n = 0`, `D^p = D` | `P = u⁻¹Du`; `P − D^(p−1)P − P^p = 0` by 1.1(b)(ii); right side empty product `0` | laws consistent | none |
| 3.5(c) transpose | `M = [[1,2],[0,1]]` over `𝔽_3`, `w = e_1`, `v = e_2` | `(Mw)·v = 0 = w·(Mᵀv)`; wrong `w·(Mv) = 2` | convention pinned | none |
| 3.5(d), (e) vs OAI26lib `PulseSpec`, `RestrictedSpec` | ten laws; RV hypotheses | PID, dual pair, `p = 0` in `k`; RV: `v ∈ Tan_t`, `v^[p] = Frob_*(dV v)` | matches | none |
| Layer 2 example (C04) | supersingular `E` | `dV = 0`, `v^[p] = 0 = Frob_*(dV v)` | (Cross) holds without ordinarity | C04 |
| GaussManin §2.5 (addition) | `𝔽_2[ε]/ε²`, `t = 1+ε`; (4) | `0 = 0²·1 = ε²·1`; `∇^p = δ − b^p − (b − (πb)^p) = ∇` when `πb = b` | reducedness needed; (4) holds | none |
| ReductiveGroupsPartII §RG2.3.11 (addition) | `𝔾_m`, `f = x^p`; `q = 1`; constant `ℤ/2` | `Φ = x^(1−p)`, onto by separable `X^(p−1) − u`; `Φ = 0`; `Φ = 1` | hypotheses needed, statement holds | none |
| AbelianSchemesAndArithmeticModuli §A4.15 (addition) | (c) `X = 0`, `μ(a,b) = a+b+c`; (d) `α_p`, `μ_p/ℤ` | `e = −c` unique; `Lie α_p = O`; `Lie μ_p` `0` over `ℤ`, `𝔽_p` over `𝔽_p` | (d) hypothesis needed | none |
| Downstream consumers (C02) | Part V head; Part VII design | name `CrystalsAndSyntomicWindowsPartII` occurs 0 times in each | bullet not borne out | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PCurvature §§0.3 and 1.4 | main | yes | `Derivation.pPow`, Hochschild, rank one |
| 1.1, 2.3, 3.5 | AbelianDualityAndLifting §1.1 | open head (AbelianDualityAndLifting) | yes | (b) pairings, (f) representing classes, (g) tangent modules |
| 1.2, 1.6 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases of fields |
| 1.2, 1.6 | DerivedDeRhamCohomology §0.27 | open head (ResolutionInPositiveCharacteristicPartV) | yes | p-basis of a ring, Cartier coefficients and their two laws |
| 1.2, 1.6 | DerivedDeRhamCohomology *p-bases of rings* | open head (ResolutionInPositiveCharacteristicPartII) | yes | (a) reduced, localisation; (b) derivations; (d) lifting |
| 1.2 | PCurvature §§2.0 and 2.1 | main | yes | comparison only |
| 1.2, 1.6 | SchemeAndStackFoundations §0.29 | main | yes | `isIso_relativeFrobenius` for étale maps |
| 1.2, 2.4 | GaussManinAndKatzPCurvature §2.5 | this pull request | yes | (1), (3)–(5) |
| 1.2 | CrystalsAndSyntomicWindows §1.1(a), (c), (h) | board package | yes | punctured line, `δ` on the lifts |
| 1.2 | AbelianDualityAndLiftingPartII §1.1(b) | board design | yes | reductions at `p` |
| 2.3 | PCurvature §§0.2 and 0.3 | main | yes | restricted Lie algebras |
| 2.3, 2.4, 2.8, 3.5 | CrystalsAndSyntomicWindows §2.3(a)–(i) | board package | yes | tangent maps, Fr/V on fibres (smooth), coordinates, `pc` with totality, `ṽ` |
| 2.4 | PCurvature §2.3 | main | yes | `exists_unit_horizontal_iff`, local, `D^p = 0`, `Dx = 1` |
| 2.4 | ReductiveGroupsPartII §RG2.3.11 | this pull request | yes | case `𝔾_aⁿ`, `q = p` |
| 2.8 | ShimuraCompactifications §6.18 | main | yes | F, V of flat f.p. groups; `ker F` finite locally free for smooth `G` |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | V by symmetric tensors over any ring of char `p` |
| 2.8, 3.5 | AbelianDualityAndLifting §3.5 | open head (AbelianDualityAndLifting) | yes | (a) V unique with `V∘F = [p]` (smooth), (b) (FV) |
| 3.5 | AbelianDualityAndLifting §§2.4 and 3.6 | open head (AbelianDualityAndLifting) | yes | (Dual); frames, `gap`, `(L, l, r)`, bends (a), existence (c) |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.2 | main | yes | universal vector extension |
| 3.5 | AbelianSchemesAndArithmeticModuli §A4.15 | this pull request | yes | (a)–(d) |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.12 | open head (AbelianDualityAndLifting) | yes | rows, Baer sums (2) |
| 3.5 | CrystalsAndSyntomicWindows §3.4 | board package | yes | (AS) with totality (4) |
| 3.5 | AbelianDualityAndLiftingPartII §1.2(b)–(e) | board design | yes | cocycle form, universality, Comparison, (BC), (UV) |

- Source locators checked against the text (22): MilneADT III Theorem 5.6 (p. 268), Lemma 5.8 (pp. 269–270), Example 5.9 (p. 270), Proposition B.4 (p. 314), Corollary B.5 (p. 315), with the twisted action on `X′` (p. 270); SGA3-VIIA 4.2.1 (p. 470), 4.3 (p. 471), 4.3.3 (pp. 472–473), 6.1 (p. 482), 6.2 (pp. 483–484); OAI26TCD §13.2.1 and §13.2.2 (p. 64), Lemma 13.7 (pp. 64–65); OAI26lib `CartierSpec.lean`, `PB.lean`, `RingTheory/Frobenius/PBasis.lean`, `DerScale.lean`, `Integrator.lean`, `Restricted.lean`, `PulseSpec.lean`, `RestrictedSpec.lean`, `Assembly/BirchSwinnertonDyer.lean` (closed terms: `Syn.Cartier.functionBSD` with no argument; Pulse with Dual, Rig, FV, AS; RV with Dual, Rig, UV, Pulse).
- Library declarations opened at the pins (19): `TauCeti/RingTheory/Henselian/SmoothSection.lean` 167 (namespace `TauCeti.HenselianLocalRing`); Mathlib `RingTheory/Etale/Descent.lean` 56; `AlgebraicGeometry/Sites/EtalePoint.lean` 124; `Algebra/Category/Ring/FinitePresentation.lean` 164; `TauCeti/RingTheory/StrictHenselization/AffineResidueField.lean` 101; `TauCeti/RingTheory/Derivation/PCurvature/RankOne.lean` 273; `TauCeti/AlgebraicGeometry/Morphisms/FormallySmooth.lean` 286; `TauCeti/RingTheory/Henselian/Strict.lean` 141; `TauCeti/AlgebraicGeometry/GroupScheme/Lang/Etale.lean` 56; `TauCeti/AlgebraicGeometry/Morphisms/Etale/FormallyEtale.lean` 58; Mathlib `AlgebraicGeometry/Morphisms/Flat.lean` 155; `AlgebraicGeometry/EffectiveEpi.lean` 120; `RingTheory/Derivation/ToSquareZero.lean` 115; `TauCeti/AlgebraicGeometry/FunctorOfPoints/Infinitesimal/TangentSpace.lean` 61; `TauCeti/Algebra/Homology/Ext/BaerSum.lean` 69, 85; `TauCeti/RingTheory/Frobenius/PMonomial.lean` 143; `Mathlib/CategoryTheory/Monoidal/Cartesian/Over.lean` 34.
- Cross-roadmap citations resolved: 23 rows above, plus comparisons KTheoryFiniteLocalFields §3.0, CrystallineCohomology §CR.4.8, ReductiveGroups §7a.2 and Layer 9E, AbelianSchemesAndArithmeticModuliPartII §P1.1, GroupSchemesOverABase (its scope excludes the restricted Lie algebra over a base), DivisorClassesOnSurfacesOverFiniteFields §§10.6, 10.7 (open head); consumers AbelianDualityOnToriPartII, Parts III, IV, VI (heads) and FunctionFieldLeadingTermsPartIV (board design) cite the sections named.
- Automatic checks: dependency check `depcheck: 162 roadmaps, 1083 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line; section check `0 finding(s)` (AbelianDualityAndLifting read at its open head 71c17c1). `lake env lean` on `Suggested.lean`: three `declaration uses 'sorry'` warnings (lines 90, 98, 108), nothing else. Elaborated types of all seven declarations compared with 1.2(a) and 2.4: every binder present, generality equal. `metadata.toml`: `math.AG`, `core = true`, correct.
- Supplier additions read in full as statements: GaussManinAndKatzPCurvature §2.5 (its use of §2.2(1) needs no smoothness, checked), ReductiveGroupsPartII §RG2.3.11 (formal-étaleness lift `y·f(x′)`, open orbits, henselian lift), AbelianSchemesAndArithmeticModuli §A4.15 (functoriality, factor sets, (d)); each is general, sits at its layer's end, and cites only sections that exist.
- Downstream use: (Cart) 2.4, 13 clauses: (PB) → 1.2(a); δ, π → 1.2(a), (b), GaussManinAndKatzPCurvature §2.5; commutative group over `Spec k` and its points → AbelianDualityAndLifting Conventions (Mathlib group objects of `Over S`); `A(Frob)` → CrystalsAndSyntomicWindows §2.3; `dlog_δ` → 1.1(d), (e); `Tan`, `Frob_*` → AbelianDualityAndLifting §1.1(g); tangent basis, `coord` → CrystalsAndSyntomicWindows §2.3(g); `v^[p]` → 2.3(c); (Cross) → 2.4 Data, 2.8; strictly henselian → `TauCeti.IsStrictlyHenselianLocalRing`; smooth → Mathlib; (4) → 2.3(f); (5) → ReductiveGroupsPartII §RG2.3.11; (6)–(10) → GaussManinAndKatzPCurvature §2.5. In Lean: (5)–(10) stated, (1) statable and absent (R01), (2)–(4) need the R-module `Tan` and tangent bases.
- Downstream use: 2.8, 8 clauses: base with `p = 0` → hypothesis; smooth commutative `Y` → AbelianDualityAndLifting Conventions; `V` → AbelianDualityAndLifting §3.5(a), ShimuraCompactifications §6.18; `dV` → CrystalsAndSyntomicWindows §2.3(a); `v^[p]` → 2.3(c); `Frob_*` → AbelianDualityAndLifting §1.1(g); `ker F`, `λ` → ShimuraCompactifications §6.18, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1; invariant derivation → `TauCeti.Bialgebra.leftInvariantDerivation`. Downstream use: (Pulse)/(RV) 3.5(d), (e), 9 clauses: PID → Mathlib `IsPrincipalIdealRing`; `B` in frames → AbelianDualityAndLifting §3.6(a), AbelianSchemesAndArithmeticModuli §A2.12; `U` → AbelianDualityAndLiftingPartII §1.2(b), (c); dual pair → AbelianDualityAndLifting §1.1(b); `V`, `pc`, `ṽ`, totality → CrystalsAndSyntomicWindows §2.3(b), (h), (i); `G_B` → AbelianSchemesAndArithmeticModuli §A4.15; bends → AbelianDualityAndLifting §3.6(c); classes → AbelianDualityAndLifting §§2.4, 3.5(b), (Rig), CrystalsAndSyntomicWindows §3.4, AbelianDualityAndLiftingPartII §1.2(e); `tick` naturality → none stated (R02). Neither 2.8 nor 3.5 is statable at the pins.
- Filed text: 5 sections and 3 additions compared (board issue 45402), with the corrections F01–F03 of the earlier rounds checked against their findings; departures: R02. Beyond the filed text: 1.6, 2.7, 2.8, A4.15(d), the Lean file, the Mathlib citations in 1.1(c), 1.2(c); all reviewed above.

Overlap check: read AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartIII, CrystalsAndSyntomicWindowsPartV, AbelianDualityOnTori, PCurvature, GaussManinAndKatzPCurvature (no list of results and headings had entries). Shared objects and their owners: unit `p`-bases, `dlog`, (Cart), (Pulse) and (RV) belong to this roadmap, and the first three roadmaps cite them (Part VI also declares its own Lean predicate `IsUnitPBasis` for (PB) under another name, which belongs to Part VI's review). The `p`-th power of a derivation and rank-one `p`-curvature belong to PCurvature and are cited here. Logarithmic 1-forms belong to GaussManinAndKatzPCurvature §2.3, and the unit-`p`-basis sequence to its new §2.5. AbelianSchemesAndArithmeticModuli §A4.15 is added by two open pull requests (C03).

Source independence: 19 passages compared with 4 sources (Milne ADT III Theorem 5.6, Lemma 5.8, Example 5.9 and Proposition B.4/Corollary B.5; SGA 3 VII_A 4.2.1, 4.3, 4.3.3, 6.1 and 6.2; OAI26TCD §13.2.1 and §13.2.2; OAI26lib docstrings of the files CartierSpec, Integrator, PB, Restricted, PulseSpec and RestrictedSpec). None share wording beyond technical phrases of at most four words ("restricted Lie algebra operation", "in a generic basis"). The largest share of locators is OAI26lib's, 59 of about 86. Its arrangement compared with the library's folders: the layers are independent, and their order is the one forced by the *Needs:* lines (2.4 needs 1.1, 1.2 and 2.3; 3.5 needs 2.3, 2.4 and 2.8).

Research link: the headline targets are the characteristic-`p` inputs of OpenAI's 2026 formal route to finite `Ш` and BSD over global function fields (README Summary; OAI26TCD §13.2); classically the Cartier sequence parallels Milne ADT III 5.6 and 5.9, and 2.8 rests on SGA 3 VII_A §§4.3, 6.1–6.2 (Gabriel). Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests for the Cartier class, notes and pulses that OAI26lib carries (FunctionFieldBSD, whose end goal rests on the collection's tensor spectral points through DivisorClassesOnSurfacesOverFiniteFields). The field is algebraic geometry in characteristic `p`, and no cited author or owner matches CBirkbeck.

## Not verifiable

- The SGA 3 VII_A pages were read from the 2024 revision on P. Polo's page (running heads 469–484). Agreement with the 2011 printing (Documents Mathématiques 7) was not checked.
- CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII exist only as board texts (an accepted package and an accepted design). Their citations were checked against those texts, not against a pull-request head.
- Of OAI26lib, only `CartierSpec.lean` is in the source cache. The other files named above were read through a web reader that quotes signature fragments, not whole files.

## Source issues

- **Misprint** in MilneADT at III, §5, the remark after Lemma 5.8, printed p. 270: the source says that clause (ii) of the lemma expresses the `p⁻¹`-linearity of `C`; it should be clause (i), `C(f^p ω) = f·C(ω)`; affects nothing.

## For the human reviewers

- Licence: `HasUnitPBasis` (`Suggested.lean`, line 56) has the content of the formal library's structure `PB` (OAI26lib `SyntomicCohomology/PB.lean`, Apache-2.0), with other field names and an explicit `Fin p` sum. The rest of the file is not adapted from that library.
