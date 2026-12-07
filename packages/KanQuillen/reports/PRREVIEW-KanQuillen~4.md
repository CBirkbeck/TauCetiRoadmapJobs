# Review of KanQuillen (pull request #4663 at 38dac90)
Folder: `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`
**Verdict:** needs changes

**Summary.** Changes are needed: six findings. Three statements are false as written (§4.3.1 is stated in both directions, §5.1.3 asks for a strict factorization, §5.2.1 and §5.3.6 lack "Kan complex"); 27 Tau Ceti declarations the README cites as existing, among them the class of weak equivalences itself, are absent at the pinned Tau Ceti; the Kan–Quillen structure has a second owner on main that the README describes wrongly; and two headline theorems that can be stated at the pins are missing from `Suggested.lean`. There are five small corrections and four format notes, and five points are left for the human reviewers (ownership against GeneralizedCohomology, the pin, the older pull request, licences, unread sources).

## R01 (P1) — Twenty-seven Tau Ceti declarations cited as "already in the library" do not exist at the pinned Tau Ceti, among them `SSet.IsWeakHomotopyEquivalence`

An implementer at the pins finds no class of weak equivalences, no fibers, no long exact sequence and no last-vertex map, although the Scope says they are "cited and not planned"; the targets whose *Needs:* lines name them (§1.2.2, §2.1.2, §2.3.2, §2.3.3, §3.1.2, §3.1.5, §3.2.2, §3.2.3, §3.4.2) rest on nothing.

The pin is Tau Ceti `2fd255d`. Under `TauCeti/AlgebraicTopology/SimplicialSet/` these files of "From Tau Ceti" are absent there: `Factorization.lean`, `WeakHomotopyEquivalence.lean`, `AnodyneExtensions/WeakHomotopyEquivalence.lean`, `AnodyneExtensions/Cylinder.lean`, `WeakHomotopyEquivalence/TrivialFibration.lean`, `KanComplex/HomotopySequence.lean`, `Fiber.lean`, `Subdivision.lean`; and `SSet.bijective_mapπ₀_of_rlp_monomorphisms` is not in `TrivialFibration.lean`. That is 27 cited names (5 + 7 + 2 + 2 + 3 + 5 + 1 + 1 + 1). All of them exist at the later Tau Ceti commit `f84473e`, where the class has the body `Suggested.lean` restates. The module docstring of `Suggested.lean` says as much: "this file imports only Mathlib, so it restates that definition".

Smallest change: the Tau Ceti pin of the roadmap repository moves to a commit that has these files (not a change in this folder), main is merged into the branch, and `Suggested.lean` then imports `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence` and drops its copy of the class. Until then the nine files' contents are prerequisites nobody at the pins owns; the alternative is to state them as targets here.

## R02 (P2) — The Kan–Quillen model structure has a second owner on main, and the Scope describes that owner contrary to its text

Two roadmaps plan a model structure on `SSet` with the same cofibrations and fibrations, and the sentence that is meant to separate them is not true of main, so a reader cannot tell which roadmap an implementer should follow or who proves that the two classes of weak equivalences agree.

The Scope says the comparison "is owned by GeneralizedCohomology (G2, item 1), which takes the model structure from this roadmap", and Downstream consumers says "GeneralizedCohomology (G2, item 1) uses §1.2.1 and §2.3.2". On main, `TauCetiRoadmap/GeneralizedCohomology/README.md` §2.1 (G2.1) reads "First build the unpointed Kan–Quillen model structure on `SSet`", with weak equivalences the maps whose realization is a weak homotopy equivalence and the target `kanQuillen_modelCategory`; its ownership paragraph lists "G2.1's Kan–Quillen model structure" as owned there. It cites no Part KanQuillen, has no id "G2, item 1", and never mentions `SSet.IsWeakHomotopyEquivalence`, so the comparison of the two classes is stated by neither roadmap. EtaleHomotopyTypes on main also asks §G2.1 for left and right properness, which §1.2.2 and §2.3.1 state here. The same "(G2, item 1)" sentence stands in the family index `TauCetiRoadmap/ModelCategoryTheory/README.md`.

