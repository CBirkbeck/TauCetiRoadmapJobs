# Review of InfinityCategoryFoundations (pull request #5273 at c5f5a3e)
Folder: `TauCetiRoadmap/InfinityCategoryTheory/InfinityCategoryFoundations/`
**Verdict:** needs changes

**Summary.** Changes are needed, on two points. The mathematics of the fifteen sampled sections and of every statement of the Lean file is sound, all 1,831 Kerodon and 115 HTT locators resolve, and four of the five earlier findings are repaired; but Layers 3 and 10–13 are still Kerodon §3.5 and §4.6–§4.9 section for section under Kerodon's titles, and §7.1.1 defines isofibrations of categories a second time, under the name that ModelCategoryTheory, Part AccessibleLimits §3.2.1 on main already gives them. There are two small corrections and two format notes, none blocking, and three questions for the human reviewers (the status of Kerodon as main source, the second pull request for this folder, texts not read).

## R01 (P2) — Layers 3 and 10–13 are Kerodon §3.5 and §4.6–§4.9, subsection for subsection, under Kerodon's titles

A roadmap's layers are what its final targets need, and none is a source's section. The earlier finding on this is partly repaired: the sentences saying the text follows Kerodon are gone, and Layers 4–9 are now the roadmap's own (categorical models gathered in Layer 4, the three fibration sections merged in Layer 5, topology in Layer 6, the Joyal structure built in Layer 7). The rest is unchanged. Set beside the contents pages of the Kerodon PDF: Layer 3 §3.1–§3.9 ↔ 3.5.1–3.5.9; Layer 10 §10.1–§10.8 ↔ 4.6.1–4.6.8; Layer 11 §11.1–§11.9 ↔ 4.7.1–4.7.9; Layer 12 §12.1–§12.8 ↔ 4.8.1–4.8.8; Layer 13 §13.1–§13.8 ↔ 4.9.1–4.9.8; also Layer 2 §2.1–§2.4 ↔ 3.4.1–3.4.4. In each the order is Kerodon's and the headings are Kerodon's subsection titles word for word (46 headings); Layers 10–13 carry the titles of §4.6–§4.9 ("Morphism spaces", "Truncated objects and higher homotopy categories", "Size conditions on ∞-categories"). Over the whole README 86 of the 105 section headings that are not prerequisites are Kerodon subsection titles. Inside these layers the labelled statements follow Kerodon's numbered items in order (§3.9.1–§3.9.14 against 3.5.9.1–3.5.9.33), and Layer 3 has 253 Kerodon locators and none to any other source. The dependency lines force the order 10 → 11 → 12 → 13 (§11 uses morphism spaces, §12.3.6 uses §11.6, §13.5.10 uses §12.4); they do not force the scope of any of these layers.

A reorganisation by what the headline targets need: (i) Layer 13: move ordinals, cardinals and small sets (§13.1–§13.3, set theory that Mathlib largely has) into a prerequisites section as the other layers do, and arrange the rest around §13.7.2: smallness of simplicial sets and Kan complexes (§13.4, §13.6), essential smallness (§13.5), local smallness and the recognition theorem (§13.7), fibrations (§13.8). (ii) Layer 12: separate what §12.4.2 needs (§12.1, the full and faithful parts §12.2.1, §12.3.1–§12.3.5, §12.4) from the `n`-full, `n`-faithful and connective hierarchy that §12.7.2 needs (§12.2.2 on, §12.3.6 on, §12.5–§12.8) and from §12.9. (iii) Truncation: treat `(−2)`-, `(−1)`- and 0-truncated objects and morphisms (§11.3–§11.5) as cases of §11.1–§11.2 in one section, move truncated morphisms of Kan complexes (§3.9) next to their consumers §11.2 and §12.3.6, and arrange Layer 3 around §3.6.7 and §3.8.6. (iv) Layer 10: arrange around the three comparison theorems §10.2.4, §10.4.7, §10.7.6, with §10.3 and §10.6 as their inputs. Second sources for the main results of these layers, beside the Kerodon locator: HTT, Def. 5.5.6.1, p. 493 (§11.1.1); HTT, Prop. 2.3.4.12, p. 110 (§11.9); for Layer 3, a source for Postnikov towers other than Kerodon (Part KanQuillen §5.1.2 cites May, §8, and Goerss–Jardine, §VI.2; I have not opened them).

