# Review of PadicDifferentialEquationsAndRigidCohomologyPartII (pull request #5289 at 97d1f97)

**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `39804a1`: both findings of the previous review are repaired and the repairs introduce no new problem. The Check of MS.2.8 now gives the eigenvalues `3` and `−3` for `p = 3`, which the character sums over `𝔽_3` and `𝔽_9` confirm, and MS.6.9(c) is stated with the integral-excess predicate of the supplier's §RD.6.28, so that §RD.6.85(a) covers it. No finding and no small correction; one format note is carried on the record as a deferred point, and two points are left for the human reviewers.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — repaired: "For `p = 3` the sum is 0 over `𝔽_3` and 18 over `𝔽_9`, so the eigenvalues have sum 0 and sum of squares 18: they are `3` and `−3`, both of slope 1, and `det(1 − tF) = 1 − 9t²`".
- R02 — repaired: "`ι`-mixed of weight `≤ w` (each eigenvalue above has `|ι(·)| = q^(n(w+j)/2)` for an integer `j ≤ 0`, the integral excess of §RD.6.28)"; the route carries `j` through the pullback to `X_f`.
- N01 (format note of the previous review, AlgebraicModuliForArithmeticGeometry §7.10.3 added by three pull requests) — deferred (D02); not written again.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| MS.2.8 Check, `p = 3` | `Σ_(x,z) φ(z(z−1)x(x−1)(x−z))` over `𝔽_3` and `𝔽_9 = 𝔽_3[i]` | `0` and `18`; `λ₁+λ₂ = 0`, `λ₁²+λ₂² = 18` ⇒ `{3, −3}`, `det(1−tF) = (1−3t)(1+3t) = 1−9t²`; `±3√−1` gives `−9−9 = −18` | true | none |
| MS.2.8 Check, `p = 5` (same bullet) | sum over `𝔽_5` | `−6`, equal to `π_5² + 25/π_5² = (−3−4i) + (−3+4i) = −6` | true | none |
| MS.2.8 Check, `p ≡ 3 mod 4` slopes | `p = 3` | eigenvalues `±3`, `v_3 = 1` each: slopes 1, 1; no unit root | agrees with the new sentence | none |
| MS.6.9(c) hypothesis against §RD.6.28 | supplier's definition; `O ⊕ L_(1/2)` on `Spec 𝔽_16` | supplier: `|ι(α)| = q^((w+i)d/2)`, integer `i ≤ 0`; README: `q^(n(w+j)/2)`, integer `j ≤ 0`; the instance has excess `−1/2`, now excluded | same predicate | none |
| MS.6.9(c) route: weights after pullback | point of `X_f` of degree `m` over `α` of degree `n` (`n` divides `fm`) | `|ι(β)| = q^(n(w+j)/2)` ⇒ `|ι(β^(fm/n))| = q^(fm(w+j)/2) = (q^f)^(m(w+j)/2)`, same integer `j ≤ 0` | `ι`-mixed of weight `≤ w` for `q^f` in the sense of §RD.6.28 | none |
| MS.6.9(c) conclusion from §RD.6.85(a) | `f = 1`; general `f` | `f = 1`: §RD.6.85(a) itself; general: `|ι(γ^f)| ≤ (q^f)^((w+i)/2)` ⇒ `|ι(γ)| ≤ q^((w+i)/2)` | follows | none |
| MS.6.10 use of MS.6.9(c) | `w = 0`, pure | `j = 0` at every eigenvalue: integral | covered | none |
| Sample "PBQ": MS.2.8 | TSU §3.9, printed p. 21 | TSU lines 1111–1146: Legendre twist, slopes 0 and 2 for `p ≡ 1 mod 4`, 1 and 1 for `p ≡ 3 mod 4`, two-step PBQ filtration | locator correct | none |
| Sample "Lefschetz condition": MS.6.1 | TSU §6.3 | TSU lines 1456–1463: smooth curve, `k_α`-rational point over `α`, irreducible restriction | locator correct | none |

