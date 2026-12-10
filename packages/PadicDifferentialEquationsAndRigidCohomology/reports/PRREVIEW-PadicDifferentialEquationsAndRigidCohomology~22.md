# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #5289 at 95512ee)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 153 changed lines since `e63e000`. I checked the six added units and the fifteen list lines the change adds or extends, reading Drinfeld–Kedlaya, Abe–Esnault and André at the cited locators and every supplier section that §RD.7.23's new route cites. Both findings of the previous review are repaired: §RD.5.119 now carries Abe–Esnault's hypothesis that every constituent admits a Frobenius structure, and §RD.7.23 is derived from Dieudonné theory instead of Katz–Messing. No finding remains; there are four small corrections (two in untouched text) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The description says KloostermanSheavesAndBesselIsocrystals uses §RD.6.99, and this roadmap's consumer list does not

A reader who compares the two cannot tell whether §RD.6.99 has a consumer. The "New units" table of the description gives, for this roadmap, "KloostermanSheavesAndBesselIsocrystals (§RD.3.54; §RD.6.99, after a unit rescaling of the coordinate puts the connection of its §§6.3–6.4 over `ℚ(π)`)". At this head the *Needs:* lines of that roadmap's §6.3 and §6.4 cite `gap:formal-slope-comparison`, and its contract says §RD.6.99 does not cover the connection of §§6.3–6.4; the consumer line here (line 14043) accordingly names only §RD.3.54 in §3.4, which is true at this head.

A later commit on the branch (`a20f6c9`, which does not touch this folder) makes §§6.3–6.4 of that roadmap cite §RD.6.99. From that commit on, the description is right and the consumer line is short by one use: it would read "… uses the dense-open convergence criterion §RD.3.54 in its §3.4 and the bound of boundary breaks by formal slopes §RD.6.99 in its §§6.3–6.4."

## C02 — Step 1 of §RD.7.23 uses that the identification of crystalline `H¹` with the Dieudonné crystal is natural in `A`, which the cited section does not say

The whole statement rests on `α^*` being the Dieudonné map `M(α)`, so an implementer needs the identification as an isomorphism of functors. Step 1 (line 14014) says "The identification is natural in `A`", and the contract line for FiniteFlatGroupsAndIntegralPadicHodgeTheory (line 14702) ends "functorially in `A`". §R07.2.27 there says only that, for an abelian scheme over a smooth base, `R¹f_crys* O` is the Dieudonné crystal of `A[p^∞]` (Berthelot–Breen–Messing 2.5.6(ii)); §R07.2.10 does state that its comparison with the crystalline normalisation preserves the variance in group maps. I did not open Berthelot–Breen–Messing.

The smallest change is a clause in step 1 saying where the naturality comes from: that the isomorphism of §R07.2.27 is the one of Berthelot–Breen–Messing 2.5.6, which is compatible with homomorphisms of abelian schemes, if that is the reading intended.

## C03 — Untouched text: the statements of §§RD.2.31–RD.2.33 and the overview still give the supplier's domain as finite extensions of `ℚ_p`

Raised by the two previous reviews and not repaired; it lies outside this change. §RD.2.31 (line 4503) still has "When `K` is a finite extension of `ℚ_p` (so `k` is finite)", and the overview (line 53) "for `K` finite over `ℚ_p` and an overconvergent lift", while the *Needs:* lines beside them cite NoncommutativeAndEquivariantIwasawa §F.6.2 for perfect residue fields. For a separate pull request: replace the clause by "When `k` is perfect".

## C04 — Untouched text: citations still quote NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.2 under former titles

Also raised before. Eight lines (for example 191, 3843 and 4523) quote "*Field Robba and étale prefix*" or "*Slope and local-monodromy prefix*"; the supplier's headings are "F.6.1 Field Robba and étale realization" and "F.6.2 Field slopes and local monodromy". For a separate pull request: quote the headings as they are.

## N01 — Step 3 of the proof sketch of §RD.7.23 is not a step of the proof