## R02 (P2) — §7.1.1 defines isofibrations of ordinary categories, which ModelCategoryTheory, Part AccessibleLimits §3.2.1 on main already defines under the same name

§7.1.1 (line 6444) reads "Define isofibrations of ordinary categories … (proposed name `F.IsIsofibration`; it is in neither library)" and lists closure under isomorphisms and composites as API to prove. On main, `TauCetiRoadmap/ModelCategoryTheory/AccessibleLimits/README.md` §3.2.1 states "Define `Functor.IsIsofibration P` for `P : E ⥤ B`", proves that isomorphisms of categories, composites and base changes are isofibrations, and its `Suggested.lean` declares `Functor.IsIsofibration` (with the source of the lift prescribed; §7.1.1 prescribes the target). This README itself cites that section in §7.11.1 for "the isofibrations of categories". Two roadmaps then plan one declaration under one name with two bodies, and an implementer of §7.1.1 either duplicates it or collides with it.

In §7.1.1 cite Part AccessibleLimits §3.2.1 for the definition and for isomorphisms and composites, and keep as targets only what it does not state: the equivalence with the target-prescribed form and with `F.op` (Kerodon, Prop. 4.4.1.3), prefibered functors, categories whose isomorphisms are identities, and the codiscrete example. Add §3.2.1 to the `*Needs:*` of §7.1.1 and §7.1.2 and note §7.1 beside §7.11.1 in the supplier contract.

## C01 — About forty cross-references still carry the numbering of an earlier arrangement and now point at other sections

In Layer 6 (lines 5623–6353) the internal references are written `4.x.y` without the section sign: "of 4.0.1", "by 4.1.1 (b)", "by 4.2.4; so `q` is a Serre fibration by 4.6.1", "apply 4.6.2 (1)", "by 4.5.3". At this head those labels belong to Layer 4 (§4.2 is covering functors, §4.5 the Duskin nerve); the statements meant are §6.0.1, §6.1.1, §6.2.4, §6.6.1, §6.6.2, §6.5.3. The `*Needs:*` lines of the same statements are already right. Replace the leading 4 by §6 throughout the layer.

Of the same kind: Scope says of the Joyal, covariant and contravariant structures "their verification is Layers 9 and 11 here" (they are Layers 7 and 9) and "Layers 2 and 4 cite these and state only what Kerodon adds" (Layers 2 and 6); the `*Needs:*` of §9.6.3 cites "§9.6 (tag 017V)", its own section, where the slices of §5.12 are meant.

## C02 — The headline list names Joyal's outer-horn theorem, which Tau Ceti already proves

The Summary lists among the headline theorems "Joyal's theorems on outer horns, Kan complexes among ∞-categories … (Kerodon, Thm 4.4.2.6, tag 019F; Prop. 4.4.2.1, tag 019D …): §7.2". §7.2 itself says that Thm 4.4.2.6 is supplied (`SSet.Edge.isEquivalence_iff_hornFilling_zero`, `SSet.Edge.isEquivalence_iff_hornFilling_last` in `TauCeti/AlgebraicTopology/Quasicategory/OuterHorn/Basic.lean`), as is (b) ⇔ (d) of Prop. 4.4.2.1 (`SSet.kanComplex_iff_quasicategory_and_forall_isEquivalence`). A reader of the Summary takes them for targets. Name in that bullet only what §7.2 and §7.5 prove (§7.2.1 in full, §7.5.3, §7.5.4), or say that the outer-horn theorem is the library's.

## N01 — Thirteen citations of the form "§L.S (tag T)" name a tag that the cited section does not contain

For example §5.11 (tag 016K) in §9.6.3 and §10.6.1, §5.14 (tags 0196, 02LK) in §9.6.5, §11.3 and §11.2, §5.8 (tag 014S) in Layer 9, §3.7 (tag 054Y), §4.1 (tag 0156). Some of these statements are in the list "From Tau Ceti" of the supplier contracts (tags 0196, 02LK), and tag 016K is stated nowhere in the README; say at the head of §5.11–§5.14 where the supplied statements are, or cite the contract.

## N02 — Wording and form

Two statements give "(Standard.)" in place of a locator (§5.2.12, §6.1.2). In `Suggested.lean` the module docstring has an empty line in the middle of the sentence on Milnor's theorem (line 50), and its title reads "suggested forms".

## Verified sound

