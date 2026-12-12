# Review of EtaleDualityAndPerverseSheaves (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 288 changed lines since `2c00ae5`. Checked in full: the new §7.6 (five statements on Lefschetz numbers of finite-order automorphisms, with their routes, Checks, sources and supplier citations), the four new `*In Tau Ceti:*` lines of §§0.1, 8.1 and 8.2 against the pinned library, and the removal of the two §0.1 theorems from `Suggested.lean`. Accepted, with no finding: the mathematics of §7.6 holds on every instance computed and every cited section and declaration exists and states what is used. There are four small corrections (the heart theorem of `Suggested.lean` is now an instance of the pinned Tau Ceti; the README still names the former pins; the description does not say that this `Suggested.lean` loses two theorems; two local definitions copy library ones) and two format notes, none blocking. One point stays with the human reviewers: the Deligne–Lusztig paper has no legal open copy.

## C01 — The heart theorem of `Suggested.lean` is an instance of the pinned Tau Ceti

An implementer who takes `heart_abelian` (line 46 of `Suggested.lean`) as an open target is asked for nothing. The pinned Tau Ceti has `CategoryTheory.Triangulated.TStructure.instAbelianHeartFullSubcategory : Abelian t.heart.FullSubcategory` in `TauCeti/CategoryTheory/Triangulated/TStructure/Heart.lean`, under exactly the hypotheses of the statement, and on a copy of the statement importing that module the proof `⟨inferInstance⟩` elaborates with no error. The module docstring, which this change rewrote, still lists "the abelian heart theorem (§2.1)" among the stated results, in the same paragraph that says the §0.1 results "are proved in the pinned Tau Ceti … and are not restated here".

The smallest repair is the one already made for §0.1: in §2.1, after the statement (line 1272), a line `*In Tau Ceti:*` naming `CategoryTheory.Triangulated.TStructure.heartAbelian` and `instAbelianHeartFullSubcategory`, with `eq_zero_of_hom_ιHeart_obj_shift_neg` for (i), `shortExact_iff_exists_distTriang` and `mor₃_eq_of_distTriang` for (ii), and `nonempty_ιHeart_obj_cokernel_iso`, `nonempty_shift_ιHeart_obj_kernel_iso` for (iv), all in that file; the theorem then leaves `Suggested.lean`, and its docstring and the two README sentences that say the file states the heart theorem (lines 21 and 1272) follow. The statement of §2.1 stays as it is.

## C02 — The README still tells the reader to use the former pins, at which most of the newly named declarations do not exist