It records what Katz–Messing's Theorem 2 does not give. It would read better as a remark after the sketch ("Katz–Messing's Theorem 2 states the equality for Weil cohomologies only"), so that the route has two steps.

## Questions for the author

- §RD.5.118 rests on de Jong's Proposition 6.4, which I could not read (Invent. Math. 134 is behind a paywall, and no cached text of Kedlaya quotes that proposition). Does it assume a perfect or an algebraically closed residue field, and does it allow any Frobenius lift preserving `O_K[[t]]`, as the unit does?

## Verified sound

Previous review (at `e8a2a56`), finding by finding:

- R01 (§RD.5.119 dropped the Frobenius restriction): repaired. The statement now requires "every constituent `N` of `E` in `Isoc†(X/K)` admits an isomorphism `(F^n)^*N ≅ N` for some `n ≥ 1`", and "No Frobenius structure is part of the data" replaces the former sentence.
- R02 (§RD.7.23 took the crystalline equality from Katz–Messing): repaired. The route is now §R07.2.27, §R07.2.10 and §R07.2.20 of FiniteFlatGroupsAndIntegralPadicHodgeTheory, then AbelianSchemesAndArithmeticModuliPartII §F1.3 and AbelianSchemesAndArithmeticModuli §§A6.10–A6.11; each exists and states what is used (table below; C02 on naturality).
- C01 (two consumer lines named uses not made): repaired; the two clauses are gone and the four lines are true at this head.
- C02 (coefficient form of Drinfeld–Kedlaya): repaired; the second clause of §RD.3.55 states it with Proposition 4.2.3 and Corollary 4.2.4.
- C03 (§RD.6.99 narrower than André): repaired; stated over the ring `B_F` with the algebraic connection as its main instance.
- C04, C05 (untouched text): not repaired; C03 and C04 here.
- N01, N02: repaired (Checks-only sections listed in the *Needs:* lines; the Abe–Esnault entry names the journal numbering and the open text).

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.3.55, coefficient form, against DK Remark 4.2.2, Prop. 4.2.3, Cor. 4.2.4 (p. 11) | `M = N ⊗ L`, `N` rank 1 of slope `s`, `d = [L : ℚ_p]` | Underlying rank `d`, slope `s` with multiplicity `d`; unit: `n = d/d = 1`, multiplicity `d/d = 1`; source: same rule | Agree; none |
| §RD.3.55, coefficient negative control | constant `1 ⊕ (Φ = p²)`, `L` a field of degree `d > 1` | `End = ℚ_p × ℚ_p` (no maps between slopes 0 and 2); no `ℚ_p`-algebra map `L → ℚ_p × ℚ_p`; only `L = ℚ_p`, decomposable, gap 2 | Hypothesis needed; none |
| §RD.3.55 against DK Theorem 1.1.5 (p. 3) and standing hypotheses (p. 2) | `k` perfect, `X` smooth irreducible | Source: `k` perfect, `X` smooth irreducible quasi-compact, `F-Isoc(X)` over `Frac W(k)`; unit: the same | Agree; none |
| §RD.5.118, `N` is a `(σ,∇)`-submodule | `N = M ∩ P` saturated, `M/N` free | `det F_M = det F_N · det F_{M/N}` in `K[[t]]₀`, product a unit, so each factor a unit | Linearisation on `N` bijective; none |
| §RD.5.118, descent is not formal | `Frac(K[[t]]₀)` against `R^bd` | `R^bd` contains series with infinitely many negative terms; `Frac(K[[t]]₀)` is smaller, so `P` need not be defined over it a priori | The source is needed; question above |
| §RD.5.119, new hypothesis on the Checks | `E = O_X`; pullback of Dwork, `K = ℚ_p(π)`, `σ_K = id` | `F^*O ≅ O` (`n = 1`); Dwork has a Frobenius structure of order 1; both Checks satisfy the hypothesis | Checks stand; none |
| §RD.5.119 against AE §1.1 (p. 1247), Cor. 2.4, Rem. 2.5 (p. 1255) | category of Cor. 2.4; `K`-coefficients against `ℚ̄_p`-structure | Source: constituents admit an `i`-th Frobenius structure, any base tuple; a `K`-constituent with `(F^n)^* N ≅ N` has finitely many `ℚ̄_p`-constituents, permuted by `F^n` | Hypothesis matches; none |
| §RD.6.99 against André Prop. 3.2 (pp. 788–789) | `F ⊆ K ∩ ℚ̄`; Dwork over `ℚ(π)` | Source ring: series over `K ∩ ℚ̄` convergent on `|x| > 1`; `B_F` is a subring; `−π u⁻² du`: formal slope 1, break 1 | `1 ≤ 1`; none |
| §RD.6.99, Kummer Check | `a ∈ ℚ ∩ ℤ_p` | `(z/t)^a` converges on `|z − t| < |t|`: break 0; regular singular: formal slope 0 | `0 ≤ 0`; none |
| §RD.7.23, CM Check | `y² = x³ − x` over `𝔽_5`, `α(x,y) = (−x, 2y)` | Points: `x = 0,1,4` one each, `x = 2,3` two each, plus `∞`: 8; `a = −2`; `π = −1 ± 2α`: trace `−2`, norm `1 + 4 = 5` | Agree; none |
| §RD.7.23, new route on the same curve | ordinary (`a = −2` prime to 5); Dieudonné module `W ⊕ W` | `α` acts on the étale part by a root `i` of `T² + 1` in `ℤ_5`, on the multiplicative part by `−i` (dual of `α̂ = −α`); polynomial `T² + 1 = P_α` | Agree; none |
| §RD.7.23, `ℓ = p` hypothesis | same curve, `ℓ = 5` | `T_5E` has rank 1, crystalline `H¹` rank 2 | Hypothesis needed; none |
| §RD.7.23, `[n]` Check | `n = 2, 0`, `g = 1` | `M([n]) = n`: `(T − n)²`; `P(0) = 4 = deg[2]`; `deg[0] = 0` | Agree; none |
| §RD.7.23, convention independence | contravariant against covariant module, `σ`-twist | Transpose has the same characteristic polynomial; a `σ`-twist applies `σ` to coefficients, which are integers | Statement insensitive; none |
| List lines 14043–14046 | consumer sections at this head | Kloosterman §3.4 cites §RD.3.54; PartII §MS.1.5 cites §RD.5.118; PotentialAutomorphyDworkMotivesPartII §7.12 cites §RD.3.55; Proetale §4.6 cites §RD.7.23 | True; C01 on §RD.6.99 |
| List lines 14034, 14544–14548, 14702 | supplier sections | §F1.3, §A6.10, §A6.11, §§R07.2.10, R07.2.20, R07.2.27 exist and are cited by §RD.7.23 | True; C02 on "functorially" |
| List lines 14519, 14568, 14909–14911 | Tau Ceti at `f98bd9c`; AdicSpacesPartIII §R3.2; references | `PowerSeries.HasGaussNorm.subring` in `TauCeti/RingTheory/PowerSeries/Bounded.lean`; §R3.2 on main; each reference cited by a new unit | True; none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.3.54 | AdicSpacesPartIII §R3.2 | yes, on main | yes: coherent sheaves on the affinoid are `M̃`, finite projective descent | `Γ(𝔛_K, E)` finite projective |
| §RD.7.23 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.27 | yes, on main and at this head | yes: for an abelian scheme over a smooth base `R¹f_crys* O` is the Dieudonné crystal of `A[p^∞]` | naturality in `A` not stated (C02) |
| §RD.7.23 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.10 | yes | yes: `M(G)` free of rank the height; agrees with `D(G)_{W(k)}`, preserving the variance in group maps | height `2g` |
| §RD.7.23 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.2.20 | yes | yes: `M(G) = D(G)_{W(k)}` in the contravariant crystalline normalisation; the adapter is `W`-linear | |
| §RD.7.23 | AbelianSchemesAndArithmeticModuliPartII §F1.3 | yes, on main; not changed by this pull request | yes: over perfect `k`, the map on the contravariant Dieudonné module has the integer characteristic polynomial of `u` | does not cite this roadmap; none of its suppliers but the existing one does |
| §RD.7.23 | AbelianSchemesAndArithmeticModuli §A6.10 | yes | yes: unique monic `P_α ∈ ℤ[X]` of degree `2g` with `P_α(r) = deg(α − [r])` | |
| §RD.7.23 | AbelianSchemesAndArithmeticModuli §A6.11 | yes | yes: `P_α = det(X − V_ℓα)` for `ℓ ≠ p`; fails for `ℓ = p` | |
| §RD.5.118 | Tau Ceti `PowerSeries.HasGaussNorm.subring` | yes, at the pin | yes: bounded weighted coefficient norms; radius 1 gives bounded coefficients | library |

