# Review of PadicFamilies (pull request #5277 at 3d2f4bb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `5eb64da`: accepted, with no finding. The third bullet of §5.15 now states the tame-level fact as a remark, as the previous review offered, and the two re-pointed citations (ModularForms §8.2, AlgebraicModularFormsAndSerreWeights Layer 5) resolve to sections that state what is used; the description's sentences on NoncommutativeAndEquivariantIwasawa §F.9 are true at this head. One small correction (the closing paragraph of §5.15 still speaks of a "condition"), no format note, none blocking. The licence question of the previous review is left for the human reviewers.

## C01 — The closing paragraph of §5.15 still calls the tame-level fact "the condition", and the bullet no longer states one

A reader of "In §5.12 the condition on the prime-to-`p` conductor excludes tame oldforms, as `cond(χ) = 𝔫` does there" (README line 2925) looks in the third bullet for a condition and finds a parenthetical remark: the bullet now reads "(the tame level `𝔫` being the prime-to-`p` part of the conductor of `χ`, so that there are no tame oldforms)" (line 2922). The sentence is true, and it now says the same thing twice. It could read "In §5.12 there are no tame oldforms because `𝔫` is the prime-to-`p` part of the conductor, as `cond(χ) = 𝔫` gives there", or be dropped, the bullet carrying the point.

## Previous findings

- The previous review, of `5eb64da`, raised no finding (no R-numbered point).
- Its C01 (the reducedness condition of the third bullet of §5.15 restricts nothing) — repaired: "(the tame level `𝔫` being the prime-to-`p` part of the conductor of `χ`, so that there are no tame oldforms)". The closing paragraph was not adjusted: C01 above.
- Its C02 (the description on NoncommutativeAndEquivariantIwasawa §§F.7, F.8, F.10 and the PadicFamilies row) — repaired: at this head that README has §F.9 after §F.5 and no §F.7, §F.8 or §F.10, §F.9 needs "§F.5; IntegralIwasawaTheory §§6.3, 9.3", so "§F.9 follows §F.5 with §§F.7 and F.8 unused" is true; the bullet on sections "this head does not have" is gone; the PadicFamilies row names OrdinaryAutomorphicFormsAndModularityLifting §6.16; the table's units sum to the stated 35 in 16 roadmaps.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.15 bullet 3, the remark on the tame level | `χ` of conductor `𝔫𝔣_p`; `F = ℚ`, `p = 2`, `χ = χ₋₇`; `p = 3`, `χ = ω⁻¹` | prime-to-`p` conductor: `7 = 𝔫`, `𝔣_2 = 1`, level `lcm(1,4)·7 = 28`; for `ω⁻¹`: `𝔫 = 1`, level 3. A form old at `𝔩 ∣ 𝔫` needs a character of tame conductor dividing `𝔫/𝔩`; `χ` has tame conductor exactly `𝔫` | remark true for every family of §5.15; no oldforms at `𝔩 ∣ 𝔫` | none |
| §5.15 closing paragraph against bullet 3 | the same data | bullet: remark; closing sentence: "the condition … excludes tame oldforms" | true, but names a condition the bullet no longer has | C01 |
| §5.15 data against NoncommutativeAndEquivariantIwasawa §F.9 at this head | odd `p`, `𝔣_p = 1`; `p = 2` | `u` generates `1+2pℤ_p = 1+pℤ_p` for odd `p`; `𝔠_2 = 4`; level `𝔫·lcm(𝔣_p,𝔠_p)`, character `χω^{1−k}` on both sides; `T_𝔩` (`𝔩 ∤ 𝔫p`), `U_𝔮` (`𝔮 ∣ 𝔫p`), `e`, control `k ≥ 2`, pairings, `C`, freeness | §F.9 still supplies each object §5.15 names | none |
| Layer 0 Dependencies, ModularForms "Layer 4 and §8.2" | ModularForms at this head | Layer 4 "primitive associates"; §8.2 "Galois stability and rational Hecke algebras"; its table maps the former Layer 8G to §8.2 | same content, cited by the id the heading carries | none |
| Layer 0 Dependencies, "IntegralIwasawaTheory §§5.0 and 6.3" | IntegralIwasawaTheory at this head | §5.0 "The canonical Kubota–Leopoldt object"; §6.3 "Deligne–Ribet and Kubota–Leopoldt on the same arithmetic action" | the roadmap's name now precedes the sign; sections exist | none |
| §1.8 needs line, AlgebraicModularFormsAndSerreWeights "Layer 5 (eigenvalue lifting)" | that README at this head | "Layer 5: Deligne–Serre eigenvalue lifting", with §5.10 of that title; its scope section says R15.5 names Layer 5 | same layer under its heading's id | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `5eb64da`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.15 | NoncommutativeAndEquivariantIwasawa §F.9 | yes, at this head | yes: the families at level `𝔫·lcm(𝔣_p,𝔠_p)`, `T_𝔩`, `U_𝔮`, `e`, control, `T̃→T`, the pairings, `C`, finite freeness | §F.9's needs line is now §F.5 and IntegralIwasawaTheory §§6.3, 9.3, all present |
| Layer 0 Dependencies | IntegralIwasawaTheory §§5.0, 6.3, 9.0 | yes | yes: the canonical Kubota–Leopoldt object, its comparison with Deligne–Ribet, the rational ordinary towers | supplier 31 of the merge order, before PadicFamilies (184) |
| Layer 0 Dependencies | ModularForms Layer 4 and §8.2 | yes, on `main` | yes: primitive associates and eigenforms; Galois stability and Hecke algebras | re-pointed from "Layers 4 and 8G" |
| 1.8a | SerreWeightAndLevelOptimisation §§2.13, 3.1, 3.5–3.7 and Layer 4 | yes, on `main` | yes: §2.13 a modular witness of prime-to-`ℓ` level exactly `N(ρ)` for odd `ℓ`, no prescribed nebentypus at `ℓ=3`; §3.1 the ordinary local form with its extension; §§3.5–3.7 companions and weight optimisation; Layer 4 removal of coefficient-prime level | supplier 178 of the merge order, before PadicFamilies (184); citation unchanged by the diff |
| 1.8a | AlgebraicModularFormsAndSerreWeights Layer 5 | yes, on `main` | yes: Deligne–Serre eigenvalue lifting (§5.10 there) | supplier 108 of the merge order; re-pointed from "R15.5" |
| 1.8a | ModularForms Layer 4 | yes, on `main` | yes: primitive associates and the conductor of an eigenform (§4.1 there) | citation unchanged by the diff |