In the supplier contracts (line 7864) the README says "Use Mathlib at `1b1ccf4b…` and Tau Ceti at `2fd255d9…`". The manifest at this head pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`, and the files that hold most of the declarations of the new `*In Tau Ceti:*` lines are absent at `2fd255d`: `TauCeti/Algebra/Module/Injective/Bidual.lean`, `TauCeti/Algebra/Module/DiscreteValuationRing/Injective.lean`, `TauCeti/LinearAlgebra/BilinearForm/Similitude.lean` and `TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`; `Module.Injective.quotient_self` is not in `PrincipalIdealRing.lean` there either. A reader who checks the new lines at the stated pin finds nothing.

Replace the two hashes in that sentence by the manifest's (the Mathlib permalink in the same paragraph carries the old hash too), or say "at the pins of the manifest" without a hash.

## C03 — The description does not say that this roadmap's `Suggested.lean` loses two theorems

The description's bullet "`Suggested.lean` of the general roadmaps changes only in these: …" lists eleven roadmaps and not this one, and it names this folder only for §7.6. At this head `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` drops `uniformizerQuotient_selfInjective` and `finiteModule_eval_bijective`, and §§0.1, 8.1 and 8.2 of the README gain `*In Tau Ceti:*` lines.

A clause at the end of that bullet would do, in the style of its last sentences: "EtaleDualityAndPerverseSheaves' drops its two §0.1 theorems, proved in Tau Ceti, and §§0.1, 8.1 and 8.2 name the declarations."

## C04 — Untouched text: `Suggested.lean`, lines 115 and 122, defines `gradedEulerChar` and `gradedDelta` again beside the library's

The new line of §8.2 (line 7710) records that the pinned Tau Ceti has `TauCeti.gradedEulerChar` and `TauCeti.gradedDelta`; `Suggested.lean` keeps its own definitions of the same two names, with the sign written `(−1)^i.toNat` where the library writes `Int.negOnePow`. On the range `0 ≤ i ≤ 2d` they agree (for `d = 1`, Betti numbers `1, 0, 1`: `1 − 0 + 1 = 2` both ways), so `poincareReciprocityExport` is unaffected, but a reader now meets two objects of one name. In a later revision the theorem could be stated with the library's two definitions (an import of `TauCeti.LinearAlgebra.Graded.FrobeniusDuality`); the middle-degree formulas for even `d` are not in the library, so the theorem itself stays a target.

## N01 — The Check of the quotient formula has every term equal to zero, so it does not see the factor `|Π|⁻¹`

In the second Check of lefschetzDevissage in §7.6 (line 7495), `Lef(1, X/Π) = ½(Lef(1, X) + Lef(−1, X))` reads `0 = ½(0 + 0)`, which also holds without the `½`. A Check that would fail for the unnormalised sum: `Π = ℤ/2` exchanging the two points of `X`, where `X/Π` is a point and `1 = ½(2 + 0)`.

## N02 — The degree bound of §7.6 is cited to §F.3, and stands in §F.3.0

The opening of §7.6 says `H^i_c(X)` "vanishes outside `[0, 2 dim X]` (§F.3)". In EtaleCohomologyFoundations the bound `q > 2 dim X` is §F.3.0 (*Geometric étale dimension bound*), a section of its own before §F.3, which states finiteness; other sections of this README cite "F.3.0, F.3" side by side. Adding F.3.0 there and in the layer's Dependencies would make the pointer exact.

## Previous findings

- The previous report (of `61d121e`) was an acceptance with no finding.
- C01 of the previous report — repaired: §0.1 now carries "*In Tau Ceti:* `Module.Injective.quotient_self`, `TauCeti.quotientMaximalIdealPow_injective`, `Module.IsReflexive.of_injective_of_finite`" (line 53), the two theorems are gone from `Suggested.lean`, its docstring says they "are proved in the pinned Tau Ceti … and are not restated here", and §§8.1 and 8.2 carry the lines the report offered (lines 7645, 7710, 7762). All 25 names on these lines were found at the pin.
- N01 of the previous report (not a finding) is unchanged and is written again above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| lefschetzIntegrality (§7.6) | `𝔾_m`, `g = 1`; `g = x⁻¹`, any `p`; a point | `R₁(∞) = −1 + 1 = 0 = −Lef`; inversion: `|X^{gFr^m}| = q^m + 1`, `R(∞) = −2`, `Lef = 2`; point: `R = t/(1−t)`, `Lef = 1` | holds; `p = 2` has one fixed point and `Lef = 2` | none |
| lefschetzDevissage (a), (b) | `ℙ¹ = 𝔸¹ ⊔ pt`, `g = 1`; `𝔾_m × 𝔾_m`, `(x⁻¹, 1)` | (a) `2 = 1 + 1`; (b) `2 · 0 = 0`; Künneth traces on `H², H³, H⁴`: `−1, 0, +1`, alternating sum `0` | holds | none |
| lefschetzDevissage (c) | `ℤ/2` swapping two points; `μ₂` on `𝔾_m` | `1 = ½(2 + 0)`; `0 = ½(0 + 0)` | holds; the README's Check is the all-zero one | N01 |
| lefschetzDevissage (d) | `μ_n` on `𝔾_m`, `p ∤ n`; control `ℤ/p` on `𝔸¹`; trace on `(ℤ/ℓ^ν)[C_ℓ]` | `Lef(ζ) = 0`; control `Lef = 1` (order `p`, excluded); generator permutes the basis `C_ℓ` freely, trace `0` | holds; condition on the order needed | none |
| lefschetzJordanFormula | `x⁻¹` on `𝔾_m`, `p ≠ 2` and `p = 2`; `x ↦ ζx` on `𝔸¹`; translation | `2 = Lef(1, {±1}) = 2`; `p = 2`: `g_{p′} = 1`, `2 = 2`; `1 = Lef(1, {0}) = 1`; translation `1 ≠ Lef(1, ∅) = 0` | holds; `X^g` in place of `X^{g_{p′}}` fails | none |
| finitelyManyStabilizers | `𝔾_m` on `𝔸²`, weights `(1, 2)`; `μ₂` on `𝔸¹` by sign; control `𝔾_a²` | stabilizers `𝔾_m, μ₂, 1` (3); `μ₂, 1` (2); control: `{s + au = 0}`, one line per `a`, infinitely many | holds; diagonalizability needed | none |
| lefschetzGroupActions (a), (b) | `𝔾_m` on itself; `𝔾_m` on `ℙ¹`, on `𝔸¹`, on `𝔾_m`; control inversion (`ℤ/2`) | (a) `Lef(t) = 0 = Lef(1)`; (b) `2 = 2`, `1 = Lef(1, {0}) = 1`, `0 = Lef(1, ∅) = 0`; control acts by `−1` on `H¹_c` | holds; connectedness needed | none |
| lefschetzGroupActions (c) | `𝔸^d → pt`; control `𝔾_m → pt` | `H^{2d}_c = ℚ̄_ℓ(−d)`, `Lef(g, 𝔸^d) = 1 = Lef(1, pt)`; control `0 ≠ 1` | holds | none |
| §0.1 against its `*In Tau Ceti:*` line | `ℤ_p`, `n = 1`; `ℤ/4`, `M = ℤ/2`; control `I = ⊥` in `ℤ` | `𝔽_p` injective; dual `ℤ/2`, bidual `ℤ/2`; `2ℤ → ℤ`, `2 ↦ 1` does not extend; library hypothesis `I ≠ ⊥`, and `(πⁿ) ≠ 0` in a domain | the three declarations state the item | none |
| §8.1 against its line | `b = 1`, `B = xy`, `φ = −s`, `c = s²` | (a) `det F · det F′ = c^b`: `s² = s²`; (c) `m₋ = 1`, `(−1)¹ s¹ = −s = det φ` | declarations state (a)–(c); parity needs `2 ≠ 0`, `c ≠ 0`, both in §8.1 | none |
| §8.2 against its two lines | `ℙ¹`: `d = 1`, `F₀ = 1`, `F₂ = q` | (b) `1 · (1 − qX) = (−1)¹ (qX − 1)`; (c) `1 · q = q^{1·1}`; (e) `Δ² = q² = q^{dχ}`, `dχ = 2` even | declarations state (a)–(c), (e) and the part of (d) the line names | none |
| `heart_abelian` (§2.1) | probe on a copy of the statement | `⟨inferInstance⟩` elaborates through `instAbelianHeartFullSubcategory` | proved at the pin | C01 |
| `gradedEulerChar`, local against library | `d = 1`, `b = (1, 0, 1)`; `d = 0`, `b₀ = 1` | `(−1)^{i.toNat}`: `2`, `1`; `Int.negOnePow`: `2`, `1` | agree on `0 ≤ i ≤ 2d` | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.6 opening | EtaleCohomologyFoundations §F.2.5 | yes, at this head | yes: `RΓc` for separated finite type over a field, localization, group actions | |
| §7.6 opening | EtaleCohomologyFoundations §F.2.5a | yes, added by this pull request | yes: quotient of a quasi-projective scheme, `H_c(X/Γ) ≅ H_c(X)^Γ`, compatible with commuting `g` | same action convention `(γ⁻¹)^*` |
| §7.6 opening | EtaleCohomologyFoundations §F.4.5 | yes | yes: rational realization, finite-dimensional cohomology | |
| §7.6 opening | EtaleCohomologyFoundations §F.3 | yes | finiteness yes; the bound `2 dim X` is §F.3.0 | N02 |
| §7.6 lefschetzIntegrality | EtaleCohomologyFoundations §F.0.4 | yes | yes: universal homeomorphisms induce equivalences of étale sites | |
| §7.6 lefschetzIntegrality | EtaleCohomologyFoundations §§F.10.1, F.10.2b | yes | yes: rational-point fixed loci; scheme Frobenius pullback as geometric Frobenius, adic | |
| §7.6 lefschetzIntegrality | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, on main | yes: rational trace formula for every power, separated finite type over a finite field | applied to the twisted form |
| §7.6 lefschetzIntegrality | SchemeAndStackFoundations §1.24 | yes, on main | yes: Galois descent of affine schemes; the gluing over stable affine opens is in the route | |
| §7.6 lefschetzDevissage | EtaleCohomologyFoundations §§0.8, F.2.5, F.2.7 | yes | yes: canonical `Rf_!`; localization; Künneth with compact supports over separably closed `k` | |
| §7.6 lefschetzDevissage | EtaleCohomologyFoundations §F.0.2 | yes | yes: finite étale torsors | |
| §7.6 lefschetzDevissage | EtaleCohomologyFoundations §§F.4.4–F.4.6 | yes | yes: perfect `RΓc(X, ℤ_ℓ)` with derived reduction; rationalization; finite-group actions | |
| §7.6 lefschetzDevissage | EtaleCohomologyFoundations §F.10.3 | yes | yes: trace of an endomorphism of a perfect complex, base change | |
| §7.6 lefschetzDevissage | EtaleCohomologyFoundations §F.10.4a | yes, added by this pull request | yes: `RΓc(X, ℤ/ℓ^ν)` perfect over `(ℤ/ℓ^ν)[Γ]` for a free action on a quasi-projective scheme, with reductions | |
| §7.6 finitelyManyStabilizers | ReductiveGroups Layer 4 | yes (line 2284) | yes: diagonalizable groups and their character groups | |
| §7.6 lefschetzGroupActions | EtaleCohomologyFoundations §§0.11, F.2.4 | yes | yes: smooth trace `Rf_!Λ(d)[2d] → Λ`; base change for `Rf_!` | |
| §7.6 lefschetzGroupActions | ReductiveGroups Layer 4 | yes | yes: tori and diagonalizable groups | |
| §8.1 | DeligneWeightsAndPurity §0.16 | yes, on main | yes: for a perfect pairing with `⟨Fx, F′y⟩ = c⟨x, y⟩`, `⟨V_α, V′_β⟩ = 0` unless `αβ = c` and `V_α × V′_(c/α)` is perfect over `Ē`, on generalized eigenspaces | §0.16 leaves multiplicity parity and signs to this roadmap; with `V′ = V`, `F′ = F` it gives the pairings §8.1 uses |
| §8.2 | DeligneWeightsAndPurity §0.16 | yes, on main | yes: (ii) `det(T − F′) = (−T)^d det(c/T − F) / det F`; at `T = 1/t` it gives `det(1 − tF′) = det(F − ct) / det F` | rank 1, `F = α`, `F′ = c/α`: both sides `(α − ct)/α` |

- Source locators checked against the text: 12. Dudas-Michel-2015 Propositions 13.1 (iii), 13.3, 13.5, 13.6, 13.7, 13.8, 13.9, 13.10 and Corollaries 13.2, 13.4 (lines 2569–2692; 13.9 is for connected linear groups, as the README says; the source's `R` is the README's `−R_g`, and both give `Lef = −R_g(∞)`); Serre-1977 Proposition 2, its Corollaire 1 and Proposition 3 (lines 144–166); Illusie-Zheng-2013 Theorem 3.2 (b), (c) (lines 796–801). The README flags no locator as unverified.
- Seeded sample: of the 15 targets (§§0.7, 1.3, 2.8, 2.12, 3.3, 3.6, 4.1, 4.4, 5.5, 5.6, 6.1, 7.4, 7.5, 8.1, 8.2) only §§8.1 and 8.2 meet the change, each by one `*In Tau Ceti:*` line, checked against the library; their source locators are untouched text.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`, Mathlib `9a422c5`): 31. The 25 names of the four `*In Tau Ceti:*` lines (`PrincipalIdealRing.lean`, `Bidual.lean`, `DiscreteValuationRing/Injective.lean`, `Determinant/Basic.lean`, `BilinearForm/SymplecticBasis.lean`, `BilinearForm/Similitude.lean`, `Graded/FrobeniusDuality.lean`); `AlgebraicGeometry.Scheme.Hom.exists_dense_open_flat` (`Morphisms/Flat/Generic.lean`: quasi-compact, locally of finite type, target reduced and locally Noetherian, as the README glosses it); Mathlib `linearIndepOn_isGroupLikeElem` (domain, torsion-free coalgebra) and `Module.Flat.torsion_eq_bot`; the heart file for C01.
- One-tactic probe: `heart_abelian` closes from the pinned Tau Ceti (C01). The splitting lemma has no counterpart found in the library; the two similitude theorems and `poincareReciprocityExport` are not one step from it (base change of the form to `K`, and the even-`d` middle formulas, are missing).
- Record: 9 layers as at the merge base, no heading removed, §7.6 the one heading added; no item of the README on main removed. `Suggested.lean`: 2 theorems removed (both proved at the pin, the item of §0.1 keeps its statement), none added.
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every supplier of §7.6 is on main.
- Automatic checks: all passed in the worker's run. Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean`: 5 `sorry` warnings, no error. Signatures: the three declarations reported as having lost a binder (`SimpleSubquotientsIn`, `exists_unique_torsion_subobject`, `gradedDelta`) lose nothing their statements need (`Category C` is present in each type; `gradedDelta` does not use finite-dimensionality). Every file the pull request changes lies in a folder it owns.
- Other open pull requests: two revisions that touch this README (the tree-wide citation-id revision and the division of large layers into sections) show seven conflicting hunks with this head; all seven are their conflicts with `main` itself (the same seven appear on merging them with `main`), and this pull request's own changes merge with the result without conflict.

