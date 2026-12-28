<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48558#issuecomment-8160495857 -->
Red team round 2 pass a (claude) of 6be0509

Verdict: accepted

**Source independence:** 8 passages compared with 2 sources (MilneADT, OAI26TCD) and the one cached file of OAI26lib, none shared beyond standard names and formulas; largest share OAI26lib, 24 of 33 locators; contents compared with OAI26lib through the README's own list of its files only (a code library with no table of contents; its folder listing was not read): the order of the sections is the one the needs lines force (2.3 and 2.5 need 2.4; 3.9 needs 2.3, 2.4, 3.6 and 3.8; 4.10 needs Layer 2, 4.16 and 4.17; 5.12 needs 4.10).

**Research link:** The headline is the rank and leading-coefficient formula from one finite primary part of `Ш`, the theorem of Kato and Trihan (2003), with Milne's equivalence for Jacobians (2006) and the OpenAI manuscript's Theorem 1.2 (2026); it feeds the function-field headline of DivisorClassesOnSurfacesOverFiniteFields. Rests on README 1.2, MilneADT III 9.7 and OAI26TCD §§1, 13.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection (not refereed) carries every headline, which meets the tests of published mathematics, personal mathematics and importance. Field: arithmetic geometry. Refereed statements of the formula: Kato–Trihan, Invent. Math. 153 (2003), venue read in OAI26TCD's reference list, text not read; Milne, Arithmetic Duality Theorems, BookSurge 2006, read. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. The three findings
of round 1 are repaired at this head and no repair introduced an error. The two theorems the repair
added to `Suggested.lean` (`incomplete_euler_product`, `sign_on_torus`) and the four definitions
restated for them were checked against their homes and against the README, with the values below.

## Round 1: finding by finding

| earlier remark | state at this head | witness |
|---|---|---|
| pass a F01 = pass b F02 (P2): supplier sections on the needs lines in a parenthesised form the section check does not read | repaired for the three suppliers; the two added sections keep the layer form, see below | every needs line now reads `NeronModelsAndHeightsPartII §§1.1 and 1.6`, `AbelianDualityAndLifting §1.1 (clauses (a1), (a2) and (b))`, `FunctionFieldLeadingTerms §§1.1 and 1.26` and so on (README 1.1, 2.3, 2.4, 2.5, 3.6, 3.7, 3.8, 3.9, 4.16, 4.17, 4.10, 4.11, 5.12, 5.15); the Conventions bullet "Citations" is gone. The section check now names AbelianDualityAndLifting, NeronModelsAndHeightsPartII and FunctionFieldLeadingTerms among the roadmaps it read at their open heads (output below), which it did not in round 1. I checked every signed citation of the needs lines by heading: each section exists on main or at its open head. |
| the same finding, for `DeligneWeightsAndPurity §4.8` and `SchemeAndStackFoundations §2.27` on the needs lines of 3.8 and 5.12 | kept in the layer form, with a reason that holds | these two ids are the package's own units, which main does not have yet; I confirmed the repair's reason on a copy of the README: with `DeligneWeightsAndPurity §§4.3 and 4.8` and `SchemeAndStackFoundations §2.27` on those two lines the section check answers `UNRESOLVED … §4.8: not in the README` and `UNRESOLVED … §2.27: not in the README`, two blocking lines, because the units are not applied to main yet. The layer form keeps the edge to the supplier, and the id is cited in the signed form in the Dependencies paragraphs of Layers 3 and 5 and in the supplier contracts. See N02. |
| pass b F01 (P2): the sign over the torus and the incomplete Euler product are statable and were absent | repaired | `Suggested.lean` states `sign_on_torus` (3.9 (c)) and `incomplete_euler_product` (2.3 (d)); the module docstring no longer says the pins lack the Frobenius polynomial. Checked in full below. |
| pass a C01: 5.15 labelled T1 | repaired | "Route (T1 given 5.12; T2 through its clauses (c), (d) and (h))" |
| pass a C02: "a `k`-vector space" in 1.1 (d) | repaired | "Mathlib's `Sheaf.H` of the underlying abelian sheaf, a `k`-vector space with `k` acting through the endomorphisms of `M` by functoriality"; the declaration at the pin is an `abbrev` for that group (TauCeti/AlgebraicGeometry/Cohomology/Basic.lean) |
| pass a C03: countability unused | repaired | 2.5 (d) reads "`V` a set"; neither Lean theorem has `[Countable V]` |
| pass a C04 = pass b C04: "Addition 8" | repaired | 5.12 (h) cites "AbelianDualityAndLifting §1.1, clause (g)", which is the clause on tangent modules at that roadmap's open head |
| pass a C05 = pass b C03: FunctionFieldLeadingTermsPartIII §3.10, TransferToTheTorus | repaired | "which TransferToTheTorus plans"; "TransferToTheTorus plans the reduction". §3.10 and "twelve classes" are kept: the triage of FunctionFieldLeadingTermsPartIII on the board maps its filed §10 to 3.10 and describes it as the torus class under twelve classes |
| pass b C01: Néron models and abelian schemes listed as missing | repaired | the docstring names `TauCeti.AlgebraicGeometry.AbelianScheme` and `TauCeti.AlgebraicGeometry.Neron.NeronModel` as present; both exist at the pin |
| pass b C02: TwistedBundlesAndHermitianPencils §5 | repaired | "the weight statement that TwistedBundlesAndHermitianPencils §5.1 uses (DeligneWeightsAndPurity §§0.12 and 1.7 …)"; §5.1 on main cites exactly those two sections |
| pass b C05, pass a N02: sections cited in words | partly repaired | 5.12 (d) names the section of HeightsRationalPointsAndObstructions by its title (it is §1.20 at the open head of NeronModelsAndHeightsPartII). For the section on Godement cochains see C01 below |
| pass a N03, pass b N03 | repaired | no line over 130 characters in the Conventions; the header imports six modules, all used |
| pass a N01 = pass b N01, pass b N02 | unchanged, not blocking | N01 below; the form of the unit's needs line is for the port |

