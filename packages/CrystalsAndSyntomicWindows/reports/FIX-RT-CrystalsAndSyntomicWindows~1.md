# FIX-RT-CrystalsAndSyntomicWindows~1

This round answers the two red-team passes of round 1:

- RT-CrystalsAndSyntomicWindows~1a: needs_changes, findings F01 and F02, small corrections C01–C03, format notes N01–N03.
- RT-CrystalsAndSyntomicWindows~1b: accepted, no finding, small corrections C01–C04, format notes N01–N03.

1b/C01 is the same defect as 1a/F02, so one section settles both. Nothing was changed for the
"For the human reviewers" sections, the scope warning, or the questions to the author.

Files changed:
- `packages/CrystalsAndSyntomicWindows/README.md`
- `packages/CrystalsAndSyntomicWindows/additions/jouanolou-device.md`

Files unchanged: `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json`.

## RT-CrystalsAndSyntomicWindows~1a/F01 (P2) — applied

Old: AbelianDualityAndLiftingPartII §1.1(a) was cited for the extension property, `W/pⁿW ≅ A/pⁿA`, the weak completeness of `W`, the regularity of `p` and the units `1 − pa`. New: these facts are cited to clause (a) of "the section on weak completeness relative to a subring at the end of AdicSpacesPartIV Layer F1". §1.1(a) keeps the definitions and clauses (i)–(v).

Where the change was made:
- the opening of 1.2;
- the routes and *Needs:* lines of 1.1(c), 1.1(e), 1.2(b), 1.2(c), 1.2(d), 1.2(g) and 1.6;
- the Dependencies of Layer 1;
- the Conventions sentence ("restates them" is replaced by what each clause takes);
- `## Scope and ownership`;
- the contracts for AbelianDualityAndLiftingPartII and AdicSpacesPartIV.

Evidence. I read the AbelianDualityAndLiftingPartII package at its board head (`packages/AbelianDualityAndLiftingPartII/README.md`, commit 01471a9).
- Its §1.1(a) defines the objects by reference to AdicSpacesPartIV §F1.19 and proves (i)–(v).
- Its (ii) takes only functoriality, the bijection `A → W` for weakly complete `A`, and the completion for `C = A` from §F1.19(a).
- The quotients, the weak completeness of `W`, the unique extension, the regularity of `p`, the units `1 − pa` and the integral clause are all stated in that package's unit `additions/addition-5-weak-completeness-relative.md`, which is AdicSpacesPartIV §F1.19(a).
- On main, AdicSpacesPartIV Layer F1 ends at §F1.18, so the unit is not there yet. The citation therefore keeps the layer-and-title form that 1.2(a) already used, and the section check accepts it.
- The accepted design restated these facts in its §1.1(a)(ii). Citing the AdicSpacesPartIV section directly is correct under both texts.

The same pattern also occurred in 1.2(i) and 1.2(j). Their remark that `(R, ker φ)` is henselian cited AbelianDualityAndLiftingPartII §3.5(d), whose statement gives only the lifting. The henselian property is in its route.
- Fix: the remark now derives it from statements. The kernel lies in the Jacobson radical (the units `1 − pa`). §3.5(d), second statement with `A = R`, gives the lifting along `φ`. §2.3(a) says such a henselian surjection has a henselian kernel.
- §2.3(a) was added to the *Needs:* line of 1.2(i), the Dependencies, the Conventions list, the Scope and the contract.
- §2.3(a) and §3.5(d) read the same in the accepted design (lines 398 and 610 there) and at the package head.

## RT-CrystalsAndSyntomicWindows~1a/F02, RT-CrystalsAndSyntomicWindows~1b/C01 (P2) — applied

Old (3.4(h)): "`Rⁿ` as the vector group `Z = 𝔾_aⁿ` with its coordinates (SchemeAndStackFoundations §2.9)". New: the filed citation stays, and the sentence adds:
- `Z` is the affine space `𝔸ⁿ_R`, Mathlib `AlgebraicGeometry.AffineSpace`;
- its addition is Tau Ceti `AlgebraicGeometry.AffineSpace.commRingObjAsOver`, with points `Tⁿ`;
- its sheaf of points is the `n`-th power of §2.9's `𝔾_a`;
- it is smooth of relative dimension `n` (`AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension`), with connected fibres.

