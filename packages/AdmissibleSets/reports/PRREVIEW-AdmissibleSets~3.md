# Review of AdmissibleSets (pull request #6756 at 63ad0fa)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings and all five small corrections of the previous review, and the full re-read found no false statement, no missing hypothesis and no supply defect. `Suggested.lean` elaborates with 41 `sorry` warnings and nothing else, and no admitted statement closes with one tactic. There are three small corrections (the `Σ₁`-elementarity of §2.4 is open between two formula classes; condensation can be stated at the pins and the module docstring names no missing carrier; three needs and dependency lines omit sections their routes use) and one format note, none blocking, and one question on a Barwise locator. Two points are left for the human reviewers: the host of Jensen's manuscript, and Barwise's book, which could not be read.

## C01 — §2.4 writes `≺_{Σ₁}` but defines it through the `Σ` formulas of §1.1, a larger class than the `∃`-prefixed `Δ₀` formulas the route uses

§2.4 (line 393) takes `(X, ∈) ≺_{Σ₁} (L_α, ∈)` and glosses it "elementary for `Σ` formulas with parameters from `X`". In this README `Σ` is the class of §1.1, closed under bounded `∀` outside unbounded `∃`. An implementer cannot tell whether the hypothesis is elementarity for that class or for the Lévy `Σ₁` formulas (a block of `∃` over a `Δ₀` formula), which is what `Σ₁` means in TransitiveModelsAndAbsoluteness §§1.1–1.2 and in ConstructibleUniverse and FineStructureOfL, the consumers of this section.

The two are not the same hypothesis on a non-transitive `X`. For `φ = ∀ x ∈ u, ∃ y, ψ` with `u ∈ X`, the structure `X` tests only the `x ∈ u ∩ X`, so `X ⊨ φ` does not give `L_α ⊨ φ` from Lévy `Σ₁`-elementarity alone, and `L_α` for a limit `α` has no `Σ` reflection to reduce `φ` to a `Σ₁` formula. The route needs only the Lévy class: step 1 uses `∃ z, (z ∈ x ↔ z ∉ y)`, and steps 2 and 3 use `∃ y, Λ(y, γ)` and `∃ γ ∃ y, Λ(y, γ) ∧ x ∈ y` with `Λ` an existential over `Δ₀` clauses. The statement is true under either reading (the wider class gives a stronger hypothesis); I did not construct an `X` that separates them.

The smallest change: gloss the hypothesis as "elementary for formulas `∃ y₁ … ∃ yₖ ψ` with `ψ` in `Δ₀` and parameters from `X`", which is the weaker hypothesis and the one the route uses, and name TransitiveModelsAndAbsoluteness §1.2 for the notion.

## C02 — Condensation can be stated at the pins, and the module docstring lists it as not stated without naming a missing carrier

The scope section says this roadmap owns condensation, and ConstructibleUniverse consumes §2.4 and does not restate it. The module docstring of `Suggested.lean` lists "condensation (§2.4)" under "Not prototyped" with no reason, so a reader cannot tell whether a carrier is missing.

None is. Appended to a copy of the file, the following elaborates; the copy gives 42 `declaration uses sorry` warnings (the file's 41 and this one) and nothing else. It needs one definition, the membership structure on a set of sets.

```lean
@[instance_reducible] def setStructure (X : Set ZFSet.{u}) : Language.set.Structure X where
  funMap f := Empty.elim f
  RelMap {n} _ xs := n = 2 ∧ ∀ h : n = 2, (xs (h ▸ 0)).1 ∈ (xs (h ▸ 1)).1

theorem probe_condensation {α : Ordinal.{u}} (hα : Order.IsSuccLimit α) (hω : Ordinal.omega0 < α)
    (X : Set ZFSet.{u}) (hX : ∀ x ∈ X, x ∈ constructible α)
    (hel : ∀ (n m : ℕ) (φ : Language.set.BoundedFormula (Fin n) m), φ.IsDeltaZero →
      ∀ v : Fin n → X,
        (letI := setStructure X; (φ.exs : Language.set.Formula (Fin n)).Realize v) ↔
        (φ.exs : Language.set.Formula (Fin n)).Realize
          (fun i => (⟨(v i).1, hX _ (v i).2⟩ : constructible α))) :
    ∃ β ≤ α, ∃ e : X ≃ constructible β, ∀ x y : X, x.1 ∈ y.1 ↔ (e x).1 ∈ (e y).1 := by
  sorry
```

Condensation is not among the Summary's headline theorems, so this does not block. Either state it (the names and the form are the author's; the probe had to choose the reading of C01), or say in the docstring that it is left to the README by choice. The same docstring could say that truncation is stated in the form of §6.1, for structures of `EpsLang A`, and not in the `set⁺` form of §1.6.

