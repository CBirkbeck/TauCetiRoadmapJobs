<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/31824#issuecomment-7649526102 -->
Red team round 1 pass b (claude) of 932598d

Verdict: accepted

**Source independence:** 84 passages compared with 3 sources (Kerodon 60 statements read in full at their tags, HTT 17, Cisinski–Nguyen 7) and the README and Lean file compared mechanically with the four cached texts, none shared (longest common run 16 words with symbols dropped, a formulaic condition in §1.3.3); largest share Kerodon, 579 of 603 distinct locators; contents compared with Kerodon chapter 7: thirteen layers against seven sections, not one to one; 27 of the 44 numbered sections have the scope and order of a Kerodon subsection, an order the *Needs:* chains force; Layer 13 has no counterpart there.

**Research link:** Layers 1–12 state the limit, cofinality, Kan-extension and descent theory of Lurie (Higher Topos Theory, 2009, chapters 4 and 6; Kerodon, chapter 7); Layer 13 is the straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16). The README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and three format notes, none blocking. No finding (P1 or P2) survived
verification: every statement, Check and Lean declaration I could test held on the instances recorded below,
every supplier citation resolves to a section that states what is used, and every locator is in the source at the
number and tag given.

Source independence: 84 passages compared with 3 sources (Kerodon 60 statements read in full at their tags, HTT 17, Cisinski–Nguyen 7) and the README and Lean file compared mechanically with the four cached texts, none shared (longest common run 16 words with symbols dropped, a formulaic condition in §1.3.3); largest share Kerodon, 579 of 603 distinct locators; contents compared with Kerodon chapter 7: thirteen layers against seven sections, not one to one; 27 of the 44 numbered sections have the scope and order of a Kerodon subsection, an order the *Needs:* chains force; Layer 13 has no counterpart there.

Research link: Layers 1–12 state the limit, cofinality, Kan-extension and descent theory of Lurie (Higher Topos Theory, 2009, chapters 4 and 6; Kerodon, chapter 7); Layer 13 is the straightening equivalence of Cisinski and Nguyen (2022, Thm 8.16). The README names the Yoneda embedding and presentable ∞-categories as what it prepares. Rests on the README and the sources read.

Dependency check (run as prescribed, output in full): `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`. No UPWARD,
CYCLE or `moved:` line.

No finding is raised, so the numbering starts with the small corrections.

## C01 — The colimit existence theorem for functor ∞-categories in the Lean file is a one-term consequence of the levelwise criterion stated next to it

In `Suggested.lean`, `hasColimitsOfSize_ihom` (line 154) asks an implementer for nothing once
`isColimit_iff_forall_isColimit_evalAt` (line 169) is proved: instantiating the latter at the universe `max w u`
and at `K := uliftFunctor.obj K₀`, its hypothesis is `HasColimitsOfSize.exists_isColimit (f ≫ evalAt b)` and its
first conjunct is the field `exists_isColimit` of the class, so the proof is the single term
`⟨fun _ p ↦ (isColimit_iff_forall_isColimit_evalAt p fun _ ↦ HasColimitsOfSize.exists_isColimit _).1⟩`. I read
this off the class at the pin (`SSet.HasColimitsOfSize`, one field, in
`TauCeti/AlgebraicTopology/Quasicategory/HasLimits.lean`); I ran no Lean. The limit form `hasLimitsOfSize_ihom`
is not in the same position, because no limit form of the criterion is stated. The file would lose nothing by
dropping `hasColimitsOfSize_ihom` (§4.1.1 (c) keeps the statement in the README); or, if the pair of size-class
statements is wanted as the acceptance test of (c), the docstring could say that the colimit one is the corollary
of (b) it is.

## C02 — The Higher Topos Theory locator given for strong universality of colimits of spaces is the lemma that verifies a hypothesis, not the statement

§12.4.3 (README line 2773) and the docstring of `isColimitDiagram_iff_isCartesianTransformation_spaces` cite
"HTT, Lemma 6.1.3.14, p. 550" for the theorem that a transformation into a colimit diagram of spaces, cartesian
on the base, has a colimit diagram as source exactly when it is cartesian. Lemma 6.1.3.14 (HTT line 25671) says
two other things: colimits in the ∞-category of spaces are universal, and cartesian transformations are stable
along pushout squares of the arrow category. The statement the README and the Lean file make is condition (4) of
Theorem 6.1.3.9 (HTT line 25563, printed p. 548), which that theorem proves equivalent to the two properties the
lemma establishes. A reader who opens p. 550 does not find the statement. Cite "HTT, Thm 6.1.3.9 (4), p. 548,
with Lemma 6.1.3.14, p. 550".

## C03 — The module docstring gives the wrong reason for leaving Theorem A and the colimit characterization of final maps unstated

