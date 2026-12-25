# Review of NeronModelsAndSemistableAbelianVarieties (pull request #8864 at 7eb372a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 41 changed lines since `9b8bfb4`. The change is one supplier addition: §6.16 at the end of Layer 6, the localization description over a Dedekind scheme of finite type over `ℤ`. Its statement, its route and its three Checks are correct. The seven SchemeAndStackFoundations sections it cites exist and state what is used, and the consumer's two uses of it are covered. There is no finding. Four small corrections and one format note do not block:
- Milne's results, cited as the sources, cover only the abelian-variety cases.
- The number SchemeAndStackFoundations §2.27 is also claimed by two pull requests that merge first.
- Layer 6's lists do not record the new section.
- A clause on separatedness is vacuous.

Nothing is left for a human to decide.

## C01 — The source line of §6.16 cites, for a statement about every commutative group scheme locally of finite presentation, results that Milne proves only for abelian varieties

A reader who looks in Milne for the general statement will not find it. The sentence is "Sources: Milne, *Arithmetic Duality Theorems*, II, Lemma 5.5 and (5.5.1), pp. 201–202; I, Remark 3.10, p. 47; III, Proposition 9.2, pp. 295–296" (line 4161). Each of these covers a narrower case:
- II, Lemma 5.5 and (5.5.1) treat an abelian scheme over an open `U` of the curve or ring of integers of a global field, with henselian local fields (II, §2, p. 163, and §5, p. 197).
- I, Remark 3.10 treats an abelian variety over an excellent henselian discrete valuation ring with finite residue field.
- III, Proposition 9.2 treats the Néron model over a complete curve over a finite field, in flat cohomology. Its second sequence is the case of §6.16 in which "trivial at `Spec κ(v)`" means trivial in `H¹(κ(v), Φ_v)`.

None of them treats an arbitrary `A` or the sheaf `η_*A`. The route derives the general case visibly from the cited supplier sections, so no result is unsupported. The consumer's own text already says this correctly: its 2.1 writes "Compare Milne … for an abelian scheme over an open subscheme".

A repair would be: "Sources, for the abelian-variety cases: Milne, …, II, Lemma 5.5 and (5.5.1), pp. 201–202, for an abelian scheme over `B`; III, Proposition 9.2, pp. 295–296, for the Néron model over a complete curve over a finite field; I, Remark 3.10, p. 47, for the completion of an excellent henselian field. The general case is the route above."

## C02 — The number SchemeAndStackFoundations §2.27, which §6.16 cites twice, is also claimed by two pull requests that the description says merge first

After those pull requests merge, both citations would send a reader to an unrelated section. At this head, SchemeAndStackFoundations §2.27 is "Cohomology of henselian local rings with arbitrary coefficients", added by this pull request. At the head of #7685, §2.27 is "Godement cochains on the small étale site". At the head of #8268, it is "Generation along thickenings". The description's merge-order paragraph lists #7685 and #8268 among the pull requests on SchemeAndStackFoundations that must merge first.

By the rule for two adders of one id, the second to merge renumbers its addition and its citations. When this pull request is rebased, the henselian section takes the next free number. Both citations in §6.16 must then follow it: "(SchemeAndStackFoundations §2.27)" in the route (line 4151) and "2.27" on the *Needs:* line (line 4163).

## C03 — Layer 6's Dependencies, the supplier contracts and the consumers list do not record what §6.16 uses or who uses it

A reader who learns Layer 6's suppliers from these lists will not learn what §6.16 uses:
- **Layer 6 `### Dependencies` (line 4188).** It has a sentence for 6.15 ("Section 6.15 also uses …", line 4196) and none for 6.16.
- **`### From SchemeAndStackFoundations` (line 4755).** It lists §§0.12–0.14 and others, but not §§0.15, 0.31, 2.2, 2.15 or the new §2.27.
- **`## Downstream consumers` (line 4198).** It does not name DivisorClassesOnSurfacesOverFiniteFieldsPartIII, which cites §6.16 in its 2.1(d) and 2.3(b).

§6.16's own *Needs:* line is complete, so no statement and no scheduling is affected. A repair would add three things:
- a sentence at the end of the Dependencies paragraph: "Section 6.16 also uses SchemeAndStackFoundations §§0.13–0.15, 0.31, 2.2, 2.15 and 2.27";
- the same sections in the SchemeAndStackFoundations contract;
- a consumer bullet naming §6.16 (and §6.4b, which the consumer also cites).

