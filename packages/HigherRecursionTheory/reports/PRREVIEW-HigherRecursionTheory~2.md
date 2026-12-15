# Review of HigherRecursionTheory (pull request #5919 at d84410c)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason, and it is about ownership, not about a theorem: §0.1 asks for a join of reals to be defined, and the roadmap TypeTwoComputability on main already defines that join in its §0.1, so the object has two owners and this roadmap never names the other. Every statement, Check and proof route I recomputed is correct, the two findings and five corrections of the previous review are all repaired, and the 78 source locators I opened agree with the texts. There is one small correction and one format note, neither blocking. For the human reviewers: most locators point into unpublished notes and a draft, §2.5 has no source, and a Check of §8.1 contradicts an exercise of Marks.

## R01 (P2) — The join of reals that §0.1 asks to define is already defined by TypeTwoComputability §0.1 on main, and this roadmap does not cite it.

§0.1 says "Define the join of finitely many reals" (README line 96), and the Conventions say that tuples of reals are "joined coordinatewise" (line 65). The join is then what §1.1 runs every program against ("against the join of the reals `xᵢ`", line 174) and what §§1.2, 3.1 and 8.4 relativize with. An implementer of this roadmap would write a second join of streams next to the one another roadmap owns, and the two need not agree: "coordinatewise" reads as `n ↦ ⟨x n, y n⟩`, while the existing one interleaves.

On main, `TauCetiRoadmap/TypeTwoComputability/README.md` §0.1 (lines 39–43) defines `join p x` with `join p x (2k) = p k` and `join p x (2k + 1) = x k`, its `Suggested.lean` declares it (line 41), and its Scope and ownership (line 292) lists "joins of streams" among what it owns. That roadmap was on main at this pull request's merge base. This README names it nowhere: not in the Summary's list of neighbouring roadmaps, not in Scope and ownership, not in the supplier contracts. The pinned Tau Ceti has only the join of sets, `Set.join`.

The smallest repair: in §0.1 replace the sentence by one that takes the join of two reals from TypeTwoComputability §0.1 and defines the join of finitely many by iterating it; change "joined coordinatewise" in the Conventions to match; add TypeTwoComputability §0.1 to the `*Needs:*` line of §0.1, to Scope and ownership, and as a `### From TauCetiRoadmap.TypeTwoComputability` entry of the supplier contracts. It would also help to say in §1.5 that, for `X` Baire space, the continuity of computable maps is that roadmap's §2.1, so that the boundary between the two is stated once.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary; Scope and ownership | CountableStructureSpaces (no section) | on main, Layer 3 | yes | Kleene–Brouwer order and boldface boundedness are there (lines 389–393) |
| Summary; Scope and ownership | ComputabilityTheory (no section) | on main | yes | relativized hierarchy and Post's theorem; hyperarithmetical theory is listed as not in scope (line 1716) |
| Summary; Scope and ownership | BorelEquivalenceRelations (no section) | on main | yes | Silver for Borel relations; the coanalytic form and the Gandy–Harrington topology are left to another roadmap (lines 735–738) |
| §0.1 (uncited) | TypeTwoComputability §0.1 | on main | — | owns the join of two streams; not cited: R01 |

## C01 — In the route of §7.3, "the quotient is `1`, `1 + η` or `1 + η + 1`" leaves out the empty order.

The theorem of §7.3 is stated for every computable linear order with no hyperarithmetic descending sequence, and the orders of this roadmap live on a subset of `ℕ`, which may be empty. For the empty order the quotient by `∼` is empty, which is none of the three types listed (line 985), although the conclusion (an initial segment of `ω₁ᶜᵏ·(1 + η)`) holds. Montalbán's proof of VI.7 has the same omission. Adding "for a nonempty order" to the sentence is enough; the theorem is unaffected.

## N01 — `IsPi11`, `IsDelta11` and the theorem names of `Suggested.lean` do not occur in the README.

The definitions `IsPi11` and `IsDelta11` could be named once in §1.2, as `IsSigma11Cantor` is; the theorems are matched through the section numbers in their docstrings, which is enough.

## Verified sound

Repair of the previous review's findings, one by one:

- R01 (guard of §0.3): repaired. §0.3 now reads "The guard `[n] ∈ T` is harmless here: an absent child gives the empty subtree, which is well-founded of rank `0`", and the docstring of `rank_le_succ_iSup_iff` says the same.
- R02 (absent headlines): repaired. `sigma11_bounding`, `isHyp_iff_isDelta11` and `exists_computable_reduction_kleeneO` are stated, and the module docstring lists five groups of headlines "not stated here, with what the file lacks to state them".
- C01: repaired ("from the admitted finite-language case `IsComputableStructure.of_finite`"). C02: repaired ("If `y` were `Δ¹₁(x)`, then `y′` would be `HYP(x)` too, so …"). C03: repaired ("Joining `Y` at every level is this roadmap's choice"). C04: repaired (§§2.1, 3.3, 7.4, 9.1, 9.4 name the declarations). C05: repaired ("As a sanity check on the two conventions"). N01: repaired ("for `α ≥ 1`"). N02: repaired (docstrings added; §6.3 names `O` once).