Smallest change: replace the two sentences by what main shows, for instance: "GeneralizedCohomology §G2.1 plans the Kan–Quillen model structure for the realization weak equivalences (`kanQuillen_modelCategory`); this roadmap states the structure, its properness and its fibrations for `SSet.IsWeakHomotopyEquivalence` only, and no roadmap yet states that the two classes coincide." Cite the id as `§G2.1`, in the family index too. Which roadmap keeps the structure is for the maintainers (below).

## R03 (P2) — Two headline theorems that can be stated at the pins are absent from `Suggested.lean`, and its docstring names none that cannot

The file is the acceptance test, and it tests Layers 1–2 and §3.3.2 only. Of the five headlines of the Summary, Whitehead's theorem (§3.2.3) and the simplexwise criterion (§3.4.1) are missing although both elaborate at the pins, with `sorry` the only warning:

```lean
theorem whitehead {X Y : SSet.{u}} [KanComplex X] [KanComplex Y] (f : X ⟶ Y) :
    IsWeakHomotopyEquivalence f ↔ Function.Bijective (mapπ₀ f) ∧ ∀ (n : ℕ) (x : X _⦋0⦌),
      Function.Bijective (KanComplex.π.map (n := n + 1) f (rfl : f.app _ x = _)) := by sorry

theorem simplexwise {X S : SSet.{u}} (p : X ⟶ S)
    (h : ∀ (k : ℕ) (σ : Δ[k] ⟶ S) (P : SSet.{u}) (fst : P ⟶ Δ[k]) (snd : P ⟶ X),
      IsPullback fst snd σ p → IsWeaklyContractible P) : IsWeakHomotopyEquivalence p := by sorry
```

with the imports `TauCeti.AlgebraicTopology.SimplicialSet.KanComplex.HomotopyGroup` and `TauCeti.AlgebraicTopology.SimplicialSet.WeaklyContractible`, both present at the pin. Add the two statements. The docstring says only that the file "is not exhaustive"; it should name the headlines that are not statable and what each lacks: combinatoriality (§1.2.2; no class of combinatorial model categories at the pins) and the two statements of §4.4 (connectivity of a map, and matching objects of an augmented simplicial object, are not at the pins).

## R04 (P2) — §4.3.1 is stated for either of two parallel maps, and it holds in one direction only

§4.3.1 reads "in a homotopy cocartesian square of simplicial sets, if one map is `n`-connective so is the parallel one". The cited source is directional: in Kerodon, Cor. 3.5.2.7 (Kerodon line 20671) the conclusion is for the map opposite the given one in a pushout, from the initial corner outwards. The other direction fails: let `X` be an acyclic Kan complex with non-trivial `π 1` (the complement of an open ball in the Poincaré sphere), and take the homotopy pushout of `Δ[0] ⟵ X ⟶ Δ[0]`, which is the suspension of `X` and weakly contractible. The map `Δ[0] ⟶ ΣX` is `n`-connective for every `n`, and its parallel `X ⟶ Δ[0]` is 1-connective and not 2-connective.

Smallest change: "if a map out of the initial corner is `n`-connective, so is the parallel map into the terminal corner", with the example as a Check.

## R05 (P2) — §5.1.3 asks for a strict factorization through the Postnikov section, which does not exist in general

§5.1.3 reads "every map from a Kan complex `X` to an `n`-truncated Kan complex factors through `postnikovSection n X`, uniquely up to homotopy". Read literally (a map `h` with `q ≫ h = g`, unique up to homotopy) this is false. Let `Z` be the simplicial abelian group of the complex `ℤ ⟶ ℤ`, identity, in degrees 2 and 1: a contractible, hence 0-truncated, Kan complex with one vertex and `ℤ` edges. With the definition of §5.1.2, `postnikovSection 0 Z` is a point, and the identity of `Z` does not factor through a point. What is true, and what §5.3.5 uses, is the statement up to homotopy.

