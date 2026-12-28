# Review of CrystalsAndSyntomicWindowsPartII (pull request #9836 at 914256a)
**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (clause (1) of the Cartier class is now a theorem of `Suggested.lean`, and `tick` is stated to commute with ring maps), and the whole roadmap, its three supplier additions and its four Lean theorems were checked again: the statements hold on every instance computed, every supplier citation resolves to a section that states what is used, and no theorem is padding. There are two small corrections (one sentence of the description is out of date; one Check of 2.8 does not say over which ring it speaks) and one format note, none blocking. One licence fact is left for the human reviewers.

## C01 — The description still says that CrystalsAndSyntomicWindows is not yet a pull request

The description says: "Two suppliers, CrystalsAndSyntomicWindows (§§1.1, 2.3 and 3.4) and AbelianDualityAndLiftingPartII (§§1.1(b) and 1.2(b)–(e)), come earlier in the merge order but are not yet pull requests". CrystalsAndSyntomicWindows is now added by an open pull request (#9840), and its head has §§1.1(a), (c), (h), 2.3(a)–(i) and 3.4 as this roadmap cites them; only AbelianDualityAndLiftingPartII is still without one. A reader takes from the sentence that two suppliers cannot be read. Text that would be right: "CrystalsAndSyntomicWindows (§§1.1, 2.3 and 3.4) is an open pull request that must merge first; AbelianDualityAndLiftingPartII (§§1.1(b) and 1.2(b)–(e)) comes earlier in the merge order but is not yet a pull request."

## C02 — The elliptic-curve Check of 2.8 does not say over which ring the tangent vector is taken

In the Checks of 2.8 (line 774): "so the `p`-power of a nonzero tangent vector is nonzero exactly when `E` is ordinary." Tangent vectors in this roadmap live over any ring `R` with `p = 0`, and there the sentence fails: for `E` ordinary and `R = 𝔽_p[η]/(η²)`, the vector `v = η·b` (`b` a basis vector) is nonzero and `v^[p] = η^p·b^[p] = 0` by 2.3(c). Over a field, or a reduced ring, it holds: `Frob_*` is injective in coordinates and `dV` is nonzero exactly for `E` ordinary. Adding "over a field" (as the Layer 3 example does with "at a field point") makes the Check say what it tests.

## N01 — Some *Needs:* lines still name suppliers without the ids of their sections

The *Needs:* lines of 1.2, 2.3, 2.4, 2.8 and 3.5 name CrystalsAndSyntomicWindows and AbelianDualityAndLiftingPartII only as "the sections … that the Dependencies of this layer list", and cite DerivedDeRhamCohomology §0.27 and AbelianSchemesAndArithmeticModuli §A2.12 as "Layer 0" and "Layer A2" with the section in words. The Dependencies paragraphs do give the signed ids. Now that CrystalsAndSyntomicWindows has an open head, its ids (§§1.1, 2.3, 3.4) could go on the *Needs:* lines; the others when their sections can be read.

## Earlier findings

- R01 — repaired: `Suggested.lean` now has `cartier_frob_injective` (line 101), the docstring's first bullet is narrowed to "Clauses (2)–(4) of (Cart)", and 2.4 says "Clause (1) is `cartier_frob_injective`, stated for every commutative group object `A` of the schemes over `Spec k`". It elaborates with `sorry` as its only warning.
- R02 — repaired: Conventions, *Frames* (line 74): "it is additive in `u` (`tick(uu′) = tick(u) + tick(u′)`), commutes with ring maps (`tick(φ[ε](u)) = φ(tick(u))` …) and vanishes on units of `R`."
- C01 — repaired as written then (the description now names the two suppliers, the three supplier sections and "four theorems"); one of its sentences has since gone out of date: C01 above.
- C02 — repaired: the bullet on Parts V and VII is gone; Part V's head does not cite this roadmap.
- C03 — not repaired: deferred (D01).
- C04 — repaired: "For an elliptic curve `E` over `𝔽_p` and `R` with (PB), (Cross) holds for `J = dV` by 2.8".
- N01 — not changed: N01 above.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: `tick` | `(a+bε)(c+dε)`; ring map `φ` | `(ac)⁻¹(ad+bc) = b/a + d/c`; `tick(φa + φb·ε) = φ(a)⁻¹φ(b) = φ(b/a)` | holds, now stated | none |
| 1.1(b) chain formula | `p = 2` general; `p = 3`; `a = x`, `E = d/dx` | `D²x_0 = Da·x_1 + a²x_2`; `3a·Da·x_2` vanishes mod 3; `(x·d/dx)^p(x) = x` vs `0` without correction | holds | none |
| 1.1(b)(ii) | `p = 2`, unit `u` | `(u⁻¹Du)² + D(u⁻¹Du) = u⁻²(Du)² + u⁻¹D²u − u⁻²(Du)² = u⁻¹D²u` | holds | none |
| 1.2(a), (b) `π`, `δ` | `𝔽_2[T^(±1)]`, `x = 1+T`; zero ring; perfect ring | `c = (1,1)`, `πx = 1`, `δx = T = x − (πx)²`; singleton; `t = (t^(1/p))^p = 1^p·t` | holds; perfect excluded | none |
| 1.2(d) constants | `D = δ` on `𝔽_p[T^(±1)]` | `D(t^i x) = i·t^i x + t^i Dx`, `ker(D−i) = t^i·ker D`, `ker δ = 𝔽_p[T^(±p)]` | holds | none |
| 1.2(e) localisation | relation `Σ(c_i/m)^p t^i = 0` | `n^p·Σc_i^p t^i = Σ(n c_i)^p t^i = 0`, so `n c_i = 0` | holds | none |
| 1.6 finite unit p-bases | `(T, T²)`, `p = 2` and `p > 2`; `k[T_1^±, T_2^±]` | `T² = T²·1 = 1²·t_2`; `T² = t_1² = t_2`; `ker δ_1 = k[T_1^(±p), T_2^±]` larger than the intersection | Checks true | none |
| 2.3(b) scaling | `𝔾_a`, `D = d/dT`, `a = T`, `v = 1` | LHS `(TD)^(p−1)(T) = T`; RHS `T^p·0 + T`; `0` without correction | holds | none |
| 2.3(d) coordinates | `𝔾_m`, `v = x⁻¹Dx`; local ring, non-unit `m` | `Θ_D v = v^p + D^(p−1)v` is 1.1(b)(ii); `m = (m−1) + 1`, unit plus 1 | holds | none |
| 2.3(e) | `F = r·z·d/dz` on `R[z^±]` | `Fz = rz`, `F²z = r²z`, `F^p z = r^p z`, so `v^[p] = v^p`; `𝔾_a`: `0` | zero and identity models excluded | none |
| 2.4(2) | `y` over `s″`, `Frob∘s″ = s′` | injectivity of `X(Frob)` for `X = Spec k` gives `s″ = s` | holds | none |
| 2.4(3) | `v ∈ Tan_(s′)`; `𝔾_m`, `J = 0`, `a = T` | `coord Θ_δ v = (coord_s Jv)^(p) + coord v − (π coord v)^(p)`; `C(dlog T) = π(1) = 1 ≠ 0` | (Cross) needed | none |
| 2.4(4) | `μ_p`, `J = id`, reduced `R` | `μ_p(R) = 1`, `dlog = 0`, `C(1) = π(1) − 1 = 0` | smoothness needed | none |
| 2.4(5), `cartier_surjective` | `I = ∅`; `I = 1`, `L = id`; `𝔽_p[T^±]` | singleton; `y = x^p`, `x^p − x = −c` gives `πy − y = c`; constant term of `πb − b` is `0` | henselian needed | none |
| 2.4, `𝔾_a`, `J = 0` | `x` with `πx = 0` | `δ(Σ_(i≠0) i⁻¹c_i^p t^i) = x`; `ker δ` = `p`-th powers; `π(x^p) = x` | exact for every (PB) ring | none |
| `cartier_frob_injective` | `R = 𝔽_p[T^±]`; `𝔽_p[ε]/ε²` (no (PB)), `X = 𝔸¹` | Frobenius injective on every `O(U)`, identity on points; `ε ↦ ε^p = 0` and `0 ↦ 0`: two points, one image | true; reducedness used | none |
| `cartier_units_complex` | zero ring; `a = cT^n` | all conjuncts trivial; `a⁻¹·euler a = n`, zero iff `p ∣ n` iff `p`-th power; `π(n) = n` | true | none |
| `cartier_units_exact` | strictly henselian `R` | `b = x^p`, `πb − b = x − x^p = c`; (9) by PCurvature §2.3 with `D = t⁻¹δ`, `D^(p−1)(t⁻¹) = −t^(−p)` | true | none |
| 2.4 Nearest text | `X = Spec 𝔽_p[T^±]`, `N = μ_p`, `ω = dT/T` | twisted: both sides `(T − T^p)e⊗ω`; plain: `(T^p − T^(p²))` vs `(T − T^p)` | twist needed, as the source says | none |
| 2.7 étale form | `R′ = R[x]/(x^p − x + 1)` | derivative `−1`, étale; `π(x^p) − x^p = x − x^p = 1` | exact as sheaves, not on sections | none |
| 2.8 identity | `𝔾_m`, `v = T`; `𝔾_a`; free `H`, derivation `d` | `T^p = Frob_*(T)`, `dV v = T`; `0 = 0`; `d^(⊗p)∘N = p!·d^(⊗p) = 0`, `d^(⊗p)(c·h^(⊗p)) = c·d(h)^p` | holds; twist needed | none |
| 2.8 Check (C02) | `E` ordinary, `R = 𝔽_p[η]/η²`, `v = ηb` | `v ≠ 0`, `v^[p] = η^p b^[p] = 0`; over a field `v^[p] ≠ 0` | ring not named | C02 |
| 3.5(c) (vectors) from (b) | `e = i(w)` | `τ_D(i(w^(p)), y, a) = dlog a − 0 − w^(p)·coord_t(dlog y)` | consistent | none |
| 3.5(c) (Cartier) with (vectors), (pc on vectors) | `e = i(w)`, `a = 0`, `D^p = D` | `P − D^(p−1)P − P^p = ((w^(p)·c) − w·coord_s(dV v))^p = (pc(i w)·c)^p` | laws agree | none |
| 3.5 rank zero | `X = Y = 0`, `n = 0` | `P = u⁻¹Du`; `P − D^(p−1)P − P^p = 0` by 1.1(b)(ii) with `D^p = D` | consistent | none |
| 3.5(d), (e) statuses | filed text §5; classes | (Pulse) given (Dual), (Rig), (FV), (AS); (RV) given (Dual), (Rig), (UV), (Pulse) | as filed | none |
| GaussManinAndKatzPCurvature §2.5 | `𝔽_2[ε]/ε²`, `t = 1+ε`; `b = a⁻¹δa`; `b = c^p t^i` | `0 = 0²·1 = ε²·1`; `(δ−b)^p = δ − b^p − δ^(p−1)b` gives `πb = b`; `D^(p−1)(t^(i−1)) = 0` for `0 < i < p` | holds | none |
| ReductiveGroupsPartII §RG2.3.11 | lift `x̃ = y·f(x′)`; `𝔾_m`, `f = x^p`; `q = 1`; `ℤ/2` | reduces to `Φ(x)f(x) = x`; `Φ = x^(1−p)` onto; `Φ = 0`; `Φ = 1` | holds, hypotheses needed | none |
| AbelianSchemesAndArithmeticModuli §A4.15 | `Y = α_p`, `X = 0`; `μ_p/ℤ`; trivial `B` | `0 → O → O² → O → 0`, `G_B = 𝔾_a`; `Lie = {b : pb = 0}`, `0` vs `𝔽_p`; `X × V(ω_Y)` | holds | none |
| one-tactic probe | `simp`, `rfl`, `infer_instance`, `exact?` on the four theorems | all four fail on all four goals | not padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PCurvature §§0.3 and 1.4 | main | yes | `pPow`, `pPow_smul`, rank-one formula, `pow_add_iterate_eq_of_unit` |
| 1.1, 2.3, 3.5 | AbelianDualityAndLifting §1.1 | open head | yes | (b) pairings, (f) representing classes, (g) tangent modules |
| 1.2, 1.6 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases of fields |
| 1.2, 1.6 | DerivedDeRhamCohomology Layer 0 (§0.27) | open head (ResolutionInPositiveCharacteristicPartV) | yes | p-basis of a ring, Cartier coefficients additive with `c_e(a^p r) = a·c_e(r)` |
| 1.2, 1.6 | DerivedDeRhamCohomology Layer 0 (*p-bases of rings*) | open head (ResolutionInPositiveCharacteristicPartII) | yes | (a) reduced, localisation; (b) derivations; (d) lifting |
| 1.2 | PCurvature §§2.0 and 2.1 | main | yes | comparison only |
| 1.2, 1.6 | SchemeAndStackFoundations §0.29 | main | yes | relative Frobenius of an étale morphism |
| 1.2, 2.4 | GaussManinAndKatzPCurvature §2.5 | this pull request | yes | clauses 1, 3, 4, 5 |
| 1.2 | CrystalsAndSyntomicWindows (§1.1(a), (c), (h), by the Dependencies) | open head | yes | punctured line, `δ` on the lifts, `ε_∞ = −1` |
| 1.2 | AbelianDualityAndLiftingPartII (§1.1(b), by the Dependencies) | board design | yes | reductions at `p` |
| 2.3 | PCurvature §§0.2 and 0.3 | main | yes | restricted Lie algebras |
| 2.3, 2.4, 2.8, 3.5 | CrystalsAndSyntomicWindows (§2.3(a)–(i), by the Dependencies) | open head | yes | tangent maps, `Fr`, `V` for smooth `A`, tangent bases, `pc` with totality, `ṽ` |
| 2.4 | PCurvature §2.3 | main | yes | local ring, `D^p = 0`, `Dx = 1` |
| 2.4 | ReductiveGroupsPartII §RG2.3.11 | this pull request | yes | case `𝔾_aⁿ`, `q = p` |
| 2.8 | ShimuraCompactifications §6.18 | main | yes | `V∘F = [p]`, `ker F` finite locally free and `V` unique for smooth `G`, agreement on affine groups |
| 2.8 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 | main | yes | `V` by symmetric tensors for flat affine groups over a ring |
| 2.8, 3.5 | AbelianDualityAndLifting §3.5 | open head | yes | (a) Verschiebung, (b) (FV) |
| 3.5 | AbelianDualityAndLifting §§2.4 and 3.6 | open head | yes | (Dual); frames `(L, l, r)`, bends, existence in (c) |
| 3.5 | AbelianSchemesAndArithmeticModuli §§A4.2 and A4.15 | main; this pull request | yes | `E(A)`; (a)–(d) |
| 3.5 | AbelianSchemesAndArithmeticModuli Layer A2 (§A2.12) | open head (AbelianDualityAndLifting) | yes | rows, Baer sums |
| 3.5 | CrystalsAndSyntomicWindows (§3.4, by the Dependencies) | open head | yes | (AS) with totality (4) |
| 3.5 | AbelianDualityAndLiftingPartII (§1.2(b), (c), (e), by the Dependencies) | board design | yes | cocycle form, universality, (UV) |
| GaussManinAndKatzPCurvature §2.5 | its §2.2; PCurvature §§0.3, 1.4 and 2.3 | main | yes | inverse Cartier map for any `S`-scheme; Hochschild, rank one, horizontal units |
| ReductiveGroupsPartII §RG2.3.11 | its RG2.3.7 | main | yes | *lang-theorem*; the [Milne AG] locator is the one RG2.3.7 gives |
| AbelianSchemesAndArithmeticModuli §A4.15 | its A4.2, A2.12; SchemeAndStackFoundations §1.15 | main; open head; main | yes | universal vector extension, rows, torsors |

Downstream use: the Cartier sequence (2.4), 12 clauses: (PB), `δ`, `π` → 1.2(a), (b); group over `Spec k` and its points → AbelianDualityAndLifting Conventions (Mathlib group objects of `Over S`); `A(Frob)` → CrystalsAndSyntomicWindows §2.3; `dlog_δ` → 1.1(e); `Tan`, `Frob_*` → AbelianDualityAndLifting §1.1(g); tangent basis → CrystalsAndSyntomicWindows §2.3(g); `v^[p]` → 2.3(c); (Cross) → 2.4 Data, 2.8; strictly henselian → `TauCeti.IsStrictlyHenselianLocalRing`; (4) → 2.3(f); (5) → ReductiveGroupsPartII §RG2.3.11; (6)–(10) → GaussManinAndKatzPCurvature §2.5. In Lean: (1), (5)–(10) stated and elaborated; (2)–(4) need the `R`-module `Tan` and tangent bases, which the pins lack.

Downstream use: `v^[p] = Frob_*(dV v)` (2.8), 7 clauses: base with `p = 0` → hypothesis; smooth commutative `Y` → AbelianDualityAndLifting Conventions; `V` → AbelianDualityAndLifting §3.5(a), ShimuraCompactifications §6.18; `dV` → CrystalsAndSyntomicWindows §2.3(a), (b); `v^[p]` → 2.3(c); `Frob_*` → AbelianDualityAndLifting §1.1(g); symmetric-tensor form → FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1. Not statable at the pins (no `v^[p]`).

Downstream use: (Pulse) and (RV) (3.5(d), (e)), 9 clauses: principal ideal domain → Mathlib; `B` in frames → AbelianDualityAndLifting §3.6(a), AbelianSchemesAndArithmeticModuli §A2.12; `U` → AbelianDualityAndLiftingPartII §1.2(b), (c); dual pair → AbelianDualityAndLifting §1.1(b); `V`, `pc`, `ṽ` → CrystalsAndSyntomicWindows §2.3(b), (h), (i); `G_B` → AbelianSchemesAndArithmeticModuli §A4.15; bends → AbelianDualityAndLifting §3.6(c); classes → AbelianDualityAndLifting §§2.4, 3.5(b), CrystalsAndSyntomicWindows §3.4, AbelianDualityAndLiftingPartII §1.2(e); `tick` and its naturality → Conventions. Not statable at the pins.

- Source locators checked against the text (13): MilneADT III Theorem 5.6 (line 9663, printed p. 268), Lemma 5.8 with the twisted action (lines 9703–9715, pp. 269–270), Example 5.9 (line 9722, p. 270), Proposition B.4 and Corollary B.5 (lines 11279, 11317, pp. 314–315); SGA3-VIIA 4.2.1, 4.3, 4.3.3, 6.1, 6.2 (lines 1251, 1280, 1344, 1873, 1898; running heads 470–483); OAI26TCD §13.2.1 (line 3170, p. 64), §13.2.2 and Lemma 13.7 (lines 3197, 3226, 3241–3253, pp. 64–65); OAI26lib `CartierSpec.lean` (lines 41–96: the ten fields with the hypotheses as 2.4 places them).
- Library declarations opened at the pins (48): every Mathlib and Tau Ceti name of the two supplier lists and of the three additions exists, among them `Derivation.pPow` and `Derivation.pPow_smul` (`TauCeti/RingTheory/Derivation/PPow.lean`), `Derivation.exists_unit_horizontal_iff` (`.../PCurvature/RankOne.lean`), `TauCeti.IsStrictlyHenselianLocalRing` (`TauCeti/RingTheory/Henselian/Strict.lean`), `TauCeti.sum_pow_mul_pMonomial_bijective`, `IsBaseChange.basis` (`Mathlib/RingTheory/TensorProduct/IsBaseChangeFree.lean`), `AlgebraicGeometry.Flat.epi_of_flat_of_surjective`.
- Cross-roadmap citations resolved: the 25 rows above, the comparisons (KTheoryFiniteLocalFields §3.0, CrystallineCohomology §CR.4.8, ReductiveGroups §7a.2 and Layer 9E, AbelianSchemesAndArithmeticModuliPartII §P1.1, GroupSchemesOverABase), DivisorClassesOnSurfacesOverFiniteFields §§10.6 and 10.7 (open head), and the consumers' heads.
- Automatic checks, run again at this head: dependency check `depcheck: 164 roadmaps, 1106 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line; section check `sections: 0 finding(s)` (AbelianDualityAndLifting read at its open head f3fbafb). Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings (lines 101, 114, 122, 132), nothing else. The eight elaborated types compared with 1.2(a) and 2.4: every binder present; `cartier_frob_injective` takes `k` and `R` in one universe and `CharP R p`, as 2.4 says.
- Supplier additions read as statements: each sits at the end of its layer in one hunk, adds no list line, carries no record line, and cites sources only by locators its supplier already gives. `metadata.toml`: `math.AG`, `core = true`.
- Filed text: 5 sections and 3 additions compared (board issue 45402); departures: none. Beyond the filed text: 1.6, 2.7, 2.8, §A4.15(d), the Lean file, the Mathlib citations of 1.1(c) and 1.2(c), the twisted action in the Nearest text of 2.4.

Overlap check: read AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartV, AbelianDualityOnTori, PCurvature, GaussManinAndKatzPCurvature (the list by results and headings is empty). Unit `p`-bases, `dlog`, (Cart), (Pulse) and (RV) are owned here and cited by the first two; the logarithm of CrystalsAndSyntomicWindows §2.3(a) is another notion, as both texts say; `D^p` and rank-one `p`-curvature are PCurvature's; the sequence of units is GaussManinAndKatzPCurvature §2.5; nothing has two owners.

Source independence: 17 passages compared with 4 sources (Milne III 5.6, 5.8, 5.9, B.4, B.5; SGA 3 VII_A 4.2.1, 4.3, 4.3.3, 6.1, 6.2; OAI26TCD §§13.2.1, 13.2.2; the docstring and fields of OAI26lib `CartierSpec.lean` against the Summary, 2.4 and four Lean docstrings), none shared beyond five-word technical phrases; largest share OAI26lib, 59 of about 73 locators; its folders compared: independent, the order being forced by the *Needs:* lines (2.4 needs 1.1, 1.2, 2.3; 3.5 needs 2.3, 2.4, 2.8).

Research link: the headline targets are the characteristic-`p` inputs of OpenAI's 2026 formal route to finite `Ш` and the Birch and Swinnerton-Dyer formula over global function fields (README Summary; OAI26TCD §13.2); the Cartier sequence parallels Milne (2006), III 5.6 and 5.9, and 2.8 rests on Gabriel, SGA 3 VII_A §§4.3, 6.1, 6.2. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests for the Cartier class, notes and pulses that OAI26lib carries; 2.8 is their general form, from SGA 3 VII_A (SMF, 2011). The field is algebraic geometry in characteristic `p`, and no cited author or owner matches CBirkbeck.

## Not verifiable

- The SGA 3 VII_A pages were read in the 2024 revision on P. Polo's page (running heads 470–483); agreement with the 2011 printing was not checked.
- AbelianDualityAndLiftingPartII exists only as an accepted design on the board; its citations were checked against that text, not against a pull-request head.
- Of OAI26lib only `CartierSpec.lean` is in the source cache; the other files named in the Provenance section were not opened in this round.
- DerivedDeRhamCohomology §0.27 is the section this roadmap describes only if the pull request of ResolutionInPositiveCharacteristicPartV merges before the other open pull requests that give that id to *p-bases of rings*; the merge-order paragraph of the description has it first.

## Source issues

- **Misprint** in MilneADT at III, §5, the remark after Lemma 5.8, printed p. 270: the source says that clause (ii) of the lemma expresses the `p⁻¹`-linearity of `C`; it should be clause (i), `C(f^p ω) = f·C(ω)`; affects nothing.

## For the human reviewers

- Licence: `HasUnitPBasis` (`TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/Suggested.lean`, line 62) plays the part of the formal library's structure `PB` (OAI26lib, Apache-2.0; used in `CartierSpec.lean` line 38), and the four theorems state fields of its class `Cartier` in another form.