The docstring's list of headline theorems "not statable at the pins" says of §5.2.2 and §5.3.1 that their own
form is about the final maps of Part InfinityCategoryFoundations §9.3.1, "defined through the contravariant model
structure, which the pins lack" (`Suggested.lean`, lines 51–55; the README says the same at lines 1039–1041 and
1096–1097). But §5.1.1 of the README identifies those maps with Kerodon's right cofinal maps, whose definition
(Kerodon, Def. 7.2.1.1: restriction of sections over every right fibration is a homotopy equivalence) uses only
carriers the pinned Tau Ceti has, `SSet.ihomOver` and `SSet.RightFibration`; so Kerodon's Theorem 7.2.3.1 (2),
"right cofinal if and only if `SSet.IsFinal`" for a map into an ∞-category, is statable. The reason it is rightly
left out is the other one the docstring gives in its next sentence: EnhancedDerivedSheaves §E0.4, on main, already
plans that comparison ("by the quasicategorical Theorem A this agrees with Joyal's definition through right
fibrations") and the colimit characterization (`isFinal_iff_colimit`). As written, a reader concludes that a
carrier is missing. Say instead that the statement through Kerodon's definition coincides with
EnhancedDerivedSheaves §E0.4 and is not restated, and that only the form for the final maps of §9.3.1 lacks its
carrier.

## N01 — The docstring of `IsColimitDiagram` is labelled 12.1.2, but the README introduces that name in §12.4.3 (line 2779) and §12.1.2 does not mention it; one of the two labels should follow the other.

## N02 — The `version_note` of the Kerodon entry in `sources.toml` speaks of "the design" twice ("at every label of the design", "Corrections the design makes"); the manifest should name the roadmap, as the README does.

## N03 — The third bullet of "Downstream consumers" lists GeneralizedCohomology and EnhancedDerivedSheaves, which are on main and so earlier than this roadmap, as roadmaps that "may cite" it; the same sentence under "Scope and ownership" (where the boundary is already explained) would not read as a consumer relation.

## Verified sound

Counts: 23 declarations of `Suggested.lean` read (8 definitions, 15 theorems) and each compared with its README
statement and with its elaborated type; 148 labelled targets of the README read, all lines; 603 distinct locators
checked (579 Kerodon number–kind–tag triples matched mechanically against the text of the PDF of 25 June 2026,
all 579 present with the stated kind and tag, about 60 of them read in full; 17 HTT locators opened, statement and
printed page; 7 Cisinski–Nguyen locators opened); 72 Check bullets under 57 **Checks.** labels read and recomputed (the two that
rest on Exercise 7.1.2.12 in outline only), none false or vacuous; 455 supplier citations in *Needs:* lines resolved (table below), 0 missing; every backticked
library name of the README resolved to a declaration at the pins or in
`Suggested.lean`.

**The Lean file.** One module docstring of the required form; `namespace TauCetiRoadmap.LimitsColimitsAndKanExtensions`;
layer comments in README order; a docstring on every declaration; `theorem` only; no `set_option`, `#eval`,
`#print`, `axiom`, sorry'd data or `True` placeholder; nine module imports, none of another roadmap; 299 lines,
none over 100 columns. No `variable` line exists, so every binder is in the declaration's own signature and none
can be lost to a section (I ran no Lean). No other roadmap's `Suggested.lean`, on main or at the open heads I
could read, declares any of the 15
theorem names or states the same conclusions. The table records, for each declaration, its context and the
instances computed.

| declaration (layer; universes; instances in scope) | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `constDiagram` (L1; `K C : SSet.{u}`; none) | `K = ∅` | `(ihom ∅).obj C ≅ Δ[0]`, map is the unique one | body `curry (snd K C)` is the diagonal | none |
| `ExhibitsLimit` (L1; `K C : SSet.{u}`; `[Quasicategory C]`) | `C = Δ[1]`, `K = Δ[0]`, `u = 1`: `α = (0 → 1)` and `α = id₁` | `X = 1`: `Hom(1,0) = ∅` against `Hom(1,1) = pt` for the first; `pt → pt` at `X = 0, 1` for the second | first fails, second holds, as Kerodon Ex. 7.1.1.5 says | none |
| `exists_exhibitsLimit_iff_exists_isLimit` (L1; same) | `K = ∅`, `C = Δ[1]`, `Y = 1` and `Y = 0`; `C = N(Fin 2)` | LHS: target `Hom_{Δ[0]}` is a point, so LHS says `Hom(X, Y)` contractible for all `X`: true for `1`, false for `0`; RHS: `slice u = C`, terminal vertex over `Y`: true for `1`, false for `0`; both false in `N(Fin 2)` | iff holds in both directions | none |
| `preservesColimitsOfSize_of_adjunction` (L2; `C D : QCat.{max w u}`; quasicategory structure in the objects) | ceiling `⌈·⌉ ⊣ (ℤ ⊆ ℝ)` on nerves | `sup ⌈−1/n⌉ = 0 = ⌈sup(−1/n)⌉` | holds | none |
| `preservesLimitsOfSize_of_adjunction` (L2; same) | same adjunction, right adjoint `ℤ ⊆ ℝ`; wrong variant (left adjoint and limits) | `inf` in `ℤ` of integers is their `inf` in `ℝ`; `inf ⌈1/n⌉ = 1 ≠ 0 = ⌈inf 1/n⌉` | statement holds; the wrong variant fails, so the direction `F ⊣ G` is pinned | none |
| `IsRelLimitDiagram` (L3; `K D E : SSet.{u}`; none) | `E = Δ[0]`, `K = ∅`, `D = Δ[1]`: `σ = 1`, `σ = 0` | slices of `Δ[0]` are `Δ[0]`, so the map is `D_{/σ} → D`: `Δ[1]_{/1} ≅ Δ[1]` (iso), `Δ[1]_{/0} = {0}` (not surjective on vertices) | holds for the final vertex only | none |
| `evalAt` (L4; `B C : SSet.{u}`; none) | `B = Δ[0]` | `(ihom Δ[0]).obj C ≅ C`, evaluation is that iso | intended map | none |
| `hasColimitsOfSize_ihom` (L4; `B C : SSet.{max w u}`; `[Quasicategory C] [C.HasColimitsOfSize.{w, u}]`) | `B = ∅`; `B = Δ[1]`, `C` a poset with joins | `Fun(∅, C) = Δ[0]` has every colimit; joins of arrows computed at source and target | holds | see C01 |
| `hasLimitsOfSize_ihom` (L4; same with limits) | `B = ∅`; `B = Δ[1]`, meets | as above | holds | none |
| `isColimit_iff_forall_isColimit_evalAt` (L4; `K B C : SSet.{u}`; `[Quasicategory C]`) | `B = ∅`; `B = Δ[0]`; hypothesis dropped (Kerodon, Warning 7.1.8.16) | `B = ∅`: hypothesis vacuous, the one cocone is initial, right side vacuous; `B = Δ[0]`: both sides the same condition | holds; the hypothesis `hf` is the one Prop. 7.1.8.3 has | none |
| `isLeftAdjoint_restriction` (L6; `K C D : SSet.{u}`; `[Quasicategory C] [Quasicategory D]`) | `δ : {0} → Δ[1]`, `D` with a final object; `D = N{y < z₁, y < z₂}`; `K = ∅` | commas: a point at `0`, `∅` at `1`; `hD` asks a final object; adjoint `X ↦ (X → ∗)`; in the poset `hD` fails and no adjoint exists; `K = ∅`: `hD` is a final object of `D`, restriction is `Fun(C, D) → Δ[0]`, adjoint the constant functor | holds; `SSet.comma δ b` is `K ×_C C_{b/}` (read at the pin), the shape of right Kan extensions | none |
| `relRightKanExtendedFunctors` (L6; `C D E : SSet.{u}`; none) | `P = ⊤`; `P = ⊥`, `E = Δ[0]` | `P = ⊤`: comma has the initial vertex `id_b`, every `F` qualifies; `P = ⊥`: comma empty, `F(b)` final for all `b` | intended subcategory | none |
| `restrictionToPullback` (L6; same) | `P = ⊤` | restriction is an iso, map is an iso onto the pullback | commutation proof is the naturality square of `pre`, the right way round | none |
| `relRightKanExtendable` (L6; same) | `P = ⊤`; `P = ⊥`, `E = Δ[0]` | `P = ⊤`: `σ = coneMap ≫ F₀` works, all of the pullback; `P = ⊥`: nonempty iff `D` has a final object | intended subcategory | none |
| `exists_trivialFibration_relRightKanExtendedFunctors` (L6; same; `[Quasicategory C] [Quasicategory D] [Quasicategory E] [CategoricalFibration U]`) | `P = ⊤`; `P = ⊥`, `E = Δ[0]` | `P = ⊤`: `h` is an isomorphism; `P = ⊥`: `Fun(C, D_fin) → Δ[0]` or `∅ → ∅`, the final objects forming a contractible Kan complex or nothing | holds; `SSet.CategoricalFibration` is an inner fibration lifting equivalences with given source (read at the pin), Kerodon's isofibration for ∞-categories | none |
| `hasLimitsOfSize_spaces` (L8; `SSet.spaces.{u} : SSet.{u+1}`, sizes `{u, u+1}`) | `K = ∅`, `∂Δ[1]`, `Λ[2,2]` | `Δ[0]`; `X × Y`; path space (loops for `pt → X ← pt`) | holds; invariant under the isomorphism `spaces ≅ 𝒮` | none |
| `hasColimitsOfSize_spaces` (L8; same) | `K = ∅`, `∂Δ[1]`, span `pt ← ∂Δ[1] → pt` | `∅`; `X ⊔ Y`; a circle | holds | none |
| `hasLimitsOfSize_catInfty` (L9; `SSet.catInfty.{u} : SSet.{u+1}`) | `K = ∅`, `∂Δ[1]`, cospan of two points in `D` | `Δ[0]`; product; the Kan complex of isomorphisms `x ≅ y` | holds | none |
| `hasColimitsOfSize_catInfty` (L9; same) | `K = ∅`; constant `Δ[1] → QC` at `Δ[0]`; `pt ← ∂Δ[1] → Δ[1]` | `∅`; `Δ[0]`; the ∞-category with homotopy category the monoid `ℕ` | holds | none |
| `IsColimitDiagram` (L12; `K C : SSet.{u}`; none) | `K = ∅`, `C = Δ[1]` | `F = 0` initial vertex of the coslice `C`: true; `F = 1`: false | intended predicate | none |
| `IsCartesianTransformation` (L12; same) | `K = Δ[0]`; `K = Δ[1]`, `C = N(Set)` | `K = Δ[0]`: only the degenerate edge, square with two identity sides, always a pullback; `K = Δ[1]`: cone point `G(x)` over `F(x) → F(y) ← G(y)` (the cospan `σ(1,0) → σ(1,1) ← σ(0,1)` of `SSet.IsPullbackSquare`, read at the pin) | the naturality square of `γ : G → F`, as Kerodon Def. 7.7.1.1 | none |
| `atVertex` (L12; `X : SSet.{u}`; none) | `i = 0, 1` | inclusions `{i} × X ⊆ Δ[1] × X` | intended | none |
| `isColimitDiagram_iff_isCartesianTransformation_spaces` (L12; `K : SSet.{u}`, lifted to `u+1`) | `K = ∅`; `K = B(ℤ/2)` with the free action over the trivial one; the same in `N(Set)` | `K = ∅`: `F = ∅`, `γ : G → ∅` always cartesian (one degenerate edge) and `G = ∅` since `∅` is strict initial: both sides true; `B(ℤ/2)`: source colimit a point, square `{a,b}, pt, pt, B(ℤ/2)` a pullback: both true; in sets the square has `2 ≠ 1` points: the statement is special to spaces | holds; hypotheses `hF`, `hγ` are those of HTT Thm 6.1.3.9 (4) | see C02 |

**The README, statement by statement.** Every one of the 148 labelled targets was instantiated in the same way;
the 10 rows below are a sample across the layers (the rest are in my notes, and none led to a change). "K. tag"
means I read the Kerodon statement at that tag and its hypotheses are those of the README.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1.6 truncation | `n = −2, −1`; (b) `n = 0, 1` | `Λ[1,0] = Δ[0]`: final; `∂Δ[1]`: `Hom(W,X) → Hom(W,X)²` an equivalence iff empty or contractible; `n = 0`: `f` iso; `n = 1`: diagonal `X → X ×_Y X` iso | indices right | none |
| 1.3.3 copowers in `𝒮_{<κ}` | acyclic `K`, `π₁` simple of size `≥ κ` (K. tags 05QA, 05QB) | copower condition holds, `K → pt` not a weak equivalence | the failing direction is the one named | none |
| 2.1.4 truncated fibers | `X` two points in `𝒮`, `K = ∅`, `∂Δ[1]` | `id_X` final over `X`, `X` not final; `X ×_X X = X` (2 points) vs `X × X` (4) | connectivity bounds sharp | none |
| 3.1.5 fibers (K. tag 02WU) | `Δ[0] ⊔ Δ[0] → Δ[1]`; poset `{x<y, z<w, x<w, y<w} → [1]` | `Hom(a,b) = ∅` vs a point; cocartesian lifts `x, y → w`, `w` not initial in `{z<w}`, no map `x → z` | both Checks hold | none |
| 5.2.4 initial objects (K. tag 039B) | `N([n])`; `C = Λ[2,2]`, `D = N{a<c, b<c}`, `E = Δ[0]` | limit at `0`; `Λ[2,2]` has a final object and no `U`-limit solution exists | the README's "initial" is right, the source's "final" is not | none |
| 5.3.4 base change (K. tag 02P6) | `pr₂ : Δ[1]² → Δ[1]` over `{1}`; right fibration `{0} → Δ[1]` over `{1}` | `Δ[1] × {1}` contains the final vertex; `∅ → {0}` not right cofinal | cocartesian is needed and suffices | none |
| 8.3.2 bounded forms (K. tag 05RT) | regular and singular `λ` | `cf(λ) = λ`; proof uses only `cf(λ)` | the README's remark on the source is right | none |
| 11.2.3 target fibration | `∅ → pt` in sets; `{a<c, b<c}` | cartesian, not cocartesian (`ev₀(u)` not invertible); `Hom_{/c}(b, a) = ∅` against a point | Checks hold | none |
| 12.4.4 `𝒮` against `QC` | `Λ[2,1] ⊆ Δ[2]` pulled back along `0 → 2` | pieces `{0}`, `{2}`, `∅`; pushout two points, pullback `Δ[1]` | Check holds | none |
| 13.3.2 cartesian, right | `Δ[1]`, `f(1) = Δ[0] → f(0) = Δ[1]` at `0` | `{a<b, a<c}`; without `σ` the chain `b′ < a′ < c` | opposition needed | none |

**Conventions with a witness.** Limits against colimits (`1` and `0` in `Δ[1]`), final against initial maps
(`{1}` and `{0}` in `Δ[1]`), left against right Kan extensions (`{0} → Δ[1]`), cartesian against cocartesian for
the target fibration (`∅ → pt` in sets), covariant against contravariant transport (§9.1.4, §13.3.2) and the
opposite hidden in `SSet.spaces` and `SSet.catInfty` (§13.4.2) each have a computed witness in the README, and
each agrees with the pinned definition I opened: `SSet.comma` is `A ×_B B_{b/}`, `SSet.IsFinal` is weak
contractibility of those commas, `SSet.IsPullbackSquare` has cone point `σ(0,0)`.

**Library claims.** Each "the pinned libraries have no …" of the README and the docstring was checked by search at
the pins: no oriented fiber product, weighted nerve, homotopy colimit of a diagram of simplicial sets, transport
representation, universal cocartesian fibration or bounded ∞-category of spaces; homotopy pullbacks exist only
for topological spaces (`TauCeti/Topology/Homotopy/HomotopyPullback`), not for Kan complexes. None of the 15
theorems is proved at the pins: `SSet.HasLimitsOfSize` and its three companions occur only in
`TauCeti/AlgebraicTopology/Quasicategory/HasLimits.lean`, with no instance for `SSet.spaces`, `SSet.catInfty` or
an internal hom.

**Dependencies inside the roadmap.** All 148 targets have a *Needs:* line; the graph of those lines has no cycle.
Ten targets list a later section (§1.1.6, for its power form only, §4.1.1, §7.1.1, §7.3.1, §8.2.1, §9.2.1,
§12.2.1, §12.3.4, §13.2.1, §13.2.2); in each case the later section does not need the earlier one.

**Policy.** The pull request changes only the package folder (README, Lean file, manifest, metadata, reports);
`additions.json` is empty and no supplier is edited. No gap token or "must provide" contract, no pull-request
number, date, machine path or process word in the README or the docstrings; every target has a locator or the
sentence saying it is proved from its *Needs:* items; no algorithm.

**Ownership.** Searched by object in the roadmaps on main and at the open heads available to me: limits and Kan
extensions of ∞-categories are stated on main in GeneralizedCohomology §2.11 and EnhancedDerivedSheaves §E0.4,
§E0.7, §E3.1 (unchanged at the open revision of EnhancedDerivedSheaves), and in the open HTT-based family's
LimitsAndKanExtensions. The README's "Scope and ownership" describes each overlap accurately (I compared its
account of §E0.4 and §E3.1 with their text on main). It consumes none of them, and none of their Lean files
declares a name or a conclusion of this one. See "For the human reviewers" for what remains a decision.

