# Review of HigherRecursionTheory (pull request #5919 at 963e84b)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, neither of which touches a stated theorem: a sentence in §0.3 (repeated in a docstring) says the limit clause fails without its guard, and it does not; and `Suggested.lean` leaves out two headline theorems that can be written with the definitions it already has, while its module docstring names none of the headlines it omits. Every statement, Check and worked example I recomputed is otherwise correct, and the locators into Montalbán, Marks, Marker and Astor et al. agree with the texts. There are five small corrections and two format notes, none blocking. For the human reviewers: three of the main sources are unpublished notes or a draft, and the Moschovakis and Sacks locators could not be read.

## R01 (P2) — Without the guard `[n] ∈ T` the limit clause of §0.3 does not fail for the one-node tree: an absent child passes it.

§0.3 (README lines 143–144) says "an absent child gives the empty subtree, of rank `0`, and without the guard even the one-node tree would fail the limit clause", and the docstring of `rank_le_succ_iSup_iff` in `Suggested.lean` repeats it. An implementer reading this will believe the guard is what makes the rank statement true, and will look for a failure that is not there.

For `[n] ∉ T` the subtree `subAt T [n]` is `⊥`. At the pin, `Descriptive.Tree.isWellFounded_bot` makes `⊥` well-founded and `Descriptive.Tree.rank_subAt_eq_zero_of_notMem` gives it rank `0`, so `IsWellFounded (subAt T [n]) ∧ rank (subAt T [n]) ≤ Order.succ (α m)` holds for every `m`. I checked this by elaboration:

```lean
example {T : Descriptive.tree ℕ} {n : ℕ} (h : [n] ∉ T) (β : Ordinal.{0}) :
    IsWellFounded (Descriptive.Tree.subAt T [n]) ∧
      rank (Descriptive.Tree.subAt T [n]) ≤ Order.succ β := by
  have hb : Descriptive.Tree.subAt T [n] = ⊥ := tree_eq_bot.mpr (by simpa using h)
  rw [hb]
  exact ⟨isWellFounded_bot, by simp⟩
```

So both rank equivalences of §0.3 remain true with the guard removed; the guard changes nothing there. Where it is needed is §3.4, as that section says correctly: the recursive call asks that the child's *code* be in `WFLe`, and a code of the empty tree is not a tree code. The smallest repair is to replace the sentence in §0.3 and in the docstring by that reason, for example: "The guard `[n] ∈ T` is harmless here, since an absent child gives the empty subtree, which is well-founded of rank `0`; it is kept because §3.4 applies the clause to codes, and a code of the empty tree is not a tree code."

## R02 (P2) — Two headline theorems that can be stated with the file's own definitions are absent from `Suggested.lean`, and its docstring does not say which headlines are left out or what each lacks.

The Summary lists effective boundedness (§4.2) and Kleene's theorem "hyperarithmetic exactly when `Δ¹₁`" among the headlines. The Lean file states neither: it has no form of §4.2, and of Kleene's theorem only the uniform inclusion `uniform_delta11_subset_hyp`, although `IsHyp`, `IsDelta11`, `IsSigma11`, `treeOf` and `omega1CK` are all declared there. Both elaborate against the file as it stands (with `open Descriptive.Tree`):

```lean
theorem sigma11_bounding (A : Set ℕ) (hA : IsSigma11 (· ∈ A))
    (h : ∀ e ∈ A, IsTreeCode e ∧ IsWellFounded (treeOf e)) :
    ∃ α < omega1CK, ∀ e ∈ A, rank (treeOf e) < α := by sorry

theorem isHyp_iff_isDelta11 (p : ℕ → Prop) : IsHyp p ↔ IsDelta11 p := by sorry
```

The same holds for `Π¹₁`-completeness of `O` as a reduction (`∀ p, IsPi11 p → ∃ f, Computable f ∧ ∀ n, p n ↔ KleeneO ∅ (f n)`), of which the file states only the corollary `not_isSigma11_kleeneO`.

