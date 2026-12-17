# Review of BraidedFusionAndModularData (pull request #6762 at b92a213)

**Verdict:** needs changes

**Summary.** An incremental re-review: this folder is unchanged since the head `c690a9f` of the previous review (the pull request's newer commit touches only G2TensorCategoryReconstruction), so the one blocking finding stands as it was: the `*Needs:*` line of §3.4 does not cover the proof of the Frobenius–Perron centralizer identity, on which the section's own route to the equivalence rests. Its repair is corrected in one point here: the relative centre is already stated in OcneanuRigidity §1.1 on main and is cited, not stated again. Three small corrections and two format notes are carried over, none blocking; nothing is left for a human to decide.

## R01 (P2) — The `*Needs:*` line of §3.4 omits everything the proof of `FPdim(D) FPdim(D′) = FPdim(C) FPdim(D ∩ C′)` rests on

An implementer who has built exactly what §3.4 lists (line 263: "§§0.1, 0.2, 1.2; FiniteTensorAndExactModuleCategories §0.5; PivotalSpherical §6.4") cannot prove the identity, and without it the section's route to the equivalence (full faithfulness plus equal FP dimension) does not close. The section says "Supply the centralizer identities used by the proof" and names no input for them.

The only pivot-free proof in the cited source is [DGNO] §3.6 (DGNO lines 1477–1528). It uses, in order: the relative centre `Z_D(C)` (half-braidings against `D` only), identified with the dual of `D ⊠ C^op` acting on `C`; invariance of FP dimension under passing to the dual category, giving `FPdim Z_D(C) = FPdim(D) FPdim(C)` (equation (56)); dominance of the restriction `Z(C) → Z_D(C)`; `FPdim Z(C) = FPdim(C)²`; the factorization equivalence of §1.2; and the join formula `FPdim(A) FPdim(B) = FPdim(A ∨ B) FPdim(A ∩ B)` for fusion subcategories whose simples commute up to isomorphism (Lemma 3.38). Of these only §1.2 is in the Needs line. On main: the relative centre of a monoidal functor is OcneanuRigidity §1.1 (take the inclusion `D → C`); the dual tensor category is TensorMoritaAndCentres §1.1 and Morita-dual FP invariance its §3.1; the centre square is PivotalSpherical §11.6. TensorMoritaAndCentres §3.1 states dominance only for the forgetful functor `Z(C) → C`; the dominance of `Z(C) → Z_D(C)`, the value `FPdim Z_D(C)`, and the join formula are stated in no roadmap on main.

The smallest change: add OcneanuRigidity §1.1, TensorMoritaAndCentres §§1.1, 3.1 and PivotalSpherical §11.6 to the Needs line of §3.4, and name in §3.4, as targets of this section, `FPdim Z_D(C) = FPdim(D) FPdim(C)`, the dominance of `Z(C) → Z_D(C)`, and the join formula with its commuting-simples hypothesis ([DGNO] Lemma 3.38 and §3.6). OcneanuRigidity does not cite this roadmap and TensorMoritaAndCentres is already a supplier of §2.3, so no cycle arises. (The previous review said that no roadmap on main states the relative centre; OcneanuRigidity §1.1 does, so it is cited and not stated again.) Nothing further is needed for `D″ = D ∨ C′`: apply the identity to `D ∨ C′` and to `D′` to get `FPdim(D ∨ C′) = FPdim(D″)`, then use the inclusion and the equal-FP-dimension criterion of §1.2.

## C01 — The relation `D″ = D ∨ C′` is [DGNO] Corollary 3.11, which the reference line of §3.4 does not list

§3.4 ends "References: [DGNO] Theorems 3.10, 3.13 and 3.14". Theorem 3.10(ii) gives only `D″ = D` under the hypothesis `D ⊇ C′` (DGNO line 1065); the unconditional relation is Corollary 3.11 (DGNO line 1072), and the reading of "nondegenerate" as `D ∩ D′ = Vec` is Theorem 3.4 with Corollary 3.5. Add "Corollaries 3.5 and 3.11" to that line. The [DGNO] entry under References still names Proposition 3.7 only; a sentence at its end naming Theorems 3.10, 3.13, 3.14 for §3.4 would let it cover what the README cites.

## C02 — Two other open revisions of this roadmap state the same centralizer identities, their heads conflict with this one, and the description names neither

The open revision "Add finite and fusion tensor-category roadmap extensions" adds a §4.2 stating `FPdim(D)FPdim(D′)=FPdim(C)FPdim(D∩C′)` and `D″=D` from the same [DGNO] theorems, and the open revision "Central Hopf quotients and finite ribbon centralizers" adds finite-tensor forms of the double-centralizer relation and of the factorization; both still conflict with this head in `TauCetiRoadmap/BraidedFusionAndModularData/README.md`. Whichever merges second would leave the identity stated twice in one roadmap. State in the description which of the three merges first; the later ones then cite the earlier section instead of stating the identity again.

## C03 — §3.4 closes the layer on Gauss sums and the modular-group action, but its subject and all its inputs are Layers 0–1

§3.4 involves no twist, no S-matrix and no spherical structure; it is centralizer theory of the kind Layer 0 and §1.2 hold, and progress recorded by layer counts it under Gauss sums. It would sit more naturally at the end of Layer 1 as §1.3 (the id is free at this head), with the citation in G2TensorCategoryReconstruction following; this is offered, not required.

## N01 — "These contracts apply in particular to a rank-two nondegenerate subcategory of a four-simple-object category" describes one consumer's case

It would serve better as a Check with values: for `C = Fib ⊠ Fib`, `D = Fib ⊠ 1`, `D′ = 1 ⊠ Fib` and `FPdim(D) FPdim(D′) = (1+φ²)² ≈ 13.09 = FPdim(C)`; for symmetric `C = D = Rep(C₂)` the identity reads `2·2 = 2·2` and fails without the factor `FPdim(D ∩ C′)`.

## N02 — "Nondegenerate" for a subcategory is used in §3.4 without the pivot-free meaning

§3.4 would be self-contained with "nondegenerate, that is `D ∩ D′ ≃ Vec_k`" at first use.

## Previous findings

- R01 — not repaired: line 263 still reads "*Needs:* §§0.1, 0.2, 1.2; FiniteTensorAndExactModuleCategories §0.5; PivotalSpherical §6.4." Raised again as R01, with the relative centre now cited from OcneanuRigidity §1.1.
- C01 — not repaired: "References: [DGNO] Theorems 3.10, 3.13 and 3.14". Carried as C01.
- C02 — not repaired: the description names neither other open revision; both still conflict. Carried as C02.
- C03 — not taken up (it was offered): §3.4 still closes Layer 3. Carried as C03.
- N01 — not repaired: the sentence stands at lines 280–281. Carried as N01.
- N02 — not repaired: "a full nondegenerate fusion subcategory D" without the meaning. Carried as N02.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §3.4: `FPdim(D)FPdim(D′) = FPdim(C)FPdim(D ∩ C′)` | toric code, `D = ⟨e⟩`; `Rep(C₂)`, `D = Vec`, `D = C`; `Fib ⊠ Fib`, `D = Fib ⊠ 1` | 2·2 = 4·1; 1·2 = 2·1; 2·2 = 2·2 (4 ≠ 2 without last factor); 3.618² = 13.09 | true; DGNO Thm 3.14, line 1099; proof inputs unlisted | R01 |
| R01 input: `FPdim Z_D(C) = FPdim(D)FPdim(C)` | `D = Vec`; `D = C = Vec(C₂)` | `Z_Vec(C) = C`: `FPdim(C) = 1·FPdim(C)`; `Z(Vec(C₂))` toric code: 4 = 2·2 | true; DGNO (56), line 1506; carrier is OcneanuRigidity §1.1 | R01 |
| R01 input: join formula, DGNO Lemma 3.38 | toric code: `A = ⟨e⟩, B = ⟨m⟩`; `A = B = ⟨e⟩`; `A = Vec` | 2·2 = 4·1; 2·2 = 2·2; 1·FPdim(B) = FPdim(B)·1 | true under commuting simples (line 1480); in no Needs item | R01 |
| §3.4: `D″ = D ∨ C′` | `Rep(C₂)`, `D = Vec`; toric code, `D = ⟨e⟩` | `D′ = C`, `D″ = C′ = C = Vec ∨ C′`; `D′ = D`, `D″ = D`, `C′ = Vec` | true; DGNO Cor 3.11, line 1072 (not Thm 3.10) | C01 |
| §3.4: `D ⊠ D′ → C` braided equivalence for nondegenerate `D` | `Fib ⊠ Fib`, `D = Fib ⊠ 1`; toric code, `D = ⟨e⟩` (degenerate control) | ranks 2·2 = 4; control: `D′ = D`, `(e,e) ↦ 1`, not faithful on simples | true; hypothesis needed; DGNO Thm 3.13(i), line 1085 | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `c690a9f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.4 | FiniteTensorAndExactModuleCategories §0.5 | yes, on main | yes: `FPdim(C ⊠ D) = FPdim(C) FPdim(D)` | reopened at this round |
| §3.4 | PivotalSpherical §6.4 | yes, on main | yes: Deligne product of fusion categories is fusion, simple classes are pairs | reopened at this round |

- Source locators checked against the text this round: 7 (DGNO Thms 3.10, 3.13, 3.14, Cors 3.11, 3.12, Lemma 3.38, §3.6 with (56)–(59)).
- Cross-roadmap sections opened on main: FiniteTensorAndExactModuleCategories §0.5, PivotalSpherical §§6.4, 11.6, TensorMoritaAndCentres §§1.1, 3.1, OcneanuRigidity §1.1 (no citation of this roadmap in OcneanuRigidity, so no cycle).
- Folder diff since `c690a9f`: empty. The newer commit changes only `TauCetiRoadmap/G2TensorCategoryReconstruction/README.md` (the pull request's own folder), where the citations of this roadmap (§§0.1, 0.2, 2.3, 3.1, 3.3, 3.4) all exist at this head.
- Dependency check: `depcheck: 39 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by the pull request): exit 0, 15 `sorry` warnings and nothing else. Automatic checks: all passed.
- Overlap check: read PivotalSpherical, ConcreteFusionCategories, ModularCategoryCongruenceAndGalois, QuantumGroupModularData; nothing shared. Open revisions of this same roadmap: C02.
- Pull request text: the description states that §3.4 is supplied to this roadmap in the same pull request, which the head bears out; what it leaves unstated is in C02.

Source independence: changed passages only; the diff of this folder since `c690a9f` is empty, so no new passage was compared (the 5 passages of §3.4 compared with DGNO and EGNO in the previous review stand, none shared beyond formulas); largest share EGNO, 19 of 22 source citations; contents not compared (no layer added, removed or reordered).

Research link: §3.4 is Müger's decomposition of a braided fusion category along a nondegenerate subcategory in the pivot-free form of Drinfeld–Gelaki–Nikshych–Ostrik (2010), used in the classification of braided fusion categories and here by the G₂ small-level reconstruction; rests on the README's sources and DGNO §3.

Scope: mainstream mathematics — the added §3.4 is Theorems 3.13 and 3.14 and Corollary 3.11 of Drinfeld–Gelaki–Nikshych–Ostrik, Selecta Math. (N.S.) 16 (2010), 1–119 (venue verified from the DOI registry record; text read in the arXiv version); the roadmap's other targets rest on Etingof–Gelaki–Nikshych–Ostrik, AMS Surveys 205 (2015). No cited author matches the pull request's author.

## Not verifiable

- The conflicts of the two other open revisions with this head: taken from the index of open pull requests at their heads; no trial merge was made this round.

## Source issues

- none

## For the human reviewers

- none