- Source locators checked against the text: none this round; the change adds or alters no locator. The seeded sample falls in no changed passage (§5.11, which §5.15 cites, was checked by the previous review against Dasgupta–Kakde–Ventullo §3.3).
- Library declarations opened: none; the change touches no Lean statement and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 6 rows above, each at this head.
- Record kept: against the merge base the folder changes by 21 lines, one heading added (§5.15), none removed or retitled, no layer id changed.
- Dependency check: `depcheck: 35 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else.
- Changes outside the folder: only the roadmap folders the pull request owns (24 folders in the diff against `main`); the other files that differ from `5eb64da` come from `main`, merged into the branch.
- Overlaps: the pull requests that also change this README (#3027, #5417) merge cleanly with this one; #5337 conflicts in two other folders, which the description names; no id this README cites is dropped by an open pull request, and this pull request drops none.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations; nothing shared (OrdinaryAutomorphicFormsAndModularityLifting §§6.15–6.16 consume §§5.10–5.13 and §5.15, which PadicFamilies owns).

Source independence: 1 passage compared with 1 source (changed passages only: the reworded bullet of §5.15 against DKV §4, arXiv v1), nothing shared beyond the forced list of generators; largest share of linked citations Hida, 37; contents not compared (no layer added, removed or reordered).

Research link: §5.15 extends to `p = 2` and to characters ramified above `p` the Hilbert Hida families and Eisenstein localization that Dasgupta–Kakde–Ventullo (2018) use for the Gross–Stark conjecture; the other layers rest on Hida (1986, 1988), Emerton–Pollack–Weston (2006) and Kings–Loeffler–Zerbes (2017). From the README's citations, with DKV read.

## Not verifiable

- The Annals text of Dasgupta–Kakde–Ventullo that §5.15 cites was not read (arXiv v1 was, by the previous review); the journal's equation numbers (50)–(51) and p. 857 were not seen.
- The pull request's branch has moved past `3d2f4bb` since this head was taken; this review reads `3d2f4bb` only.

## Source issues

- none

## For the human reviewers

- Licence: the README cites Dasgupta–Kakde–Ventullo through the Annals' free PDF on annals.math.princeton.edu (README line 3113), a host this review could not classify; the arXiv v1 text (1605.08169v1) was read instead.
