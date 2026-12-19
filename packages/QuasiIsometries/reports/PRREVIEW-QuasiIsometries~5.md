# Review of QuasiIsometries (pull request #6800 at b8c917f)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, neither a mathematical error: every statement I recomputed is true. First, CoarseGeometryOfGroupsDictionary, which reached main after this branch was cut, owns the objects of §§1.1–1.5, 2.3, 3.1–3.4, 4.1 and 5.1, and this README states them again under other names and conventions without citing it. Second, the headline on free groups (§5.4) is statable at the pins and is absent from `Suggested.lean`. There are six small corrections and four format notes, none blocking. Two questions are left for a human: the other open pull request that states the Švarc–Milnor lemma, and the names taken from a public formalisation.

## R01 (P2) — §§1.1–1.5, 2.3, 3.1–3.4, 4.1 and 5.1 state again, under other names and conventions, objects that CoarseGeometryOfGroupsDictionary on main owns, and the README never cites it

An implementer would build two libraries of the same notions, and consumers already split between them: AsymptoticDimension on main cites QuasiIsometries §§1.3–1.5, 3.1–3.4 and 5.1, while HigherTeichmullerTheoryDictionary cites the Dictionary for the same objects. A roadmap on main is earlier than every open one, so this roadmap cites it.

Section by section, as the Dictionary stands on main: its §1.1 (close maps) is §1.2 here; its §1.2 (coarse Lipschitz maps, quasi-isometric embeddings, coarse inverses, the two forms of a quasi-isometry, composition, the equivalence relation, bounded spaces) is §§1.1 and 1.3–1.5; its §1.3 (quasi-geodesics, with the rescaled Tau Ceti geodesic segment) is §2.3; its §1.4 (the word metric on a type synonym, `dist_cayleySimpleGraph`, finite balls, change of generators, Lipschitz homomorphisms, quasi-isometric groups) is §§3.1–3.4 and 5.1; its §§2.1–2.2 (cobounded and metrically proper actions, the comparison with proper discontinuity on proper spaces, finite-index subgroups, the action on a word metric) is §4.1. Its Scope section says so itself, object by object, and sends the Švarc–Milnor lemma to §§4.3–4.4 here. The conventions differ (it takes `L ≥ 1` and a quasi-isometry with a coarse inverse; here `ℝ≥0` and quasi-dense range), and the two `Suggested.lean` files both state `dist_cayleySimpleGraph` and the change of generators.

The smallest change keeps every section id (roadmaps on main and open ones cite them). In each of those sections, cite the Dictionary's section for the definition and for the facts it states, say in one clause how the form here differs, and keep as targets only what it does not state (for example the coarse anti-Lipschitz half, completions and products in §§1.4–1.5, words and walks in §3.2, the fibre formula of §3.4). Add the Dictionary to those `*Needs:*` lines, to *Scope and ownership* and to the supplier contracts. In `Suggested.lean`, drop `dist_cayleySimpleGraph`, `wordLength_le_mul_wordLength` and `exists_wordLength_le_mul_wordLength`, which the Dictionary's file states; the definitions a headline needs stay. What remains this roadmap's own is §1.6, §§2.1–2.2, §§4.2–4.4 and §§5.2–5.4.

## R02 (P2) — The quasi-isometry of free groups of rank at least 2 (§5.4), a headline of the Summary, is statable at the pins and is not in `Suggested.lean`

The module docstring says it is not stated because it is a relation between the spaces `P.WithWordMetric`, a synonym nobody has. No synonym is needed: Mathlib's `Group.Generators.normedGroup` is a definition, and its metric can be passed explicitly. This elaborates against the file as it stands (`sorry` the only warning):

    def GroupQuasiIsometric (G H : Type*) [Group G] [Group H] : Prop :=
      ∃ (k l : ℕ) (P : Group.Generators G (Fin k)) (Q : Group.Generators H (Fin l)),
        @QuasiIsometric G H P.normedGroup.toPseudoMetricSpace Q.normedGroup.toPseudoMetricSpace

    theorem FreeGroup.quasiIsometric_of_two_le {m n : ℕ} (hm : 2 ≤ m) (hn : 2 ≤ n) :
        GroupQuasiIsometric (FreeGroup (Fin m)) (FreeGroup (Fin n)) := by
      sorry

