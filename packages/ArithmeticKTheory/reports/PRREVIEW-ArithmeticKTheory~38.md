# Review of ArithmeticKTheory (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** A re-review of the 91 lines changed since `8eef106`. Accepted, with no finding. The one small correction of the previous review is repaired: the NormResidueIsomorphism contract now states §7.4's sheaf comparison over perfect fields and the isomorphism on cohomology in degrees p ≤ i over every field, which is what §7.4 says at this head. The other changed lines (Layer 9 with §9.1, its contract paragraph, the Soulé reference, the overview's layer count and `core = true`) come from the merge of `main` and are not changes of this pull request; §9.1 was checked against Soulé's text and the pinned Tau Ceti and is sound. Two format notes are carried, neither blocking, and one fact about the order of supply between roadmaps is left for the human reviewers.

## N01 — Six supplier names in code font are declared nowhere

`motivicCycles` and `motivicToK` (§5.2, line 1449, and the contract, line 5028), and `periodicEtaleK`, `etaleKComparison`, `etaleDescentFiltration` and `quillenLichtenbaumField` (lines 1522–1523 and 5032–5033), occur nowhere in KTheoryFiniteLocalFields' README or `Suggested.lean`; its §§3.0a and 6.5a give their constructions no such names, so a reader who searches the supplier for them finds nothing. One option is to say that they are labels for the constructions of §§3.0a and 6.5a; another is to drop the code font. The text is inherited from `main`.

## N02 — Untouched text: §7.5, Layer 7's Dependencies and the GeneralizedCohomology contract write "G3 item 9" beside "G3.9"

§7.5, Layer 7's Dependencies (line 3893) and the GeneralizedCohomology contract (line 5078) say "G3 item 9"; §7.5's *Needs:* line (line 3759) says "G3.9", which is how GeneralizedCohomology numbers that section. One form throughout would be easier to search. This is untouched text of `main`, for a separate pull request.

## Previous findings

The previous review (of `8eef106`) raised no finding (no R item). Its other remarks:

- C01 — repaired: "§7.4 the comparison `ℤ/m(i) ≃ τ≤i Rε_*μ_m^⊗i` on smooth schemes over a perfect field containing 1/m, with the isomorphism on cohomology in degrees p ≤ i over every field containing 1/m" (lines 5044–5046); agrees with NormResidueIsomorphism §7.4 at this head.
- N01 — not repaired: carried as N01.
- N02 — not repaired: carried as N02.

## Verified sound