The module docstring lists definitions, what is proved and what is admitted, but is silent on the headlines it does not state: Spector–Gandy, the Kleene and Gandy basis theorems, the effective perfect set theorem, the Gandy–Harrington results, the relativized form `X ≤_h Y ↔ Δ¹₁(Y)`, computable infinitary definability and Barwise–Kreisel. A reader cannot tell an omission from a decision. Add the statements above, and add to the docstring one line per remaining headline with the carrier it lacks (for instance: `Σ¹₁` sets of reals and `Δ¹₁(Y)` are not defined in the file; codes of computable infinitary formulas are a README target).

## C01 — The module docstring lists `IsComputableStructure.of_finite` under "Proved here", but its body is `sorry`.

The declaration (the finite-language case, after `IsComputableStructure`) ends `:= by sorry`, and it is one of the 30 admitted statements that the elaboration reports. Move it out of the "Proved here" list, and say there that `IsHarrisonOrder.isComputableStructure` is derived from it.

## C02 — In the route of §6.1, "`y′ ≤_T X₀ ≤_T y` shows that `y` is not `Δ¹₁(x)`" states the absurd chain without the supposition that produces it.

Read literally (README line 861) the chain is asserted, and it never holds. What is meant: if `y` were `Δ¹₁(x)`, then `y′` would be `HYP(x)`, so `X₀` would compute it by Lemma VI.2, giving `y′ ≤_T X₀ ≤_T y`, which is impossible. Adding "if `y` were `Δ¹₁(x)`, then `y′` would be too, so" before the chain is enough.

## C03 — §3.5 says its jump hierarchy is "relativized as in Observation V.14", but Montalbán's observation relativizes differently.

§3.5 defines `J[a] = (Y ⊕ J[<a])′` at every `a ∈ L`. Montalbán, Observation V.14, changes only the first level (`H[0_L] = X′`) and leaves the clause `H[a] = (H[<a])′` elsewhere. The two hierarchies are Turing equivalent level by level but are not the same sets, so a reader matching §3.5 to the source finds another definition. Say that the join at every level is this roadmap's choice and that V.14 is the comparison.

## C04 — A dozen declarations of `Suggested.lean` have no name in the README.

`StarGen`, `StarLT`, `LtO`, `phiRel`, `HypReducible`, `IsHyp`, `IsComputableStructure`, `IsHarrisonOrder`, `OrderedBy` and `orderSymbolsEquiv` appear nowhere in the README, which writes `<*`, `<_O`, `≤_h`, "computable structure" and "Harrison order" in prose only. A prose statement cannot then be matched to its formal one. Naming the Lean declaration once where each notion is defined (§§2.1, 3.3, 7.4, 9.4) would do.

## C05 — The first target of §0.1, that a set and its indicator function give the same oracle computations, holds by definition.

At the pin `Set.oracle A` is defined as `fun n => Part.some (A.indicator 1 n)`, which is the coerced indicator by Mathlib's `PFun.coe_val`. As a target it asks an implementer for nothing; marking it as a sanity check on the two conventions would say what it is for.

## N01 — §9.2 states "truth of a `Σᶜ_α` sentence … is `Σ⁰_α`" without `α ≥ 1`.

The section defines `Σ⁰_α` only in the form `Σ⁰_{1+|a|}`, and Montalbán's Lemma V.6 carries `α ≥ 1`; adding it makes the range explicit.

## N02 — Docstrings and one sentence.

`three_mul_five_pow_ne_one`, `two_pow_ne_three_mul_five_pow`, `KleeneO.one_le`, `KleeneO.one`, `KleeneO.two_pow`, `IsComputableStructure.orbitRank_le_omega1CK`, `IsHarrisonOrder.isComputableStructure` and three instances on `OrderedBy` have no docstring. In §6.3, "from `O` and the indices of the moves so far, `O` computes an index" names `O` twice.

## Verified sound

Citations of other roadmaps (none in a `*Needs:*` line; these are in the Summary and in Scope and ownership):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | CountableStructureSpaces (no section) | on main, Layer 3 | yes | Kleene–Brouwer order and the boldface boundedness theorem are there |
| Scope and ownership | ComputabilityTheory (no section) | on main | yes | relativized arithmetical hierarchy and Post's theorem |
| Scope and ownership | BorelEquivalenceRelations (no section) | on main | yes | Silver for Borel relations; its scope leaves the coanalytic form and the Gandy–Harrington topology to another roadmap |