## C01 — The section on Godement cochains on the small étale site, on which 5.12 (c) and the unit added to SchemeAndStackFoundations rest, is on main nowhere, and the text no longer says which roadmap brings it

A reader of the merged tree, and whoever applies the unit `additions/godement-sheafh-naturality.md` to
SchemeAndStackFoundations, looks for "the section of this layer on Godement cochains on the small étale
site" and finds none: Layer 2 of that roadmap on main ends at §2.26. The section exists at the open
head of RankGapsOnThickCrosses, which adds it to SchemeAndStackFoundations as §2.28 (with the statements
*etaleGodement_cohomology*, *etaleGodement_pointSystem* and *etaleGodement_functorial* that 5.12 (c)
and the unit use). The filed text (§12, board issue 45413) names that roadmap as the one that adds it;
the round 1 repair removed the name from the supplier contract. RankGapsOnThickCrosses is earlier in
the merge order, so nothing is unowned; what is missing is one clause saying so. Would add, in the
supplier contract for SchemeAndStackFoundations or in "Scope and ownership", that this section is the
one RankGapsOnThickCrosses adds to Layer 2, and cite its id once it is on main.

## N01 — Several open pull requests and board packages add a section 2.27 to SchemeAndStackFoundations

Three open pull requests and eight board packages, this one among them, each add a §2.27 there: the
second to merge renumbers its addition and its citations.

## N02 — After the port, the two added sections can be cited in the signed form on the needs lines of 3.8 and 5.12

`DeligneWeightsAndPurity Layer DWP.4 (its section §4.8, …)` and `SchemeAndStackFoundations Layer 2 (…
its section §2.27, …)` are the only supplier citations left in a parenthesised form. Once the units are
on main, `DeligneWeightsAndPurity §§4.3 and 4.8` and `SchemeAndStackFoundations §2.27` give the
section-level edge.

