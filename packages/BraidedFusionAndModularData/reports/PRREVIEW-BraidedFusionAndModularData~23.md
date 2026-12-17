# Review of BraidedFusionAndModularData (pull request #6762 at c690a9f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 25 changed lines since `8cfa2e6`. The added §3.4 (factorization along a nondegenerate fusion subcategory, the double-centralizer relation and the Frobenius–Perron centralizer identity) was read against [DGNO] Theorems 3.10, 3.13, 3.14 and their proofs, and every statement in it is true as written; its two supplier citations resolve. One finding blocks: the `*Needs:*` line of §3.4 does not cover the proof of the Frobenius–Perron identity, on which the equivalence itself rests. There are three small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — The `*Needs:*` line of §3.4 omits everything the proof of `FPdim(D) FPdim(D′) = FPdim(C) FPdim(D ∩ C′)` rests on

An implementer who has built exactly what §3.4 lists (§§0.1, 0.2, 1.2, FiniteTensorAndExactModuleCategories §0.5, PivotalSpherical §6.4) cannot prove the identity, and without it the section's own route to the equivalence (full faithfulness plus equal FP dimension) does not close either. The section says "Supply the centralizer identities used by the proof" and names no input for them.

The only pivot-free proof in the cited source is [DGNO] §3.6 (DGNO lines 1477–1528; the same argument is [EGNO] Theorem 8.21.5 with Lemma 8.21.6). It uses, in order: the relative centre `Z_D(C)` (half-braidings against `D` only) identified with the dual of `D ⊠ C^op` acting on `C`; invariance of FP dimension under passing to the dual category, giving `FPdim Z_D(C) = FPdim(D) FPdim(C)`; surjectivity (dominance) of the restriction `Z(C) → Z_D(C)`; `FPdim Z(C) = FPdim(C)²`; the factorization equivalence of §1.2; and the join formula `FPdim(A) FPdim(B) = FPdim(A ∨ B) FPdim(A ∩ B)` for fusion subcategories whose simples commute up to isomorphism ([DGNO] Lemma 3.38). Of these only §1.2 is in the Needs line. The dual tensor category is TensorMoritaAndCentres §1.1 and Morita-dual FP invariance is its §3.1 ("Deduce Morita-dual FP invariance by Corollary 7.16.7 and Theorem 7.16.1"); the centre square is PivotalSpherical §11.6; the relative centre, the dominance of the restriction and the join formula are stated in no roadmap on main.

The smallest change: add TensorMoritaAndCentres §§1.1, 3.1 and PivotalSpherical §11.6 to the Needs line of §3.4, and name in §3.4, as targets of this section, the relative centre `Z_D(C)` with `FPdim Z_D(C) = FPdim(D) FPdim(C)`, the dominance of `Z(C) → Z_D(C)`, and the join formula with its commuting-simples hypothesis ([DGNO] Lemma 3.38 and §3.6). TensorMoritaAndCentres is already a supplier of §2.3, so no new edge between roadmaps arises. Nothing further is needed for `D″ = D ∨ C′`: apply the identity to `D ∨ C′` and to `D′` (both contain `C′`) to get `FPdim(D ∨ C′) = FPdim(D″)`, then use the inclusion and the equal-FP-dimension criterion of §1.2; a sentence saying so would keep that relation free of the categorical-dimension argument of [DGNO] Theorem 3.10.

## C01 — The relation `D″ = D ∨ C′` is [DGNO] Corollary 3.11, which the reference line of §3.4 does not list

§3.4 ends "References: [DGNO] Theorems 3.10, 3.13 and 3.14". Theorem 3.10(ii) gives only `D″ = D` under the hypothesis `D ⊇ C′` (DGNO line 1065); the unconditional `D″ = D ∨ C′` is Corollary 3.11 (DGNO line 1072), and the reading of "nondegenerate subcategory" as `D ∩ D′ = Vec` is Corollary 3.5. A reader who opens Theorem 3.10 for the stated relation finds a weaker one. Add "Corollaries 3.5 and 3.11" to that line. The [DGNO] entry under References still reads "Proposition 3.7 for the pivot-free general characteristic-zero criterion" only; a sentence at its end naming Theorems 3.10, 3.13, 3.14 for §3.4 would let the entry cover what the README cites.