`P.normedGroup.dist_eq g h` gives `dist g h = ‖g⁻¹ * h‖` for that metric, so it is the word metric of the Conventions. State the theorem this way (the virtual-isomorphism statement of §5.2 can follow), and correct the docstring. The same device would let the Milnor–Schwarz lemma be stated with `IsQuasiIsometry` itself, as `@IsQuasiIsometry G X P.normedGroup.toPseudoMetricSpace _ (fun g ↦ g • x₀)`, which also elaborates; the unfolded inequalities now in the file are equivalent, so that is an option, not a requirement.

## C01 — "Coarsely geodesic" in §2.1 is what the cited source calls large-scale geodesic; its "coarsely geodesic" is a weaker notion

A reader who opens Cornulier–de la Harpe at Definition 3.B.1 finds (b) coarsely geodesic, with an arbitrary control function on the number of steps, and (c) large-scale geodesic, with an affine one. §2.1 defines (c) and names it by (b). The Check that `ℝ` with the metric `√|x − y|` "is not coarsely geodesic" is true for the definition here and false in the source's sense (a chain of at most `t²/r² + 1` steps joins points at distance `t`). Say at the definition that this is the source's large-scale geodesic, Definition 3.B.1(c). Definition 3.B.5 is the graph `X_c`, which matches the chain graph of §2.1 up to the Hausdorff quotient. (Read in arXiv:1403.3796v4.)

## C02 — `metadata.toml` lacks `core = true`

The roadmap is geometric group theory, a core area, and its neighbours on main (AsymptoticDimension, CoarseGeometryOfGroupsDictionary) carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line after the topic.

## C03 — `Isometry.isQuasiIsometricEmbeddingWith` asks an implementer for nothing

It closes with `⟨fun x x' => by simp [hf.dist_eq], fun x x' => by simp [hf.dist_eq]⟩` on a copy of the file. If it is kept as a sanity check of the definition of §1.3, say so in its docstring; otherwise the README sentence carries it.

## C04 — The description names a Mathlib object and a pull request that the folder does not use

"Mathlib's `Group.Generators`, `wordLength` and `Group.Presentation` are the base": neither file mentions `Group.Presentation`. "The open mathlib4 pull requests 44853, 45132 and 44958 … shape §3.2": the README cites the first and the third only. After R01, "**Depends on.** … It cites GraphSymmetryAndCayleyGraphs" should name CoarseGeometryOfGroupsDictionary as well.

## C05 — Two facts of §3.2 are in the pinned Tau Ceti and are presented as another roadmap's section or as a target

The connectivity criterion is `TauCeti.connected_mulCayley_iff` (`TauCeti/Combinatorics/SimpleGraph/Cayley/Basic.lean`), listed here only under *From other roadmaps*; the same file has `TauCeti.fintypeNeighborSetMulCayley`, the local finiteness of the Cayley graph of a finite set, whose neighbour set `x • ((S ∪ S⁻¹) \ {1})` gives the bound `2|ι|` that §3.2 lists as something to prove. Name both under *From Tau Ceti*, and state the bound as a consequence of the second.

## C06 — *Downstream consumers* understates what AsymptoticDimension takes

It says "Layer 1 and the word metric (§3.1)". AsymptoticDimension on main cites §§1.3–1.5, 2.1, 3.1–3.4 and 5.1–5.3 (its §§2.1, 3.1, 3.3, 4.1 and 4.2). List those.

## N01 — The README puts the notions in the `Metric` namespace and the Lean file does not

`Metric.CoarseLipschitzWith`, `Metric.QuasiIsometric` and the rest are `CoarseLipschitzWith`, `QuasiIsometric` in the roadmap namespace of `Suggested.lean`. The Conventions explain the dot form of `P.cayleySimpleGraph` in this way; one more clause there would cover `Metric.`.

