# Design report: IndAndProObjectsPartII

## What the design covers

`packages/IndAndProObjectsPartII/design/README.md` and `design/plan.json` design Part II of
IndAndProObjects: morphisms of ind- and pro-objects and the prolongation of functors, for a category
`C` with morphisms in `Type v` and objects in any universe, on Mathlib's `Ind C` and Tau Ceti's
`TauCeti.Pro C`. Seven layers, 29 plan targets, no plan gaps:

- Layer 0 (new): §0.1, abelian categories and `GrpCat` are regular, and the kernel-pair image
  factorization of a regular category is functorial. The filed §3(c) asserts the two instances in
  passing; Mathlib's `CategoryTheory.Regular` has no instance at the pin, so they are a target.
- Layer 1 (filed §1): §1.1–§1.2 record Tau Ceti's Hom formula and maps to/from constants; §1.3 the
  ind-object Hom formula; §1.4 compactness/cocompactness for essentially small shapes and the
  finitely presentable ind-objects of an idempotent complete category; §1.5 composition and
  cancellation at a stage; §1.6 the unique additive structure on `Pro C` and `Ind C` for every
  preadditive `C`, with agreement with IndAndProObjects Layer 4 and Mathlib.
- Layer 2 (filed §2): the ind-pro Hom formula, composition, additivity, equality criterion.
- Layer 3 (filed §3(a)–(d)): Tau Ceti/Mathlib level representations and reindexing (§§3.1–3.2),
  Tau Ceti's mono/epi/iso statements plus the regular criterion (§3.3), the ind-object duals (§3.4).
- Layer 4 (filed §4): the isomorphism criterion for level maps (§4.1, §4.2), comparison with
  `TauCeti.Pro.isIso_lift_mapCone_iff`, `CategoryTheory.Functor.isIso_mapPro_map_lim_map`,
  `HasScaledProInverse`/`proIsomorphisms` (§4.3), calculus of witnesses over any index (§4.4).
- Layer 5 (filed §5 and §3(e)): `Pro Φ` (Tau Ceti) with the converse faithfulness/fullness (§5.1),
  `Pro α` (§5.2), `Ind Φ` and `Ind α` (§5.3), iterates along words (§5.4), the criterion for
  prolonged level maps (§5.5), finite diagrams (§5.6 = filed §3(e)).
- Layer 6 (filed §6): filtered colimits (§6.1), finite limits/colimits with `D` arbitrary,
  additivity, exactness, all small colimits (§6.2), adjunctions (§6.3), finite + existing filtered
  colimits ⇒ all existing colimits (§6.4).

Numbering: filed §N(x) = §N.m (m = position of x), §N = Layer N, as in the base design; single
exception filed §3(e) → §5.6 (its comparison functors are prolongations of evaluation functors and
their transformations, §§5.1–5.3; keeping it at 3.5 would put a Layer 3 section behind Layer 5). No
§3.5. IndAndProObjectsPartIII (the only consumer citing by clause) cites §1(b),(c),(d),(f), §5,
§5(a),(b),(c), §6(a),(b),(d) — none of them is moved.

Base: IndAndProObjects is a board design (board pull request of the DESIGN job, head `d8baf46d88`;
read into scratch). Its section ids follow the same lettered convention; every base id cited
(§§1.2, 1.3, 1.4, 2.3, 3.1, 3.2, 3.3, 4.1, 4.2, 4.3, 6.1, 6.3, 6.7) was checked against that README.
§2.3 is cited beyond the filed Needs (equivalence invariance, §5.6 statement 3).

## Ownership and duplication

Searched by object (`roadmaps grep -i --fixed`, one phrase per call, main and all open heads):
"regular category", "mapInd", "ind-pro", "pro-isomorphism", "level map", "prolongation",
"Ind(Pro", "isFinitelyPresentable_iff", "HasScaledProInverse", "finite_and_filtered", "Pro(Fun",
"Isaksen", "preadditive structure on Pro", "Pro.const", "ind-objects", "pro-objects". Findings:

- No roadmap on main, at an open head or on the board states a general `Ind Φ`, `Pro α`/`Ind α`,
  the prolongation of adjunctions, the additive structure of `Pro C`/`Ind C` for a merely
  preadditive `C`, the ind-pro Hom formula, the regular criterion, or the witness criterion.
