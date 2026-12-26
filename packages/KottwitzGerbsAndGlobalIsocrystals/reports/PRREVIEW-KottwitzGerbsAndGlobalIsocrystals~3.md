# Review of KottwitzGerbsAndGlobalIsocrystals (pull request #7916 at 2334ce6)
**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired, and the full pass over the mathematics, the suppliers, the sources and the Lean file found no finding. There is one small correction (the Weil-number predicate of §6.6 is already in Tau Ceti and owned by another roadmap, and should be cited) and one format note, neither blocking. Two points are left for the human reviewers: two of the carrying sources are arXiv preprints, one of which has errors that the README works around, and the journal page numbers of one source could not be checked.

## C01 — The Weil-number predicate of §6.6 is the library's `TauCeti.IsWeilNumber`, which the section does not cite.

In §6.6 (`TauCetiRoadmap/KottwitzGerbsAndGlobalIsocrystals/README.md`, lines 562–564) the group `W(q)` is defined from scratch by the condition `|ρ(π)|² = q^m` at every embedding, and the `*Needs:*` line (lines 598–599) points only to CurvesOverFiniteFields §1.1, which the README itself describes as weight one. An implementer who follows that line either builds on a weight-one predicate that does not cover `π = p` (weight two, third Check) or writes a second definition of a Weil number of weight `m`.

The pinned Tau Ceti has the predicate for every integer weight: `TauCeti.IsWeilNumber q n α` in `TauCeti/NumberTheory/WeilNumber/Basic.lean` (algebraic over `ℚ`, every complex root of the minimal polynomial of absolute value `q^(n/2)`), with `IsWeilNumber.mul`, `IsWeilNumber.inv`, `IsWeilNumber.zpow` and `isWeilNumber_pow_iff`, which are the group law and the transition `π ↦ π^{n'/n}` that §6.6 uses. On main it is DeligneWeightsAndPurity §0.1, "Weil `q`-numbers of integer weight"; CurvesOverFiniteFields §1.1 is itself stated through it. The smallest change: say in §6.6 that `W(q)` is the group of the `π` with `TauCeti.IsWeilNumber q m π` for some `m` and `p^l π` integral for some `l`, add DeligneWeightsAndPurity §0.1 to the `*Needs:*` line and to the supplier contracts, and add the declaration to the list under "From Tau Ceti". No statement changes.

## N01 — The reference for Kaletha–Taïbi names only the arXiv version.

The paper is published: Doc. Math. 28 (2023), no. 4, 765–826. The entry in the References could give the journal as well and keep the sentence that sections and pages are those of arXiv:1812.11373v1, as the entries for Kaletha 2018a and 2018b do.

## Verified sound

Findings of the previous review, checked one by one at this head:

| Earlier finding | Passage at this head | Assessment |
|---|---|---|
| R01 (P1): a tensor product of simple isoshtukas need not have one type | §8.2, lines 989–993: "the tensor product of simple objects of types `a₁` and `a₂` can have several types. It is isotypic exactly when all products of a conjugate of `a₁` and a conjugate of `a₂` are conjugate"; new (weights) target, new route for the band, new Check "(several types)" | Repaired. The band target no longer rests on the false sentence; the Check reproduces `S_a ⊗ S_a ≅ S_{a²} ⊕ 𝟙 ⊕ 𝟙` (recomputed below). |
| R02 (P2): the supplier's `GaloisGerb` is not defined in characteristic `p` | §8.1, lines 908–911: "`GaloisGerb` is the notion of SchemeAndStackFoundations §1.34 for smooth kernels in characteristic `p`"; the pull request adds §1.34 at the end of Layer 1 of that roadmap; §1.25 is unchanged | Repaired. `X` is now finitely generated without `p`-torsion, and smoothness is cited from GroupSchemesOverABase §2.1, which states exactly that criterion. |
| R03 (P2): a `set_option` in `Suggested.lean` | The line is gone; `even_finrank_of_odd_weight` takes the action as an explicit argument (`Suggested.lean`, lines 143–151) | Repaired. The file elaborates under default options with the three `sorry` warnings only. |
| C01: the module docstring omits the new headlines | Docstring, lines 15–27, four bullets naming `E(K/F)`, `E_F`, `Isoc_F`, the global rigid gerb and the isoshtukas | Repaired. |

Adversarial pass. Every value below was computed in this round; "source" means the passage was read at its locator.

