# Review of KanQuillen (pull request #4663 at 26bb692)
Folder: `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`
**Verdict:** needs changes

**Summary.** Changes are still needed: the folder is identical to the text reviewed at `38dac90` (0 changed lines), so all six findings of that review stand, each checked again at this head. Three statements are false as written (§4.3.1 in one of its two directions, §5.1.3 as a strict factorization, §5.2.1 without "Kan complex"); 27 Tau Ceti declarations cited as existing are absent at the pin; the Kan–Quillen structure has a second owner on main that the Scope misdescribes; two statable headlines are missing from `Suggested.lean`. Five small corrections and four format notes also stand; five points are for the human reviewers.

## R01 (P1) — Twenty-seven Tau Ceti declarations cited as "already in the library" do not exist at the pinned Tau Ceti, among them `SSet.IsWeakHomotopyEquivalence`

An implementer at the pins finds no class of weak equivalences, no fibers, no long exact sequence and no last-vertex map, although the Scope lists them under "Already in the library, cited and not planned"; the targets whose *Needs:* lines name them (§1.2.2, §2.1.2, §2.3.2, §2.3.3, §3.1.2, §3.1.5, §3.2.2, §3.2.3, §3.4.2) rest on nothing.

The pin is still Tau Ceti `2fd255d`. Under `TauCeti/AlgebraicTopology/SimplicialSet/` these files of "From Tau Ceti" are absent there: `Factorization.lean`, `WeakHomotopyEquivalence.lean`, `AnodyneExtensions/WeakHomotopyEquivalence.lean`, `AnodyneExtensions/Cylinder.lean`, `WeakHomotopyEquivalence/TrivialFibration.lean`, `KanComplex/HomotopySequence.lean`, `Fiber.lean`, `Subdivision.lean`; and `SSet.bijective_mapπ₀_of_rlp_monomorphisms` occurs nowhere in the pinned sources. A search of the pinned Tau Ceti and Mathlib for `IsWeakHomotopyEquivalence` finds only the topological `ContinuousMap.IsWeakHomotopyEquivalence`. The module docstring of `Suggested.lean` still says "this file imports only Mathlib, so it restates that definition".

Smallest change: the Tau Ceti pin of the roadmap repository moves to a commit that has these files (not a change in this folder), main is merged into the branch, and `Suggested.lean` then imports `TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence` and drops its copy of the class. The alternative is to state the contents of the missing files as targets here.

## R02 (P2) — The Kan–Quillen model structure has a second owner on main, and the Scope describes that owner contrary to its text

Two roadmaps plan a model structure on `SSet` with the same cofibrations and fibrations, and the sentence meant to separate them is not true of main, so a reader cannot tell which roadmap to follow or who proves that the two classes of weak equivalences agree.

The Scope says the comparison "is owned by GeneralizedCohomology (G2, item 1), which takes the model structure from this roadmap", and Downstream consumers says "GeneralizedCohomology (G2, item 1) uses §1.2.1 and §2.3.2". On main, `TauCetiRoadmap/GeneralizedCohomology/README.md` §2.1 (G2.1) reads "First build the unpointed Kan–Quillen model structure on `SSet`", proves `kanQuillen_modelCategory` for the realization weak equivalences, and lists "G2.1's Kan–Quillen model structure" under "Owned here and consumed elsewhere". It has no id "G2, item 1", cites no Part KanQuillen and never mentions `SSet.IsWeakHomotopyEquivalence`, so the comparison of the two classes is stated by neither roadmap. The same "(G2, item 1)" sentence stands in the family index `TauCetiRoadmap/ModelCategoryTheory/README.md`.

Smallest change: replace the two sentences by what main shows, for instance: "GeneralizedCohomology §G2.1 plans the Kan–Quillen model structure for the realization weak equivalences (`kanQuillen_modelCategory`); this roadmap states the structure, its properness and its fibrations for `SSet.IsWeakHomotopyEquivalence` only, and no roadmap yet states that the two classes coincide." Cite the id as `§G2.1`, in the family index too. Which roadmap keeps the structure is for the maintainers (below).