- Regular categories: BicategoriesOfRelations (open head), DoubleCategoriesOfRelations and
  LogicFibrations plan `Regular (Type u)` and relations in a regular category; none states
  `Regular` for abelian categories or groups. LogicFibrations mentions groups as a regular example
  without a target. §0.1 is therefore stated here; Scope says it belongs with
  BicategoriesOfRelations Layer 4 (named in prose only, no supplier edge).
- AdicSpacesPartII §R0.19.9/§R0.19.11 plan the pro-category Hom formula and pro-group monos; Tau
  Ceti realises them; named in Scope only, as the base does.
- HigherLocalClassFieldTheoryKato §3.1 (on main) builds its own `ind(C)`/`pro(C)` of directed
  systems for Kato's categories; a different carrier, no overlap with these statements.
- EnhancedDerivedSheaves and PerfectoidSpacesPartII use Tau Ceti's `proIsomorphisms`; §4.3 compares
  with the Tau Ceti declarations, not with those roadmaps.
- InfinityCategoryTheory Parts treat ∞-categorical Ind; Scope excludes ∞-categorical Ind/Pro.
- Pinned libraries (read at the pins, files and lines in the supplier contracts): Tau Ceti has
  `CategoryTheory.Functor.mapPro` and `CategoryTheory.Equivalence.mapInd` only (no general
  `mapInd`, no `Pro α`); Mathlib's `Preadditive (Ind C)` needs `C` small with finite colimits;
  `CategoryTheory.Regular` has no instances. Tau Ceti files not named by the triage were read too
  (Pro/FiniteSystem.lean, Pro/Flatten.lean, Pro/Under.lean, Limits/Indization/Adjunction.lean):
  none states a target of this design.