**Copyright, licences and scope.** Wording: beside the 84 statements above I set five further passages against
the source: the definition of creation of limits in §2.2.2 (Kerodon line 55444), the route of §5.3.4 (line
57701), the route of §7.1.5 (line 60016), the hypothesis list of §12.4.1 (b) (line 67737) and the docstring of
`ExhibitsLimit` (line 54696). All are the README's own sentences in the family's notation; where a list of
hypotheses or of equivalent conditions keeps the source's order (§8.3.5 against line 61324, §12.4.2 against line
67847) the mathematics leaves no other. Arrangement, by number, from the locators each section carries: 1.1 ↔
7.1.1 with 7.1.3; 1.2 ↔ the end of 7.1.1; 1.3 ↔ 7.1.2; Layer 2 ↔ 7.1.4; 3.1–3.3 ↔ 7.1.5–7.1.7; 4.1–4.3 ↔
7.1.8–7.1.10; 5.1–5.3 ↔ 7.2.1–7.2.3; 6.1–6.6 ↔ 7.3.1–7.3.6; 7.1 ↔ 7.3.8; 7.2 ↔ 7.3.7; 7.3 ↔ 7.3.9; 8.1–8.3 ↔
7.4.1–7.4.3; 9.1 ↔ 7.4.4 with 8.6.8; 9.2 ↔ 7.4.5 with 7.4.6; 10.1 ↔ 7.5.1–7.5.5; 10.2 ↔ 7.5.6–7.5.8; 11.1–11.5
↔ 7.6.1–7.6.6; 12.1 ↔ 7.7.1; 12.2 ↔ 7.7.2; 12.3 ↔ 7.7.3–7.7.5 with 7.7.7; 12.4 ↔ 7.7.6; 10.3 and Layer 13 ↔
nothing. The layers are not the source's sections (four layers for §7.1, two each for §7.3 and §7.4, the order of
7.3.7 and 7.3.8 exchanged, 7.4.6 and 7.7.7 absorbed), and the common order of the sections is the one the *Needs:*
lines force: §3.2.1 needs §3.1.1 and §3.1.4, §3.3.1 needs §3.2.1; §4.2.1 and §4.3.1 need §4.1.2; §5.2.1 needs
§5.1.1 and §5.3.1 needs §5.2.1; §6.2.1 needs §6.1.1, §6.3.1 needs §6.2.1, §6.4.1 needs §6.2.3 and §6.3.1, §6.5.1
needs §6.4.2, §6.6.3 needs §6.5.2; §8.2.1 needs §8.1.3 and §8.3.1 needs §8.2.3; §11.3.1 needs §11.2.2, §11.4.1
needs §11.3.1, §11.5.1 needs §11.4.1; §12.2.1 needs §12.1.1 and §12.4.3 needs §12.2.1. I raise no finding; the
fact is put to the human reviewers below. Reuse: no table, figure, list of exercises or numerical data is taken
over; the two exercises of the source that are used (7.1.2.12, 7.1.4.9) are cited for a statement, not
reproduced. I found no public formalisation that the Lean file's names and binders follow.

The lines `Source independence:` and `Research link:` that close this check stand at the head of the report.

### Supplier citations