## R03 (P2) — Two headline theorems that can be stated at the pins are absent from `Suggested.lean`, and its docstring names none that cannot

The file is the acceptance test, and it tests Layers 1–2 and §3.3.2 only. Whitehead's theorem (§3.2.3) and the simplexwise criterion (§3.4.1) are missing although both elaborate at the pins (checked again at this head in a copy of the file, `sorry` the only warning):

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

§4.3.1 reads "in a homotopy cocartesian square of simplicial sets, if one map is `n`-connective so is the parallel one". The cited Kerodon, Cor. 3.5.2.7 is directional: connectivity passes from a map out of the initial corner to the opposite map into the pushout. The other direction fails: let `X` be an acyclic Kan complex with non-trivial `π 1` (the singular complex of the complement of an open ball in the Poincaré sphere) and take the homotopy pushout of `Δ[0] ⟵ X ⟶ Δ[0]`, the suspension of `X`, which is simply connected and acyclic, hence weakly contractible. The map `Δ[0] ⟶ ΣX` is `n`-connective for every `n`; its parallel `X ⟶ Δ[0]` is 1-connective and not 2-connective.

Smallest change: "if a map out of the initial corner is `n`-connective, so is the parallel map into the terminal corner", with the example as a Check.

## R05 (P2) — §5.1.3 asks for a strict factorization through the Postnikov section, which does not exist in general

§5.1.3 reads "every map from a Kan complex `X` to an `n`-truncated Kan complex factors through `postnikovSection n X`, uniquely up to homotopy". Read literally (a map `h` with `q ≫ h = g`) this is false. Let `Z` be the simplicial abelian group of the complex `ℤ ⟶ ℤ`, identity, in degrees 2 and 1: a contractible, hence 0-truncated, Kan complex with one vertex and `ℤ` edges. By the definition of §5.1.2 (the image in the 0-coskeleton), `postnikovSection 0 Z` is a point, and the identity of `Z` does not factor through a point. What is true, and what §5.3.5 uses, is the statement up to homotopy.

Smallest change: "for every map `g` from a Kan complex `X` to an `n`-truncated Kan complex `Z` there is a map `h : postnikovSection n X ⟶ Z` with `q ≫ h` homotopic to `g`, and `h` is unique up to homotopy".

## R06 (P2) — §5.2.1 and §5.3.6 omit the hypothesis that `X` is a Kan complex, without which §5.2.1 is false

§5.1.2 proves its properties "for a Kan complex `X`"; §5.2.1 ("the maps `postnikovSection (n + 1) X ⟶ postnikovSection n X` are Kan fibrations, natural in `X`") and §5.3.6 state no such hypothesis. For `X = Δ[1]/∂Δ[1]` every simplex is determined by its edges, so `postnikovSection 1 X = X`, while `postnikovSection 0 X` is a point; `X ⟶ Δ[0]` is not a Kan fibration: the horn `Λ[2, 1] ⟶ X` with both edges the non-degenerate loop has no filler, since the two non-degenerate 2-simplices have edges `(01, 12)` equal to (loop, degenerate) and (degenerate, loop).

Smallest change: begin §5.2.1 and §5.3.6 with "for a Kan complex `X`"; the limit statement of §5.2.1 holds for every `X` and can say so.

## C01 — The Check that `ρ` is not an isomorphism at `Δ[1]` exhibits an edge that is in the image of `ρ`

In the Checks of Layer 2: "`ρ` at `Δ[1]` is not an isomorphism: `Ex Δ[1]` has the non-degenerate edge `0 → 1 ← 1`". By the Check of the Conventions this edge is `ρ` of the edge of `Δ[1]`, so it shows nothing. An edge outside the image: `0 → 1 ← 0`, a non-degenerate loop at 0, which `Δ[1]` does not have.