| Statement | Instance | One side | Other side | Result |
|---|---|---|---|---|
| 1.2 gerbs from factor sets | `Γ = C₂` on `ℂ^×` by conjugation | lift `j` with `j² = d`, `d` real; `(zj)² = z z̄ d` | split iff `d > 0`; `H² = ℝ^×/ℝ_{>0}` of order 2 | Agrees; definition and (2.1) read at Kottwitz §2.2, p. 7. |
| 1.3 automorphisms (`exists_equiv_self_equiv_cocycles`) | any `φ` over band and `Γ` | `φ(ae)(ae)⁻¹ = φ(e)e⁻¹` for `a` in the band; `u(gh) = u(g)·g u(h)` | 1-cocycle in `g = π(e)` | Agrees; needs commutative band and the induced action, both in the signature. |
| 2.1 grading from the action | `v ∈ V_x`, `e` over `σ` | `d·(ev) = e·((σ⁻¹d)(x) v) = d(σx)·ev` | `ev ∈ V_{σx}` when `D_X(K)` separates `X` | Agrees; for `X = ℤ/3` over `ℚ(i)`, `μ₃(ℚ(i)) = 1`, so it does not follow. |
| 2.1 algebraic cocycles, `J_b` | definition | pair `(ν, x)` with `x_d = ν(d)`, `Int(x_w)∘σ(ν) = ν` | Kottwitz §§2.3–2.4, p. 8; `J_b(F)` the stabilizer, §2.6, p. 9 | Agrees with the source. |
| 2.2 tensor structure | weights 2 and −1 | tensor 1, dual −2 | sums of weights | Agrees; Examples 2.2–2.3 are on p. 11. |
| 3.1 Tate–Nakayama triples | definition | weak triple and `H¹(G′, Hom(X,A)) = 0` | Kottwitz §4.1, p. 20; Lemma 6.5, p. 28; Lemma A.4, p. 85 | Agrees; Nakayama's form needs `M` torsion-free, as stated. |
| 3.3 `X*(D_F)` and `Br~` | `F` local, global | `ℚ`, `½ℤ`, `ℤ`; kernel of the sum map | Kottwitz §§10.5–10.6, pp. 47–48, and (10.3) | Agrees; transition `y_w = [L_w:K_v]x_v`. |
| 3.3 `B(ℝ,𝔾_m)` | `ν = z^n` on `W_ℝ` | `x_j x̄_j = (−1)^n` forces `n` even | `ℤ ∋ m ↦ n = 2m`, slope `n/2 = m` | Agrees with `Br~(ℝ) = ½ℤ`. |
| 4.1 sign | slope `1/3` | gerb class `+1/3`; `End(D(1,3))` invariant `2/3` | supplier: `inv[D_λ] = λ`, `D_λ ≅ End(D(−d,h))` | Agrees. |
| 4.2 odd weight, even rank (Lean headline) | action on `ℤ` trivial; by `−1` | trivial: nonsplit gives `j² = d < 0`, `d^n < 0`, quaternionic; `−1`: `H² = S¹/S¹ = 1`, and `V_n ∩ V_{−n} = 0` gives `V = 0` | rank even in each case | Agrees for both actions the explicit argument admits. |
| 5.1 localization | `Σ n_w w ↦ n_v` | Kottwitz §7.3, p. 31; Lemma 7.1, p. 32 | unique up to conjugation | Agrees with the source; §10.9, p. 49, for the limit. |
| 5.2 product formula | `½[3] − ½[∞]` over `ℚ`, `K = ℚ(i)` | `½ − ½ = 0`; over `K`: `1 − 1 = 0` | local degrees 2 and 2 | Agrees; Corollary 14.3, p. 70, assumes `G` connected, as cited. |
| 5.3 rank one | `(ℤ[V_K]_0)_G` | cokernel of `⊕ G_v^{ab} → G^{ab}` is 0 (Chebotarev) | `ℤ[V_F]_0` | Agrees; (7.13) and Lemma 7.4 read on p. 34. |
| 5.4 endomorphism algebras | `½[2] − ½[∞]` | crossed product class `+λ`; `End` the opposite | invariants `½, ½`; rank 2 | Agrees. |
| 6.1 vanishing of `H¹` | torus split by `K` | `H¹(Γ, T(F̄)) = H¹(Gal(K/F), T(K))` by Hilbert 90 over `K` | Kottwitz Lemma 14.4, p. 70, at level `K` | Agrees; the stabilizer condition of the lemma is in the definition of admissible. |
| 6.3 tensor functors | statement | `B(F,G)` ↔ classes of tensor functors | Iakovenko Proposition 6.1, p. 19 | Agrees with the source. |
| 6.4 one level | `K = ℚ(√13, √17)` | `8² ≡ 13 (17)`, `17 ≡ 2² (13)`, `17 ≡ 1 (8)`: decomposition orders 1 or 2; at 13 the number is 2 | `g = 2`, kernel of order 2 | Agrees; kernel `B_{K,S}` read at Iakovenko (10.8), p. 29. |
| 6.4 transition and limit | `E = KC`, `[C:F] = N` | `g_E` divides `[E:F]/N = [E:K]` | multiplication by `[E:K]` is 0 on `(1/g_E)ℤ/ℤ` | Agrees; this replaces the source's radical extension. |
| 6.5 fibre functors | `(−1,−1)_ℚ`; `ℚ(ζ₃)`, `ℚ(ζ₇)` | local degrees at 2: 2 and 3 | invariants `0` and `½` | Agrees; Theorem 9.1 read on p. 25. |
| 6.6 exact sequence | `K = ℚ(i)`, `p = 3` and `p = 5` | inert: `n_v = m·1`; split: `n_v + n_{v̄} = m·1` | degree `[K⁺_w:ℚ_p]`, not `[K_v:ℚ_p]` | Agrees; the printed (14.6) has `[K_v:ℚ_p]`. |
| 6.6 sum zero | any `π`, weight `m` | `Σ_{v|p} s_v[K_v:ℚ_p] = m[K:ℚ]/2` | `m·#{v | ∞}` | Agrees. |
| 7.1 local comparison | `Res_{K/F}𝔾_m`, `y = e` | `e − (e + σe)/2 = (e − σe)/2` | order 2 modulo `ℤ(e − σe)` | Agrees; `φ` read at Kaletha 2018b §3.3 and Lemma 3.1, p. 8. |
| 7.2 Check | `ℚ(i)/ℚ`, `N = 2`, `S = {2, 5, ∞}` | with support condition 1 free value; without it 8 unknowns, rank 5 | orders 2 and 8 | Agrees. |
| 7.5 image of localization | `SL₃`, `μ₃`, real place | norm is `×2` on `ℤ/3`, kernel 0 | `Hom_F(P, μ₃)` has 0 at real places | Agrees; Theorem 3.8.1, (3.30), Corollary 3.8.2 read on p. 58 of the arXiv version. |
| 7.6 middle modules | `ℝ`, `(½,½)`, `(½,−½)` | `c^{iso} = 1, 0`; `c^{rig}` nonzero twice | no factorization | Agrees; all twelve Kaletha–Taïbi locators resolve on the stated pages. |
| 7.7 `AW²`, `AWES²` | `N = 1` | `α(σ,τ)/α(σ,1)` | `α` when `α(σ,1) = 1` | Agrees; Definitions 3.1.2 and 4.2.1, Corollary 3.1.7, Theorem 4.4.2 read in arXiv:1701.01330. |
| 8.1 no group extension | `𝔽_q((t))` | `∩ K^{p^n}` = constants; `H²(Γ, 𝔽̄_q^×)` torsion and uniquely `p`-divisible | no class of order `p` | Agrees. |
| 8.1 constant extension | degree `N` | lcm of `N/gcd(N, deg v)` is `N/gcd(N, gcd deg v)` | `N` when the degrees have gcd 1 | Agrees. |
| 8.1 cohomological dimension | `L = ∪ F⊗𝔽_{q^m}`, `p ∤ m` | local degrees `m`, invariants `m/p ≠ 0` | `Br(L)[p] ≠ 0` with `cd(L) ≤ 1` | Agrees. |
| 8.2 classification | `a = (t/(t−1))^{1/2}` | `φ` has matrix with eigenvalues `±√u`; both give `u^{1/2}` | weight `a` twice, `d = 2`, rank 2 | Agrees with Theorem 11.1, p. 32. |
| 8.2 residue degree | `a = (P/t²)^{1/2}` | `φ² e = Frob(ℓ/t)(ℓ/t)e = (P/t²)e` | `deg_P = 1`, `deg_0 = −1`, rank 1 | Agrees. |
| 8.2 several types | `a = (s−1)/(s+1)` | conjugate `a⁻¹`; weights `a², 1, 1, a⁻²` | `S_{a²} ⊕ 𝟙²` | Agrees; Proposition 11.1, p. 32, as printed claims one type. |
| 8.2 band isomorphism | `L/K`, `w′ | w` | `deg_{w′}(a) = e f deg_w(a)` | transition of `Br~` | Agrees; sum is `[𝔽_K:𝔽_q]·deg(div a) = 0`. |
| 8.3 comparison | `t/(t−1)` | slopes `1, −1` | weight `[0] − [1]` | Agrees; Theorems 12.1 and 12.2 on pp. 34 and 37. |
| `GlobalWeight`, `exists_hamiltonWeight` | `ℚ`, prime `(2)`, real place | `½ − ½ = 0`; `−½ = (−1)/2` | fields `sum_eq_zero`, `arch` | Agrees; marked as a sanity check. |

