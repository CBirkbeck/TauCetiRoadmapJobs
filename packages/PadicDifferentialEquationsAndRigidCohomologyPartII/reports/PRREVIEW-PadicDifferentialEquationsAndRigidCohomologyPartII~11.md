# Review of PadicDifferentialEquationsAndRigidCohomologyPartII (pull request #5289 at 39804a1)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 108 lines changed since `b9c2d6d`: the Legendre–Kummer computation is now stated in MS.2.8 and the coefficient-linear Weil II in MS.6.9(c), which repairs the previous small correction, and the stated determinant of MS.2.8 agrees with direct point counts. Two findings remain, both in the new text: the new Check of MS.2.8 gives the wrong eigenvalues for `p = 3` (they are `±3`, not `±3√−1`), and MS.6.9(c) is stated for a real weight bound while the supplier's Weil II that it is derived from is stated for integral excess. There is one format note, carried over; the title and description agree with this head; two points are left for the human reviewers.

## R01 (P2) — The new Check of MS.2.8 gives the eigenvalues for `p = 3` as `±3√−1`; they are `3` and `−3`

The Check "Sign of the trace" (README line 1138) ends: "For `p = 3` the sum is 0, so with determinant `9` the eigenvalues are `±3√−1`, both of slope 1." A reader who takes this as the shape of the `p ≡ 3 mod 4` case gets the determinant with the wrong sign.

The trace formula of the same section gives `Tr(F² | H¹_c) = Σ_(x,z∈𝔽_9) φ(z(z − 1)x(x − 1)(x − z))`, and this sum is `+18` (computed directly; over `𝔽_3` it is `0`). So `λ₁ + λ₂ = 0` and `λ₁² + λ₂² = 18`, hence `{λ₁, λ₂} = {3, −3}` and the determinant is `−9`; the eigenvalues `±3√−1` would give `−18`. The same holds for `p = 7` and `p = 11` (sums `0` over `𝔽_p`, `98` and `242` over `𝔽_(p²)`). The determinant `9` appears to come from Tsuzuki's formula with `ρ = √−1` (§3.9, p. 21), which these counts contradict (see the source issue below); duality only gives determinant `±p²`.

The smallest change: "For `p = 3` the sum over `𝔽_3` is 0 and the sum over `𝔽_9` is 18, so the eigenvalues are `±3`, both of slope 1." The slopes, and the earlier Check on `p ≡ 3 mod 4`, are unaffected.

## R02 (P2) — MS.6.9(c) assumes a real weight bound, and the supplier's Weil II that proves it is stated for integral excess

MS.6.9(c) (README line 2308) defines `ι`-mixed of weight `≤ w` by "the eigenvalues above have `|ι(·)| ≤ q^(nw/2)`" and its route says that the pulled-back object "is `ι`-mixed of weight `≤ w` for `q^f` (§RD.6.28)" before applying §RD.6.85(a). In PadicDifferentialEquationsAndRigidCohomology §RD.6.28, "`ι`-mixed of weight `≤ w`" means `|ι(α)| = q^((w+i)d/2)` for an integer `i ≤ 0` ("integral excess `i ≤ 0` at every eigenvalue"); real excess is the separate predicate "weakly `ι`-mixed", and §RD.6.85(a) is stated for the former. So the derivation covers only part of what (c) asserts, and an implementer has no supplier statement for the rest.

An instance that separates the two: on `Spec 𝔽_16` with `L = K`, `E = O ⊕ L_(1/2)` (the constant line with Frobenius `1/2`) has eigenvalues `1` and `1/2`, both real, so it is `ι`-real and satisfies the hypothesis of (c) with `w = 0`; the excess of `1/2` is `−1/2`, so `E` is not `ι`-mixed of weight `≤ 0` in the sense of §RD.6.28 and §RD.6.85(a) does not apply to it.

The smallest change is to state (c) with the supplier's predicate (every eigenvalue has `|ι(·)| = q^(n(w+j)/2)` for an integer `j ≤ 0`). The one use, MS.6.10, applies it to objects pure of weight 0, where `j = 0`, so nothing downstream changes. If the real bound is wanted, Weil II for weakly `ι`-mixed objects has to be stated first, as a new section at the end of Layer RD.6 of the supplier with its source, and cited here.

## N01 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request, by #3027 and by #4856

The second to merge renumbers its addition and its citations. This folder does not cite that section.

## Deferred findings

- D01 — stands

## Previous findings

The review of `b9c2d6d` had no finding (no R-numbered point). Its small correction and its format note, for the record:

- C01 — repaired: `legendre-kummer-extension` is now the statement and route of MS.2.8, `coefficient-linear-weil-ii` is MS.6.9(c); both tokens and contracts are gone, and the scope says "The six further statements". The repair introduced R01 and R02.
- N01 — stands; N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| MS.2.8: `det(1 − tF) = (1 − π_p² t)(1 − (p²/π_p²) t)` on `H¹_c`, `p ≡ 1 mod 4` | `p = 5, 13, 17, 29` over `𝔽_p`; `p = 5, 13` over `𝔽_(p²)` | character sums `−6, 10, −30, 42` = `a_p² − 2p` (`a_p = −2, 6, 2, −10`); over `𝔽_(p²)`: `−14, −238` = `(a_p² − 2p)² − 2p²` | agrees | none |
| MS.2.8 Check, `p = 5` | points of `y² = x³ − x`; the sum | 8 points, `a_5 = −2`, `π_5 = −1 ± 2√−1`, `π_5² + 25/π_5² = −6`; sum `= −6` | true | none |
| MS.2.8 Check, `p = 3` | sums over `𝔽_3`, `𝔽_9` | `0` and `+18`; README's `±3√−1` gives `−18`; `±3` gives `+18` | false | R01 |
| MS.2.8 route: `H⁰ = H²_c = 0`, `H¹_c ≅ H¹`, `χ = −2` | local monodromy at `0, 1, ∞` | Legendre: unipotent, unipotent, `−`unipotent; `χ`: `−1, −1, 1`; product has eigenvalue `−1` only at all three; `χ(C)·2 = (1 − 2)·2 = −2`, so `dim H¹ = 2` | correct | none |
| MS.2.8 route: sign of the trace | trace formula on `H¹_c` only | `Σ_z φ(z(z−1))·a_z = −Tr(F | H¹_c)`, `a_z = −Σ_x φ(…)`, so `Tr = Σ_(x,z) φ(…)`; surface count `= p^(2n) + Σ` | correct | none |
| MS.2.8 route: `Ext¹` line | `N = L†(χ) ⊗ O(π_p²)^∨` | `H⁰(N) = 0`; `H¹(N)^(F=1)` = `π_p²`-eigenspace; `π_p² ≠ p²/π_p²` since slopes 0 and 2 | correct | none |
| MS.6.9(c): bound on `Hⁱ_c` | `L = K` (`f = 1`); point of `X_f` of degree `m` over degree `n`; `Spec 𝔽_16`, `O ⊕ L_(1/2)` | `f = 1`: §RD.6.85(a) itself; eigenvalues `β^(fm/n)`, bound `(q^f)^(mw/2)`; `γ^f` bound gives `|ι(γ)| ≤ q^((w+i)/2)`; excess `−1/2` not integral | route sound for integral excess only | R02 |
| MS.6.9(c): pure case realizable | `ι(a) = 2i`, `ι(c) = 4`, `n = 1` | `ι(c/a) = −2i`, polynomial `1 + 4t²`; general: `ι(c^n/β) = q^(nw)/ι(β)` = conjugate as `|ι(β)|² = q^(nw)` | correct | none |
| MS.6.10 use of MS.6.9(c) | `w = 0`, `M†^∨ ⊗ M†` | fibre eigenvalues `a/b`, `|ι| = 1`, excess 0 (integral); `ι`-real through `b/a` | covered by §RD.6.85(a) | none |
| Scope: "The six further statements" | contracts at this head | 6 contract paragraphs (log-Robba, unit-root, purity, Lefschetz curves, docile, de Jong generic) | agrees | none |
| Description: title "Close 55", "These 17 stay declared" | sums | `35 + 2 + 4 + 6 + 4 + 1 + 2 + 1 = 55`; table tokens `17` | agrees | none |
| Sample "PBQ": MS.2.8 | TSU §3.9 | TSU lines 1111–1146, running head page 21: two-step PBQ example, slopes 0 and 2 for `p ≡ 1 mod 4` | locator correct | none |
| Sample "Lefschetz condition": MS.6.1 | TSU §6.3 (LC) | TSU lines 1456–1463: smooth curve, `k_α`-rational point over `α`, irreducible restriction | locator correct | none |

