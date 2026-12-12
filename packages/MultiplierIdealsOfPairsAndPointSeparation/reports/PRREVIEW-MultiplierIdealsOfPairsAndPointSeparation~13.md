# Review of MultiplierIdealsOfPairsAndPointSeparation (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/MultiplierIdealsOfPairsAndPointSeparation/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `3bddf73`. The previous review had no finding; this head takes up five of its six small corrections in full (the identification of the objects of 9.10a and 9.10b with those of AlgebraicModuliForArithmeticGeometryPartII §§6.1–6.2, the name "wider form", Kollár's Definitions 3.3 and 5.7, the exception for 9.10d, and 9.12c in the description) and the sixth in part. The changes are correct: the new locators into Chow and van der Waerden were read in the text, the two definitions agree clause for clause, and the file elaborates with the changed import. Accepted, with one small correction and one format note, neither blocking; the notes for the human reviewers stand as before.

## C01 — 9.13's *Origin:* still cites Jouanolou (1983) with no theorem or section

The attribution "from Jouanolou (1983), Bertini's theorems" in the *Origin:* of 9.13 (line 516) and the References entry (line 754) name the whole book, so a reader cannot tell which Bertini theorem the statement adapts (the smoothness of general members in characteristic zero, the irreducibility, or the finiteness of the common zeros). The Chow–van der Waerden citation beside it now has its locators, and they are right. Give the theorem or section of Jouanolou that is meant, as was done for the other source.

## N01 — Supplier names in the AlgebraicModuliForArithmeticGeometryPartII contract

In the contract paragraph (line 720) six of that roadmap's proposed names (`pairDiscrepancy`, `pairMultiplierIdeal`, `pairNadelVanishing`, `isolatedNonKltCentre`, `adjointGlobalGeneration`, `kollarTwoPointSeparation`) are in code font, while that roadmap sets them in italics and says (its line 1156) that its `Suggested.lean` declares none of them; the one it declares is `PointSeparation.angehrnSiuPointSeparation`, not `angehrnSiuPointSeparation`. Write the six in italics or prose and give the declared name in full.

## Previous findings

The previous review had no finding (no R item). Its small corrections and its format note, at this head:

- C01 (9.10a, 9.10b restate §§6.1–6.2 without saying so) — repaired: "These are the discrepancy, the klt and lc pairs and the non-klt locus of AlgebraicModuliForArithmeticGeometryPartII §6.1"; likewise §6.2 in 9.10b and in Scope and ownership.
- C02 ("the remark of 9.12c") — repaired: the module docstring and the docstring of `adjoint_separates_points` say "the wider form of 9.12c" in all four places.
- C03 (Kollár's definitions) — repaired: "Definitions 3.3, 3.5 and 5.7" in 9.10a's *Origin:* and in the References.
- C04 (three works without locator) — partly repaired: Chow–van der Waerden has "§1, p. 693, and Satz 1, p. 695"; Kollár–Matsusaka has its year and a References entry; Jouanolou has none (C01 above).
- C05 (Labels paragraph and 9.10d) — repaired: "(for 9.10d the second label only: 9.10d names no declaration of [FormalProof])".
- C06 (description omits 9.12c) — repaired: the description now says "MultiplierIdealsOfPairsAndPointSeparation 9.12c is another exception".
- N01 (supplier names in code font) — not repaired: written again as N01.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 9.10a definition = AlgebraicModuliForArithmeticGeometryPartII §6.1 (new sentence, line 70) | hypotheses side by side; `𝔸²` with `c·L`, `L` a line | both: normal integral, char 0, `K+Δ` ℚ-Cartier, all normal birational models; `a(L) = −c`: klt iff `c<1`, lc iff `c≤1`, `Nklt = L` at `c=1` on both | same object |
| 9.10b definition = §6.2 (new clause, line 150) | both require `Δ` effective and a log resolution; `𝔸²`, `Δ = L`, `½L` | `J = f_*O(⌈K_Y − f^*(K_X+Δ)⌉)` on both; `J(L) = O(−L)`, `J(½L) = O` | same object; monotonicity stays this roadmap's own |
| 9.13 *Origin:* locator, Chow–van der Waerden §1 and Satz 1 | conic in `ℙ²` met by a general line; `R = ℙ¹`, `O(d)` | 2 points, form of degree 2 = product of 2 linear forms; `d` points, `δ = d` | §1 (CHOWVDW37 lines 75–102, printed p. 693) defines the form as that product; Satz 1 at line 156, p. 695 |
| `adjoint_separates_points` (docstring words and one import changed) | elaborated at this head | type unchanged since `3bddf73`; only `sorry` warning, line 115 | statement untouched |

The rows for the untouched statements stand as in the previous review, of `3bddf73`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.10a | AlgebraicModuliForArithmeticGeometryPartII §6.1 | yes, at this head (its line 1158) | yes: discrepancy, klt, lc, `Nklt`, with the same pullback of ℚ-Cartier Weil divisors | definitions agree clause for clause |
| 9.10b | AlgebraicModuliForArithmeticGeometryPartII §6.2 | yes (its line 1209) | yes: `J(X, Δ)` for effective `Δ` on a log resolution | same formula |
| 9.10a | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes (its line 154) | yes: ℚ-Cartier Weil divisors and injectivity of the Cartier-to-Weil map on a normal Noetherian integral scheme | covers the pullback `f^*(K_X + Δ)` |
| 9.10a | ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5–5.6, 7.7 | yes (its lines 764, 814, 824, 1103) | yes: principalization, resolution that is an isomorphism over the regular locus, embedded resolution with an SNC boundary, quasi-excellent principalization with SNC support | together give a log resolution of `(X, Δ)` in characteristic zero |
| 9.10a | SchemeAndStackFoundations §3.4 | yes (its line 6679) | yes: `picardToClassGroup`, the Weil divisor of a rational section on a normal integral locally Noetherian scheme | used for the canonical divisor of the smooth locus |
| 9.10a | SchemeAndStackFoundations §4.17 | yes (its line 8123) | yes: `IsStrictNormalCrossings` on a Noetherian scheme | |
| 9.10b | AlgebraicModuliForArithmeticGeometry §9.10 | yes (its line 10074) | yes: `algebraicAdjointVanishing` (nef and big ℚ-divisor, SNC fractional part, smooth projective, characteristic zero) and `algebraicMultiplierIdeal` | the pair's ideal is defined here, not there; §9.10 is the smooth ideal case |
| 9.10b | ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5–5.6, 7.7 | yes | yes, as for 9.10a | log resolutions |
| 9.10b | SchemeAndStackFoundations §2.2 | yes (its line 4483) | yes: `leray_spectral_sequence` for a morphism of sites and an abelian sheaf | |
| 9.10b | SchemeAndStackFoundations §2.6 | yes (its line 4656) | yes: `ample_serre_vanishing` | |
| 9.13 | SchemeAndStackFoundations §5.3 | yes (its line 8808) | yes: `proper_pushforward` (projection formula for `c_1`) and `eq_cartier_divisor` (`c_1(O(D)) ∩ [V] = [D ∩ V]` for `V ⊄ D`) | gives `δ = (L^D)` for the birational `φ_V` |
| 9.13 | AlgebraicModuliForArithmeticGeometry §1.5 | yes (its line 551) | yes: `hilbertPolynomial`, `P(m) = χ(X, F ⊗ L^m)` on a projective scheme over a field | |
| 9.13 | AlgebraicModuliForArithmeticGeometry §1.6 | yes (its line 692) | yes: `chowParameters`, Chow forms unique up to a scalar, over an algebraically closed field of characteristic zero | 9.13 cites it over the algebraic closure only and descends the scalar itself, so the hypothesis is covered |
| 9.13b | AlgebraicModuliForArithmeticGeometryPartII §§1.5, 1.7 | yes (its lines 277, 342) | yes: nef invertible sheaves (§1.5) and Kleiman's nonnegativity `(L₁⋯L_d·V) ≥ 0` for nef `L_i` over any field (§1.7 (ii)) | |
| 9.13b | SchemeAndStackFoundations §§5.2–5.3 | yes (its lines 8768, 8808) | yes: degrees of zero-cycles and proper pushforward (§5.2), `eq_cartier_divisor` (§5.3) | |
| Scope and ownership | AlgebraicModuliForArithmeticGeometryPartII §§6.1–6.2 | yes | yes | owner of the definitions is now stated once |

- Source locators read in the text: CHOWVDW37 §1 (lines 73–102, printed p. 693) and Satz 1 (line 156, printed p. 695); KOL97 Definitions 3.3, 3.5, 5.7 as read by the previous review (lines 654, 703, 1342).
- Cross-roadmap citations resolved at this head: AlgebraicModuliForArithmeticGeometryPartII §§6.1, 6.2 (and the heading list 6.1–6.8, and its declared name `PointSeparation.angehrnSiuPointSeparation`, `Suggested.lean` line 550); and the other supplier sections of the changed sections 9.10a, 9.10b, 9.13 and 9.13b, each opened in the supplier's README at this head (the table above).
- Record: no heading and no Lean declaration added or removed since `3bddf73`; against the merge base 0 headings removed, 0 layers lacking.
- Outside the folder: against the merge base the pull request changes nothing outside `TauCetiRoadmap/`, and inside it only the folders named as its own.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 169 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (line 115); the import `TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver.Basic` resolves at the pin.
- Overlaps: no other open pull request changes this folder, none drops an id it cites, and it drops none.
- Description and title read against this head: no sentence about this folder is contradicted.

Overlap check: read ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties, HeightsForLogSingularMetrics, SingularHermitianMetricsAndL2Methods. ArithmeticVolumes… consumes 9.12, 9.12a and 9.13a, owned here; SingularHermitianMetricsAndL2Methods owns the analytic multiplier ideals' comparison with those of pairs, as this README says; HeightsForLogSingularMetrics shares nothing. The definitions of 9.10a–9.10b are owned by AlgebraicModuliForArithmeticGeometryPartII §§6.1–6.2, now said in the text.

Source independence: changed passages only; 4 passages compared with 2 sources (CHOWVDW37, KOL97), none shared; largest share KOL97, as in the previous review (21 of 52 source mentions); arrangement not compared (no layer added, removed or reordered).

Research link: 9.12–9.12c are the effective freeness and point-separation theorems of Angehrn–Siu (1995) and Kollár (1997, §§5–6), built on Nadel vanishing for pairs (KOL97 2.16); 9.13a rests on Ein–Lazarsfeld (1999). The family applies them to automorphic forms on unitary Shimura varieties in Alpöge's formal proof. Rests on the README's overview and References and on KOL97.

## Not verifiable

- ANGSIU95, Theorem 0.3 (wider form of 9.12c): uncertified, cited by its locator.
- LAZ04, 9.1.22, 9.2.19, §9.3, 9.4.17 (9.10a–9.10c): uncertified, cited by its locator.
- Jouanolou 1983 (9.13): no locator is given to check (C01), and the text was not read.
- Kollár–Matsusaka 1983 (9.13b, "nearest published result"): the new References entry was not checked against the journal; the text was not read.
- The *Method of the formal proof:* labels, and the new sentence that 9.10d names no declaration of [FormalProof]: the README names none at 9.10d; the formal proof's repository was not read.

## Source issues

- none

## For the human reviewers

- The decision on material moved to general roadmaps was applied: no section left this folder; only the Angehrn–Siu route over `ℂ` of 9.12c's wider form went, and AlgebraicModuliForArithmeticGeometryPartII §6.8 states that theorem with that route (README lines 479, 498).
- 9.12c's statement on `main` (ℓ points, every algebraically closed field of characteristic zero) is kept under "Wider form" (README line 470); the section's first statement is now the two-point form over `ℂ`. No roadmap cites 9.12c.
- 9.10a–9.10c, 9.12, 9.12a and 9.12b state, nearly clause for clause, what AlgebraicModuliForArithmeticGeometryPartII §§6.1–6.3 and 6.5–6.7 state, each with a *Corollary of:* line (README lines 58, 144, 202, 292, 340, 411).
- Licence: LAZ04 and ANGSIU95 are uncertified; Jouanolou 1983 and Kollár–Matsusaka 1983 were not read; the wording was not compared with these four.