| Statement | Instances tried | Value on one side | Value on the other | Result / change |
|---|---|---|---|---|
| 3.5 (sampled): §3.5.5, §3.5.8, §3.5.10 | n = 0; n = 1; nerve of a groupoid | (−1)-coskeletal: Δ[0], a 0-groupoid; codiscrete nerve is 0-coskeletal | discrete X; a 1-groupoid; nerve of groupoid 2-coskeletal | Agrees; Kerodon lines 21273, 21376, 21394, 21450, 21456, 21514 |
| 3.9 (sampled): §3.9.1, §3.9.7, §3.9.14 | n = −2; k = 1 in §3.9.7 (a) | converse needs 1 ≤ n + 2, i.e. n ≥ −1, as §3.9.7 (b) | Kerodon prints k ≥ n + 2, which for k = 1 gives n ≤ −1 | README form right; Kerodon lines 22124, 22251, 22302, 22319, 22555; source issue |
| 5.2 (sampled): §5.2.1, §5.2.2, §5.2.9, §5.2.11 | iso u : x → y, x in D′ replete; `∂Δ[1] ⊆ Δ[1]`; `Λ[1, i]` | u⁻¹ has target in D′, so u in D′; surjective on vertices: lifts | horn of dimension 1 not surjective on vertices: no lift claimed | Agrees with the stated ranges n ≥ 1, n ≥ 2 |
| 6.6 (sampled): §6.6.2 retraction | t in the horn; s = 0 | c(t) = 0, λ = 0, h(c(t), t) = t; coordinates sum to 1 | h(0, t) has j-th coordinate t_j − c(t) = 0 at the minimum: in the horn | Retract as stated; Kerodon lines 23167, 23204, 23261 |
| 6.7 (sampled): §6.7.2, §6.7.3 | C = [n]; e_X the old identity in C⁺ | section C → C⁺ a functor iff non-identities closed under composition | η_X = e_X natural: e_Y f = f = f e_X, e_X e_X = e_X | Agrees; Kerodon lines 19649, 19674, 19705 |
| 7.4 (sampled): §7.4.2, §7.4.3 | X = ∅; horn Λ[n, 0], n ≥ 2 | `Fun(∅, C)^≃ = Δ[0]` | empty limit Δ[0]; special edge {0, 1} as in `hornFilling_zero` | Agrees |
| 7.10 (sampled): §7.10.2, §7.10.4 | i = (∅ → Δ[0]); i = id | pushout-product = j | isomorphism | Agrees; second factor needs no hypothesis |
| 7.12 (sampled): §7.12.9, §7.12.7 | Δ[1] → Δ[0]; Y Kan | simplicial homotopy equivalence | h(Δ[1]) = [1] not equivalent to a point: not an equivalence | One direction only, as stated |
| 9.6 (sampled): §9.6.2, §9.6.3 | A = Δ[0]; X = S = Δ[0] | fibrant objects Kan complexes in all three structures | `C◁ = Δ[1]`, S = {1}: left fibration, not right | Agrees with Conventions; HTT lines 3568 and Cor. 4.1.2.6 |
| 10.2 (sampled): §10.2.2, §10.2.4 | X = Y = Δ[0]; X = ∅; s, p on `[m] × [1] × [n]` | `Δ[0] ⋄ Δ[0] = Δ[1]`; c s = id | p ≤ id and p ≤ s c; both become degenerate in the blunt join | Agrees; Kerodon lines 30660, 30819 |
| 11.5 (sampled): §11.5.1, §11.5.5 | X two points in 𝒮 | summands: 4 | subsets of π₀: 4 | Agrees; Kerodon lines 33294, 33338, 33375, 33410 |
| 11.7 (sampled): §11.7.1, §11.7.3, §11.7.4 | n = −1; J; n = 1 | ∅ or Δ[0]; J weakly 0-coskeletal, two isomorphic objects | not minimal in dimension 0: a 1-category, not a 0-category | Agrees; Kerodon lines 33585, 33632, 33681, 33743 |
| 12.3 (sampled): §12.3.6 and `IsNFaithful` | n = 0; n = 1; n < 0 | (−2)-truncated maps of Hom: homotopy equivalences | m-full for m ≥ 1: π₀ bijective, π_m isomorphisms | Agrees; Kerodon lines 34827, 34839, 34843 |
| 13.4 (sampled): §13.4.1, §13.4.2, §13.4.4 | Δ[0]; ℵ_ω with ℵ_n simplices in degree n | κ-small iff 1 < κ; each summand ℵ_ω-small | countable coproduct of size ℵ_ω: not small; index ℕ not below the cofinality ℵ₀ | Cofinality hypotheses needed and stated; Kerodon lines 36970, 36975, 37020, 37064 |
| 13.5 (sampled): §13.5.4, §13.5.5 | C = Δ[0]; κ uncountable, not regular | least κ = max(ℵ₁, 2) = ℵ₁ | μ with #C.N ≤ μ < κ exists without regularity | Agrees; Kerodon line 37119 |
| `exists_joyalModelCategory`, §7.9.1–§7.9.4 (headline) | Λ[2, 1] ⊆ Δ[2]; Δ[1] → Δ[0] | monomorphism and categorical equivalence: Λ[2, 1] not fibrant | not a categorical equivalence | Agrees; existence form, no admitted data |
| `rlp_categoricalAnodyneGenerators_iff`, §7.8.1 | {0} → J; Λ[2, 1] → Δ[0] | no lift against {0} → J; no lift against the inner horn | isomorphism 0 → 1 does not lift; not an inner fibration | Both sides false in both cases |
| `isCategoricalEquivalence_of_isFullyFaithful_…`, §12.4.2 (headline) | nerve of pt → codiscrete on 2; pt ⊔ pt → pt | fully faithful, essentially surjective | Hom(a, b) = ∅ against a point: not fully faithful, not an equivalence | Agrees; Kerodon lines 34538, 35048 |
| `isEssentiallyCardinalSmall_iff`, §13.7.2 (headline) | ∅; κ points; BG with #G ≥ κ | true, false, false | true (vacuous), false (π₀), false (Hom) | Agrees; κ uncountable regular as Kerodon line 37303 |
| `isWeakHomotopyEquivalence_iff_fiber`, §1.3.13 (headline) | S = ∅; v = id | both sides vacuous | fibers over s and s | Agrees; Kerodon line 17968 |
| `exists_isPullback_of_anodyneExtensions`, §1.3.16 | g = id | X′ = X, f′ = f | — | Agrees; Kerodon line 18062 |
| `isWeakHomotopyEquivalence_unit`, `…_smallSingularSubcomplex_ι`, §6.4.1, §6.8.1 | X = ∅, Δ[0]; U the one-set cover | unit an isomorphism | small simplices are all simplices | Stated at the pins; neither is in Tau Ceti |
| `isIso_of_isMinimal`, `exists_isMinimal`, §8.1 | J; Δ[0]; n = 0 | two isomorphic vertices: not minimal | relative to ∂Δ[0] = ∅: isomorphic vertices are equal | Agrees; Kerodon lines 28048, 28064, 28133, 28179 |
| `exists_contravariantModelCategory`, `isofibrations_of_leftFibration`, §9.1.4, §9.5.6 | A = Δ[0]; {1} → Δ[1] against {0} → J | fibrant objects: Kan complexes | J → Δ[1] is constant, lift exists | Agrees |
| `categoricalEquivalences_of_isPushout`, §7.9.1 | i = id | g isomorphic to f | — | Direction of the square as written |
| Layers against Kerodon contents (R01) | 13 layers, 105 headings | Layers 3, 10–13 and §2.1–§2.4: 46 headings in order | Layers 1, 4–9 arranged independently | Partly repaired |
| §7.1.1 against Part AccessibleLimits §3.2.1 (R02) | both definitions | lift with prescribed target, "in neither library" | `Functor.IsIsofibration`, prescribed source, on main | Two owners |
| Conventions: witnesses | {1} ⊆ Δ[1]; n; faces (q, r, p); 2-simplex of `N^hc` | left, not right fibration; `(∂Δ[n])▷ ≅ Λ[n+1, n+1]` | `[p] * [q] = [r]`; edge from g ∘ f = 0 to h = 1 | As written |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9.1, §7.9.3, §7.9.4, §9.1.4 | Part CylinderModelStructures §2.2.1, §2.2.2, §2.2.3, §2.2.4, §2.1.4 | yes | yes | existence, uniqueness, fibrant objects, left Quillen criterion |
| §10.2.4, §10.7.5 | Part CylinderModelStructures §1.4.4 | yes | yes | class containing representables and closed under the three colimits |
| §9.1.4, §9.6.2, Scope | Part ModelCategories §2.3.2 | yes | yes | cofibrations and fibrant objects determine the structure |
| §12.9.6 | Part ModelCategories §2.1.4 | yes | yes | Quillen adjunction tested on fibrations between fibrant objects |
| §2.2.13, §10.2.3 | Part ModelCategories §3.3.5, §3.2.5 | yes | yes | gluing lemma, one leg a cofibration |
| §7.11.1 | Part ModelCategories §4.3.2; Part AccessibleLimits §3.2.1 | yes | yes | canonical structure on `Cat`; isofibrations of categories (see R02) |
| §7.11.4 | Part BousfieldLocalization §2.1.3 | yes | yes | localizations with the same fibrant objects coincide |
| §6.4.1, §10.1.5, §12.3.1, §12.4.2, §12.4.6 | Part KanQuillen §6.1.1 | yes | yes | the two classes of weak equivalences agree |
| §12.9.7 | Part KanQuillen §3.5.1, §3.5.3, §1.4.3 | yes | partly, and the README says so | the colimit form is cited by Part with Hirschhorn, §18.9 |
| §3.5.8 | Part KanQuillen §4.2.1 | yes | yes | lifting characterization of n-connective Kan fibrations |
| §3.1, §3.7, §3.8 | Part KanQuillen §4.1.1, §5.1.1, §5.1.2, §5.2.1 | yes | yes | definitions supplied; this layer states the comparisons |
| §12.9.6, §12.9.11 | Part EnrichedHomotopyTheory §3.1.1, §4.4.3 | yes | yes | generating cofibrations; the Dwyer–Kan structure |
| §1.0.4 | EnrichedCategories §7.2.1 | yes | yes | cocompleteness of small `V`-categories |
| §8.1 (opening), Layer 13 Dependencies, Scope | Part CartesianFibrations §7.5 | yes | yes | §7.5.8 states Kerodon, Prop. 4.9.8.10 |
| §6.1.6, §6.2.4, §6.3.1 | AlgebraicTopology §4.7, §4.9, §8.2 | yes | headings and needs lines read | on main |
| §6.4.1; §6.4.2, §6.5.3 | GeneralizedCohomology §2.1; CharacteristicClasses §1.2b | yes | yes | `sSetTopAdj_unit_weakEquivalence`; counit theorem; on main |
| Scope | GeneralizedCohomology §2.11 | yes | yes | its new paragraph cites §1.0.3, §1.0.5, §7.3, §7.6.3, §7.9.1, §7.9.3, §7.10.2, §9.1.4, §9.1.5, §9.6.5, §9.7, §12.9.8, §12.9.10, §12.9.11, all present |
| §1.1 | Part WeakFactorizationSystems §2.1.4; §2.1.1, §2.1.2 | yes | yes | in §1.1.25 and §1.1.30: factorization whose middle functor preserves κ-filtered colimits, sources and targets κ-presentable; small object argument for a small set in a locally presentable category |
| §5.3 | Part WeakFactorizationSystems §2.1.1, §2.1.2, §2.1.4 | yes | yes | inner horn inclusions: small set, finitely presentable sources and targets, so κ = ℵ₀ in §2.1.4 |
| §5.8 | Part WeakFactorizationSystems §2.1.4 | yes | yes | left and right horn inclusions, κ = ℵ₀; filtered colimits preserved |
| §6.5 | AlgebraicTopology §4.7 | yes | yes | in §6.5.3: CW structure on the realization of every simplicial set, one cell per nondegenerate simplex; on main |
| §7.7 | Part WeakFactorizationSystems §1.1.1, §1.2.1, §2.1.1 | yes | yes | `I ≤ J.rlp.llp` gives `I.rlp.llp ≤ J.rlp.llp`; pushout-products of saturations; `HasSmallObjectArgument` for a small set |
| §7.9 | Part WeakFactorizationSystems §2.1.4 | yes | yes | in the route of the model structure: functorial factorizations for the two generating sets, κ regular with κ-presentable sources and targets |
| §9.2 | Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes | yes | (right anodyne, right fibration) factorization from the small set of right horn inclusions; `SSet` and `Over A` are locally presentable |
| §9.5 | Part WeakFactorizationSystems §2.1.1, §2.1.2 | yes | yes | same weak factorization system, used for the transfinite composition of right anodyne maps |
| all other sections | 97 distinct labels of 12 roadmaps (660 occurrences) | yes, all 97 | not opened beyond the rows above | matched to a label of the cited README at main or at its open head |