Evidence:
- SchemeAndStackFoundations §2.9 on main (8c4420f) defines `bigSheaf F` and the abelian sheaf `𝔾_a`. It states no group scheme `𝔾_aⁿ`.
- Pins, Mathlib: `AlgebraicGeometry.AffineSpace` and `AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension` (`SmoothOfRelativeDimension (Nat.card n) (𝔸(n; S) ↘ S)`).
- Pins, Tau Ceti: `commRingObjAsOver` (AffineSpace/Ring.lean). Its points form the ring `Γ(T, O_T)ⁿ`, by `homAsOverRingEquiv`.

Other places with the same pattern:
- 3.7's conclusion asserted that `V(F_S^* ω_{A^∨})` is smooth with connected fibres, with no citation. It now cites `TauCeti.AlgebraicGeometry.totalSpaceFreeIso`: the vector group of a free module is `𝔸^g` as an additive group scheme. Smoothness comes from the same Mathlib instance.
- The Scope bullet, the §2.9 contract and the Dependencies of Layer 3 now cite §2.9 for the sheaf.
- `AffineSpace` and `totalSpaceFreeIso` were added to the Mathlib and Tau Ceti contracts.

## Small corrections and format notes

All were applied except 1a/N01 and 1b/C03, which are remarks with nothing to edit. None is disputed.

Review 1a:
- C01: 3.7 gains a paragraph saying that constant relative dimension is no restriction. The dimension is locally constant, `S` splits into open and closed pieces, and §A4.2 base change and the locality of (c) give the statement for every abelian scheme. The Summary and the docstring of `Suggested.lean` are then exact as they stand.
- C02: 1.1(e) names Mathlib `WittVector.isAdicCompleteIdealSpanP` (perfect `k`, `CharP k p`) together with AbelianDualityAndLiftingPartII §1.1(a)(i). The name is on its *Needs:* line and in the Mathlib contract.
- C03: the *Needs:* line of 2.3(e) and the Dependencies of Layer 2 now cite AbelianDualityAndLiftingPartII §1.2 (clause (c)).
- N01: no edit. On main, Layer 4 of SchemeAndStackFoundations ends at 4.26, so 4.27 is the next free id and the worker's check requires it. Whichever adder merges second renumbers its addition and its citations.
- N02: "§3.3 there" and "§3.4 there" now read AdditivePolynomialsAndWoundUnipotentGroups §3.3 and §3.4 (Comparison of 3.4(d)). "§RD.0.4 there" now reads PadicDifferentialEquationsAndRigidCohomology §RD.0.4 (Comparison of 1.1(h)).
- N03: the unit now says what it takes from each section: §2.3 for the class of a torsor in the first cohomology, which is trivial exactly when the torsor has a section, and §2.6 for the vanishing of higher quasi-coherent cohomology on affine schemes.

Review 1b:
- C02: the Check of 3.4(d) is replaced by one that can fail. `K[w]/(w^p)` with `w` primitive has independent `1, …, w^(p−1)` and `w^p = 0`, so the bound is sharp. The route's step to exponent `p` multiplies by `p = 0`. The `K(0) ≅ R` half is kept.
- C03: same remark as 1a/N01; no edit.
- C04: the second Check of 1.1(g) now points to "the first Check of (f)".
- N01: in both Dependencies paragraphs, the bare ids in parentheses are now written "(clause (a) of the first and clause (c) of the second)", and likewise for 1.2(i).
- N02: 1.1(l) left the *Needs:* line of 2.3(g). The Dependencies of Layer 2 say "its Check also uses 1.1(l)".
- N03: "every condition is empty" now reads "every condition holds trivially".

## Checks

