# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5277 at 010f360)

**Verdict:** accepted

**Summary.** An incremental re-review of the 48 lines changed since `069e2a6`: the new §§5.14 and 5.15 with their list entries. Both statements agree with their sources at the cited locators (CEGGPS §4.22–Corollary 4.26, BIP Lemma 6.6, IYE Propositions 5.9–5.10, BIPD Theorems 3.3 and 4.2), their Checks compute correctly, and the case `p = 2` of §5.15 is named as part of the target, so no finding. Three small corrections (§5.1 still gives the smooth dual the character `ξ⁻¹`, against the new §5.14; the route of §5.15 uses local Tate duality with no supplier named; the description's note on statements taken from sources omits §§5.14–5.15) and one carried format note, none blocking. Nothing is left for a human to decide.

## C01 — §5.1 gives the smooth Pontryagin dual the character `ξ⁻¹`, and the new §5.14 gives it ξ

A reader of §5.1 alone takes the wrong sign, and the two sections now disagree on one object. §5.14 (line 2453) says the group Z acts on `M_∞ ⊗̂_{Λ_Z,x_Z} O` by `ξ⁻¹` "and on its smooth Pontryagin dual by ξ". §5.1 says "its contragredient smooth Pontryagin dual has character `ξ⁻¹`" (line 2040), "smooth-dual character `ξ⁻¹`" (API bullet, line 2049) and "`ξ⁻¹` on its smooth dual" (second Check, line 2057).

§5.14 is the correct one. The smooth dual of the specialisation is the part of `M_∞^∨` killed by `ker x_Z`, and `Λ_Z` acts on `M_∞^∨` by the extension of the group action (CEGGPS §4.22, p. 67), so the group element c acts there by `x_Z(c) = ξ(c)`; modulo ϖ this is `ζ̄`, the character by which Z acts on the finite-level spaces. BIP Lemma 6.6 and its proof (p. 48) say the same. With `ξ⁻¹` the reduction would be `ζ̄⁻¹`. The closing sentence of §5.14 reinterprets the label of `C_ξ(O)` but leaves these three places standing.

The smallest change is in §5.1: in the three places, "character ξ through `Λ_Z`; the group Z acts on the compact module by `ξ⁻¹` and on its smooth Pontryagin dual by ξ (§5.14)".

## C02 — The route of §5.15 uses local Tate duality over E, and its *Needs* line names no supplier for it

In the proof sketch of §5.15 (line 2473), "so `H²(G_F, ad r_x) = 0` by local duality" passes from `Hom(r_x, r_x(1)) = 0` to the vanishing of `H²` with coefficients in a finite extension of E. LocalGaloisDeformationRings §1.18, which the sentence cites next, takes `H² = 0` as its hypothesis and does not supply the duality. The *Needs* line (line 2481) lists §5.2a, §5.11, §5.12 and LocalGaloisDeformationRings §§1.18 and 3.4 only, so an implementer following the route has no named source for this step.

ArithmeticGaloisDuality Layer D7, *Local duality over finite and local coefficient fields*, on main and earlier in the merge order, states exactly this: for `K/ℚ_p` finite and κ a finite extension of `ℚ_p`, the pairing `Hⁱ(G_K, V) × H^{2−i}(G_K, V^∨(1)) → κ` is perfect. Adding it to the *Needs* line of §5.15, and to the Layer 5 Dependencies and the supplier contracts beside the entry for §1.18, closes this.

## C03 — The description's note on statements taken from a source omits §§5.14 and 5.15

Under "Notes for review", the bullet "Statements that are targets resting on a cited source or named as targets, not derived in the unit" lists §5.13 of this roadmap and stops. Both new sections say of themselves "it is not derived in this section": §5.14 rests on CEGGPS §4.22, Proposition 4.23 and Corollary 4.26 as read by BIP Lemma 6.6, and §5.15 on IYE Proposition 5.10 as applied by BIPD. §5.15 also makes the framed trianguline variety at `p = 2`, the accumulation of regular crystalline points at benign points and the tangent comparison part of its own target, since §5.11 is stated for odd p only. A reviewer reading the note would not learn this.

Text that would be right, appended to that bullet: "CompletedCohomologyAndLocalGlobalCompatibility §5.14: the sign of the group action on fixed-central-character specialisations, from CEGGPS §4.22 and Corollary 4.26 as read by Böckle–Iyengar–Paškūnas, Lemma 6.6. §5.15: the closure of the regular crystalline points, from Iyengar, Proposition 5.10, for every r̄ and every p; at `p = 2` the framed trianguline variety is part of the target, §5.11 being stated for odd p."

## N01 — EP 2.16 is a definition, not a lemma

In §5.13 (the statement, line 2437, and the source line, line 2446), "the rationality Lemmas 2.14–2.17" and "2.14–2.17" include EP Definition 2.16. "Lemmas 2.14, 2.15 and 2.17, with Definition 2.16" would be exact.

## Previous findings

The previous review (of `069e2a6`) had no finding and no small correction. Its other remark:

- N01 — not repaired: "the rationality Lemmas 2.14–2.17" stands in §5.13; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §5.14, transposition: `c ∈ Z ⊂ Λ_Z` acts on `M_∞` as the group element `c⁻¹` | f in `M_∞^∨`, `(c·f)(m) = f(c⁻¹m)` | transpose: `f(c∗m) = (c·f)(m) = f(c⁻¹m)`, so `c∗m = c⁻¹m` | true | none |
| §5.14(1): group acts by `x_Z⁻¹` on the specialisation, by `x_Z` on its dual | `n = 1`, `F = ℚ_5`, `x_Z(5) = [2]` | compact side `[2]⁻¹ = [3]` (`2·3 = 6 ≡ 1 mod 5`); dual `[2]`; `[2] ≠ [3]` | true; agrees with BIP Lemma 6.6 (`δ⁻¹`, δ) | none |
| §5.14(2): projective among compact `O[[K]]`-modules with `Z ∩ K` by `x_Z⁻¹` | N such a module, z acting by `x_Z(z)⁻¹` | `Λ_Z` then acts on N through `x_Z`; a `Λ[[K]]`-map is K-linear and Λ-linear, so `Λ_Z`-linear (`Z = (Z∩K)z^ℤ`), and factors through the specialisation | true; CEGGPS Cor. 4.26 route | none |
| §5.14, second Check (Banach side) | c acting on M by `x_Z(c)⁻¹` | `(c·f)(m) = f(c⁻¹m) = f(x_Z(c)m) = x_Z(c)f(m)` | true | none |
| §5.14 against §5.1 on the smooth dual | reduction modulo ϖ | §5.14: `ξ ≡ ζ̄`, the finite-level central character; §5.1: `ξ⁻¹ ≡ ζ̄⁻¹` | disagree; §5.14 right | C01 |
| §5.15 statement | `n = 1`, `F = ℚ_p`, p odd, trivial r̄ | `R^□ = O[[X,Y]]`; lines `X = γ^m − 1`, `(p−1) ∣ m`, infinitely many in the disc `∣X∣ ≤ 1/p`; a function vanishing on them is 0 | closure = bidisc = its one component | none |
| §5.15, fixed weights excluded | general n, F; `n = 1` | crystalline locus `n² + [F:ℚ_p]n(n−1)/2` against `n² + [F:ℚ_p]n²`; `n = 1`: 1 against `1 + [F:ℚ_p]` | strictly smaller, not a union of components | none |
| §5.15 at `p = 2` | `n = 1`, `F = ℚ_2`, trivial r̄ | `μ_{2^∞}(ℚ_2) = {±1}`: two components by the value at −1; `u ↦ u^m` gives `(−1)^m`: 1 for m even, −1 for m odd | both components met; closure is everything | none |
| §5.15 route: benign x is smooth | eigenvalues `α_i` of `r_x`, `p^{±f}α_i` of `r_x(1)` | benign excludes `α_i = p^{±f}α_j`, so `Hom(r_x, r_x(1)) = 0`; `H² = 0` needs local Tate duality over E | true; duality has no supplier named | C02 |
| §5.15 route: benign parameters are regular | `δ_i/δ_j = unr(α_i/α_j)·x^{k_i−k_j}` | algebraic iff `α_i = α_j`; `∣x∣`·algebraic iff ratio `p^{±f}`; both excluded | point lies in `U_tri`, smooth by §5.11(2) | none |
| Supplier contract for §5.15 | LocalGaloisDeformationRings §1.18 | completion of `R□[1/p]` at x represents lifts of `ρ_x`; `H²(ad ρ_x) = 0` gives a power series ring | contract sentence matches §1.18 | none |
| Description, counts at this head | files; units in the table | 23 README + 3 Lean files; 31 units in 15 suppliers; row for this roadmap §§5.13–5.15 | agree | none (C03 is an omission in the notes) |

The rows of the previous reviews for untouched statements stand as in the previous review, of `069e2a6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.14 | this roadmap §5.1 | yes | yes: `Λ_Z`, Λ and projectivity over `Λ[[K]]` | internal; sign of the smooth dual in §5.1 is C01 |
| §5.15 | LocalGaloisDeformationRings §1.18 | yes, on main and at this head | yes: completed local ring at a closed point, power series ring when `H² = 0` | does not supply the duality step (C02) |
| §5.15 | LocalGaloisDeformationRings §3.4 | yes | yes: crystalline quotient of fixed regular Hodge type | as used through §5.12 |
| §5.15 | this roadmap §§5.2a, 5.11, 5.12 | yes | yes: benign points; `X_tri` for odd p; benign points near crystalline points at every p | `p = 2` of `X_tri` named as part of §5.15 |
| Layer 5 Dependencies | LocalGaloisDeformationRings §1.18 | yes | yes | sentence true |
| Downstream consumers | CompletedCohomologyAndLocalGlobalCompatibilityPartII §§2.2, 5.2 | yes, at this head | yes: §2.2 uses §5.14 with its sign; §5.2 uses §5.15 | sentence true |

- Source locators checked against the text: 9. CEGGPS §4.22 (line 2743, printed p. 67), Proposition 4.23 (line 2774, p. 68), Corollary 4.26 and proof (lines 2876–2884, p. 70); BIP Lemma 6.6 and proof (lines 2396–2412, printed p. 48); IYE Definition 5.8, Propositions 5.9 and 5.10 (lines 1012–1087, arXiv pp. 26–27); BIPD Theorem 3.3 (line 349, p. 8) and proof of Theorem 4.2 (line 428, p. 10). Of the seeded sample, §5.14 and §5.15 fall in the change; both checked.
- Hypotheses read: BIPD §3 assumes absolutely irreducible subquotients and no condition on p (lines 321–323); IYE §5 proves 5.10 with no condition on p; the published BHS fixes `p > 2`, which §5.15 states and absorbs into its target.
- Library declarations opened: none; the change names none.
- Cross-roadmap citations resolved: 4 (LocalGaloisDeformationRings §§1.18, 3.4; Part II §§2.2, 5.2); ArithmeticGaloisDuality D7 local duality opened for C02.
- Record: no layer or heading removed or retitled against the merge base; headings added: §§5.13–5.15 and one supplier-contract subsection; no gap token in the folder; §§5.14, 5.15 are the next free ids.
- Changes outside the folder: none beyond the folders the pull request names as its own.
- Dependency check: `depcheck: 28 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; the change touches no Lean file and the file declares no theorem, so the signature comparison and the one-tactic probe are empty.

Overlap check: read GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp, HilbertModularVarietiesAndShimuraCurvesPartII; nothing shared: the fixed-central-character sign and the closure of the regular crystalline points are stated here only, and Part II cites §§5.14 and 5.15 for them. The second §SR.5.4 of another open pull request concerns SmoothRepresentationsOfLocalGroups, and the description names it.

Source independence: changed passages only: 6 passages (the statements and routes of §§5.14 and 5.15, their source lines) compared with 4 sources (CEGGPS, BIP, IYE, BIPD); none shared beyond formulas; the route of §5.15 has the steps of IYE's proof of 5.10 in the roadmap's own condensed words; largest share of the new locators CEGGPS and IYE, 3 of 9 each; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016) and Emerton–Paškūnas (2020); §§5.14–5.15 are inputs of Böckle–Iyengar–Paškūnas's density of crystalline points (2023). Rests on the README's summary and on EP §§1–2, BIPD §§3–4.

## Not verifiable

- The journal data of the three new References entries (IMRN 2020, Proc. Natl. Acad. Sci. USA 120, Forum Math. Pi 11 e30): only the last was read on the published text; the other two were read as arXiv versions, which the entries specify.

Automatic checks set aside as false positives: the signature extraction stopped on a line built from the module docstring; the file declares no theorem and elaborates cleanly.

## Source issues

- **Misprint** in CEGGPS at §4.22, the paragraph before Corollary 4.26, p. 70: the source says Z acts by `ξ⁻¹` on the smooth category and by ξ on the compact one; it should be ξ on the smooth side and `ξ⁻¹` on the compact side for the group action, as its p. 67 implies; affects nothing.
- **Misprint** in EP at Lemmas 2.6 and 2.9, pp. 343–344: the source says that tensoring a capturing family with any finite-dimensional W preserves capture; it should require W ≠ 0, since the zero family captures no nonzero module; affects nothing.

## For the human reviewers

- none
