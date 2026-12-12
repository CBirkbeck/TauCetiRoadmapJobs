# Review of AlgebraicModuliForArithmeticGeometry (pull request #3027 at 382c87f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 126 changed lines since `2c00ae5`. The three new sections (§7.10.3, §8.4, §9.12), the nefness sentence and the corrected `*Needs:*` lines of §§5.1 and 9.10, the new lines of the lists and the module docstring were read in full against their sources, the suppliers and the pins. The statements are correct and their locators hold, but one finding remains: §8.4 asserts that the tangent space of the Hilbert space is finite-dimensional, and its route applies Artin's criterion, on inputs that its `*Needs:*` line does not provide. There are two small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — §8.4 uses the finiteness of coherent cohomology on a proper algebraic space, and two hypotheses of Artin's criterion, that its `*Needs:*` line does not provide

An implementer who takes §8.4 with the sections it lists cannot prove its last clause, nor check two hypotheses of the criterion its route applies.

The statement (line 9856) ends "it is finite-dimensional because C is proper over K". Here `Hom_{O_{X_K}}(I_C, O_C)` is the space of global sections of a coherent sheaf on `C`, a proper algebraic space over `K`, so the clause is the finiteness of coherent cohomology on proper algebraic spaces over a field. None of the sections on the `*Needs:*` line (line 9864: §§2.1, 7.1, 7.8, 8.1, SchemeAndStackFoundations §0.9 and §§1.9–1.11) states it: §7.8 is formal existence, and SchemeAndStackFoundations §1.11 is quasi-coherent modules on a space (its gloss here, "coherent modules on spaces", names more than the section has). The same finiteness is the hypothesis "all finite-type field tangent spaces are finite dimensional" of `artin_space_criterion` (§7.1, line 8796). The owner is EnhancedDerivedSheaves §E1.9 (*spaceProperSupport_coherent*: for a coherent module with support proper over a Noetherian base, every higher direct image is coherent), which Layer 7 of this roadmap already consumes, so citing it adds no supplier.

Two further inputs of the route (line 9862) are of the same kind. `artin_space_criterion` assumes that the diagonal is representable by algebraic spaces; the route lists limit preservation, the deformation conditions, effectivity and openness, and is silent on the diagonal. And "Noetherian approximation to B of finite type over ℤ" is cited to SchemeAndStackFoundations §0.9, which is about limits of schemes, while `X` is an algebraic space after the étale localisation of `B`; the model of a separated finitely presented space over a finite-type ℤ-algebra is (ii) of `cohStackFiniteTypeModel` in §7.3 of this roadmap, and §7.3's `coherentModuleHom` and `coherentModuleIsom` are its tools for the diagonal.

The smallest change: add to the `*Needs:*` line of §8.4 "EnhancedDerivedSheaves §E1.9 (coherence of direct images with proper support, for the finite dimension of `Hom(I_C, O_C)`)" and "§7.3 (`cohStackFiniteTypeModel` (ii), `coherentModuleHom`)", say in the route in one clause how the diagonal is represented, and add §E1.9 and §7.3 to the sentence on §8.4 in the Dependencies of Layer 8 (line 9877).

## C01 — The module docstring says the pins have no nef divisors, and the pinned Tau Ceti has nef line-bundle classes

The sentences added to the docstring of `Suggested.lean` (lines 35–37) say that §9.12 "needs the multiplier ideals of an ideal and nef and big divisors" and that the pins have "none of these". At the pinned Tau Ceti, `TauCeti.AlgebraicGeometry.LineBundleClass.IsNef` (`TauCeti/AlgebraicGeometry/IntersectionNumber/Nef/Basic.lean`) defines nefness of a line-bundle class by nonnegative degree on every integral closed curve proper over the field, the notion the new sentence of §9.10 defines. A reader who trusts the docstring would build nefness again.

§9.12 stays not statable: the pins have neither big classes nor multiplier ideals (no declaration of either under `TauCeti/AlgebraicGeometry` or in Mathlib). The right text is "…Tau Ceti's Weil and Cartier divisors and nef line-bundle classes (`TauCeti.AlgebraicGeometry.LineBundleClass.IsNef`), but neither big divisors nor multiplier ideals". The new nefness sentence of §9.10 (line 10091) would also do well to name that declaration as the realisation of its first clause.