- **Lean.** `lake env lean packages/CrystalsAndSyntomicWindows/Suggested.lean`, run from the content checkout, exited 0. Its only output: `Suggested.lean:58:8: warning: declaration uses 'sorry'`. The file is unchanged.
- **`#check @…`.** All three declarations were checked in one scratch copy, elaborated once:
  - `boxIdeal`: `(R) [CommRing R] {I} [Fintype I] ℕ (I → I → R) → Ideal (MvPolynomial I R)`;
  - `BoxAlgebra`: the same binders;
  - `exists_basis_boxMonomials`: keeps `[CommRing R]`, `[Fintype I]` and `1 < p`, with the basis indexed by `I → Fin p`.

  All three agree with README 1.5, and nothing changed.
- **New library names.** Each name cited in the README was checked at the pins:
  - Mathlib, elaborated in a scratch file: `WittVector.isAdicCompleteIdealSpanP`, `AlgebraicGeometry.AffineSpace` and `AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension`.
  - Tau Ceti, by their declarations in the pinned sources: `AlgebraicGeometry.AffineSpace.commRingObjAsOver` (namespace `AlgebraicGeometry.AffineSpace`, AffineSpace/Ring.lean:105) and `TauCeti.AlgebraicGeometry.totalSpaceFreeIso` (VectorBundle/TotalSpace/AffineSpace.lean:91).
- **Dependency check** (`gate --depcheck … --movable`): `depcheck: 157 roadmaps, 1029 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`):

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
  sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **README scans.** The worker's latex, tex-residue, pull-request-number, process-residue, private-path, layer-id, target-id and long-fence scans found nothing in the README or the unit. Neither file contains gap wording or an HTML comment.

