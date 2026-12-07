# Review of AutomorphicGaloisRepresentations (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `ffd6ddd`. The change replaces the citation “PadicPeriodRings §§4.1–4.3” by “PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4” in the *Needs:* lines of §0.4 and §0.5 and in the supplier contract “Period and geometric comparison suppliers”; each of the sixteen new section ids exists in the PadicPeriodRings README of this pull request and carries what the three passages take from it. No finding, no small correction and no format note. One question of ownership in untouched text is left for a human, as before.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.4 *Needs:* line, PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | trivial line `Y=1,Q=1`; truncation `B_dR^+/t^k` | §0.4 Check: period 1; PadicPeriodRings §7.4 Check: `D_cris(ℚ_p)=K₀`, comparison the identity. `B_dR^+`, `t`, `Filⁱ=tⁱB_dR^+` are §§3.1–3.3; `φ` on `B_cris` §5.1 | resolves, consistent | none |
| §0.5 *Needs:* line, same ranges | `T=ℤ_p(−1)`; `T=ℤ_p` | §0.5: `φ(πe)=q·πe`, `q=((1+π)^p−1)/π≡p mod π`, jump 1. PadicPeriodRings §7.3 Check: `ℚ_p(1)` has period `t⁻¹`, `φ=p⁻¹`, jump −1; dual twist gives `t`, `φ=p`, jump +1 | resolves, same sign convention | none |
| Supplier contract “period rings, topologies, actions, invariant functors and dimension predicates” | each of the five nouns against a section | rings: §§3.1, 5.1–5.5; topologies: §§3.2, 5.6; actions: §§3.1, 5.1, 5.5; invariant functors: §§6.1–6.3; dimension-equality predicates: §§7.2–7.3 | each noun has a provider | none |
| Old ids against new | main's §4.1 (carriers), §4.2 (functors), §4.3 (fixed fields, regularity) | §4.1 → §§3.1–3.3, 5.1–5.6; §4.2 → §§6.1–6.3; §4.3 → §§7.1–7.4; main's §3 (principal envelope, now Layer 4) was not cited before and is not cited now | same scope cited | none |
| `fixedSquarefreeForm_ordinary_density_one` (§7.7), untouched | elaborated type | `∀ {N} [NeZero N] (f : Newform N 2), Squarefree N → f.χ = 1 → HasNaturalDensity (ordinaryGoodPrimes f) 1`; file identical to `main`'s | unchanged | none |

- Previous review's R01 (the nebentypus written `ε` in §5.1): repaired. The three lines now read “The subcharacter is `ψχ_p^{k−1}` times the inverse quotient character”, “The two characters multiply to `ψχ_p^{k−1}`” and “the algebraic factor is `τ₁(u)⁻¹`. For `τ₁(u)=1+p` and `ν(u)=1`”.
- Cross-roadmap citations resolved: 16 section ids of PadicPeriodRings (3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4) opened at this pull request's head, in three citing passages; the README has no other citation of PadicPeriodRings. `Suggested.lean` does not name it.
- Source locators: none in the changed lines; none of the fifteen sampled targets lies in a changed or affected passage, so none was reopened this round.
- Record: 8 layers at the merge base, 8 at the head; no heading or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings is on `main` and earlier in the merge order.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: exit 0, the only warning `declaration uses sorry` (line 89). The padding probe was not repeated: the Lean file is unchanged from `main`.
- Other open pull requests that change this README (#4355, #4396, #4628, #4629): each leaves the three lines as on `main`; a three-way merge of this README with each head has no conflict. Their conflicts with this pull request lie in other folders.
- Pull request text: the description's “updates the affected citations across the roadmaps” covers the whole change to this folder; no sentence is contradicted by this folder's head.
- Downstream use: not repeated (a review of a change; no statement, hypothesis or interface of this roadmap changed).

Overlap check: read QuaternionicModularForms, PadicFamilies, SerreWeightAndLevelOptimisation (all on main); the changed lines share no object with them. Period rings and their invariant functors: PadicPeriodRings (cited, not restated). In untouched text, analytic and overconvergent quaternionic forms, the compact controlling operator, Fredholm theory and theta classicality are stated both in §§0.2a–0.2f here and in QuaternionicModularForms Layers 1–5 (see the last section); the general eigenvariety machine is PadicFamilies Layer 2a, of which §0.3 here is the quaternionic instance; level lowering used by §§6.5 and 7.6 is SerreWeightAndLevelOptimisation §§2.10, 2.13, 4.7–4.8.

Source independence: changed passages only: 3 passages compared (the two *Needs:* lines and the supplier-contract sentence), which contain section numbers of another roadmap and no source wording, with 0 sources; none shared. The arrangement was not compared: the diff adds, removes and reorders no layer.

Research link: Galois representations of Hilbert modular forms and their local properties: Deligne–Serre 1974 (weight one), Carayol 1986 (existence, compatibility away from ℓ), Scholl 1990 (motives), Saito 1997 and Kisin 2008 (compatibility at ℓ), Skinner's Documenta note (remaining cases by p-adic families); from the README's summary and sources.

## Not verifiable

- none in the changed passages. The texts earlier rounds could not read (Jacobs's thesis for §§0.2a and 0.2d; the printed page of Skinner's Annals article for §§7.6–7.7; Saito 1997, recorded as uncertified) concern untouched text and were not reopened.

## Source issues

- none

## For the human reviewers

- Ownership, untouched text: README §§0.2a–0.2f here and QuaternionicModularForms Layers 1–5 (on main; its scope section claims them, and its consumer list names §0.3 here) state the same analytic quaternionic forms, compact operator and classicality. This pull request changes neither.