## C04 — "Neither smoothness nor separatedness of `A` enters" (line 4145) suggests a case that cannot occur

Every group scheme over a field is separated (Stacks, Lemma 39.7.3 (047L)). Separatedness of `A` therefore never could enter, and the clause suggests that `A` might fail to be separated. A repair would be: "Smoothness of `A` does not enter (a group scheme over a field is automatically separated)."

## N01 — A negative control would show that the direct image cannot be replaced by a model

A Check could read: "For the sheaf `𝔾_(m,B)` in place of `η_*𝔾_m`, `H¹(B, 𝔾_m) = Pic B`, which is nonzero for `B` a projective curve over a finite field, maps to `H¹(Spec K, 𝔾_m) = 0`, so injectivity fails." The consumer's 2.1 already carries this control.

## Verified sound

| Statement | Instances tried | Values, this README | Values, source or other text | Result |
|---|---|---|---|---|
| 6.16 injectivity of `H¹(B, η_*A) → H¹(K, A)` | `A = 𝔾_m`; `B = Spec ℤ`, `A = ℤ/2` | `𝔾_m`: `0 → 0` (Hilbert 90). `ℤ/2`: `H¹(Spec ℤ, ℤ/2) = 0` injects into `ℚ^×/ℚ^×2` | Leray `0 → H¹(B, η_*A) → H¹(K, A) → H⁰(B, R¹η_*A)` | holds |
| 6.16 negative control | `𝔾_(m,B)` for `η_*𝔾_m`, `B` a projective curve | `Pic B` (degree map nonzero) maps to `0` | — | the direct image is needed (N01) |
| 6.16 bijection, constant coefficients | `B = ℙ¹` over `𝔽_q`, `q` odd, `A = ℤ/2` | `H¹ = ℤ/2` (constant class), nonzero at degree-1 points, so the first group is `0` | locally square everywhere implies square, so the second group is `0` | agree |
| 6.16 bijection, abelian scheme `𝒜/B` | Lang: `H¹(O^h_v, 𝒜) = H¹(κ(v), 𝒜_v) = 0` | every class is trivial at `κ(v)`; `H¹(B, 𝒜) ≅` classes trivial over every `K_v` | Milne II (5.5.1), p. 201 | agree |
| 6.16 bijection, Néron model, curve over `𝔽_q` | `H¹(O^h_v, 𝒜) = H¹(κ(v), Φ_v)` | first group `= ker(H¹(X, 𝒜) → ⊕ H¹(κ(v), Φ_v))` | Milne III, Proposition 9.2, second sequence: that kernel is `Ш` | agree |
| 6.16 step `H¹(K^h_v, A) ↪ H¹(K_v, A)` | `A = ℤ/2`, `v ∣ 2`; `A = μ_p`, char `p` | `ℤ/2`: `√a ∈ K_v` is algebraic over `K^h_v`, so it lies in `K^h_v`. `μ_p`: étale sheaf trivial, `0 → 0` | fppf `H¹(K, μ_p) = K^×/K^×p ≠ 0` | holds; restricting fppf to smooth `A` is right |
| 6.16 section step | `C` smooth over `O^h_v`, `C → Ô_v → κ(v)` | lift `s : C → O^h_v`; `K^h_v → C[1/ϖ] → K^h_v` is the identity, so `c = s^*(c|C[1/ϖ]) = 0` | SchemeAndStackFoundations §0.14, Elkik lifting | holds |
| 6.16 stalks of `R¹η_*A` | `O_v = ℤ_(p)`; the generic point | `ℤ_(p)^sh ⊗ ℚ = ℤ_(p)^sh[1/p] = K^sh` (DVR, uniformiser `p`); generic stalk `H¹(K^sep, A) = 0` | §2.15 limits; vanishing over a separably closed field | holds |
| 6.16 second step, `y` trivial on `O^h_v` | `j : Spec K^h_v → Spec O^h_v` | `(η_*A)|O^h_v = j_*A` (`A` lfp, `Spec K ×_B Spec O^h_v = Spec K^h_v`); `H¹(O^h_v, j_*A) ↪ H¹(K^h_v, A)` | §2.2 Leray for `j`; §2.27 | holds |
| 6.16 comparison with 6.4b | `B ⊆ Spec 𝒪_F` open, `A` abelian | second group `= ker(H¹(F, A) → ∏_{v∈B} H¹(F_v, A))` | 6.4b's `L_S(A)`, same definition; étale = fppf for smooth `A` | agree |
| 6.16 clause on separatedness (C04) | any group scheme over `K` | the clause allows non-separated `A` | Stacks 39.7.3 (047L): always separated | vacuous; C04 |
| 6.16 Check 1 | `A = 0` | all groups `0` | — | true |
| 6.16 Check 2 | divisor sequence `0 → 𝔾_m → η_*𝔾_m → ⊕(i_v)_*ℤ → 0` | `⊕ℤ ↠ Pic B` and `H¹(κ(v), ℤ) = 0` give `H¹(B, η_*𝔾_m) = 0`; `H¹(K, 𝔾_m) = 0` | — | true |
| 6.16 Check 3 | `deg v = 1, 2`; constant field containing `𝔽_(q²)` | degree 1: nonzero at `κ(v)` and at `K_v` (unramified quadratic); degree 2: both `0`; large constant field: both `0` everywhere | — | true |
| 6.16 sources (C01) | Milne I 3.10, II 5.5, III 9.2 at their printed pages | general commutative lfp `A`, étale `η_*A` | abelian scheme; abelian variety over a henselian DVR; Néron model over a complete curve | special cases only; C01 |
| Cited number §2.27 (C02) | heads of #7685 and #8268 | this head: henselian local rings, arbitrary coefficients | those heads: Godement cochains; generation along thickenings | collision; C02 |
| Headline `GoodIsogeny` (unchanged) | `f = 𝟙`; `f = [2]` on a split Tate curve | `𝟙`: `P ↔ P`; `[2]`: both sides false (multiplicative) | — | consistent |
| Headlines `LocalExistence`, `DedekindExistence` (unchanged) | `A = 0` | `X` = the base; generic fibre `Spec K`; one morphism on each side | — | consistent |
| Headline `EquationGoodComparison` (unchanged) | `y² = x³ − x` over `ℤ_(3)` | `Δ = 64`, a unit; the projective model is smooth | — | consistent |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.16 | SchemeAndStackFoundations §0.13 | yes, on `main` | yes: *henselization_recognition* identifies the henselization of `(R, m_v)` with `O^h_v` | |
| 6.16 | SchemeAndStackFoundations §0.14 | yes, on `main` | yes: *henselian_smooth_lifting* (Elkik) gives the section `C → O^h_v` | |
| 6.16 | SchemeAndStackFoundations §0.15 | yes, on `main` | yes: `popescu_desingularization` for a regular map of Noetherian rings | `O^h_v` Noetherian: Tau Ceti `TauCeti.Henselization.isNoetherianRing` |
| 6.16 | SchemeAndStackFoundations §0.31 | yes, on `main` | yes: *IsGRing.henselization_adicCompletion*: `R^h → R^∧` is regular for `R` of finite type over `ℤ` | |
| 6.16 | SchemeAndStackFoundations §2.2 | yes, on `main` | yes: Leray spectral sequence with edge maps, hence the five-term sequence for `η` and for `j` | |
| 6.16 | SchemeAndStackFoundations §2.15 | yes, on `main` | yes: `etale_cohomology_limits` (Stacks 09YQ); the colimit sheaf is `A` because `A` is lfp | |
| 6.16 | SchemeAndStackFoundations §2.27 | yes, added by this pull request | yes: restriction to the closed point is an isomorphism for every abelian sheaf on a henselian local ring | number collides (C02) |