## The adversarial pass: values computed

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `IsFittedToCounts` (restated) against NeronModelsAndHeightsPartII §1.1 (a) | elliptic curve, `#E(k) = q + 1 − a`, `P = X² − (a/q)X + 1/q`; `P = 1` | roots `1/α`, `1/β` with `αβ = q`: `(1 − α^(−n))(1 − β^(−n)) = (q^n + 1 − a_n)/q^n = #E(k_n)/q^n`; `|1/α|² = 1/q`; `−nextCoeff = a/q`; for `P = 1` the product is `1` and `nextCoeff = 0` | the body is the sibling file's, with `[CommRing k]` for `[Field k]` | none |
| uniqueness of a fitted polynomial (needed so that the hypotheses `hP`, `hQ` pin the Frobenius polynomial) | two root multisets `A`, `B` of modulus `≤ c < 1` with `∏_A (1 − α^n) = ∏_B (1 − β^n)` for all `n ≥ 1` | the sequences `n ↦ g^n` for distinct `g` are independent, so `∏_A (1 − [α]) = ∏_B (1 − [β])` in `ℤ[ℂ^×]`; the terms of largest modulus below `1` are single roots, with coefficient minus their multiplicity; `1 − [g]` is a non-zero-divisor for `g` of infinite order; induction gives `A = B` | unique, as NeronModelsAndHeightsPartII §1.6 states | none |
| `incomplete_euler_product` (2.3 (d)) | `A = U`, `d = 0`; `E × 𝕋_p ⊂ ℙ¹`; a closed point with `κ(v) = 𝔽_(p^e)`; `P_v` unreversed | every `P = 1`, every ghost component `0`, so `num = den` and both sides are `1`; `Nat.log p (p^e) = e`; factor at `v`: `(1 − (z/α)^e)⁻¹(1 − (z/β)^e)⁻¹`, product over the closed points of `𝕋_p`: `Z(𝕋_p, z/α)·Z(𝕋_p, z/β) = (1 − z/α)(1 − z/β)/((1 − βz)(1 − αz))`; ghost of `(1 − (a/p)X + X²/p, 1 − aX + pX²)`: `−(α^(−n) + β^(−n)) + (α^n + β^n) = (p^n − 1)a_n/p^n`, the trace sum; unreversed `P_v(0) = p^(−e) ≠ 1` | true as typed; all morphisms `Spec 𝔽_(p^n) → U` are summed, as FunctionFieldLeadingTerms §1.26 (a) defines `IsL` | none |
| `sign_on_torus` (3.9 (c)) | `E × 𝕋_p`; `A = 𝕋_p`; `p = 2`, `t = 1` | `num(1) = (p + 1 − t)/p`, `den(1) = p + 1 − t`, lead `(0, 1/p)`; `L = 1`, lead `(0, 1)`; `(1 − 1/2 + 1/2)/(1 − 1 + 2) = 1/2` | true as typed; (R₀) is used over `𝔽_p` only, through ResolutionInPositiveCharacteristic §9.4 (c) | none |
| `ResolutionByProjectiveModifications`, `IsHProjective` | compared with ResolutionInPositiveCharacteristic's Lean file on main | bodies identical, token for token | restated, not changed | none |
| 3.9 (b), the bound | the two estimates | `|N/q^d − (q − 1 − gh_n(L))| ≤ 3^(2d)` and `|N/q^d − (q + gh_n(F))| ≤ C` give `|gh_n(L) + gh_n(F) + 1| ≤ C + 3^(2d)` | the stated bound `C + 3^(2d) + 1` holds | none |
| 3.8 (b), (c) | general `X`; `ℙ¹ × ℙ¹`; a curve | `N/q^d = q·Σ s_i = q − q·t₁ + q·Σ_(i≥2) s_i`, `−q·t₁ = gh_n(L)`, `q·|t_i| ≤ dim H^i` for `i ≥ 2`; `(q + 1)²/q − q = 2 + 1/q ≤ 3`; `1 = dim H²` | holds | none |
| 3.7 | elliptic curve | `T` has eigenvalues `α`, `β`; `#k·f^*` has `p/α = β`, `p/β = α`; `L(1) = (1 − α)(1 − β) = p + 1 − a` | holds | none |
| 3.6 (a) | `{1/2, 1/2}`; step of the induction | `1/4 − 0 ≤ 9/4`; `2·3^n ρ² + ρ·3^n ρ = 3^(n+1) ρ²` | holds | none |
| 2.3 (a), second clause | `𝔾_m ⊂ 𝔸¹`, `d = 0`; a chain in `Z` | `q − (q − 1) = 1 ≤ q⁰`; a chain of length `n` in `Z` extends by `Y` to length `n + 1 ≤ d + 1` | holds | none |
| 2.3 Check, multiplicity | `y² + y = x³` over `𝔽₂`, place of degree `2`, `z = 1/2` | roots `α^(−2) = −1/2` twice; `(1 + 1/8)^(−2) = 64/81`, without multiplicity `8/9` | holds | none |
| 2.4 (c), (e) | `F = (1 + X, 1)`; `(1 − X, 1)`; `F = (1 − 2X, 1)`, `G = F⁻¹` | `gh_n = (−1)^(n−1)`, lead `(0, 2)`; `gh_n = −1`, lead `(1, 1)`; ghost sum `0`, `G(1) = −1`, lead `(0, −1)` | hypotheses needed, statement holds | none |
| 2.5 (b), `continuation_of_germ` | `e = 2`, `F = (1, 1 − X²)`; a zero factor | `contract₂` gives `(1, 1 − X)`, `1/(1 − z²) = F(z)`; `Real.log (p^e) = e·log p`, so `shiftValue (p^e) (contract e Q) s = Q`-contracted at `z(s)^e`; a zero factor makes the product `0 ≠ F(z)` near `0` | true as typed | none |
| 2.5 (c), `leading_of_germ` | `e = 2`, `F = (1 − X², 1)` | lead `(1, 2)`, `L′ = 1 − q^(1−s)`, `L′/(s − 1) → log q = 2·log p` | true as typed | none |
| 1.1 Check and Conventions witness | constant `E` over `ℙ¹_(𝔽_p)`; `p = 2`, `a = 1` | `den(1) = (1 − a + p)(1 − a/p + 1/p) = N₀·N₀/p`, `L(1) = p/N₀²`; formula `1·1·p·1/N₀²`; both `1/2` | equal | none |
| 4.16, 4.10 (e), (f) | `E × 𝕋_p` | `P_v(1) = (1 − 1/α)(1 − 1/β) = N₀/p` at each end, `u = (N₀/p)²`, `volume = p·u`, `lead(f, 1) = 1/p`, `a/u = p/N₀²` | holds | none |
| 5.15 Check | nonsplit `I₅` | Frobenius acts by `−1` on `ℤ/5`: one fixed component, three orbits | holds | none |
| unit DeligneWeightsAndPurity §4.8 | `ℙ¹`; elliptic curve; `Spec 𝔽₄` over `𝔽₂` | `1 + 1/q`; `1 − a/p + 1/p`; trace of a swap `0 = #X₀(𝔽₂)` | holds | none |

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes, open head | yes | bases, places, `Ш` |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFields §§4.2 and 10.4 | yes, open head | yes | continuations, regulators |
| 1.1 | AbelianDualityAndLifting §1.1 | yes, open head | yes | (a1), (a2), (b); its "projective" is a closed immersion into `S × Proj ℤ[x_i]` |
| 1.1 | NeronModelsAndHeights §§2.2 and 3.4 | yes, open head | yes | |
| 1.1 | NeronModelsAndHeightsPartII §§2.2 and 3.3 | yes, open head | yes | |
| 1.1 | JacobianChallenge §E.2 | yes, main | yes | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFields §4.2 | yes | yes | |
| 2.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 2.3 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | (a) fitted polynomials and the trace as minus the subleading coefficient; §1.6 names `existsUnique_isFittedToCounts` |
| 2.3 | FunctionFieldLeadingTerms §§1.1 and 1.26 | yes, open head | yes | `IsL` by `finsum` over the morphisms from `Spec (GaloisField p n)` |
| 2.3 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 2.3 | WeilConjectures §0.2 | yes, main | yes | |
| 2.3 | DeligneWeightsAndPurity §1.5 | yes, main | yes | |
| 2.3 | SieveMethodsAndPrimePatterns §5.4 | yes, main | yes | |
| 2.4 | FunctionFieldLeadingTerms §§1.1 and 1.3 | yes | yes | |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFields §10.4 | yes | yes | |
| 2.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 2.5 | FunctionFieldLeadingTerms §§1.1 and 1.3 | yes | yes | |
| 3.6 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | |
| 3.6 | NeronModelsAndHeights §1.1 | yes | yes | |
| 3.6 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 3.7 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes, open head | yes | |
| 3.7 | NeronModelsAndHeightsPartII §§1.1 and 1.6 | yes | yes | |
| 3.7 | FunctionFieldLeadingTerms §§1.1 and 1.2 | yes | yes | |
| 3.7 | SchemeAndStackFoundations §§2.1 and 2.11 | yes, main | yes | |
| 3.7 | EtaleCohomologyFoundations §§F.3 and F.4.5 | yes, main | yes | by heading and opening statement |
| 3.8 | DeligneWeightsAndPurity §4.3 | yes, main | yes | |
| 3.8 | DeligneWeightsAndPurity Layer DWP.4 (its section §4.8) | the package's unit; 4.8 is the next free id after §4.7 on main, and no open revision of that roadmap has a 4.8 | yes | N02 |
| 3.8 | EtaleCohomologyFoundations §§F.3.0, F.3, F.4.2, F.4.5 and F.10.2 | yes, main | yes | by heading |
| 3.8 | GL2AutomorphicRepresentationsAndTransfer §§R17.6.3a and R17.6.3b | yes, main | yes | by heading |
| 3.8 | NeronModelsAndHeightsPartII §1.6 | yes | yes | |
| 3.8 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | |
| 3.8 | FunctionFieldLeadingTerms §1.1 | yes | yes | |
| 3.9 | ResolutionInPositiveCharacteristic §§8.1 and 9.4 | yes, main | yes | §8.1 defines (R₀)_k and names the Lean definition restated here; §9.4 (c) is stated given (R₀)_k, for integral smooth H-quasi-projective schemes |
| 3.9 | FunctionFieldLeadingTerms §§1.5 and 1.26 | yes | yes | §1.5 (b) says the class is proved in this part |
| 3.9 | NeronModelsAndHeightsPartII §1.1 | yes | yes | |
| 3.9 | NeronModelsAndHeights §1.1 | yes | yes | |
| 3.9 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 4.16 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | |
| 4.16 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | |
| 4.16 | NeronModelsAndHeightsPartII §§3.3 and 3.4 | yes | yes | |
| 4.16 | FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 | yes | yes | §1.27 (a): families with Cartesian arrows `A → N`, `D → M` |
| 4.17 | FunctionFieldLeadingTerms §1.27 | yes | yes | |
| 4.17 | NeronModelsAndHeights §§1.1 and 2.2 | yes | yes | |
| 4.17 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 4.17 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 4.10 | NeronModelsAndHeightsPartII §§1.1, 1.6, 2.2, 3.3 and 3.4 | yes | yes | |
| 4.10 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | |
| 4.10 | AbelianDualityAndLifting §2.4 | yes | yes | |
| 4.10 | FunctionFieldLeadingTerms §§1.3, 1.26 and 1.27 | yes | yes | |
| 4.10 | SchemeAndStackFoundations §§2.5 and 2.6 | yes, main | yes | |
| 4.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 4.11 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3 | yes | yes | one prime `ℓ ≠ p`, existence only |
| 4.11 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFields §§10.1, 10.2, 10.4, 10.7 and 10.8 | yes | yes | §10.7 (c) is proved there |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1 and 1.2 | yes | yes | |
| 5.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | |
| 5.12 | NeronModelsAndHeightsPartII §§2.2, 2.8, 3.3, 3.4 and 3.5 | yes | yes | |
| 5.12 | NeronModelsAndHeights §2.2 | yes | yes | |
| 5.12 | AbelianDualityAndLifting §1.1 | yes | yes | clause (g) |
| 5.12 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | at the open head of RankGapsOnThickCrosses, as §2.28; not on main | yes | C01 |
| 5.12 | SchemeAndStackFoundations Layer 2 (its section §2.27) | the package's unit; 2.27 is the next free id after §2.26 on main | yes | N01, N02 |
| 5.13 | DivisorClassesOnSurfacesOverFiniteFields §10.8 | yes | yes | |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFields §§4.5, 5.3 and 10.7 | yes | yes | |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.3 and 5.2 | yes | yes | |
| 5.15 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §3.8 | yes | yes | |
| 5.15 | NeronModelsAndHeightsPartII §§2.2, 3.4 and 3.5 | yes | yes | |
| 5.15 | NeronModelsAndHeights §2.2 | yes | yes | |
| unit 4.8 | DeligneWeightsAndPurity §4.3; EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.2 and F.10.2b; InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 | yes, main | yes | unchanged since round 1 |
| unit 2.27 | SchemeAndStackFoundations §§2.1 and 2.5 | yes, main | yes | |
| unit 2.27 | SchemeAndStackFoundations, the section on Godement cochains on the small étale site | open head of RankGapsOnThickCrosses only | yes | C01 |

