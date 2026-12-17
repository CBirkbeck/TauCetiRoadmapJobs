# Review of AdmissibleSets (pull request #6756 at 1286ef8)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The Summary's Nadel sentence drops the admissible-coding hypothesis that the Check of §7.4 shows to be necessary. Three headline results can be stated at the pins but `Suggested.lean` omits or narrows them: admissible boundedness, the Mostowski collapse, and `Σ` collection and `Δ₁` separation for models of `KP`. No false theorem was found in the layers, and the Jensen, Marks, Marker and Montalbán locators check out except for one page number. There are four small corrections and two format notes, none blocking. Two points are left for the human reviewers: the host of Jensen's manuscript, and Barwise's book, which could not be read.

## R01 (P2) — The Summary's statement of the Scott-sentence result omits the admissible coding, and the Check of §7.4 refutes it as written

The Summary (README line 28) says that when `ω ∈ A`, the language is countable and the rank is below `o(A)`, "its Scott sentence is in `L_A`". A reader who stops at the Summary takes away a statement that the README itself shows to be false.

The second Check of §7.4 (line 1148) is the counterexample. Take `M = ℕ` with empty relations `R_n` whose arities follow a non-hyperarithmetic real, and code `R_n` by `n`. This coding is injective with codes in `L_{ω₁ᶜᵏ}`, `structCode κ e ∈ L_{ω₁ᶜᵏ}`, `ω ∈ A`, the language is countable and the rank is small, yet no Scott sentence has its code in `A`. §4.2 defines the fragment for every coding and every transitive `A`, so "`L_A`" does not carry the hypothesis by itself. The sentence also says "its Scott sentence", whereas §7.4 (line 1118) explains that `TauCeti.scottSentence M` need not have its code in `A` and the target is existential.

The smallest change is to make the Summary say what §7.4 proves: "when `ω ∈ A`, the language is countable with an admissible coding on `A`, and the rank is below `o(A)`, `M` has a Scott sentence in `L_A`".

## R02 (P2) — Admissible boundedness, the Mostowski collapse and the `KP`-model form of `Σ` collection can be stated at the pins, but `Suggested.lean` omits or narrows them

The Summary lists the Mostowski collapse (§1.6), admissible boundedness (§6.5) and "`Σ` reflection and `Σ` recursion in `KP`" among the headline theorems. The acceptance test has no statement of the first two. It states `Σ` collection and `Δ₁` separation (§1.3) only for admissible sets (`exists_sigma_collection`, `exists_deltaOne_separation`), although the README states them "in every model of `KP⁺`" and says truncation needs that form. The module docstring lists all three under "Not prototyped" and names no carrier that is missing. So an implementer who closes every `sorry` has proved neither boundedness nor the collapse, and has proved the Layer 1 results only in the transitive case.

All three can be stated with what the file already declares. I appended the following to a copy of the file and it elaborates, with `sorry` the only warning. The analogous statements for the collapse (a unique `c : X → ZFSet.{0}` with `z ∈ c x ↔ ∃ y, r y x ∧ c y = z` for `[Small.{0} X]`, `r` well-founded and extensional) and for `Σ` collection in a structure `M` with `M ⊨ KP.theory` and an `IsSigma` formula elaborate as well.

```lean
theorem exists_illFounded_model {L : FirstOrder.Language.{u, v}} {A : ZFSet.{0}}
    (hA : IsAdmissible A) [Countable A] {κ : SymbolCoding L} (hL : IsAdmissibleLanguage A κ)
    (R : L.Relations 2) {T : L.Theoryω} (hTA : ∀ σ ∈ T, code κ σ ∈ A)
    (hT : IsSigmaOnSet A (code κ '' T))
    (h : ∀ β < ordinalOf A, ∃ (N : Type) (_ : L.Structure N)
        (hwf : WellFounded fun x y : N => Structure.RelMap R ![x, y]),
        T.Model N ∧ ∃ x, β ≤ (hwf.apply x).rank) :
    ∃ (N : Type) (_ : L.Structure N), Nonempty N ∧ T.Model N ∧
      ¬ WellFounded fun x y : N => Structure.RelMap R ![x, y] := by
  sorry
```

