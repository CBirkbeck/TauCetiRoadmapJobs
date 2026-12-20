# Review of QuasiIsometries (pull request #6800 at 59a3a31)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason, which is not a mathematical error: every statement I recomputed is true, and the file elaborates. CoarseGeometryOfGroupsDictionary, on main, owns the objects of §§1.1–1.5, 2.3, 3.1–3.3, the Lipschitz property of §3.4, §4.1 and §5.1; this README still claims them under *Owned here* and cites the Dictionary nowhere, as the description itself says. The other finding of the previous review (the free-group headline) is repaired, and so are its six small corrections. There are one small correction and four format notes, none blocking. Three questions are left for a human, the first being whether the two roadmaps may both keep these objects.

## The previous review's findings, checked one by one

- R01 (objects owned by CoarseGeometryOfGroupsDictionary): not repaired. The README does not name that roadmap; *Scope and ownership* still opens "**Owned here.** Coarse Lipschitz and anti-Lipschitz maps, finite distance of maps, quasi-isometric embeddings, quasi-isometries, quasi-inverses …". Raised again as R01.
- R02 (free groups absent from `Suggested.lean`): repaired. The file now has `Group.QuasiIsometric`, with the metric of `Group.Generators.normedGroup` passed explicitly, and `FreeGroup.quasiIsometric_of_two_le`; the module docstring says so.
- C01 repaired (§2.1: "the *large-scale geodesic* of cornulierHarpe16, Definition 3.B.1(c)", and the Check now separates the two notions). C02 repaired (`core = true`). C03 repaired (docstring: "a sanity check of the definition of §1.3"). C04 repaired in the description. C05 repaired (§3.2 and *From Tau Ceti* name the three declarations). C06 repaired (*Downstream consumers* lists §§1.3–1.5, 2.1, 3.1–3.4, 5.1–5.3).
- N01 repaired (Conventions, *Names*). N04 repaired ("for some `t ≤ t'`"). N02 and N03 partly: see N01 and N02 below.

## R01 (P2) — §§1.1–1.5, 2.3, 3.1–3.3, part of 3.4, 4.1 and 5.1 state objects that CoarseGeometryOfGroupsDictionary on main owns, and the README claims them without citing it

Two roadmaps would each have the library build quasi-isometries, the word metric space and metrically proper actions, in different conventions, and consumers already split: AsymptoticDimension on main cites QuasiIsometries §§1.3–1.5, 3.1–3.4 and 5.1 for what the Dictionary's consumers take from its §§1.2 and 1.4. A roadmap on main is earlier than an open one, so the citation goes from here to there.

How I know, with the Dictionary as it stands on main. Its §1.1 (close maps) is §1.2 here. Its §1.2 (coarse Lipschitz maps, quasi-isometric embeddings, coarse inverses, the two forms of a quasi-isometry, composition, the equivalence relation, bounded spaces) is §§1.1 and 1.3–1.5. Its §1.3 (quasi-geodesics, with the rescaled Tau Ceti geodesic segment) is §2.3. Its §1.4 (the word metric on a type synonym, `dist_cayleySimpleGraph`, finite balls, `wordLength_le_iSup_mul_wordLength`, Lipschitz homomorphisms, quasi-isometric groups) is §§3.1–3.3, the second item of §3.4 and §5.1. Its §§2.1–2.2 (cobounded and metrically proper actions, the comparison with proper discontinuity on proper spaces, finite-index subgroups, the action on a word metric) is §4.1. Its *Scope and ownership* says of exactly these sections "Those objects are owned here", and sends the Švarc–Milnor lemma to §§4.3–4.4 of this roadmap. Both `Suggested.lean` files state the Cayley-graph distance and the change of generators, and each defines its own pair of action predicates (`IsMetricallyProperSMul`, `IsCoboundedSMul` here; `IsMetricallyProperAction`, `IsCoboundedAction` there). The merge order places the Dictionary before this roadmap, so the citation creates no upward edge.

