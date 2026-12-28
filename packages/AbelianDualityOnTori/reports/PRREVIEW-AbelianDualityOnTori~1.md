# Review of AbelianDualityOnTori (pull request #9832 at 3f6cbd8)
**Verdict:** accepted

**Summary.** Accepted. There are no findings. I recomputed the mathematics: the cocycle identity behind the trace of 3.11 (a) under both connecting-map signs, every step of the step at `ℓ ≠ p` in 3.12, the assembly lemma, and every Check and worked example. All of it holds. The four supplier additions (EtaleCohomologyFoundations §§F.0.A3, F.9; ArithmeticGaloisDuality §§R02.4.9, R02.4.10) are stated in their suppliers' generality and agree with Stacks and Milne at the locators given. There are two small corrections: the description leaves out three prerequisite roadmaps, and EtaleCohomologyFoundations §F.9 has a second adder. There are also three format notes. None of them blocks. One licence question is left for the human reviewers.

## C01 — The description says that everything the README names, apart from roadmaps on main and those in its merge order, is a consumer, but three suppliers are in neither group.

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." Yet the README takes material from three suppliers that are not on main and not in the merge-order list:

- CrystalsAndSyntomicWindowsPartVI §1.1 (Conventions, 1.1, 1.4, 1.5, 1.13, 2.7, 2.8, 3.11), which is an open pull request.
- CrystalsAndSyntomicWindows §1.1 (Conventions, 1.1, 1.4, 1.5), which is not yet a pull request, although it comes before this roadmap in the merge order.
- The SchemeAndStackFoundations section on Godement cochains on the small étale site (needs lines of 1.13, 2.8 and 3.11), which the RankGapsOnThickCrosses pull request writes.

A reader of the description would expect this pull request to be mergeable once the listed ones are. A sentence such as this would fix it: "It also needs CrystalsAndSyntomicWindowsPartVI §1.1, CrystalsAndSyntomicWindows §1.1 and the SchemeAndStackFoundations section on Godement cochains that RankGapsOnThickCrosses adds, which must reach main first."

## C02 — EtaleCohomologyFoundations §F.9 is added twice.

This pull request adds §F.9 (compact support through the henselian local fields) at the end of Layer EC.5. The TwistedBundlesAndHermitianPencilsPartIV pull request adds a different unit under the same id, *Gerbes neutralised along a closed subscheme*. Whichever merges second renumbers its addition and its citations.

## N01 — The needs lines could now cite CrystalsAndSyntomicWindowsPartVI by section id.

The needs lines of 1.1, 1.4, 1.5, 1.13, 2.7, 2.8 and 3.11 point to the layer's Dependencies paragraph for CrystalsAndSyntomicWindowsPartVI. That roadmap's open pull request now carries §1.1, so these lines could write `CrystalsAndSyntomicWindowsPartVI §1.1` directly. CrystalsAndSyntomicWindows would keep the pointer until it is in the repository, and the Conventions bullet on citations would then name only that roadmap.

## N02 — `k` names two different things.

The Conventions use `k` for an algebraic closure of `𝔽_p`. The extension criteria (Conventions, *Named statements*, and the paragraph after 3.12 (d)) use `k` for a commutative ring with `Spec k` locally noetherian. A different letter there would remove the clash.

## N03 — The needs line of ArithmeticGaloisDuality §R02.4.10 lists a section its proof does not use.