## Verified sound

- **Declarations read: 19 of 19** (13 definitions, 6 theorems), each elaborated type against its README
  statement. No binder is lost; no `set_option`, no `lemma`, no `sorry` in a definition. The four
  restated definitions (`pointOver`, `IsFittedToCounts`, `IsHProjective`,
  `ResolutionByProjectiveModifications`) have the bodies of the Lean files of
  NeronModelsAndHeightsPartII and ResolutionInPositiveCharacteristic, under this roadmap's namespace,
  so no fully qualified name is shared. An abelian scheme of the Lean file (Tau Ceti's `AbelianScheme`,
  proper and smooth with geometrically connected fibres, with an H-projective structure morphism) is
  the README's abelian scheme: AbelianDualityAndLifting's "projective" is H-projective.
- **Headlines.** Euler products and continuation, the sign over the torus and the two main terms are
  stated; the formula from one primary part and the comparison are named in the module docstring with
  the carrier they lack (local polynomials; Godement cohomology on the small étale site). The docstring's
  claims about the pins hold: Mathlib's `AlgebraicGeometry.Scheme.EllAdicCohomology` is a type with an
  additive group structure and nothing else; Tau Ceti's Godement files are under `Topology/Sheaves`.
- **Padding.** None of the six theorems follows by one tactic or one library lemma.
- **Targets read: 17 sections** and the two units under `additions/` (unchanged since round 1).
- **Checks: every Check carrying numbers in the sections the repair touched, and those of the table
  above, recomputed; none false.**
