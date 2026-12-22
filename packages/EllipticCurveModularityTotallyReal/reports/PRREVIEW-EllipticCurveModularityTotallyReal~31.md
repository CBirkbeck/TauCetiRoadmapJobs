# Review of EllipticCurveModularityTotallyReal (pull request #4629 at 8a065db)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `3f88161`. The change re-points five citations of AutomorphicGaloisRepresentationsPartII from its layers AG2.0 and AG2.P to the sections §AG2.0.8, §AG2.P.4 and §AG2.P.5; each cited section exists on `main` and states what the citing passage uses, and the previous review's one finding (§4.1's *Needs:* paragraph lost its second citation) is repaired. Accepted, with no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- R01 — repaired: §4.1's *Needs:* paragraph now reads "AutomorphicGaloisRepresentationsPartII §AG2.0.8 `IsAttached` and AutomorphicGaloisRepresentationsPartII §AG2.P.5" (lines 1051–1052). Run on the paragraph, `read_citations` of `.github/scripts/gen_umbrella.py` returns six citations: PotentialAutomorphyInfrastructure §2.3, AutomorphicGaloisRepresentationsPartII §AG2.0.8 and §AG2.P.5, AutomorphicGaloisRepresentations §3.10, GL2AutomorphicRepresentationsAndTransfer R16.6.3 and R16.6.4.
- C01 — repaired: the branch has merged `main`. §1.1 carries its *In Tau Ceti:* record, `Suggested.lean` has one declaration (`three_five_switch`) and no longer restates the real-cyclotomic result, and the README has no `gap:` token and no line number of a text extraction.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.1 *Needs:* as the tools read it | head | six citations, with §AG2.0.8 and §AG2.P.5 both read (base: AG2.0 only) | edge recorded | none |
| §4.1: non-CM E over totally real K is modular | S₃ descent Check; LeHung26 Lemma 5.1 | `disc(x³−4x+1) = 4·64 − 27 = 229 > 0`, not a square: S₃, totally real; Lemma 5.1 assumes `r|G_F` absolutely irreducible and F/K abelian, as §4.1 supplies | holds | none |
| §AG2.P.5 as §4.1 uses it: Hilbert member with geometric polynomial `X² − t_v X + q_v s_v` | 11a1 at 3 | `a₃ = −1`, trivial central character: `X² + X + 3`, that of geometric Frobenius on H¹(E); the dual gives `X² + X/3 + 1/3`, so a dualised convention is detected | agrees | none |
| §1.4: `W_θ` satisfies the weak predicate of §AG2.P.4 | rank 2 over L; constant term; complex conjugation | §AG2.P.4 takes any number field and rank `n ≥ 1`, requires nonzero constant terms: `q_v ≠ 0`; `det = ε_ℓ⁻¹`, `ε_ℓ⁻¹(c) = −1`: odd | holds | none |
| Conventions, **Modular**: `IsAttached` of §AG2.0.8 | semisimple r; non-semisimple r | §AG2.0.8 defines `IsAttached` for continuous semisimple r and gives uniqueness only then; the convention restricts to semisimple r | agrees | none |
| `three_five_switch` (`Suggested.lean`) | elaborated type | binders `[Field K] [NumberField K] [DecidableEq (AlgebraicClosure K)] (W) [W.IsElliptic]`; no section binder lost; untouched by the change | elaborates | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions **Modular** | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes: `IsAttached(ι, r, π)` for continuous semisimple r and regular algebraic cuspidal π | re-pointed by this pull request |
| 1.4 | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes: `Weak` on the carrier of SmallRamificationAndAbelianVarietyBaseCases §5.0d, any number field, rank ≥ 1 | re-pointed by this pull request |
| 1.4 | EtaleCohomologyFoundations §0.11; EllipticCurveModularityImaginaryQuadratic §4.1; FaltingsFinitenessAndIsogenyTheorems R28.4; AbelianSchemesAndArithmeticModuli A4.1 and A6.11; NeronModelsAndSemistableAbelianVarieties §§5.1 and 5.3; SmallRamificationAndAbelianVarietyBaseCases §5.0d; ArithmeticGaloisRepresentations §4.1 | yes | yes | untouched; resolved by the section check |
| Layer 1 Dependencies | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes | yes | re-pointed by this pull request |
| 4.1 | AutomorphicGaloisRepresentationsPartII §AG2.0.8 | yes | yes | re-pointed by this pull request |
| 4.1 | AutomorphicGaloisRepresentationsPartII §AG2.P.5 | yes | yes: the Hilbert member normalised by `X² − t_v X + q_v s_v`, with the weight conversion of GL2AutomorphicRepresentationsAndTransfer §§R16.6.3–R16.6.4 | re-pointed by this pull request |
| 4.1 | PotentialAutomorphyInfrastructure §2.3; AutomorphicGaloisRepresentations §3.10; GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4 | yes | yes | untouched; resolved by the section check |