Adversarial table:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 oracles of reals | `Set.oracle` at the pin; join of two reals | `oracle A = fun n => Part.some (A.indicator 1 n)`; the join is TypeTwoComputability's `join p x (2k) = p k` | sanity check true; join has another owner | R01 |
| 0.3 rank convention | one-node tree; absent child; limit `λ = ⨆ α m` | rank `1`; `⊥` well-founded of rank `0`; child rank a successor `≤ λ`, so `< λ`, so `≤ α m` | both equivalences true, with or without guard | none |
| 1.2 `Σ¹₁`, Cantor collapse | oracle-ignoring program; `O` under Cantor witnesses | `∃ Z ¬halt` is `¬ψ(n)↓`, `Π⁰₁`; complement of `O` would be `Π⁰₁`, so `O` c.e. | iff holds both ways; Check true | none |
| 1.4 `WF`, `Owo`, Kleene–Brouwer | sequences of length ≤ 1; `KBLT` at the pin | extensions come first: `[0] < [1] < … < []`, type `ω + 1` (reverse convention would give `ω`) | true; Montalbán I.30, IV.7–IV.8 | none |
| 2.1 notations | `1, 2, 4, 16`; `a <_O c ⇒ 2^a ≤_O c` at `c = 2^d` and `c` limit | denote `0,1,2,3`; `a = d` or `a <* d`; limit case through `φ_e(n) <* φ_e(n+1)` | true | none |
| 2.3 `+_O` | fallbacks left operand, `0`, `7` on `1 +_O 7`, `1 +_O 128`; `a +_O c = 0`? | `1 ∈ O`; `2^0 = 1 ∈ O`; `128 = 2^7 ∉ O`; values are `a`, `2^·`, `3·5^·`, `7`, never `0` | inversion holds only with a fixed malformed code | none |
| 2.4 `ω₁ᶜᵏ` | initial segment; sup of computable well-orders | Moschovakis survey §2A before (17), Thm 2A.1; Marks Ex. 1.31 (source rank) | supported | none |
| 2.5 compiler | one-node tree; node with children; full tree | `|a_i| = i`, `|N| = ω`, rank `1 ≤ ω + 1`; `|a_{i+1}| = |a_i| + |N(child)| + 1 ≥ rank_src(child) + 1`; converse gives `N ∉ O` | proof correct | none |
| 3.1 hierarchy interface | `a = 1`; clause complexity | `Z = {⟨1,n⟩ : n ∈ Y}`; support `∀(Σ⁰₁(Y))`, column equalities `∀(A ↔ Σ⁰₁)`: `Π⁰₂` in `Y ⊕ Z`, one program | true | none |
| 3.3 Spector uniqueness | `|a| ≤ |b|`; statement for `S₁` | Moschovakis survey 2B.1 and (22): partial recursive `u`, made total by s-m-n; Marks 1.41 is `|a| = |b|` | supported as described | none |
| 3.4 bounded tree decision | `b = 1`, `2^c`, limit | `H_4 = ∅″` decides `Π⁰₂`; `(H_{2^{2^c}})′ = H_{2^{2^b}}`; `2^{2^{φ(m)}} ≤_O φ(m+2) <_O b` | each case as stated | none |
| 4.2 `Σ¹₁` bounding (headline) | `A = ∅`; `A = WF` | `α = 0 < ω₁ᶜᵏ` works; ranks unbounded so `WF` not `Σ¹₁`; Montalbán IV.12–13, IV.19–20, Marker 9.42 | true | none |
| 4.3 products | well-founded × ill-founded; `T` and `T′` under a fresh root | rank of the well-founded factor, `min` gives `0`; rank `≤ ω` iff `T` ill-founded | Checks true | none |
| 5.2 Kleene's theorem (headline) | `n ∈ A`, `n ∉ A`; polarity swapped | `rank P = succ(sup rank P_n) ≤ succ|b₀|`; `rank T_n ≤ rank P_n ≤ |b₀|`; ill-founded code in no `WFLe` | true | none |
| 5.5 separation | — | Montalbán IV.16 (numbers), IV.17 (Baire space) | supported | none |
| 5.6 ranks, uniformization | total projection | complement of graph is `∃ m ≠ n` in a `Π¹₁` set: `Π¹₁`; Marks 2.13, 2.15, Marker 9.29(v) | true | none |
| 6.1 Spector–Gandy | ill-founded `L` with a hierarchy `y` | `X_i = y[a_i] ≥_T x`; `X_{i+1}` a column of `y[<a_i]`, so `X_{i+1}′ ≤_T X_i`; `y′ ≤_T X₀ ≤_T y` absurd | route correct | none |
| 6.4 reflection | sets inside one class; singletons | family is `Π¹₁` on `Σ¹₁`; a `Σ¹₁` singleton is `Δ¹₁`; Marks 2.26–2.28 | true | none |
| 6.5 perfect sets | countable `Σ¹₁` set | Marks 2.4 (stronger: a single `∅^(α)` computes all members), Marker 10.21 | supported | none |
| 7.1 tree with no HYP path | — | Marks Lemma 2.9, Marker 10.17 | supported | none |
| 7.3 classification | empty order; well-order | quotient empty, not `1`; initial segment of the first block | theorem true, one route sentence incomplete | C01 |
| 8.1 strong Choquet Check | strategy reading `u` entries of `x` | reply `⊇ D ∩ [x↾u]`; I shrinks to omit `dₙ`; intersection `⊆ D`, omits all `dₙ` | Check true; contradicts Marks Ex. 3.9 as worded | source issue |
| 8.2 hyperlow reals | — | Marks Ex. 3.16 (criterion), 3.30 (`Gδ` image in `2^ω`) | supported | none |
| 8.3 envelope lemma | basic `V ⊆ G` | `C ∩ V ⊆ G ∖ S ⊆ M`; `V ⊆ U`; `V ∩ S = ∅`; limit `(x, y) ∈ F` | proof correct; Moschovakis 2H.4–2H.5 | none |
| 8.4 Silver (headline) | steps 1–5; empty `Ω`; Mycielski lemma at the pin | `C` is `Π¹₁`; `x₁ E x₀ E x₁′` against `¬ x₁ E x₁′`; lemma asks completely metrizable and nonempty, `X` is both | proof correct | none |
| 9.1 formulas | finitary formula | finite tree, finitely many alternations: rank finite (Montalbán III.7) | Check true | none |
| 9.2 satisfaction | `α = 1`, `α = ω` | c.e. in `H_1 = ∅`; c.e. in `∅^(ω)`; Montalbán V.6 has `α ≥ 1`, V.16 `0^(α+1)` complete `Σ⁰_{1+α}` | true | none |
| 9.3 Barwise–Kreisel | theory with `Pₙ`, `Q` | no model; each finite subset has a one-point model; Montalbán VI.22–23 | true | none |
| 9.4 Nadel bound (headline) | family clauses at successor and limit | `∀ζ ≤ ζ₀` matched equals matched at `ζ₀` by monotonicity; limit gives `∀β < λ` | `E_ξ = BFEquiv |ξ|`; true | none |
| 9.5 sharpness (headline) | least element | level `0`: all points; level `1`: `{least}`; orbit rank `1` | true | none |
| 9.6 comparison | `f(β) = 1 + 2·β`; `r_K` against `r` | `f(1) = 3`, `f(ω) = ω`; `BFEquiv α = Aut ⇒ r ≤ f(α)`; `≤_α = Aut ⇒ r_K ≤ ω·α` | true; Montalbán II.16, §II.9, VI.9, VI.19 | none |