## C02 — Two other open revisions of this roadmap state the same centralizer identities, and their heads conflict with this one

The open revision in pull request #6418 adds §4.2, "Centralizer dimensions and projective character criteria", which states `FPdim(D)FPdim(D′)=FPdim(C)FPdim(D∩C′)` and `D″=D` in the nondegenerate case from the same [DGNO] Theorems 3.10 and 3.14 (its README, line 341); a trial merge of that head with this one conflicts in `TauCetiRoadmap/BraidedFusionAndModularData/README.md`. The open revision in #6845 adds §§5.5–5.6 with the finite-tensor forms of the double-centralizer relation and of the factorization, and is reported to conflict in the same file. Whichever merges second would leave the identity stated twice in one roadmap. The description names neither. State in the description which of the three merges first; the later ones then cite the earlier section (§4.2 citing §3.4 for the FP identity, or the reverse) instead of stating it again, and §5.5–5.6 say in a clause that they extend §3.4 beyond the fusion case.

## C03 — §3.4 closes the layer on Gauss sums and the modular-group action, but its subject and all its inputs are Layers 0–1

§3.4 needs only §§0.1, 0.2, 1.2 and two supplier sections, and involves no twist, no S-matrix and no spherical structure; it is centralizer theory of the kind Layer 0 and §1.2 hold. A reader looking for the factorization under "fusion subcategories and centralizers" or "S-data and nondegeneracy" does not find it, and progress recorded by layer counts it under Gauss sums. It would sit more naturally at the end of Layer 1 as §1.3 (the id is free at this head), with the citation in G2TensorCategoryReconstruction §4.2 following; this is offered, not required.

## N01 — "These contracts apply in particular to a rank-two nondegenerate subcategory of a four-simple-object category" describes one consumer's case

The sentence is true but asks an implementer for nothing and reads as a note to one consuming roadmap. It would serve better as a Check with values: for `C = Fib ⊠ Fib` and `D = Fib ⊠ 1`, `D′ = 1 ⊠ Fib`, `FPdim(D) FPdim(D′) = (1+φ²)² ≈ 13.09 = FPdim(C)`, whereas for symmetric `C = D = Rep(C₂)` the identity reads `2·2 = 2·2` and fails without the factor `FPdim(D ∩ C′)`.

## N02 — "Nondegenerate" for a subcategory is used in §3.4 without the pivot-free meaning

§1.2 phrases nondegeneracy as `C′ ≃ Vec_k`; §3.4 would be self-contained with "nondegenerate, that is `D ∩ D′ ≃ Vec_k`" at first use.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.4: `D ⊠ D′ → C` is a braided equivalence for nondegenerate `D` | `D = Vec`; `C = Fib ⊠ Fib`, `D = Fib ⊠ 1`; toric code with `D = ⟨e⟩` (degenerate) | `Vec ⊠ C ≃ C`; ranks 2·2 = 4; degenerate control: `D′ = D`, `(e,e) ↦ 1`, not an equivalence | true; hypothesis needed; DGNO Thm 3.13(i), line 1085 | none |
| §3.4: `D′` nondegenerate iff `C` is | `C = Semion ⊠ Rep(C₂)`, `D = Semion`; `C = Fib ⊠ Fib` | `D′ = Rep(C₂) = C′`, both degenerate; `D′ = Fib`, `C′ = Vec`, both nondegenerate | true; DGNO Thm 3.13(ii), line 1086 | none |
| §3.4: `D″ = D ∨ C′` | symmetric `Rep(C₂)`, `D = Vec`; toric code, `D = ⟨e⟩` | `D″ = C′ = C = Vec ∨ C′`; `D″ = D`, `C′ = Vec` | true; DGNO Cor 3.11, line 1072 (not Thm 3.10) | C01 |
| §3.4: `FPdim(D)FPdim(D′) = FPdim(C)FPdim(D ∩ C′)` | toric code `D = ⟨e⟩`; `Rep(C₂)`, `D = Vec` and `D = C`; `Fib ⊠ Fib` | 2·2 = 4·1; 1·2 = 2·1; 2·2 = 2·2 (4 ≠ 2 without last factor); 3.618² = 13.09 | true; DGNO Thm 3.14, line 1099; proof inputs unlisted | R01 |
| §3.4: no pivotal hypothesis; characteristic zero | DGNO standing hypotheses | DGNO line 268: algebraically closed, characteristic 0; Thms 3.13, 3.14 for any braided fusion category | matches README | none |
| §3.4 route: full faithfulness plus equal FP dimension | `K ∩ C′ ⊆ K ∩ K′ = Vec` | `FPdim(K ⊠ K′) = FPdim(K)FPdim(K′) = FPdim(C)·1` | closes once the FP identity is available | R01 |
| §2.2 Verlinde (sample) | EGNO (8.54) | `Σ_X s_XY s_XZ s_XW* / dim X = dim(C) N_YZ^W` on both sides | agrees | none |
| §3.1 Gauss product (sample; Check on `Rep(C₂)`) | symmetric `Rep(C₂)`, `θ = 1` | `τ± = 2`, product 4, `dim = 2` | Check true: modular hypothesis needed | none |
| §3.2 (sample) | EGNO Thm 8.16.1, (8.63) | `(ST)³ = τ⁻S²`, `S⁴ = dim(C)² id`, `T = diag(θ⁻¹)` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 | FiniteTensorAndExactModuleCategories §0.5 | yes, on main | yes: `FPdim(C ⊠ D) = FPdim(C) FPdim(D)` | used for `FPdim(D ⊠ D′)` |
| §3.4 | PivotalSpherical §6.4 | yes, on main | yes: Deligne product of fusion categories is fusion, simples are pairs | braided refinement is §0.2 here |

