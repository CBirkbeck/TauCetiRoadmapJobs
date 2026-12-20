# Review of PeriodsAndSpecialValues (pull request #7284 at 0aacbae)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 56 changed lines since `7bd4391`. Every changed line replaces a whole-layer citation of AutomorphicLFunctionsAndLocalFactors by section citations; each cited section was opened at this head and compared with its use. Changes are needed for one finding: three sections that the changed text names as inputs (§AL.4.2.4 in PS.6.6, §AL.1.3.2 in PS.1.7, §AL.5.2.1 in PS.1.6) are missing from the `*Needs:*` lines, so the narrowed citations lose prerequisites that the whole-layer ones covered. There are four small corrections and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — Three supplier sections that the changed text uses are missing from the `*Needs:*` lines of their sections

The work is scheduled from the `*Needs:*` lines, and the point of this change is that they list exactly the sections used. In three places the body of a section now cites a section that its own `*Needs:*` line omits; before the change the whole-layer citation covered each of them.

- PS.6.6 (line 1141) gives the Rankin–Selberg normalization as "§§AL.3.5.3, AL.3.6.2, AL.4.2.4". §AL.4.2.4 is the section that states the shift this target rests on (the motivic factor at s is the unitary factor at s − (w₀+w₁)/2; with tensor weight 2n−1 the motivic centre n is the unitary 1/2). The `*Needs:*` line (line 1161) lists §§AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2 and not §AL.4.2.4. None of those four needs §AL.4.2.4, so the edge is absent, with its own prerequisites §§AL.3.3.6 and AL.4.2.1. The layer's Dependencies (line 1192), the list in Scope and ownership (line 2438) and the supplier-contract heading and paragraph (lines 2536–2538) omit it as well.
- PS.1.7 (line 412) checks the epsilon conventions against "§AL.1.3.2 using the dual Haar measure and the opposite additive character". Its `*Needs:*` line (line 429) lists AL.1.3.1 and AL.1.6.1. §AL.1.3.2 needs §AL.1.3.1 and not the reverse, so again no edge reaches it. (The change of additive character is (3.29) of §AL.1.3.1, at β = −1; the dependence of γ on the additive Haar measure is in §AL.1.3.2. Both are used.)
- PS.1.6 (lines 362 and 387) places the newform "in the GL₂ setting of … §AL.5.2.1" and bounds its scope by that section. Its `*Needs:*` line (line 404) lists §§AL.5.1.1 and AL.5.1.2 only; only the layer's Dependencies has §AL.5.2.1.

The smallest change: add §AL.4.2.4 to the `*Needs:*` line of PS.6.6, §AL.1.3.2 to that of PS.1.7 and §AL.5.2.1 to that of PS.1.6, and add §§AL.1.3.2 and AL.4.2.4 to the Dependencies of Layers PS.1 and PS.6, the Scope sentence and the supplier-contract heading. If §AL.5.2.1 is meant only as a pointer in PS.1.6, say so outside the statement instead.

## C01 — PS.1.3 takes the pole set of Γ from §AL.1.4.2, which states no poles

Line 286 reads "the pole set of Γ from AutomorphicLFunctionsAndLocalFactors §AL.1.4.2". §AL.1.4.2 gives the formulas Γ_ℝ(s+t+a), Γ_ℂ(s+t+|κ|/2) and their products. The poles (over ℝ at s = −r with r even and ≥ 0, over ℂ at s = −r with r ≥ 0) are stated in §AL.1.2.4. The `*Needs:*` line of PS.1.3 lists both, so no prerequisite is lost; cite §AL.1.2.4 in the sentence.

## C02 — The gloss "Hecke functional equation" on the `*Needs:*` line of PS.1.7 names something neither cited section states

Line 429 reads "AL.1.3.1 and AL.1.6.1 (Hecke functional equation, local epsilon and gamma factors)". §AL.1.3.1 is local. §AL.1.6.1 proves the global epsilon product and the distribution equation `ẑ₀(1−s, ω⁻¹) = ε(s, ω) z₀(s, ω)`, and says that continuation and the functional equation of Hecke L-functions are AnalyticNumberTheoryPartI §2.3a, which it consumes. A reader who looks for the functional equation in the two sections finds a pointer elsewhere. Write "global epsilon comparison, local epsilon and gamma factors", or cite AnalyticNumberTheoryPartI §2.3a beside them if PS.1.7 uses the Hecke equation itself.

## C03 — The summary lists and the supplier-contract paragraph no longer describe the sections cited

Four places still describe the former whole-layer citations.