| Previous finding (review at 42a5d0f) | Passage at this head | Disposition |
|---|---|---|
| R01 admitted model structures | `theorem exists_joyalModelCategory : ∃ M : ModelCategory SSet.{u}, …` and the two over `Over A` | Repaired |
| R02 layers follow Kerodon | "Each member arranges its layers by what its main theorems need"; Layers 4–9 rearranged | Partly: R01 |
| R03 owner on main uncited | Scope: "Boundary with GeneralizedCohomology §2.11 (G2.11)"; new paragraph in G2.11 | Repaired |
| R04 realization-based predicates | §12.3.1: "Part KanQuillen §6.1.1 identifies the realization-based class with the weak homotopy equivalences"; needs lines of §10.1.5, §12.4.2, §12.4.6 | Repaired |
| R05 Milnor and excision absent | `isWeakHomotopyEquivalence_unit`, `isWeakHomotopyEquivalence_smallSingularSubcomplex_ι` | Repaired |
| C01 description and #2270 | "This PR replaces the Parts … of #2270 … to be rebased on this PR or closed" | Repaired |
| C02 Parts in no pull request | "outside this roadmap and planned for a later Part of the family" | Repaired |
| C03 unused definitions | absent from `Suggested.lean` | Repaired |
| C04 docstring locator | "Cisinski, Thm 3.5.11, Cor. 3.5.13 and the proof of Thm 3.6.1, with Rem. 3.3.17" | Repaired |
| C05 pointer in the minimal-model route | §13.5.3: "κ-small as a subcomplex (§13.4.1)" | Repaired |
| N01 brace subscripts; N02 proposed names; N03 wording | all in code spans; names marked proposed, Part ReedyCategories in the contracts; docstring title unchanged | Repaired, except the title (N02) |