The needs line of the added §R02.4.10 lists §R02.4.9, but no step of its proof sketch uses it: (a) uses Hochschild–Serre, limits and `TauCeti.zHat.h1AddEquivCoinvariants`, and (b) uses SchemeAndStackFoundations §§2.11, 2.15, 2.16. Dropping §R02.4.9 would remove a scheduling edge that carries nothing.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: `ι_∞`, signs of the ends | `T + T⁻²`; global unit `T` | `ι_∞ = T⁻¹ + T²`; order sum `1 + (−1) = 0`; with `ι_∞ = ι_0` it is `2` | true | none |
| Conventions: geometric Frobenius | `𝔽_8`, `β³ = β + 1` | squaring has order 3, inverse `x ↦ x⁴`; `β⁴ = β² + β`; arithmetic gives `β²` | true | none |
| Conventions: fibre sign | `f = 0 : ℤ → ℤ`, degree 0 | `H⁰ = ℤ`, `H¹ = ℤ·[(0,1)]`, `δ(1) = [(0,−1)]`, i.e. `−1` | true | none |
| Conventions: (RE) | SchemeAndStackFoundations §2.28 at the DivisorClasses…PartIII head | hypothesis on points with closure of dimension `> d` is empty when `dim ≤ d`; `Hⁱ` torsion for `i > d` | holds | none |
| 1.1, 2.8 (c): `endPair` | `(T, T⁻¹)`, `(T, 1)`, `(T, T)` | units `cTⁱ` restrict to `(cTⁱ, cT⁻ⁱ)`; only the first is global; order sums `0, 1, 2` | true | none |
| 1.2 (b) | `j_!(ℤ/2)` on `𝔸¹`; extension of lisse sheaves; kernel of `ℓ` on `ℤ/ℓ²` | specialization `0 → ℤ/2` not bijective; five lemma on squares; kernel `ℓℤ/ℓ² ≅ ℤ/ℓ` | true | none |
| 1.2 (c) | `S ⊔ S → S`; generic point of a strictly henselian DVR; étale surjective, not proper | 2 lifts, 1 through `v`; no section (closed point missed); lift exists (residue field separably closed) | true | none |
| 1.2 (d), 1.3: tameness | `𝔾_m` with `n = p, 1, 0, ℓ`; abelian scheme of dimension `g` | `T` no `p`-th root in `𝔽_p(T)^sep`; `n = 1` trivial; `gcd(0, p) = p`; `xⁿ − c` has unit derivative; rank `n^{2g} ≥ 1` | true | none |
| 1.4 Top, 2.14 | `(p, ℓ) = (3,2), (5,3), (7,3)` with `ℤ/ℓ`; `μ_ℓ`; `ℙ¹_k` | coinvariants of `p^{±1}` on `ℤ/ℓ(−1)`: `ℤ/2, 0, ℤ/3`; `#μ_ℓ(𝔽_p) = 2, 1, 3`; `μ_ℓ`: `ℓ`; `H²(ℙ¹_k, μ_ℓ) = ℤ/ℓ`, affine `0` | true | none |
| 1.5 | `T + T²`; `βT³`; `ℤ[√−5]`; `R = K = ℤ` | orders `1, −2`; `φ(βT³) = (β²+β)T³`, order 3; class number 2; `Pic ℤ = 0`; GCD instance in PicardGroup.lean | true | none |
| 1.13, §F.9 | degree 0 with `ℤ/ℓ`; `𝔸¹ ⊂ ℙ¹` over separably closed `k`; `K^h_0` against `𝔽_p((T))` | `ker(ℤ/ℓ → (ℤ/ℓ)²) = 0 = H⁰_c`; `0 → H¹(K^h_∞) ≅ ℤ/ℓ → H²_c → 0`; countable vs uncountable, same Galois group | true | none |
| 2.6 (a)–(c) | `(ℤ/2)²`, `ℤ/6`; `d = id` with `Y = ℤ/4`, `n = 2`; non-additive `f`, `g` | `4`, `6` characters; `X/2X ≅ ℤ/2 ≅ Hom(Y[2], ℚ/ℤ)`; `q(0)(1)` forced to `1/3`; exponent `2` against `4` | true | none |
| 2.6 (d), `splits_of_forall_prime_lock` | `Y = 0`; `X = 0, Y = ℚ`; `X = 0, Y = ℤ/3`, `ℓ = 2, 3`; one-tactic probe | `Y = 0`: lock ⇔ `ℓ`-divisible; `ℚ`: locks hold, `d = 0` not onto; `ℤ/3`: lock at 3 fails; `simp`, `aesop`, `exact?`, `rfl`, `tauto` fail | true; README = Lean | none |
| 2.7 | `n = p, ℓ` on `𝔾_m`; `2·id` on the `μ_2` and `μ_3` pockets | `μ_p = 0`, Kummer not onto; `μ_ℓ` pulls; `0` on a group killed by 2, bijective on `H³` of order 3 | true | none |
| 2.8 (d), (e) | `0 → ℤ →2 ℤ → ℤ/2`, `n = 2`; `ℚ`; `i ≥ 2` | 2-torsion row `0 → 0 → 0 → ℤ/2` not exact; `ℚ` nonzero without ℓ-torsion; `H^{i−1}(fields)` and `Hⁱ(U)` torsion | true | none |
| 3.9 | `A = D = 0`; `−tr`; calibration with `ord_0 − ord_∞` | all groups `0`, `d = 0` splits; `Splits(−d) ⇔ Splits(d)`; unit `T`, `n = 4`: `2/4 ≠ 0 = tr(0)` | true | none |
| 3.9 against OAI26lib CompactSupportDuality/Spec.lean 40–64 | Trace, Calibrated, Compatible, Duality, Theory | same quantifiers: `n ≠ 0`, `Σ_v ord`, every skein of `B.flip`, `Module.Finite ℤ D(U_p)`, `i ≥ 3` | agrees | none |
| 3.10 (d) | `ℤ/4` with `f(1) = 1/4`; `(ℤ/2)²` | `e = id`; every value killed by 2, `1/4` not taken | true | none |
| 3.11 (a) | cocycle identity in `W/n`, both connecting-map signs | `d(a₂, −u₂) = (n a₁, n u₁ − z)` ⇒ `δ_hs z = −n t`, `tr(cup_n x) = deg z / n`; other sign gives the same | true | none |
| 3.11 (c)–(e), §R02.4.10 | `U_p` with ends of degree 1; `u = (T,1), (T,T)`, `n = 6`; `H²(U_p, 𝔾_m)` | gcd 1; traces `1/6`, `1/3`; `H² = 0 ⊕ ℚ/ℤ`, `HC²(GM_p) = 0` (invariant `χ(φ)` at 0) | true | none |
| 3.12 (c), (d) | steps (2)–(6), `F` killed by `ℓ`; `X = 0, Y = ℤ/3`; `ℤ/ℓ → 𝔾_m` over `𝔽_q` | `inv` takes `1/ℓ` and `#H³(C(M)) = ℓ` give the bijection; `r∘f = id`; lock at 2, not onto; maps = `μ_ℓ(𝔽_q)` | true | none |
| §F.0.A3 | `Spec k`; infinite constant sheaf; `j_!Λ` | finite sheaves finite locally constant; bijective maps, infinite stalks; map `0 → ℤ/2` | true; Stacks 0GJ7, 0GKC | none |
| §R02.4.9 | `𝔾_m/𝔽_3`, `ℓ = 2`; `𝔾_m/𝔽_5`, `ℓ = 3`; trivial `ℤ/2` over `Ẑ` | `ℤ/2` against `μ_2(𝔽_3)`; `0` against `1`; `H⁰, H¹, H² = ℤ/2, ℤ/2, 0` | true; Milne II 3.1, 3.3 | none |
| §R02.4.10 needs line | route read step by step | no step uses §R02.4.9 | spurious need | N03 |
| Summary, step headline | "duality reduces to the same two statements at `p`" | assembly needs locks at every prime incl. `p`; vanishing = torsion (2.8 (e)) + no ℓ-torsion for every ℓ | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 (through Dependencies) | yes, open head | yes | (a)–(c) frames, cup; (e) pockets, `C`; (f) pocket of a group, `tip_v`; (i) compact frame, end classes |
| 1.1 | CrystalsAndSyntomicWindows §1.1 (through Dependencies) | accepted board design, not in the repository | yes | (a) `k`, `G_k`, returning series (`L_k`), `φ = a⁻¹`; (b) PID |
| 1.1 | NeronModelsAndHeights §1.1 | yes, open head | yes | (a) `ι_e`, signs; (b) `ℙ¹`, ends of degree one |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | `A_s`, stalks `A(O^sh)`, pull-back (c) |
| 1.2 | EtaleCohomologyFoundations §§F.0.1, F.0.2 | main | yes | finite lisse = locally constant, finite values; finite étale covers |
| 1.2 | EtaleCohomologyFoundations §F.0.A3 | this pull request | yes | Stacks 0GJ7 under the finitely-many-components hypothesis, covering locally noetherian |
| 1.2 | AbelianDualityAndLifting §1.1 | yes, open head | yes | commutative groups over a base |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | (a) stalks |
| 1.3 | AbelianDualityAndLifting §1.1 | yes, open head | yes | (a3) projective abelian schemes |
| 1.3 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | `[n]` finite locally free of rank `\|n\|^{2g}`, étale where `n` invertible |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | stalks |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1, CrystalsAndSyntomicWindows §1.1 | as above | yes | pockets over `G_k`, `φ` |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | (g) conditions |
| 1.5 | CrystalsAndSyntomicWindows §1.1 | board design | yes | (b) PID |
| 1.5 | NeronModelsAndHeights §1.1 | yes, open head | yes | `G_p`, `L_p` |
| 1.5 | SchemeAndStackFoundations §2.11 | main | yes | `hilbert90` |
| 1.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | sections are `S`-morphisms |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | (e) Godement banks |
| 1.13 | NeronModelsAndHeights §1.1 | yes, open head | yes | (b) closed points `0`, `∞` of `ℙ¹` (DVR local rings follow from regularity) |
| 1.13 | EtaleCohomologyFoundations §§F.2.5, F.9 | main; this pull request | yes | `RΓ_c` on torsion domain; fibre over `K^h_i`, torsion stalks, `X` proper |
| 1.13 | DefectOfValuedFields §4.1 | main | yes | henselian `K` separably closed in `K̂`; splitting-field approximation |
| 1.13 | SchemeAndStackFoundations §2.15 | main | yes | `etale_galois_comparison` |
| 1.13 | SchemeAndStackFoundations Layer 2 (Godement section) | RankGapsOnThickCrosses head (§2.28 there) | yes | `etaleGodement_cohomology` |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | (e) termwise maps |
| 2.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | stalks |
| 2.7 | SchemeAndStackFoundations §2.1 | main | yes | `etaleAdjunction` |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | (e), (i) |
| 2.8 | AbelianDualityAndLifting §1.1 | yes, open head | yes | groups and points |
| 2.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | (a) |
| 2.8 | SchemeAndStackFoundations Layer 2 (Godement section) | RankGapsOnThickCrosses head | yes | complexes compute `Sheaf.H` |
| 2.14 | EtaleCohomologyFoundations §F.3 | main | yes | `affineArtinVanishing` |
| 2.14 | ArithmeticGaloisDuality §R02.4.9 | this pull request | yes | finiteness, vanishing above 3, `#H³_c(U, μ_ℓ) = ℓ`, duality, last clause |
| 3.9 | AbelianDualityAndLifting §§1.1, 3.6 | yes, open head | yes | (b) dual pairs incl. projective case; §3.6 opening, (a), (d) |
| 3.10 | AbelianDualityAndLifting §3.6 | yes, open head | yes | (b) bends; (d) maps along bends, Baer sum, split row at 0 |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | (a), (b), (i) |
| 3.11 | NeronModelsAndHeights §1.1 | yes, open head | yes | (b) degree one |
| 3.11 | SchemeAndStackFoundations §2.16 | main | yes | `curve_Gm_cohomology` |
| 3.11 | SchemeAndStackFoundations Layer 2 (Godement section) | RankGapsOnThickCrosses head | yes | — |
| 3.11 | ArithmeticGaloisDuality §R02.4.10 | this pull request | yes | (a) `h/n` quasi-isomorphism; (b) calibration; (c) gcd-1 richness |
| 3.12 | AbelianDualityAndLifting §§1.1, 2.3, 3.6 | yes, open head | yes | (étale multiplication); §3.6 (e) (divide), (realize) over every scheme |
| 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | `A[ℓ]` finite étale |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | — |
| Conventions | GaloisActionOnEtaleCohomology §2.7 (a) | DivisorClasses…PartIII head | yes | fibre of `1 − φ^*` after reduction mod `m` |
| §F.0.A3 | EtaleCohomologyFoundations §F.0.1 | main | yes | stalks, locally constant |
| §F.9 | EtaleCohomologyFoundations §§0.7, F.2.5; SchemeAndStackFoundations §§2.11, 2.15 | main | yes | localization triangle; `lowerShriekIso`; `finite_pushforward_exact`; Gabber, limits |
| §R02.4.9 | EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3, F.3.0; SchemeAndStackFoundations §2.15 | main | yes | curve duality, finiteness, dimension bound, Hochschild–Serre |
| §R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15, 2.16 | main | yes | — |
| §R02.4.10 | §R02.4.9 | this pull request | not used | N03 |