## C02 — The proof paragraph of §7.10.3 says the source records Raynaud's argument, and the source only names its ingredients

Line 9463 reads "the source records Raynaud's argument, which combines Oort's dévissage along nilpotent thickenings with descent of invertible sheaves along the nonflat surjection g". Kleiman states Theorem 4.18.5 without proof: the sentence after it (p. 35; `kleiman_picard` line 1677) credits the proof to Raynaud, its reference [Ra71], Theorem 1.1, and names Oort dévissage and nonflat descent as the main ingredients. An implementer sent to the cited text for the argument finds none. Say instead that the source states the theorem and names the two ingredients, and that the proof is Raynaud's (Kleiman's reference [Ra71], Theorem 1.1). The statement and its locator are right as they stand.

## N01 — Untouched text: `AlgebraicGeometry.Scheme.Pullback` in the `*Needs:*` line of §7.6a is a namespace

Line 9333 cites Mathlib `AlgebraicGeometry.Scheme.Pullback`, which at the pin is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`, not a declaration. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used. Carried over from the previous review; for a separate pull request.

## N02 — Two other open pull requests add a §7.10.3 to this roadmap with other statements

#4856 and #5289 each add a section numbered 7.10.3 at the end of Layer 7. The second to merge renumbers its addition and its citations (here those of AlgebraicModuliForArithmeticGeometryPartII §§2.1 and 2.5 and of the Downstream consumers paragraph). The description already says so.

## Previous findings

The previous review (of `7633b39`) had no finding and no small correction.

- N01 — not repaired: line 9333 still reads "Mathlib `AlgebraicGeometry.Scheme.Pullback`"; it lies in untouched text and is written again above as a format note.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3, relative representability (Kleiman Thm 4.18.5) | `g = id`; `X_red → X`; `S = Spec k` | identity map; kernel unipotent affine (Oort); `V = S` since `S` is a point | Agrees with `kleiman_picard` lines 1672–1676, printed p. 35; none |
| §7.10.3, field corollary | `T = P′` with universal point | fibre product `= Pic_{X/k}`; `P → P′` quasi-affine of finite type, so `P` locally of finite type | Follows; none |
| §7.10.3 Check 1 | `x : Spec k → P¹` | `Pic_{P¹/k} = ℤ`, `Pic_{Spec k/k} = 0`; fibre over `0` is `ℤ_k`, not quasi-compact | True; surjectivity needed |
| §7.10.3 Check 2 | nodal and cuspidal cubic | kernels `(k^× × k^×)/k^× = G_m` and `k[ε]^×/k^× = G_a`; fibres torsors, affine of finite type | True |
| §8.4, representability (Stacks 0D01) | `X = Spec k → B = A¹` (not flat) | `Hilb = Spec k ⊔ B`, locally of finite presentation | Agrees with Prop. 9.4 (source line 1177); none |
| §8.4, tangent space | `C = Spec k[x]/(x²) ⊂ A¹`; `C = X` in the nonflat example; `C = ∅` | `Hom((x²), k[x]/(x²))` of dimension 2 `= dim Hilb²(A¹)`; `Hom(0, k) = 0`; `Hom(O, 0) = 0` | True; `X_K` flat over `K` covers the flatness of Remark 7.10 |
| §8.4, torsor of lifts without flatness of `f` | lifts `K′_1, K′_2` of a flat quotient | `K′_i ∩ J·F = image of J ⊗ N` for both; difference in `Hom(N, Q ⊗ J)` | Holds; R01 concerns other inputs |
| §8.4, finite dimension | providers on the `*Needs:*` line | none states coherent finiteness on proper spaces; EnhancedDerivedSheaves §E1.9 does | R01 |
| §8.4 Checks | point on `P¹`; line in `P²`; `C² < 0` | `Hom(O(−1), k(C))` dim 1; `H⁰(O_C(1))` dim 2; `deg O_C(C) < 0` gives 0 | True |
| §9.12 `globalDivisionByGenerators`, `k = 1` | Koszul term of degree `p` | `K_Y ⊗ f^*(A − ℓD) ⊗ N^{ℓ−p}`; `H^{p−1} = 0` for `2 ≤ p ≤ min(m, n+1)` (nef and big) and `p ≥ n+2` (dimension) | Agrees with Ein–Lazarsfeld Prop. 1.1 (ii), source line 393 |
| §9.12, `k ≥ 2` induction | `(A − D, ℓ − 1)`, `k − 1` | `ℓ − 1 ≥ min(m + k − 2, n + k − 1)`; `(A − D) − (ℓ − 1)D = A − ℓD`; `ℓ − k ≥ 0` | Agrees with Prop. 1.2 (ii), source line 473; none |
| §9.12 Check 1 | `P¹`, `m = 2`, `ℓ = 2`, `a = 3`, `a = 2` | `a = 3`: linear forms `= x·k + y·k`; `a = 2`: `H⁰(O) = k`, `H⁰(O(−1))² = 0` | True; bigness needed |
| §9.12 Checks 2, 3 | point on `P¹`; reduced points, `m = n`, `ℓ = n + k − 1` | `I_1 = J`, `I_0 = O`; `K_(Y/X) = (n − 1)F`, `I_ℓ = I_Z^{ℓ+1−n} = I_Z^k` | True; ELS proof of Thm 2.2 (source line 297) |
| §9.10 nefness sentence | `O(n)` on `P¹`; `mA` and `m′A` | nef iff `n ≥ 0`; degree scales by `m`, so independent of `m` | Well defined; C01 names the Tau Ceti declaration |
| §§5.1, 9.10 corrected glosses | supplier headings | §1.14 "Groupoids in algebraic spaces and stabilizers"; §5.3 "The first Chern class"; §2.18 lists `projectionFormula` | Agree; none |
| Docstring: "none of these" at the pins | `IsNef`, big, multiplier ideal | `LineBundleClass.IsNef` present; no big classes; no multiplier ideals | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.1 | SchemeAndStackFoundations §§1.1, 1.14, 1.15, 1.18, 1.21 | yes | yes | gloss of §1.14 now matches its heading |
| §8.4 | SchemeAndStackFoundations §0.9 | yes | partly | limits of schemes; the space `X` needs §7.3 (R01) |
| §8.4 | SchemeAndStackFoundations §§1.9–1.11 | yes | partly | §1.11 is quasi-coherent modules; coherent finiteness is EnhancedDerivedSheaves §E1.9 (R01) |
| §9.10 (nefness sentence, two `*Needs:*` lines) | SchemeAndStackFoundations §5.3 | yes | yes | first Chern class and its degree on curves |
| §9.10 (`logFrobeniusSplitting` route) | SchemeAndStackFoundations §§0.29, 2.18 | yes | yes | §2.18 lists `projectionFormula` |
| §9.10 (`algebraicAdjointVanishing`) | SchemeAndStackFoundations §§2.2, 2.6, 2.20 | yes | yes | |
| §9.10 (`algebraicMultiplierIdeal`) | SchemeAndStackFoundations §§2.6, 2.18, 2.20 | yes | yes | |
| §9.10 (`uniformAdjointVeryAmpleness`) | SchemeAndStackFoundations §§2.6, 5.3, 5.8 | yes | yes | |
| §9.10 (`logDeRhamComplex`, `logFrobeniusSplitting`) | CrystallineCohomology §§CR.5:log-algebra.4, CR.5.1 | yes | yes | on `main`, not changed here; *Divisorial log structures* (regular Noetherian `X`, SNC `D`, chart `ℕ^s → O_X`), *Logarithmic differentials*, *Log de Rham complexes*, *Logarithmic Cartier isomorphism* (log smooth of Cartier type, characteristic p) |
| §9.10 (`logHodgeDegeneration`) | StableReduction Layer 2 | yes | yes | on `main`, not changed here; §2.1 states cohomology and base change and Grauert's theorem for proper morphisms over locally Noetherian bases, the "proper coherent base change" of the route |
| Downstream consumers | AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.5, 4.7 | yes | yes | those sections cite §7.10.3 and §8.4 |

- **Source locators checked against the text:** 6 (Kleiman Thm 4.18.5, p. 35; Stacks Prop. 99.9.4 and Remark 99.7.10, with Remarks 99.7.9 and 99.8.5 for the route; Ein–Lazarsfeld Props 1.1 (ii) and 1.2 (ii); Ein–Lazarsfeld–Smith, proof of Thm 2.2).
- **Seeded sample.** None of the fifteen targets lies in a changed or affected passage; the README flags no locator as unverified.
- **Library declarations opened at the pin:** 5 (`AlgebraicGeometry.Scheme.IsQuasiAffine`, `Mathlib/AlgebraicGeometry/QuasiAffine.lean`; `TauCeti.koszulComplex` and `TauCeti.koszulComplex.smul_homology_eq_zero`, elaborated with `#check`; `TauCeti.AlgebraicGeometry.LineBundleClass.IsNef`; Mathlib `AlgebraicGeometry.AlgebraicCycle`).
- **Cross-roadmap citations resolved:** SchemeAndStackFoundations (15 sections, on `main`; the pull request does not change it), CrystallineCohomology §§CR.5:log-algebra.4 and CR.5.1 and StableReduction Layer 2 (on `main`), EnhancedDerivedSheaves §E1.9, AlgebraicModuliForArithmeticGeometryPartII §§2.1, 2.5, 4.7 (at this head).
- **Record.** Against the merge base: 0 headings removed, 3 added, each at the end of its layer (§7.10.3 after §7.10.2, §8.4 after §8.3, §9.12 after §9.11); 9 layers kept under their ids; no Lean declaration added, removed or restated.
- **Automatic checks and elaboration.** The worker's run passed every check. Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 50, 75, 89, 121, 133) and nothing else. No declaration changed, so the one-tactic probe was not repeated.
- **Pull request text.** The description's sentences on this roadmap (the §9.10 projection formula, the three glosses, the nefness sentence, §9.12 from the family, §8.4 and §7.10.3 with their sources and their use by Part II, the docstring-only change of the Lean file, the shared id 7.10.3) agree with the head.
- **Downstream use.** Not repeated: a review of the change. The two new consumer statements were checked instead: Part II §4.7 uses §8.4's tangent space `Hom(I_C, O_C)`, and Part II §§2.1 and 2.5 use §7.10.3's field corollary; both are stated as used.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero; nothing shared. The Hilbert space of §8.4 and the relative representability of §7.10.3 are stated in no other roadmap (AlgebraicModuliForArithmeticGeometryPartII cites them); MultiplierIdealsOfPairsAndPointSeparation cites §9.12 as the general theorem and does not restate it. #4856 and #5289 share the id 7.10.3 (N02).