## C02 — The two Kerodon locators of §2.2.2 and §2.2.3 are exchanged

§2.2.2 (`Ex^∞ X` is a Kan complex) cites Kerodon, Prop. 3.3.6.7, which is the statement that `X ⟶ Ex^∞ X` is a weak homotopy equivalence; §2.2.3 cites Prop. 3.3.6.9, which is the Kan property. Exchange them.

## C03 — The convention of §5.1.1 for negative `n` is not that of the definition it cites

§5.1.1 lets `n`-truncated mean "empty or weakly contractible" for all `n < 0` and cites Kerodon, Def. 3.5.7.1. There this is the case `n = −1` only (Examples 3.5.7.3 and 3.5.7.4); for `n ≤ −2` the empty Kan complex is not `n`-truncated. Either follow it, or say that the convention differs from Kerodon's below `−1`.

## C04 — Kerodon, Props 3.5.2.9–3.5.2.10 do not give the subcomplex of §5.3.4

§5.3.4 states that the subcomplex of simplices with `(n − 1)`-skeleton at the basepoint is a Kan complex with inclusion a weak homotopy equivalence. Kerodon, Prop. 3.5.2.9 produces a weak homotopy equivalence from `X` to a reduced quotient, with Remark 3.5.2.10 making it Kan; no subcomplex appears. Cite it "for a reduced model, by another construction", or keep May alone.

## C05 — The description does not say that the Tau Ceti contract is ahead of the pin

The description's sentence "Its supplier contracts cite, from this series: Part ModelCategories (#4660), Part ReedyCategories (#4661), Part CylinderModelStructures (#4662)" leaves out the dependency a reader most needs: the contract "From Tau Ceti" cites declarations that the pinned Tau Ceti lacks (R01), which is why `Suggested.lean` restates the class of weak equivalences. Add a sentence saying so, and one naming GeneralizedCohomology §G2.1 as the plan on main for the same structure (R02).

## N01 — Kerodon items cited under the wrong kind

3.2.3.8–3.2.3.9 are Lemmas; 3.2.2.14 and 3.2.2.19 Warnings, 3.2.2.17 a Remark, 3.2.2.18 an Example; 3.2.5.5 a Variant; 3.5.1.15 a Variant, 3.5.1.19 a Remark, 3.5.1.28 a Corollary; 3.5.2.10 a Remark; 3.5.7.19 a Corollary; 3.2.2.22 an Exercise, so §5.3.2 cites no proof.

## N02 — Nine targets carry no locator

§1.2.2, §1.2.3, §2.3.3, §3.1.4, §3.3.1, §4.2.2, §4.4.1, §4.4.2, §5.1.3. For §1.2.3 Cisinski, Prop. 2.4.26 and for §2.3.3 Kerodon, Prop. 3.3.7.6 would serve.

## N03 — Names in code font that a search does not find, and Lean names the README does not mention

`SSet.modelCategoryKanQuillen`, `SSet.exInfty`, `SSet.toExInfty`, `SSet.IsConnective`, `SSet.IsTruncated`, `SSet.postnikovSection`, `SSet.eilenbergMacLane` are proposed names declared nowhere, and four names of the Tau Ceti contract (`isWeakHomotopyEquivalence_iff_homotopy`, `IsWeakHomotopyEquivalence.of_precomp`, `of_homotopy`, `isWeakHomotopyEquivalence_iff_exists_homotopy_inverse`) read as this roadmap's own while its Lean file does not declare them; say in prose which are proposals. Conversely the six theorem names of `Suggested.lean` appear nowhere in the README.

## N04 — The *Needs:* line of §2.1.1 omits the criterion its second clause uses

"so `sd ⊣ ex` is a Quillen adjunction" uses Part CylinderModelStructures §2.2.4, which the line ("§1.4.1; Part CylinderModelStructures §3.2.3; Part ModelCategories §2.1.1") does not list.