- Source locators checked against the text: MilneADT 9 (II §2 p. 166; Proposition 2.3 (d) and Lemma 2.4, pp. 166–167, where `K_v` is the henselian field; Proposition 2.6 p. 169; Theorem 3.1 and Corollary 3.3 p. 177; Theorem 5.2 p. 199; III Lemma 8.1 p. 289; B.4, B.5 pp. 314–315); Stacks 5 (§59.75, Remark 59.75.3, Lemmas 59.75.5, 59.75.6, 59.57.6); OAI26TCD 2 (§13.2.1 p. 64, Theorem 1.2 p. 2); Suz20 2 at arXiv v4 numbering; OAI26lib 3 files (CompactSupportDuality/Spec.lean 40–64, Splits.lean, Lock.lean).
- Library declarations opened at the pins: 25 by `#check` (the five and four lemmas, `CharacterModule` lemmas, `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity`, `IsFinite.of_isProper_of_locallyQuasiFinite`, `isConservative_pointSmallEtale`, `IsLocallyConstantIn.kernel` under `[IsNoetherianRing Λ]`, `LocallyQuasiFinite.of_formallyUnramified`, `GmEtale`, `muEtale`, the `zHat` and `ContinuousCohomology` lemmas, `specEquivPic`, `subsingleton_spec`, `neighbourhoodLimitConeIsLimit`, `galoisGroupEquivZHat`); also `IsFiniteLisse` (finitely generated values), `TauCeti.AlgebraicGeometry.AbelianScheme`, Mathlib's GCD-domain instance on `CommRing.Pic`, and `CharacterModule := A →+ AddCircle (1 : ℚ)`.
- Cross-roadmap citations resolved: 48 rows above, plus SchemeAndStackFoundations §2.28 (torsion above the non-torsion locus) at the DivisorClasses…PartIII head, AbelianDualityOnToriPartII's contract with this roadmap (every clause it names exists here), EtaleHomotopyTypes §3.8a's request for the specialization criterion, and DivisorClassesOnSurfacesOverFiniteFields §5.3 (Kato–Trihan).
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 161 roadmaps, 1075 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s)`. No change outside the folder other than the two supplier additions.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses 'sorry'` at line 79. The file has no `variable`; the elaborated types of `Splits`, `Lock` and `splits_of_forall_prime_lock` carry every binder and match README 2.6 (b)–(d). The four "not statable" headlines were checked: Mathlib and Tau Ceti at the pins have no pockets, frames, étale compact supports or biextensions.
- Filed text: 15 sections compared (scope, statuses, notation, owned elsewhere, deep terms, §§1–12 of the filed text, board issue 45408; and the manuscript paragraph); departures: none. Filed §6 is carried as corrected by design finding F02 (`f`, `g` additive), and the 2.6 Checks show the filed wording false without it. Citations to DivisorClasses…PartIII §§2, 8, 9 follow that text to §1.2, SchemeAndStackFoundations §2.28 and GaloisActionOnEtaleCohomology §2.7, their names at its head.
- Beyond the filed text: §§1.13 and 2.14, and clauses 1.3 (e), 3.11 (e), 3.12 (d), which remove the class hypotheses; all are sourced and checked above.
- Wording: 14 passages compared (§F.0.A3 statement, definition and sketch against Stacks §59.75; §F.9 against Milne II 2.3–2.4; §§R02.4.9, R02.4.10 against Milne II 2.1–3.3; README 1.2 (b), 1.13, 2.6, 3.9, the last Check of 3.11, and the manuscript paragraph against Stacks, Milne, OAI26lib, OAI26TCD). The longest shared run is 6 words (§F.0.A3 against Stacks §59.75: "a geometric point of the strict").

