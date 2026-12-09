# Review of InverseGaloisAndArithmeticFundamentalGroups (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `7d85c93`. I checked the two new units (§IG.1.5, the tame specialization surjection, and §IG.5.9, configuration carriers over arbitrary spaces and rings), each of their Checks, the untouched passages they rely on (§IG.1.2, §IG.1.3, §IG.5.1) and the two consumers that cite them. Both units are correct: SGA 1, Exposé XIII §2 supports §IG.1.5 at the cited numbers, and the identities of §IG.5.9 agree with Mathlib's `Polynomial.discr`; there are no findings. Three small corrections remain from the previous review, whose text this head leaves unchanged (three layer descriptions out of date, one SGA 1 page range two pages short, one sentence of the description); no format notes, and nothing for a human to decide.

## C01 — Three passages still describe Layers IG.1 and IG.5 as ending where they ended before §IG.1.5 and §IG.5.9 were added

A reader who uses the build guide or a layer introduction to locate the tame specialization surjection or the configuration carriers is told the layer stops earlier. The guide to the build (line 79) gives the order inside IG.1 and stops at "then IG.1.4"; the Layer IG.1 introduction (lines 638–640) says the layer "ends with the notion of an arithmetic representation … and with the fundamental groups of homogeneous spaces with finite stabilisers"; the Layer IG.5 introduction (lines 5076–5079) says it "closes with" the hyperelliptic family, field patching and Abhyankar's conjecture. At this head IG.1 ends with §IG.1.5 and IG.5 with §IG.5.9.

One clause in each suffices: at line 79, "…, then IG.1.4 and the tame specialization surjection of IG.1.5"; after the IG.1 sentence, "and closes with the surjection of the generic geometric fundamental group onto the tame group of the special fibre"; after the IG.5 sentence, "and, in §IG.5.9, the configuration carriers over arbitrary spaces and the monic-polynomial description over every ring".

## C02 — The range "§§2.10–2.12, pp. 289–290" in §IG.1.5 stops before the page on which the surjectivity onto the tame group is stated

§IG.1.5 is a surjectivity statement, and a reader who opens SGA 1, Exposé XIII at pp. 289–290 finds the definition of the specialization morphism (2.10), the inertia lemma (2.11) and the statement of Corollary 2.12 only. The surjectivity of the specialization morphism from the fundamental group of the geometric generic fibre onto the tame group of the special fibre is drawn from Corollary 2.8 inside the proof of Corollary 2.12, on printed p. 291, ending on p. 292 (sga1 lines 11497–11503; the running heads at lines 11465 and 11505 give 291 and 292). Writing "§§2.10–2.12, pp. 289–292 (surjectivity in the proof of Corollary 2.12, p. 291)" in §IG.1.5 sends the reader to the right page. The same range in the untouched items of §§IG.1.2–IG.1.3 is cited for other purposes and need not change.

## C03 — The description says only EllipticCurves gains two consumers, but this README gains two as well

The description reads "one line per supplier naming the new consumer (two in EllipticCurves, which gains two consumers)". The sentence this pull request adds to this README's Downstream consumers (lines 7267–7268) names two: AlgebraicTopologyPartII for §IG.5.9 and MappingClassGroupsAndCanonicalRepresentations for §IG.1.5. Text that would be right: "one line per supplier naming its new consumers (two in EllipticCurves and two in InverseGaloisAndArithmeticFundamentalGroups)".

## Verified sound

Previous review: it accepted this folder with no findings, so there was none to repair; the folder's text is identical to the head it read, and its three small corrections (C01–C03 above) are not yet applied. Headings: 0 removed, 2 added; Lean declarations: 0 removed, added or restated; layers at the merge base and at the head: the same 7 ids with the same titles, nothing removed or renumbered.