- The contract paragraph (line 2538) credits §§AL.1.2.4, AL.1.3.1, AL.1.4.2 and AL.1.6.1 with "Gauss sums" and "global completed Hecke L-functions and their functional equation". The local Gauss sum is §AL.1.3.4, and the completed Hecke function is AnalyticNumberTheoryPartI §2.3a. It credits §§AL.5.1.1 and AL.5.1.2 with "the critical-value and sign interfaces", which are §§AL.5.3.1 and AL.5.3.2. It describes neither §AL.3.2.3 nor §AL.5.2.1, which its heading lists.
- AnalyticNumberTheoryPartI §2.3a, a supplier the change adds on the `*Needs:*` line of PS.1.1 (line 248), appears nowhere else: not in the Dependencies of Layer PS.1, not in the Scope sentence, and under no heading of the supplier contracts. The pull request's description does not name it either (it names AnalyticNumberTheoryPartII §5.3g, which this roadmap does not cite).
- The Dependencies of Layer PS.1 (line 465) list §§AL.3.2.3, AL.3.5.3, AL.3.6.1 and AL.3.6.2, which no section of PS.1 cites.
- The Dependencies of Layer PS.7 (line 1311) list AL.1.4.2, which no section of PS.7 cites.

Cut each description to what the listed sections state, add a contract entry for AnalyticNumberTheoryPartI §2.3a saying what PS.1.1 takes from it (absolute convergence on Re s > 1 for the Dedekind comparison, as far as the text shows), and drop the two unused groups from the layer Dependencies or cite them from the section that uses them.

## C04 — The change conflicts with pull request #4629 in this README, and no order is stated

Merging this head with the head of #4629 ("Divide the remaining large layers into sections", 7bbc75a) gives a content conflict in `TauCetiRoadmap/PeriodsAndSpecialValues/README.md`; that pull request changes 57 lines of the file. Neither description says which is rebased on the other. Say in the description which merges first; the citations changed here are single tokens, so rebasing this change on the other is the cheaper order.

## N01 — Eight changed dependency lines list the sections without a section sign

Lines 280, 307, 358, 429, 465, 1192, 1311 and 2438 write "AutomorphicLFunctionsAndLocalFactors AL.1.2.4 and AL.1.4.2" and the like, where the other changed lines write `§AL.…` or `§§AL.…`. The project's citation reader resolves all of them to the supplier at this head (the `AL.` prefix cannot be taken for a `PS.` section), so no edge is lost. Line 465 also has "AL.3.6.1 and AL.3.6.2, AL.4.2.1", an "and" in the middle of a list. Writing `§§` before each list makes the file uniform.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| PS.6.6 normalization against §AL.4.2.4 | Sym^(n−1)H¹ ⊗ Sym^n H¹; n = 2, 3 | weight (n−1)+n = 2n−1; n − (2n−1)/2 = 1/2; twist: 2n−1−2n = −1; dims 2·3 = 6, 4·3 = 12 | agrees with PS.6.6 and its Check | R01: add the section to Needs |
| PS.1.7 product constraint, epsilon conventions | apply the equation twice; β = −1 in (3.29) of §AL.1.3.1 | N^(−s)·N^(−(1−s)) = N⁻¹, so ε(R)ε(R^∨) = N; ε(s,ω,ψ₋₁) = ω(−1)ε(s,ω,ψ) | agrees; both §AL.1.3.1 and §AL.1.3.2 used | R01 |
| PS.1.3 critical integers, pole set | ℚ(0) at m = 1, −1, 0 | Γ_ℝ(1) regular, Γ_ℝ(0) pole: 1 not critical; Γ_ℝ(−1), Γ_ℝ(2) regular: −1 critical; Γ_ℝ(0) pole: 0 not critical | agrees with §AL.1.2.4's poles (s = −r, r even ≥ 0) | C01 |
| Leading term of an Euler correction (§AL.5.1.2), used in PS.1.5, PS.1.6, PS.4.3, PS.7.2 | E = 1 − a q^(−s) with a q^(−s₀) = 1; E = (1 − p^(−s))² at 0; L = s, E = s² | E′(s₀) = a q^(−s₀) log q = log q; E″(0) = 2(log p)²; ord 1 + 2 = 3, leading coefficient 1 | agrees with PS.7.2's Check | none |
| PS.1.6 setting against §AL.5.2.1 | weight k ≥ 2 against the supplier's weight k+2, k ≥ 0; j = m − 1 | critical m = 1..k−1 ↔ j = 0..k−2, the supplier's 0 ≤ j ≤ (weight − 2) | same range | R01 |
| PS.1.1 Dedekind comparison against AnalyticNumberTheoryPartI §2.3a | ω = 1 | Λ_H(1,·) converges absolutely on Re s > 1; poles at 0 and 1 | states what PS.1.1 uses | C03 |