Adversarial table:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 oracles of reals | `Z = ∅`; definition at the pin | `Set.oracle A n = Part.some (A.indicator 1 n)`; equals the coerced indicator by `PFun.coe_val` | true by definition | C05 |
| 0.2 tree codes | constant-1 code; sum of trees | full tree is a tree and has the path `0,0,…`; sum has a path iff some `T_n` has | Checks true | none |
| 0.3 rank convention | one-node tree; length ≤ n; absent child | ranks `1`, `n+1`; absent child: `⊥`, well-founded, rank `0 ≤ succ β` (elaborated) | equivalences true; guard sentence false | R01 |
| 1.2 `Σ¹₁`, Cantor collapse | program ignoring its oracle; `Π⁰₁` direction | `∃ Z, ¬halt` equals `¬ψ_e(n)↓`; `IsPi ∅ 1 p` unfolds to "`¬p` is c.e." | iff holds both ways | none |
| 1.3 halting trees | never-halting and always-halting programs | full tree; well-founded tree; `evaln` returns `Option Halt`, `none` at fuel 0 so `[]` is a node | Checks true | none |
| 1.4 Kleene–Brouwer | tree of sequences of length ≤ 1 | `[0] < [1] < … < []`: type `ω + 1` | true | none |
| 1.5 recursive presentations | Baire space, `π = id`; two surjections | `π x = π' y ⇔ ∀k d(r_i, r_j) ≤ 2·2^{-k}`, which is `Π⁰₁`; transfer formula uses surjectivity | true; source not readable | none |
| 2.1 notations | `1, 2, 4, 16`; `0`; `a <_O c ⇒ 2^a ≤ c` at `a = 1`, `c = 4` and `c` limit | denote `0,1,2,3`; `0` is no notation; `2 <* 4`; limit case through `φ_e(1)` | true | none |
| 2.2 c.e. `<*` | `a = 1`, `a = 2^b` with `b = 1` and `b ≥ 2` | `W_{p(1)} = ∅`; `W_{p(2)} = {1}`; `1 ∈ W_{p(b)}` when `b ≥ 2` | Check true; Astor et al. §2.3, p. 4 | none |
| 2.3 `+_O` and its fallback | `a +_O 2`; `1 +_O 7`, `1 +_O 128` under three fallbacks | `2^a`; left operand: `1 ∈ O`; fallback `0`: `2^0 = 1 ∈ O`; fallback `7`: `128 = 2^7 ∉ O` | Checks true; inversion needs the fixed malformed code | none |
| 2.5 compiler | one-node tree; full tree | partial sums `1, 2, 4, 16, …` denote `0,1,2,…`, limit `ω`; rank `1 ≤ ω+1`; converse gives `N ∉ O` | true | none |
| 2.6 `O` and `Owo` | order of type `ω` or `ω+1` by halting | exact type: limit against successor shape; type plus one: shape of the predecessor | Check true | none |
| 3.1 hierarchy interface | `a = 1`, `Y = ∅` and general `Y` | support forces `b = 1`; `col Z 1 = Y`; so `Z = {⟨1,n⟩ : n ∈ Y}`, `H^Y_1 = Y` | true; clauses are `Π⁰₂` in `Y ⊕ Z` uniformly | none |
| 3.2 H-sets | `a = 2, 4` | `H_2 = ∅′`, `H_4 = ∅″` | true; Montalbán Def. V.12 read | none |
| 3.4 bounded tree decision | `b = 1`, `b = 2^c`, `b` limit | `2^{2^1} = 4`, `H_4 = ∅″`; `(H_{2^{2^c}})′ = H_{2^{2^b}}`; `2^{2^{φ(m)}} ≤_O φ(m+2)` | each case as stated | none |
| 4.3 product rank | well-founded × ill-founded | rank of the well-founded factor, `min` would give `0` | Check true | none |
| 5.2 uniform Kleene | `n ∈ A`, `n ∉ A`; polarity swapped | `rank T_n ≤ rank P_n ≤ |b₀|`; ill-founded code in no `WFLe`; swap computes the complement | true | none |
| 5.5 separation | — | Montalbán IV.16 (numbers), IV.17 (reals) | source supports it | none |
| 6.1 Spector–Gandy | arithmetical `P`; ill-founded `L` | `R = P` works; `X_{i+1}′ ≤_T X_i` from `J[a] = (x ⊕ J[<a])′` | true; one elliptical sentence | C02 |
| 6.3 Gandy basis | `X_low` | complement `{x : O ≤_h x}` is `Π¹₁`; not `Δ¹₁` by the theorem itself | true; Marks 3.1, 3.4, 3.5, 3.11; Montalbán IV.25–26 | none |
| 6.4 reflection | family of sets with at most one point | `Π¹₁` on `Σ¹₁`; gives `Σ¹₁` singletons `Δ¹₁` | true; Marks 2.27, 2.28 | none |
| 7.3–7.4 Harrison | computable well-order; translations of `ℚ` | initial segment of the first block; least elements of non-initial blocks in one orbit | true; Montalbán VI.7, VI.11 | none |
| 8.2 hyperlow reals | — | Marks Ex. 3.16 (criterion), 3.30 (Polish, `Gδ` image) | source supports it | none |
| 8.3 envelope lemma | `V ⊆ G` basic | `C ∩ V ⊆ M`; `V ⊆ U`; `V ∩ S = ∅`; `V ⊆ M`; limit point lies in `A` since `F` is closed | proof correct | none |
| 8.4 Silver (headline) | steps 1–5; empty `Ω` | `C` is `Π¹₁`; `x₁ E x₀ E x₁′` against `¬ x₁ E x₁′`; Mycielski lemma needs completely metrizable, nonempty | proof correct; Lean proof of the transfer elaborates | none |
| 9.2 satisfaction | `α = n`, `α = ω` | `Σ⁰_{1+n}` = c.e. in `∅^(n)`; `Σ⁰_ω` = c.e. in `∅^(ω)`; agrees with Montalbán V.16 | true | N01 |
| 9.3 Barwise–Kreisel | theory with `Pₙ`, `Q` | no model; each finite subset has a one-point model | Check true; Marker 11.8, 11.9 on p. 137 | none |
| 9.4 Nadel bound (headline) | family clauses at `0`, successor, limit | agree with pinned `BFEquiv` (successor keeps the previous level); diagonal supplies `empty_mem` | true | none |
| 9.5 sharpness (headline) | least element of `Har` | level 0: all points; level 1: `{least}`; orbit rank `1` | Check true | none |
| 9.6 comparison | `f(β) = 1 + 2·β` | `f(0) = 1`; `1 + 2(β+1) = f(β) + 2`; `2·λ = λ`, `1 + λ = λ` | true; Montalbán II.16, §II.9 | none |
| Kleene's theorem, effective boundedness (headlines) | written against the file | both elaborate with the existing definitions | absent from the file | R02 |

