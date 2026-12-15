# Review of GeneralEquilibriumTheory (pull request #2927 at 80c6494)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route and Check was recomputed at this head (the four `sorry` targets by hand, including Debreu–Scarf without convexity and existence under quasiconcavity and local nonsatiation; the five proved theorems by elaboration), and all 23 locators into Border's seven notes were read again at their pages and hold. The one small correction and two format notes of the previous review are repaired. There is one small correction (the five proved results are called "not targets" although the library still needs them) and two format notes, none blocking. Four points are left for the human reviewers: the sources are unpublished lecture notes of one author, three results are stated more generally than any cited source, two counterexamples are Border's, and `Suggested.lean` carries five full proofs.

## C01 — "Not a target" for the five proved results leaves open whether the library is to contain them

The Scope section says of 2.1, 3.2, 4.1, 4.2 and 5.2: "None of these five is a target, and `Suggested.lean` proves all of them", and each of those sections opens the same way. But the targets depend on them: the `*Needs:*` line of 3.1 lists 2.1, and that of 5.4 lists 4.2 and 5.2. A reader who takes "not a target" literally would leave the Gale–Nikaido–Debreu lemma, the cheaper-point lemma and the core inclusion out of the library and then find 3.1 and 5.4 without their inputs. The statements themselves are right and their proofs elaborate, so no result changes. The sentence in the Scope section would be exact as, for instance, "These five need no further mathematics: `Suggested.lean` gives their proofs, and the library takes them with those proofs."

## N01 — The Summary's existence and second-welfare bullets omit "at least one consumer"

Sections 3.1 and 4.3 assume a nonempty type of consumers, and their Checks show why (no consumer and `ℓ = 0`: the simplex is empty and there is no `p ≠ 0`). The two Summary bullets state the theorems without it. A clause "in an economy with at least one consumer" would make them the statements of the layers.

## N02 — One Mathlib name of 3.1 is missing from the supplier contracts

The `*Needs:*` line of 3.1 names `UpperHemicontinuousAt.of_sequences` (step 1); it is in `Mathlib/Topology/Semicontinuity/Hemicontinuity.lean` and is the only name of a `*Needs:*` line that the list under "From Mathlib" does not carry.

## Verified sound

Previous review (at 156c3fa), item by item:

- C01 (free-disposal equilibrium against Border's disposal technology): repaired. 1.3 now reads "for nonnegative prices and locally nonsatiated utilities, where the surplus has value zero by budget exhaustion".
- N01 (endowments nonnegative): repaired. Conventions: "In the prose endowments are nonnegative; the theorems assume positive endowments where they need them and nothing otherwise"; the Check of 5.1 says "a nonnegative endowment `ω`".
- N02 ("they were not consulted"): repaired. References: "are cited for attribution only".

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Consumers, `IsStrictlyQuasiconcave` | `min`, `x₁+x₂`, `√(x₁x₂)` on the boundary; `x = y` | utilities `1,1,1`; `2,2,2`; `0,0,0`; Tau Ceti definitions of budget set, local nonsatiation, demand read at the pin | as stated; implies quasiconcave |
| 1.2 Prices and allocations | `Fin 0`, `Fin 1`; `u = −(x₁−1)²`, `ω = (2,0)` | empty; `{1}`; only allocation `ω`, utility `−1` | agree |
| 1.3 Three equilibria | `u₁=x₁+x₂`, `u₂=min`, `p=(0,1)`; `u=x₁−x₂`, `p=(1,0)`, `(1,−1)` | least costs `0`, `1` equal incomes, demand of 1 empty; demand `{(1,0)}`; at `(1,−1)` max of `x₁−x₂` is `0`, at `(1,1)` | agree; Hicksian clause matches `hicksianDemand` |
| Layer 1 examples | Cobb–Douglas, Leontief | incomes `27/17`, `24/17`; `(9/7,9/5)+(12/7,6/5)=(3,3)`; excess demand `(7−17t)/(6t)`; Leontief incomes sum to `3` | agree |
| 2.1 Gale–Nikaido–Debreu | `ℓ = 0, 1`; constant `{(1,1)}`; two-branch `ζ` | proof elaborates; `p·z = t(1−t)−(1−t)t = 0` on both branches, `z ≤ 0` only at `t = 1`, `t = 0` | true; four Checks true |
| 3.1 Free-disposal existence | route steps 1–5; boundary endowment; nonconvex `u₁` | `0` costs `0 < p·ωᵢ`; step 5 needs `ε < p·ωᵢ`, available; consumer 2 wants `1+t > 1`; `u₁(a,2a) = 1/(2−t) > 1/2`; at `(1,0)` good 2 needed `≥ 3 > 2` | true; Checks true |
| 3.2 Walrasian existence | `u = x₁−x₂`, `ω=(1,1)`; `ℓ = 1` | proof elaborates; demand `{(1/t,0)}`, empty at `t=0`; `ℓ=1` demand `{ωᵢ}` | true |
| 4.1 First welfare | `u₁=0`, `u₂=x₁+x₂`, `p=(1/2,1/2)` | proof elaborates; `x=ω` equilibrium, `(0,0),(2,2)` raises `u₂` `2 → 4` | true; negative control true |
| 4.2 Cheaper point | income `0` at `p=(0,1)`; `ω ≫ 0`, `p ≥ 0`, `p ≠ 0` | proof elaborates; `p·ω > 0 = p·0` | true |
| 4.3 Second welfare | `u₁=x₁²+x₂²`, `u₂=min`, `(d,d)`; `ι` empty, `ℓ=0`; box | `max(a,b) ≤ d ⇒ a²+b² ≤ 2d²`; least cost `√2·d·min p < d(p₁+p₂)`; shortfall `(√2−1)/2 = 0.207`; `(y₁+y₂)/2 ≥ √(y₁y₂) ≥ t` | true; Checks true |
| 5.1 Core and replicas | one consumer; box `ω=(3,1),(1,3)` | `u(ω)=√3`; diagonal core `√3 ≤ t ≤ 4−√3` | agree |
| 5.2 Walrasian in core | economy of the 4.1 Check | proof elaborates, no hypothesis on `u`; `ω` in core though not Pareto optimal | true |
| 5.3 Equal treatment | linear `u`, `n=2`; `n=0,1`; `ℓ=0`; one type | `(3,0)+(0,3)+2(3/2,3/2)=(6,6)`, all on `x₁+x₂=3`; averages sum to `∑ω`; average beats worst (some `xⱼ` differs from mean of rest) | true; Check true |
| 5.4 Debreu–Scarf | box `n=1,2,6`; `t=1.8`; `u=x₁²+x₂²`; `u=√x₁+√x₂`; `ι` empty; `ℓ=0` | `√35−4=1.916`; `√483−20=1.977`; `2(2.15,1.55)+(2.7,1.9)=(7,5)`, `√3.3325=1.8255`, `√5.13=2.265`; `1/t²` or `1/(1−t)² ≥ 4`; `√4.1=2.025` | true both ways without convexity; coalition `∑kⱼ = n`, feasible since `∑kⱼzⱼ′ = n v′` |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | KakutaniFixedPointAndContinuousGames 2.2 | yes, on main | yes | nonempty compact values everywhere, objective continuous on the graph, both hemicontinuities at the point; conclusion as quoted in the contracts |

- Downstream use: existence of a Walrasian equilibrium (3.2, from the Summary), 6 clauses: utilities and endowments → Conventions; continuity, quasiconcavity, monotonicity → Mathlib `ContinuousOn`, `QuasiconcaveOn`, `MonotoneOn`; local nonsatiation → Tau Ceti `LocallyNonsatiated`; positive endowments → hypothesis; price simplex → `TauCeti.simplex`; equilibrium → 1.3 on `marshallianDemand`. Stated and proved from 3.1 in `Suggested.lean`.
- Downstream use: Debreu–Scarf (5.4, from the Summary), 6 clauses: `ℓ ≥ 1` → hypothesis; continuity, strict monotonicity → Mathlib; positive endowments → hypothesis; replica → 5.1; core → 5.1; equilibrium at a simplex price → 1.3, `TauCeti.simplex`. Stated in `Suggested.lean`.
- Downstream use: second welfare theorem (4.3, from the Summary), 4 clauses: nonempty consumers → hypothesis; continuity, quasiconcavity, local nonsatiation → Mathlib and Tau Ceti; Pareto optimum → 1.2; quasi-equilibrium of the economy with endowments `x` → 1.3. Stated in `Suggested.lean`.
- Source locators checked against the text: 23 of 23, in seven notes read from the author's page (Border-Core, Border-Walrasian, Border-Arrow-Debreu, Border-FirstWelfare, Border-SecondWelfare, Border-Correspondences, Border-FixPt).
- Library declarations opened at the pins: 34 (Tau Ceti: `budgetSet`, `LocallyNonsatiated`, `LocallyNonsatiated.exists_mem_budgetSet_lt` in `TauCeti/ConsumerTheoryDuality/Budget.lean`; `marshallianDemand`, `dotProduct_eq_of_mem_marshallianDemand` in `Marshallian.lean`; `hicksianDemand` in `Expenditure.lean`; `simplex` and five lemmas in `ProbabilitySimplex.lean`; `kakutani_fixedPoint`, for any real normed space; `IsCompact.biUnion_of_upperHemicontinuousOn`; `isClosed_graph_iff_upperHemicontinuous`; `TauCeti.core`; Mathlib: all names of the contracts). Neither library has a Walrasian equilibrium, Pareto optimality of allocations, strict quasiconcavity or the lemma of 2.1.
- Cross-roadmap citations resolved: 4 (KakutaniFixedPointAndContinuousGames 2.2 and its scope sentence on general equilibrium, on main; CooperativeGames 2.1, on main; UtilityRepresentationTheorems 2.3, at its open head, named as a neighbour only).
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only roadmap supplier is on main. Nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings (3.1, 4.3, 5.3, 5.4) and nothing else; no `set_option`, no sorried data. The 17 elaborated types were compared with the README statements and agree (`replica` carries no `[Fintype ι]`, which it does not need). The automatic checks all passed.
- One-tactic probe (`simp`, `tauto`, `exact?`, `aesop`) on copies of the file: none closes any of the four targets. All nine README headlines are stated.
- Pull-request text against the head: title and description agree with the change (new roadmap, nine theorems of which four are `sorry`, eight definitions, imports and suppliers as listed).
- Overlap check: read ConsumerTheoryDuality, KakutaniFixedPointAndContinuousGames, FairDivision, RevealedPreference, HousingMarketsAndAssignmentGames, UtilityRepresentationTheorems, ParetoEfficiencyAndScalarization (the third list is empty); budget sets, local nonsatiation, Marshallian and Hicksian demand are Tau Ceti's and are cited, Berge's theorem is owned by KakutaniFixedPointAndContinuousGames and cited; the Walrasian equilibrium of HousingMarketsAndAssignmentGames and the Pareto optimality of FairDivision are notions for indivisible goods in other namespaces; ConsumerTheoryDuality, KakutaniFixedPointAndContinuousGames, CooperativeGames and ParetoEfficiencyAndScalarization each leave exchange economies out; nothing else shared.

Source independence: 10 passages compared with 7 sources, none shared beyond formulas and standard names; largest share Border-Walrasian and Border-Core, 6 of 23 locators each; contents compared with both: independent. Sections 5.1–5.4 come in the order of the results of Border-Core, which the lines 5.2 needs 5.1 and 5.4 needs 5.2 force, with different hypotheses and a different proof of 5.4.

Research link: The headline targets are the existence theorem of Arrow and Debreu (1954), the lemma of Gale (1955), Nikaidô (1956) and Debreu (1956), and the core limit theorem of Debreu and Scarf (1963), as attributed in the README's References and in the bibliographies of Border-Walrasian and Border-Core.

## Not verifiable

- The proof of the Gale–Nikaido–Debreu lemma that Border-Walrasian refers to (Border's 1985 book, Theorem 18.1) was not read; the README's own proof from Kakutani's theorem elaborates.
- The original papers named in the References carry no locator and were not read.
- The search by docstring of the library near-matches was unavailable; the objects were searched in the pinned libraries directly.

## Source issues

- **Gap** in Border-Core at Theorem 5, proof, p. 4: the source says continuity makes each set of improving net trades open, hence their convex hull open, giving a strictly negative point of the hull; it should be open only relative to the net trades that keep the bundle in the orthant, so a further argument is needed; affects the proof.
- **Misprint** in Border-SecondWelfare at the definition of strictly convex preferences, p. 6: the source says a weakly preferred point gives strictly preferred proper mixtures, with no condition that the two points differ; it should be required that they are distinct; affects nothing.
- **Misprint** in Border-SecondWelfare at Lemma 2, proof, p. 6: the source says the approximating points are strictly preferred to `y`, repeating its premise; it should be that they are strictly preferred to `x`, by transitivity; affects nothing.

## For the human reviewers

- **Scope.** All 23 locators point to seven unpublished lecture notes of one author (Border, Caltech page); the README's References name the refereed originals (Arrow–Debreu 1954, Debreu–Scarf 1963 and others) for attribution only, without locators.
- **Scope.** 5.4 (no convexity, equilibrium rather than quasi-equilibrium), 5.2 (no local nonsatiation) and 3.1 (quasiconcavity with local nonsatiation) are stated more generally than Border-Core Theorems 5 and 2 and Border-Walrasian Theorem 1; no cited source states these forms. The routes were checked by hand.
- **Licence.** The seven notes were read from the author's own page and carry no stated licence. The counterexample economies in the Checks of 1.3 and 3.1 are Border's (Border-Walrasian, Assumptions 2c and 3, p. 4), cited, with the computations redone.
- **Lean file.** `TauCetiRoadmap/GeneralEquilibriumTheory/Suggested.lean` proves five of its nine theorems in full (about 150 lines of proof, lines 84–298); only four statements carry `sorry`. Whether a roadmap's Lean file should carry proofs is yours to decide.