- Downstream use: Kleene's theorem (`isHyp_iff_isDelta11`, from the Summary), 3 clauses: hyperarithmetic → §3.3 over §§2.1, 3.1; `Δ¹₁` → §1.2; uniform form → §5.2 over §§2.5, 3.4, 4.3. Elaborates as stated.
- Downstream use: effective Nadel bound (`IsComputableStructure.internalScottRank_le`), 3 clauses: computable structure → §§9.1, 9.4; `ω₁ᶜᵏ` → §2.4; `internalScottRank` → Tau Ceti `TauCeti/ModelTheory/Scott/Rank.lean`.
- Downstream use: coanalytic Silver (`silver_coanalytic`), 3 clauses: Polish space and analytic complement → Mathlib; Cantor antichain → Tau Ceti `Setoid.HasCantorAntichainOn`; Baire-space case → §8.4.
- Source locators checked against the text: 78 (Montalbán 35, Marks 27, Marker 6, Moschovakis survey 6, Moschovakis *Descriptive Set Theory* 4); all support the statements.
- Library declarations opened at the pin: `Set.oracle` (`TauCeti/Computability/TuringDegree.lean`), `Set.jump`, `Set.join`, `Descriptive.KBLT`, `TauCeti.orbitStable`, `TauCeti.orbitRank`, `TauCeti.internalScottRank`, `Setoid.HasCantorAntichainOn`, `Setoid.hasCantorAntichainOn_univ_of_isMeagre`, `TauCeti.IsTupleBFSystem.exists_equiv_comp_eq`, `MeasureTheory.AnalyticSet.preimage`; 31 further contract names located in their files.
- Cross-roadmap citations resolved: 3, plus the uncited one of R01. Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 33 `sorry` warnings and nothing else; pins as the description says. Elaborated types read against the README for all 79 declarations: no binder lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on all 33 admitted statements: none closes.
- Duplication by object: the pinned Mathlib and Tau Ceti have no hyperarithmetic hierarchy, Kleene's `O`, lightface classes, Harrison order, coanalytic Silver or Baire property of analytic sets.
- Overlap check: read CountableStructureSpaces, SecondOrderArithmetic, ComputabilityTheory, TypeTwoComputability, CountableModelCounting, BorelEquivalenceRelations (main) and InfiniteGamesAndDeterminacy (open); the join of two streams is shared with TypeTwoComputability, owner TypeTwoComputability §0.1 (R01); nothing else shared.