Every citation of another roadmap in a *Needs:* line, 455 in all, one row each. The three Parts
InfinityCategoryFoundations, CartesianFibrations and Straightening were read at the head of the open pull request
that adds them with the family index; AdjointFunctorsAndLocalizations at the head of its open pull request; Part
ModelCategories on main; Part KanQuillen at the head of the open pull request that adds it. "yes" in the fourth
column means that the cited unit's opening statement covers the use made of it; "full" in the note marks the 18
sections whose whole text I read, for the rest I read the title and the first sentences.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1.1 | Part InfinityCategoryFoundations §7.2 | yes | yes | |
| §1.1.1 | Part InfinityCategoryFoundations §7.3 | yes | yes | |
| §1.1.1 | Part InfinityCategoryFoundations §10.1 | yes | yes | |
| §1.1.1 | Part InfinityCategoryFoundations §10.4.6 | yes | yes | |
| §1.1.1 | Part InfinityCategoryFoundations §10.4.8 | yes | yes | |
| §1.1.1 | Part InfinityCategoryFoundations §12.1 | yes | yes | |
| §1.1.2 | Part InfinityCategoryFoundations §10.2.1 | yes | yes | |
| §1.1.2 | Part InfinityCategoryFoundations §10.3.1 | yes | yes | |
| §1.1.2 | Part InfinityCategoryFoundations §10.3.6 | yes | yes | |
| §1.1.2 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §1.1.2 | Part InfinityCategoryFoundations §11.3.1 | yes | yes | |
| §1.1.2 | Part InfinityCategoryFoundations §11.3.6 | yes | yes | |
| §1.1.3 | Part InfinityCategoryFoundations §11.3.9 | yes | yes | |
| §1.1.4 | Part InfinityCategoryFoundations §5.6.4 | yes | yes | |
| §1.1.4 | Part InfinityCategoryFoundations §7.3 | yes | yes | |
| §1.1.4 | Part CartesianFibrations §2.2.6 | yes | yes | |
| §1.1.5 | Part InfinityCategoryFoundations §7.2 | yes | yes | |
| §1.1.5 | Part InfinityCategoryFoundations §10.1 | yes | yes | |
| §1.1.6 | Part InfinityCategoryFoundations §11.2.1 | yes | yes | |
| §1.1.6 | Part InfinityCategoryFoundations §11.2.3 | yes | yes | |
| §1.1.6 | Part InfinityCategoryFoundations §11.2.7 | yes | yes | |
| §1.1.6 | Part InfinityCategoryFoundations §11.2.8 | yes | yes | |
| §1.2.1 | Part InfinityCategoryFoundations §6.1 | yes | yes | |
| §1.2.1 | Part InfinityCategoryFoundations §7.7 | yes | yes | |
| §1.2.1 | Part InfinityCategoryFoundations §10.3.3 | yes | yes | |
| §1.2.1 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §1.2.2 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes | |
| §1.2.2 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes | |
| §1.2.2 | AdjointFunctorsAndLocalizations §6.1.1 | yes | yes | |
| §1.2.2 | AdjointFunctorsAndLocalizations §6.1.2 | yes | yes | |
| §1.3.1 | Part InfinityCategoryFoundations §10.4.1 | yes | yes | |
| §1.3.1 | Part InfinityCategoryFoundations §10.4.6 | yes | yes | |
| §1.3.2 | Part InfinityCategoryFoundations §1.1 | yes | yes | |
| §1.3.2 | Part InfinityCategoryFoundations §7.7 | yes | yes | |
| §1.3.2 | Part InfinityCategoryFoundations §10.5.2 | yes | yes | |
| §1.3.2 | Part InfinityCategoryFoundations §10.5.6 | yes | yes | |
| §1.3.2 | Part InfinityCategoryFoundations §10.5.7 | yes | yes | |
| §1.3.2 | Part Straightening §3.1.1 | yes | yes | |
| §1.3.2 | Part Straightening §3.1.2 | yes | yes | |
| §1.3.2 | Part Straightening §3.1.4 | yes | yes | |
| §1.3.3 | Part InfinityCategoryFoundations §14.1 | yes | yes | |
| §1.3.3 | Part InfinityCategoryFoundations §14.2 | yes | yes | |
| §1.3.3 | Part Straightening §3.1.6 | yes | yes | |
| §1.3.4 | Part InfinityCategoryFoundations §11.3.20 | yes | yes | |
| §1.3.4 | Part InfinityCategoryFoundations §14.3 | yes | yes | |
| §1.3.5 | Part InfinityCategoryFoundations §10.5.8 | yes | yes | |
| §2.1.2 | Part InfinityCategoryFoundations §7.3 | yes | yes | |
| §2.1.2 | Part InfinityCategoryFoundations §7.7 | yes | yes | |
| §2.1.2 | Part InfinityCategoryFoundations §10.1.5 | yes | yes | |
| §2.1.3 | Part InfinityCategoryFoundations §12.1 | yes | yes | |
| §2.1.4 | Part InfinityCategoryFoundations §3.1 | yes | yes | |
| §2.1.4 | Part InfinityCategoryFoundations §5.6.6 | yes | yes | |
| §2.1.4 | Part InfinityCategoryFoundations §11.2.8 | yes | yes | |
| §2.1.4 | Part InfinityCategoryFoundations §11.2.10 | yes | yes | |
| §2.1.4 | Part InfinityCategoryFoundations §11.2.16 | yes | yes | full |
| §2.1.4 | Part InfinityCategoryFoundations §11.3.6 | yes | yes | |
| §2.1.4 | Part InfinityCategoryFoundations §11.3.16 | yes | yes | |
| §2.1.4 | Part InfinityCategoryFoundations §11.3.21 | yes | yes | |
| §2.1.5 | Part InfinityCategoryFoundations §12.1 | yes | yes | |
| §2.2.1 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes | |
| §2.2.1 | AdjointFunctorsAndLocalizations §2.2.1 | yes | yes | |
| §2.2.1 | AdjointFunctorsAndLocalizations §3.1.1 | yes | yes | |
| §2.2.1 | AdjointFunctorsAndLocalizations §6.1.4 | yes | yes | |
| §2.2.1 | Part InfinityCategoryFoundations §11.3.1 | yes | yes | |
| §2.2.3 | Part InfinityCategoryFoundations §5.6.4 | yes | yes | |
| §2.2.3 | Part InfinityCategoryFoundations §5.6.8 | yes | yes | |
| §2.2.4 | AdjointFunctorsAndLocalizations §4.1.2 | yes | yes | |
| §2.2.4 | AdjointFunctorsAndLocalizations §4.1.4 | yes | yes | |
| §2.2.4 | AdjointFunctorsAndLocalizations §4.2.4 | yes | yes | |
| §2.2.4 | Part InfinityCategoryFoundations §11.3.9 | yes | yes | |
| §3.1.1 | Part InfinityCategoryFoundations §10.1 | yes | yes | |
| §3.1.1 | Part InfinityCategoryFoundations §10.1.5 | yes | yes | |
| §3.1.1 | Part InfinityCategoryFoundations §12.1 | yes | yes | |
| §3.1.2 | Part InfinityCategoryFoundations §10.4.8 | yes | yes | |
| §3.1.3 | AdjointFunctorsAndLocalizations §4.1.2 | yes | yes | |
| §3.1.3 | AdjointFunctorsAndLocalizations §4.2.4 | yes | yes | |
| §3.1.3 | AdjointFunctorsAndLocalizations §9.1.2 | yes | yes | |
| §3.1.3 | Part InfinityCategoryFoundations §7.1 | yes | yes | |
| §3.1.3 | Part InfinityCategoryFoundations §12.3.1 | yes | yes | |
| §3.1.4 | Part InfinityCategoryFoundations §5.6.4 | yes | yes | |
| §3.1.4 | Part InfinityCategoryFoundations §7.3 | yes | yes | |
| §3.1.4 | Part InfinityCategoryFoundations §10.4.2 | yes | yes | |
| §3.1.4 | Part CartesianFibrations §2.2.6 | yes | yes | |
| §3.1.5 | Part CartesianFibrations §1.2.1 | yes | yes | |
| §3.1.5 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §3.1.5 | Part CartesianFibrations §3.1 | yes | yes | |
| §3.2.1 | Part InfinityCategoryFoundations §5.5 | yes | yes | |
| §3.2.1 | Part InfinityCategoryFoundations §5.6.4 | yes | yes | |
| §3.2.1 | Part InfinityCategoryFoundations §7.3 | yes | yes | |
| §3.2.3 | Part InfinityCategoryFoundations §10.1.1 | yes | yes | |
| §3.2.3 | Part CartesianFibrations §1.4 | yes | yes | |
| §3.2.4 | Part InfinityCategoryFoundations §5.2 | yes | yes | |
| §3.2.5 | Part InfinityCategoryFoundations §2.1 | yes | yes | |
| §3.2.5 | Part InfinityCategoryFoundations §5.6.4 | yes | yes | |
| §3.2.5 | Part InfinityCategoryFoundations §10.1.11 | yes | yes | |
| §3.2.5 | Part InfinityCategoryFoundations §10.4.3 | yes | yes | |
| §3.2.5 | Part CartesianFibrations §2.2.6 | yes | yes | |
| §3.3.1 | Part CartesianFibrations §1.1.1 | yes | yes | |
| §3.3.1 | Part CartesianFibrations §1.1.2 | yes | yes | |
| §3.3.1 | Part InfinityCategoryFoundations §5.6.8 | yes | yes | |
| §3.3.3 | Part InfinityCategoryFoundations §8.2 | yes | yes | |
| §3.3.4 | Part CartesianFibrations §1.2.12 | yes | yes | |
| §3.3.4 | Part CartesianFibrations §2.1.1 | yes | yes | |
| §3.3.4 | Part CartesianFibrations §3.1 | yes | yes | |
| §3.3.5 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §3.3.5 | Part CartesianFibrations §1.3.3 | yes | yes | |
| §4.1.2 | Part InfinityCategoryFoundations §5.5.1 | yes | yes | |
| §4.1.2 | Part InfinityCategoryFoundations §5.6.2 | yes | yes | |
| §4.1.2 | Part InfinityCategoryFoundations §6.1 | yes | yes | |
| §4.1.4 | Part InfinityCategoryFoundations §5.5.11 | yes | yes | |
| §4.2.1 | Part InfinityCategoryFoundations §10.3.1 | yes | yes | |
| §4.2.1 | Part InfinityCategoryFoundations §10.3.2 | yes | yes | |
| §4.2.2 | Part InfinityCategoryFoundations §8.2.1 | yes | yes | |
| §4.2.2 | Part InfinityCategoryFoundations §8.2.2 | yes | yes | |
| §4.2.2 | Part InfinityCategoryFoundations §8.2.4 | yes | yes | |
| §4.2.2 | Part InfinityCategoryFoundations §8.3.7 | yes | yes | |
| §4.3.2 | Part CartesianFibrations §2.1.1 | yes | yes | |
| §4.3.2 | Part CartesianFibrations §3.1 | yes | yes | |
| §5.1.1 | Part InfinityCategoryFoundations §9.3.1 | yes | yes | |
| §5.1.1 | Part InfinityCategoryFoundations §9.3.2 | yes | yes | full |
| §5.1.1 | Part InfinityCategoryFoundations §9.3.3 | yes | yes | full |
| §5.1.1 | Part InfinityCategoryFoundations §9.3.5 | yes | yes | |
| §5.1.1 | Part InfinityCategoryFoundations §9.3.6 | yes | yes | full |
| §5.1.1 | Part InfinityCategoryFoundations §9.5.5 | yes | yes | |
| §5.1.1 | Part InfinityCategoryFoundations §11.3.14 | yes | yes | full |
| §5.1.2 | Part InfinityCategoryFoundations §1.1 | yes | yes | |
| §5.1.2 | Part InfinityCategoryFoundations §5.3 | yes | yes | |
| §5.1.2 | Part InfinityCategoryFoundations §8.2.23 | yes | yes | |
| §5.1.2 | Part InfinityCategoryFoundations §8.2.31 | yes | yes | |
| §5.1.2 | Part InfinityCategoryFoundations §9.3.2 | yes | yes | full |
| §5.1.2 | Part InfinityCategoryFoundations §9.3.6 | yes | yes | full |
| §5.1.2 | Part InfinityCategoryFoundations §9.5.5 | yes | yes | |
| §5.1.2 | Part InfinityCategoryFoundations §7.4 | yes | yes | |
| §5.1.3 | AdjointFunctorsAndLocalizations §8.1.2 | yes | yes | |
| §5.1.3 | AdjointFunctorsAndLocalizations §8.1.3 | yes | yes | |
| §5.1.3 | AdjointFunctorsAndLocalizations §12.1.1 | yes | yes | |
| §5.1.3 | AdjointFunctorsAndLocalizations §13.2.4 | yes | yes | |
| §5.2.1 | Part InfinityCategoryFoundations §8.2.23 | yes | yes | |
| §5.2.1 | Part InfinityCategoryFoundations §8.2.24 | yes | yes | |
| §5.2.1 | Part InfinityCategoryFoundations §9.3.4 | yes | yes | |
| §5.2.1 | Part InfinityCategoryFoundations §9.6 | yes | yes | |
| §5.2.1 | Part InfinityCategoryFoundations §10.2.2 | yes | yes | |
| §5.2.1 | Part InfinityCategoryFoundations §10.2.4 | yes | yes | |
| §5.2.2 | Part InfinityCategoryFoundations §8.2.25 | yes | yes | |
| §5.2.2 | Part InfinityCategoryFoundations §10.3.3 | yes | yes | |
| §5.2.3 | Part InfinityCategoryFoundations §8.2.31 | yes | yes | |
| §5.2.4 | Part CartesianFibrations §1.1.1 | yes | yes | |
| §5.3.1 | Part InfinityCategoryFoundations §9.3.4 | yes | yes | |
| §5.3.1 | Part InfinityCategoryFoundations §9.6 | yes | yes | |
| §5.3.1 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §5.3.3 | AdjointFunctorsAndLocalizations §4.2.4 | yes | yes | |
| §5.3.3 | AdjointFunctorsAndLocalizations §6.1.3 | yes | yes | |
| §5.3.3 | Part InfinityCategoryFoundations §11.3.15 | yes | yes | |
| §5.3.4 | Part InfinityCategoryFoundations §11.3.14 | yes | yes | full |
| §5.3.4 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §5.3.4 | Part CartesianFibrations §4.3.2 | yes | yes | |
| §5.3.4 | Part CartesianFibrations §4.3.9 | yes | yes | |
| §5.3.4 | Part CartesianFibrations §6.1.1 | yes | yes | |
| §5.3.4 | Part CartesianFibrations §6.1.2 | yes | yes | |
| §5.3.5 | Part InfinityCategoryFoundations §9.3.6 | yes | yes | full |
| §5.3.5 | Part InfinityCategoryFoundations §9.5.5 | yes | yes | |
| §5.3.6 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §6.1.1 | Part InfinityCategoryFoundations §10.3.6 | yes | yes | |
| §6.1.1 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §6.1.1 | Part InfinityCategoryFoundations §12.1 | yes | yes | |
| §6.1.2 | Part InfinityCategoryFoundations §10.3.3 | yes | yes | |
| §6.1.2 | Part InfinityCategoryFoundations §12.1 | yes | yes | |
| §6.2.1 | Part InfinityCategoryFoundations §5.5.12 | yes | yes | |
| §6.2.1 | Part InfinityCategoryFoundations §5.5.17 | yes | yes | |
| §6.2.2 | Part InfinityCategoryFoundations §7.2 | yes | yes | |
| §6.2.2 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §6.2.3 | Part CartesianFibrations §3.1 | yes | yes | |
| §6.2.3 | Part CartesianFibrations §3.2 | yes | yes | |
| §6.3.2 | AdjointFunctorsAndLocalizations §4.1.2 | yes | yes | |
| §6.3.2 | AdjointFunctorsAndLocalizations §4.2.4 | yes | yes | |
| §6.3.2 | AdjointFunctorsAndLocalizations §6.1.3 | yes | yes | |
| §6.3.2 | Part CartesianFibrations §1.1.1 | yes | yes | |
| §6.3.3 | Part InfinityCategoryFoundations §10.3.10 | yes | yes | |
| §6.4.1 | Part CartesianFibrations §3.2 | yes | yes | |
| §6.4.2 | Part CartesianFibrations §3.2 | yes | yes | |
| §6.4.2 | Part InfinityCategoryFoundations §7.1 | yes | yes | |
| §6.5.1 | Part CartesianFibrations §3.2 | yes | yes | |
| §6.5.1 | Part CartesianFibrations §7.4 | yes | yes | |
| §6.5.1 | Part InfinityCategoryFoundations §10.3.1 | yes | yes | |
| §6.5.1 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §6.5.2 | Part InfinityCategoryFoundations §7.6 | yes | yes | |
| §6.5.3 | Part CartesianFibrations §4.2.1 | yes | yes | |
| §6.5.3 | Part CartesianFibrations §6.1.1 | yes | yes | |
| §6.5.4 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §6.6.1 | Part InfinityCategoryFoundations §2.1 | yes | yes | |
| §6.6.1 | Part InfinityCategoryFoundations §10.1.8 | yes | yes | |
| §6.6.1 | Part InfinityCategoryFoundations §10.1.9 | yes | yes | |
| §6.6.2 | Part InfinityCategoryFoundations §10.1 | yes | yes | |
| §6.6.2 | Part InfinityCategoryFoundations §10.4.8 | yes | yes | |
| §6.6.3 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes | |
| §6.6.3 | AdjointFunctorsAndLocalizations §2.2.1 | yes | yes | |
| §6.6.3 | AdjointFunctorsAndLocalizations §6.1.1 | yes | yes | |
| §6.6.3 | AdjointFunctorsAndLocalizations §6.1.2 | yes | yes | |
| §6.6.5 | Part InfinityCategoryFoundations §7.2 | yes | yes | |
| §6.6.5 | Part InfinityCategoryFoundations §7.3 | yes | yes | |
| §6.6.5 | Part InfinityCategoryFoundations §8.3.4 | yes | yes | |
| §7.1.1 | Part InfinityCategoryFoundations §2.1 | yes | yes | |
| §7.1.3 | Part InfinityCategoryFoundations §7.6 | yes | yes | |
| §7.1.5 | Part InfinityCategoryFoundations §2.1 | yes | yes | |
| §7.1.5 | Part InfinityCategoryFoundations §5.6.4 | yes | yes | |
| §7.1.5 | Part InfinityCategoryFoundations §7.6 | yes | yes | |
| §7.1.5 | Part InfinityCategoryFoundations §10.4.3 | yes | yes | |
| §7.1.5 | Part CartesianFibrations §2.2.6 | yes | yes | |
| §7.1.7 | Part CartesianFibrations §3.2 | yes | yes | |
| §7.2.1 | Part InfinityCategoryFoundations §8.3.10 | yes | yes | |
| §7.2.1 | Part InfinityCategoryFoundations §8.3.11 | yes | yes | |
| §7.2.1 | Part InfinityCategoryFoundations §8.3.12 | yes | yes | |
| §7.2.1 | Part InfinityCategoryFoundations §8.3.13 | yes | yes | |
| §7.3.1 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §7.3.1 | Part CartesianFibrations §3.1 | yes | yes | |
| §7.3.2 | Part CartesianFibrations §1.2.1 | yes | yes | |
| §8.1.1 | Part InfinityCategoryFoundations §1.1 | yes | yes | |
| §8.1.1 | Part InfinityCategoryFoundations §10.1.1 | yes | yes | |
| §8.1.1 | Part InfinityCategoryFoundations §11.2.5 | yes | yes | |
| §8.1.1 | Part InfinityCategoryFoundations §14.2 | yes | yes | |
| §8.1.1 | Part Straightening §3.1.4 | yes | yes | |
| §8.1.1 | Part Straightening §3.1.6 | yes | yes | |
| §8.1.2 | Part Straightening §4.1.5 | yes | yes | |
| §8.1.2 | Part Straightening §4.2.1 | yes | yes | |
| §8.1.2 | Part Straightening §4.3.12 | yes | yes | |
| §8.1.2 | Part CartesianFibrations §2.2.6 | yes | yes | |
| §8.1.2 | Part CartesianFibrations §4.2.11 | yes | yes | |
| §8.1.2 | Part CartesianFibrations §4.2.19 | yes | yes | |
| §8.1.2 | Part InfinityCategoryFoundations §10.3.1 | yes | yes | |
| §8.1.2 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §8.1.3 | Part InfinityCategoryFoundations §5.4 | yes | yes | |
| §8.1.3 | Part InfinityCategoryFoundations §14.2 | yes | yes | |
| §8.1.3 | Part InfinityCategoryFoundations §14.4 | yes | yes | |
| §8.1.3 | Part CartesianFibrations §2.1.10 | yes | yes | |
| §8.1.3 | Part Straightening §3.0.1 | yes | yes | full |
| §8.1.3 | Part Straightening §4.1.5 | yes | yes | |
| §8.1.4 | Part Straightening §4.3.12 | yes | yes | |
| §8.1.5 | Part Straightening §5.7.1 | yes | yes | |
| §8.1.5 | Part Straightening §5.7.9 | yes | yes | |
| §8.1.5 | Part InfinityCategoryFoundations §14.3 | yes | yes | |
| §8.1.5 | AdjointFunctorsAndLocalizations §9.2.1 | yes | yes | |
| §8.2.1 | Part InfinityCategoryFoundations §5.4 | yes | yes | |
| §8.2.2 | Part Straightening §4.1.1 | yes | yes | |
| §8.2.2 | Part Straightening §4.3.12 | yes | yes | |
| §8.3.1 | Part CartesianFibrations §4.2.11 | yes | yes | |
| §8.3.1 | Part CartesianFibrations §6.3.2 | yes | yes | |
| §8.3.1 | Part CartesianFibrations §6.3.4 | yes | yes | |
| §8.3.1 | Part InfinityCategoryFoundations §7.7.3 | yes | yes | full |
| §8.3.1 | Part Straightening §3.0.1 | yes | yes | full |
| §8.3.2 | Part CartesianFibrations §7.5.8 | yes | yes | |
| §8.3.2 | Part InfinityCategoryFoundations §14.1 | yes | yes | |
| §8.3.2 | Part InfinityCategoryFoundations §14.2 | yes | yes | |
| §8.3.3 | Part CartesianFibrations §6.3.1 | yes | yes | |
| §8.3.3 | Part CartesianFibrations §6.3.2 | yes | yes | |
| §8.3.3 | Part CartesianFibrations §6.3.4 | yes | yes | |
| §8.3.3 | Part CartesianFibrations §7.5.8 | yes | yes | |
| §8.3.3 | Part InfinityCategoryFoundations §7.3.3 | yes | yes | full |
| §8.3.3 | Part InfinityCategoryFoundations §8.2.6 | yes | yes | |
| §8.3.3 | Part InfinityCategoryFoundations §8.2.14 | yes | yes | |
| §8.3.3 | Part InfinityCategoryFoundations §10.3.2 | yes | yes | |
| §8.3.3 | Part InfinityCategoryFoundations §14.1 | yes | yes | |
| §8.3.3 | Part InfinityCategoryFoundations §14.2 | yes | yes | |
| §8.3.4 | AdjointFunctorsAndLocalizations §4.4.1 | yes | yes | |
| §8.3.4 | Part Straightening §3.1.4 | yes | yes | |
| §8.3.5 | Part Straightening §5.7.9 | yes | yes | |
| §8.3.5 | Part InfinityCategoryFoundations §11.3.15 | yes | yes | |
| §9.1.1 | Part CartesianFibrations §4.1 | yes | yes | |
| §9.1.1 | Part Straightening §3.1.6 | yes | yes | |
| §9.1.1 | Part Straightening §4.2.6 | yes | yes | |
| §9.1.1 | Part Straightening §4.2.7 | yes | yes | |
| §9.1.1 | Part Straightening §4.3.8 | yes | yes | |
| §9.1.1 | Part Straightening §4.3.13 | yes | yes | |
| §9.1.1 | Part Straightening §5.7.5 | yes | yes | |
| §9.1.1 | Part Straightening §5.8.1 | yes | yes | |
| §9.1.2 | Part Straightening §3.0.1 | yes | yes | full |
| §9.1.2 | Part Straightening §3.1.1 | yes | yes | |
| §9.1.2 | Part Straightening §3.1.2 | yes | yes | |
| §9.1.2 | Part Straightening §3.1.6 | yes | yes | |
| §9.1.2 | Part Straightening §4.1.1 | yes | yes | |
| §9.1.2 | Part Straightening §4.2.1 | yes | yes | |
| §9.1.2 | Part Straightening §4.3.11 | yes | yes | |
| §9.1.2 | Part CartesianFibrations §2.1.10 | yes | yes | |
| §9.1.2 | Part CartesianFibrations §6.1.4 | yes | yes | |
| §9.1.2 | Part CartesianFibrations §6.1.8 | yes | yes | |
| §9.1.4 | Part Straightening §7.2.6 | yes | yes | |
| §9.1.4 | Part Straightening §7.2.7 | yes | yes | |
| §9.1.4 | Part Straightening §7.2.8 | yes | yes | |
| §9.1.4 | Part Straightening §7.3.1 | yes | yes | |
| §9.1.4 | Part Straightening §7.3.3 | yes | yes | |
| §9.2.1 | Part Straightening §3.0.1 | yes | yes | full |
| §9.2.1 | Part Straightening §4.1.1 | yes | yes | |
| §9.2.1 | Part Straightening §4.2.4 | yes | yes | |
| §9.2.1 | Part CartesianFibrations §4.2.11 | yes | yes | |
| §9.2.2 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §9.2.2 | Part CartesianFibrations §1.3.18 | yes | yes | |
| §9.2.2 | Part CartesianFibrations §3.2 | yes | yes | |
| §9.2.3 | Part InfinityCategoryFoundations §5.2 | yes | yes | |
| §9.2.3 | Part InfinityCategoryFoundations §10.4.10 | yes | yes | |
| §9.2.3 | Part InfinityCategoryFoundations §11.3.1 | yes | yes | |
| §9.2.3 | Part CartesianFibrations §1.2.1 | yes | yes | |
| §9.2.3 | Part CartesianFibrations §6.2.6 | yes | yes | |
| §9.2.3 | Part CartesianFibrations §6.3.1 | yes | yes | |
| §9.2.3 | Part CartesianFibrations §6.3.5 | yes | yes | |
| §9.2.3 | Part Straightening §3.1.2 | yes | yes | |
| §9.2.3 | Part Straightening §4.3.8 | yes | yes | |
| §9.2.3 | Part Straightening §4.3.13 | yes | yes | |
| §9.2.3 | AdjointFunctorsAndLocalizations §8.1.2 | yes | yes | |
| §9.2.3 | AdjointFunctorsAndLocalizations §8.1.3 | yes | yes | |
| §9.2.3 | AdjointFunctorsAndLocalizations §8.1.5 | yes | yes | |
| §9.2.3 | AdjointFunctorsAndLocalizations §11.1.4 | yes | yes | |
| §9.2.5 | AdjointFunctorsAndLocalizations §8.2.7 | yes | yes | |
| §9.2.5 | Part Straightening §3.1.6 | yes | yes | |
| §10.1.1 | Part CartesianFibrations §4.2.11 | yes | yes | |
| §10.1.1 | Part CartesianFibrations §4.2.14 | yes | yes | |
| §10.1.1 | Part CartesianFibrations §4.2.16 | yes | yes | |
| §10.1.1 | Part CartesianFibrations §4.2.17 | yes | yes | |
| §10.1.1 | Part InfinityCategoryFoundations §5.4 | yes | yes | |
| §10.1.2 | Part CartesianFibrations §4.2.19 | yes | yes | |
| §10.1.2 | Part Straightening §4.2.4 | yes | yes | |
| §10.1.3 | Part InfinityCategoryFoundations §8.3.1 | yes | yes | |
| §10.1.3 | Part InfinityCategoryFoundations §8.3.4 | yes | yes | |
| §10.1.3 | Part InfinityCategoryFoundations §8.3.6 | yes | yes | |
| §10.1.3 | Part CartesianFibrations §4.1 | yes | yes | |
| §10.1.3 | Part CartesianFibrations §4.3.2 | yes | yes | |
| §10.1.3 | Part CartesianFibrations §4.3.10 | yes | yes | |
| §10.1.4 | Part InfinityCategoryFoundations §8.2.2 | yes | yes | |
| §10.1.4 | Part InfinityCategoryFoundations §8.2.4 | yes | yes | |
| §10.1.4 | Part Straightening §3.1.2 | yes | yes | |
| §10.2.1 | Part CartesianFibrations §4.2.1 | yes | yes | |
| §10.2.1 | Part CartesianFibrations §4.2.3 | yes | yes | |
| §10.2.1 | Part CartesianFibrations §4.3.10 | yes | yes | |
| §10.2.2 | Part CartesianFibrations §4.3.1 | yes | yes | |
| §10.2.2 | Part CartesianFibrations §4.3.10 | yes | yes | |
| §10.2.2 | AdjointFunctorsAndLocalizations §8.1.3 | yes | yes | |
| §10.2.3 | Part CartesianFibrations §4.2.1 | yes | yes | |
| §10.2.3 | Part CartesianFibrations §4.2.3 | yes | yes | |
| §10.2.3 | Part CartesianFibrations §4.2.4 | yes | yes | |
| §10.2.3 | Part CartesianFibrations §4.2.8 | yes | yes | |
| §10.2.3 | Part CartesianFibrations §4.2.9 | yes | yes | |
| §10.2.3 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes | yes | full |
| §10.2.3 | ModelCategoryTheory, Part ModelCategories §6.1.4 | yes | yes | full |
| §10.2.3 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes | yes | full |
| §10.2.3 | ModelCategoryTheory, Part KanQuillen §1.2.2 | yes | yes | full |
| §10.2.3 | Part InfinityCategoryFoundations §7.6.1 | yes | yes | |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §3.1.1 | yes | yes | full |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §3.1.4 | yes | yes | full |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §6.1.2 | yes | yes | full |
| §10.3.1 | ModelCategoryTheory, Part ModelCategories §6.1.4 | yes | yes | full |
| §10.3.1 | ModelCategoryTheory, Part KanQuillen §1.2.1 | yes | yes | full |
| §10.3.1 | Part InfinityCategoryFoundations §7.6.1 | yes | yes | |
| §10.3.1 | Part InfinityCategoryFoundations §7.7 | yes | yes | |
| §10.3.1 | Part InfinityCategoryFoundations §8.3.2 | yes | yes | |
| §11.1.1 | Part InfinityCategoryFoundations §10.1.1 | yes | yes | |
| §11.1.1 | Part InfinityCategoryFoundations §10.4.7 | yes | yes | |
| §11.1.1 | Part InfinityCategoryFoundations §10.5.6 | yes | yes | |
| §11.1.1 | Part Straightening §3.1.2 | yes | yes | |
| §11.2.1 | Part InfinityCategoryFoundations §2.1 | yes | yes | |
| §11.2.1 | Part InfinityCategoryFoundations §2.2 | yes | yes | |
| §11.2.2 | Part InfinityCategoryFoundations §6.1 | yes | yes | |
| §11.2.2 | Part InfinityCategoryFoundations §8.2.24 | yes | yes | |
| §11.2.2 | Part InfinityCategoryFoundations §8.2.31 | yes | yes | |
| §11.2.2 | Part InfinityCategoryFoundations §10.3.11 | yes | yes | |
| §11.2.3 | Part CartesianFibrations §1.3.3 | yes | yes | |
| §11.2.3 | Part CartesianFibrations §2.1.1 | yes | yes | |
| §11.2.3 | Part CartesianFibrations §7.4.3 | yes | yes | |
| §11.2.3 | Part CartesianFibrations §7.4.4 | yes | yes | |
| §11.2.3 | Part CartesianFibrations §7.4.5 | yes | yes | |
| §11.2.3 | Part InfinityCategoryFoundations §5.6.6 | yes | yes | |
| §11.2.3 | Part InfinityCategoryFoundations §10.3.1 | yes | yes | |
| §11.2.3 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §11.2.3 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes | |
| §11.2.3 | AdjointFunctorsAndLocalizations §2.2.3 | yes | yes | |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.1.2 | yes | yes | |
| §11.2.3 | AdjointFunctorsAndLocalizations §5.2.1 | yes | yes | |
| §11.3.1 | Part InfinityCategoryFoundations §2.1 | yes | yes | |
| §11.4.1 | Part InfinityCategoryFoundations §1.1 | yes | yes | |
| §11.4.1 | Part InfinityCategoryFoundations §7.6.3 | yes | yes | full |
| §11.4.1 | Part InfinityCategoryFoundations §7.7.3 | yes | yes | full |
| §11.4.1 | Part InfinityCategoryFoundations §8.2.1 | yes | yes | |
| §11.4.1 | Part InfinityCategoryFoundations §8.3.3 | yes | yes | |
| §11.4.1 | Part InfinityCategoryFoundations §8.3.7 | yes | yes | |
| §11.4.1 | Part InfinityCategoryFoundations §13.3.7 | yes | yes | |
| §11.5.1 | Part InfinityCategoryFoundations §8.2.31 | yes | yes | |
| §11.5.1 | Part InfinityCategoryFoundations §14.1 | yes | yes | |
| §12.2.1 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §12.2.1 | Part CartesianFibrations §1.3.13 | yes | yes | |
| §12.2.1 | Part InfinityCategoryFoundations §10.3.1 | yes | yes | |
| §12.2.1 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §12.2.2 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §12.2.3 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §12.3.1 | AdjointFunctorsAndLocalizations §2.1.2 | yes | yes | |
| §12.3.1 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes | |
| §12.3.1 | AdjointFunctorsAndLocalizations §2.2.3 | yes | yes | |
| §12.3.1 | AdjointFunctorsAndLocalizations §6.1.1 | yes | yes | |
| §12.3.1 | AdjointFunctorsAndLocalizations §6.1.4 | yes | yes | |
| §12.3.3 | Part InfinityCategoryFoundations §11.3.25 | yes | yes | |
| §12.3.3 | Part Straightening §5.8.3 | yes | yes | |
| §12.3.4 | Part Straightening §3.1.6 | yes | yes | |
| §12.4.1 | Part InfinityCategoryFoundations §1.1 | yes | yes | |
| §12.4.1 | Part InfinityCategoryFoundations §5.3 | yes | yes | |
| §12.4.1 | Part InfinityCategoryFoundations §7.1 | yes | yes | |
| §12.4.1 | ModelCategoryTheory, Part KanQuillen §2.3.1 | yes | yes | full |
| §12.4.1 | ModelCategoryTheory, Part KanQuillen §2.3.3 | yes | yes | full |
| §12.4.2 | Part InfinityCategoryFoundations §2.1 | yes | yes | |
| §12.4.2 | Part InfinityCategoryFoundations §5.4 | yes | yes | |
| §12.4.4 | Part InfinityCategoryFoundations §2.2.18 | yes | yes | |
| §12.4.4 | Part InfinityCategoryFoundations §2.2.19 | yes | yes | |
| §12.4.4 | Part Straightening §4.2.4 | yes | yes | |
| §12.4.4 | Part Straightening §5.8.3 | yes | yes | |
| §13.1.1 | Part Straightening §6.4.6 | yes | yes | full |
| §13.1.1 | Part InfinityCategoryFoundations §5.1 | yes | yes | |
| §13.1.1 | Part Straightening §6.5.2 | yes | yes | |
| §13.1.1 | Part CartesianFibrations §6.3.5 | yes | yes | |
| §13.1.1 | Part Straightening §6.4.4 | yes | yes | |
| §13.1.1 | Part Straightening §6.4.6 | yes | yes | full |
| §13.1.1 | Part Straightening §6.7.4 | yes | yes | |
| §13.1.1 | Part InfinityCategoryFoundations §10.3.9 | yes | yes | |
| §13.1.1 | Part Straightening §6.5.1 | yes | yes | |
| §13.1.1 | Part Straightening §6.5.5 | yes | yes | |
| §13.1.2 | Part Straightening §6.4.6 | yes | yes | full |
| §13.1.2 | Part Straightening §6.5.2 | yes | yes | |
| §13.1.2 | Part Straightening §6.5.6 | yes | yes | |
| §13.1.2 | Part Straightening §6.5.3 | yes | yes | |
| §13.1.2 | Part CartesianFibrations §1.2.4 | yes | yes | |
| §13.1.2 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §13.1.3 | Part Straightening §6.2.2 | yes | yes | |
| §13.1.3 | Part Straightening §6.7.2 | yes | yes | |
| §13.1.3 | Part Straightening §6.7.3 | yes | yes | |
| §13.1.3 | Part InfinityCategoryFoundations §12.1 | yes | yes | |
| §13.1.3 | Part InfinityCategoryFoundations §12.3.1 | yes | yes | |
| §13.2.1 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes | |
| §13.2.1 | Part CartesianFibrations §1.3.3 | yes | yes | |
| §13.2.1 | Part InfinityCategoryFoundations §8.2.14 | yes | yes | |
| §13.2.1 | AdjointFunctorsAndLocalizations §2.2.4 | yes | yes | |
| §13.2.1 | Part InfinityCategoryFoundations §7.2 | yes | yes | |
| §13.2.1 | Part Straightening §6.7.3 | yes | yes | |
| §13.2.2 | AdjointFunctorsAndLocalizations §2.2.2 | yes | yes | |
| §13.2.2 | AdjointFunctorsAndLocalizations §2.2.3 | yes | yes | |
| §13.3.1 | Part Straightening §4.1.1 | yes | yes | |
| §13.3.1 | Part Straightening §4.3.11 | yes | yes | |
| §13.3.1 | Part Straightening §6.8.1 | yes | yes | |
| §13.3.1 | Part Straightening §6.8.4 | yes | yes | |
| §13.3.1 | Part Straightening §6.9.3 | yes | yes | |
| §13.3.1 | Part Straightening §6.9.4 | yes | yes | |
| §13.3.2 | Part Straightening §7.3.1 | yes | yes | |
| §13.3.2 | Part Straightening §7.2.6 | yes | yes | |
| §13.3.2 | Part CartesianFibrations §1.3.1 | yes | yes | |
| §13.3.2 | Part Straightening §6.9.6 | yes | yes | |
| §13.3.2 | Part Straightening §7.2.7 | yes | yes | |
| §13.3.2 | Part Straightening §7.2.8 | yes | yes | |
| §13.3.2 | Part Straightening §7.3.3 | yes | yes | |
| §13.4.1 | Part Straightening §6.9.3 | yes | yes | |
| §13.4.1 | Part Straightening §6.9.4 | yes | yes | |
| §13.4.2 | Part Straightening §3.0.1 | yes | yes | full |
| §13.4.2 | Part Straightening §7.2.8 | yes | yes | |