- **Locators verified: 6.** MilneADT III, Corollary 9.7 on printed p. 298 with the hypotheses before
  Proposition 9.6 on p. 297 (MilneADT lines 10659–10685); OAI26TCD, the reference to Kato and Trihan
  and Theorem 1.2 on p. 2 (lines 50–51, 78–84), §13.2 on p. 63 (lines 3134–3136, 3153–3154), §13.4 on
  p. 70 (lines 3467–3468), §13.5 on pp. 73–74 (lines 3652–3668); OAI26lib,
  LFunctions/BirchSwinnertonDyer.lean, the fourteen names 4.10 and 4.11 list (lines 42–238).
- **Pinned declarations: 38 opened or grepped**, all present under the names the README, the Lean file
  and the units give, the new ones included (`closedPoints`, `Scheme.residueField`,
  `Scheme.fromSpecResidueField`, `Polynomial.nextCoeff`, `Polynomial.reverse`, `GaloisField`,
  `TauCeti.AlgebraicGeometry.AbelianScheme`, `TauCeti.AlgebraicGeometry.IsProjective`,
  `AlgebraicGeometry.Scheme.IsProjectiveOver`, `AlgebraicGeometry.GeometricallyConnected`).
- **Sibling citations: the table above**, and the provenance citations of 5.14 (19 sections of
  CrystalsAndSyntomicWindows and its parts, AbelianDualityOnTori, FunctionFieldLeadingTerms and the
  parts of DivisorClassesOnSurfacesOverFiniteFields, each found by heading; those of
  FunctionFieldLeadingTermsPartII and AbelianDualityAndLiftingPartII found in their accepted designs).