The rows of the previous review for the statements the change does not touch stand as in the review of `39804a1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| MS.2.8 | PadicDifferentialEquationsAndRigidCohomology §§RD.3.29, RD.4.24, RD.5.46, RD.6.23, RD.6.47, RD.6.51, RD.6.55 | yes, each heading at this head | yes, as read in the review of `39804a1`; the supplier folder is unchanged since | the changed Check uses §RD.6.23 only (trace formula on `H¹_c`) |
| MS.6.9 | PadicDifferentialEquationsAndRigidCohomology §RD.6.28 | yes | yes: "(strongly) `ι`-mixed of weight `≤ w`" is integral excess `i ≤ 0`, for real `w` | clause (c); repairs R02 |
| MS.6.9 | PadicDifferentialEquationsAndRigidCohomology §RD.6.85 | yes | yes: (a) for `ι`-realizable, pointwise `ι`-mixed of weight `≤ w`, gives weight `≤ w + i` on `Hⁱ_c` | clause (c); repairs R02 |
| MS.6.9 | PadicDifferentialEquationsAndRigidCohomology §RD.6.57 | yes | yes: `ι`-real, `ι`-realizable, the scalar `c` with `ι(c) = q^w` | clause (c); unchanged use |
| MS.6.9 | PadicDifferentialEquationsAndRigidCohomology §§RD.4.31, RD.6.2, RD.6.21 | yes | yes, as read in the review of `39804a1` | clause (c); unchanged use |
| MS.6.9 | PadicDifferentialEquationsAndRigidCohomology §§RD.6.59, RD.6.82 | yes | yes: §RD.6.59 gives the constant twist `E(c)` with `F_x(L_c) = c^(deg x)`; §RD.6.82 that twisting by `c⁻¹`, `|ι(c)| = q^(w/2)`, gives weight zero | unchanged use (the twist bullet of the API) |

- Source locators read against the text: 3 (TSU §3.9, p. 21; TSU §6.3; TSU Definition 7.14 and Proposition 7.15, pp. 34–35).
- Library declarations: none opened; the change names none and `Suggested.lean` declares nothing.
- Cross-roadmap citations resolved: 15 section headings of PadicDifferentialEquationsAndRigidCohomology at this head; §§RD.6.28 and RD.6.85 read in full.
- Dependency check: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass on this head; nothing is changed outside the pull request's own roadmap folders.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file has no declaration, `sorry` or `set_option`, so the `#check` comparison and the one-tactic probe have no instance.
- Record: the change removes or retitles no heading, layer or item.
- Description against the head, for this folder: the bullet on MS.2.8 and MS.6.9(c) ("derived from §RD.6.85(a) applied over the coefficient field `L` after pullback to `𝔽_(q^f)`") still describes the README; the change alters nothing the title or description states.
- Overlaps: #5417 also changes this folder and merges cleanly; no cited id is dropped by an open pull request.

Overlap check: read PadicDifferentialEquationsAndRigidCohomology (this head), KloostermanSheavesAndBesselIsocrystals and CrystallineCohomologyPartII; nothing shared.

Source independence: changed passages only; 3 passages compared with 1 source (the `p = 3` Check with TSU §3.9; the weight clause of MS.6.9(c) and the route sentence with TSU Definition 7.14 and the proof of Proposition 7.15(1)), none shared; largest share TSU, about 114 of 166 locators, as in the earlier reviews; no layer is added, removed or reordered, so the contents were not compared again.

Research link: the roadmap proves Tsuzuki's minimal slope theorem for curves (Tsuzuki 2019) with Ohkubo's log-growth comparison (Ohkubo 2018) and D'Addezio's dagger hulls and Lefschetz reduction (D'Addezio 2020), towards Kedlaya's minimal slope conjecture and the parabolicity theorem; this rests on the README's Summary and on TSU §6 and DAD §4.4.

## Not verifiable

- The zeta function of the K3 surface that MS.2.8 takes from Tsuzuki rests on Stienstra–Beukers and Shioda–Inose, which were not read; the determinant was checked by point counts only (this round `p = 3, 5`; in the previous review `p = 5, 13, 17, 29`).
- DEJONG98 Proposition 6.4, on which §RD.5.118 rests: recorded as uncertified and cited by locator only.

## Source issues

- **Error** in TSU at §3.9, p. 21: the source says that for `p ≡ 3 mod 4` the factor is `(1 − ρπ_p²t)(1 − ρ̄π̄_p²t)` with `ρ = √−1`, that is `1 + p²t²`; it should be `1 − p²t²` (eigenvalues `±p`), as the character sum `18` over `𝔽_9` shows for `p = 3`; affects nothing.

## For the human reviewers

- **Not tested.** MS.1.5 rests on §RD.5.118, taken from de Jong 1998, Proposition 6.4, alone; that source is uncertified (paywalled) and no review has read it. CT11 (proof of Lemma 5.7) and OHK (Theorem 12.7) cite it for the same statement.
- **Scope.** MS.5.8 is stated for every docile isocrystal; for one with a constituent admitting no Frobenius structure its only support is the kept docile contract and D'Addezio's Theorem 4.4.2, whose cited proof (Abe–Esnault) assumes the Frobenius condition.