The smallest change keeps every section id, since roadmaps on main and open ones cite them. In each of those sections cite the Dictionary's section for the definition and for the facts it states, say in one clause how the form here differs (constants in `ℝ≥0` with no bound `L ≥ 1`; quasi-dense range instead of a coarse inverse), and keep as targets only what it does not state: the coarse anti-Lipschitz half and the constants of §1.1, completions, products and `EuclideanSpace` in §§1.4–1.5, the criterion for quasi-geodesic spaces in §2.3, words and walks in §3.2, the fibre formula of §3.4. Add the Dictionary to those `*Needs:*` lines, replace the corresponding clauses of *Owned here* by a bullet "Left to CoarseGeometryOfGroupsDictionary", and list its sections under *From other roadmaps*. In `Suggested.lean`, drop `dist_cayleySimpleGraph`, `wordLength_le_mul_wordLength` and `exists_wordLength_le_mul_wordLength`, which the Dictionary's file states; the definitions a headline needs stay. What remains this roadmap's own is §1.6, §§2.1–2.2, §§4.2–4.4 and §§5.2–5.4. The description says the choice "is for the author to decide"; if the intended answer is instead that the Dictionary should give way, that is a change to a roadmap on main and a maintainer's decision (see the last section), and until it is made the text on main stands.

## C01 — The Summary credits length spaces and geodesic spaces to OptimalTransport, which only consumes them

"**OptimalTransport** plans length spaces and geodesic spaces, which Tau Ceti has" (Summary, *Neighbours*, line 42). OptimalTransport on main opens its Layer 8 by consuming "metric curve length, length spaces, and constant-speed geodesic spaces" from the completed HopfRinow roadmap, Layer 4, which defines them; a reader sent to OptimalTransport finds no definition. Name HopfRinow (Layer 4) as the neighbour; the declarations cited in §2.2 are unaffected.

## N01 — Mathlib pull-request numbers remain in the References

The Conventions now name the file a Mathlib pull request adds, which stays true; the *Existing formalizations* entry still gives the numbers #44853 and #44958 with links, a state that changes when they merge or close.

## N02 — Nine sections carry no source locator

§§1.1, 1.2, 2.2, 3.1, 3.4, 4.1, 4.2, 5.1 and 5.3 cite nothing. Cornulier–de la Harpe, already in the References, would serve three places: Proposition 3.B.9 is the coarse Lipschitz criterion of §2.1, Proposition 3.B.7 the invariance statement there, and Theorem 4.C.5 the lemma of §4.3 for large-scale geodesic spaces.

## N03 — The Milnor–Schwarz lemma could now be stated with `IsQuasiIsometry` itself

§5.1 passes the metric of `Group.Generators.normedGroup` explicitly; the same device states §§4.3–4.4, 5.2 and 5.3 as `@IsQuasiIsometry G X P.normedGroup.toPseudoMetricSpace _ (fun g ↦ g • x₀)`, so that `Group.QuasiIsometric` follows from them without refolding inequalities. The unfolded forms in the file are equivalent; this is an option.

## N04 — The Check of §5.1 applies `Group.QuasiIsometric` to `ℚ`, which is not a `Group`