Source independence: 14 passages compared with 5 sources, none shared beyond theorem statements of a dozen words; largest share Montalbán, 43 of 110 source mentions; contents compared with Montalbán (Chapters I–VI) and Marks (Chapters 1–3): independent.

Research link: §9.4 is Nadel's bound (1974) as in Montalbán, Corollary VI.19; §8.4 is Silver's theorem for `Π¹₁` relations by Harrington's proof (Marks, Theorem 3.24); Layer 7 is Harrison (1968) as in Montalbán VI.6–VI.11. Rests on the README's sources, which I read.

## Not verifiable

- Sacks, *Higher Recursion Theory*, I.2.1–I.2.3 and I.3.1–I.3.3 (§§2.1, 2.3, including the fallback value `7`): paywalled; no legal copy found.
- Nadel 1974 (§9.4): not read; the README cites it through Montalbán only.

Automatic checks set aside as false positives: the words "so far" in §6.3 describe the moves already played in a game, not the state of the text.

## Source issues

- **Error** in Marks, *Effective descriptive set theory* at Exercise 3.9, p. 26: the source says II has a winning strategy computable from `O` in the strong Choquet game on `Σ¹₁` sets; it should claim existence only, since a strategy reading finitely much of I's point loses; affects nothing.
- **Misprint** in Montalbán, *Computable Structure Theory: Beyond the Arithmetic* at section II.9, p. 50 (and Exercise II.63): the source says some structures have `r(A)` equal to the parameterless Scott rank plus one; it should be the Scott rank equal to `r(A) + 1`; affects nothing.
- **Misprint** in Montalbán, *Computable Structure Theory: Beyond the Arithmetic* at Theorem VI.17 (proof), p. 97: the source says the family obtained by overspill is indexed by `ξ < α*` and then uses its level `α*`; it should be indexed by `ξ ≤ α*`; affects nothing.
- **Misprint** in Marks, *Effective descriptive set theory* at Theorem 1.23(3), p. 9: the source says the map is `y ↦ S_y` but then bounds the rank of `T_y`; it should be the rank of `S_y`; affects nothing.
- **Misprint** in Marks, *Effective descriptive set theory* at Definition 2.26, p. 23: the source says the universal set is a subset of the product of two copies of Baire space while indexing its sections by numbers; it should be a subset of `ω × ω^ω`; affects nothing.
- **Misprint** in Marks, *Effective descriptive set theory* at Exercise 3.11, p. 27: the source says the set is defined by `ω₁ˣ` equal to an ordinal written with `x` attached to `ck`; it should be `ω₁ˣ = ω₁ᶜᵏ`; affects nothing.

## For the human reviewers

- Scope: 88 of the README's 110 source mentions are to Montalbán's draft of 2025-04-22, Marks's notes and Marker's 2013 notes; the results are classical (Sacks 1990, Moschovakis 2009). Marker's notes also exist as a published book, whose numbering was not compared.
- Scope: §2.5 (the padded-sum compiler from trees to notations) is a derived theorem with its proof written out; the README says no source states it. I checked the proof and its Checks.
- Scope: the first Check of §8.1 contradicts Marks's Exercise 3.9 as worded (README lines 1038–1046); I verified the Check's argument, and a logician may want to confirm the reading.
- Licence: Moschovakis's two texts were read from copies taken from his own university page; whether that page is an accepted place is for a human.
- Not tested: wording was not compared with Sacks or Nadel (10 of 110 source mentions), whose texts could not be read.