## N02 — Mathlib pull-request numbers in the Conventions and the References will date

"the open Mathlib pull requests #44853 and #44958" describes a state that changes when they merge or close. Naming the file and declaration they propose, as the References already half do, stays true.

## N03 — Eleven sections carry no source locator

§§1.1–1.3, 1.5, 2.2, 3.1, 3.4, 4.1, 4.2, 5.1 and 5.3 cite nothing. The References already list Löh, Definition 5.1.6 and Propositions 5.1.10 and 5.2.5, and Bridson–Haefliger, Definition I.8.14, which are cited nowhere in the layers; they would serve §§1.3–1.5 and 3.3.

## N04 — The quasi-geodesic criterion of §2.3 should say `t ≤ t'`

`IsQuasiGeodesicWith c b γ t t'` quantifies over `Set.Icc t t'`, which is empty when `t > t'`. Read literally, "`x, x'` are `γ t` and `γ t'` for some `(c, b)`-quasi-geodesic `γ` on some `[t, t']`" then holds in every space (take `t = 1`, `t' = 0`). Add `t ≤ t'` to the statement.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 composition constants | `g ∘ f`, both kinds | Lipschitz `L₂(L₁d + C₁) + C₂`; anti-Lipschitz `L₁(L₂d' + C₂) + C₁` | as stated | none |
| §1.1 Checks | floor; `x²`; `|x|`; constant map | `|⌊x⌋−⌊y⌋| ≤ |x−y|+1` both ways; `d(x,−x) = 2|x|` vs `0` | true | none |
| §1.2 finite distance | `x`, `x+1` after `x²` | difference `2x + 1`, unbounded | true | none |
| §1.3 constants `(max(L₁,L₂,1), max(C₁,C₂))` | `c ≥ 1`, `C₂ ≤ b ≤ cb` | lower bound `d ≤ c d' + cb` holds; `c = 0` forces `d = 0` | true | R01 |
| §1.4 quasi-inverse | `g(f x)` vs `x` | `d ≤ c·C + c·b`; `d(gy,gy') ≤ c(d + 2C) + cb`; `d ≤ c d(gy,gy') + b + 2C` | true | R01 |
| §1.4 Lean iff | `g` a quasi-isometric embedding with both finite distances | `f` is then one itself: `d(fx,fx') ≤ c(d + 2D) + cb` | true; first conjunct redundant | none |
| §1.5 | empty space; `ℤ, ℝ`; Euclidean vs sup | no map into `∅`; `sup ≤ ℓ² ≤ √n·sup` | true | R01 |
| §1.6 Checks | `n ↦ ⌊an⌋`, `a ≠ a'` | `|⌊an⌋ − ⌊a'n⌋| → ∞`; classes distinct | true | none |
| §2.1 criterion and Checks | `ℤ`; `(ℝ, √)`; powers of 2 | `d(fx,fx') ≤ K·len ≤ K(Ld + C)`; chain needs `≥ t/r²` steps vs `L√t + C` | true | C01 |
| §2.2 | geodesic; length space; `d = 0`, `x ≠ x'` | `⌈d/r⌉ ≤ d/r + 1`; `⌈(d+r)/r⌉ ≤ d/r + 2`; one step when `d = 0` | true | none |
| §2.3 spiral | `γ t = t e^{i log(1+t)}` | `|γ'| = √(1 + (t/(1+t))²) ≤ √2`; `‖γs − γs'‖ ≥ |s − s'|` | true | N04 |
| §2.3 rescaled segment | Tau Ceti `IsGeodesicSegment` on `[0,1]` | `d(γ(s/D), γ(s'/D)) = |s − s'|` | true | R01 |
| §3.1 | `ℤ` with `(2,3)`; ball count | `|1| = 2`, `|6| = 2`; `Σ_{k≤n}(2m)^k ≤ (2m+1)^n` | true | R01 |
| §3.2 distance | walk ↔ word; `ℤ/2` with `(1)` | walk of length `n` gives word of length `n`; word gives walk `≤ n`; one edge | true | R01, C05 |
| §3.3 | `P = (1)`, `Q = (2,3)` on `ℤ`; `ι` empty | `|1|_Q = 2`, `max(|2|_P, |3|_P) = 3`; `K = 0`, `G` trivial | true | R01 |
| §3.4 | inverse letter | substitute `g := g s⁻¹` in the hypothesis | true | R01 |
| §4.1 | `ℤ` on `ℝ²`; `ℚ` on `ℝ`; `∅`; compact orbit space | nested open balls cover the quotient; `2R` bound for the point form | true | R01 |
| §4.2 | `ℤ` on `ℝ`, `s = [0,1]`, `r = 1`; `ℝ × {0,3}` | `B = [−1,2]`, `S = {−3..3}`; `B` misses the second line | true | none |
| §4.3 Milnor–Schwarz | generator `t ∈ S`; chain; `D∞` on `ℝ`; `(ℝ, √)`; `∅` | `d(x₀, t x₀) ≤ 2 diam B`; `|g⁻¹h| ≤ n ≤ Ld + C`; `(r i · sr j)•x = −x − (j − i)`; `√|n|` vs `|n|` | true | R02 (option) |
| §4.4 topological form | proper pseudometric length space | bounded ⊂ compact closed ball, so the two properness notions agree; §2.2 gives `(r, r⁻¹, 2)` | true | none |
| §5.1 | `ℚ`; trivial group | no finite family; bounded iff finite | true | R01, R02 |
| §5.2 | index 2 in `D∞`; `ℤ × ℤ/2 → ℤ`; virtual isomorphism | `G₂` finitely generated follows through `H₂/N₂` | true | none |
| §5.3 | `n = 0`; `n = 2` standard family | both sides a point; `d₂ ≤ d₁ ≤ √2 d₂` | true | none |
| §5.4 free groups | kernel of `F₂ → ℤ/k` | index `k`, `rank − 1 = k(2 − 1)`, rank `k + 1`; `k = 2` gives `3` | true | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | GraphSymmetryAndCayleyGraphs §3.1 | yes, on main | yes: `connected_mulCayley_iff`, for every `S` | also in the pinned Tau Ceti (C05) |
| §3.2 (prose) | GraphSymmetryAndCayleyGraphs §3.2 | yes, on main | yes: left multiplication is a regular action by automorphisms | none |