`roadmaps overlaps IndAndProObjectsPartII` answers "No roadmap IndAndProObjectsPartII on main or in
an open roadmap pull request" (design stage), so overlaps rest on the greps above.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1(1) abelian ⇒ regular | abelian groups; epi `ℤ → ℤ/2` pulled back along `ℤ/2 → ℤ/2` | regular epi = epi (normal epi category), pullback of epi epi (`epi_pullback_of_epi_f`) | holds | none |
| 0.1(2) `GrpCat` regular | `x ↦ 2x` on `ℤ/4`; inclusion `{0,2} → ℤ/4` | factorization `ℤ/4 → ℤ/2 → ℤ/4` (1 ↦ 2); inclusion not surjective ⇒ not regular epi | holds | Check added |
| 0.1(3) functorial factorization | square `id`, `f = f′` | `t = id` unique | holds | none |
| 1.3 Ind Hom formula (variance) | `C` finite sets, `F_n = {0..n}`, `P` point | `Hom(y(P), “colim” F) = ℕ`; `Hom(“colim” F, y(P))` = 1; swapped formula gives 1 for the first | distinguishes | Check added |
| 1.3 on `F = G = {0..n}` | — | `lim_i colim_j Hom({0..i},{0..j}) = Hom(ℕ, ℕ)` | holds | Example |
| 1.4(1)(2) compactness | one-object index | reduces to fullness/faithfulness of `y` | holds | none |
| 1.4(4) essentially small | `ℕ` of `Type 0`, `v ≠ 0` | not small, essentially small | covered | Check added |
| 1.4(4) Pro, target constant | finite sets, `Z_k = c({0,1}ᵏ)`, target `P = lim Z` | `id_P` would give `pr_{k+1} = h ∘ pr_k` on `{0,1}ⁿ`: impossible | target must be constant | Check added |
| 1.4(5) idempotent complete | one object, `End = {1, e}` | retract `R`: `|End R| = 1`, `|End y(*)| = 2` | hypothesis needed | Check added |
| 1.5(1) composition | — | `π_k f′ f = c(h)π_j f = c(hg)π_i` | holds | none |
| 1.5(2) TFAE | tower `ℤ` along `×p`; tower `ℤ/pⁿ`; one-object index | `g = proj ℤ → ℤ/p`, `g′ = 0`: `g·p = 0`, so (c) fails, π_0 not epi; surjections: all π_i epi; one object: π iso | consistent | 3 Checks |
| 1.6 uniqueness (relative to `C`) | one object, `End = (ℤ, ·)`, σ swapping 2, 3 | `1 +′ 1 = σ⁻¹(2) = 3`; two structures on `Pro C` differing on `Hom(c(*), c(*))` | "for which c is additive" needed; no biproducts | Check added |
| 1.6 sum formula | `“lim” ℤ/pⁿ → c(ℤ/p)`, reps at stages 1, 2 | `f + f′ = c(2·proj)∘π_2 = 2f` | holds | Check added |
| 1.6 comparison with base §4 | two preadditive structures | zero morphisms equal (`HasZeroMorphisms.ext`: `0₁ = 0₁∘0₂ = 0₂`), then `subsingleton_preadditive_of_hasBinaryBiproducts` | holds; triage's zero-morphism worry settled | route sentence added |
| 1.6 biproducts | `C` finite coproducts | Ind C finite coproducts (Mathlib instance, line 248) + preadditive ⇒ biproducts | holds | none |
| 2.1 one-object `I` | `P = c(ℤ)`, `Q(k) = c(ℤ/pᵏ)`, `k ≥ 1`, along `×p` | `colim ℤ/pᵏ = ℤ[1/p]/ℤ`; limit instead: `ℤ/p` | holds / distinguishes | Check added |
| 2.4 one rep insufficient | `X_i = ℤ`, `Y_k = (ℤ → 0)` on `b₁ → b₀` | `“lim” Y_k ≅ c(ℤ)` (b₁ initial); `0` and `id` agree at `b₀` | as filed | Check (filed example) |
| 2.4 injective transitions | epi transitions ⇒ precomposition injective; mono ⇒ postcomposition injective | — | holds | none |
| 3.3 regular criterion "only if" | `φ = μ ∘ ε` levelwise | `Hom(“lim” E, c(T)) = colim Hom(E_k, T)` = equalizer (filtered colimits commute with equalizers) ⇒ `“lim” ε` regular epi; mono ⇒ iso | holds | Mathlib `colimitLimitToLimitColimit_isIso` added to Needs |
| 3.3 not "given representation" | zero-transition tower → 0 | no mono component, formal limit iso | consistent | Check added |
| 3.3 mono not epi | `GrpCat`, `c(2)` on `ℤ` | `c(q)c(2) = c(0)c(2)`, `c(q) ≠ c(0)` | consistent | Check added |
| 3.3 ⇄ 3.4 needs | section graph | would be a CYCLE | fixed: §3.4 cites the Tau Ceti declarations directly | Needs changed |
| 3.4 iso test | finite sets, `“colim”{0..n} → y({0})` | bijective from `y(∅)` (1 = 1), not from `y({0})` (ℕ vs 1) | all `A` needed | Check added |
| 4.1 witnesses (direction pinned) | zero-transition tower → 0; `×p` tower → 0 | witness `j = i+1`, `r = 0`: `r α_j = 0 = F(a)`, `α_i r = 0 = G(a)`; `×p`: needs `0 = pᵐ`, impossible | holds | Check added |
| 4.1 both identities needed | `0 → const ℤ` | left: `r α = id_0 = F(a)`; right: `0 ≠ 1 = G(a)`; not iso | left-only criterion wrong | Check added |
| 4.1 no additivity | sets, `F_n = {k ≥ n}` | set-limit ∅; `r ∘ α_j` constant ≠ inclusion | `“lim” F → c({0})` not iso | Check added |
| 4.1 one-object `I` | — | witness at `i` forces `a = id`, `r = α⁻¹` | α iso | stated |
| 4.1 necessity algebra | — | `r = r′G(e s)`: `r α_m = F(d s)`, `α_i r = G(d′ s′)` | verified | none |
| 4.2 | `ℤ → ℤ → ⋯` zero transitions | `r = 0`, formal colimit zero | holds | Check added |
| 4.3 scalar | scalar 0 | every level map has a 0-scaled inverse | scalar 1 essential | Check added |
| 4.3 abelian pro-iso | `×2` on `ℤ/2ⁿ`; `×2` on `ℤ/3ⁿ` | kernel `{0, 2ⁿ⁻¹}` pro-zero, cokernel `ℤ/2` constant not pro-zero; `ℤ/3ⁿ`: levelwise iso | consistent | Check added |
| 4.3 `isIso_lift_mapCone_iff` | cone as level map from `const V` | via `mkConstIso`: one-stage form of 4.1 | consistent | wording fixed ("after reindexing" removed) |
| 4.4(3) cancellations | symbolic | `t = F(a) s β_k`: `t α_k = F(ab)`, `α_i t = G(ab)`; `t = α_i r G′(b)`: `t β_k = G(ab)`, `β_i t = G′(ab)` | verified | none |
| 4.4(4) | symbolic | `r G(b)`: `r G(b) α_k = F(ab)`, `α_i r G(b) = G(ab)` | verified | none |
| 4.4(5) | `P(n) = 2n` on `ℕᵒᵖ` | take `k′ ≥ j` | hypothesis holds | Check added |
| 4.4(6) square condition | cospan `1 → 0 ← 2`, sets | α has witnesses; `lim F = ∅`, `lim G` = point | condition needed | Check added |
| 4.4 Layer example | reduction `ℤ/pⁿ⁺¹ → ℤ/pⁿ`; `×p: ℤ/pⁿ → ℤ/pⁿ⁺¹` | witness `j = i+1`, `r = id`; `×p` has cokernel `ℤ/p` constant | first iso, second not | first draft example was wrong (claimed `×p` iso); corrected |
| 5.1 converse | `c` fully faithful, `Pro Φ ∘ c ≅ c ∘ Φ` | faithful/full pass to Φ | holds | none |
| 5.2 | `Φ = Ψ = id` on abelian groups, `α = 2` | `Pro α = 2`; iso on `“lim” ℤ/3ⁿ`, not on `“lim” ℤ/2ⁿ` | distinguishes from "identity off constants" | Check added |
| 5.3 `Ind Φ ≠ y ∘ colim` | `Φ = id`, `F = (ℤ →p ℤ →p ⋯)` | `Hom(y(ℤ[1/p]), “colim” F) = colim Hom(ℤ[1/p], ℤ) = 0`; `y(ℤ[1/p])` has identity | distinguishes | Check added |
| 5.5 | `Φ = − ⊗ ℤ/p`, `×p` tower → 0 | `Φ(F(a)) = pᵐ ⊗ 1 = 0` (m ≥ 1): `r = 0` witness; no `Φ(α_i)` iso | strictly weaker than levelwise | Check added |
| 5.6(1) finiteness | `K` = discrete ℕ, `W_m(n) = {0}` (n < m), `{0,1}` (n ≥ m) | images in `∏ Hom(c{0}, c{0,1}) = {0,1}^ℕ` agree; reps differ at every stage | not faithful for infinite `K` | Check added |
| 5.6 universes | `K` with objects in a larger universe | `K ⥤ C` has morphisms in `Type (max u_K v)`, so `Pro(Fun(K, C))` needs `K` small | hypothesis "K small" needed | statement fixed |
| 5.6(3) loopless | walking isomorphism | loopless, not orderable; both sides ≃ `Pro C` | general form holds | clause added, Check |
| 6.1 only filtered | forgetful `Ab → Set` | `Ind Φ(y(0)) = y({0})`, not initial | finite colimits not preserved | Check added |
| 6.2 hypothesis on Φ | `Φ = − ⊗ ℤ/2` | `y(×2)` mono (base §6.4); `Ind Φ(y(×2)) = y(0)` not mono | needed | Check added |
| 6.2 `D` arbitrary | presheaf reflection argument | `Ind D → PSh(D)` fully faithful reflects limits; Yoneda preserves existing limits | holds | route sentence |
| 6.3 | free ⊣ forget | unit at `c(S)` = `c(S → ℤ[S])` (5.2 second item) | consistent | Check added |
| 6.4 | `FinSet ⊂ Set` | infinite set-colimit ⇒ no FinSet colimit (`2^|R| = 2^|L|` impossible); finite ⇒ same | preserves existing colimits | Check added |
| 6.4 empty family | — | colimit over `{∅}` of initial object is initial | holds | Check added |