Smallest change: "for every map `g` from a Kan complex `X` to an `n`-truncated Kan complex `Z` there is a map `h : postnikovSection n X ⟶ Z` with `q ≫ h` homotopic to `g`, and `h` is unique up to homotopy" (equivalently, restriction along `q` is a bijection on homotopy classes).

## R06 (P2) — §5.2.1 and §5.3.6 omit the hypothesis that `X` is a Kan complex, without which §5.2.1 is false

§5.1.2 proves its properties "for a Kan complex `X`"; §5.2.1 ("the maps `postnikovSection (n + 1) X ⟶ postnikovSection n X` are Kan fibrations, natural in `X`") and §5.3.6 state none. For `X = Δ[1]/∂Δ[1]` every simplex is determined by its edges, so `postnikovSection 1 X = X`, while `postnikovSection 0 X` is a point; `X ⟶ Δ[0]` is not a Kan fibration, since the horn `Λ[2, 1] ⟶ X` with both edges the non-degenerate loop has no filler (its two non-degenerate 2-simplices have faces `(d₀, d₂)` equal to (degenerate, loop) and (loop, degenerate)).

Smallest change: begin §5.2.1 and §5.3.6 with "for a Kan complex `X`"; the limit statement of §5.2.1 holds for every `X` and can say so.

## C01 — The Check that `ρ` is not an isomorphism at `Δ[1]` exhibits an edge that is in the image of `ρ`

In the Checks of Layer 2: "`ρ` at `Δ[1]` is not an isomorphism: `Ex Δ[1]` has the non-degenerate edge `0 → 1 ← 1`". By the Check of the Conventions ("it sends the non-degenerate edge to the zigzag `0 → 1 ← 1`") this edge is `ρ` of the edge of `Δ[1]`, so it shows nothing. An edge outside the image: `0 → 1 ← 0`, a non-degenerate loop at 0, which `Δ[1]` does not have.

## C02 — The two Kerodon locators of §2.2.2 and §2.2.3 are exchanged

§2.2.2 (`Ex^∞ X` is a Kan complex) cites Kerodon, Prop. 3.3.6.7, which is the statement that `X ⟶ Ex^∞ X` is a weak homotopy equivalence (Kerodon line 17891); §2.2.3 cites Prop. 3.3.6.9, which is the Kan property (Kerodon line 17919). Exchange them, in the References too.

## C03 — The convention of §5.1.1 for negative `n` is not that of the definition it cites

§5.1.1 lets `n`-truncated mean "empty or weakly contractible" for all `n < 0` and cites Kerodon, Def. 3.5.7.1. There (Examples 3.5.7.3 and 3.5.7.4, Kerodon lines 21735–21738) this is the case `n = −1` only; for `n ≤ −2` the empty Kan complex is not `n`-truncated. Either say "for `n = −1` … and for `n ≤ −2` weakly contractible", or say that the convention differs from Kerodon's below `−1`.

## C04 — Kerodon, Props 3.5.2.9–3.5.2.10 do not give the subcomplex of §5.3.4

§5.3.4 states that the subcomplex of simplices with `(n − 1)`-skeleton at the basepoint is a Kan complex with inclusion a weak homotopy equivalence. Kerodon, Prop. 3.5.2.9 (line 20695) produces a weak homotopy equivalence from `X` to a reduced simplicial set obtained as a quotient, with Remark 3.5.2.10 making it Kan; no subcomplex appears. Cite it "for a reduced model, by another construction", or keep May alone for the subcomplex.

## C05 — The description does not say that the Tau Ceti contract is ahead of the pin

The description's sentence "Its supplier contracts cite, from this series: Part ModelCategories (#4660), Part ReedyCategories (#4661), Part CylinderModelStructures (#4662)" leaves out the dependency a reader most needs: the contract "From Tau Ceti" cites declarations that the pinned Tau Ceti lacks (R01), which is why `Suggested.lean` restates the class of weak equivalences. Add a sentence saying so, and one naming GeneralizedCohomology §G2.1 as the plan on main for the same structure (R02).