"`Group.QuasiIsometric ℚ ℚ` is false" is meant of the additive group; write `Multiplicative ℚ`, or name the additive form.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 composition constants | `g ∘ f`, both kinds | Lipschitz `L₂(L₁d + C₁) + C₂`; anti-Lipschitz `L₁(L₂d' + C₂) + C₁` | as stated | R01 |
| §1.1 Checks | floor; `x²`; `|x|`; constant | `|⌊x⌋−⌊y⌋| ≤ |x−y|+1` both ways; `d(x,−x) = 2|x|` vs `0` | true | none |
| §1.3 constants `(max(L₁,L₂,1), max(C₁,C₂))` | `c ≥ 1` | `d ≤ L₂d' + C₂ ≤ c d' + c b`; `c = 0` forces `d = 0` | true | R01 |
| §1.4 quasi-inverse | `g(f x)` vs `x` | `d ≤ cC + cb`; `d(gy,gy') ≤ c(d + 2C) + cb`; `d ≤ c d(gy,gy') + b + 2C` | true | R01 |
| §1.4 `CoarseLipschitzWith.isQuasiIsometry` | `g∘f`, `f∘g` within `D` of identity | `d(x,x') ≤ L₂ d(fx,fx') + C₂ + 2D`; `f(g y)` within `D` of `y` | true | none |
| §1.5 | empty space; `ℚ ⊂ ℝ`; Euclidean vs sup | no map into `∅`; dense range; `sup ≤ ℓ² ≤ √n·sup` | true | R01 |
| §1.6 Checks | `x ↦ ax`; `n ↦ ⌊an⌋` | `|ax − a'x|` unbounded for `a ≠ a'`; classes distinct, uncountably many | true | none |
| §2.1 criterion, invariance, Checks | `ℤ`; `(ℝ, √)`; image chain | `d(fx,fx') ≤ K(Ld + C)`; chain needs `≥ t/r²` steps vs `L√t + C`; `⌈d²/r²⌉ ≤ d²/r² + 1`; image steps `≤ cr + b`, length `n + 2` | true | none |
| §2.2 | geodesic; length space; `d = 0`, `x ≠ x'`; `0, 1/2` in `ℝ` | `⌈d/r⌉ ≤ d/r + 1`; `⌈(d+r)/r⌉ ≤ d/r + 2`; one step vs `L·0 + C`; `1 > 1·½ + 0` | true | C01 (Summary only) |
| §2.3 criterion | shortest walk; sampling at `t + k` | `|i−j| ≤ L d(xᵢ,xⱼ) + C`; `|s−s'| ≤ |i−j| + 1`; `≤ c d + cb + 1` steps of size `≤ c + b` | true | R01 |
| §2.3 spiral | `γ t = t e^{i log(1+t)}` | `|γ'| = √(1 + (t/(1+t))²) ≤ √2`; `‖γs − γs'‖ ≥ |s − s'|` | true | none |
| §3.1 | `ℤ` with `(2,3)`; ball count | `|1| = 2`, `|6| = 2`; at most `(2m+1)ⁿ` padded words | true | R01 |
| §3.2 distance, local finiteness | walk ↔ word; `ℤ/2` with `(1)` | word of length `n` from a walk; neighbours `g • ((S ∪ S⁻¹) \ {1})`, at most `2|ι|`; one neighbour | true | R01 |
| §3.3 | `P = (1)`, `Q = (2,3)` on `ℤ`; `ι` empty | `|1|_Q = 2`, `max(|2|_P, |3|_P) = 3`; `K = 0`, `G` trivial | true | R01 |
| §3.4 | quotient `ℤ → ℤ/5` | class of `4` is `−1`, length `1` | true | R01 |
| §4.1 | `ℚ` on `ℝ`; `∅`; proper space; finite index | bounded ⊂ compact closed ball; nested open balls cover a compact quotient; `X = ⋃ₕ h(⋃ᵢ gᵢ s)` | true | R01 |
| §4.2 generation | `ℤ` on `ℝ`, `s = [0,1]`, `r = 1`; `ℝ × {0,3}` | `B = [−1,2]`, `S = {−3..3}`; `xᵢ ∈ gᵢB ∩ gᵢ₊₁B`; `S ⊂ ℤ × {0}` | true | none |
| §4.3 Milnor–Schwarz (headline) | `t ∈ S`; chain; `D∞` on `ℝ`; `(ℝ, √)`; `∅` | `d(x₀, t x₀) ≤ 2 diam B`; `|g⁻¹h| ≤ n ≤ Ld + C`; `(r i · sr j)•x = −x − (j − i)` both ways; `√|n|` vs `|n|` | true | N02, N03 |
| §4.4 topological form (headline) | proper pseudometric length space | properness notions agree on bounded sets; §2.2 gives `(r, r⁻¹, 2)` | true | none |
| §5.1 `Group.QuasiIsometric` | `P.normedGroup` metric | `dist g h = P.wordLength (g⁻¹ * h)` proved in a scratch file | true | R01, N04 |
| §5.2 (headline) | index 2 in `D∞`; `ℤ × ℤ/2 → ℤ`; virtual isomorphism | `∀ h` form suffices since `h⁻¹h' ∈ H`; `G₂` finitely generated through `H₂/N₂` | true | none |
| §5.3 (headline) | `n = 0`; `n = 2` | both sides a point; `d₂ ≤ d₁ ≤ √2 d₂` | true | none |
| §5.4 free groups (headline) | kernel of `F₂ → ℤ/k` | index `k`, `rank − 1 = k(2 − 1)`, rank `k + 1`; `k = 2` gives `3` | true | none |
| quasi-inverse, Cayley distance, change of generators (headlines) | rows §1.4, §3.2, §3.3 | as above | stated in the Lean file | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.2 | GraphSymmetryAndCayleyGraphs §3.1 | yes, on main | yes: connected iff `Subgroup.closure S = ⊤`, for every `S` | also `TauCeti.connected_mulCayley_iff` at the pin |
| §3.2 (prose) | GraphSymmetryAndCayleyGraphs §3.2 | yes, on main | yes: left multiplication is a regular action by automorphisms | none |