## Adversarial pass (changed statements)

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1(c): `GW = B†` is weakly complete by §F1.19(a) | `p = 2`, `x = Σ 2^m T^m` | `(1 − 2T)·Σ_{m<n} 2^m T^m = 1 − 2ⁿTⁿ ≡ 1` mod `2ⁿ`; `x` is a sum and lies in `GW` | weakly complete; `1 − 2T` is a unit | F01 |
| 1.1(c): dagger-finite by definition | `B = ℤ[T, T⁻¹]` of finite type over `ℤ` | `GW = B†/(0)` | holds | F01 |
| 1.1(e): `W(R)` is weakly complete | `R = 𝔽_4`; `R = 𝔽_p` | `W(𝔽_4)` is the unramified quadratic extension of `ℤ_2`, complete and separated; `W(𝔽_p) = ℤ_p` | (i) of §1.1(a) applies; the Mathlib instance needs perfect `k` and `CharP k p`, which 1.1(e) assumes | C02 |
| 1.2 opening: the facts of §F1.19(a) | `A = C = ℤ`, `p = 3`; `ℤ_3[i]` over `ℤ_3`; `p = 0` | `W = ℤ_3`, `W/3ⁿ = ℤ/3ⁿ`, `1 − 3a` units; `ℤ_3[i]` integral and separated, hence weakly complete; `p = 0`: `W = A` | holds; agrees with the unit's text clause by clause | F01 |
| 1.2(b): `D` and `B × B` by the integral clause | `(b, b′) ∈ D` | `((b, b′) − (b, b))((b, b′) − (b′, b′)) = (0, b′ − b)(b − b′, 0) = 0`; `⋂ pⁿ(B × B) = 0` | integral and separated | F01 |
| 1.2(c): `S = (A[X])†` is a test ring | `A = 𝔽_p`; `A = ℤ_p` | `p = 0` in every `A[X]/pⁿ`, hence in `S`; `p` regular on `ℤ_p[X]`, hence on `S` | holds; the Check (`S = 𝔽_p[X]`) still agrees | F01 |
| 1.2(d): weak completeness and regularity of `W` | `K = R = A = ℤ_p`, `a = s = id` | `Alg = ℤ_p`, `W = ℤ_p† = ℤ_p`, `p` regular | holds | F01 |
| 1.2(g)(i): separatedness and reduction modulo `pⁿ` | `A = ℤ_p[t]`, `ε(t) = 0`, element `t` | image in `(A/(t)^m)† = ℤ_p[t]/(t^m)` is `t ≠ 0` for `m ≥ 2`; reduction to `A_n` is `t ≠ 0` | consistent with (i); the step "zero in every `A_n` ⇒ zero" needs `⋂ pⁿA† = 0`, now cited | F01 |
| 1.2(i): `(R, ker φ)` henselian, from §§2.3(a) and 3.5(d) | `R = ℤ_p`, `S = ℤ/p²`; `p = 0`; negative control `ℤ_(5)` | `ker φ = p²ℤ_p ⊂ pℤ_p = Jac`; `p = 0`: kernel nil, a henselian pair; `ℤ_(5)` is not weakly complete, and `T² + 1` has root `2` mod `5` but none in `ℤ_(5)` | holds; §3.5(d) with `A = R`, `i = id` is exactly §2.3(a)'s lifting | F01 pattern |
| 1.6: uniqueness | `A = ℤ[T, T⁻¹]`, `C = ℤ`, `d = T d/dT` | `D(W) ⊂ ⋂ pⁿW = 0` | holds | F01 |
| 3.4(h): `Z = 𝔸ⁿ_R` with addition | `n = 0`; `n = 1`; fibre at `κ`; wrong model `𝔾_mⁿ` | `n = 0`: `Z = Spec R`, `dim Lie Z = 0`; `n = 1`: points `T`, sum coordinatewise; fibre `Spec κ[x]` is a domain, so connected; `𝔾_mⁿ` has points `(T^×)ⁿ ≠ Tⁿ` | smooth of relative dimension `n`, connected fibres; the dimension count `n + n = 2n` is unchanged | F02 |
| 3.7: constant relative dimension is no restriction | `S = Spec(K × K)` with pieces of dimensions `1` and `2`; `S = ∅` | sequences `0 → A₁^(p) → E(A₁) → 𝔾_a → 0` and `0 → A₂^(p) → E(A₂) → 𝔾_a² → 0` on the two pieces; a local `T` lies over one piece | holds; vacuous for `S = ∅` | C01 |
| 3.7: `V(F_S^* ω)` smooth with connected fibres | `F ≅ O_U^g` on `U`; `g = 0` | `V(O^g) = Spec Sym((O^g)^∨) ≅ 𝔸^g_U`; `g = 0`: `V(0) = S`, matching the Check `g = 0` | holds | F02 pattern |
| 3.4(d) Check | `p = 2`, `3`; `R = K[w]/(w^p)` | `(w ⊗ 1 + 1 ⊗ w)^p = w^p ⊗ 1 + 1 ⊗ w^p = 0` (binomials divisible by `p`); `1, …, w^(p−1)` independent; `w^p = 0`; route value at `b = p` is `p! = 0` | true, and it separates the bounded statement from the unbounded one | 1b/C02 |
| 1.1(g) Check pointer | first Check of (f) | an element of `W` with coordinates generating an infinite extension is periodic and does not return | the pointer is now right | 1b/C04 |
| 1.1(j) Check | `n = 0` | `(ℤ/1)[T, T⁻¹] = 0`; index set `{i ≠ 0}` is nonempty, every coefficient is `0` | "holds trivially" is right; "empty" was not | 1b/N03 |
| unit 4.27, route wording | `T = Spec A`, sheaf `g^*F^∨` | §2.3 `NonabelianH1.mk_eq_one_iff` and `equivSheafH` (class in `H¹`, trivial iff a section exists); §2.6: `H¹` of a quasi-coherent module on an affine scheme is `0` | the statement is unchanged; the route now names the facts | 1a/N03 |
| 2.3(e) needs | universal vector extensions | the statement assumes `U`, `U′` universal for all rings, which is §1.2(c) | the need was missing | 1a/C03 |
| 2.3(g) needs | statement and route | neither uses `D` or `E`; only the Check does | 1.1(l) now appears only in the Dependencies, marked as the Check's | 1b/N02 |

## Citations of the changed sections