- Source locators checked: 3, in Milne's text from the author's page: II, Lemma 5.5 and (5.5.1) (printed pp. 201–202); I, Remark 3.10 (printed p. 47, continuing to p. 48); III, Proposition 9.2 (printed pp. 295–296). The page numbers are right; the generality differs (C01). Also checked: Stacks, Lemma 39.7.3 (047L). The seeded sample (1.1, 2.3, 2.7, 2.9, 3.1, 3.7, 3.13, 4.1, 4.2, 4.4, 4.15, 6.2, 6.5, 6.11, 6.14) falls in no changed or affected passage.
- Library declarations opened at the pins: 1, Tau Ceti `TauCeti.Henselization.isNoetherianRing` (`TauCeti/RingTheory/Henselization/Noetherian.lean`).
- Cross-roadmap citations resolved: 7 SchemeAndStackFoundations sections. Six are on `main` and one is added by this pull request (table above). The consumer's citations of §6.16 were read in its 1.1, 2.1, 2.3, Dependencies and supplier contracts.
- Addition rules:
  - No gap wording, "must provide", HTML comment or record line in the added lines.
  - No old line changed.
  - §6.16 follows §6.15 in the same heading form and precedes `### Examples`; the number 6.16 is mentioned nowhere in the README on `main`.
  - No Lean declaration was added; no other open pull request adds a 6.16 here.