- Source locators checked against the text: 2 (Cornulier–de la Harpe, Definitions 3.B.1 and 3.B.5, cornulierHarpe16 lines 2784–2803 and 2862–2868).
- Library declarations opened at the pin: `SimpleGraph.mulCayley`, `mulCayley_adj`, `Group.Generators.wordLength`, `groupNorm`, `normedGroup`, `map`, `reindex`, `ofSet`, `fg_iff_nonempty_finite_generators`, `NormedGroup.dist_eq`, `ProperlyDiscontinuousSMul`, `DihedralGroup.r_mul_sr`, `Subgroup.fg_of_index_ne_zero`, `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSpace.of_normedAddTorsor`, `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one`, `TauCeti.closure_macbeathGenerators_eq_top`, `TauCeti.connected_mulCayley_iff`, `TauCeti.fintypeNeighborSetMulCayley`. No quasi-isometry notion exists in either pinned library.
- Cross-roadmap citations resolved: 2 supplier citations; the consumer citations of AsymptoticDimension (main) and of the open HyperbolicGroups, EndsOfGroups, GrowthOfGroups and GromovHyperbolicGroups read.
- Dependency check: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder.
- Elaboration of `Suggested.lean`: 20 `sorry` warnings, nothing else. The 33 elaborated signatures were compared with the README; the two action classes take their own binders (`SMul`, `Bornology`) by design.
- One-tactic probe: `Isometry.isQuasiIsometricEmbeddingWith` closes (C03); `QuasiIsometric.symm` and `.trans` follow by one `exact` from the stated quasi-inverse and composition theorems, which is their intended content.
- Downstream use: the Milnor–Schwarz lemma (§4.3), 7 clauses: isometric action → Mathlib `IsIsometricSMul`; nonempty → binder; coarsely geodesic → §2.1; metrically proper, cobounded → §4.1 (owner: Dictionary §§2.1–2.2); finite family, word length → Mathlib; quasi-isometry → §1.4 (owner: Dictionary §1.2).
- Downstream use: `Group.QuasiIsometric G H` as AsymptoticDimension §4.1 and §5.4 here use it, 3 clauses: finite families → Mathlib; word metric → `P.normedGroup`; `Metric.QuasiIsometric` → §1.5. Not in the Lean file (R02).