- Source locators: Kottwitz 2014 (all 41 mentions resolve to the stated section and page; ten passages read), Iakovenko 2022 (all locators resolve; eight passages read), Kaletha 2018a §§3.7–3.8, Kaletha 2018b §3.3, Kaletha–Taïbi 2018 (page of every cited statement), Taïbi (numbered statements in the arXiv version).
- Library declarations opened at the pin: `GroupExtension.InducesAction` (`TauCeti/GroupTheory/GroupExtension/Basic.lean`), `exists_factorSet` and `isMulCoboundary₂_div` (`.../FactorSetOfSection.lean`), `cohomologyClass_eq_iff` and `nonempty_equiv_iff_cohomologyClass_factorSet_eq` (`.../Cohomology.lean`), `nonempty_groupExtensionEquiv` (`.../Of/FactorSet.lean`), `WeilGroupReal`, `j_sq`, `j_mul_includeComplex_mul_inv_j`, `not_rightInverse_mk'_range_includeComplex` (`TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Basic.lean`), `crossedProductClass`, `ModuleTower.subsingleton_limOne_of_isMittagLeffler`, `smoothCommHopfAlgProperty_of_charZero`, `IsWeilNumber` (C01).
- Cross-roadmap citations: 59 rows below, all resolved on main, §1.34 at this head.
- Elaboration: `Suggested.lean` elaborates at the pins with three `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `infer_instance`, `simp_all`, `aesop`) closes none of the three admitted theorems. The 14 elaborated signatures were compared with the README; no binder is lost.
- Automatic checks: the targeted build passes; the dependency check and the section check were run again and are clean (output below).
- Change audit: the pull request adds this folder and the section §1.34 with two references to SchemeAndStackFoundations, nothing else; `metadata.toml` has `core = true`; the title and description agree with the head (eight layers, the supplier table, 14 declarations of which three are admitted).
- Headlines: the real-place theorem is stated (`even_finrank_of_odd_weight`); localization and the product formula, rank one and tori, the endomorphism algebras, the limit gerb and tensor functors, fibre functors, the rigid gerb and the isoshtukas need `E(K/F)`, `Isoc_F`, `E_F`, the global rigid gerb or the category of `φ`-spaces, none of which exists at the pins; the docstring names each.
- Filed text: none found.

```text
depcheck: 154 roadmaps, 802 edges, 0 problem(s)
sections: 0 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: `B(F,G)` classifies the exact tensor functors `Rep(G) → Isoc_F` (Summary and §6.3), 6 clauses: linear algebraic `G` → Conventions and SchemeAndStackFoundations §1.24; algebraic cocycles at finite level → §2.1; canonical gerbs and the colimit → §§3.1–3.3; `Isoc_F` as a Tannakian category → §§2.2, 6.2; torsors as tensor functors → TannakianCategories §§1.3, 3.1; automorphisms `J_b(F)` → §2.1. Not statable at the pins (no `E(K/F)`).