- Automatic checks: all passed at this head (the note on the bare `import Mathlib` is not raised). A re-run gave the same result, apart from the three files of DivisorClassesOnSurfacesOverFiniteFieldsPartIII. A run that is not told this folder is the pull request's own new roadmap reports those files as outside the folder. Elaboration of `Suggested.lean` (unchanged since the merge base) gives `sorry` warnings at lines 68, 83, 112 and 124 only. Its 5 elaborated types keep their binders.
- Dependency check: `depcheck: 130 roadmaps, 626 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9b8bfb474af4 (CYCLE, UNRESOLVED and HELD block)`.
- Duplication: no roadmap on `main` states the description for `η_*A` or Milne's II, Lemma 5.5 for Néron-type sheaves. Read for this: ArithmeticGaloisDuality, TateShafarevichFiniteness, EtaleCohomologyFoundations, NeronModelsAndSemistableAbelianVarietiesPartII and SelmerIwasawaCohomology. DivisorClassesOnSurfacesOverFiniteFields §4.2, at its open head, proves the abelian-variety, function-field case of the henselization–completion step. That roadmap is open and later than this one, so §6.16, once on `main`, is the general statement it can cite.
- Filed text: none found.

Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartIII 2.1(d) and 2.3(b) through §6.16, 5 clauses:
- `B` a base, or a window of it → §6.16's hypothesis: a regular integral curve over `𝔽_q`, of finite type over `ℤ` (the consumer's 1.1(a));
- `A` commutative, of finite type over `K` → §6.16, which allows lfp;
- `nis(F)`, the classes trivial at every `Spec κ(v)` → §6.16's first group;
- `Ш(A/K)` over all places → §6.16's second group, since the places are the closed points of the proper `B` (for a window `U`, its closed points);
- injectivity → §6.16.

Overlap check: read AbelianSchemesAndArithmeticModuli (on `main` and at the heads of #5447, #6719, #6810, #7682), FaltingsFinitenessAndIsogenyTheorems (on `main` and at #6810) and ArithmeticGaloisRepresentations (on `main`), which make up the three closest lists. None states a localization description of `H¹`, so §6.16 has one owner. Other pull requests changing this README:
- #6719 conflicts textually with this head; its copy of the README is older and adds no 6.16.
- #6810 and #8589 merge cleanly, and neither adds a 6.16.

No open pull request drops an id this README cites.

Source independence: changed passages only. 6 passages of §6.16 were set beside Milne, ADT (I, Remark 3.10; II, Lemma 5.5 with (5.5.1); III, Proposition 9.2) and Stacks, Lemma 39.7.3: the statement, the Leray step, the henselian step, the completion step, the sources sentence and the Checks. They share no run of words beyond formulas. Milne's proofs use Hochschild–Serre and Greenberg approximation; the route uses henselian lifting and Popescu. Largest share: Milne, ADT, 3 of 3 locators in §6.16. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 1–3 are the Néron-model and semistable-reduction theory of Bosch–Lütkebohmert–Raynaud (1990) and SGA 7 IX (1972) that Mazur (1977) uses in 6.4a–6.4c; §6.16 is the localization description of Ш (Milne, ADT, II Lemma 5.5, III Proposition 9.2) on which finiteness of Ш over global function fields builds. Rests on the README and Milne's text.

Scope: mainstream mathematics — Néron models: Bosch–Lütkebohmert–Raynaud (Springer, 1990), SGA 7 I (LNM 288, Springer, 1972), from the README's references; §6.16's abelian-variety case: Milne, Arithmetic Duality Theorems (Academic Press 1986; 2nd ed. 2006), II Lemma 5.5, III Proposition 9.2, venue read on its copyright page. No cited author is the pull request's author.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