- Filed text: none found.
- Source locators checked against the text: 4, in the two sampled sections the change touches. LeHung26 Lemma 3.2, printed p. 6 (LeHung26 line 241), and OpenAI26 Proposition 5.1, p. 12 (OpenAI26 line 480), for §1.4; LeHung26 §3.4, p. 7 (line 263), and Lemma 5.1, p. 9 (line 357), for §4.1. No locator changed; the other sampled targets lie in untouched text the change does not affect.
- Cross-roadmap citations opened on `main` and at the head: AutomorphicGaloisRepresentationsPartII §§AG2.0.8, AG2.P.4 and AG2.P.5, whose headings are the same in both; this pull request does not change that folder.
- Record: the README at the merge base and the head have the same four layers and the same headings; no layer, item or Lean declaration is removed or added.
- Pull request text: the title and the sentence on this roadmap match the head: it names §§AG2.0.8, AG2.P.4 and AG2.P.5, the last in §4.1's *Needs:* paragraph, and the other citations of the layers AG2.0 and AG2.P stay layer citations (for example in §§2.4, 4.2 and 4.3 and in Layer 4's Dependencies).
- Automatic checks: all passed. Dependency check: `depcheck: 77 roadmaps, 288 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 3f881611a266`. Elaboration: one `declaration uses sorry` warning (line 66), nothing else.
- Downstream use: not repeated; the change alters no statement, and §4.4's clauses stand as on `main`.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularity and EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared. EllipticCurveModularityImaginaryQuadratic owns the character systems imported here. No id cited here is dropped by an open pull request, and the two other open pull requests that touch this pull request's files have no conflict in this README.

Source independence: changed passages only; the 7 changed lines are citations of another roadmap and hold no prose from a source, so 0 passages were compared; largest share LeHung26, 17 of 44 linked locators; contents not compared, as no layer is added, removed or reordered.

Research link: §4.4 is Le Hung's theorem (2026, Theorem 1.1) that elliptic curves over totally real fields are modular, extending Freitas–Le Hung–Siksek (2015, real quadratic fields) and Breuil–Conrad–Diamond–Taylor (2001, ℚ); §4.1 is LeHung26 §3.4 with Lemma 5.1. Rests on the README overview and LeHung26 pp. 6, 7 and 9.

Scope: mainstream mathematics — the change adds no section, target or source (five citations re-pointed); the headline rests on LeHung26 (2026 discussion draft) with refereed FLHS15 (Invent. Math. 201, 2015, per LeHung26's references), Kisin09 (Ann. of Math. 170, 2009, publisher's copy) and BCDT01 (J. Amer. Math. Soc. 14, 2001, per FLHS15's references).

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint changes: no fingerprint report could be made for this head, so the kinds given in the pull request's record file were not checked.

## Source issues

- none

## For the human reviewers

- none
