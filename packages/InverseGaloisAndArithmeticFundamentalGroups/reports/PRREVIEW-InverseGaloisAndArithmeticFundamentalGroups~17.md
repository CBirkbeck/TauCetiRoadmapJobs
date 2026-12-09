# Review of InverseGaloisAndArithmeticFundamentalGroups (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `7d85c93`. I checked the two new units (§IG.1.5, the tame specialization surjection, and §IG.5.9, configuration carriers over arbitrary spaces and rings), every Check in them, the two consumers that now cite them, and the untouched text they affect. Both units are mathematically correct: SGA 1, Exposé XIII §2 supports §IG.1.5, and the polynomial identities of §IG.5.9 agree with Mathlib's `Polynomial.discr`. There are no findings. There are three small corrections: three layer descriptions are out of date now that the new units close their layers; one SGA 1 page range stops short of the page where the surjectivity is actually stated; and one sentence of the pull-request description does not fit this folder. There are no format notes, and nothing is left for a human to decide.

## C01 — Three passages still describe Layers IG.1 and IG.5 as ending where they ended before the new units were added

A reader using the build guide or the layer introductions to find the tame specialization surjection or the configuration carriers is pointed to the wrong place:

- The guide to the build (line 79) lists the order inside IG.1 and stops at "then IG.1.4".
- The Layer IG.1 introduction (lines 638–640) says the layer "ends with the notion of an arithmetic representation … and with the fundamental groups of homogeneous spaces with finite stabilisers".
- The Layer IG.5 introduction (lines 5076–5079) says the layer "closes with" the hyperelliptic family, field patching and Abhyankar's conjecture.

At this head, IG.1 ends with §IG.1.5 and IG.5 ends with §IG.5.9. A clause in each passage would fix this:

- line 79: "…, then IG.1.4 and the tame specialization surjection of IG.1.5";
- after the IG.1 sentence: "and closes with the surjection of the generic geometric fundamental group onto the tame group of the special fibre";
- after the IG.5 sentence: "and, in §IG.5.9, the configuration carriers over arbitrary spaces and the monic-polynomial description over every ring".

## C02 — The SGA 1 range "§§2.10–2.12, pp. 289–290" in §IG.1.5 stops before the page where surjectivity onto the tame group is stated

§IG.1.5 is a surjectivity theorem. In SGA 1, Exposé XIII, pp. 289–290 contain only the definition of the specialization morphism (2.10), the inertia lemma (2.11) and the statement of Corollary 2.12, which is a presentation of the tame group. Surjectivity of the specialization map from π₁ of the geometric generic fibre onto the tame group of the special fibre is drawn from Corollary 2.8 only in the proof of Corollary 2.12, on printed p. 291, continuing to p. 292 (sga1 lines 11497–11503). Corollary 2.8 (p. 288) is already cited and is the actual input. Writing "§§2.10–2.12, pp. 289–292 (the surjectivity in the proof of Corollary 2.12, p. 291)" would send a reader to the right page. The same range in the untouched items of §§IG.1.2–IG.1.3 cites 2.10–2.12 for other purposes, so it can stay as it is.

## C03 — The description says only EllipticCurves gains two consumers, but this README gains two as well

The description says: "one line per supplier naming the new consumer (two in EllipticCurves, which gains two consumers)". The sentence added to this README's Downstream consumers (lines 7267–7268) names two new consumers: AlgebraicTopologyPartII (§IG.5.9) and MappingClassGroupsAndCanonicalRepresentations (§IG.1.5). Corrected text: "one line per supplier naming its new consumers (two in EllipticCurves and two in InverseGaloisAndArithmeticFundamentalGroups)".

## Verified sound

Previous findings: the previous review, of an earlier head, accepted this folder with no open findings, so nothing needed repair. Headings: 0 removed, 2 added; Lean declarations: 0 removed or added; layers: none removed, retitled or added (the merge-base README was compared layer by layer).