- Source locators checked against the text: 3 (Cornulier–de la Harpe, Definitions 3.B.1(b), 3.B.1(c) and 3.B.5, cornulierHarpe16 lines 2784–2803 and 2862–2868); Proposition 3.B.9 and Theorem 4.C.5 read for N02.
- Library declarations opened at the pin: `Group.Generators.wordLength_le_iff`, `wordLength_mul_le`, `exists_isGeodesic`, `wordProd_append`, `groupNorm`, `normedGroup`, `ofSet`, `map`, `reindex`, `Group.fg_iff_nonempty_finite_generators`, `SimpleGraph.mulCayley`, `mulCayley_adj'`, `Subgroup.fg_of_index_ne_zero`, `FreeGroup.freeGroupCongr`, `FreeGroup.norm`, `TauCeti.IsLengthSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSpace.of_normedAddTorsor`, `TauCeti.neighborSet_mulCayley`, `TauCeti.fintypeNeighborSetMulCayley`, `TauCeti.connected_mulCayley_iff`, `TauCeti.closure_macbeathGenerators_eq_top`, `Subgroup.rank_sub_one_eq_index_mul_rank_sub_one`. Neither pinned library has a quasi-isometry notion.
- Cross-roadmap citations resolved: 2 supplier citations (table); the Dictionary's §§1.1–1.4, 2.1–2.2 and Scope read on main; consumer citations of AsymptoticDimension (main) and the open DehnFunctions, HyperbolicGroups, EndsOfGroups, GrowthOfGroups read; OptimalTransport Layer 8 and HopfRinow Layer 4 read (C01).
- Dependency check: `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder.
- Elaboration of `Suggested.lean`: 21 `sorry` warnings, nothing else. The 35 elaborated signatures were compared with the README; the two action classes take their own binders (`SMul`, `Bornology`) by design, nothing is lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`) on a scratch copy: none of the 21 theorems closes. `Isometry.isQuasiIsometricEmbeddingWith` is marked as a sanity check; `QuasiIsometric.symm` and `.trans` follow from the stated quasi-inverse and composition theorems, which is their content.
- Downstream use: the Milnor–Schwarz lemma (§4.3), 7 clauses: isometric action → Mathlib `IsIsometricSMul`; nonempty → binder; coarsely geodesic → §2.1; metrically proper, cobounded → §4.1 (owner: Dictionary §§2.1–2.2); finite family, word length → Mathlib; quasi-isometry → §1.4 (owner: Dictionary §1.2), stated unfolded (N03).
- Downstream use: `Group.QuasiIsometric G H` as §5.4 and AsymptoticDimension §4.1 use it, 3 clauses: finite families → Mathlib `Group.Generators G (Fin k)`; word metric → `P.normedGroup`; `QuasiIsometric` → §1.5. In the Lean file.