Downstream use: (1) Lefschetz numbers for Deligne–Lusztig induction (DeligneLusztigTheory Layer 1, from "Downstream consumers"), 6 clauses: integrality and independence of `ℓ` → lefschetzIntegrality; additivity, products, quotients → lefschetzDevissage (a)–(c); vanishing for free actions → (d); `Lef(g, X) = Lef(g_p, X^{g_{p′}})` → lefschetzJordanFormula; trivial action of connected groups, torus fixed points → lefschetzGroupActions (a), (b), with finitelyManyStabilizers; affine fibrations → (c). Not statable in Lean at the pins (no compactly supported `ℓ`-adic cohomology), as the module docstring says of Layers 6–7.

Overlap check: read EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles, ClassicalAdicEtaleCohomology; the quotient isomorphism and the equivariant perfectness are owned by EtaleCohomologyFoundations §§F.2.5a and F.10.4a and cited here; the Lefschetz numbers and the stabilizer lemma are owned by §7.6, which DeligneLusztigTheory Layer 1 and FiniteReductiveGroups 3.4 cite; nothing else shared.

Source independence: changed passages only. 8 passages of §7.6 compared with 3 sources (Dudas-Michel-2015 §13, Serre-1977 §2, Illusie-Zheng-2013 §3), none shared: the statements are in the README's own words and its own sign convention for `R_g`, and the routes of (a), (c) and (d) of lefschetzGroupActions, of finitelyManyStabilizers and of the torus formula are not those of the sources. The diff adds, removes or reorders no layer, so the contents were not compared. Deligne-Lusztig-1976 could not be read.

