# Review of FunctionFieldLeadingTerms (pull request #9842 at 2bc5d87)
**Verdict:** needs changes

Scope: POSSIBLY OUT OF SCOPE — the test of published mathematics fails for the headline 5.24, the étale twisted length test on every smooth affine curve over a finite field: no refereed source states it, and the OpenAI development, which decision 1 covers, carries the test only for Selmer frames over 𝕋_p. Decision 1 meets the tests for the other headlines and central notions (OAI26lib, read at commit 25d68c0); 4.23 rests on Deligne, Publ. Math. IHÉS 43 (1974), read on Numdam. Field: arithmetic geometry. No source author matches the pull request's.

**Summary.** Possibly out of scope: the headline 5.24 is stated in no refereed source and is not carried by the OpenAI development that decision 1 covers. Changes are needed for one finding: families over windows (1.27) are now also stated, with the same theorem, by CrystalsAndSyntomicWindowsPartVII §1.10, which is earlier in the merge order and which 1.27 does not cite, so the object has two owners. The earlier finding and two of the three earlier remarks are repaired; every statement, Check and worked example I recomputed holds, both theorems of `Suggested.lean` are true as typed, and the sampled locators support the statements. There is one small correction and no format note; the scope flag and a licence question on three Lean declarations are for the human reviewers.

## R01 (P2) — Families over windows (1.27) have two owners: CrystalsAndSyntomicWindowsPartVII §1.10, earlier in the merge order, states the same definition and the same theorem, and 1.27 does not cite it.

An implementer would build the structure and its theorem twice, and a consumer cannot tell which is the object: FunctionFieldLeadingTermsPartII cites FunctionFieldLeadingTerms §1.27 for families and says in the same breath that CrystalsAndSyntomicWindowsPartVII §1.10 "states the same notion".

In pull request #9849, `TauCetiRoadmap/CrystalsAndSyntomicWindowsPartVII/README.md` line 391 (§1.10, "Families over a window") defines a family over a window `w` of a base by the same data as 1.27(a) (a dual pair of projective abelian schemes over `U`, generic groups, Néron models with their Cartesian arrows along `η`, Cartesian arrows along `j`), and proves what 1.27(b) proves: exactly one Cartesian arrow `a_η`, `d_η` along `η_w` compatible with the Néron arrows, and duality of the generic groups by the pulled-back class. Its Scope and ownership (lines 1301–1306) says of this roadmap's §1.27: "that roadmap comes after this one in the merge order, so the citation runs from it to 1.10". The merge order lists CrystalsAndSyntomicWindowsPartVII two places before FunctionFieldLeadingTerms. Here, 1.27 (lines 377–408) cites nothing of that roadmap, and Scope and ownership (line 1671) lists "families over windows with their abelian schemes and generic triples (1.27)" among what this roadmap owns. CrystalsAndSyntomicWindowsPartVII needs nothing from this roadmap, so the citation creates no cycle.

The smallest change: in 1.27 take the family over a window, the arrows `a_η`, `d_η` and the generic triple from CrystalsAndSyntomicWindowsPartVII §1.10 (on the `*Needs:*` line, in the Dependencies of Layer 1, as a bullet under "It leaves to named roadmaps" and as a supplier contract), and keep as this roadmap's own only what §1.10 does not state: the abelian scheme of the family `A_f`, the family over the window of the line, and that `A_f` is an abelian scheme over `𝕋_p` in the sense of the Conventions. Remove families from the sentence "This roadmap owns". The Checks can stay. This agrees with the filed text, which lists families over windows under "Owned elsewhere" (board issue 45410).

## C01 — The four citations of EtaleCohomologyFoundations §F.9 name an id that two open pull requests add, with different subjects.

The route of 2.7 (line 632), the route of 2.25(d) (line 769), Scope and ownership (line 1704) and the supplier contract (line 1846) cite §F.9 as compact support on a curve as a fibre over the henselian local fields. That is the section the pull request adding AbelianDualityOnTori adds to EtaleCohomologyFoundations. The pull request adding TwistedBundlesAndHermitianPencilsPartIV adds a different §F.9 to the same README (gerbes neutralised along a closed subscheme). The second to merge renumbers its addition and its citations. The merge order in this pull request's description puts AbelianDualityOnTori's second; these four citations then follow its new id. Each carries the section's title in the meantime, and the `*Needs:*` line of 2.25 already cites the section by its layer and title.

## Verified sound

