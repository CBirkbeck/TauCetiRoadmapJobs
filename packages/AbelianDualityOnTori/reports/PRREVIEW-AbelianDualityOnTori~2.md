# Review of AbelianDualityOnTori (pull request #9832 at 3f6cbd8)
**Verdict:** accepted

**Summary.** Accepted: there are no findings. The head is the one the previous review read, and that review had no findings to repair; this round rechecked the whole roadmap independently. The mathematics holds where I recomputed it: the trace identity of 3.11 (a) and of ArithmeticGaloisDuality §R02.4.10, each step of 3.12 (c), the assembly lemma, the four supplier additions against Milne and the Stacks project at their locators, and every Check. There are two small corrections (the description's account of what must merge first, and a second adder of EtaleCohomologyFoundations §F.9) and three format notes, none blocking. One licence question is left for the human reviewers.

## C01 — The description says the open pull requests that must merge first are in its merge order, but CrystalsAndSyntomicWindows is now an open pull request and is not there.

A reader of the description would take this pull request to be mergeable once the listed chain has merged. The README takes §1.1 (a), (b) of CrystalsAndSyntomicWindows (the geometric rings `G_k`, `L_k`, `φ`, and the principal ideal property) in its Conventions and in 1.1, 1.4 and 1.5, and the Dependencies of Layer 1 name that section. The description says "The open pull requests that must merge first are in the merge order below", and its dependency list still reads "CrystalsAndSyntomicWindows (no pull request yet)"; that roadmap has since been opened as a pull request, and the merge-order chain does not contain it.

The sentence would be right as: "The open pull requests that must merge first are in the merge order below, together with the pull request that adds CrystalsAndSyntomicWindows." The earlier review's remark on the same paragraph is otherwise met: CrystalsAndSyntomicWindowsPartVI and the pull request that writes the Godement section into SchemeAndStackFoundations are now in the chain.

## C02 — EtaleCohomologyFoundations §F.9 has two adders.

This pull request adds §F.9 (compact support on a curve as a fibre over the henselian local fields) at the end of Layer EC.5; the pull request of TwistedBundlesAndHermitianPencilsPartIV adds a different unit under the same id. The second to merge renumbers its addition and its citations (here: 1.13, the Conventions, the scope section and the supplier contract).

## N01 — The needs lines could cite the two CrystalsAndSyntomicWindows roadmaps by section.

The needs lines of 1.1, 1.4, 1.5, 1.13, 2.7, 2.8 and 3.11 send the reader to the layer's Dependencies for "the sections of CrystalsAndSyntomicWindowsPartVI and CrystalsAndSyntomicWindows". Both roadmaps now exist as open pull requests with a §1.1, so the lines could write `CrystalsAndSyntomicWindowsPartVI §1.1` and `CrystalsAndSyntomicWindows §1.1` directly, and the Conventions bullet on citations could go.

## N02 — `k` names two things.

The Conventions fix `k` as an algebraic closure of `𝔽_p`; the extension criteria (Conventions, *Named statements*, and the paragraph after 3.12 (d)) use `k` for a commutative ring with `Spec k` locally noetherian. Another letter there would remove the clash.

## N03 — The needs line of ArithmeticGaloisDuality §R02.4.10 lists a section its sketch does not use.

The needs line of the added §R02.4.10 lists §R02.4.9, but no step of (a)–(c) uses it: (a) rests on the Hochschild–Serre covering, limits and `TauCeti.zHat.h1AddEquivCoinvariants`, (b) on SchemeAndStackFoundations §§2.11, 2.15, 2.16. Dropping it removes a scheduling edge that carries nothing.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: end maps, Frobenius, fibre sign, `frac` | `T + T⁻²`; `𝔽_8`, `β³ = β + 1`; `f = 0 : ℤ → ℤ`; `frac_6(3)` | `ι_∞ = T⁻¹ + T²`; `β⁴ = β² + β` vs `β²`; `δ(1) = [(0, −1)]`; `3/6 = 1/2` | true | none |
| Conventions: (RE) | noetherian `X`, `dim ≤ d`; a field (`d = 0`) | no point with closure of dimension `> d`, so the cited section's hypothesis is empty; Galois `H^i`, `i ≥ 1`, torsion | holds | none |
| 1.1 pockets, `endPair` | `(T, T⁻¹)`, `(T, 1)`, `(T, T)`; `A = 0` | units `cT^i ↦ (cT^i, cT^(−i))`: only the first pair is global; order sums `0, 1, 2`; all terms `0` | true | none |
| 1.2 (a)–(d) lisse sheaves, lifting | `j_!(ℤ/2)`; `ℤ` over `Λ = ℤ`; `S ⊔ S → S`; generic point of a strictly henselian DVR | `0 → ℤ/2` not bijective; `ℤ` f.g. not finite; 2 lifts, 1 through `v`; no section | true | none |
| 1.3 tameness | `𝔾_m`, `n = p, 1, 0, ℓ`; abelian scheme of dimension `g` | `T` has no `p`-th root in `𝔽_p(T)^sep`; kernel `0`; `0` not onto; `x^n − c` derivative a unit; rank `n^(2g) ≥ 1` | true | none |
| 1.4 Top, coinvariants | `(p, ℓ) = (3,2), (5,3), (7,3)`, constant `ℤ/ℓ`; `μ_ℓ`; `ℙ¹_k` | coinvariants of `p^(±1)` on `ℤ/ℓ(−1)`: orders `2, 1, 3 = gcd(ℓ, p−1)`; `μ_ℓ`: `ℓ`; `H²(ℙ¹_k, μ_ℓ) = ℤ/ℓ ≠ 0` | true | none |
| 1.5 units, Pic | `T + T²`; `βT³`; `ℤ[√−5]`; `R = K = ℤ`; a field as `R` | orders `1, −2`, sum `−1`; `φ` keeps order `3`; class number `2`; `Pic ℤ = 0`; Mathlib instance for PID found by `inferInstance` | true | none |
| 1.13 comparison, §F.9 | degree 0, `ℤ/ℓ`; `𝔸¹ ⊂ ℙ¹`, `k` separably closed; `K^h_0` vs `𝔽_p((T))` | `ker(ℤ/ℓ → (ℤ/ℓ)²) = 0 = H⁰_c`; `H¹_c = 0`, `H²_c ≅ H¹(K^h_∞) = ℤ/ℓ`; countable vs uncountable, same Galois group | true | none |
| 2.6 (a)–(c) | `(ℤ/2)²`, `ℤ/6`; reduction `ℤ → ℤ/2`; `ℚ/ℤ ⊕ ℚ`; `d = id`, `Y = ℤ/4`, `n = 2`; non-additive `f`, `g` | `4`, `6`; kernel `2ℤ` not 2-divisible in itself; kernel `ℚ` divisible; `X/2X ≅ ℤ/2 ≅ Hom(Y[2], ℚ/ℤ)`; `q(0)(1) = 1/3` impossible | true | none |
| 2.6 (d), `splits_of_forall_prime_lock` | `Y = 0`; `X = 0`, `Y = ℚ`; `X = 0`, `Y = ℤ/3`, `ℓ = 2, 3` | lock ⇔ `ℓ`-divisible; all locks hold, `d = 0` not onto; lock at `2` holds, at `3` fails (`χ∘3 = 0` for `χ ≠ 0`) | true; README = Lean | none |
| 2.7 torsion pockets | `𝔾_m`, `n = ℓ, p`; `2·id` on `μ_2`, `μ_3` pockets | `μ_ℓ` pulls; `μ_p = 0`, Kummer not onto; `0` on groups killed by `2`, bijective on `H³` of order `3` | true | none |
| 2.8 (c)–(e) | `0 → ℤ →2 ℤ → ℤ/2`, `n = 2`; `ℚ`; fibre sequence, `i ≥ 2` | torsion row `0 → 0 → 0 → ℤ/2` not exact; `ℚ ≠ 0` without `ℓ`-torsion; `H^(i−1)`(fields) and `H^i(U)` both torsion | true | none |
| 2.14 top class, §R02.4.9 | `𝔾_m/𝔽_3`, `ℓ = 2`; `𝔾_m/𝔽_5`, `ℓ = 3`, `F = ℤ/3, μ_3`; trivial `ℤ/2` over `Ẑ` | `#Hom(ℤ/2, μ_2) = 2 = #H³_c`; both sides trivial; `μ_3`: `3`; `H⁰, H¹, H² = ℤ/2, ℤ/2, 0` | true; Milne II 3.3 (b) at `r = 0` | none |
| 3.9 duality class vs the formal library | `A = D = 0`; `−tr`; calibration with `ord_0 − ord_∞`, `i = 1`, `n = 4` | all groups `0`; `Splits(−d) ⇔ Splits(d)`; `2/4 ≠ 0 = tr(0)`; quantifiers match `Trace`, `Calibrated`, `Compatible`, `Duality`, `Theory` | agrees | none |
| 3.10 pairing, richness | bend directions against AbelianDualityAndLifting §3.6 (b), (d); `ℤ/4`, `f(1) = 1/4`; `(ℤ/2)²` | row extension of `P` at `g(z)` maps to that of `P′` at `z` over `f`; `e = id`; every value killed by `2` | true | none |
| 3.11 (a), §R02.4.10 (b) | cocycle identity in `W/n`, both signs of the connecting map | `d(a₂, −u₂) = (n·a₁, n·u₁ − z)` so `δ(z) = −n·t`, `n·w(t) = deg z`; same with `y ↦ (0, y)` | true | none |
| 3.11 (c)–(e), §R02.4.10 (a), (c) | `U_p`, ends of degree 1; `u = (T, 1), (T, T)`, `n = 6`; `H²(U_p, 𝔾_m)`; degrees `2, 3` | traces `1/6`, `1/3`; `H²(Ẑ, k^×) ⊕ H²(Ẑ, ℤ) = 0 ⊕ ℚ/ℤ`, `HC² = 0`; `−2 + 3 = 1` | true | none |
| 3.12 (a)–(d) the step at `ℓ` | steps (2)–(6) recomputed; `X = 0`, `Y = ℤ/3`; `ℤ/ℓ → 𝔾_m` over `𝔽_q` | `inv` hits `1/ℓ`, `#H³(C(M)) = ℓ` ⇒ bijection; `r∘f = id`; `cap(x)(y) = w(δx)`; lock at 2 without onto; maps `= μ_ℓ(𝔽_q)` | true | none |
| §F.0.A3 | `Spec k`; infinite constant sheaf; `j_!Λ` | every finite-stalk sheaf finite locally constant; bijective maps with infinite stalks; `0 → ℤ/2` | true; Stacks 0GJ7, 0GKC | none |
| Summary: "duality reduces to the same two statements at `p`" | assembly needs locks at every prime; vanishing above 2 | locks at `ℓ ≠ p` from 3.12 (d); torsion (2.8 (e)) plus no `ℓ`-torsion for each `ℓ ≠ p` leaves `p` | true | none |
| Description, paragraph on dependencies | merge-order chain against the roadmaps the README cites | CrystalsAndSyntomicWindows cited (§1.1), open as a pull request, absent from the chain | out of date | C01 |
| §F.9 id | other open pull requests adding to Layer EC.5 | one other adder of the same id with another subject | collision at merge | C02 |
| §R02.4.10 needs line | sketch read step by step | no step uses §R02.4.9 | unused need | N03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | CrystalsAndSyntomicWindowsPartVI §1.1 (through Dependencies) | yes, open head | yes | (a)–(c) frames, cup; (e) pockets, `C`; (f) pocket of a group, `tip_v`; (i) compact frame, end classes |
| 1.1 | CrystalsAndSyntomicWindows §1.1 (through Dependencies) | yes, open head | yes | (a) `k`, returning series, `φ = a⁻¹`; (b) principal ideal domain |
| 1.1 | NeronModelsAndHeights §1.1 | yes, open head | yes | (a) `ι_e`, signs; (b) ends closed of degree one |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | `A_s`, stalks over strict localisations, pull-back (c) |
| 1.2 | EtaleCohomologyFoundations §§F.0.1, F.0.2 | main | yes | finite lisse = locally constant with finite fibres; finite étale covers |
| 1.2 | EtaleCohomologyFoundations §F.0.A3 | this pull request | yes | covers locally noetherian schemes |
| 1.2 | AbelianDualityAndLifting §1.1 | yes, open head | yes | commutative groups over a base |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | (a) stalks |
| 1.3 | AbelianDualityAndLifting §1.1 | yes, open head | yes | (a3) projective abelian schemes |
| 1.3 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | `[n]` finite locally free of rank `\|n\|^(2g)`, étale where `n` is invertible |
| 1.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | stalks |
| 1.4 | CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindows §1.1 | open heads | yes | pockets; `G_k`, `φ` |
| 1.5 | CrystalsAndSyntomicWindowsPartVI §1.1; CrystalsAndSyntomicWindows §1.1 | open heads | yes | (g) conditions; (b) principal ideal domain |
| 1.5 | NeronModelsAndHeights §1.1 | yes, open head | yes | `G_p`, `L_p` |
| 1.5 | SchemeAndStackFoundations §2.11 | main | yes | `hilbert90` |
| 1.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | sections are `S`-morphisms |
| 1.13 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | (e) Godement banks |
| 1.13 | NeronModelsAndHeights §1.1 | yes, open head | yes | (b) |
| 1.13 | EtaleCohomologyFoundations §§F.2.5, F.9 | main; this pull request | yes | `RΓ_c` on the torsion domain; fibre over `K^h_i` |
| 1.13 | DefectOfValuedFields §4.1 | main | yes | henselian `K` separably closed in `K̂`; splitting fields of nearby polynomials |
| 1.13 | SchemeAndStackFoundations §2.15 | main | yes | `etale_galois_comparison` |
| 1.13 | SchemeAndStackFoundations Layer 2 (Godement section) | head of the RankGapsOnThickCrosses pull request | yes | Godement complex computes cohomology; strict functoriality |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | (e) |
| 2.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | stalks |
| 2.7 | SchemeAndStackFoundations §2.1 | main | yes | the adjunction of inverse and direct image |
| 2.8 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | (e), (i) |
| 2.8 | AbelianDualityAndLifting §1.1 | yes, open head | yes | groups and points |
| 2.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | (a) |
| 2.8 | SchemeAndStackFoundations Layer 2 (Godement section) | as above | yes | — |
| 2.14 | EtaleCohomologyFoundations §F.3 | main | yes | `affineArtinVanishing`, no condition on torsion orders |
| 2.14 | ArithmeticGaloisDuality §R02.4.9 | this pull request | yes | all five clauses |
| 3.9 | AbelianDualityAndLifting §§1.1, 3.6 | yes, open head | yes | (b) dual pairs; §3.6 opening, (a), (d) |
| 3.10 | AbelianDualityAndLifting §3.6 | yes, open head | yes | (b) bends; (d) maps along bends, Baer sum, splitting at 0 |
| 3.11 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes, open head | yes | (a), (b), (i) |
| 3.11 | NeronModelsAndHeights §1.1 | yes, open head | yes | (b) degree one |
| 3.11 | SchemeAndStackFoundations §2.16 | main | yes | `curve_Gm_cohomology` |
| 3.11 | SchemeAndStackFoundations Layer 2 (Godement section) | as above | yes | — |
| 3.11 | ArithmeticGaloisDuality §R02.4.10 | this pull request | yes | (a), (b), (c) |
| 3.12 | AbelianDualityAndLifting §§1.1, 2.3, 3.6 | yes, open head | yes | (étale multiplication); §3.6 (e) over every scheme |
| 3.12 | AbelianSchemesAndArithmeticModuli §A3.2 | main | yes | `A[ℓ]` finite étale where `ℓ` is invertible |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes, open head | yes | — |
| §F.0.A3 | EtaleCohomologyFoundations §F.0.1 | main | yes | stalks, locally constant |
| §F.9 | EtaleCohomologyFoundations §§0.7, F.2.5; SchemeAndStackFoundations §§2.11, 2.15 | main | yes | localization triangle; `lowerShriekIso`; `finite_pushforward_exact`; Gabber, limits |
| §R02.4.9 | EtaleCohomologyFoundations §§0.11, F.0.1, F.2.5, F.3, F.3.0; SchemeAndStackFoundations §2.15 | main | yes | curve duality over a base; finiteness; dimension bound; Hochschild–Serre |
| §R02.4.10 | SchemeAndStackFoundations §§2.11, 2.15, 2.16 | main | yes | — |
| §R02.4.10 | §R02.4.9 | this pull request | not used | N03 |

- Previous review: same head; it had no findings. Its two small corrections and three format notes were rechecked: the description remark is partly met (C01), the rest stand unchanged (C02, N01–N03).
- Source locators checked against the text: MilneADT 10 (II §2 pp. 165–166 with `K_v` the henselian field, 2.3, 2.4, 2.6, 3.1, 3.3, 5.2; III 8.1; B.4, B.5, printed pages as cited); Stacks 5 (0GJ2, 0GJ5, 0GJ7, 0GKC, 0DV3); OAI26TCD 2 (§13.2.1 p. 64, Theorem 1.2); Suz20 2 (arXiv v4 numbering); OAI26lib 18 files, about 45 file-and-line locators, all at the lines given.
- Library declarations opened at the pins: 26 by `#check` in one probe elaborated at the pins (every Mathlib and Tau Ceti name of the README and of the four additions), plus `CategoryTheory.Sheaf.H` read in its file; `IsFiniteLisse` unfolds to locally constant with finitely generated values, `IsLocallyConstantIn.kernel` asks `[IsNoetherianRing Λ]`, `CharacterModule ℤ = (ℤ →+ AddCircle (1 : ℚ))` by `rfl`.
- Cross-roadmap citations resolved: 46 rows above; also GaloisActionOnEtaleCohomology §2.7 (a) and the SchemeAndStackFoundations section on torsion above the non-torsion locus at the DivisorClassesOnSurfacesOverFiniteFieldsPartIII head, ArithmeticGaloisDuality §§R02.4.5, R02.2.1, D7.5, EtaleCohomologyFoundations §0.8, and AbelianDualityOnToriPartII's contract with this roadmap.
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 163 roadmaps, 1089 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s)`. No change outside the folder other than the two supplier additions.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `declaration uses 'sorry'` at line 79. No `variable`; the three elaborated types carry every binder (`[AddGroup.FG Y]` on the theorem) and match 2.6 (b)–(d). One-tactic probe on the theorem: `simp`, `simp_all`, `rfl`, `infer_instance`, `tauto`, `aesop`, `exact?` all fail. The four headlines need pockets, compact frames, biextensions and `RΓ_c`, none at the pins.
- Filed text: 12 sections compared, with the paragraphs on scope, statuses, what is owned elsewhere, deep terms and the manuscript (board issue 45408); departures: none. Filed §6 (b) is carried as `corrected: F02` (additive `f`, `g`), and the 2.6 Checks show the filed wording false without it; citations of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§2, 8, 9 follow that text to its §1.2, the SchemeAndStackFoundations torsion section and GaloisActionOnEtaleCohomology §2.7.
- Beyond the filed text: §§1.13 and 2.14 and clauses 1.3 (e), 3.11 (e), 3.12 (d), which discharge the class hypotheses; each is sourced and in the table above.

Downstream use: the duality class (3.9 (e); the filed headline, proved by AbelianDualityOnToriPartII), 9 clauses: prime `p` → Conventions; compact frame of `GM_p` and goodness `h` → CrystalsAndSyntomicWindowsPartVI §1.1 (a), (i); trace on `HC³(GM_p)` → 3.9 (b); calibration (`cup_n`, `endPair`, `ord_v`, `frac_n`) → CrystalsAndSyntomicWindowsPartVI §1.1 (b), (i), Conventions; groups, biextensions, classes, flips → AbelianDualityAndLifting Conventions, §3.6 (a); dual pair → AbelianDualityAndLifting §1.1 (b); `D(U_p)` finitely generated → Mathlib; compatible pairing through extensions at a point and `δ_E` → 3.9 (a), (c), 2.8 (a), AbelianDualityAndLifting §3.6 (d); Splits → 2.6 (b).

Downstream use: the step at `ℓ ≠ p` (3.12 (d); used by AbelianDualityOnToriPartII), 6 clauses: rich trace → 3.10 (d); dual pair and biextension → AbelianDualityAndLifting §§1.1 (b), 3.6; `cap(tr, B)` → 3.10 (c); Lock → 2.6 (c); `HC^i` → 1.1 (c); the four class hypotheses discharged → AbelianDualityAndLifting §3.6 (e), AbelianSchemesAndArithmeticModuli §A3.2, 2.14, 1.3 (d).

Downstream use: the calibrated rich trace (3.11 (e)), 4 clauses: `h` → CrystalsAndSyntomicWindowsPartVI §1.1 (a), (i); trace and calibration → 3.9 (b); existence → ArithmeticGaloisDuality §R02.4.10 (b) through the dictionary of 3.11 (e); richness → §R02.4.10 (c) with ends of degree one (NeronModelsAndHeights §1.1 (b)). None of the three is statable at the pins; the assembly lemma, their one algebraic step, elaborates.

Overlap check: read AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartII, NeronModelsAndHeightsPartII, AbelianDualityAndLifting, TwistedBundlesAndHermitianPencils. Shared: pockets, frames, `cup_n` and end classes, owned by CrystalsAndSyntomicWindowsPartVI and recalled here by citation; `(W_p)`, defined here (3.11 (b)) and proved by AbelianDualityOnToriPartII §1.3, which cites this roadmap. Nothing has two owners.

Source independence: 15 passages compared with 4 sources (Stacks, MilneADT, OAI26TCD, OAI26lib: §F.0.A3 against Stacks §59.75; §F.9 and §§R02.4.9, R02.4.10 against Milne II 2.3–3.3; 1.2 (b), 2.6, 3.9, 3.10 (d), 3.12 (c), the three Lean docstrings and the manuscript paragraph); none shared beyond 7 consecutive words ("degree modulo m after extension by zero", OAI26TCD §13.2.1). Largest share OAI26lib, about 65 of some 85 locators (file-and-line groups of the provenance section against the theorem and tag locators of the other four sources); contents compared with its folder and file list: independent (each section draws on several folders; the order is the one the needs lines force).

Research link: Layer 3 states, in the form of the OpenAI formal library, the duality for abelian schemes over an open curve over a finite field (Milne, ADT II Theorem 5.2; Suzuki 2020), which OAI26TCD §13.2.1 uses toward its Theorem 1.2, Birch–Swinnerton-Dyer over function fields; from the README's provenance section and those texts, read.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): the duality class, calibrated trace, pairing and step are carried by OAI26lib (read at 25d68c0), meeting the published-mathematics test; field arithmetic geometry; no cited author matches CBirkbeck; the compact-support headline rests on Milne, ADT (Academic Press 1986; second edition BookSurge 2006, read).

## Not verifiable

- Suzuki's published numbering (Nagoya Math. J. 240) of Proposition 3.2.1 and Theorem 3.1.3: only arXiv v4 was read, and the journal's page was not opened.
- About half of the OAI26lib file-and-line locators of the provenance section were not opened line by line (18 of some 50 files were).

## Source issues

- none

## For the human reviewers

- Licence: `Splits` and `Lock` in `TauCetiRoadmap/AbelianDualityOnTori/Suggested.lean` agree in name, binder names and statement with github.com/openai/math (commit 25d68c0), CompactSupportDuality/Splits.lean and Lock.lean; `splits_of_forall_prime_lock` restates its `Lock.assemble`. Repository licence: Apache 2.0, copyright placeholder unfilled.
- Not tested: OAI26lib holds the largest share of the locators; its files were read at the cited lines, but its whole tree was not compared with the roadmap's arrangement beyond the folder and file list.