Downstream use: duality class (3.9 (e); filed headline; AbelianDualityOnToriPartII §3.12 proves it), 9 clauses: prime `p` → Conventions; compact frame of `GM_p`, goodness `h` → CrystalsAndSyntomicWindowsPartVI §1.1 (a), (i); trace on `HC³(GM_p)` → 3.9 (b), CrystalsAndSyntomicWindowsPartVI §1.1 (e), (f); calibration (`cup_n`, `endPair`, `ord_v`, `frac_n`) → CrystalsAndSyntomicWindowsPartVI §1.1 (b), (i), Conventions, Mathlib `LaurentSeries`; groups and biextensions with classes and flips → AbelianDualityAndLifting Conventions, §3.6 (a); dual pair → AbelianDualityAndLifting §1.1 (b), projective; `D(U_p)` finitely generated → Mathlib `Module.Finite`; compatible pairing via extensions at a point and `δ_E` → 3.9 (a), (c), AbelianDualityAndLifting §3.6 (d), 2.8 (a), CrystalsAndSyntomicWindowsPartVI §1.1 (e); Splits → 2.6 (b).

Downstream use: step at `ℓ ≠ p` (3.12 (d); used by AbelianDualityOnToriPartII), 6 clauses: rich trace → 3.10 (d); dual pair and biextension → AbelianDualityAndLifting §§1.1 (b), 3.6; `cap(tr, B)` → 3.10 (c); Lock → 2.6 (c); `HC^i` → 1.1 (c); the four hypotheses discharged → AbelianDualityAndLifting §3.6 (e), AbelianSchemesAndArithmeticModuli §A3.2, 2.14, 1.3 (d).