## Notions moved down

None. No notion needed here is owned by a roadmap later in the merge order. The agreement of the
formal development's Kan-extension prolongations with those of Layer 5 (filed Conventions cite
IndAndProObjectsPartIII §1(c)) is not a prerequisite of any section: it is used only to read the
provenance of OAI26lib statements. It stays with Part III, and the README mentions it in the
Conventions (with a self-contained argument) and in Downstream consumers, never on a Needs line.

## Proposed Part IIs

None.

## Gaps

None (plan `gaps: []`). The only missing library facts (instances of `CategoryTheory.Regular`) are a
section of this roadmap (§0.1), whose natural owner, BicategoriesOfRelations, is an open pull
request and cannot supply.

## Sources

- OAI26lib (certified, author page, Apache-2.0): the eleven filed files were fetched at commit
  0364b3e through the sources service (cache only; the manifest keeps the ProIso.lean key). Every
  filed locator was matched to declarations (file line = extraction line − 4): e.g. ProIso.lean
  IsProIso (OAI26lib ProIso line 38), isIso_lim (line 148), IsProIso.isIso_pro (line 186);
  IndExact.lean Ind.map instances (IndExact extraction lines 186–198) and Pro.map instances
  (lines 313–325); All.lean preservesColimits_of_finite_and_filtered (All extraction line 82) and
  the Ind.map/Pro.map instances (lines 104–112).