The table covers the AbelianDualityAndLiftingPartII package at its board head (01471a9), its accepted design on the board, and main (8c4420f) for the others.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(c) | AbelianDualityAndLiftingPartII §1.1 (clause (a)) | yes, package head and design | yes | definitions of weak completion, `A†`, test and dagger-finite rings |
| 1.1(c) | AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring) | as AbelianDualityAndLiftingPartII's unit §F1.19; main ends Layer F1 at §F1.18 | yes | (a): the weak completion is weakly complete |
| 1.1(c) | AbelianDualityAndLiftingPartII §1.1 (clause (b)) | yes | yes | reductions; unchanged |
| 1.1(e) | AbelianDualityAndLiftingPartII §1.1 (clause (a)) | yes | yes | (i): complete and separated implies weakly complete |
| 1.1(e) | AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring) | the unit | yes | (a): unique extension |
| 1.1(h), Comparison | PadicDifferentialEquationsAndRigidCohomology §RD.0.4 | main | comparison only | wording only (1a/N02) |
| 1.2, opening | AbelianDualityAndLiftingPartII §1.1 (clause (a)); AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring) | package head; the unit | yes | definitions; (a): quotients, weak completeness, extension, regularity, units, integral clause |
| 1.2(b) | AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring) | the unit | yes | integral clause, extension property |
| 1.2(b) | AbelianDualityAndLiftingPartII §1.1 (clause (a)) | yes | yes | definitions |
| 1.2(c) | AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring); AbelianDualityAndLiftingPartII §1.1 (clause (a)) | the unit; yes | yes | weak completeness and regularity of `S`, extensions; test rings |
| 1.2(d) | AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring); AbelianDualityAndLiftingPartII §1.1 (clause (a)) | the unit; yes | yes | weak completeness of `W`, extension, regularity; definitions |
| 1.2(g) | AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring); AbelianDualityAndLiftingPartII §1.1 (clause (a)) | the unit; yes | yes | `W/pⁿW ≅ A/pⁿA` and separatedness; (ii): `A → W` bijective for weakly complete `A`, functoriality |
| 1.2(i) | AbelianDualityAndLiftingPartII §2.3 (clause (a)) | yes, package head line 383 and design line 398 | yes | henselian surjection iff henselian kernel |
| 1.2(i) | AbelianDualityAndLiftingPartII §3.5 (clause (d)) | yes, package head line 615 and design line 610 | yes | second statement: lifting along `φ` |
| 1.2(i) | AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring) | the unit | yes | units `1 − pa`, so `p` is in the Jacobson radical |
| 1.2(i) | AbelianDualityAndLiftingPartII §1.2 (clause (c)); SchemeAndStackFoundations §4.27 | yes; this package's unit | yes | unchanged |
| 1.6 | AdicSpacesPartIV Layer F1 (its section on weak completeness relative to a subring); AbelianDualityAndLiftingPartII §1.1 (clause (a)) | the unit; yes | yes | `W/pⁿW`, separatedness; (ii): the completion for `C = A` |
| 2.3(e) | AbelianDualityAndLiftingPartII §1.2 (clause (c)) | yes | yes | universal vector extensions, all rings as test rings |
| 3.4(d), Comparison | AdditivePolynomialsAndWoundUnipotentGroups §§1.4, 3.3, 3.4 | main | comparison only | wording only (1a/N02) |
| 3.4(h) | SchemeAndStackFoundations §2.9 | main, line 5237 | yes, for what it is now cited for | the sheaf `𝔾_a` (`bigSheaf_structureSheaf`, Tau Ceti `Ga`); the scheme comes from Mathlib and Tau Ceti |
| 3.7 | AbelianSchemesAndArithmeticModuli §A4.2 | main, line 1720 | yes | compatibility with base change, used for the restriction to open and closed pieces |
| unit 4.27 | SchemeAndStackFoundations §2.3 | main, line 4853 | yes | `NonabelianH1.mk_eq_one_iff`, `equivSheafH` |
| unit 4.27 | SchemeAndStackFoundations §2.6 | main, line 5004 | yes | vanishing on affine schemes (`serre_affineness_criterion`, Tau Ceti `subsingleton_cohomology_succ_of_isAffine`) |

## For the maintainer