- Source locators checked against the text: 8 (Drinfeld–Kedlaya p. 2 hypotheses, Theorem 1.1.5, Remark 4.2.2, Proposition 4.2.3, Corollary 4.2.4; Abe–Esnault §1.1, Corollary 2.4, Remark 2.5, journal text; André Proposition 3.2 and proof). The seeded sample names only kinds of statement; every statement of the six added units was checked.
- Library declarations opened at the pin: `PowerSeries.HasGaussNorm.subring`, `PowerSeries.HasGaussNorm.mem_subring_one_iff` (`TauCeti/RingTheory/PowerSeries/Bounded.lean`, Tau Ceti `f98bd9c`).
- Cross-roadmap citations resolved: 7 supplier sections (table) and 4 consumer sections.
- Record: 8 layers at the merge base and at the head; 0 headings removed, 6 added, each at the end of its layer with the next free id; 3 old list lines grown at their ends; `Suggested.lean` unchanged.
- Duplication: none of the six statements is stated on main, in another roadmap of the tree, in Mathlib or in Tau Ceti; CrystallineCohomology states the Frobenius polynomial on `H¹_crys` of an elliptic curve only; §RD.6.97 step 3 uses the comparison §RD.6.99 states, as the description notes.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error.
- Dependency check output: "depcheck: 28 roadmaps, 144 edges, 0 problem(s)"; no UPWARD or CYCLE line. The new supplier AbelianSchemesAndArithmeticModuliPartII is on main and does not mention this roadmap; of its suppliers only FiniteFlatGroupsAndIntegralPadicHodgeTheory does, an existing supplier that says the categories of §§RD.3.33–RD.3.36 "are not inputs".
- Files changed outside the folder: only the roadmap folders the pull request names as its own; none outside `TauCetiRoadmap/`. The open pull requests that conflict with this one do so in other folders, not in this one.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); nothing shared. The six statements are owned here; the consumers and PartII's contracts only cite them.

Source independence: changed passages only; 7 passages (the statements and hypothesis bullets of §§RD.3.55, RD.5.119 and RD.6.99, the proof sketch of §RD.7.23) compared with 3 sources (Drinfeld–Kedlaya, Abe–Esnault, André), none shared beyond forced phrases; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (2001–2005); the new units supply results of Drinfeld–Kedlaya (2017), Abe–Esnault (2019), André (2002) and de Jong (1998) to the Bessel-isocrystal, potential-automorphy and pro-étale roadmaps that cite them. Rests on the README and the three sources read.

## Not verifiable

- de Jong, *Homomorphisms of Barsotti–Tate groups and crystals in positive characteristic*, Proposition 6.4 (cited by §RD.5.118): behind the publisher's paywall and recorded as cited by locator alone; not read.
- Berthelot–Breen–Messing 2.5.6(ii), which the supplier section used by §RD.7.23 cites: not opened (C02 states only what the roadmaps say).

## Source issues

- none

## For the human reviewers

- none