## N01 — Kerodon items cited under the wrong kind

3.2.3.8–3.2.3.9 are Lemmas; 3.2.2.14 and 3.2.2.19 Warnings, 3.2.2.17 a Remark and 3.2.2.18 an Example (the change of basepoint is 3.2.2.18); 3.2.5.5 a Variant; 3.5.1.15 a Variant, 3.5.1.19 a Remark, 3.5.1.28 a Corollary; 3.5.2.10 a Remark; 3.5.7.19 a Corollary; 3.2.2.22 an Exercise, so §5.3.2 cites no proof.

## N02 — Nine targets carry no locator

§1.2.2, §1.2.3, §2.3.3, §3.1.4, §3.3.1, §4.2.2, §4.4.1, §4.4.2, §5.1.3. For §1.2.3 Cisinski, Prop. 2.4.26 and for §2.3.3 Kerodon, Prop. 3.3.7.6 would serve.

## N03 — Names in code font that a search does not find, and Lean names the README does not mention

`SSet.modelCategoryKanQuillen`, `SSet.exInfty`, `SSet.toExInfty`, `SSet.IsConnective`, `SSet.IsTruncated`, `SSet.postnikovSection` and `SSet.eilenbergMacLane` are proposed names declared nowhere; say so in prose. Conversely the six theorem names of `Suggested.lean` appear nowhere in the README.

## N04 — The *Needs:* line of §2.1.1 omits the criterion its second clause uses

"so `sd ⊣ ex` is a Quillen adjunction" uses Part CylinderModelStructures §2.2.4 (a colimit-preserving functor that preserves cofibrations and anodyne extensions is left Quillen), which the line does not list.

## Questions for the author