- **Ids and names.** No id of this roadmap changed, and no Lean name changed. The headings stay; the README carries no section tags.
- **Dependence on AbelianDualityAndLiftingPartII's package.** The roadmap now relies on clause (a) of that package's AdicSpacesPartIV unit, §F1.19, for the facts above. If that unit is renumbered or its clause (a) is split, the layer-and-title citations stay valid. Only the descriptions "(clause (a))" would need to follow.
- **Ownership.** No new construction was added, so ownership against open pull requests was not searched again.
- **SchemeAndStackFoundations §4.27.** It is still claimed by pull request 7915 and by several board packages, including AbelianDualityAndLiftingPartII (Hilbert smoothness). The second to merge renumbers its addition and its citations.
- **Sources.** No new source was cited and none was fetched. `sources.toml` and `needs-references.toml` are untouched.

## Beyond the filed text

Every addition below is a citation, a route sentence or a Check, and the target statements are unchanged:
- the citations of AdicSpacesPartIV Layer F1, AbelianDualityAndLiftingPartII §2.3(a), and the Mathlib and Tau Ceti names (`WittVector.isAdicCompleteIdealSpanP`, `AlgebraicGeometry.AffineSpace`, `AlgebraicGeometry.AffineSpace.smoothOfRelativeDimension`, `AlgebraicGeometry.AffineSpace.commRingObjAsOver`, `TauCeti.AlgebraicGeometry.totalSpaceFreeIso`);
- the paragraph of 3.7 on constant relative dimension;
- the new Check of 3.4(d);
- the route wording of the unit.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1(c) | 1.1(c) | same statement. The route now cites the AdicSpacesPartIV Layer F1 section for weak completeness; the filed route names no supplier for it. |
| §1(e) | 1.1(e) | same statement. "W(R) is weakly complete" now names `WittVector.isAdicCompleteIdealSpanP` with AbelianDualityAndLiftingPartII §1.1(a)(i). |
| §1(g), §1(j) | 1.1(g), 1.1(j) | same; only Checks beyond the filed text changed (1b/C04, 1b/N03) |
| §2, opening and Needs | 1.2, opening; *Needs:* lines of 1.2(b)–(d), (g) | corrected: RT-CrystalsAndSyntomicWindows~1a/F01. Filed: "AbelianDualityAndLiftingPartII §1(a) (weak completions and their extension property, weakly complete, test and dagger-finite rings)". Now AbelianDualityAndLiftingPartII §1.1(a) is cited for the definitions, test and dagger-finite rings, and the AdicSpacesPartIV Layer F1 section it takes them from for the extension property and the other facts of its clause (a). |
| §2(b), (c), (d), (g) | 1.2(b), (c), (d), (g) | same statements; the routes name where each fact is stated (F01) |
| §2(i) | 1.2(i) | same statement. The remark that `(R, ker φ)` is henselian, beyond the filed text, now cites AbelianDualityAndLiftingPartII §§2.3(a) and 3.5(d). |
| §3(e) | 2.3(e) | same; the *Needs:* line gains AbelianDualityAndLiftingPartII §1.2(c), which the filed §3 Needs lists (as §2(c)) for the section (1a/C03) |
| §3, Needs (`§1(l)`) | Dependencies of Layer 2 | carried. 1.1(l) is listed there for the Check of 2.3(g) and is no longer on that clause's *Needs:* line (1b/N02). |
| §4(d) | 3.4(d) | same statement; the Check (beyond the filed text) is replaced (1b/C02), and the Comparison writes the roadmap's name (1a/N02) |
| §4(h) | 3.4(h) | same. The filed citation of SchemeAndStackFoundations §2.9 stays; the group scheme `𝔸ⁿ_R` and its smoothness are named beside it (1a/F02, 1b/C01). |
| Statement, "Owned elsewhere" paragraph | `## Scope and ownership` | corrected: RT-CrystalsAndSyntomicWindows~1a/F01 and ~1a/F02. Filed: AbelianDualityAndLiftingPartII §1(a) for weak completions "and the extension of each map", and "the vector groups 𝔾_aⁿ (SchemeAndStackFoundations §2.9)". Now the extension property is cited at the AdicSpacesPartIV Layer F1 section, and §2.9 is cited for the sheaf `𝔾_a`, with the group scheme from the libraries. |