Source independence: changed passages only; 7 passages compared with 4 sources (Kleiman, Stacks, Ein–Lazarsfeld, Ein–Lazarsfeld–Smith), none shared beyond forced terminology (at most 7 consecutive words, "representable by quasi-affine … of finite type"); the induction on `k` in §9.12 is the roadmap's own, not the source's. Arrangement not compared: no layer added, removed or reordered.

Research link: §9.12 is Ein and Lazarsfeld's global division theorem (1999), the algebraic Skoda theorem behind their geometric effective Nullstellensatz; §7.10.3 is the Grothendieck–Raynaud relative representability behind Murre–Oort's Picard scheme of a proper variety (Kleiman 2005); §8.4 is the Hilbert space of the Stacks project. Rests on the README and the sources read.

## Not verifiable

- Raynaud's proof of the theorem of §7.10.3 (Kleiman's reference [Ra71], an exposé of SGA 6, Springer Lecture Notes 225): no legal copy found; only Kleiman's statement and attribution were read.
- Lazarsfeld 2004, *Positivity in Algebraic Geometry II*, §9.6 (secondary locator of §9.12): a paywalled book, recorded as uncertified; not read.
- The numbering of the published Inventiones version of Ein–Lazarsfeld 1999: the arXiv v3 is the version the reference line names and the one read.

## Source issues

- none

## For the human reviewers

- The decision on sections of the family that a general roadmap states in full was applied: §9.12 states Ein–Lazarsfeld's theorem in full, and MultiplierIdealsOfPairsAndPointSeparation 9.12 cites it on a `*Corollary of:*` line.