## C03 — Three needs and dependency lines omit sections that the routes under them use

The needs line of §6.3 (line 1034) lists §§5.2–5.3 and 6.1–6.2, while its route uses the countable representative of §4.1 and the retagged coding of §4.2 (step 4) and the internal deduction theorem and constant generalization of §4.5 (step 5). The Dependencies paragraph of Layer 7 (line 1242) names Layers 0–1 and 4 and §§3.3, 3.5, while the needs line of §7.4 lists §2.3. The Dependencies paragraph of Layer 5 (line 928) does not name HigherRecursionTheory, whose §§4.2, 9.1 and 9.3 the needs line of §5.4 lists.

No cycle arises and the edges are covered transitively, so nothing is blocked; an implementer who reads only these lines is told less than the route needs. Add §§4.1–4.2 and 4.5 to the needs of §6.3, §2.3 to the Layer 7 paragraph, and HigherRecursionTheory §§4.2, 9.1, 9.3 to the Layer 5 paragraph.

## N01 — Docstrings of `Suggested.lean` describe a stage of the work

The module docstring is titled "target signatures for the most delicate interfaces", says the file "prototypes the interfaces" and lists what is "Not prototyped"; the section comment of Layer 3 says "HigherRecursionTheory's declarations replace them". The README's supplier contracts already have the timeless form ("defines … with these meanings, since it cannot import HigherRecursionTheory"); the same wording would do here, with "states" and "not stated" for "prototypes" and "not prototyped".

## Questions for the author

- §6.5 and the reference table cite Barwise §VII.3 for admissible boundedness over a **countable** admissible set and a `Σ` theory. As I recall the book's contents, §VII.3 treats pinning down ordinals for arbitrary fragments, and the countable admissible case is in §III.7 (definable well-orderings). Is §III.7 the section meant? I could not open the book: the publisher's open page returned no text.

## Previous findings