Downstream use: realization of inner forms and the image of localization for the global rigid gerb (Summary and §§7.4–7.5), 6 clauses: finite central `Z`, connected reductive `G` → Layer 7 opening; `P` and `ξ_P` → §§7.2–7.3; cocycles and `loc_v` → §7.4 and LanglandsParametersAndPacketsDictionary §1.7; reduction to maximal tori → EndoscopicTransferAndUnitaryTraceComparison §1.9; the norm kernel and the sum of invariants → §7.5 and LanglandsParametersAndPacketsDictionary §1.8; triviality almost everywhere → §7.4. Not statable at the pins.

Downstream use: `Isoc_F` is the category of isoshtukas (Summary and §8.3), 5 clauses: global function field and its class formation → ArithmeticGaloisDuality §R02.3.2; the fpqc gerbe `E_F` → §8.1 and TannakianCategories §§3.2–3.3; `φ`-spaces, weights and band → §8.2; local classes → §§5.1, 8.2 and ClassFieldTheory Layer 6; determination by localizations → §6.4 with the change of §8.1. Not statable at the pins.

Supplier citations. Line numbers are those of `TauCetiRoadmap/<name>/README.md` on main. "read" means the statement was read in this round; the other rows were resolved to their heading in this round, and the citing text is unchanged since the round that read them.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SchemeAndStackFoundations §1.24 | line 4228 | yes | Galois descent, semilinear actions. |
| 1.2 | SchemeAndStackFoundations §1.25 | line 4284 | yes | Characteristic zero, as Layers 1–7 assume. |
| 2.1 | SchemeAndStackFoundations §1.24 | line 4228 | yes | |
| 2.2 | SchemeAndStackFoundations §1.24 | line 4228 | yes | |
| 3.1 | ClassFieldTheory §§C.3–C.4 | lines 159, 192 | yes | Fundamental classes, Tate–Nakayama. |
| 3.1 | ClassFieldTheory Layer 6, Layer 10 and Layer 11 | lines 760, 1365, 1508 | yes | Number fields for Layers 10 and 11. |
| 3.1 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | line 84 | yes | |
| 3.2 | ClassFieldTheory §C.3 | line 159 | yes | Scaled inflation. |
| 3.3 | ClassFieldTheory §10.1 | line 1367 | yes | |
| 3.3 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | line 84 | yes | |
| 3.3 | LanglandsParametersAndPacketsDictionary §1.4 | line 340 | yes, read | Same pairs `(ν, x)` on `W_F`. |
| 4.1 | ClassFieldTheory §C.3 | line 159 | yes | |
| 4.1 | VectorBundlesAndIsocrystals Layer 1 (five named units) | lines 170, 236, 252, 262, 295 | yes, read | Mixed and equal characteristic. |
| 4.1 | BunGAndNewtonStrata §§0.6, 1.9 and 1.12 | lines 70, 398, 457 | yes, §0.6 read | |
| 4.1 | ReductiveGroupsPartII §RG2.1.1 | line 1211 | yes, read | Perfect and imperfect `L`. |
| 4.1 Check | VectorBundlesAndIsocrystals Layer 1, Slope-labelled cyclic algebra | line 272 | yes | |
| 4.2 | LanglandsParametersAndPacketsDictionary §1.4 | line 340 | yes, read | |
| 5.4 | ClassFieldTheory §10.1 | line 1367 | yes | |
| 5.4 | ArithmeticGaloisDuality §R02.4.7 | line 4364 | yes, read | Number fields only; §8.1 says so. |
| 5.4 | VectorBundlesAndIsocrystals Layer 1, Arithmetic Brauer invariant and slope normalization | line 295 | yes | |
| 6.1 | ArithmeticGaloisDuality §R02.1.2 | line 164 | yes | Cited as a model of the proof. |
| 6.1 | ArithmeticGaloisDuality §R02.1.5 | line 557 | yes | |
| 6.2 | TannakianCategories §§3.1–3.3 | lines 422, 440, 458 | yes, §§3.2–3.3 read | `H²_fpqc(k, A)` classification is in §3.3. |
| 6.3 | TannakianCategories §§1.3 and 3.1 | lines 237, 422 | yes | |
| 6.4 | ClassFieldTheory §10.1 | line 1367 | yes | |
| 6.4 | ArithmeticGaloisDuality §R02.4.7 and §R02.4.2 | lines 4364, 2742 | yes | |
| 6.4 | ProfiniteCohomology Layer 7 | line 1568 | yes | |
| 6.5 | ClassFieldTheory §10.1 | line 1367 | yes | |
| 6.5 | ArithmeticGaloisRepresentations §5.9 | line 3613 | yes | |
| 6.5 | TannakianCategories §3.3 | line 458 | yes, read | |
| 6.6 | ClassFieldTheory §10.1 | line 1367 | yes | |
| 6.6 | CurvesOverFiniteFields §1.1 | line 164 | yes, read | Weight one only; see C01. |
| 7.1 | LanglandsParametersAndPacketsDictionary §§1.3 and 1.6–1.8 | lines 292, 391, 426, 462 | yes, §1.6 read | |
| 7.1 | BunGAndNewtonStrata §1.18 | line 576 | yes | |
| 7.2 | ClassFieldTheory §C.4 and Layer 11 | lines 192, 1508 | yes | |
| 7.2 | ArithmeticGaloisDuality §R02.1.5 and §R02.3.3 | lines 557, 1867 | yes | |
| 7.2 | ReductiveGroups §9D.1 | line 6158 | yes | |
| 7.3 | LanglandsParametersAndPacketsDictionary §1.6 | line 391 | yes, read | |
| 7.3 | ArithmeticGaloisDuality §§R02.1.2 and R02.4.3 | lines 164, 3060 | yes | |
| 7.3 | ProfiniteCohomology Layer 7 | line 1568 | yes | |
| 7.3 | EndoscopicTransferAndUnitaryTraceComparison §1.2 | line 84 | yes | |
| 7.4 | LanglandsParametersAndPacketsDictionary §1.7 | line 426 | yes | |
| 7.4 | EndoscopicTransferAndUnitaryTraceComparison §1.9 | line 313 | yes | |
| 7.5 | LanglandsParametersAndPacketsDictionary §1.8 | line 462 | yes | |
| 7.5 | EndoscopicTransferAndUnitaryTraceComparison §§1.2 and 1.9 | lines 84, 313 | yes | |
| 7.5 Check | ReductiveGroupsPartIII §2.0 | line 476 | yes | |
| 7.7 | ClassFieldTheory §C.3 and Layers 6 and 11 | lines 159, 760, 1508 | yes | |
| 8.1 | SchemeAndStackFoundations §§1.34, 2.11 and 2.16 | this head line 4596; main lines 5398, 5634 | yes, read | §1.34 is added by this pull request; §2.11 gives `H²_fppf(μ_n)` with `Br′[n]`; §2.16 is Tsen. |
| 8.1 | GroupSchemesOverABase §2.1 | line 269 | yes, read | Smooth iff the torsion order is invertible. |
| 8.1 | ArithmeticGaloisDuality §R02.3.2 | line 1647 | yes | |
| 8.1 | ClassFieldTheory §§C.3–C.4 and Layer 6 | lines 159, 192, 760 | yes | |
| 8.1 | VectorBundlesAndIsocrystals Layer 1 | line 166 | yes, read | Equal characteristic included. |
| 8.1 | BunGAndNewtonStrata §0.6 | line 70 | yes, read | |
| 8.1 | TannakianCategories §§3.2–3.3 | lines 440, 458 | yes, read | |
| 8.2 | VectorBundlesAndIsocrystals Layer 1 | line 166 | yes | |
| 8.2 | ArithmeticGaloisDuality §R02.3.2 | line 1647 | yes | |
| 8.2 | TannakianCategories §§3.1–3.2 and 4.1 | lines 422, 440, 514 | yes, §4.1 read | §4.1 treats a finite separable extension and an arbitrary tensor category. |
| 8.3 | TannakianCategories §§3.2–3.3 | lines 440, 458 | yes, read | |
| 8.3 | ClassFieldTheory §C.4 and Layer 6 | lines 192, 760 | yes | |