- In §5.3.5 for `n = 1`, which identification of `π 1` of the nerve of `π 1 X x` with `π 1 X x` is "the identity"? By the Check of the Conventions `g ↦ [g]` is an anti-isomorphism, and §5.3.2 covers abelian groups only, so I could not tell whether an equivalence to the nerve of the opposite group is meant.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §1.1 (sampled) anodyne class | `n = 1`, `k = 1`; `{0} ⊆ Δ[1]` | generators as cisinski-hcha line 3262 (Lemma 3.1.3): `0 < k ≤ n` with `{1}`; sibling §1.2.3 resolves | agrees |
| §1.2 (sampled, headline) existence | `∂Δ[1] ⟶ Δ[0]`, `Z = Δ[0] ⊔ Δ[0]` | 2 against 4 classes; Thm 3.1.8 at line 3350; route through sibling §2.2.1–§2.2.3 | sound; class absent at pin (R01), owner (R02) |
| §1.2.2 left properness, Lean | `IsPushout f i j g` | `f : A ⟶ C`, `i : A ⟶ B` mono, conclusion on `g : B ⟶ D` | orientation right |
| §1.4 (sampled) realizations, diagonals | `X_k = Δ[1]` constant; external product | diagonal `Δ[1]`; `[n] ↦ X_{n,0}` gives 2 points; Props 3.1.13, 3.1.14, Thm 3.1.16 at lines 3403, 3425, 3458 | agrees |
| §2.1 (sampled) `sd`, `ex`, `ρ` | `ρ` at `Δ[1]` | edge ↦ `0 → 1 ← 1`; `0 → 1 ← 0` not in image | sound; C01, N04 |
| §2.2.2–§2.2.3 | Kerodon 3.3.6.7, 3.3.6.9 | statements exchanged | C02 |
| §2.3 (sampled, headline) properness, fibrations | `{1} ⊆ Δ[1]` against `{0} ⊆ Δ[1]`; `IsPullback fst snd v p` | pullback `∅ ⟶ Δ[0]`; conclusion on `snd` opposite `v`; Cor. 3.1.28, Thm 3.1.29 at lines 3730, 3747 | sound |
| `rlp_monomorphisms_eq`, `anodyneExtensions_eq` | `Δ[0] ⊔ Δ[0] ⟶ Δ[0]`; `∅ ⊆ Δ[0]`; `Δ[1] ⟶ Δ[0]` | fibration, no lift against `∂Δ[1] ⊆ Δ[1]`, `π₀` 2 → 1; mono, `π₀` 0 → 1; w.h.e., not mono | both sides agree |
| §3.1 (sampled) product, basepoint, action | nerve of `G`; `Aut x` | `[g]·[h] = [h * g]`; Mathlib `Aut`: `g * h = h ≫ g`; `mul_mk_eq_iff`: faces `n, n+1, n+2` are `q, pq, p` | anti-isomorphisms correct; N01 |
| §3.2 (sampled, headline) Whitehead | point into two points; `∅ ⟶ Δ[0]` | iso on all `π n` at basepoint, `π₀` 1 → 2; Kerodon Thm 3.2.7.1 line 16690, Cisinski Cor. 3.8.14 line 5318 | sound; absent from Lean (R03) |
| §3.3 (sampled) filtered colimits | signature `IsStableUnderFilteredColimits.{u, u}` | Kerodon Prop. 3.2.8.3 line 16838; Cisinski proof of Cor. 3.9.8 line 5477 | agrees |
| §3.4 (sampled, headline) simplexwise | `∂Δ[1] ⊆ Δ[1]`; `S = ∅` | fibers over vertices points, over the edge `∂Δ[1]`; vacuous, `X = ∅`; Kerodon lines 19177, 19244 | sound; absent from Lean (R03) |
| §3.5 (sampled) simplices, Theorem A, hocolim | `K = Δ[0]`; object into 2-object discrete category | simplex category has terminal object `[0]`; comma categories point and empty | Checks correct; sources unread |
| §4.1 (sampled) connectivity | `∂Δ[n] ⊆ Δ[n]`, `n = 0, 1, 2`; Kerodon Cor. 3.5.1.28 | fibers `∅`, 2 points, circle; (2), (3) match after shift `n ↦ n − 1` | sound |
| §4.2.1 | `n = 0, 1` | nonempty fibers ⟺ lift against `∅ ⊆ Δ[0]`; connected ⟺ also `∂Δ[1] ⊆ Δ[1]`; Kerodon line 20529, (4) `0 ≤ m ≤ n` | sound |
| §4.3.1 | `Δ[0] ⟵ X ⟶ Δ[0]`, `X` acyclic, `π 1 ≠ 1` | `Δ[0] ⟶ ΣX` an equivalence; `X ⟶ Δ[0]` not 2-connective | false in one direction (R04) |
| §4.4 (sampled, headline) diagonals, hypercovers | discrete `Δ[n+1]`, outer `n`-skeleton; Čech nerve; `X = Δ[0]` | diagonal `∂Δ[n+1] ⊆ Δ[n+1]`, `n`- not `(n+1)`-connective; route recomputed degreewise; `IsHypercover` asks epi matching maps | sound; HTT lines 31648, 31671 |
| §5.1 (sampled) truncation, sections | `n = −2`, `X = ∅`; `Z` of `ℤ ⟶ ℤ` in degrees 2, 1 | empty is truncated here, not in Kerodon; `postnikovSection 0 Z` a point, `Z` has `ℤ` edges | C03, R05 |
| §5.2 (sampled) tower | `X = Δ[1]/∂Δ[1]`; §5.2.2 with `j ≥ n + 1` | `P₁X = X`, `P₀X` a point, horn `Λ[2,1]` unfilled; fibers of `X_{j+1} ⟶ X_j` are `j`-connective, limit bijective for `m ≤ n` | R06; §5.2.2 sound |
| §5.3 (sampled) Eilenberg–MacLane | `n = 0`; `S₃`; `Δ[0] ⊔ N(ℤ)`; `K(∅, 0)` | discrete on `A`; 1- not 0-truncated; `π 1 = ℤ` at one component; empty, not 0-connective (§5.3.5 takes `n ≥ 1`) | sound; C04, N01 |
| §5.3.7 | `m ≥ 1`; `n = 1` non-abelian | `π_m = H̃^{n−m}(K(A,n); B) = 0`; pointed maps of nerves are homomorphisms, components contractible | sound |