Citations of other roadmaps in the changed sections, each opened at this head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| PS.1.1 | AutomorphicLFunctionsAndLocalFactors §AL.4.2.1 | yes | yes: transport of supplied local parameter comparisons, unramified determinant comparison | |
| PS.1.1 | AnalyticNumberTheoryPartI §2.3a | yes, on main | yes: convergence and continuation of Hecke and Dedekind functions | not in the contracts (C03) |
| PS.1.2 | AutomorphicLFunctionsAndLocalFactors AL.1.2.4, AL.1.4.2 | yes | yes: archimedean local theory; canonical Γ_ℝ, Γ_ℂ factors | no sign (N01) |
| PS.1.3 | AutomorphicLFunctionsAndLocalFactors AL.1.2.4, AL.1.4.2 | yes | poles in AL.1.2.4, not AL.1.4.2 | C01 |
| PS.1.5 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1, AL.5.1.1, AL.5.1.2 | yes | yes: local ε and γ; E_S and L^S = E_S·L; leading term | |
| PS.1.6 | AutomorphicLFunctionsAndLocalFactors §§AL.5.1.1, AL.5.1.2; §AL.5.2.1 in the text | yes | yes; §AL.5.2.1 is the newform-over-ℚ dictionary | §AL.5.2.1 not on Needs (R01) |
| PS.1.7 | AutomorphicLFunctionsAndLocalFactors AL.1.3.1, AL.1.6.1; §AL.1.3.2 in the text | yes | ε, γ, global ε product: yes; "Hecke functional equation": no (C02) | §AL.1.3.2 not on Needs (R01) |
| PS.4.3 | AutomorphicLFunctionsAndLocalFactors §§AL.5.1.1, AL.5.1.2 | yes | yes | |
| PS.6.6 | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2; §AL.4.2.4 in the text | yes | yes: local factor, unfolding, continuation (entire for n ≠ m), functional equation, for unitary cuspidal inputs over a number field; centre shift | §AL.4.2.4 not on Needs (R01) |
| PS.7.2 | AutomorphicLFunctionsAndLocalFactors §AL.5.1.2 | yes | yes: orders add, leading coefficients multiply | |
| PS.1.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes, on main | yes: the shared raw compatible-system carrier and its operations, any number field, rank n ≥ 1 | citation untouched by the change |
| PS.1.1 | AutomorphicGaloisRepresentationsPartII AG2.P, "Arbitrary-rank compatible data and operations" | yes, on main, as §AG2.P.4 | yes: `Weak`, and `Strict` with a common Frobenius-semisimple parameter at every finite place | untouched; cited by layer and title |
| PS.1.1 | PotentialModularityAndCompatibleSystems §§1.6–1.7, 1.15 | yes, on main | yes: away-coefficient strictness (1.6); rank-zero family with L-factor 1 (1.7); partial and full Euler products, convergence on Re s > 1 + w/2 (1.15) | untouched |
| PS.1.1 | ArithmeticGaloisRepresentations §§2.4–2.6, §3.3 | yes, on main | yes: Weil–Deligne adapter, local factors, monodromy filtration and purity, Weil–Deligne and global conductors | untouched |
| PS.1.1 | SmoothRepresentationsOfLocalGroups SR.5.2 | yes, on main | yes: Frobenius semisimplification on the raw Weil–Deligne fields, retaining N | untouched |
| PS.1.2 | PotentialModularityAndCompatibleSystems §1.15 | yes, on main | yes: Γ_ℝ, Γ_ℂ factors at real and complex places, the completed function, the quotients read as meromorphic expressions | untouched |
| PS.1.5 | DirichletPadicLFunctions Layer 0 | yes, on main | yes: complex special values through the normalized Mellin continuation, values at non-positive integers | untouched |
| PS.1.5 | MotivesAndAlgebraicCycles Layer 1, §6.10 and §§2.1–2.8 | yes, on main | yes: Chow motives as a Karoubi envelope (projectors); Artin motives and finite Galois representations; Betti, de Rham and étale realizations with comparisons | untouched |
| PS.1.6 | EllipticIntegrals Milestones 1 and 3 | yes, on main | yes: the Legendre integrals of the first and second kind; Legendre's relation | untouched |
| PS.1.6 | ModularSymbolsPadicLFunctions §§1.1–1.2 | yes, at this head and on main | yes: signed period lines and periods; twisted Mellin formula and algebraicity of critical values | untouched |
| PS.1.6 | MotivesAndAlgebraicCycles Layer 1 and §§2.1–2.8 | yes, on main | yes: projectors and realizations, as for PS.1.5 | untouched |
| PS.1.6 | ModularCurvesPartII §§14.1–14.4a and §§16.1–16.4 | yes, on main | yes: weight coefficient systems and parabolic cohomology; the quotient A_f for N ≥ 5, its Tate module and differentials | untouched |
| PS.1.6 | AlgebraicModularFormsAndSerreWeights §6.1 | yes, on main | yes: the rank-two cohomological summand with its filtered de Rham comparison, weight k ≥ 2 | untouched |
| PS.1.6 | WeightsInEtaleCohomology §§5.2, 5.5 | yes, on main | yes: the compactification W_r and the Scholl projector, r = k − 2 ≥ 1 | untouched |
| PS.1.6 | ModularForms Layer 8 | yes, on main | yes: characteristic-zero arithmetic forms and their analytic comparison (8.0) | untouched; a whole layer is cited |
| PS.1.7 | ArithmeticGaloisRepresentations §3.3 | yes, on main | yes: the Weil–Deligne conductor exponent a(r, N) and the global conductor | untouched |
| PS.4.3 | SelmerIwasawaCohomology Layer 2 and §4.9 | yes, on main | yes: Selmer structures and local conditions; the Bloch–Kato condition H¹_f on T, V and V/T | untouched |
| PS.4.3 | EllipticCurves Layer 4 | yes, on main | yes: reduction types over local fields and the Tamagawa numbers c_p by Kodaira type | untouched |
| PS.6.6 | SelmerIwasawaCohomology Layer 2 and Layer 4 | yes, on main | yes: Selmer structures; finite (Bloch–Kato) conditions and their arithmetic applications | untouched |
| PS.6.6 | AutomorphicGaloisRepresentationsPartII AG2.5–AG2.6 | yes, on main | yes: local comparison with purity (AG2.5); the compatible system attached to π (AG2.6) | untouched; whole layers are cited |