Earlier findings at this head. R01 (the Check "An isomorphism" of 3.22): repaired; lines 1023–1025 now read "`R = (det(1 − XF), det(1 − XF))` is cross-equal to `1` (for `F = (1)` it is `(1 − X, 1 − X)`, not `1`)". C01 (§F.9): not changed, raised again above. C02 (TransferToTheTorus): repaired; lines 1628–1630 read "TransferToTheTorus is to state … citing these sections rather than stating them again". N01 (docstring): repaired; `Suggested.lean` lines 27 and 41 cite 5.20(c). The fourth Check of 4.23 now also says that `L(X, A)` is cross-equal to `1` (line 1330), which is right.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 determinant fraction | swap `[[0,1],[1,0]]`; library `det`, `eval_det`, `ghost_det` | `det(1 − XA) = 1 − X²`; `X·P′/P = −2X²/(1 − X²)`, `gh₁ = 0`, `gh₂ = −2 = −tr(A²)` | holds; source has the three statements | none |
| 1.3 leads; `valuation_eval_probe` | `((1−X)², 1−2X)`; `(1−3X, 1)` at 2; `(1−4X, 1)` at 3; `(1, 1)` | lead `(2, −1)`, value `ℓ^(2m)/(−1 − 2ℓ^m)`; `−2(1 + 3·2^(m−1))`: `v = 3` at `m = 1`, `1` after; `v = 1`; `0 = 0` | holds; Lean statement is the library's `IsLead.padic` | none |
| 1.26 trace sums (with the supplier's trace) | `E` over `Spec 𝔽_p`; fitted polynomial of NeronModelsAndHeightsPartII §1.1 | roots `α⁻¹, β⁻¹`: `(1 − α^(−n))(1 − β^(−n)) = #E(𝔽_(p^n))/p^n`; trace `a/p`; fraction `(1, 1 − (a/p)X + X²/p)` | geometric convention consistent | none |
| 1.27 families | library `Family`, `aη`, `dη`, `Pη`, `isDual`; CrystalsAndSyntomicWindowsPartVII §1.10 | same ten fields; same uniqueness and duality statement in both roadmaps | true; two owners | R01 |
| 1.5 two classes | `E × 𝕋_p`; `p = 2`, `y² + xy = x³ + x² + 1` | trace sum `(α^n + β^n) − (α^(−n) + β^(−n))`; `num(1) = #E/p`, `den(1) = #E`, lead `(0, 1/p)`; 2 points, `a = 1`, `gh₁ = 1/2` | `a > 0`; library `GmRational`, `GmSign` match | none |
| 2.6 traces modulo `n` | `ℤ/4 ⊕ ℤ/2` at `n = 4`; library `ztr`, `Good` | not `ℤ/4`-free, `tr₄(id) = 0`; `ztr` is `0` without a module structure; `Good` = finite and short exact | holds | none |
| 2.7 cells | constant `ℤ/ℓ^k`; library `Cells`, `CellTheory` | `#Fix(p, r) = p^r − 1 = −1 + p^r` from `H¹_c`, `H²_c`; fields present, vanish, finite, fixed, trace as stated | sign pinned | none |
| 2.25 cells of a cut | `p = 2`, `Z = {1, T² + T + 1}` | `χ = 2 − 5 = −3`, ranks `(3, 3)`; `tr φ = 2`, `tr φ² = 12` on `C₂`; alternating trace `2^r − 1 = 1, 3` | holds | none |
| 3.9 towers | `H_n = ℤ/ℓ` constant; `diag(1,1)`, `diag(1, 1 + ℓ^r)` | kernel of `H_(n+1) → H₁` is `0 ≠ H_n`; traces `2`, `2 + ℓ^r`, equal mod `ℓ^r` | criterion fails where it should | none |
| 3.10 inversion cost, square | `(ℓ)`; `(ℓ⁵)`, `n = 2`; `A = (ℓ)`, `B = (1)`, `u = ℓ`, `v = id` | length `1 = v_ℓ(ℓ)`; `2 ≠ 5`; `1 − 0 = 1 − 0` | holds; cost hypothesis needed | none |
| 3.22, `ellLength_twoTerm` | `κ = ∅`, `F₁ = (1)`; `d = id`, `F₁ = F₂ = (1)`; `ι = κ = ∅` | `m = m`; `R = (1 − X, 1 − X)`, `R(z) = 1`, both groups `0`; determinants `1`, `0 = 0` | identity true, `m₀` independent of `d` | none |
| 4.12 tower of torsion | zero scheme; `E × 𝕋_p` | rank `0`; stalks `(ℤ/ℓ^n)²`, rank `2`; library `Ready`, `ready`, `lattice`, `compact`, `fiber` | holds | none |
| 4.15 rationality on the torus | `E × 𝕋_p`; library `rational` | `H¹_c`: `α⁻¹, β⁻¹`; `H²_c`: `p/α = β`, `p/β = α`; ratio `(1 − (a/p)T + T²/p)/(1 − aT + pT²)`, the fraction of 1.5 | agrees; library takes `ℓ > p` and descends as the route says | none |
| 4.23 incomplete L-function | `Spec k`; `𝔸¹`; empty `X` | `(1 − (a/q)T + T²/q)⁻¹`, sign `(−1)^(0+1)`; `gh_n = q^n(α^(−n) + β^(−n)) = α^n + β^n`, `(1 − aT + qT²)⁻¹`; series `1` | holds; Deligne (1.14.3) is the formula | none |
| 5.16 the test | `ar = 0`, `geo = ℤ` in degree 0 | `H¹(T) = ℤ/ℓ^(m²)`, twist `−ℓ^m`, kernel of order `ℓ^m`, value `m` | holds; library `T`, `twist`, `probe`, `Tame`, `pass` match | none |
| 5.20 class of the test | zero scheme; `(1 − X, 1)` | value `0`; lead `(1, 1)`, `v_ℓ(−ℓ^m) = m`; library `TwistTheory` has the same two clauses | holds | none |
| 5.24 étale test | `𝔽₃`, `y² = x³ − x`, `ℓ = 2`; route steps (3), (4) | 4 points, `a = 0`; `3 + z² = 4(1 + 2^(m−1) + 2^(2m−2))`, `1 + 3z² = 4·odd`, value `0`; `H¹(T)[ℓ] = 0`, `P¹/im d⁰` torsion-free | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | RepresentationTheory/SchurWeyl §7.8 | main | yes | traces `p_j`, coefficients of `charpolyRev` |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.24 | main | yes | fields `k ⊆ L`, `Q(0) = 1` |
| 1.26, 1.5, 4.13, 4.15, 4.23 | NeronModelsAndHeightsPartII §1.1 | open head | yes | (a) fitted polynomial and trace; (b)(iv) `σ(x)^q = x` |
| 4.13, 4.14, 4.23, 5.20 | NeronModelsAndHeightsPartII §1.6 | open head | yes | theorem for every good group |
| 1.26, 1.27, 1.5, 4.23 | AbelianDualityAndLifting §1.1 | open head | yes | (a3); (b) pairings |
| 4.13 | AbelianDualityAndLifting §2.3 | open head | yes | (étale multiplication) |
| 1.26, 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | open head | yes | (c) windows, finitely many points |
| 4.12, 4.13 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | open head | yes | (a)–(c) |
| 1.27, 1.5, 2.25 | NeronModelsAndHeights §1.1 | open head | yes | (b) the line |
| 1.27 | NeronModelsAndHeights §2.2 | open head | yes | (a) definitions |
| 1.27 | (none of CrystalsAndSyntomicWindowsPartVII §1.10) | open head | states all of 1.27(a), (b) | R01 |
| 2.7, 2.8, 2.25 | CrystalsAndSyntomicWindows §1.1 | open head | yes | (a) returning elements, geometric rings |
| 2.7, 2.25, 4.12, 5.16, 5.17, 5.18, 5.19, 5.20 | CrystalsAndSyntomicWindowsPartVI §1.1 | open head | yes | clauses (a)–(i) present under the titles used |
| 2.6, 3.9 | AbelianDualityOnTori §1.2 | open head | yes | (a) lisse |
| 2.7, 4.12 | AbelianDualityOnTori §1.1 | open head | yes | (b) pockets |
| 2.7, 2.25, 4.12, 4.13, 5.20 | AbelianDualityOnTori §1.3 | open head | yes | (a)–(e); (d) proves the tame class |
| 2.7, 2.25 | AbelianDualityOnTori §1.13 | open head | yes | over `𝔽_p`, natural in pockets |
| 4.12, 4.13, 5.19 | AbelianDualityOnTori §2.7 | open head | yes | (b) |
| 2.7 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 | main | yes | hypotheses as restated |
| 3.9 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | main | yes | `ℤ_p`-local systems; remark only |
| 2.7, 2.25 | EtaleCohomologyFoundations §0.7 | main | yes | triangle with supports |
| 2.7, 2.25, 5.24 | EtaleCohomologyFoundations §§F.2.5, F.3.0, F.3 | main | yes | bound `q > 2 dim X`; affine vanishing; finiteness |
| 2.25 | EtaleCohomologyFoundations §F.6 | main | yes | purity and Gysin for a smooth pair |
| 2.25 | EtaleCohomologyFoundations Layer EC.5 (§F.9) | layer on main; §F.9 at AbelianDualityOnTori's head | yes | C01 |
| 2.8, 4.23 | EtaleCohomologyFoundations §F.10.1 | main | yes | |
| 2.25, 5.24 | EtaleCohomologyFoundations §F.10.2 | main | yes | |
| 3.9, 4.15, 4.23, 5.24 | EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5, F.10.2b | main | yes | F.4.4: perfect `RΓ_c`, derived reduction |
| 5.24 | EtaleCohomologyFoundations §F.10.3 | main | yes | bounded finite-projective lift |
| 2.7, 5.24 | EtaleDualityAndPerverseSheaves §0.6 | main | yes | (b) affine `H⁰_c = 0` |
| 2.7, 2.25 | DefectOfValuedFields §4.1 | main | yes | Krasner; closed in the completion |
| 2.7, 2.25 | SchemeAndStackFoundations §§2.11, 2.15 | main | yes | finite pushforward exact; Gabber, fields, limits |
| 4.15 | FunctionFieldArithmetic §§5.1, 5.7 | main | yes | remark |
| 4.15, 4.23 | DeligneWeightsAndPurity §1.10 | main | yes | coefficient form and descent to `ℚ` |
| 4.15 | DeligneWeightsAndPurity §5.2 | main | yes | lattices over a finite coefficient field |
| 4.23, 5.24 | DeligneWeightsAndPurity §§0.8, 0.10 | main | yes | |
| 4.12, 4.15, 4.23, 5.24 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1, A6.11 | main | yes | |
| 4.23 | WeightsInEtaleCohomology §2.1 | main | yes | geometric Frobenius is `π_A⁻¹` |

- Source locators checked: the seeded sample (1.2, 1.3, 1.27, 1.5, 2.6, 2.7, 2.25, 3.9, 3.10, 3.22, 4.12, 4.15, 4.23, 5.16, 5.24) against 28 files of OAI26lib at commit 25d68c0 (every named declaration found with the stated hypotheses; the assembly file's terms for GmRational, GmSign from five classes, CellTheory and TwistTheory as the README says); OAI26TCD Theorem 1.2 (p. 2), Definition 13.5 (p. 64), Lemma 13.12 (p. 70); Deligne (1.14.1)–(1.14.3) (p. 279). The README flags no locator as unverified.
- Library declarations: 33 Mathlib names `#check`ed at the pin, all resolving; 19 Tau Ceti names found in the files the README gives (Derivative.lean, Newton.lean, Zeta.lean, FixedField.lean, SepClosedSubfield.lean, Length.lean, TateModule.lean, AbelianScheme/Basic.lean, LocallyConstant/Basic.lean). Read at the pin: `signedLogDerivCoeff` (`(−1)^n` times the `(n+1)`-st coefficient of `xLogDeriv`), `mk_trace_pow_succ_mul_charpolyRev`.
- Cross-roadmap citations resolved: 49 section ids in 18 roadmaps (11 on main, 7 at the heads of their open pull requests), each opened at its heading and read for the clause used.
- Automatic checks: all passed at this head. My runs: the dependency check `depcheck: 160 roadmaps, 1090 edges, 0 problem(s)`; the section check `sections: 0 finding(s) against ece7efb6978e`. `lake env lean` on `Suggested.lean` gives two `sorry` warnings only. `rfl`, `simp`, `simp_all`, `infer_instance` and `aesop` close neither theorem. `#check @` of the six declarations matches the README's generality; no binder is lost. Nothing changes outside the folder; `metadata.toml` has `core = true`.
- Filed text: 26 sections compared (the scope, statuses, owned-elsewhere and notation paragraphs, §§1–21 and the end goal of board issue 45410); departures: none. TransferToTheTorus §1(a)–(c) still has no roadmap text, so fractions, leads, trace sums and L-fractions are stated here; families over windows now have a text at CrystalsAndSyntomicWindowsPartVII §1.10 (R01). The route of §7(e) through 2.25 carries the row `corrected: F04`.
- Overlap check: read AbelianDualityOnTori, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnToriPartII, NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindowsPartVII (open) and EtaleCohomologyFoundations (main), and FunctionFieldLeadingTermsPartII for its citations of this roadmap. Shared: families over windows, stated here (1.27) and in CrystalsAndSyntomicWindowsPartVII §1.10, owner CrystalsAndSyntomicWindowsPartVII as the earlier in the merge order (R01); the bounds and bridge classes, owned here (2.7(f), (g)), as AbelianDualityOnTori's scope says. Fractions, leads, L-fractions, functors with an operator, inversion costs and the twisted length test occur in no other roadmap, open or on main.

Downstream use: the class of the twisted length test (5.20(a); filed headline, applied by Parts III and IV), 8 clauses: primes `ℓ ≠ p` → Mathlib; abelian scheme over `𝕋_p` → Conventions, AbelianDualityAndLifting §1.1 (a3), NeronModelsAndHeights §1.1; condition `D` → CrystalsAndSyntomicWindowsPartVI §1.1(g); `ℓ` bijective on `D_v^g` → same; `D`'s frame → §1.1(h) there; tame and passes → 5.16; `L` with `IsL` → 1.1(a), 1.26; value `padicValRat_ℓ(L(1 + ℓ^m))` → 1.1(a), Mathlib `padicValRat`.

Downstream use: the class of rationality on the torus (1.5(a)), 4 clauses: prime `p` → Mathlib; family over the window of the line → 1.27(a) (after R01: CrystalsAndSyntomicWindowsPartVII §1.10), NeronModelsAndHeights §1.1(b), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1(c); `A_f` → 1.27; `IsL` → 1.26, NeronModelsAndHeightsPartII §1.1(a).

Downstream use: the étale test 5.24(b), (c), 7 clauses: smooth affine curve over finite `k` → Mathlib; abelian scheme → AbelianSchemesAndArithmeticModuli §A0.1 (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianScheme`); `A[ℓ^n]` → §A3.2 there; `Hⁱ_c(U_k̄, ·)` with geometric Frobenius → EtaleCohomologyFoundations §§F.2.5, F.10.2; `len_ℓ` → Conventions; `L(U, A)` → 4.23(c); lead → 1.3(a). Not statable at the pins, as the docstring says: no compact support with Frobenius there.

Source independence: 12 passages compared with 3 sources (docstrings of OAI26lib's Defs, Det, Special, DualAbelianFamily, CellTrace, Rational and Twist; OAI26TCD Theorem 1.2, Definition 13.5, Lemma 13.12; Deligne (1.14.1)–(1.14.3)), none shared beyond what the mathematics forces (longest run seven words, a list of properties of `N(t)`, OAI26TCD line 3476); largest share OAI26lib, 25 of 28 locator groups; contents compared with OAI26lib's folder structure (a formal library has no table of contents): independent, each layer drawing on several folders and the layer order forced by the *Needs:* lines.

Research link: the headline targets are steps of the route from finiteness of one primary part of Ш to the Birch–Swinnerton-Dyer formula over global function fields, which OAI26TCD §1.2 (p. 2) attributes to Kato and Trihan and states as its Theorem 1.2; 4.23 is Grothendieck's cohomological L-function formula, Deligne 1974, (1.14.3). Rests on both texts, read at those locators.

## Not verifiable

- OAI26lib files outside the seeded sample (Ghost, Descend, FixEquiv, Square, Fiber, Compact, FrameOps, Wide, the FrobeniusPolynomials files, MixedTate/AV/Division) were not opened this round; their locators are unchecked here.
- The venue of Kato and Trihan, known here only as OAI26TCD p. 2 cites it, was not opened.

## Source issues

- none

## For the human reviewers

- **Scope.** Headline 5.24 (README lines 26–30, section 5.24) is the roadmap's own étale form of the library's `TwistTheory` class, derived from 4.23 (Deligne 1974) and 3.22. No refereed source and no OpenAI file states it. This review was run in full on a maintainer's decision that the pull request is in scope.
- **Licence.** `Fraction.eval` and `Fraction.IsLead` (`Suggested.lean` lines 72–80) agree in name, binders and body with `PolyFrac.eval` and `PolyFrac.IsLead` of github.com/openai/math (`LFunctions/Defs.lean`). `valuation_eval_probe` has the statement and binders of `IsLead.padic` (`LFunctions/Padic.lean`). The manifest records Apache-2.0.