| Statement | Instances tried | First side computed | Second side computed | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §IG.1.5 tame quotient of `π₁^ét(U_s̄)`, every dimension | Kummer `zⁿ = t`, `p ∤ n`; Artin–Schreier `y^p − y = 1/x`; `D = ∅` | Kummer: `e = n`, prime to `p`: tame | Artin–Schreier: `e = p`, wild, excluded; `D = ∅`: tame group is all of `π₁^ét` | Determines SGA 1 XIII 2.1.3's group | None |
| §IG.1.5 extension of tame covers and `sp^t` | `R` strictly henselian, so `Spec R` is its own strict localization at `s̄` | SGA 2.10: `π₂ : π₁^t(U_s̄) → π₁^t(U)` an isomorphism by 2.8 | README: unique tame extension to `U`, then restriction to `U_η̄`; inner ambiguity from the path | Same map as SGA's `π`, precomposed with `π₁^ét → π₁^t` on `U_η̄` | None |
| §IG.1.5 surjectivity | Ordinary and supersingular `E` over `W(𝔽̄_p)`, `U = X`; `𝔾_m ⊂ ℙ¹` over `ℤ_p^{ur}` | Pro-`p` parts: `ℤ_p² → ℤ_p`; `ℤ_p² → 0`; `𝔾_m`: `ẑ(1) → ∏_{ℓ≠p} ℤ_ℓ(1)` | All surjective; kernels `ℤ_p`, `ℤ_p²`, `ℤ_p(1)`, nonzero | Surjective, not injective for `p > 1`, as stated | None |
| §IG.1.5 prime-to-`p` compatibility | `ℙ¹ ∖ {0,1,∞}` over `ℤ_p^{ur}` | `F̂₂ → F̂₂^{(p′)}` then the §IG.1.3 identification | `sp^t` then `π₁^t → F̂₂^{(p′)}` (prime-to-`p` covers are tame) | Composites agree | None |
| §IG.1.5 Check 1 (`p = 1`) | `R = ℂ[[t]]`, `𝔾_m` | `π₁^t = π₁^ét = ẑ(1)` | §IG.1.3 isomorphism `ẑ(1) → ẑ(1)` | True | None |
| §IG.1.5 Check 3 | Ordinary `E/𝔽̄_p` | `Hom(ℤ_p × ∏_{ℓ≠p} ℤ_ℓ², ℤ/p) = ℤ/p`: a connected étale `ℤ/p`-cover exists, tame since `D = ∅` | Prime-to-`p` quotient `∏_{ℓ≠p} ℤ_ℓ²` has no `ℤ/p` quotient | True | None |
| §IG.5.9 left action | `S₃`, `σ = (1 2)`, `τ = (1 2 3)`, `x = (a, b, c)` | `σ·(τ·x) = (a, c, b)`; `στ = (2 3)`, `(στ)·x = (a, c, b)` | With `x∘σ`: `σ⋆(τ⋆x) = (c, b, a)`, `(στ)⋆x = (a, c, b)` | Left action; `x(σ(i))` is not one | None |
| §IG.5.9 "Configurations in an arbitrary space" (sampled): free action, open quotient, Checks | `T = ∅`; one point; indiscrete `{a, b}`; `n = 0, 1, 2` | `PConf_0(∅)`: 1 point; `PConf_2(pt) = ∅`; indiscrete: `PConf_2` = 2 points, indiscrete | Stabiliser: `x∘σ⁻¹ = x`, `x` injective, so `σ = 1`; fibre of size 2 not discrete: no covering | Statement and Checks true; Hausdorff used only for the covering | None |
| §IG.5.9 embedding functoriality | `f : (0,1) ↪ ℝ`, `n = 2`; non-open embedding `{0} ↪ ℝ`, `n = 1` | `PConf_2((0,1)) = PConf_2(ℝ) ∩ (0,1)²`, open and saturated | Image in `Conf_2(ℝ)` open; `f∘x = σ·(f∘y)` forces `x = σ·y`; `{0} ↪ ℝ` an embedding, not open | Claims hold; openness claimed only for open `f` | None |
| §IG.5.9 `disc_n(e(x)) = ∏_{i<j}(x_i − x_j)²` | `n = 2` generic; `n = 3` at roots `0, 1, 2` | Mathlib quadratic formula: `(x₁+x₂)² − 4x₁x₂`; cubic `X³ − 3X² + 2X`: `36 − 32 = 4` | `(x₁ − x₂)²`; `1²·2²·1² = 4` | Agrees with Mathlib's sign | None |
| §IG.5.9 Checks over `ℤ`, `𝔽₂`, the zero ring, `n = 0, 1` | `(0, 2)`; `X² + X`; `R = 0`; `C 1`, `X + c₀` | `disc(X² − 2X) = 4`; `disc(X² + X) = 1`; `Rⁿ` one point; `discr_C = 1`, `discr_of_degree_eq_one = 1` | `2 − 0 = 2` not a unit; `1 − 0 = 1`; `natDegree 0 = 0`; `Conf_1(A¹)(R) = R` | All true | None |
| Downstream-consumer sentence (lines 7267–7268) | The two named consumers at this head | AlgebraicTopologyPartII lines 1356, 1472 cite §IG.5.9 for exactly these carriers and the left action | MappingClassGroupsAndCanonicalRepresentations lines 1616, 1622, 3014, 3299 cite §IG.1.5 for the surjection | Both resolve; both consumers later in the merge order (58 < 244, 316) | None |
| C01 layer descriptions | Lines 79, 638–640, 5076–5079 | Text: IG.1 ends at IG.1.4; IG.5 closes with Abhyankar | Head: §IG.1.5 at line 1177, §IG.5.9 at line 6748 | Out of date | C01 |
| C02 SGA 1 range | sga1 lines 11381–11509 | README: §§2.10–2.12, pp. 289–290 | Surjectivity at sga1 lines 11497–11503, printed p. 291 | Range two pages short | C02 |