- R01 (the Summary's Scott-sentence clause) — repaired: line 29 now reads "when `ω ∈ A`, the language is countable with an admissible coding on `A`, and the rank is below `o(A)`, `M` has a Scott sentence in `L_A`".
- R02 (boundedness and the `KP`-model form of `Σ` collection absent from the Lean file) — repaired: `exists_model_not_wellFounded`, `exists_sigma_collection_of_model` and `exists_deltaOne_separation_of_model` are stated, and the docstring says "`Σ` collection and `Δ₁` separation are stated for every model of `KP` and for admissible sets".
- C01 (step 4 of the upper bound used an unlisted section) — repaired: the supremum form of `ω₁^a` is the new §3.1, and the needs line of §3.2 ends "§§1.4, 1.6, 2.2–2.3, 3.1".
- C02 (page of Jensen's `Δ(v)` and Claim) — repaired: lines 1000, 1016 and 1022 and the description say p. 25, which is where both stand.
- C03 (§5.4 for finite languages only) — repaired: "for a relational language with a computable presentation as in HigherRecursionTheory §9.1, possibly with infinitely many symbols".
- C04 (`IsSigma` over the pure language) — repaired: "`Suggested.lean` declares `IsSigma` over `FirstOrder.Language.set`, and states Layers 1–2 there, the case of the empty predicate".
- C05 (the collapse and `H(κ)` owned by TransitiveModelsAndAbsoluteness) — repaired: §1.6 opens "The Mostowski collapse is TransitiveModelsAndAbsoluteness §4.1", §0.2 takes `ZFSet.hereditarilyLT κ` from its §0.4, and both are in the needs lines, the supplier contracts and the scope section.
- N01 (a sentence narrating the Lean file) — repaired in the README (line 1337); the Lean file keeps the wording, N01 above.
- N02 (four declarations without docstrings) — repaired.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 admissible sets | `∅`; `V_{ω+1}`; `H(ℵ₁)`; pinned `set.pairing` is `∀ x y, ∃ z, x ∈ z ∧ y ∈ z` | `∅ ∉ ∅`; no `z ⊆ V_ω` has `ω ∈ z`; supplier §2.3 gives pairing, union, separation, collection for regular uncountable `κ` | true | none |
| §0.3 `ordinalOf` | `∅`, `{∅}`, `V_ω` | `sInf = 0`; `0.toZFSet ∈ {∅}`, `1.toZFSet = {∅} ∉ {∅}`, so `1`; `ω` | true | none |
| §0.4 predicate | `a = ∅`; `a ∈ A`; `V_ω`, `a ⊆ ω` | `P` empty gives `KP`; `P t` is `t ∈ a`, `Δ₀` with parameter; every instance meets finite sets | true | none |
| §1.1 `Σ` formulas | `IsSigma` constructors against README list | `Δ₀`, `⊓`, `⊔`, `allMem`, `exMem`, `ex`: six on each side; no unbounded `∀` | agree | none |
| §1.2 persistence | Check: `∀ y, y ∈ x ∨ y = x` at `x = 2` | in `3`: `y = 0, 1, 2` all pass; in `4`: `y = 3` fails | Check true, tests the class | none |
| §1.4 `Σ` recursion | `existsUnique_sigma_recursion`, `A = V_ω`; uniqueness over all `F : A → A` | graphs finite, in `V_ω`; two solutions agree by `∈`-induction on true membership | true | none |
| §1.5 reflection | Check `v = {{∅}}`, `φ = ∃ y, y ∈ v` | `a = {{∅}}` reflects (`y = {∅}`); `TC(a) = {∅, {∅}}`, `v ∉ TC(a)` | Check true | none |
| §1.6 truncation | Jensen Lemma 21 and note; route's `β*`; `isAdmissible_wfcCollapse` | source: `ZF⁻` proof, `KP` form stated; noncore ordinals have no least, so least `β*` is core; nonempty `N` gives `∅` in core | true; route is the roadmap's own | none |
| §2.2 admissible ordinals | `ω`, `ω + 1`, `ω·2`, regular `κ` | `L_ω[a] = V_ω`; not limit; `ω + ω` below `o(A)` by closure under `+`; witnesses bounded by regularity | true | none |
| §2.4 condensation | Check `X = {∅, {∅}, {{∅}}}`; `α = ω`; class of formulas | `|L_2| = 2`, `|L_3| = 4`, `|X| = 3`; route uses only `∃` over `Δ₀`; README gloss names the §1.1 class | true under both readings | C01, C02 |
| §3.2 least admissible | stand-in `omega1CK` vs supplier §2.4; step 4 | sup over computable well-orders of `ℕ` equals notation form by supplier §2.4; core ordinals are `x`-computable order types | true | none |
| §§3.3–3.4 | `IsSigma11` vs supplier §1.2; converse of supplier §6.1 | same normal form, character for character in meaning; supplier states the converse for `Π¹₁` matrix | agree | none |
| §4.3 calculus | pinned `castLE`; Check `(∀ x, x = x) → ∃ x, x = x` | `castLE` is `mapBound (Fin.castLE h)`, `realize_castLE` for every `m ≤ n`; derived via `all_elim`, `all_intro`, `all_vacuous`; false in empty structure | sound; Check true | none |
| §4.4 Karp | `Entails` at the pin; uncountable `L` | models in `Type (max u v)`, nonempty; countable `T` restricts to countable sublanguage | true | none |
| §4.5 internal calculus | Check on lifted antecedent; `mp`, `ax`, `all_intro`, `iInf_intro` cases of internal-to-external | unlifted rule derives `(∃ z, R z) → ∀ x, R x`; equal codes at one level interderivable closes each case | true | none |
| §5.2 completeness | `A = V_ω`, arbitrary `T`; Jensen Theorem 7 | finite index sets give finite trees, so first-order compactness; source assumes no definability | true | none |
| §5.3 compactness | Check `σ = ⋀_k ¬²ᵏ⊥` at `V_ω`; Check `S = ℕ ∖ O` | conjunct `k = 0` is `⊥`; code not in `V_ω`; only `s = ∅`; `O` `Σ` and not in `A`, so `S` not `Σ` | Checks true | none |
| §6.3 prescribed height | `A = V_ω`; steps 2, 5, 6 against Jensen's proof | `E ∉ A` since `A ∉ A`; `c ≤ β̲₀` against `β̲₀ < c`; `e < δ` in core forces `e = β̲` | true | none |
| §6.4 Sacks | `α = ω` excluded; `exists_omega1CKRel_eq` | `ω < ω₁ᶜᵏ ≤ ω₁^a`; `Σ` persistence core to `N` contradicts axiom for `ω < β < α` | true | none |
| §6.5 boundedness | `A = V_ω`; element rank vs relation rank | first-order compactness; `∃ x, β ≤ rank x` for all `β` below a limit equals relation rank `≥ β` | true | none |
| §7.1–7.3 Nadel | non-injective `κ`; `ω ∉ A`; `(ℚ, <)` | `E_0` definable from the set of relation extensions, arity read off tuple codes; `A = V_ω`, `M` finite; pinned `internalScottRank_eq_one_of_dlo` | true for every `κ` | none |
| §7.4 Scott sentence | Check with arities from non-hyperarithmetic `r`; `structCode ∈ A` | code set of symbols is in `A` by projection, arities by `Δ₁` separation; without `Δ₁` clause `r ∈ L_{ω₁ᶜᵏ}` | true; Check true | none |

Downstream use: Barwise compactness (§5.3, named by HigherRecursionTheory's scope), 6 clauses: countable admissible `A` → §0.2 and `Countable`; admissible language → §4.1; `T ⊆ L_A` → `code`, §4.1; `Σ` on `A` → §§1.1, 5.1; `A`-finite subtheories satisfiable → Tau Ceti `Theoryω.IsSatisfiable`; conclusion → same. Stated as `isSatisfiable_of_forall_mem`.

Downstream use: Sacks's theorem (§6.4, the Summary), 4 clauses: `ω < α` → Mathlib; countable → `Ordinal.card`; admissible → §§2.1–2.2; `α = ω₁^a` → `omega1CKRel`, HigherRecursionTheory §2.4 through §3.1. Stated as `exists_omega1CKRel_eq`.

Downstream use: condensation (§2.4, consumed by ConstructibleUniverse), 5 clauses: limit `α > ω` → Mathlib; `X ⊆ L_α` → §2.1; `≺_{Σ₁}` → open between two classes (C01); collapse → TransitiveModelsAndAbsoluteness §4.1; `L_β`, `β ≤ α` → §2.1. Not in the Lean file; statable (C02).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | TransitiveModelsAndAbsoluteness §0.4 | yes, main | yes | `hereditarilyLT`, transitivity, regular characterization, `β.toZFSet ∈ H_κ ↔ β < κ.ord` |
| §0.2 | TransitiveModelsAndAbsoluteness §2.3 | yes, main | yes | pairing, union, separation, collection for every relation, regular uncountable `κ` |
| §§1.6, 2.4 | TransitiveModelsAndAbsoluteness §4.1 | yes, main | yes | set-like well-founded `r`; transitive set range when the type is small; injective if extensional |
| §3.1 | HigherRecursionTheory §§1.2–1.3, 2.1–2.4 | yes, open head | yes | oracle joined to witness; halting trees; notations relative to `Y`; supremum form for `∅` only |
| §3.2 | HigherRecursionTheory §§1.2, 2.4, 3.2, 5.3, 6.3 | yes, open head | yes | §6.3: a nonempty `Σ¹₁` set of reals has `x` with `ω₁ˣ = ω₁ᶜᵏ` |
| §3.3 | HigherRecursionTheory §§2.2–2.3, 3.1–3.2, 5.1–5.2 | yes, open head | yes | c.e. `<*`; jump and join clauses; Kleene's theorem both ways |
| §3.4 | HigherRecursionTheory §§1.3, 2.4, 6.1 | yes, open head | yes | §6.1 states the converse for a `Π¹₁` matrix |
| §3.5 | HigherRecursionTheory §§2.1–3.2, 5.3, 6.1, 8.4 | yes, open head | yes | §8.4, Relativization, lists the relativized Gandy basis theorem as a target |
| §5.4 | HigherRecursionTheory §§4.2, 9.1, 9.3 | yes, open head | yes | presentation is `Primcodable` in its Lean file, so the symbol set is decidable |
| §6.5 | InfinitaryModelExistence §2.3 | yes, main | yes | countable fragment-elementary substructure |
| Checks of §§3.2, 3.3, 7.2–7.4, Layer 4 example | HigherRecursionTheory §§2.4, 2.6, 9.1, 9.4–9.6 | yes, open head | yes | `ε₀ < ω₁ᶜᵏ`; `O` not `Σ¹₁`; bound `ω₁ᶜᵏ + 1`; Harrison order attains it |

- Source locators checked against the text: 24, all agree. Jensen 18 (Chapter 0 p. 1; Chapter 1 p. 12, §1.2 p. 16, Lemma 21 and note pp. 16–17; Chapter 2 pp. 19, 20, Lemmas 1–3 pp. 21–22, Languages p. 22, Theorem 7 pp. 23–24, Corollary 8, basic axioms, name coding and Lemma 9 p. 24, Lemma 10 pp. 24–25, Lemma 11 pp. 24–26, `E`, `Δ(v)` and Claim p. 25); Marker 3 (Definition 9.37 with footnote p. 120, Corollary 11.9 p. 137, Theorem 11.17 p. 142); Montalbán 3 (Theorem VI.15, Theorem VI.22 p. 102, Corollary VI.23 p. 103).
- Library declarations opened at the pin: `BoundedFormulaInf.mapBound`, `castLE`, `realize_castLE` (`ModelTheory/Infinitary/Operations.lean`); `substBounds` (`Infinitary/Subst/Bounds.lean`); `Theoryω.IsSatisfiable`, `Theoryω.Entails` (`Infinitary/Satisfiability.lean`); `model_existence`, `model_existence_omitting` (`ModelExistence/ModelExistence.lean`); `orbitRank`, `internalScottRank`, `selfStabilizationOrdinal_le_internalScottRank` (`Scott/Rank.lean`); `bfEquiv_iff_exists_equiv_comp_eq`, `internalScottRank_lt_omega0` (`Scott/Finite.lean`); `IsTupleBFSystem.exists_equiv_comp_eq` (`BackAndForth/AllLevels.lean`); `set.pairing`, `set.foundation`, `set.separation`, `set.infinity` (`SetTheory/ZFC.lean`); Mathlib `exists_elementarySubstructure_card_eq` (`ModelTheory/Skolem.lean`).
- Cross-roadmap citations resolved: 11 rows above, 3 roadmaps (two on main, one at its open head).
- Automatic checks: all passed. Dependency check output: `depcheck: 48 roadmaps, 160 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` gives 41 `declaration uses sorry` warnings and nothing else; no `set_option`; nothing changed outside the folder.
- One-tactic probe: each of the 41 admitted proofs tried with `rfl`, `trivial`, `simp`, `infer_instance`, `simp_all`; none closes. The elaborated types of the Layer 6 and 7 headlines were compared with the README; no binder is lost (the instance `[L.IsRelational]` is absent only from `tupleCode`, which does not use it).
- The description's claims checked against the head: eight layers; 41 admitted targets; the list of proved declarations; the pins (Lean v4.37.0-rc1, Mathlib `9a422c5b4`, Tau Ceti `f98bd9c3c`); the Jensen, Marker and Montalbán page lists. All agree.

Overlap check: read HigherRecursionTheory, ConstructibleUniverse, FineStructureOfL (open), TransitiveModelsAndAbsoluteness, InfinitaryLogic, HanfNumbers (main), and InfinitaryModelExistence. The collapse and `H_κ`: owner TransitiveModelsAndAbsoluteness, cited here. `Def`, `L_α`, admissible ordinals, condensation, `set⁺`: owner AdmissibleSets, cited by ConstructibleUniverse and FineStructureOfL. The Lévy hierarchy and `Σ_n`-elementary maps: owner TransitiveModelsAndAbsoluteness; §1.2 here is persistence for the wider class of §1.1 and is not that statement (C01 for the notion in §2.4). Lightface pointclasses, notations, the effective Nadel bound: owner HigherRecursionTheory, cited here. Nothing shared with InfinitaryLogic or HanfNumbers, which name this material as outside their scope.

Source independence: 9 passages compared with 3 sources (Jensen: truncation route, proof objects, `A`-finiteness route, extraction of the axioms used, `ZF⁻`, the routes of §§6.3 and 6.4; Marker: the Check of §3.5; Montalbán: §7.4), none shared beyond what the mathematics forces; largest share Jensen, 29 of about 60 locators; contents compared with Jensen, Chapters 0–2: independent (its Chapter 2 is spread over Layers 4–6 with the roadmap's own coding and model-existence route, its Chapter 1 over Layers 0–1). Barwise's text and table of contents, and Marks's notes, could not be read.

Research link: Layers 4–6 are Barwise's completeness and compactness theorems and Jensen's solid-model lemma (Jensen 2012, Chapter 2), giving Sacks's theorem (Sacks 1976). Layer 7 is Nadel's bound (Nadel 1974), as stated by Marker (2013) and Montalbán (2025). Rests on the README's sources and the three texts read.

Scope: mainstream mathematics — mathematical logic. Headlines are in Barwise, Admissible Sets and Structures (Springer 1975) and Nadel, Ann. Math. Logic 7 (1974), both read in Marker's bibliography; Jensen's manuscript carries a World Scientific book head; Sacks, Adv. Math. 20 (1976), from the README alone. No cited author is the pull request's author.

## Not verifiable

- Barwise, *Admissible Sets and Structures*: every locator (19 sections); the publisher's open page returned no text.
- Marks, *Effective descriptive set theory*: Definition 5.1, Lemma 5.2, Corollary 5.3, Exercises 5.4 and 5.7–5.8, Theorems 5.9 and 5.11; four addresses on the author's page returned nothing.
- Devlin, *Constructibility*, Chapter II, §5: not open; the README's own description says it was not checked either.
- Nadel 1974 and Sacks 1976: not read; cited for attribution, the proofs here are from Jensen and Marker.
- Jensen's published chapter was not compared with the manuscript the README cites by page.

## Source issues

- **Misprint** in Jensen, *Subcomplete Forcing and L-Forcing* (manuscript of 2012-07-21) at Chapter 2, proof of Lemma 10, p. 25: the source says the axioms "`β` is not admissible in `å`" range over all `β < α`; it should be `ω < β < α`, as the end of the same proof uses; affects nothing.
- **Misprint** in Jensen, *Subcomplete Forcing and L-Forcing* (manuscript of 2012-07-21) at Chapter 1, proof of Lemma 21, p. 16: the source says the model is a `ZFC⁻` model; it should be a `ZF⁻` model, as in the statement of the lemma; affects nothing.
- **Misprint** in Jensen, *Subcomplete Forcing and L-Forcing* (manuscript of 2012-07-21) at Chapter 2, definition of the formulas, p. 20: the source says the infinitary conjunctions and disjunctions are in `I`; it should be in the set `X` being defined; affects nothing.
- **Error** in Marker, *Lectures on Infinitary Model Theory* (Fall 2013) at footnote 12 to Definition 9.37, p. 120: the source says a countable ordinal is admissible exactly when it is some `ω₁^x`; it should exclude `ω`, since `L_ω` satisfies `KP` and `ω` is no `ω₁^x`; affects nothing.

## For the human reviewers

- **Licence.** Jensen's manuscript, the source of 29 locators, is hosted under another person's account at the University of Bonn (the URL in the README's References). It was read from a copy fetched earlier; whether that page is a legal place is yours to decide.
- **Not tested.** Barwise's book, the second most cited source (19 section locators), could not be read: its sections and its table of contents were not compared with the roadmap.