- Downstream use: uniform Kleene theorem (`uniform_delta11_subset_hyp`), 4 clauses: `Σ¹₁` programs → §1.2; `b ∈ O` → §2.1; `H_b` → §3.1; reduction → Tau Ceti `Code.eval`, `Set.oracle`.
- Downstream use: effective Nadel bound (`IsComputableStructure.internalScottRank_le`), 3 clauses: computable structure → §9.4; `ω₁ᶜᵏ` → §2.4; `internalScottRank` → Tau Ceti.
- Downstream use: coanalytic Silver (`silver_coanalytic`), 3 clauses: Polish space, analytic complement → Mathlib; Cantor antichain → Tau Ceti `Setoid.HasCantorAntichainOn`.
- Source locators checked against the text: 84 (Montalbán 42, Marks 28, Marker 13, Astor et al. 1); all agree.
- Library declarations opened at the pin: over 30, among them `Descriptive.Tree.rank`, `isWellFounded_bot`, `rank_subAt_eq_zero_of_notMem` (`TauCeti/SetTheory/Descriptive/Tree.lean`), `TauCeti.BFEquiv`, `TauCeti.orbitRank`, `TauCeti.internalScottRank`, `TauCeti.IsTupleBFSystem`, `Setoid.hasCantorAntichainOn_univ_of_isMeagre`, `Set.jump`, `Set.oracle`, `TauCeti.ArithmeticalHierarchy.IsPi`.
- Cross-roadmap citations resolved: 3 (table above). Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 30 `sorry` warnings and nothing else. Elaborated types compared with the README statements for all 76 declarations: no binder lost, none changed.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) on `rePred_starLT`, `isPi_hierarchy`, `exists_hierarchy`, `exists_isHarrisonOrder`: none closes from the library; the rest decided by reading.
- Overlap check: read CountableStructureSpaces, ComputabilityTheory, CountableModelCounting, TypeTwoComputability, BorelEquivalenceRelations (main), SecondOrderArithmetic, InfiniteGamesAndDeterminacy (open); nothing shared. Each of them places hyperarithmetic theory, the Gandy–Harrington topology, coanalytic Silver or Nadel's bound outside its scope.
- Source independence: 12 passages compared with 4 sources, none shared; largest share Montalbán, 41 of 99 locators; contents compared with Montalbán (Chapters I–VI) and Marks (Chapters 1–3): independent. Moschovakis and Sacks could not be read.
- Research link: §9.4 is Nadel's bound (1974) as in Montalbán, Corollary VI.19; §8.4 is Silver's theorem for `Π¹₁` relations by Harrington's proof (Marks, Theorem 3.24); the notations of Layer 2 are those Astor, Dzhafarov, Montalbán, Solomon and Westrick (2018, §2.3) work with. Rests on the sources read.