| Statement | Instance | Values computed (one side / other side) | Result |
| --- | --- | --- | --- |
| Contract: §7.4, complexes over a perfect field with 1/m | k = 𝔽_p(t), p ∤ m; k = 𝔽_q | §7.4's second bullet opens "If k is perfect" / contract now says "perfect field" | agree; imperfect k no longer claimed |
| Contract: §7.4, isomorphism on cohomology for p ≤ i over every field with 1/m | X = Spec k, p = i = 1; X smooth, i = 1, p = 2 | `k×/k×ᵐ` / `H¹(k,μ_m)` (Kummer); `Pic(X)/m ↪ H²_ét(X,μ_m)`, cokernel `Br(X)[m]` | isomorphism for p ≤ i, only injective at i + 1; contract claims only p ≤ i |
| same, range not enlargeable | X = 𝔾_m over k = k̄, i = 0, p = 1 | `H^{1,0} = 0` / `H¹_ét(𝔾_m,ℤ/m) = ℤ/m` | contract's "p ≤ i" is the exact range |
| Contract: §7.3, every field F, m invertible, every n | F = 𝔽₅, m = 4, n = 1; F = ℝ, m = 2, n = 3 | `ℤ/4` / `H¹(Ẑ,ℤ/4) = ℤ/4`; `ℤ/2` on `{−1,−1,−1}` / `H³(ℤ/2,ℤ/2) = ℤ/2` | holds; §7.3 at this head states m ≥ 1 invertible, n ≥ 0 |
| §9.1 (from `main`), Gabber's bound `|H_k tors| ≤ b^a` | `ℤ →(b) ℤ` | `H₀ = ℤ/b`, order b / b¹ = b | attained |
| same | `ℤ² → ℤ²`, boundaries (2,1), (−1,2) | det = 2·2 − 1·(−1) = 5, order 5 / (√5)² = 5; max coordinate 2² = 4 < 5 | attained; Check's control correct |
| same, degenerate | `C_(k+1) = 0`; d = 0 with `C_k = ℤ` | torsion of `C_k` is 0, order 1 / b⁰ = 1; order 1 / b¹ ≥ 1 since b ≥ 1 | holds; b ≥ 1 is needed (Soulé's (16) takes Sup with 1) |
| §9.1 route: saturation mod chosen span embeds in `C_k ⧸ L` | L = S′ ⊕ U, U spanned by unit vectors, `(S⊗ℚ) ∩ (U⊗ℚ) = 0` | x = s′ + u in Sat(S) ∩ L gives u = 0, so Sat(S) ∩ L = S′ / `[C_k : L] = |det| ≤ ∏‖d(e)‖` | route sound; matches `Submodule.natCard_torsion_quotient_le_of_disjoint` |
| Tau Ceti paragraph: ℓ¹ form weaker than §9.1 | v = (2,1) | ℓ¹ norm 3 / Euclidean √5 ≈ 2.24; exponent a ≤ `|ι|` | as the contract says |

Statements the change does not touch stand as in the previous review, of `8eef106`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| contract, NormResidueIsomorphism subsection | NormResidueIsomorphism §7.3 | yes, at this head | yes | every field, m ≥ 1 invertible, n ≥ 0 |
| contract, NormResidueIsomorphism subsection | NormResidueIsomorphism §7.4 | yes, at this head | yes | complexes over perfect k; groups p ≤ q over every k: as the contract now says |
| contract, NormResidueIsomorphism subsection | KTheoryFiniteLocalFields §3.0b | yes, at this head | yes | heading "The norm-residue comparison on the shared complexes" |
| §9.1 and Layer 9 Dependencies | no other roadmap | — | — | Mathlib and Tau Ceti only |

- Source locators checked against the text: 2 (`soule-perfect-forms`, arXiv v1: Lemma 1 on printed p. 5, lines 175–182; Proposition 3, attributed to Gabber, on printed p. 6, lines 240–241, with b(k) defined as a Sup with 1 and a(k) the smaller cardinality, lines 227–239). Both as §9.1 cites them. Of the seeded sample, only §9.1 lies in changed text.
- Library declarations opened at the pin: `OrthonormalBasis.norm_det_le_prod_norm` and `Matrix.abs_det_le_prod_norm_toLp` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`); `Submodule.natCard_torsion_quotient_le_of_disjoint`, `Set.exists_natCard_torsion_quotient_span_le_prod`, `TauCeti.natCard_torsion_quotient_span_le_pow` (`TauCeti/Algebra/Module/Torsion/Cokernel.lean`), each with the statement the contract gives; Mathlib `AddSubgroup.index_eq_natAbs_det` (`Mathlib/LinearAlgebra/FreeModule/Finite/CardQuotient.lean`), `AddCommGroup.torsion` (`Mathlib/GroupTheory/Torsion.lean`).
- Cross-roadmap citations resolved at this head: NormResidueIsomorphism §§7.3 and 7.4 (that README changed since `8eef106`; both sections were reread, and its consumer lines still name ArithmeticKTheory for §§7.3–7.4); KTheoryFiniteLocalFields §3.0b (its changes since `8eef106` do not alter §3.0b's statement).
- Record: against the merge base the head keeps Layers 1–9 with their titles, adds one heading (the NormResidueIsomorphism contract), and changes no Lean declaration. Layer 9, §9.1, the Soulé reference and `core = true` are in the README and metadata at the merge base.
- Fingerprints: the record classifies the 63 units of this roadmap as editorial. Only §5.2 changes in its own text (the norm-residue citation is re-pointed to NormResidueIsomorphism §§7.3–7.4 and KTheoryFiniteLocalFields §3.0b; hypotheses and conclusions unchanged); the others change through the opening overview. Editorial is right; the check reads every entry as the record says.
- Dependency check: `depcheck: 55 roadmaps, 203 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s)` against the merge base.
- Automatic checks: all passed. `Suggested.lean` is unchanged since `8eef106`; `lake env lean` gives `declaration uses sorry` at lines 67, 73, 98 and 115 and nothing else. Nothing changed outside the fifteen folders and the record file this pull request owns.
- Pull request text: the title and the description's sentence on this roadmap ("the sections that use the norm residue theorem cite `NormResidueIsomorphism` §§7.3–7.4") agree with the head; the description states how the shared folder is ordered against the two other open pull requests that change it.

Overlap check: read KTheoryFiniteLocalFields, CyclotomicClassGroupsAndStickelberger, ArithmeticKTheoryPartII (the list by results is empty); the shared object the change touches is the norm-residue theorem, owned by NormResidueIsomorphism §§7.3–7.4 with KTheoryFiniteLocalFields §3.0b for its form on Bloch's complexes, and this roadmap cites both. Nothing else is shared.

Source independence: changed passages only. 4 passages compared (the repaired contract sentence, §9.1's statement, §9.1's route, the Tau Ceti paragraph for §9.1) with 1 source (`soule-perfect-forms`, §§2.1–2.2, pp. 5–6): none shared; §9.1's route (completion by unit vectors, index and determinant) is not the source's argument by arithmetic degrees. Against the merge base the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 5–6 compute the K-groups of S-integer rings through the motivic-to-K spectral sequence and the norm residue theorem of Rost and Voevodsky, as Rognes–Weibel (2000) do for the two-primary part and Weibel's K-book (2013, VI.4 and VI.8–9) for odd primes. This rests on the README's overview and §5.2, and on kbook VI.4.1.1 and VI.8.2.

Scope: mainstream mathematics — the pull request adds no section, target or source to this roadmap (Layer 9 and its Soulé reference, J. reine angew. Math. 517 (1999), are on `main`). Headline sources, venues read from their first pages: Borel, Ann. Sci. ÉNS (4) 7 (1974), 235–272; Rognes–Weibel, J. Amer. Math. Soc. 13 (2000), 1–54.

## Not verifiable

- The fourteen sampled targets other than §9.1 (2.1, 3.4, 4.4, 5.4, 5.5, 6.3, 6.5, 6.9, 6.12, 6.13, 8.1, 8.2, 8.9, 8.10) lie in text unchanged since `8eef106`, so this re-review does not check them.
- The journal pagination of Soulé's article (pp. 209–221) was not read: §9.1's locators are to the arXiv version 1, which was.
- Haesemeyer–Weibel, which NormResidueIsomorphism §§7.3–7.4 cite, is not in the sources cache; those sections were read as that roadmap states them.

## Source issues

- **Misprint** in soule-perfect-forms at §2.2, the display before (15) and the proof of Proposition 3, printed p. 6: the source says the boundary of a basis element σ is ∂(c), and later calls the boundary d; it should be ∂(σ), and ∂ throughout; affects nothing.

## For the human reviewers

- Supply order: §5.2 needs NormResidueIsomorphism, which needs SeveriBrauerVarietiesAndMerkurjevSuslin, which needs K2SymbolsBrauerPartII (merge order 227), itself a consumer of ArithmeticKTheory (160) in its §§5.0c and 5.0e. Acyclic by section, cyclic by roadmap; the dependency check does not report it.