- Source locators checked against the text: Cisinski 25 (lines 2486–3771, 5318, 5475), Kerodon 36 (lines 12868–21835), HTT 4 (lines 23872, 31648, 31671, 31885); 61 of the Kerodon and Cisinski items found at their numbers, 12 under another kind (N01), 2 exchanged (C02).
- Library at the pins: Mathlib `SSet.anodyneExtensions` (`AnodyneExtensions/Basic.lean`), `anodyneExtensions_pushoutObjObjι`, `fibration_pullbackObjObjπ` (`AnodyneExtensions/PushoutProduct.lean`), `sdExAdjunction`, `stdSimplex.sdIso` (`Subdivision.lean`), `coskAdj` (`SimplicialSet/Basic.lean`), `mapπ₀` (`PiZero.lean`), `skeleton`, `relativeCellComplexOfMono` (`Skeleton.lean`), `FundamentalGroupoid`, `DoldKan.equivalence`; Tau Ceti `KanComplex.π`, `π.map`, `π.mul_mk_eq_iff`, `IsWeaklyContractible`, `rlp_monomorphisms_iff`, `kanComplex_of_group`, `doldKanPiAddEquivHomology`, `SimplicialObject.diag`, `matchingMap`, `IsHypercover` present; 27 names absent (R01).
- Cross-roadmap citations resolved at this head: Part ModelCategories 13 sections, Part ReedyCategories 4, Part CylinderModelStructures 17; GeneralizedCohomology §G2.1 on main (R02).
- Dependency check output: `depcheck: 50 roadmaps, 217 edges, 3 problem(s)`; three lines `CYCLE through open pull requests` (KanQuillen cites CylinderModelStructures, which cites ModelCategoryTheory; KanQuillen cites ModelCategories, and EnrichedLocalization of #2269 cites KanQuillen; KanQuillen cites ReedyCategories, which cites ModelCategoryTheory); no UPWARD line. Set aside, see below.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (six). `#check` of the eight declarations: no binder lost; README and Lean generality agree. One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closes none of the six theorems. The two statements of R03 elaborate in a probe copy of the file.
- The restated class agrees with Tau Ceti's at `f84473e` (`bijective_mapπ₀_pre_app`, same body).
- Outside the folder the pull request changes only the family index `TauCetiRoadmap/ModelCategoryTheory/README.md` (7 lines). No machine path, no `set_option`, no sorried data.
- Downstream use: "simplicial sets with the Kan–Quillen structure form a combinatorial, proper model category with fibrations the Kan fibrations" (Downstream consumers, Part MonoidalModelCategories), 6 clauses: structure → §1.2.1; cofibrations, fibrations → Mathlib `SSet.modelCategoryQuillen`, §2.3.2; weak equivalences → Tau Ceti class, absent at pin (R01); combinatorial → §1.2.2, Part ModelCategories §4.1.1; left proper → §1.2.2; right proper → §2.3.1. Downstream use: GeneralizedCohomology's `kanQuillen_modelCategory`, 2 clauses: structure → §1.2.1, §2.3.2; the two classes of weak equivalences coincide → no provider (R02).

Earlier findings (the previous review read another text of this roadmap, in pull request #2269): R01 partly repaired, the file now builds because "this file imports only Mathlib, so it restates that definition", the cited declarations are still absent (R01); R02 partly repaired, GeneralizedCohomology is named but described contrary to main (R02); R03 repaired, §5.2.2 has no route through a `lim¹` sequence; R04 repaired, "A simplicial set is `n`-connective when `Ex^∞` of it is"; R05 repaired, each target carries its own *Needs:*; R06 repaired, the sentence about Part SimplicialCategories is gone.

Overlap check: read CylinderModelStructures, SimplicialCategories, InfinityCategoryFoundations, BousfieldLocalization, LimitsAndKanExtensions (open), StableHomotopyKTheory, GeneralizedCohomology, EnhancedDerivedSheaves, EtaleHomotopyTypes (main); shared: the Kan–Quillen model structure and its properness, owned on main by GeneralizedCohomology §G2.1 (R02); the folder KanQuillen itself, also added by pull request #2269, which the description says this series supersedes; nothing else shared.

Source independence: 14 passages compared with 3 sources (Cisinski, Kerodon, HTT), none shared beyond statements the mathematics forces (longest common run 12 words, the statement of §1.3.2); largest share Kerodon, about 36 of about 76 locators; contents compared with Kerodon Chapter 3 and Cisinski §3.1: Layers 1–2 run inside the single section Cisinski §3.1 in the order the *Needs:* lines force (§1.4.3 needs §1.4.2, §2.1.3 needs §1.4.3, §2.3.1 needs §2.2.1–§2.2.3), Layer 3 precedes nothing of Kerodon's order (Kerodon has §3.2 before §3.3), §3.5 and §4.4 match no section: independent. May, Goerss–Jardine, Hirschhorn, Bousfield–Kan, Quillen and Higher Algebra were not read.

Research link: Layers 1–2 are Quillen's model structure on simplicial sets (1967) by the route of Cisinski (2019, §3.1) through Kan's `Ex^∞`; §3.5.2 is Theorem A of Quillen (1973); §4.4 is the case of spaces of Lurie, *Higher Topos Theory* (2009), Lemmas 6.5.3.10–6.5.3.11. Rests on the README's References and on the texts read.

## Not verifiable

- May, §8 and §23 (§5.1.2, §5.2.1, §5.3.3, §5.3.4, §5.3.6, §5.3.7): no legal copy found; cited by locator.
- Goerss–Jardine, §VI.2 (§5.1.2, §5.2.1, §5.2.2); Hirschhorn, §18.9 (§3.5.1, §3.5.3); Bousfield–Kan, XII.5.2 (§3.5.3); Quillen, Theorem A (§3.5.2); Higher Algebra, Lemma 1.3.3.10 (§4.4.3): not read, cited by locator. The mathematics of these targets was checked directly (table).
- Whether any target is already proved at a Tau Ceti commit later than the pin: only the cited names were looked up at `f84473e`.

Automatic checks set aside as false positives: the three reported cycles through open pull requests. Two arise because every pull request of this stacked series adds a line to the shared family index and so appears to own the family that its predecessors cite; the third because the older pull request that this series is to supersede carries its own copies of the KanQuillen and ModelCategories folders. The stack itself is linear.

## Source issues

- **Error** in Kerodon at Corollary 3.5.7.19 (tag 0556): the source says a Kan complex is homotopy equivalent to K(G, 0) for a set G exactly when it is 0-truncated and 0-connective; it should be a nonempty set G, since K(∅, 0) is empty and not 0-connective; affects a stated result.

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.1 (G2.1) on main plans and claims ownership of the Kan–Quillen model structure (realization weak equivalences); §1.2.1 and §2.3 here plan it for another class. Which roadmap keeps it is undecided (R02).
- **Scope.** Pull request #2269 also adds `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`; the description says this series "will eventually supersede #2269". One of the two must be closed or rebased.
- **Not tested.** R01 is repaired by moving the roadmap repository's Tau Ceti pin past `2fd255d` (the names exist at `f84473e`), which is not a change this pull request can make.
- **Licence.** Kerodon was read from a cached copy of kerodon.net, a host in no licence class of the sources service; Cisinski's book from the author's page, whose cover sheet forbids redistribution.
- **Not tested.** May, Goerss–Jardine, Hirschhorn, Bousfield–Kan, Quillen (1973) and Higher Algebra were not read; Layer 5 rests on May and Goerss–Jardine for six targets.