- Sources: 1,831 distinct Kerodon locators (kind, number, tag) matched to a statement header of the cached Kerodon text; about 75 read at their lines for the sample and the headlines. 115 HTT locators with printed page matched (printed page = file page − 18); HTT lines 3568, 5464, 5543, 11413, 14566, 19881, 23162 read. The README flags no locator as unverified.
- Pinned declarations opened: `TauCeti/AlgebraicTopology/Quasicategory/CategoricalFibration.lean` (`CategoricalFibration`, source prescribed), `…/CategoricalFibration/Core.lean`, `…/CategoricalEquivalence.lean`, `…/OuterHorn/Basic.lean`, `TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence/TrivialFibration.lean` (Kan target only: not a duplicate of §1.3.15), `…/WeakHomotopyEquivalence/Realization.lean`; no declaration of the Lean file is in either library.
- Cross-references: 818 labels; every internal `§` reference resolves; 857 section-with-tag citations checked, 13 name a tag absent from the section (N01); about 40 references without the section sign are stale (C01).
- Dependency check: `depcheck: 30 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside `TauCetiRoadmap/InfinityCategoryTheory/` and the paragraph of GeneralizedCohomology §2.11.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (21 theorems). With each `sorry` replaced by `rfl`, `infer_instance`, `simp` or `exact?`, none of the 21 closes. The file has no `variable` and no `set_option`; the signatures were read against §1.3.13, §1.3.15, §1.3.16, §6.4.1, §6.8.1, §7.5.3–§7.10.2, §8.1, §9.1, §9.5.6, §12.1–§12.7, §13.5, §13.7: same hypotheses and generality.
- Automatic checks: the build and the dependency check pass; the one failed check is set aside below.
- Downstream use: the Joyal model structure exists with the stated classes, 4 clauses: `ModelCategory SSet` → Mathlib; cofibrations → Mathlib `monomorphisms`; weak equivalences → §7.6.3; fibrations → §7.6.5 with §7.9.3 (existence: Part CylinderModelStructures §2.2.1). In Lean: `exists_joyalModelCategory`, classes read with explicit instance arguments.
- Downstream use: a functor of ∞-categories is an equivalence iff fully faithful and essentially surjective, 4 clauses: `SSet.QCat` → Mathlib; equivalence → Tau Ceti `IsCategoricalEquivalence`; fully faithful → Tau Ceti `IsFullyFaithful` through Part KanQuillen §6.1.1 (§12.3.1); essentially surjective → §12.1.1. Downstream use: `Path ⊣ N^hc` is a Quillen equivalence (the statement GeneralizedCohomology §2.11 takes), 5 clauses: `Path` → §1.0.5; `N^hc` → §1.0.3; Joyal structure → §7.9.1; Dwyer–Kan structure → Part EnrichedHomotopyTheory §4.4.3; Quillen equivalence → Part ModelCategories §2.2.1; not statable at the pins, and the module docstring says so. Downstream use: essential smallness is local smallness with small π₀, 5 clauses: κ uncountable regular → Mathlib; essentially κ-small → §13.5.1; morphism spaces → Tau Ceti `SSet.mappingSpace`; locally κ-small → §13.7.1; `π₀(C^≃)` → Mathlib `SSet.π₀`, Tau Ceti `SSet.core`.

Overlap check: read GeneralizedCohomology, EnhancedDerivedSheaves and WeakFactorizationSystems with AccessibleLimits (main), KanQuillen (#4663), and LimitsAndKanExtensions, CartesianFibrations, AccessibleInfinityCategories and DerivedInfinityCategories of #2270. Isofibrations of ordinary categories: Part AccessibleLimits §3.2.1 on main (R02). The Joyal, covariant and contravariant structures and `Path ⊣ N^hc`: this Part, cited by GeneralizedCohomology §2.11 in this pull request. The Kan–Quillen structure, `Ex^∞`, homotopy groups, connectivity, Postnikov sections: KanQuillen, cited. The whole folder is also added by #2270, which the description says this pull request replaces. EnhancedDerivedSheaves shares nothing this roadmap states. No second copy on main.

Source independence: 33 passages compared with 2 sources (Kerodon 31, HTT 2), none reproduced; the closest are lists of equivalent conditions (§13.7.2 against Kerodon line 37303), which the mathematics forces. Largest share Kerodon, about 2,705 of about 2,960 locators. Contents compared with Kerodon: Layers 3 and 10–13 and §2.1–§2.4 follow its contents pages, 46 headings (R01); Layers 1 and 4–9 independent. Cisinski, Nguyen and Dugger–Spivak were not read in this round.

Research link: the headlines are the foundations of the theory of quasicategories of Joyal and Lurie (Lurie, *Higher Topos Theory*, 2009, Chapters 1–2 and §5.4.1; Cisinski, *Higher Categories and Homotopical Algebra*, 2019, Chapters 3–5), prerequisites of the family's Parts on fibrations and straightening and of GeneralizedCohomology §2.11; this rests on the README's Summary and References and on HTT as read.

## Not verifiable

- Cisinski, Nguyen (arXiv:1908.06879), the two Dugger–Spivak papers, Joyal's notes and Hirschhorn: locators not read against the texts in this round.
- May, §8, and Goerss–Jardine, §VI.2, named in R01 as possible second sources: not opened.
- The statements under AlgebraicTopology §4.7, §4.9 and §8.2: headings and needs lines only.
- The sections outside the seeded sample and the headlines (about 85% of the README) were checked by locator, by citation and by label, not statement by statement.
Automatic checks set aside as false positives: the scanner for TeX subscripts written with braces flags 24 formulas that are inside code spans continued over a line break (the slice and fiber-product formulas of the supplier contracts and of Layers 3, 5, 6, 7, 10), which render correctly; no such subscript stands outside a code span.

## Source issues

- **Misprint** in Kerodon at Corollary 3.5.9.17 (tag 056G), printed p. 570: the source says the converse holds when k is at least n + 2; it should be when k is at most n + 2, as in Proposition 3.5.9.16 which the proof applies and as the case k = 1 of Corollary 3.5.9.18 requires; affects a stated result.
- **Misprint** in Kerodon at Proposition 3.3.7.1 (tag 00ZN), condition (2), printed p. 459: the source says the map of fibers is indexed by t; it should be indexed by the vertex s of the statement; affects nothing.

## For the human reviewers

- **Licence.** About 91% of the locators (2,705 of about 2,960) and the arrangement of five layers come from Kerodon (kerodon.net, PDF of 2026-06-25), an online text under revision and not a refereed publication; its reuse licence was not read.
- **Scope.** Pull request #2270 adds the same three folders with other texts and its head conflicts with this one in both files of this folder; the description of #5273 says #2270 is to be rebased on it or closed.
- **Not tested.** Cisinski's book (91 locators, the source of Layers 7 and 9) was not read against the text in this round; the previous review read twelve of its passages.
