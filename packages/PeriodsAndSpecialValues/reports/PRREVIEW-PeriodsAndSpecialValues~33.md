# Review of PeriodsAndSpecialValues (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `c72263e`. The previous review had no finding; its four small corrections are all repaired at this head: the two glosses now name what the cited sections state, the Dependencies lists of Layers PS.1 and PS.7 and the Scope list agree with the sections' own citations, and the description names the new supplier. The repairs introduce no new problem, so the folder is accepted with no small correction and no format note. Nothing is left for a human to decide.

## Previous findings

The previous report had no finding (R); its small corrections are accounted for here.

- C01 — repaired: PS.1.7 `*Needs:*` (line 429) and the contract paragraph (line 2538) now read "the contragredient identity and the global epsilon product"; §AL.1.3.1 states `ε(s, ω, ψ)ε(1 − s, ω⁻¹, ψ) = ω(−1)`, §AL.1.6.1 the product.
- C02 — repaired: line 2538 "the complex period and character dictionary for a newform over ℚ"; line 404 "finite Euler corrections, leading terms and the complex period and character dictionary".
- C03 — repaired: line 465 drops §§AL.3.2.3, AL.3.5.3, AL.3.6.1, AL.3.6.2, AL.4.2.4 and adds "AnalyticNumberTheoryPartI §2.3a (completed Hecke L-functions)"; line 2438 adds it too; line 1311 now cites "§AL.5.1.2" only.
- C04 — repaired: the description says "Use `AnalyticNumberTheoryPartI` §2.3a for the completed Hecke L-function in `PeriodsAndSpecialValues` §PS.1.1."

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| PS.1.7 epsilon conventions against the new gloss (§§AL.1.3.1, AL.1.6.1) | ω trivial; ω odd quadratic at one place; a global Hecke character | local product ε(s)ε(1−s) = ω(−1): 1, then −1; globally ∏_v ω_v(−1) = ω(−1 ∈ k^×) = 1, and (\|d\|N)^(1/2−s)·(\|d\|N)^(s−1/2) = 1 | the gloss names exactly the two identities used; consistent with the Check ε(R)ε(R^∨) = N in Serre's normalisation | none |
| PS.1.6 setting against §AL.5.2.1 as now glossed | README weight k = supplier weight + 2; k = 2, 4 | supplier range 0 ≤ j ≤ k − 2 at s = j + 1: k = 2 gives s = 1 only; k = 4 gives s = 1, 2, 3 = the critical integers 1..k−1 | same critical range; §AL.5.2.1 is the period and character dictionary, as glossed | none |
| Dependencies of Layer PS.1 against its sections' `*Needs:*` lines | each of the 9 listed AL sections and §2.3a | AL.1.2.4, AL.1.4.2: PS.1.2, PS.1.3; AL.1.3.1: PS.1.5, PS.1.7; AL.1.3.2, AL.1.6.1: PS.1.7; AL.4.2.1, §2.3a: PS.1.1; AL.5.1.1, AL.5.1.2: PS.1.5, PS.1.6; AL.5.2.1: PS.1.6 | every listed section is cited by a section of PS.1; none of the five removed ones is | none |
| Dependencies of Layer PS.7 | AL sections cited in lines 1193–1311 | only §AL.5.1.2 (PS.7.2, line 1257) | list equals the citations | none |

The rows of the earlier reviews for untouched statements stand as in the previous review, of `c72263e`.

