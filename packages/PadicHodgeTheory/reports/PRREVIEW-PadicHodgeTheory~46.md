# Review of PadicHodgeTheory (pull request #6712 at 774c744)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `4600424`. The change adds §3.8 (stability of the global semistable, potentially semistable and geometric conditions under direct sums, tensor products, duals and subquotients, preservation and detection of geometricity by finite restriction, and the test on one faithful representation) and four sentences in the Layer 3 Dependencies, the scope paragraph and two supplier paragraphs. Every statement of §3.8 and its three Checks hold on the instances computed, each cited section of ArithmeticGaloisRepresentations and ReductiveGroups states what §3.8 uses, and Milne's Corollary 4.13 and Theorem 4.14 (pp. 88–89) support the faithful-test route as written. There is no finding; there are three small corrections (one citation in §3.8, the title's wording, one untouched sentence of §4.4) and one format note, none blocking, and nothing is left for a human beyond the final approval.

## C01 — In §3.8 the descent clause for `E = ℚ̄_ℓ` cites ArithmeticGaloisRepresentations §2.10, which states it only for the semistable conditions

The last sentence of §3.8 (line 721), "for `E = ℚ̄_ℓ` the conditions are read on a descent to a finite coefficient field (ArithmeticGaloisRepresentations §§1.5 and 2.10)", also covers the de Rham condition inside geometricity. §2.10 at this head proves agreement with a descent only for *IsSemistableAt*, *IsSemistable* and *IsPotentiallySemistable* (its line 2320); for *IsGeometric* the statement that gives it is §5.13a's invariance under coefficient extension along `E ⊆ E'` (its line 3822). A reader proving the geometric half over `ℚ̄_ℓ` finds nothing in §2.10. Writing "§§1.5, 2.10 and 5.13a" there repairs it; the *Needs:* line already lists §5.13a.

## C02 — The title and the description call all seven sections definition sections, but PadicHodgeTheory §3.8 defines nothing

The title "seven definition sections" and the description's "Adds seven definition sections on Galois representations of number fields" count §3.8, which takes its three predicates from ArithmeticGaloisRepresentations §§2.10 and 5.13a and proves closure and restriction theorems about them. "Six definition sections and one section of stability theorems", or simply "seven sections", would describe the change.

## C03 — Untouched text: `README.md` §4.4, line 852, "those of §6.1" points at this roadmap's own §6.1

In §4.4, "finite coefficient and unramified base changes are those of §6.1" reads as this README's §6.1, the rational Fontaine–Laffaille comparison (line 1087). The sentence is about the Wach modules of PhiGammaModulesAndIwasawaCohomology §6.0, and the base changes meant are that roadmap's §6.1, "Unramified base and coefficient change". "are those of PhiGammaModulesAndIwasawaCohomology §6.1" would read correctly. The change does not touch or affect this sentence; it is for a separate pull request.

## N01 — The References entry for Milne, *Algebraic Groups* (2017), line 1655, names only Proposition 3.50

§3.8 now also cites Corollary 4.13 and Theorem 4.14 (pp. 88–89); adding them to the entry would keep the list in step with the text.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.8: semistability at `v ∤ ℓ` under ⊕, ⊗, dual, subquotient | `u = 1+n`, `n² = 0` on dim 2; `u⊗u`; `(u⁻¹)ᵀ`; a stable line | `u⊗u − 1 = n⊗1 + 1⊗n + n⊗n`, cube `0`, so 4th power `0`; `(u⁻¹)ᵀ = 1 − nᵀ`; line: `1` | holds | none |
| §3.8: `E`-linear operations at `v ∣ ℓ` | `[E:ℚ_ℓ] = 2`, `V`, `W` of `E`-dimension 1 | `V⊗_{ℚ_ℓ}W` of ℚ_ℓ-dim 4 surjects equivariantly onto `V⊗_E W` (dim 2); `Hom_E(V,E) → Hom_{ℚ_ℓ}(V,ℚ_ℓ)`, `f ↦ Tr∘f`, both dim 2, injective | holds, with BC Thm 5.2.1(2)–(3) | none |
| §3.8: potential semistability under ⊗ | `η₁` of `ℚ(i)/ℚ`, `η₂` of `ℚ(√−3)/ℚ`, odd `ℓ ≠ 3` | each trivial on its own field; both trivial on `G_{ℚ(i,√−3)}`, so `η₁⊗η₂` semistable there | holds; common extension needed | none |
| §3.8: geometricity under ⊕, ⊗, dual, subquotient | `χ_ℓ ⊗ η₁`; `⟨χ_ℓ⟩^s ⊕ 1` | `Ram ⊆ {2} ∪ {ℓ}`, de Rham at `ℓ` (weight 1); second: summand `⟨χ_ℓ⟩^s` not de Rham, sum not geometric, consistent with closure under subquotients | holds | none |
| §3.8: restriction preserves and detects geometricity | `η₁`, `F' = ℚ(i)`; `⟨χ_ℓ⟩^s`, `F' = ℚ(i)` | `Ram η₁ = {2} ⊆ Ram(η₁∣) ∪ ram(F'/ℚ) = ∅ ∪ {2}`; `⟨χ_ℓ⟩^s∣` has Sen weight `s ∉ ℤ` still | holds (BC Prop 6.3.8 both ways) | none |
| §3.8: one faithful `r` suffices | `G = 𝔾_m`, `r = id`; trivial `G`, `V_r = 0`; `G = GL₂`, `r = det` | `z^k = r^{⊗k}` (`k ≥ 0`), `(r^∨)^{⊗−k}` (`k < 0`); trivial `G`: `W` trivial, `a = b = 0`; `det` fails by Check 1 | holds; faithfulness necessary | none |
| §3.8: the pieces `det^{−e}·E[x_ij]_{≤d}` | action `x ↦ xg` | `det(xg)^{−e} = det(x)^{−e} det(g)^{−e}`, degree kept; degree-1 forms `≅ V_r^n`; `det ⊂` quotient of `V_r^{⊗n}`, `det⁻¹` of `(V_r^∨)^{⊗n}` | agrees with Milne Thm 4.14's proof | none |
| §3.8: descent clause for `E = ℚ̄_ℓ` | ArithmeticGaloisRepresentations §2.10 and §5.13a at this head | §2.10: semistable predicates only; §5.13a: coefficient-extension invariance of *IsGeometric* | citation incomplete | C01 |
| Check 1 | odd `ℓ`, `s ∈ ℤ_ℓ∖ℤ`, `ρ = ⟨χ⟩^s ⊕ ⟨χ⟩^{−s}` | `det∘ρ = ⟨χ⟩^{s−s} = 1`; Sen weights `±s ∉ ℤ`, so no Hodge–Tate periods | true | none |
| Check 2 | `η₁`, odd `ℓ`, `σ ∈ I_2` with `η₁(σ) = −1` | `(−1 − 1)¹ = −2 ≠ 0`, not unipotent; `η₁∣G_{ℚ(i)} = 1`; open kernel, `Ram = {2}`, unramified at `ℓ`: geometric | true | none |
| Check 3 | `η₁ ⊗ η₁` | `η₁² = 1` semistable; `η₁` not (Check 2) | true | none |
| Layer 3 Dependencies, scope paragraph, From ReductiveGroups, From ArithmeticGaloisRepresentations (lines 737, 1540, 1617, 1633) | against §3.8 and the cited sections | each names §3.8's inputs and nothing else; the scope clause "of the geometric condition under finite restriction" matches §3.8 (semistability is not detected: Check 2) | true | none |
| §4.4 "those of §6.1" (line 852) | this README's §6.1; PhiGammaModulesAndIwasawaCohomology §6.1 | here: Fontaine–Laffaille comparison; there: "Unramified base and coefficient change" | wrong pointer, untouched text | C03 |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration of the unchanged file | one `sorry` warning (line 70), no error | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.8 (line 721) | ArithmeticGaloisRepresentations §1.5 | yes, on `main` and at this head (line 535) | yes: finitely many objects and maps over `ℚ̄_ℓ` descend to one finite `E` | — |
| §3.8 (line 721) | ArithmeticGaloisRepresentations §2.2 | yes (line 1521) | yes: `Ram(ρ⊗ρ') ⊆ Ram ρ ∪ Ram ρ'`, `Ram(ρ^∨) ⊆ Ram ρ`, quotients; `I_L = I_K` for unramified `L/K` | — |
| §3.8 (line 721) | ArithmeticGaloisRepresentations §2.10 | yes, added by this pull request (line 2304) | yes: the predicates; restriction preserves semistability; agreement with descents for the semistable predicates | — |
| §3.8 (line 721) | ArithmeticGaloisRepresentations §5.13a | yes, added by this pull request (line 3810) | yes: *IsGeometric*, linear and `G`-valued (every `r`); coefficient-extension invariance; it leaves the stability statements to §3.8 | also needed in the `ℚ̄_ℓ` clause (C01) |
| §3.8 (line 721) | ReductiveGroups Layer 1 | yes, on `main` (line 1410 on) | yes: the regular representation as a comodule; faithful ⇔ closed immersion | the embedding `W ⊂ O(G)^{dim W}` is Milne Cor 4.13, cited at the claim |
| Layer 3 Dependencies (line 737) | ArithmeticGaloisRepresentations §§1.5, 2.2, 2.10, 5.13a; ReductiveGroups Layer 1 | yes | yes, as above | — |
| From ReductiveGroups (line 1617) | ReductiveGroups Layer 1 | yes | yes | — |
| From ArithmeticGaloisRepresentations (line 1633) | its §§1.5, 2.2, 2.10, 5.13a | yes | yes | — |

- Source locators checked against the text: 4. Milne 2017, Corollary 4.13 and Theorem 4.14 with its proof, printed pp. 88–89 (`milne` lines 3961–3994); BC Theorem 5.2.1, behind §3.1 (`BC` lines 2836–2853); BC Proposition 6.3.8, behind §3.3's finite-extension clause (`BC` lines 3339–3342).
- Seeded sample: §3.8 is the one target in changed text, checked above with the two statements of §§3.1 and 3.3 it rests on. The other fourteen targets lie in untouched text the change does not affect.
- Cross-roadmap citations resolved: the 8 rows above, ArithmeticGaloisRepresentations at this head and ReductiveGroups on `main` (`cd2c06e`); the pull request changes no file outside the two folders.
- Duplication: *GaloisRep.IsGeometric* and *GaloisRep.IsPotentiallySemistable* occur only in ArithmeticGaloisRepresentations and this README, on `main` and at the open heads; neither predicate is declared in the pinned Tau Ceti. ReductiveGroups Layer 1 cites Milne's Theorem 4.14 as a locator and states no generation target, so §3.8's derivation restates nothing. #4856 carries §3.8 with identical text, and #6292 carries both READMEs byte-identically, as the description says.
- The record: the same 10 layers at the merge base and at this head; one heading added, none removed or retitled; `Suggested.lean` unchanged. #4629 adds no §3.8. The description's merge-order block states the rebase rule for #4629 and #4856, whose heads conflict textually with this one.
- Dependency check: `depcheck: 39 roadmaps, 165 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` note is form and raises no remark. Elaboration of `Suggested.lean`: one `sorry` warning, no error. §3.8 is no headline and adds no Lean name, so the headline list, the docstring's not-statable list and the one-tactic probe are as accepted on `main`.
- Previous review of this folder (same head): no finding. Its three small corrections and one format note were rechecked independently and stand as C01–C03 and N01; C03's sentence is untouched text.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared. The objects of the change are the global semistable and geometric predicates, owned by ArithmeticGaloisRepresentations §§2.10 and 5.13a, and their stability, owned by this roadmap's §3.8; FiniteFlatGroupsAndIntegralPadicHodgeTheory's semistability is the local predicate.

Source independence: changed passages only; 7 passages (the §3.8 statement, its three Checks, the Dependencies, scope and two supplier sentences) compared with 2 sources (Milne 2017 pp. 88–89; BC Thm 5.2.1 and Prop 6.3.8), none shared beyond runs of four words the mathematics forces; largest share BC, about 61 of roughly 220 locators by an approximate count; contents not compared, the diff adding, removing or reordering no layer.

Research link: the headlines are Scholze's (2013) de Rham comparison with coefficients, the crystalline and semistable comparisons and the crystalline good-reduction criterion; §3.8 adds the closure properties of geometric representations in the sense of Fontaine–Mazur as Khare–Wintenberger 2009 (I), §5.1, use them. Rests on the README's summary and references and on ArithmeticGaloisRepresentations §5.13a.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