| Statement | Instances tried | First side computed | Second side computed | Result | Change |
| --- | --- | --- | --- | --- | --- |
| §IG.1.5 tame group of `U_s̄`, every dimension | Kummer `z^n = t`, `p ∤ n`; Artin–Schreier `y^p − y = 1/x` at `0`; `D = ∅` | Kummer: `e = n` prime to `p`, so tame | AS: `e = p`, wild, excluded; `D = ∅`: `π₁^t = π₁^ét` | Definition determines the intended quotient | None |
| §IG.1.5 extension and `sp^t`, against SGA 1 XIII 2.10 | `R` strictly henselian, so `S` is its own strict localization | SGA: `π₂` is an isomorphism on tame `π₁` (p. 289) | README: unique extension of tame covers to `U`, restriction to `U_η̄` | Same map, composed with `π₁^ét → π₁^t` of the generic fibre | None |
| §IG.1.5 surjectivity | Ordinary `E` over `W(𝔽̄_p)`, `U = X`; supersingular `E` | Pro-`p`: `ℤ_p² → ℤ_p` (ordinary), `ℤ_p² → 0` (supersingular) | Both surjective; ordinary kernel `ℤ_p` ≠ 0 | Surjective, not injective (as stated) | None |
| §IG.1.5 prime-to-`p` compatibility | `ℙ¹ ∖ {0,1,∞}` over `ℤ_p^{ur}` | Generic: `F̂₂ → F̂₂^{(p′)}`; then the IG.1.3 identification | Special: `π₁^t → F̂₂^{(p′)}`, which factors since prime-to-`p` covers are tame | The two composites agree | None |
| §IG.1.5 in residue characteristic 0 | `R = ℂ[[t]]`, constant `𝔾_m` | `π₁^t = π₁^ét = ẑ(1)` | `sp^t` = the IG.1.3 isomorphism `ẑ(1) → ẑ(1)` | Check 1 true | None |
| §IG.1.5 Check 3 | Ordinary `E/𝔽̄_p` | `Hom(ℤ_p × ∏_{ℓ≠p} ℤ_ℓ², ℤ/p) = ℤ/p`: one connected degree-`p` étale cover | Degree `p`, absent from the prime-to-`p` quotient; lifts and is detected | True | None |
| IG.1.3 prime-to-`p` identification (cited) | Same `ℙ¹` with three sections | Both prime-to-`p` quotients `F̂₂^{(p′)}` | Inertia generators matched | Unchanged; consistent with §IG.1.5 | None |
| §IG.5.9 left action | `S₃`, `σ = (12)`, `τ = (23)`, `x = (a,b,c)` | `σ·(τ·x) = (c,a,b) = (στ)·x` | `x∘σ`: `σ⋆(τ⋆x) = (c,a,b)` ≠ `(στ)⋆x = (b,c,a)` | Left; `x(σ(i))` is a right action | None |
| §IG.5.9 carriers, free action, quotient map | `T = ∅`, a point, indiscrete `{a,b}` | `PConf_0(∅)` = 1 point; `PConf_2(pt) = ∅` | Indiscrete: fibre of size 2, not discrete, so not a covering; action free | Checks true | None |
| §IG.5.9 open-embedding functoriality | `f : (0,1) ↪ ℝ`, `n = 2` | `PConf_2((0,1)) = PConf_2(ℝ) ∩ (0,1)²`, open | Image in `Conf_2(ℝ)` open; injective since `f∘x = σ·(f∘y)` gives `x = σ·y` | Both are open embeddings | None |
| §IG.5.9 `disc_n(e(x)) = ∏_{i<j}(x_i − x_j)²` | `n = 2`; `n = 3` at roots `0, 1, −1` | Mathlib quadratic: `(x₁+x₂)² − 4x₁x₂ = (x₁−x₂)²`; cubic `X³ − X`: `4` | `∏(x_i − x_j)²`: `(x₁−x₂)²`; `1·1·4 = 4` | Holds with Mathlib's sign | None |
| §IG.5.9 Checks over `ℤ`, `𝔽₂`, the zero ring | `(0,2)`; `X² + X`; `R = 0` | `disc 4`, not a unit; `disc 1`; `R^n` one point, `0 = 1` a unit | `2 − 0 = 2`, not a unit; `1 − 0 = 1`; natural degree of `0` is `0` | Both sides agree | None |
| §IG.5.9 `disc_0 = disc_1 = 1` | `C 1`; `X + c₀` | Mathlib `discr_C` = 1; `discr_of_degree_eq_one` = 1 | `Conf_0(R)` a point; `Conf_1(R) = R` | True | None |
| Downstream-consumer sentence | Two consumers at this head | AlgebraicTopologyPartII README line 1472 cites §IG.5.9 | MappingClassGroups Layer 5 step 5, its *Needs:* line and its contract cite §IG.1.5 | Both resolve; merge order 58 < 244, 316 | None |
| C01 layer descriptions | Lines 79, 638, 5076 | Text: IG.1 ends at IG.1.4; IG.5 ends with Abhyankar | Head: IG.1 ends with §IG.1.5; IG.5 ends with §IG.5.9 | Out of date | C01 |
| C02 SGA 1 range | sga1 lines 11381–11509 | README: §§2.10–2.12, pp. 289–290 | Surjectivity stated in the proof of 2.12, printed p. 291 | Range short by two pages | C02 |