Overlap check: read CoarseGeometryOfGroupsDictionary and AsymptoticDimension (main) and the open GromovHyperbolicGroups, HyperbolicGroups, EndsOfGroups and GrowthOfGroups where they cite or restate this roadmap; ThompsonGroupF, LamplighterGroups and RightAngledArtinGroups cite no section of it. Quasi-isometries, quasi-geodesics, word metrics, the Cayley distance, change of generators, metrically proper and cobounded actions: owner CoarseGeometryOfGroupsDictionary (R01). Coarsely geodesic spaces, the Švarc–Milnor lemma and its consequences: owner this roadmap (main's Dictionary sends the lemma to §§4.3–4.4 here, and this is the earlier of the two open pull requests); GromovHyperbolicGroups §§1.1, 1.2 and 1.4 state them again and should cite.

Source independence: 1 passage compared with 1 source (cornulierHarpe16, no wording shared, at most 4 consecutive words); largest share clayMargalit17, 13 of 20 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it. The README's own locators put its §7.1 (Cayley graphs) before quasi-isometries, the reverse of Layers 1 and 3 here.

Research link: the Švarc–Milnor lemma (Švarc 1955; Milnor 1968) is the entry point of quasi-isometry invariants of groups; the README names Dehn functions, hyperbolicity, ends, growth and asymptotic dimension as consumers, and AsymptoticDimension on main cites it. Rests on the README and on main.

Scope: mainstream mathematics — geometric group theory; headline targets in Clay–Margalit (eds.), Princeton University Press 2017 (DOI registered with the press), Bridson–Haefliger and Löh, Springer 1999 and 2017 (Springer DOI prefix), Cornulier–de la Harpe, EMS 2016 (arXiv record read), Milnor, J. Differential Geom. 2 (1968) (Project Euclid record). No cited manuscript is the pull request author's.

## Not verifiable

- clayMargalit17 (Theorems 2.2, 7.2, 7.3, 7.5, Corollary 7.4, §§7.1 and 7.4, Exercises 9, 11–15): no legal copy; the publisher's DOI resolves to a page with no open text.
- bridsonHaefliger99 (Definition I.8.14, Exercise I.8.16, Proposition I.8.19) and loeh17 (Proposition 5.4.1 and the other items of the References): Springer, paywalled.
- milnor68: the Project Euclid record gave no PDF link. svarc55: not looked for beyond the citation; no DOI.
- The statements cited to these were checked as mathematics (table above), not against the texts.

## Source issues

- none

## For the human reviewers

- Two open pull requests state the Švarc–Milnor lemma for coarsely geodesic spaces with its consequences: this one (§§2.1, 4.2–4.4, 5.2–5.4) and GromovHyperbolicGroups (#7168, its §§1.1, 1.2, 1.4), which says it restates this roadmap's. The Dictionary on main names this roadmap.
- The README (Conventions, *Names*; References, *Existing formalizations*) says names are taken from D. Kaysin's `lean-coarse-geometry` and from two open Mathlib pull requests. I did not open that repository or read its licence.
- The source with the largest share of the locators, the Clay–Margalit volume, could not be read: wording and arrangement were not tested against it.