- Downstream use: MappingClassGroupsAndCanonicalRepresentations' contract for the tame surjection, 6 clauses: setting → §IG.1.3 *Tame specialization with a relative boundary*; tame group of the special fibre in every dimension → §IG.1.5 (curves: §IG.1.2); the homomorphism → §IG.1.5; surjectivity → §IG.1.5; prime-to-`p` compatibility → §IG.1.5 with §IG.1.3; residue characteristic 0 and the ordinary elliptic curve → §IG.1.5 Checks 1–2.
- Downstream use: AlgebraicTopologyPartII's configuration contract, 5 clauses: carriers over every space → §IG.5.9; embedding functoriality → §IG.5.9; Hausdorff only for the covering theorem → §IG.5.1; coefficient tuples over every ring including zero → §IG.5.9; left action `(σ·x)(i) = x(σ⁻¹i)` → §IG.5.9.
- Source locators checked against the text: 4, all in SGA 1 (arXiv math/0206203v2), Exposé XIII: Theorem 2.4 (printed p. 282, sga1 line 11089), Corollary 2.8 (p. 288, line 11341), Corollary 2.9 (pp. 288–289, line 11364), 2.10–2.12 (pp. 289–292, lines 11381–11509). Seeded sample: of the 15 targets only “Configurations in an arbitrary space” lies in the change; it has no source locator and was checked by computation and against Mathlib; the other 14 lie in untouched text the change does not affect.
- Library declarations opened at the pin: `Polynomial.discr`, `Polynomial.discr_C`, `Polynomial.discr_of_degree_eq_one`, `Polynomial.discr_of_degree_eq_two` (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`), `MvPolynomial.esymm` (`Mathlib/RingTheory/MvPolynomial/Symmetric/Defs.lean`), `MulAction.orbitRel` (`Mathlib/GroupTheory/GroupAction/Defs.lean`), `Topology.IsEmbedding`, `Topology.IsOpenEmbedding` (`Mathlib/Topology/Defs/Induced.lean`). A search of the pinned Mathlib and Tau Ceti for configuration-space carriers found none.
- Cross-roadmap citations resolved: EtaleCohomologyFoundations §F.0, `VanishingCycles.finiteEtaleGaloisCategory` (README on main, line 267) and SchemeAndStackFoundations Layer 3 (on main, line 6280).
- Overlap check: read EtaleCohomologyFoundations, ArithmeticStatisticsPartVIII, InductionRestrictionPartII; nothing shared. EtaleCohomologyFoundations' scope assigns tame specialization to this roadmap, ArithmeticStatisticsPartVIII consumes `PConf_n(A¹)` from §IG.5.7, and AlgebraicTopologyPartII's scope assigns the configuration carriers to §§IG.5.1 and IG.5.9. No id this README cites is dropped by an open pull request, this pull request drops no id, and no open head conflicts in this folder's files.
- Dependency check: `depcheck: 48 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed on this head; the pull request changes nothing outside the roadmap folders it owns.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with 0 errors and 18 `sorry` warnings, no `set_option`; the file is unchanged by the pull request, so the 36 signatures are those of the base and no `#check` comparison changed.

Source independence: changed passages only; 7 passages (the §IG.1.5 statement, proof sketch and Checks; the two §IG.5.9 items and their Checks; the consumer sentence) compared with 1 source, SGA 1 Exposé XIII §§2.1–2.12 (French; no clause-by-clause rendering, nothing shared beyond forced notation); §IG.5.9 cites no source. All 4 locators of the changed text are in SGA 1. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers IG.3–IG.5 state Wood's lifting invariant and the Hurwitz-space results of Ellenberg–Venkatesh–Westerland (2016) and Liu–Wood–Zureick-Brown used for Cohen–Lenstra heuristics over function fields; §IG.1.5 is the tame specialization input that MappingClassGroupsAndCanonicalRepresentations takes for the Klevdal–Patrikis integrality route. Rests on the README's summary and that consumer's contract.

## Not verifiable

- none: every locator of the changed text was read in SGA 1 (arXiv math/0206203v2).

## Source issues

- none

## For the human reviewers

- none