- Downstream use: MappingClassGroupsAndCanonicalRepresentations' tame-specialization contract, 6 clauses: setting → IG.1.3 *Tame specialization with a relative boundary*; tame group of the special fibre in every dimension → §IG.1.5 (curves: §IG.1.2); `sp^t` → §IG.1.5; surjectivity → §IG.1.5; prime-to-`p` compatibility → §IG.1.5 with IG.1.3; residue characteristic 0 and the ordinary-curve example → §IG.1.5 Checks 1–2.
- Downstream use: AlgebraicTopologyPartII configuration contract, 5 clauses: carriers over every space → §IG.5.9; embedding functoriality → §IG.5.9; Hausdorff only for the covering theorem → §IG.5.1; coefficient tuples over every ring, including zero → §IG.5.9; left action `(σ·x)(i) = x(σ⁻¹i)` → §IG.5.9.
- Source locators checked: 4 in SGA 1 (arXiv math/0206203v2), Exposé XIII — Theorem 2.4 (p. 282, sga1 line 11089), Corollary 2.8 (p. 288, line 11341), Corollary 2.9 (pp. 288–289, line 11364), §§2.10–2.12 (pp. 289–292, lines 11381–11509). Seeded sample: of the 15 targets, only “Monic polynomials over every ring” lies in the change. It has no source locator and was checked against Mathlib. The other 14 lie in untouched, unaffected text.
- Library declarations opened at the pin: Mathlib `Polynomial.discr`, `Polynomial.discr_C`, `Polynomial.discr_of_degree_eq_one`, `Polynomial.discr_of_degree_eq_two` (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean:934–956`), `MvPolynomial.esymm` (`Mathlib/RingTheory/MvPolynomial/Symmetric/Defs.lean:202`), `MulAction.orbitRel` (`Mathlib/GroupTheory/GroupAction/Defs.lean:287`), `Topology.IsEmbedding`, `Topology.IsOpenEmbedding` (`Mathlib/Topology/Defs/Induced.lean:149, 155`). Neither the pinned Mathlib nor Tau Ceti has configuration-space carriers or a tame specialization map.
- Cross-roadmap citations resolved: EtaleCohomologyFoundations §F.0.2 (`VanishingCycles.finiteEtaleGaloisCategory`, README line 264 on main) and SchemeAndStackFoundations Layer 3 (line 6280 on main). EtaleCohomologyFoundations' scope (line 2240) assigns tame specialization to this roadmap, and AlgebraicTopologyPartII's scope (line 1356) assigns configuration spaces to it.
- Overlap check: read EtaleCohomologyFoundations (on main and at the open revisions), ArithmeticStatisticsPartVIII, InductionRestrictionPartII, AlgebraicTopologyPartII and MappingClassGroupsAndCanonicalRepresentations. Tame specialization and the configuration carriers are owned here, and every other roadmap only consumes them. No id this README cites is dropped by an open pull request, and no open head conflicts in this folder's files.
- Dependency check: `depcheck: 48 roadmaps, 189 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The worker's gate passed every check. My direct gate run counted 44 outside-folder files, all in the folders the brief names as this pull request's own, and there are no other changes outside them.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with 18 `sorry` warnings and 0 errors. `#check @name` for all 36 declarations, run in a scratch copy, gave 0 errors; the file is unchanged by this pull request, so the signatures are those of the base.

Source independence: changed passages only; 7 changed passages (the §IG.1.5 statement, proof sketch and Checks; the two §IG.5.9 items and their Checks; the consumer sentence) compared with 2 sources (SGA 1 Exposé XIII §§2.3–2.12; Ellenberg–Venkatesh–Westerland §2.1); nothing shared beyond forced notation, and nothing translated clause by clause. The changed text has 4 locators, all in SGA 1. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers IG.3–IG.5 state Wood's lifting-invariant classification and the Hurwitz-space comparisons of Ellenberg–Venkatesh–Westerland (Annals, 2016) and Liu–Wood–Zureick-Brown used for Cohen–Lenstra heuristics over function fields. §IG.1.5 is the tame specialization input to the Esnault–Groechenig and Klevdal–Patrikis integrality route that MappingClassGroupsAndCanonicalRepresentations consumes. This rests on the README's summary, its Layer IG.5 introduction and that consumer's Layer 5.

## Not verifiable

- none: every locator in the changed text was read in SGA 1 (arXiv math/0206203v2).

## Source issues

- none

## For the human reviewers

- none