Overlap check: read LanglandsParametersAndPacketsDictionary, ArithmeticGaloisDuality, PadicHodgeTheoryPartII (the third list is empty). `B(F,G)` for `F = ℝ, ℂ`, the local group `u` and local rigid duality belong to LanglandsParametersAndPacketsDictionary §§1.4, 1.6–1.8 and are cited; inverse limits, class formations and Poitou–Tate belong to ArithmeticGaloisDuality and are cited; nothing is shared with PadicHodgeTheoryPartII. A search of the open roadmaps and of main for Tate's class `α₃`, `Isoc_F`, the global rigid gerb and isoshtukas found no other owner. The one object with another owner that is not cited is the Weil-number predicate (C01).

Source independence: 20 passages compared with 6 sources (Kottwitz §§2.2–2.6, 4.1, 7.3–7.7, 10.4–10.9, 13.3, 14.2–14.3; Iakovenko §§6, 9, 10.2, 11.1, 12.7, 14.1; Kaletha 2018a §3.8; Kaletha 2018b §3.3; Taïbi §§3.1, 4.2, 6; Kaletha–Taïbi by locator), no shared wording beyond formulas and hypotheses; largest share Kottwitz 2014, 41 of 123 mentions of the directly used sources; contents compared with Kottwitz 2014: independent (Layers 1–2 divide its §2 by object, Layer 3 joins §§4–6, 8 and 10, Layer 4 uses §13, Layer 5 goes back to §§7 and 14; the order 1.1 → 1.2 → 2.1 and 3.1 → 3.2 → 3.3 is forced by the needs lines).