Research link: §7.6 is the Lefschetz-number calculus of Deligne–Lusztig 1976 §3 (as in Serre 1977 and Dudas–Michel 2015 §13) on which Deligne–Lusztig induction rests; the roadmap's headlines (decomposition theorem; Fujiwara–Varshavsky trace formula, Varshavsky 2023, Hansen–Kaletha–Weinstein 2022) serve geometric Satake and local Langlands. Rests on the README and the three sources read.

## Not verifiable

- Deligne-Lusztig-1976, Proposition 3.3, Theorem 3.2 with the first step of its proof, and Proposition 6.4: the paper has no legal open copy (JSTOR only). Each was checked through its attribution in a source read: Proposition 3.3 in Illusie-Zheng-2013 (proof of Theorem 3.2 (a)), Theorem 3.2 and Proposition 6.4 in Serre-1977 (Propositions 2 and 3, and the remark after Corollaire 3 on the order of the proof).

## Source issues

- none

## For the human reviewers

- Deligne-Lusztig-1976 (Ann. of Math. 103) has no legal open copy; its four locators in §7.6 of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md` (lines 7433, 7483, 7512, 7608) were checked only through Serre-1977 and Illusie-Zheng-2013.
- The recorded decisions concern the RiemannHypothesisForDirichletLFunctions family; nothing in this folder falls under them, and none was applied here.
- The pull request's head has moved since this review started (to `6306120`); this report is of `382c87f`.