The repair is to state the three in `Suggested.lean` (the names are the author's to choose). If one of them is to stay out, the docstring should say which carrier it lacks. The relativized results of §3.4 are a different case: they need `set⁺` and `L_α[a]`, which the docstring does name.

## C01 — Step 4 of §3.1 uses the supremum form of `ω₁^x`, which is the first bullet of §3.4, and §3.4 lists §3.1 among its needs

Step 4 of the upper bound (line 422) concludes `o(W) ≤ ω₁^x` because every ordinal of the core is the order type of an `x`-computable well-order. HigherRecursionTheory §2.4 defines `ω₁^Y` by notations and proves the supremum form only for the empty oracle, as §3.4 itself says (line 484). The relativized form is the first bullet of §3.4. The needs line of §3.1 does not list it, and the needs line of §3.4 lists §§3.1–3.3, so listing it as it stands would make a loop.

That bullet does not depend on §3.1. Either move it (with Kleene normal form relative to `a`) into a section before §3.1, or add "§3.4, first bullet" to the needs of §3.1 and say in §3.4 that only its third bullet needs §§3.1–3.3.

## C02 — Jensen's `Δ(v)` and his Claim are on printed page 25, not 26

In §6.3, steps 4 and 5 (lines 957 and 963) cite "Jensen's `Δ(v)` (p. 26)" and "Jensen's Claim, p. 26". In the manuscript of 2012-07-21, the definition of `Δ(v)` and the Claim with its proof both stand on the page whose running head is "Barwise Theory 25". Page 26 holds only the last two lines of the proof of Lemma 11. The pull-request description repeats the locator ("`Δ(v)` and the Claim on p. 26"). Write p. 25 in all three places. The range "pp. 24–26" for the lemma as a whole is right.

## C03 — §5.4 claims to recover HigherRecursionTheory §9.3 but states its targets only for a finite relational language

§5.4 opens with "Prove that §5.3 at `A = L_{ω₁ᶜᵏ}` … gives HigherRecursionTheory §9.3" (line 816). Its targets are then stated "for a computable coding of a finite relational language" (line 821). HigherRecursionTheory §9.3 is stated for the languages of its §9.1, relational with a computable presentation, which may have infinitely many symbols. So the cross-check covers a special case of the section it names.

Either say so ("gives HigherRecursionTheory §9.3 for finite relational languages"), or state the targets for a computable presentation. In that case the coding of the `n`-th symbol by `n` is admissible on `L_{ω₁ᶜᵏ}`, because a computable arity map is `Δ₁` there.

## C04 — The README describes `IsSigma` and the Layer 1–2 statements over `set⁺`, while `Suggested.lean` declares them over the pure language

§1.1 (line 197) defines `IsSigma` as the closure of the `Δ₀` formulas of `set⁺`, and the Conventions say Layers 0–2 are stated for `set⁺`. The Lean `IsSigma` is an inductive predicate on `Language.set.BoundedFormula`, and `definableSubsets` and `constructible` have no predicate. The module docstring says this; the README does not. A reader matching the code-font name to the declaration finds a narrower object. One clause in §1.1 or the Conventions would settle it, for example "`Suggested.lean` declares the case of the empty predicate".

## N01 — One sentence of the supplier contracts narrates the state of the Lean file

"The prototype carries stand-ins … HigherRecursionTheory's declarations replace them" (line 1261) describes a stage of the work. A timeless form is "`Suggested.lean` defines `omega1CKRel`, `omega1CK`, `IsSigma11`, `IsDelta11` with these meanings, since it cannot import HigherRecursionTheory".

## N02 — Four helper declarations have no docstring

`natCode_zero`, `natCode_injective`, `mem_of_pair_mem_left` and `mem_of_pair_mem_right` have no docstring.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 admissible sets | `A = ∅`; `V_{ω+1}`; `V_ω` | `∅`: transitive, every axiom universal or with false antecedent, `∅ ∉ ∅`. `{ω}` has rank `ω+1`, not in `V_{ω+1}`. | true | none |
| §0.3 `ordinalOf` | `∅`, `{∅}`, transitive `A` | `sInf{α ∣ α ∉ ∅} = 0`; `{∅}`: `0 ∈`, `1 ∉`, value `1`; iff proved both ways by transitivity | true | none |
| §1.1 `Σ` formulas | `φ^(a)` for `a ⊆ b` | bounded witness in `a` is a witness in `b`; holds in any structure | true | C04 (generality) |
| §1.2 persistence | `∀ y, y ∈ x ∨ y = x` at `x = 2` in `3` and `4` | in `3`: `0,1 ∈ 2`, `2 = 2`, true; in `4`: `y = 3` fails | Check true | none |
| §1.3 reflection, collection, `Δ₁` separation | `V_ω`; a model with ill-founded ordinals | only the bounded-`∀` step uses collection; separation by `φ^(a)` is `Δ₀` | true | R02 (Lean form) |
| §1.5 transitive reflection | `φ = ∃ y, y ∈ v`, `v = {{∅}}` | `a = {{∅}}` reflects; `TC(a) = {∅, {∅}}`; `v ∉ TC(a)` | Check true | none |
| §1.6 collapse and truncation | `(ℕ, <)`; empty relation on `ℕ`; ill-founded `N` | collapse `ω`; constant `∅`; least `β*` is a core ordinal, since a non-core ordinal bounds all core ranks | true; Jensen L. 21 and note, pp. 16–17, agree | R02 (collapse absent in Lean) |
| §3.1 `ω₁ᶜᵏ` least admissible | `α = ω` excluded; `A` with `ω ∈ A` | lower bound from ranks of computable well-orders; upper from Gandy basis `x` with `ω₁^x = ω₁ᶜᵏ` | true; Marks 5.2, 5.3, 5.7–5.9 at pp. 44–45 | C01 |
| §3.2 `HYP` | `X = ∅`; `∅^(ω)`; `O` | `natSet ∅ = ∅ ∈ L`; `O ∈ L` would make `O` `Δ¹₁`, against HRT §2.6 | true | none |
| §4.1 codes | `indicatorConj n`; `A` countable | all have code of `⋀{⊤, ⊥}`; injective map of symbols into `A` | true; Jensen p. 22, Cor. 8 p. 24 give `Δ₁` languages | none |
| §4.4 Karp completeness | first-order `T`; uncountable `T` excluded | `Entails` quantifies over nonempty models in `Type (max u v)`; model existence returns any universe | true | none |
| §5.1 `IsSigmaOnSet` | `S ⊄ A` | only `S ∩ A` is constrained, as README line 786 says | true | none |
| §5.3 compactness | `A = V_ω`, `T = {σ}`, `σ = ⋀ₖ ¬²ᵏ⊥`; `S = ℕ ∖ O` | code of `σ` infinite, not in `V_ω`; `S` `Σ` would put `O ∈ L_{ω₁ᶜᵏ}` | Checks true; Lean `hfin` equivalent to README form | none |
| §6.3 solid models | `A = V_ω`; step 5 with `e ∉ s`; step 6 | core height `ω`; `c ≤ β̲₀` against `β̲₀ < c`; `e < δ` forces `e = β̲` against `β̲ < e` | true; Jensen L. 11 pp. 24–26 | C02 |
| §6.4 Sacks | `α = ω`; `α = ω₁ᶜᵏ` | `ω` admissible, below every `ω₁^a`; `a = ∅` works | true; Jensen L. 10 pp. 24–25 | none |
| §6.5 boundedness | `A = V_ω`; rank of `≺^{M̲}` in `N` | c.e. first-order `T`: ordinary compactness; rank a core ordinal `≥` every `β ∈ A`, against §6.3 | true | R02 (absent in Lean) |
| §7.3 Nadel's bound | `(ℚ, <)`; finite `M`, `A = V_ω`; non-injective `κ` | `orbitRank = 0`, rank `1`; rank `< ω ≤ ω + 1`; `E_0` still `Δ₀` in `structCode` | true | none |
| §7.4 Scott sentences | `H(ω₁)`; empty `R_n` with arities from non-HYP `r` | `o = ω₁` covers all countable `M`; arity-1 occurrences `Δ₁` in the code give `r ∈ L_{ω₁ᶜᵏ}` | true; Montalbán VI.15, Marker 11.17 p. 142 | R01 (Summary) |
| §5.4 Barwise–Kreisel | finite language vs computable presentation | HRT §9.1 allows infinitely many symbols; README targets finite | special case | C03 |

Cross-roadmap citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | HigherRecursionTheory §§1.2, 2.1, 2.4, 3.2, 5.3 | yes | yes | `ω₁^Y` by notations, as the README says |
| 3.1 | HigherRecursionTheory §1.2 | yes | yes | `Δ¹₁` pointsets |
| 3.1 | HigherRecursionTheory §2.4 | yes | partly | supremum form only for `Y = ∅`; see C01 |
| 3.1 | HigherRecursionTheory §3.2 | yes | yes | `∅^(ω)` |
| 3.1 | HigherRecursionTheory §5.3 | yes | yes | relativization |
| 3.1 | HigherRecursionTheory §6.3 | yes | yes | member `x` with `ω₁ˣ = ω₁ᶜᵏ` of a nonempty `Σ¹₁` set |
| 3.2 | HigherRecursionTheory §2.2 | yes | yes | `<*` c.e., uniformly |
| 3.2 | HigherRecursionTheory §2.3 | yes | yes | effective transfinite recursion |
| 3.2 | HigherRecursionTheory §§3.1–3.2 | yes | yes | jump and join clauses |
| 3.2 | HigherRecursionTheory §§5.1–5.2 | yes | yes | Kleene's theorem |
| 3.2 | HigherRecursionTheory §2.6 | yes | yes | `O` not `Σ¹₁` (Check) |
| 3.3 | HigherRecursionTheory §1.3 | yes | yes | normal form by trees |
| 3.3 | HigherRecursionTheory §2.4 | yes | yes | ranks of computable trees, empty oracle |
| 3.3 | HigherRecursionTheory §6.1 | yes | yes | converse with `Π¹₁` matrix is stated there |
| 3.4 | HigherRecursionTheory §§1.2–1.3, 2.1–2.4, 3.1–3.2, 5.3, 6.1 | yes | yes | relativized as the README describes |
| 3.4 | HigherRecursionTheory §8.4 | yes | yes | paragraph *Relativization* has the Gandy basis theorem relative to `p` |
| 4.5 Examples | HigherRecursionTheory §9.1 | yes | yes | computable infinitary formulas |
| 5.4 | HigherRecursionTheory §4.2 | yes | yes | `Σ¹₁` bounding, number and set forms |
| 5.4 | HigherRecursionTheory §§9.1, 9.3 | yes | yes | wider language class there; see C03 |
| 6.5 | InfinitaryModelExistence §2.3 | yes (main) | yes | countable `A`-elementary substructure, countably many function symbols |
| 7.2 | HigherRecursionTheory §9.5 | yes | yes | fixed `x`, partner for each `β` |
| 7.3 | HigherRecursionTheory §§9.4–9.5 | yes | yes | bound and its sharpness |
| 7.4 | HigherRecursionTheory §9.6 | yes | yes | rank conventions |

- Source locators checked against the text: 27 (Jensen 16, Marks 5, Marker 3, Montalbán 3); 25 agree, 2 in one passage are off by a page (C02).
- Library declarations opened at the pin: `Theoryω.IsSatisfiable` and `Theoryω.Entails` (`TauCeti/ModelTheory/Infinitary/Satisfiability.lean`), `ConsistencyProperty.model_existence`, `model_existence_omitting` (`TauCeti/ModelTheory/ModelExistence/ModelExistence.lean`), `set.separation` (`TauCeti/ModelTheory/SetTheory/ZFC.lean`), `orbitStable`, `orbitRank`, `internalScottRank` (`TauCeti/ModelTheory/Scott/Rank.lean`), `bfEquiv_iff_exists_equiv_comp_eq`, `internalScottRank_lt_omega0` (`TauCeti/ModelTheory/Scott/Finite.lean`).
- Cross-roadmap citations resolved: 23 rows above, all found; HigherRecursionTheory read at the head of its open pull request, InfinitaryModelExistence on main.
- Duplication by object: no Mostowski collapse, `KP`, constructible hierarchy or infinitary Hilbert calculus in the pinned Mathlib or Tau Ceti, nor in another roadmap.
- Automatic checks: all passed. Dependency check output: `depcheck: 40 roadmaps, 149 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 37 `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried data. Elaborated types of all declarations compared with the README: `structCode` does not keep `[L.IsRelational]`, which its body does not need; the three Layer 7 theorems keep it.
- Padding probe: none of the 37 admitted theorems is a one-tactic statement. The proved Check declarations (`exhaustiveCoding_surjective`, `code_indicatorConj`, `collapse_name_badA`, `code_iInfAlong_unit_ne`) are labelled as Checks in their docstrings.
- Downstream use: Barwise compactness, 6 clauses: countable admissible `A` → §0.2; admissible language → §4.1; `T ⊆ L_A` → §4.2; `Σ` on `A` → §5.1; subtheories in `A` → `hfin` of `isSatisfiable_of_forall_mem`; model → Tau Ceti `Theoryω.IsSatisfiable`.
- Downstream use: solid models of prescribed height, 6 clauses: `EpsLang A` → §6.2; membership diagram → §6.2; `ZF⁻` → §6.2; `Σ` theory with a model → §5.1 and Tau Ceti; core and its ordinals → §§6.1, 0.3; model → `exists_model_ordinalOf_wfcCollapse`.
- Downstream use: Nadel's bound, 4 clauses: structure code in `A` → §7.1; back-and-forth levels → Tau Ceti `TauCeti.BFEquiv`; rank → `TauCeti.internalScottRank`; bound → §7.3 and `internalScottRank_le_ordinalOf`.

Overlap check: read HigherRecursionTheory, InfinitaryModelExistence, HanfNumbers, CountableStructureSpaces, CountableModelCounting, ComputabilityTheory, Forcing. `ω₁ᶜᵏ`, `O`, `HYP`, the lightface pointclasses and the effective Nadel bound are HigherRecursionTheory's; fragments, model existence and interpolation are InfinitaryModelExistence's; each of these roadmaps names admissible sets, the Hilbert calculus, Barwise compactness and Nadel's bound as outside its scope. Nothing has two owners.

Source independence: 9 passages compared with 4 sources (Jensen: `ZF⁻`, the proofs of Lemma 21, Lemmas 1 and 2, Theorem 7, Lemmas 10 and 11; Marks: Theorem 5.9; Marker: footnote to 9.37; Montalbán: VI.23), none shared beyond what the mathematics forces; largest share Jensen, 29 of about 60 locators; contents compared with Jensen, Chapters 0–2: independent (Layers 4–6 split and reorder his Chapter 2 and draw truncation from his Chapter 1). Barwise's text and table of contents could not be read.

Research link: Layers 4–6 are Barwise's completeness and compactness theorems and Jensen's solid-model lemma (Jensen 2012, Chapter 2), which give Sacks's theorem (Sacks 1976). Layer 7 is Nadel's bound (Nadel 1974), in the forms stated by Marker (2013) and Montalbán (2025). Rests on the README's sources and the texts read.

## Not verifiable

- Barwise, *Admissible Sets and Structures*: every locator (§§I.2, I.4, I.6–I.8, II.1–II.3, II.6, II.8, III.1, III.4, III.5, V.3, VII.3, VII.7). The Project Euclid copy returns a bot-block page and not the text. This covers the Barwise locators of the sampled §§0.2, 0.3, 1.1–1.3, 1.6, 4.1, 4.4 and 6.5; their mathematics was checked directly.
- Nadel 1974 and Sacks 1976 were not read; the README cites them for attribution only and takes the proofs from Jensen and from its own routes.

## Source issues

- **Misprint** in Jensen, *Subcomplete Forcing and L-Forcing* (manuscript of 2012-07-21) at Chapter 2, proof of Lemma 10, p. 25: the source says the axioms "`β` is not admissible in `å`" range over all `β < α`; it should be `ω < β < α`, as the end of the same proof uses; affects nothing.
- **Misprint** in Jensen, *Subcomplete Forcing and L-Forcing* (manuscript of 2012-07-21) at Chapter 1, proof of Lemma 21, p. 16: the source says the model is a `ZFC⁻` model; it should be a `ZF⁻` model, as in the statement of the lemma; affects nothing.
- **Error** in Marker, *Lectures on Infinitary Model Theory* (Fall 2013) at footnote 12 to Definition 9.37, p. 120: the source says a countable ordinal is admissible exactly when it is some `ω₁^x`; it should exclude `ω`, since `L_ω` satisfies `KP` and `ω` is no `ω₁^x`; affects nothing.

## For the human reviewers

- **Licence.** Jensen's manuscript is read from a page under another person's account at the University of Bonn that hosts Jensen's papers (the URL in the README's References). Whether that is Jensen's own page is yours to decide.
- **Not tested.** Barwise's book, the second most cited source (19 section locators), could not be read: its sections and its table of contents were not compared with the roadmap.
- **Scope.** Marks, Marker and Montalbán are lecture notes or a book draft, and Jensen is cited from a manuscript. The refereed sources are Barwise 1975, Nadel 1974 and Sacks 1976, none of which was read here.