## Questions for the author

- In §5.3.5 for `n = 1`, which identification of `π 1` of the nerve of `π 1 X x` with `π 1 X x` is "the identity"? By the Check of the Conventions `g ↦ [g]` is an anti-isomorphism, and §5.3.2 covers abelian groups only, so I could not tell whether an equivalence to the nerve of the opposite group is meant.

## Previous findings

- R01 — not repaired: "this file imports only Mathlib, so it restates that definition"; the eight cited files are absent at the pin `2fd255d`, unchanged.
- R02 — not repaired: "is owned by GeneralizedCohomology (G2, item 1), which takes the model structure from this roadmap."
- R03 — not repaired: `Suggested.lean` still has eight declarations, none for §3.2.3 or §3.4.1; docstring: "this file is not the roadmap and is not exhaustive".
- R04 — not repaired: "in a homotopy cocartesian square of simplicial sets, if one map is `n`-connective so is the parallel one."
- R05 — not repaired: "every map from a Kan complex `X` to an `n`-truncated Kan complex factors through `postnikovSection n X`, uniquely up to homotopy."
- R06 — not repaired: "the maps `postnikovSection (n + 1) X ⟶ postnikovSection n X` are Kan fibrations, natural in `X`", with no hypothesis on `X`; §5.3.6 likewise.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Tau Ceti contract (R01) | eight cited files at pin `2fd255d`; search for the class | all eight absent; only `ContinuousMap.IsWeakHomotopyEquivalence` found; `KanComplex/HomotopyGroup.lean`, `WeaklyContractible.lean` present | cited names absent |
| §1.2.1 ownership (R02) | GeneralizedCohomology on main at `77d86a9` | §2.1 (G2.1) builds `kanQuillen_modelCategory`, realization equivalences; "Owned here"; no "G2, item 1" | second owner, misdescribed |
| §3.2.3, §3.4.1 in Lean (R03) | probe copy with the two statements and two Tau Ceti imports | elaborates; eight `sorry` warnings (six original, two added), no error | statable, absent |
| §4.3.1 (R04) | `Δ[0] ⟵ X ⟶ Δ[0]`, `X` acyclic, `π 1 ≠ 1` | `ΣX` simply connected and acyclic, so `Δ[0] ⟶ ΣX` an equivalence; `X ⟶ Δ[0]` 1- not 2-connective | false in one direction |
| §5.1.3 (R05) | `Z` of `ℤ ⟶ ℤ` in degrees 2, 1; `n = 0` | `Z₀` one point, `Z₁ = ℤ`, contractible; `postnikovSection 0 Z` a point; identity does not factor | false strictly |
| §5.2.1 (R06) | `X = Δ[1]/∂Δ[1]`, `n = 0` | `n`-simplices: basepoint and `n` step maps, distinct edge patterns, so `P₁X = X`; `P₀X` a point; horn `Λ[2,1]` (loop, loop) unfilled | false without Kan |
| `Suggested.lean` as it stands | elaboration at this head | six `sorry` warnings, lines 41, 50, 56, 62, 69, 75; no other message | builds |

The rows for the other statements stand as in the previous review, of `38dac90`: no statement changed.