Overlap check: read CoarseGeometryOfGroupsDictionary and AsymptoticDimension (main) and the open HyperbolicGroups, EndsOfGroups, GrowthOfGroups, DehnFunctions and GromovHyperbolicGroups where they cite or restate this roadmap; LamplighterGroups and ThompsonGroupF cite no section of it. Quasi-isometries, quasi-geodesics, word metrics, the Cayley distance, change of generators, metrically proper and cobounded actions: owner CoarseGeometryOfGroupsDictionary (R01). Coarsely geodesic spaces, the Švarc–Milnor lemma and its consequences: owner this roadmap (the Dictionary sends the lemma to §§4.3–4.4 here); GromovHyperbolicGroups §§1.1, 1.2 and 1.4 state them again.

Source independence: 4 passages compared with 1 source (cornulierHarpe16: the definitions of §2.1, its criterion and the statement of §4.3; no wording shared, at most 4 consecutive words); largest share clayMargalit17, 13 of 29 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it. By the README's own locators its §7.1 (Cayley graphs) precedes quasi-isometries, the reverse of Layers 1 and 3 here.

Research link: the Švarc–Milnor lemma (Švarc 1955; Milnor 1968) is the entry point of quasi-isometry invariants of groups; the README names Dehn functions, hyperbolicity, ends, growth and asymptotic dimension as consumers, and AsymptoticDimension on main cites it. Rests on the README and on main.

Scope: mainstream mathematics — geometric group theory; headline targets in Clay–Margalit (eds.), Princeton University Press 2017, Bridson–Haefliger and Löh, Springer 1999 and 2017 (Springer DOI prefix), Cornulier–de la Harpe, EMS 2016 (arXiv text read, Theorem 4.C.5), Milnor, J. Differential Geom. 2 (1968) (Project Euclid record). No cited manuscript is the pull request author's.

## Not verifiable

- clayMargalit17 (Theorems 2.2, 7.2, 7.3, 7.5, Corollary 7.4, §§7.1 and 7.4, Exercises 9, 11–15): no legal copy found by the sources service.
- bridsonHaefliger99 (Definition I.8.14, Exercise I.8.16, Proposition I.8.19) and loeh17 (Definition 5.1.6, Propositions 5.1.10, 5.2.5, 5.4.1): Springer, paywalled.
- milnor68: the Project Euclid record gave no PDF link. svarc55: no DOI, not looked for further.
- The statements cited to these were checked as mathematics (table above), and §§2.1 and 4.3 also against Cornulier–de la Harpe; not against the texts named.

Automatic checks set aside as false positives: of nine names in code font reported as claimed declarations of this roadmap, six are Mathlib or Tau Ceti declarations cited on `*Needs:*` lines (the word-length lemmas, the finite-generation criterion, Schreier's index formula), and three are marked in the text as proposed names where they are introduced.

## Source issues

- none

## For the human reviewers

- The description says the overlap with CoarseGeometryOfGroupsDictionary (main) is "not resolved" and the author's to decide. R01 applies the rule that the open roadmap cites the one on main; whether both may keep these objects is a maintainer's call.
- Two open pull requests state the Švarc–Milnor lemma for coarsely geodesic spaces with its consequences: this one (§§2.1, 4.2–4.4, 5.2–5.4) and GromovHyperbolicGroups (#7168, its §§1.1, 1.2, 1.4), which says it restates this roadmap's.
- The README (Conventions, *Names*; References) takes names from D. Kaysin's `lean-coarse-geometry` and two open Mathlib pull requests; I did not open that repository or its licence. The Clay–Margalit volume, the most cited source, could not be read: wording and arrangement are untested against it.