Research link: the README's opening and the sources read: Kaletha 2018 uses the global rigid gerb for inner forms and multiplicity formulas; Kaletha–Taïbi 2023 compare it with Kottwitz's gerb `E_F`; Iakovenko 2022 identifies `Isoc_F` over a function field with Drinfeld's isoshtukas; Scholze 2018 §9 proposes `Isoc_ℚ` as target of a Weil cohomology theory.

Scope: mainstream mathematics — Kaletha–Taïbi, Doc. Math. 28 (2023), verified on the publisher's page in this round; Kaletha, Invent. Math. 213 (2018) and J. Eur. Math. Soc. 20 (2018), Taïbi, Algebra & Number Theory 12 (2018), Drinfeld, Funct. Anal. Appl. 22 (1988), as verified in the previous round. Kottwitz 2014 and Iakovenko 2022 are arXiv preprints whose notions these state.

Scope evidence: the field is number theory (Galois gerbs, Galois cohomology of global fields). Published mathematics: the gerbs `E(K/F)`, `E_F` and `B(F,G)` of the Kottwitz preprint are stated in Kaletha–Taïbi (§3), which is refereed; isoshtukas are Drinfeld's; the preprints count together with these. Personal mathematics: no author or repository owner among the sources matches `hanjiadong0`. Importance and fit: the lowest layer stands on the pinned factor-set classification of group extensions, the crossed-product Brauer class and the real Weil group.