## Not verifiable

- No Lean was run. That `Suggested.lean` elaborates, and that the one-term proof of C01 compiles, I did not test; I
  read the signatures against the pinned declarations they use.
- Of the 455 supplier citations, I read in full the cited text of 18 sections: Part InfinityCategoryFoundations
  §7.3.3, §7.6.3, §7.7.3, §9.3.2, §9.3.3, §9.3.6, §11.2.16, §11.3.14; Part Straightening §3.0.1, §6.4.6; Part
  ModelCategories §3.1.1, §3.1.4, §6.1.2, §6.1.4; Part KanQuillen §1.2.1, §1.2.2, §2.3.1, §2.3.3. For the others
  the comparison is with the cited unit's title and first sentences, which is where each of those units states its
  result.
- Four of the five supplier roadmaps are open pull requests, not on main; I read them at their heads of today, and
  a later revision of any of them can move a section this README cites.
- About 520 of the 579 Kerodon locators were verified for number, kind and tag only; I did not read those
  statements against the README sentence by sentence.
- The proof routes were checked for their inputs (each is a target here, a cited supplier section or a pinned
  declaration), not for sufficiency. For the targets with no locator (§13.1.2, §13.2.1, §13.2.2, §13.3.2,
  §13.4.2, and the morphism-classifier model of §13.1.1) there is no source to compare with: I checked the
  statements on the instances in the table and that each step of the route is well typed, no more.
