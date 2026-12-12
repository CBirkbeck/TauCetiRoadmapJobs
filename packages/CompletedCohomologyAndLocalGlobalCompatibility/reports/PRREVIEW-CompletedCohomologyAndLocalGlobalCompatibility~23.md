# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5277 at 21ea728)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `010f360`, with the title and description read against this head. The three small corrections of the previous review are repaired: §5.1 now gives the group action on a fixed-central-character specialisation the same sign as §5.14 in all three places, the route of §5.15 names ArithmeticGaloisDuality §D7.5 for local Tate duality (the unit exists there and states what is used), and the description's note on statements taken from sources covers §§5.14–5.15. No finding and no small correction; one carried format note, not blocking. Nothing is left for a human to decide.

## N01 — EP 2.16 is a definition, not a lemma

In §5.13 (the statement, line 2437, and the source line, line 2446), "the rationality Lemmas 2.14–2.17" and "2.14–2.17" include EP Definition 2.16. "Lemmas 2.14, 2.15 and 2.17, with Definition 2.16" would be exact.

## Previous findings

The previous review (of `010f360`) had no finding. Its other remarks:

- C01 — repaired: §5.1 now reads, in the paragraph on the central action, the API bullet and the second Check, "character ξ through `Λ_Z`; the group Z acts on it by `ξ⁻¹` and on its smooth Pontryagin dual by ξ (§5.14)".
- C02 — repaired: the route of §5.15 says "by local Tate duality over the residue field of x (ArithmeticGaloisDuality §D7.5)"; the *Needs* line, the Layer 5 Dependencies and a new supplier-contract subsection name the unit.
- C03 — repaired: the description's note now lists §5.14 (CEGGPS §4.22, Proposition 4.23, Corollary 4.26, as read in BIP Lemma 6.6) and §5.15 (IYE Proposition 5.10, every r̄ and p, with what is part of the target and the duality from §D7.5).
- N01 — not repaired: "the rationality Lemmas 2.14–2.17" stands in §5.13; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §5.1, three repaired sentences, against §5.14 | `n = 1`, `F = ℚ_5`, `x_Z(5) = [2]` | `Λ_Z`-element 5 acts by `[2]`; group element 5 = `Λ_Z`-element `5⁻¹`, so `[2]⁻¹ = [3]` (`2·3 ≡ 1 mod 5`); dual: `f(5⁻¹m) = [2]f(m)` | all three places agree with §5.14(1) and its Check | none |
| §5.1 repaired sentences, reduction mod ϖ | `ξ ≡ ζ̄` | smooth dual has ξ, reducing to `ζ̄`, the finite-level central character; the old `ξ⁻¹` gave `ζ̄⁻¹` | consistent | none |
| §5.15 route: `H²(G_F, ad r_x) = 0` by §D7.5 | `V = ad r_x`, κ = residue field of x (finite over `ℚ_p`); `n = 1` | `V^∨(1) ≅ ad r_x(1)` by the trace form; `H⁰ = Hom_{G_F}(r_x, r_x(1)) = 0` at benign x; `n = 1`: `H⁰(κ(1)) = 0`, so `H²(κ) = 0`, `h¹ = 1 + [F:ℚ_p]` | perfect pairing in degree (2, 0) gives the vanishing; `h¹` equals `dim X^□` minus 0 for `n = 1` | none |
| Supplier-contract sentence for §D7.5 | supplier's unit: κ finite field, finite extension of `ℚ_p`, or local field of characteristic p | README uses the second case only; lattice hypothesis holds for a continuous representation of the compact `G_F` | sentence matches the supplier | none |
| Layer 5 Dependencies, added clause | coefficients | "finite extension of `ℚ_p`": the residue field of a point of `(Spf R^□)^rig` is finite over E | true | none |
| Description at this head | counts and the rows for this folder | table: 1+3+3+2+2+1+1+1+6+1+1+1+1+6+1 = 31 units, 15 suppliers; 23 README and 3 Lean files in the diff; seven corrected sentences = 3 (other suppliers) + 3 (§5.1) + 1 (KatoEulerSystems) | agree | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `010f360`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.15 | ArithmeticGaloisDuality §D7.5 (*Local duality over finite and local coefficient fields*) | yes, a labelled unit inside §D7.5, on main; the pull request does not change that folder | yes: perfect κ-linear pairing `Hⁱ(G_K, V) × H^{2−i}(G_K, V^∨(1)) → κ` for κ finite over `ℚ_p` | cited in the supplier's own form, as its §D7.7 cites units of §D7.5 |
| §5.15 | LocalGaloisDeformationRings §1.18 | yes, at this head | yes: completed local ring at a closed point; power series ring when `H² = 0` | unchanged since the previous review |
| §5.15 | LocalGaloisDeformationRings §3.4 | yes, at this head | yes: deformation ring of fixed type | unchanged |
| §5.1 | this roadmap §5.14 | yes | yes: the sign of the group action and of the dual | internal |
| Layer 5 Dependencies | ArithmeticGaloisDuality §D7.5 | yes | yes | sentence true |

