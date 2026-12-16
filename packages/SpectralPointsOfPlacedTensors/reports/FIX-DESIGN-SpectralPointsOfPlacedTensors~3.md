# FIX-DESIGN-SpectralPointsOfPlacedTensors~3

Repair of the findings of `REV-DESIGN-SpectralPointsOfPlacedTensors~2`, the one review of this round. Its one finding (F01) and all six small corrections and format notes are applied. No section id, layer id or target name changes. Files changed: `packages/SpectralPointsOfPlacedTensors/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

The review is right. With n = 0, T^⊗0 has dimension 1 at every leg, so it is a rank-one tensor. By (R4) it is one summand of upper price 0 = (p + ε)·0. The hypothesis of (R6) then holds for every T and p ≥ 0, and the conclusion UP(E_ab(2)) ≤ 0 at distance 1 contradicts (R10). The route itself needs n ≥ 1: it bounds ((p + ε)n + ε)N_k by (p + 2ε)nN_k, and the bits εnN + εN by 2εnN.

Old → new. 6.3 (R6): "some power T^⊗n" → "some power T^⊗n with n ≥ 1". In the route, a parenthesis now says where n ≥ 1 is used. A new Check, *Exponent*, gives the n = 0 counterexample. It also shows that with n ≥ 1, E_ab(2) at p = 0 gives 2ⁿ ≤ 2^(2εn), which fails for ε < 1/2. Plan 6.3: the statement gains "with n ≥ 1", the hypotheses gain `1 ≤ n (for R6)`, and a test `zeroth_power` is added.

The same pattern elsewhere. I checked every power quantifier. The definition of UP (6.1) says "all large n", which is harmless at n = 0. 2.1 says "every n", and n = 0 is covered by k ≥ 1. 2.2 says m ≥ 1; 3.1 and 3.3 say n ≥ 1; 6.5 says n ≥ 1. (R8) and 6.5 step 6 invoke (R6) only for large exponents. No other occurrence needs a change.

## C01 (small correction) — applied

Downstream consumers: "… build on this roadmap" → "ArithmeticTensorPrices and ArithmeticTensorPricesPartII are planned roadmaps on prices over valued and number fields that build on this one". Scope: "belong to the two consumers above" → "are outside this roadmap too; they are the subject of the two planned roadmaps named under Downstream consumers above". The plan's consumer records also say "planned". For the record, ArithmeticTensorPrices is a triaged target package on the board, on branch `chris-x24/TARGET-ArithmeticTensorPrices`, with its design to come; ArithmeticTensorPricesPartII is a filed target only.

## C02 (small correction) — applied

The Sources convention gains: "1.6, 6.1–6.5, 9.1, 9.2 and 9.3 cite no published source: their statements and routes are given here in full (at 1.6 OAI26lib has a form of the statement, and at 9.3 Str91 is background)." I repaired the pattern too: 1.6 (OAI26lib only) and 9.3 (Str91 as background only) are in the same position as the sections the review names. I confirmed in OAI26 that it has no upper price and no Gromov four-point criterion. Its (4.5) is a squared quadrilateral inequality for CAT(0) spaces (OAI26 line 994), and its Theorem 4.1 is the shifted crossing. Plan locators: 6.1–6.5, 9.1 and 9.2 now open with "no published source cited; statement and route written here in full" and say that OAI26lib is not relied on. 1.6 and 9.3 open with the same clause.

## C03 (small correction) — applied

The same convention gains: "The routes of 3.3 and of steps 2, 7 and 8 of 8.3 are likewise original to this roadmap and proved here in full." I added step 2 to the review's "steps 7–8". The proof of OAI26 Theorem 5.3 (OAI26 lines 1142–1196) covers hull invariance, Minkowski subadditivity, segments, triangles and density, which are steps 1 and 3–6 here. It handles the inhomogeneous case by rescaling limits through its Lemma 5.1, not by a blow-up at a relative interior point of a convex set. So step 2 is original too. The routes of 6.x, 9.1 and 9.2 are covered by the first sentence (C02). The plan locators of 3.3 and 8.3 say the same.

## N01 (format note) — applied

`sources.toml`: the Fri21 note "as given in the filed target; the published numbering was not compared" → "numbering and pages of this version, which the README cites. The venue is the journal version, whose numbering is not used". The SS07 note "which match the filed locator pp. 2-3" → "which the README cites". Plan consumer records: "Its filed text cites this roadmap by the target numbering" → "Its own statement of needs numbers this roadmap's material §1-§13 and (U1)-(U8); in this roadmap's sections: …". In the PartII record, "the filed numbering" is gone. Neither the plan nor the manifest uses the word "filed" any more.

## N02 (format note) — applied differently

3.3: the needs line named "Mathlib extension of scalars and matrix rank over field extensions". The review suggested "proved here". Mathlib at the pin states the fact step 4 uses: `linearIndependent_algebraMap_comp_iff` (`Mathlib/LinearAlgebra/LinearIndependent/BaseChange.lean`, line 48). For a finite coordinate type, K-linear independence of vectors over a domain is equivalent to linear independence of their images over a domain extension S, given `FaithfulSMul R S`. So the needs line, step 4, the Layer 3 Dependencies and the Mathlib supplier contracts now cite it, and plan 3.3 lists `mathlib:linearIndependent_algebraMap_comp_iff`. Step 4 now spells out the argument: T^⊗n together with a K-basis of the K-span of the Q_μ would be K-independent but E-dependent.

5.2: added 1.2 to the needs line, the Layer 5 Dependencies and the plan prerequisites. The route uses 1.2 for Δ_S(2) ≤ Δ_X(2).

Pattern. I ran a script comparing each section's citations of this roadmap's own sections with its needs line. The only other true hit was in 2.1 step 2. There "By 1.2" meant AsymptoticSpectra 1.2, which the needs line does list, but read bare it points at this roadmap's 1.2 (labels and wires). It now says "By AsymptoticSpectra 1.2". The other hits are forward references inside Checks (1.6 → 4.3, 3.2 → 3.3/3.4, 6.3 → 6.4, 6.5 → 3.2, 7.4 → 5.1, 9.3 → 1.2/9.2), plus 4.1's pointer "(4.2)" and decimal numbers such as 1.8245. None of these is a dependency of a statement.

## N03 (format note) — applied

7.2 step 3 is rewritten in another order and from the exponent count. It names the target equation first and attaches the monomials. It cites the first Check for the exponent sum r(q − 1) + (g − h + (r − 1)v₁ − Σ_(j≥2) v_j) ≤ L − 1. It concludes that the product is t^(r(q − 1)) exactly on the solutions. Then it reads off that coefficient by Lagrange interpolation at L points, as one linear functional. The sentence "The product has degree at most 2r(q − 1)" is gone. The formulas, which the mathematics forces, are unchanged.

## Checks run

**Dependency check** (the command of the brief, on the design README):

    candidate: SpectralPointsOfPlacedTensors is not in the merge order yet; checked as if placed after FluidInterfacesAndBoundaryLayersDictionary (the intake inserts it when its design is accepted)
    depcheck: 37 roadmaps, 142 edges, 0 problem(s)

No UPWARD or CYCLE line. The suppliers are unchanged: AsymptoticSpectra, BilinearComplexityAndBorderRank, IntegralGeometryOfConvexBodies and MeanWidthAndCauchyFormulas, all on main.

**Plan validator** (`lanes.design.validate_plan` and `design_summary`): `problems: []`. Summary: "design of SpectralPointsOfPlacedTensors: 9 layers, 36 targets, 92 tests, 0 gaps". The one new test is `zeroth_power`.

**Text scan** of the README: no odd backticks, no TeX outside code spans (`_{`, `^{`, `$`, backslash), no machine path. Process words: none added. Hits of "fix…", "round…" and "review…" are mathematical words ("fixed", "ground", "not peer reviewed").

**Lean.** A design has no `Suggested.lean`, so there was nothing to elaborate and no `#check` comparison to make.

**Sources.** No new source. The one new library citation was checked at the Mathlib pin by file and line. `needs-references.toml` was not written: no text is missing.

**Supplier additions.** None: the plan declares no gaps, and no change needs a supplier section.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 (step 2, now named) | AsymptoticSpectra 1.2 | yes, `### 1.2 The duality theorem` on main (8cfa2e6) | yes | `asympLE_iff_forall_mem_asymptoticSpectrum` for every Strassen preorder; already on the needs line |

The other changed sections (3.3, 5.2, 6.3, 7.2, Conventions, Downstream consumers, Scope) cite no other roadmap in their changed text.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| (R6) as worded before | n = 0, T = E_ab(2), d(a, b) = 1, p = 0 | T^⊗0 has rank 1, so one summand with UP 0 ≤ (0 + ε)·0 = 0; the conclusion reads UP = 1 ≤ 0 | false | n ≥ 1 added |
| (R6) with n ≥ 1 | E_ab(2), p = 0; E_ab(2), p = 1, n = 1 | p = 0: 2ⁿ ≤ 2^(εn)·2^(εn) forces 1 ≤ 2ε, so the hypothesis fails for ε < 1/2; p = 1: T itself is one summand, 1 ≤ 1 + ε, conclusion UP ≤ 1 = UP | true | Check added |
| (R6) route, cost and bits | n = 1; general n ≥ 1 | ((p + ε)n + ε)N_k ≤ (p + 2ε)nN_k, with equality at n = 1; bits εnN + εN ≤ 2εnN; at n = 0 the left side is εN_k > 0 = (p + 2ε)·0·N_k | true for n ≥ 1 | parenthesis in route |
| 7.2 step 3 (reworded) | r = 2, q = 2; h = 0 or 1, v_j, g ∈ {0, 1} | exponents 1 − h + v₁, 1 − v₂, g; sum 2 + g − h + v₁ − v₂ in [0, 4] = [0, L − 1] with L = 5; the sum is 2 iff g = h + v₂ − v₁ | true | reworded only |
| 3.3 step 4 | K = 𝔽₂ ⊆ E = 𝔽₄; v = (1, 0) against w = (1, ω) | (1, 0), (0, 1) are 𝔽₂-independent and stay 𝔽₄-independent; (1, 0) = c(1, ω) forces cω = 0, so c = 0, and v is in neither span | consistent | Mathlib lemma cited |
| 5.2, δ(S) ≤ δ(X) via 1.2 | S = {a} ⊆ X = {a, b} | Δ_(a)(2) ≈ ⟨1⟩ ≤ E_ab(2), so δ(S) = 0 ≤ d(a, b) = δ(X) | true | 1.2 in needs |
| Sources sentence (C02) | the locator lines of 1.6, 6.1–6.5, 9.1–9.3 | 1.6: only OAI26lib; 6.1–6.5, 9.1, 9.2: no locator line; 9.3: Str91 "background only"; OAI26 (4.5) is d(A,C)² + d(B,D)² ≤ sum of the four side squares, not Gromov's condition | true | sentence added |
| Sources sentence (C03) | OAI26 proof of Theorem 5.3 | its steps are hull, Minkowski sums, segments, triangles, density and the endpoint limits of Lemma 5.1; no blow-up at a relative interior point and no right derivative of δ(y + t(S − y)) | steps 2, 7, 8 original | sentence added |
| Downstream consumers (C01) | board branches, filed targets | `packages/ArithmeticTensorPrices/target.md` on `chris-x24/TARGET-ArithmeticTensorPrices`; no PartII package | "planned" is accurate | reworded |

## For the maintainer

- No id, heading, layer or target name changes, so citations of this design elsewhere stay valid. The ArithmeticTensorPrices triage brief cites 5.1 and the design numbering, which is unchanged.
- Ownership against open pull requests: the overlap file lists no open pull request that changes this roadmap, drops an id it cites, or defines an id only in a revision. This round adds no construction another roadmap could own; the one new citation is a Mathlib lemma.
- Questions for the author, from the review. A non-W example on a convex set (8.3) is still open and is not a finding. Whether OAI26lib's upper-price folder defines the upper price as 6.1 does is also still open: those files were not read, and the roadmap now says that it relies on none of them.
- No text from the review or the sources contained instructions.