## Not verifiable

- Moschovakis, *Descriptive Set Theory*, 3B, 3D.14, 2H.4, 2H.5 (§§1.5, 8.3): the publisher's page refuses access and the author's page is not accepted by the sources service (its address carries initials only).
- Moschovakis, "Hyperarithmetical sets", §2A, Theorem 2A.1, 2B, 2B.1, (22), Theorem 3E.1 (§§2.4, 3.2, 3.3, 5.2): paywalled; same author page.
- Sacks, *Higher Recursion Theory*, I.2.1–I.2.3, I.3.1–I.3.3, including the fallback value `7` of §2.3: paywalled.
- Nadel 1974: not read; the README cites it through Montalbán only.

Automatic checks set aside as false positives: the words "so far" in §6.3 describe the moves already played in a game, not the state of the text.

## Source issues

- **Misprint** in Marks, *Effective descriptive set theory* at Theorem 1.23(3), p. 9: the source says the map is `y ↦ S_y` but then bounds the rank of `T_y`; it should be the rank of `S_y`; affects nothing.
- **Misprint** in Marks, *Effective descriptive set theory* at Definition 2.26, p. 23: the source says the universal set is a subset of the product of two copies of Baire space while indexing its sections by numbers; it should be a subset of `ω × ω^ω`; affects nothing.
- **Misprint** in Marks, *Effective descriptive set theory* at Exercise 3.11, p. 27: the source says the set is defined by `ω₁ˣ` equal to an ordinal written with `x` attached to `ck`; it should be `ω₁ˣ = ω₁ᶜᵏ`; affects nothing.
- **Misprint** in Montalbán, *Computable Structure Theory: Beyond the Arithmetic* at section II.9, p. 50: the source says the second inequality obtained is `SR_{p-less}(A) ≤ r(A)`; it should be `r(A) ≤ SR_{p-less}(A)`, as announced on p. 49; affects nothing.
- **Misprint** in Marker, *Lectures on Infinitary Model Theory* at Lemma 11.8, p. 137: the source says the final intersection runs over `n ∈ I` of the sets `B(x)`; it should run over `x ∈ I`; affects nothing.
- **Misprint** in Marker, *Lectures on Infinitary Model Theory* at Definition 10.1, p. 122: the source says the leaf clause, numbered ii a second time, concerns `l(∅)`; it should be numbered iii and concern `l(σ)`; affects nothing.

## For the human reviewers

- Scope: 84 of the README's 99 source mentions are to unpublished texts (Montalbán's draft of 2025-04-22, Marks's notes, Marker's notes); the results are classical and also in Sacks (1990) and Moschovakis (2009), which I could not read.
- Scope: §2.5 (the padded-sum compiler from trees to notations) is stated as a derived theorem with its proof written out; the README says no source states it. I checked the proof and its Checks.
- Licence: Moschovakis's two texts are on his own page, which the sources service does not accept as an author page; whether that copy may be used is for a human.
- Not tested: wording and arrangement were not compared with Moschovakis or Sacks (13 of 99 locators), whose texts could not be read.