Citations of other roadmaps in the passages changed since `c72263e`, each opened at this head:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| PS.1.6 | AutomorphicLFunctionsAndLocalFactors §§AL.5.1.1, AL.5.1.2 and AL.5.2.1 | yes | yes: finite Euler corrections; leading term; newform over ℚ with periods Ω⁺, Ω⁻ and character convention | gloss now covers all three |
| PS.1.6 | EllipticIntegrals Milestones 1 and 3; ModularSymbolsPadicLFunctions §§1.1–1.2; MotivesAndAlgebraicCycles Layer 1, §§2.1–2.8; ModularCurvesPartII §§14.1–14.4a, 16.1–16.4; AlgebraicModularFormsAndSerreWeights §6.1; WeightsInEtaleCohomology §§5.2, 5.5; ModularForms Layer 8 | yes | yes | untouched part of the line; as resolved in the previous review, and by the section check at this head |
| PS.1.7 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.2 and AL.1.6.1 | yes | yes: ε and γ, the contragredient identity; change of measure; the global product ε(s, ω) = ∏_v ε_v | gloss now matches |
| PS.1.7 | ArithmeticGaloisRepresentations §3.3 | yes, on main | yes | untouched |
| Layer PS.1 Dependencies, Scope list | AnalyticNumberTheoryPartI §2.3a | yes, on main ("2.3a Hecke continuation and functional equation") | yes: the completed Hecke L-function used in PS.1.1 | added to both lists |
| Layer PS.7 Dependencies | AutomorphicLFunctionsAndLocalFactors §AL.5.1.2 | yes | yes: leading term of a finite Euler correction | §AL.1.4.2 dropped; no section of PS.7 cited it |

- Supplier sections opened at this head: 9 headings of AutomorphicLFunctionsAndLocalFactors (AL.1.2.4, AL.1.3.1, AL.1.3.2, AL.1.4.2, AL.1.6.1, AL.4.2.1, AL.5.1.1, AL.5.1.2, AL.5.2.1) and AnalyticNumberTheoryPartI §2.3a on main. That supplier's README changed by 6 lines since `c72263e`: the Dependencies of Layer AL.4 and the `*Needs:*` line of §AL.5.2.2; no section this roadmap cites changed.
- Record: 10 layers at the merge base, 10 at the head; no layer, item or id removed or retitled. `Suggested.lean` is identical to the base.
- Dependency check: `depcheck: 66 roadmaps, 268 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed. Elaboration of `Suggested.lean` run at this head: exit 0, `sorry` the only warning. No one-tactic probe: no Lean statement changed.
- Source locators checked: 0; the change alters no source locator.
- `metadata.toml`: `topic = "math.NT"`, `core = true`, unchanged.
- The pull request's text against this head: the sentences about this folder (the supplier §2.3a for PS.1.1; this pull request before the other open one that edits this README) hold; no removed section, declaration or dropped supplier is left unstated.
- Filed text: none found.

Overlap check: read NoncommutativeAndEquivariantIwasawa, BorelRegulators, KatoEulerSystems (the list by results and headings is empty); the change adds no object, so nothing shared arises from it. One other open pull request (#4629) changes this README; the description states the order (this one first).

Source independence: changed passages only: 6 changed lines compared, all of them section citations, their glosses and one contract sentence, with 0 sources (no source wording or locator is touched), none shared; largest share Deligne, about 26 of the README's locators, not recounted; arrangement not compared (no layer added, removed or reordered).

Research link: Deligne's conjecture on critical values (Deligne 1979), the Bloch–Kato and Burns–Flach Tamagawa number conjectures (1990, 2001) and the Beilinson–Bloch–Kato prediction for Rankin–Selberg motives (Liu–Tian–Xiao–Zhang–Zhu 2022), stated as predicates with proved cases; from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources as the README's references give them, venues not re-verified here: Deligne, Proc. Sympos. Pure Math. 33 (1979); Burns–Flach, Documenta Math. 6 (2001); Liu–Tian–Xiao–Zhang–Zhu, Invent. Math. 228 (2022).

## Filed text

Filed text: none found.

## Not verifiable

- The seeded sample (“Fixed-fibre projective map”, “Residue coordinates and the small prime”) was not checked against its sources: both targets lie in text the change does not touch or affect.
- The fingerprint changes: no fingerprint report could be made for this head, because the head conflicts with the branch it merges into (in the READMEs of AutomorphicGaloisRepresentations and ModularSymbolsPadicLFunctions, not in this folder), so the kinds the pull request's record gives were not checked.

## Source issues

- none

## For the human reviewers

- none