- Source locators checked against the text: 22 (DGNO Thms 3.4, 3.10, 3.13, 3.14, Cors 3.5, 3.11, Prop 3.7, Lemmas 2.12, 3.38, §3.6; EGNO Def 8.20.1, Props 6.3.3, 8.6.3, 8.13.11, 8.14.2, 8.15.4, 8.20.12, Thms 7.16.6, 8.16.1, 8.20.7, Cors 8.14.4–5, 8.20.13–14, (8.49), (8.63), printed pp. 225–226 and 241–243); all eleven sampled sections' locators resolve.
- Library at the pin: no braided centralizer, transparent-centre or braided Deligne-product declaration under `TauCeti/CategoryTheory` or in Mathlib's `CategoryTheory`; §3.4 duplicates nothing there and is not statable at the pins (no declaration added, none required).
- Cross-roadmap citations resolved: 2 of §3.4 (table above); the consuming citation G2TensorCategoryReconstruction §4.2 → §3.4 uses the centralizer decomposition and the Deligne-product equivalence, which §3.4 states.
- Record: the README at the merge base has 4 layers and sections 0.1–3.3; the head keeps all of them line for line and adds §3.4 after §3.3; no id removed or changed.
- Dependency check: `depcheck: 38 roadmaps, 143 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 15 `sorry` warnings and nothing else. Automatic checks: all passed.
- Overlap check: read PivotalSpherical, ConcreteFusionCategories, ModularCategoryCongruenceAndGalois, QuantumGroupModularData; nothing shared (ConcreteFusionCategories §2.2 consumes the centralizer API; the others leave centralizers to this roadmap). Open revisions of this same roadmap: C02.
- Downstream use: G2TensorCategoryReconstruction §4.2, 3 clauses: nondegenerate rank-two subcategory → §3.4 hypothesis; its centralizer and the decomposition → §3.4 with §0.1; marked Deligne-product equivalence → §3.4 with §0.2.
- Pull request text: the description states the addition of §3.4 to this roadmap; no sentence about this folder is contradicted by the head.

Source independence: 5 passages of §3.4 compared with 2 sources (changed passages only; DGNO §3.2 and EGNO §8.21), none shared beyond formulas; largest share EGNO, 19 of 22 source citations; contents not compared (the diff adds, removes or reorders no layer).

Research link: §3.4 is Müger's decomposition of a braided fusion category along a nondegenerate subcategory in the pivot-free form of Drinfeld–Gelaki–Nikshych–Ostrik (2009), used in the classification of braided fusion categories and here by the G₂ small-level reconstruction; rests on the README's sources and DGNO §3.

## Not verifiable

- The conflict of the head of #6845 with this head: read from the overlap index and from both adding text before `## Checks`; no trial merge was possible (that head is not in the local repository).

## Source issues

- none

## For the human reviewers

- none