- Source locators checked against the text: none new; the change adds no source locator (the locators of §§5.14–5.15 were checked in the previous review). None of the seeded sample targets lies in the changed passages (§5.1 paragraph and bullets, §5.15 route and *Needs*, two list entries).
- Supplier unit opened: ArithmeticGaloisDuality, the unit *Local duality over finite and local coefficient fields* with its hypotheses and its *Needs* line; identical to main.
- Cross-roadmap citations resolved: 3 (ArithmeticGaloisDuality §D7.5; LocalGaloisDeformationRings §§1.18, 3.4); the Part II citations of §§5.14–5.15 still stand at this head.
- Supplier order: ArithmeticGaloisDuality is on main and earlier in the merge order; it is a new supplier of this roadmap. Its own supplier contracts name one roadmap that mentions this one, PadicLocalLanglandsForGL2Qp, which this roadmap already consumes (§0.5); no new cycle.
- Dependency check: `depcheck: 37 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: no layer or heading removed or retitled against the merge base; headings added in the whole revision: §§5.13–5.15 and two supplier-contract subsections.
- Changes outside the folder: none beyond the 22 other folders the pull request names as its own.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; the change touches no Lean file and the file declares no theorem, so the signature comparison and the one-tactic probe are empty.

Overlap check: the scopes of GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp and HilbertModularVarietiesAndShimuraCurvesPartII were read in the previous review and the change adds no object; nothing shared. Local Tate duality over a finite extension of `ℚ_p` is owned by ArithmeticGaloisDuality and cited, not restated. #4628 and #5337 also change this folder and #5417 merges cleanly; the description gives the order ("whichever merges second is rebased onto the first"). The second §SR.5.4 of #4856 concerns SmoothRepresentationsOfLocalGroups, and the description names it.

Source independence: changed passages only: 5 passages (the three repaired sentences of §5.1, the duality clause of §5.15, the new supplier-contract entry) compared with 2 sources (CEGGPS §4.22, BIP Lemma 6.6) and the supplier's unit; none shared beyond formulas; no new source locator, so no share to report; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016) and Emerton–Paškūnas (2020); §§5.14–5.15 are inputs of Böckle–Iyengar–Paškūnas's density of crystalline points (2023). Rests on the README's summary and on EP §§1–2, BIPD §§3–4.

## Not verifiable

- The part of the description after the generated merge-order blocks was read on the live text only for the paragraph on other open pull requests; its claims about folders other than this one were not checked here.

## Source issues

- **Misprint** in CEGGPS at §4.22, the paragraph before Corollary 4.26, p. 70: the source says Z acts by `ξ⁻¹` on the smooth category and by ξ on the compact one; it should be ξ on the smooth side and `ξ⁻¹` on the compact side for the group action, as its p. 67 implies; affects nothing.
- **Misprint** in EP at Lemmas 2.6 and 2.9, pp. 343–344: the source says that tensoring a capturing family with any finite-dimensional W preserves capture; it should require W ≠ 0, since the zero family captures no nonzero module; affects nothing.

## For the human reviewers

- none