- The Checks of §1.3.3 and §8.3.3 rest on Kerodon's Exercise 7.1.2.12, which the source does not prove; I checked
  it only in outline (an acyclic space maps to a point by an acyclic map, and no nontrivial homomorphism leaves a
  simple group of cardinality at least `κ` for a group of smaller cardinality).
- The eight locators into Cisinski's book in `sources.toml` are not cited by any target and were not opened.

## Source issues

- **Error** in Kerodon at Corollary 7.2.2.14 (tag 039B): the source says a lifting problem on the left cone of an ∞-category with a final object, against a cartesian fibration, has a relative limit solution; it should be an initial object, as the proof (through a left cofinal inclusion) needs; affects a stated result.
- **Misprint** in Kerodon at Proposition 7.3.3.21 (2) (tag 02ZG): the source says the base-change functor `G` carries `U`-cartesian morphisms of `D` to `V`-cartesian morphisms of `E`; it should be the horizontal functor `H : D → E`; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.6.1.25 (tag 03EU): the source says the functor preserves products and colimits indexed by the summands `K_i`; it should be limits indexed by the `K_i`, as in the first sentence and in Proposition 7.6.1.23; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.6.5.14 (tag 03HY): the source says a sequentially complete ∞-category with `K(n)`-indexed limits admits `K`-indexed colimits; it should be `K`-indexed limits, as in Proposition 7.6.5.13; affects a stated result.
- **Misprint** in Kerodon at Proposition 7.6.2.41 (tag 03G1): the source says, in its last sentence, that the functor also preserves `K`-indexed limits, which is a hypothesis; it should be `K₀₁`-indexed limits; affects a stated result.
- **Misprint** in Kerodon at Corollary 7.1.8.4 (1) (tag 06A2): the source says the diagram `f : K → Fun(B, C)` admits a colimit in `Fun(K, C)`; it should be in `Fun(B, C)`; affects nothing.
- **Misprint** in Kerodon at Proposition 7.1.8.2 (tag 05QG): the source says the evaluation functor at a vertex of `B` goes from `Fun(K, C)`; it should be from `Fun(B, C)`; affects nothing.
- **Misprint** in Kerodon at Corollary 7.4.3.8 (tag 05RT): the source says `λ` is an uncountable regular cardinal and then sets `κ = cf(λ)`; it should be an arbitrary uncountable cardinal, as the proof and Warning 7.4.3.9 use it; affects a stated result.

## For the human reviewers

- Scope: 579 of 603 locators are into Kerodon, an online text of one author, revised continuously (the PDF of 25 June 2026 is cited); the refereed Higher Topos Theory is cited beside it for 17 targets.
- Arrangement: 27 of 44 sections have the scope and order of a subsection of Kerodon chapter 7 (pairs listed under "Verified sound"); the *Needs:* lines force that order; whether this is the roadmap's own organisation is a judgement.
- Ownership: Theorem A and the trivial Kan fibration of Kan extended functors are planned on main (EnhancedDerivedSheaves §E0.4, §E3.1) and here (§5.3.1, §6.6.5) as declared variants; no `Suggested.lean` states Theorem A, which Kerodon's Def. 7.2.1.1 makes statable.
- Names: two open pull requests each add roadmaps called InfinityCategoryFoundations, CartesianFibrations and Straightening; this README's citations resolve only in the Kerodon-based one, whose index calls this Part LimitsAndKanExtensions, the name of the other family's roadmap.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "932598d9c9e681bcad95a605c67d1a2010a2033b", "job": "RT-LimitsColimitsAndKanExtensions~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