Downstream use: calibrated rich trace (3.11 (e)), 4 clauses: `h` → CrystalsAndSyntomicWindowsPartVI §1.1 (a), (i); trace and calibration → 3.9 (b); existence → ArithmeticGaloisDuality §R02.4.10 (b) through the dictionary of 3.11 (e) (the `cup_n` composites agree term by term with CrystalsAndSyntomicWindowsPartVI §1.1 (b)); richness → §R02.4.10 (c) with the ends of degree one (NeronModelsAndHeights §1.1 (b)). None of the three is statable at the pins; the assembly lemma, their algebraic step, elaborates with `[AddGroup.FG Y]` as its one hypothesis beyond the pairing.

Overlap check: read AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartII, NeronModelsAndHeightsPartII, AbelianDualityAndLifting, TwistedBundlesAndHermitianPencils. Shared: pockets, frames, `cup_n` and `endPair`, owned by CrystalsAndSyntomicWindowsPartVI and recalled here by citation; `(W_p)`, defined here as a named hypothesis (3.11 (b)) and proved by AbelianDualityOnToriPartII §1.3, which cites this roadmap. Nothing has two owners. A search of all roadmaps for the four supplier additions found no earlier statement.

Source independence: 14 passages compared with 4 sources (Stacks, MilneADT, OAI26TCD, OAI26lib); none shared beyond 6 consecutive words. Largest share: OAI26lib, about 79 of 97 locators. Contents compared with OAI26lib's file list as the provenance section gives it: independent. Each section draws on files from several of its folders, and the layer order is the one the needs lines force.