The rows of the previous review for the statements the change does not touch stand as in the review of `b9c2d6d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| MS.2.8 | PadicDifferentialEquationsAndRigidCohomology §RD.3.29 | yes | yes: `Isoc†` of a smooth affine as modules with connection over the dagger algebra | on main too |
| MS.2.8 | §RD.4.24 | yes | yes: `Hⁱ_rig` is the de Rham cohomology of the `(σ,∇)`-module, Frobenius-compatible | |
| MS.2.8 | §RD.5.46 | yes | yes: six-term sequence `0 → H⁰ → H⁰_loc → H¹_c → H¹ → H¹_loc → H²_c → 0`, `k` perfect | |
| MS.2.8 | §RD.6.23 | yes | yes: trace formula on `Hⁱ_c`, `σ_K = id`, residue field `𝔽_q` | |
| MS.2.8 | §RD.6.47 | yes | yes: `K_a`, `a ∈ (q−1)⁻¹ℤ`, trace `χ_a(N(x_0))`; `a = 1/2` allowed for odd `q` | |
| MS.2.8 | §RD.6.51 | yes | yes: local monodromy representation and Swan conductor at a point at infinity | |
| MS.2.8 | §RD.6.55 | yes | yes: `χ(C, E) = χ(C, O)·rank − Σ Swan` | |
| MS.6.9(c) | §RD.4.31 | yes | yes: base change along finite `K′/K` for `Hⁱ_c` | residue fields equal here |
| MS.6.9(c) | §RD.6.2 | yes | yes: `F_x = F^d` on the fibre | |
| MS.6.9(c) | §RD.6.21 | yes | yes: `Hⁱ_c(X_r/K_r, E_r) ≅ Hⁱ_c(X/K, E) ⊗ K_r` with `F^r ⊗ 1` | |
| MS.6.9(c) | §RD.6.28 | yes | no: its `ι`-mixed is integral excess; (c) uses a real bound | R02 |
| MS.6.9(c) | §RD.6.57 | yes | yes: `ι`-real, `ι`-realizable, `E ⊕ (E^∨ ⊗ L_c)` for real weight | |
| MS.6.9(c) | §RD.6.85 | yes | partly: (a) for `ι`-realizable, `ι`-mixed (integral excess) | R02 |
| MS.6.9 | §§RD.6.59, RD.6.82 | yes | unchanged citations | |
| MS.6.10 | MS.6.9 (own section) | yes | yes for its use (`w = 0`, pure) | |

- Source locators read against the text: 3 (TSU §3.9, p. 21; TSU proof of Proposition 7.15(1), p. 35; TSU §6.3).
- Library declarations: none opened; the change names none and `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved: 14 sections of PadicDifferentialEquationsAndRigidCohomology at this head, all also on main.
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks report zero for every check of this folder; the changes they list outside it are the pull request's other roadmap folders, and nothing else is changed.
- Elaboration: `lake env lean` on `Suggested.lean` exits with no output; the file has no declaration, `sorry` or `set_option`, so the `#check` comparison and the one-tactic probe have no instance.
- Record: against the README at the merge base no heading, layer or item is removed or retitled.
- Description against the head, for this folder: the bullet on MS.2.8 and MS.6.9(c), the row for §§RD.5.118–RD.5.119, the kept docile contract and the five rows of declarations not closed (six tokens with the docile one) all agree with the README; read in full on the pull request.
- Overlaps: #5417 also changes this folder and merges cleanly; no cited id is dropped by an open pull request.

Overlap check: read PadicDifferentialEquationsAndRigidCohomology (this head), KloostermanSheavesAndBesselIsocrystals and CrystallineCohomologyPartII; nothing shared.

Source independence: changed passages only; 3 passages compared with 1 source (MS.2.8 statement and route with TSU §3.9; MS.6.9(c) and the MS.6.10 sentence with TSU proof of Proposition 7.15(1)), none shared; largest share TSU, about 114 of 166 locators, as in the earlier reviews; no layer is added, removed or reordered, so the contents were not compared again.

Research link: the roadmap proves Tsuzuki's minimal slope theorem for curves (Tsuzuki 2019) with Ohkubo's log-growth comparison (Ohkubo 2018) and D'Addezio's dagger hulls and Lefschetz reduction (D'Addezio 2020), towards Kedlaya's minimal slope conjecture and the parabolicity theorem; this rests on the README's Summary and on TSU §6 and DAD §4.4.

## Not verifiable

- The zeta function of the K3 surface that MS.2.8 takes from Tsuzuki rests on Stienstra–Beukers and Shioda–Inose, which were not read; the resulting determinant was checked by point counts for `p = 5, 13, 17, 29` only.
- Whether Kedlaya's Theorem 6.6.2 (the source of §RD.6.85) is proved for real excess: his text is not among the texts held for this roadmap, so R02 compares with the supplier's statement only.
- DEJONG98 Proposition 6.4, on which §RD.5.118 rests: recorded as uncertified and cited by locator only.

## Source issues

- **Error** in TSU at §3.9, p. 21: the source says that for `p ≡ 3 mod 4` the factor is `(1 − ρπ_p²t)(1 − ρ̄π̄_p²t)` with `ρ = √−1`, that is `1 + p²t²`; it should be `1 − p²t²` (eigenvalues `±p`), as the character sums `2p²` over `𝔽_(p²)` for `p = 3, 7, 11` show; affects nothing.

## For the human reviewers

- **Not tested.** MS.1.5 rests on §RD.5.118, taken from de Jong 1998, Proposition 6.4, alone; that source is uncertified (paywalled) and no review has read it. CT11 (proof of Lemma 5.7) and OHK (Theorem 12.7) cite it for the same statement.
- **Scope.** MS.5.8 is stated for every docile isocrystal; for one with a constituent admitting no Frobenius structure its only support is the kept docile contract and D'Addezio's Theorem 4.4.2, whose cited proof (Abe–Esnault) assumes the Frobenius condition.