- **Policy.** The pull request changes only the package folder; no pull-request number, date or
  machine path in the README, the Lean file or the units; every section has a needs line.
- **Dependency check** (output): `depcheck: 166 roadmaps, 1130 edges, 0 problem(s)`.
- **Section check** (output): `sections: citations of roadmaps not on main read against the head of
  the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII;
  DivisorClassesOnSurfacesOverFiniteFields; AbelianDualityAndLifting; NeronModelsAndHeights;
  NeronModelsAndHeightsPartII; FunctionFieldLeadingTerms;
  DivisorClassesOnSurfacesOverFiniteFieldsPartII` and `sections: 0 finding(s) (CYCLE, UNRESOLVED and
  HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Ownership against open work.** The closest open roadmaps (NeronModelsAndHeightsPartII,
  FunctionFieldLeadingTerms, NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII) are
  this roadmap's suppliers and are cited for what they own; no open pull request changes this roadmap
  or drops an id it cites.
- Filed text: 14 sections compared; departures: none. The three places the repair reworded (the
  sentence on weights in §8, the two citations in §12 (d) and (h)) follow the filed citations to the
  sections that now carry the text; the general forms and `Suggested.lean` statements added by the
  repair stand beside the filed statements, which keep their statuses.

Source independence: 8 passages compared with 2 sources (MilneADT, OAI26TCD) and the one cached file of OAI26lib, none shared beyond standard names and formulas; largest share OAI26lib, 24 of 33 locators; contents compared with OAI26lib through the README's own list of its files only (a code library with no table of contents; its folder listing was not read): the order of the sections is the one the needs lines force (2.3 and 2.5 need 2.4; 3.9 needs 2.3, 2.4, 3.6 and 3.8; 4.10 needs Layer 2, 4.16 and 4.17; 5.12 needs 4.10).

Research link: The headline is the rank and leading-coefficient formula from one finite primary part of `Ш`, the theorem of Kato and Trihan (2003), with Milne's equivalence for Jacobians (2006) and the OpenAI manuscript's Theorem 1.2 (2026); it feeds the function-field headline of DivisorClassesOnSurfacesOverFiniteFields. Rests on README 1.2, MilneADT III 9.7 and OAI26TCD §§1, 13.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection (not refereed) carries every headline, which meets the tests of published mathematics, personal mathematics and importance. Field: arithmetic geometry. Refereed statements of the formula: Kato–Trihan, Invent. Math. 153 (2003), venue read in OAI26TCD's reference list, text not read; Milne, Arithmetic Duality Theorems, BookSurge 2006, read. No cited author matches the pull request's author.

## Not verifiable

- KT03, the main theorem of Chapter I (p. 541): paywalled and settled as uncertified; the page is the
  one OAI26TCD cites for the same theorem.
- The files of OAI26lib other than LFunctions/BirchSwinnertonDyer.lean: not available as text, so the
  declaration names in the other locator lines and the closed terms of 5.14 were not checked against
  the library; the statuses are carried as filed.
- FunctionFieldLeadingTermsPartIII §3.10: no README of that roadmap was readable; the id and the count
  of twelve classes were checked against its triage on the board only.
- No Lean was run in this pass: the theorems were checked by hand against their elaborated types.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` reuses names of the OpenAI library (`Continuation`, `Leading`, `lValue`, `Germ`, `IsLead`; repository github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD), which `sources.toml` records as Apache-2.0.
- **Not tested.** OAI26lib has the largest share of the locators (24 of 33) and only one of its files was readable: wording and arrangement were compared with that file and with the README's own list of files.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6be05097148960e5fbca07b8ca257e4b8339ea3f", "job": "RT-FunctionFieldLeadingTermsPartIV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