## Filed text

Filed text: none found.

## Not verifiable

- The journal page numbers given for Taïbi 2018 (Algebra & Number Theory 12): the publisher's copy could not be fetched through the sources service; every cited numbered statement was found under the same number in arXiv:1701.01330, whose pages differ from the journal's.
- Drinfeld 1988, Tate 1966, Langlands–Rapoport 1987, Kottwitz–Shelstad 1999 and Milne 2003 are cited through later texts, as the References say; the originals were not read.
- Kaletha 2018a and 2018b were read in the arXiv versions the README names; the Springer page for the first did not load in this round.

Automatic checks set aside as false positives: the remark that the signature of the real-rank theorem contains a `letI`. It installs the explicit action of `Gal(ℂ/ℝ)` on `ℤ`, for which no instance exists; an instance binder in its place draws a linter warning, so the suggested repair would break the rule that `sorry` is the only warning. The statement is what the README says for either action (row 4.2 of the table).

## Source issues

- **Error** in Iakovenko 2022 at Proposition 11.1, printed p. 32: the source says the tensor product of isotypic `φ`-spaces of types `a₁`, `a₂` is isotypic of type `a₁a₂`; it should require that all products of conjugates are conjugate, else several types occur; affects a stated result.
- **Gap** in Iakovenko 2022 at Lemma 10.2, printed pp. 30–31: the source takes a radical extension `E/K` and uses it as Galois over `F` with all places of `S_K` non-split; it should justify normality over `F` and the local degrees; affects the proof.
- **Misprint** in Iakovenko 2022 at (14.6), printed p. 42: the source says the weight term has the degree of `K_v` over `ℚ_p`; it should be the degree of `K⁺_w`, which differs when `w` does not split in `K`; affects a stated result.

## For the human reviewers

- Kottwitz 2014 (Layers 1–5, 8) and Iakovenko 2022 (Layers 6, 8) are arXiv preprints. The README departs from Iakovenko's printed text in four places (§§6.2, 6.4, 6.6, 8.2) and gives its own routes; an expert reading of those routes is advisable.
- The journal pagination of Taïbi 2018 in §§7.3, 7.4 and 7.7 was not checked against the publisher's copy; the statement numbers were.