- Change since `38dac90`: 0 lines in the folder; between the two heads only `TauCetiRoadmap/ModelCategoryTheory/AccessibleLimits/` differs (an earlier branch of the stack; this README does not cite it). Against its base the pull request still changes the folder and 7 lines of the family index only.
- Source locators: none reopened this round (no passage changed; the seeded sample falls in no changed passage); the locator readings in R04, C02–C04 and N01 are those of the previous review.
- Library at the pin: eight file paths and two names looked up again (R01); Tau Ceti pin `2fd255d` unchanged.
- Cross-roadmap citations: Parts ModelCategories, ReedyCategories, CylinderModelStructures unchanged between the two heads; GeneralizedCohomology §2.1 re-read on main.
- Dependency check output: `depcheck: 47 roadmaps, 199 edges, 3 problem(s)`; three lines `CYCLE through open pull requests` (KanQuillen cites CylinderModelStructures, which cites ModelCategoryTheory; KanQuillen cites ModelCategories, and EnrichedLocalization of #2269 cites KanQuillen; KanQuillen cites ReedyCategories, which cites ModelCategoryTheory); no UPWARD line. Set aside, see below.
- Elaboration: `sorry` the only warning. No `set_option`, no sorried data, no machine path.

Overlap check: read CylinderModelStructures, SimplicialCategories, InfinityCategoryFoundations, BousfieldLocalization, LimitsAndKanExtensions (open), StableHomotopyKTheory, GeneralizedCohomology, EnhancedDerivedSheaves (main), as in the previous review, GeneralizedCohomology again at this round; shared: the Kan–Quillen model structure, owned on main by GeneralizedCohomology §G2.1 (R02); the folder KanQuillen itself, also added by pull request #2269, which the description says this series supersedes; nothing else shared.

Source independence: changed passages only: none changed, 0 passages compared; as in the previous review, largest share Kerodon, about 36 of about 76 locators; contents compared with Kerodon Chapter 3 and Cisinski §3.1: independent. May, Goerss–Jardine, Hirschhorn, Bousfield–Kan, Quillen and Higher Algebra were not read.

Research link: Layers 1–2 are Quillen's model structure on simplicial sets (1967) by the route of Cisinski (2019, §3.1) through Kan's `Ex^∞`; §3.5.2 is Theorem A of Quillen (1973); §4.4 is the case of spaces of Lurie, *Higher Topos Theory* (2009), Lemmas 6.5.3.10–6.5.3.11. Rests on the README's References and on the texts read.

## Not verifiable

- May, §8 and §23 (§5.1.2, §5.2.1, §5.3.3, §5.3.4, §5.3.6, §5.3.7): no legal copy found; cited by locator.
- Goerss–Jardine, §VI.2; Hirschhorn, §18.9; Bousfield–Kan, XII.5.2; Quillen, Theorem A; Higher Algebra, Lemma 1.3.3.10: not read, cited by locator.
- Kerodon and Cisinski were not reopened this round; their locators are as read in the previous review.

Automatic checks set aside as false positives: the three reported cycles through open pull requests. Two arise because every pull request of this stacked series adds a line to the shared family index and so appears to own the family that its predecessors cite; the third because the older pull request that this series is to supersede carries its own copies of the KanQuillen and ModelCategories folders. The stack itself is linear.

## Source issues

- **Error** in Kerodon at Corollary 3.5.7.19 (tag 0556): the source says a Kan complex is homotopy equivalent to K(G, 0) for a set G exactly when it is 0-truncated and 0-connective; it should be a nonempty set G, since K(∅, 0) is empty and not 0-connective; affects a stated result.

## For the human reviewers

- **Scope.** GeneralizedCohomology §2.1 (G2.1) on main plans and claims ownership of the Kan–Quillen model structure (realization weak equivalences); §1.2.1 and §2.3 here plan it for another class. Which roadmap keeps it is undecided (R02).
- **Scope.** Pull request #2269 also adds `TauCetiRoadmap/ModelCategoryTheory/KanQuillen/`; the description says this series "will eventually supersede #2269". One of the two must be closed or rebased.
- **Not tested.** R01 is repaired by moving the roadmap repository's Tau Ceti pin past `2fd255d` (the previous review found the names at `f84473e`), which is not a change this pull request can make.
- **Licence.** Kerodon was read from a cached copy of kerodon.net, a host in no licence class of the sources service; Cisinski's book from the author's page, whose cover sheet forbids redistribution.
- **Not tested.** May, Goerss–Jardine, Hirschhorn, Bousfield–Kan, Quillen (1973) and Higher Algebra were not read; Layer 5 rests on May and Goerss–Jardine for six targets.