- Isa02 (certified, arXiv v1): Theorem 3.1 (Isa02 line 187), Theorem 3.3 (line 216), Remark 3.5
  (line 266), §1 remark on ind-categories (line 77), §2 cofinal reindexing (line 166), §5 (line 363),
  Definition 8.1 (line 550). Theorem 8.2 (line 560) is not cited (false without idempotent
  completeness; §1.4's first Check is the ind-form counterexample).
- Stacks (certified; chapter Categories, same file as the base's entry): Definition 22.1 (Stacks
  line 1508), Remarks 22.4/22.5 (lines 1552, 1560), Definition 26.1 (line 1904), Lemma 26.2 (line
  1913).
- Gran21 (certified, arXiv v1, new entry): Definition 1.9 (Gran21 line 247), Examples 1.10 (line 250;
  groups line 267, abelian categories line 305), Theorem 1.11 (line 313).
- KS06 (uncertified, settled): cited only at §6.1 and Proposition 6.1.13, the places Tau Ceti's
  Pro/Hom.lean, Pro/Map.lean and Pro/LevelRepresentation.lean docstrings give; not read.
- Nothing requested: no `needs-references.toml` was written.

Classical citations: the OAI files give no literature citations. Facts for which no classical
locator was read and which therefore carry only the OAI26lib or Tau Ceti attribution and the
route: §1.5 (cancellation TFAE), §1.6 (additive structure without colimits, uniqueness), Layer 2
(ind-pro Hom formula), §3.3 (regular criterion), §4.1/§4.2 beyond the constant case of Stacks
Definition 22.1, §4.4 (witness calculus), §5.5, §6.2 with `D` arbitrary, §6.3 (prolongation of
adjunctions) and §6.4 without filtered colimits in `C`. Kashiwara–Schapira Chapters 6 and 8 and
Artin–Mazur's Appendix presumably contain several of them but could not be read; I take the
regular criterion, §6.2 for arbitrary `D` and §6.4 for `C` without filtered colimits to be new in
this form with the filed text.

## Dependency check

```
$ tauceti-roadmap … gate --candidate packages/IndAndProObjectsPartII/design/README.md --only IndAndProObjectsPartII --order board/merge-order/ORDER.txt --content content
candidate: IndAndProObjectsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 157 roadmaps, 1091 edges, 0 problem(s)
```

No UPWARD or CYCLE line. IndAndProObjects is in no list (board design), so the check ignores it;
the merge order must place this roadmap after IndAndProObjects.

## Section check

On the content checkout (main c36cd47): 48 findings, all `UNRESOLVED: … IndAndProObjects §x.y: no
roadmap has that name` — the base is a board design, not on main or in a roadmap pull request. No
CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The first version of the draft had a §3.3 ⇄ §3.4 need
cycle in its reasoning; it was removed before the check (§3.4 cites the Tau Ceti declarations).

Clone proof (precedent of earlier family designs): a `--shared` clone of content with the base
design README committed as `TauCetiRoadmap/IndAndProObjects/README.md` (+ metadata.toml):

```
sections: 0 finding(s) against 1b11ed9bee4e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Negative control (same clone, a copy of the README with `IndAndProObjects §3.97` added to §1.3's
Needs line):

```
UNRESOLVED: TauCetiRoadmap/IndAndProObjectsPartII/README.md:249: IndAndProObjects §3.97: not in the README
sections: 1 finding(s) against 1b11ed9bee4e
```

Other checks: `roadmaps resolve` lists only `IndAndProObjects §6.7` (board-only base) and no Lean
name; every backticked library name (119) was looked up in a declaration index of the pins (three
names generated by attributes or declared as `instance (priority := …)` confirmed by hand:
`CategoryTheory.Idempotents.isIdempotentComplete_of_abelian`,
`CategoryTheory.Limits.preservesColimitsOfShape_of_equiv` (`to_dual`),
`CategoryTheory.regularEpiCategoryOfNormalEpiCategory`). The design lane's README scans (latex,
layer ids, target ids, process residue, private paths, pull-request numbers, tex residue) are
clean; `validate_plan` reports no problem; the plan has no cycle among `target:` prerequisites
(three within-layer forward needs, 3.3→3.4, 4.3→4.4, 6.2→6.4, as in the README); `sources check`: 0
problems.

## Filed text

| Filed section | Where in the design | Status |
|---|---|---|
| Statement: Scope | Summary, Scope and ownership | reworded |
| Statement: Layers (1 = §§1–4, 2 = §§5–6) | Layers 1–4 and 5–6, plus Layer 0 | reworded: the roadmap's own layering, one layer per filed §, as in the base |
| Statement: T1/T2, Source lines | "route is complete" / "route, an outline"; "proved in OAI26lib" / "OAI26lib proves the case" | same (statuses carried; see Doubts) |
| Statement: General inputs | Exact supplier contracts | reworded |
| Statement: Notation and conventions (incl. IndAndProObjectsPartIII §1(c)) | Conventions; Downstream consumers | reworded; the Part III citation is carried in prose (Conventions, Downstream consumers) without a section id or Needs edge, Part III being later in the merge order and citing this Part's §5 for the same fact |
| §1(a) | §1.1 | cited: Tau Ceti `TauCeti.Pro.homStage`, `homEquiv`, `homEquiv_π_apply_eq_ι_iff`, `homEquiv_naturality`, `homStageMap_app_app_apply`, `homConstEquiv` (same statements) |
| §1(b) | §1.2 | cited: Tau Ceti `exists_π_comp_const_map_eq`, `π_comp_const_map_eq_iff`, `π_comp_const_map_map_eq_iff`, `constHomEquiv`, `constHomEquiv_symm_π` (same) |
| §1(c) | §1.3 | reworded |
| §1(d) | §1.4 | reworded; the fp-retract clause cited: Tau Ceti `CategoryTheory.Ind.isFinitelyPresentable_iff` |
| §1(e) | §1.5 | reworded |
| §1(f) | §1.6 | reworded |
| §2(a)–(d) | §§2.1–2.4 | reworded |
| §3(a) | §3.1 | cited: Tau Ceti `exists_nonempty_arrow_mk_iso_lim_map`, `levelArrowIso`, `exists_nonempty_iso_comp_lim`, `exists_cofinite_directed_nonempty_iso_comp_lim`; Mathlib `CategoryTheory.Ind.exists_nonempty_arrow_mk_iso_ind_lim` |
| §3(b) | §3.2 | cited: Tau Ceti `reindex`, `isIso_reindex`, `inv_reindex_π_eq_π_comp_const_map`, `initial_toStructuredArrow` |
| §3(c) | §3.3 (and §0.1) | cited for the Tau Ceti statements; regular criterion reworded; the clause "abelian categories and the category of groups are regular" is proved in §0.1 and used in §3.3(4) (moved) |
| §3(d) | §3.4 | reworded |
| §3(e) | §5.6 | moved: its comparison functors are built from §§5.1–5.3 |
| §4(a) | §4.1 | same (reworded only in notation) |
| §4(b) | §4.2 | same |
| §4(c) | §4.3 | reworded |
| §4(d)(1)–(7) | §4.4(1)–(7) | reworded |
| §5(a) | §5.1 | cited: Tau Ceti `CategoryTheory.Functor.mapPro` and its API (the part before the converse sentence); converse reworded |
| §5(b) | §5.2 | reworded |
| §5(c) | §5.3 | reworded |
| §5(d) | §5.4 | reworded |
| §5(e) | §5.5 | reworded |
| §6(a) | §6.1 | reworded |
| §6(b) | §6.2 | reworded |
| §6(c) | §6.3 | reworded |
| §6(d) | §6.4 | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References, sources.toml | reworded |

## Beyond the filed text

- Layer 0, §0.1: the regularity of abelian categories and of groups as a target with a route, and
  the functorial kernel-pair factorization used in §3.3's route; source Gran21.
- §5.6 statement 3: the general form for finite loopless `K` (Isa02 Theorem 3.1), deduced from the
  filed statement 2; filed statement 2 stays.
- Checks in every new section (listed in the adversarial table), Examples per layer, and the
  Conventions items "direction of witnesses" and "additive structures are named".
- Route details not in the filing: `CategoryTheory.Limits.HasZeroMorphisms.ext` for the comparison
  in §1.6; `TauCeti.Pro.mkConstIso` for the comparison in §4.3; Mathlib
  `CategoryTheory.Limits.colimitLimitToLimitColimit_isIso` in §3.3 and §5.6;
  `CategoryTheory.Adjunction.mkOfUnitCounit` in §6.3; IndAndProObjects §2.3 in §5.6.
- Sources Stacks (Definition 22.1, Remarks 22.4–22.5, Definition 26.1, Lemma 26.2) and Gran21;
  further Isa02 locators (§§1, 2, 3, 5, Theorem 3.3, Definition 8.1); KS06 cited at §6.1 instead of
  Theorem 6.1.8.
- `## Downstream consumers` lists the filed consumers with the layers each uses.

## Doubts about the filed text

Statuses are carried as filed ("proved in OAI26lib" where the filing says `general:`); the following
`general:` locators do not bear out the filed generality when opened:

1. IndExact.lean lines 182–190 and 309–317 (filed: general for §6(b), finite limits and finite
   colimits): the instances for Ind.map and Pro.map assume `[HasFiniteLimits D]`, respectively
   `[HasFiniteColimits D]` (IndExact extraction lines 186–194 and 313–321), while §6(b) drops any
   hypothesis on `D`.
2. All.lean lines 100–108 (filed: general for §6(b), all small colimits and limits): the instances
   assume `[HasFiniteColimits D]`, respectively `[HasFiniteLimits D]` (All extraction lines 104–112).
3. All.lean lines 78–93 (filed: general for §6(d), the global statements):
   preservesColimits_of_finite_and_filtered assumes `[HasFilteredColimitsOfSize.{w, w} C]` (All
   extraction lines 82–88), while §6(d) says `C` need not have filtered colimits.
4. ProIso.lean lines 32–166 (filed: general for §4(d)(1)–(6), the limit form of (6)): isIso_lim
   assumes `[IsCofilteredOrEmpty I]`, stronger than the square condition of (6), and that both
   limits exist (ProIso extraction lines 124–148); it proves that `lim F → lim G` is an isomorphism,
   not the bijection of cones nor "F has a limit iff G has one".
5. ProIso.lean lines 182–186 (filed: general for §4(d)(7)): IsProIso.isIso_pro assumes
   `[IsCofilteredOrEmpty I]` and `[HasLimitsOfShape I (Pro C)]` (ProIso extraction lines 186–190),
   stronger than (7)'s "I as in (6) and `c ∘ F` or `c ∘ G` has a limit"; for `I` small cofiltered,
   the case used for the sufficiency in §4(a), it is general.

No plain slip was found: every filed Tau Ceti and Mathlib name exists at the pins, with the
statement the filing describes, including the instance at `TauCeti/CategoryTheory/Presentable/Ind.lean`
line 61 and `CategoryTheory.IsFiltered.final_fst`/`final_snd` at `Mathlib/CategoryTheory/Filtered/Final.lean`
lines 522 and 524.