Research link: Layer 3 states, in the OpenAI formal library's form, the duality for abelian schemes over an open curve over a finite field (Milne, ADT II Theorem 5.2 and III §8; Suzuki 2020). OAI26TCD §13.2.1 takes that duality toward its Theorem 1.2, Birch–Swinnerton-Dyer over function fields. This rests on the README's provenance section and those sources, read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): the duality class, calibrated trace and pairing are carried by OAI26lib (CompactSupportDuality/Spec.lean, read at 25d68c0), which meets the published-mathematics test; field arithmetic geometry; no cited author matches CBirkbeck; the compact-support headline rests on Milne, ADT (Academic Press 1986).

## Not verifiable

- Suzuki's published (Nagoya Math. J. 240) numbering of Proposition 3.2.1 and Theorem 3.1.3: only arXiv v4 was read. The publisher's text and venue were not opened.
- OAI26lib locators other than CompactSupportDuality/Spec.lean (lines 40–64), Splits.lean and Lock.lean were not opened: about 75 file-and-line locators, including the Assembly lines.
- CrystalsAndSyntomicWindows §1.1 was read in its accepted board design; that roadmap is not yet in the repository.

## Source issues

- none

## For the human reviewers

- Licence: `Splits` and `Lock` in `TauCetiRoadmap/AbelianDualityOnTori/Suggested.lean` match github.com/openai/math (commit 25d68c0) CompactSupportDuality/Splits.lean and Lock.lean in name, binder names and statement; `splits_of_forall_prime_lock` restates its `Lock.assemble`. LICENSE: Apache 2.0, placeholder unfilled.
- Not tested: OAI26lib holds the largest share of the locators (about 79 of 97), but only three of its files were read; its full tree was not compared.