- Downstream use: not repeated (a review of a change; no statement, target or Lean declaration changed).
- Supplier sections opened at this head: 15 of AutomorphicLFunctionsAndLocalFactors (AL.1.2.4, AL.1.3.1, AL.1.3.2, AL.1.4.2, AL.1.6.1, AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2, AL.4.2.1, AL.4.2.4, AL.5.1.1, AL.5.1.2, AL.5.2.1, and AL.5.3.1 for C03) and AnalyticNumberTheoryPartI §2.3a on main; the sections of the 15 other roadmaps that the changed sections cite in untouched text (the last 20 rows of the table above) were opened at this head and found unchanged from main.
- Cross-roadmap citations resolved: 75 occurrences of AutomorphicLFunctionsAndLocalFactors sections and 1 of AnalyticNumberTheoryPartI, all read by the citation reader as supplier sections, none dropped.
- Record: 10 layers at the merge base, 10 at the head; no layer, item or id removed or retitled; one supplier-contract heading reworded (the list of AL sections), no anchor cited elsewhere.
- Dependency check: `depcheck: 52 roadmaps, 211 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, the targeted build of the `Suggested.lean` module included; `Suggested.lean` is unchanged, so no elaboration was rerun and no one-tactic probe made.
- Source locators checked: 0; the change alters no source locator. The seeded sample (“Fixed-fibre projective map”, “Residue coordinates and the small prime”, lines 1755 and 1768) lies in untouched text the change does not affect.
- `metadata.toml`: `topic = "math.NT"`, `core = true`, unchanged. No file outside the pull request's own roadmap folders is changed.

Overlap check: read NoncommutativeAndEquivariantIwasawa, BorelRegulators, KatoEulerSystems (the lists by results and headings are empty); the change adds no object, so nothing shared arises from it; ownership against open pull requests otherwise not rechecked.

Source independence: changed passages only: 28 changed lines compared, all of them section citations and their glosses, with 0 sources (no source wording or locator is touched), none shared; largest share Deligne, about 26 of the README's locators, not recounted; arrangement not compared (no layer added, removed or reordered).

Research link: Deligne's conjecture on critical values (Deligne 1979), the Bloch–Kato and Burns–Flach Tamagawa number conjectures (1990, 2001) and the Beilinson–Bloch–Kato prediction for Rankin–Selberg motives (Liu–Tian–Xiao–Zhang–Zhu 2022), stated as predicates with proved cases; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources as the README's references give them, venues not re-verified here: Deligne, Proc. Sympos. Pure Math. 33 (1979); Burns–Flach, Documenta Math. 6 (2001); Liu–Tian–Xiao–Zhang–Zhu, Invent. Math. 228 (2022).

## Not verifiable

- The seeded sample was not checked against its sources: both targets lie in untouched text that the change does not affect.
- Which section of Layer PS.7 was meant to use AL.1.4.2 (C03): no section cites it, so its use could not be compared.

## Source issues

- none

## For the human reviewers

- none
