# Review of AdmissibleSets (pull request #6756 at 1286ef8)

**Verdict:** needs changes

**Summary.** Changes are still needed: the files are as the previous review read them, so both earlier findings stand. The Summary's Scott-sentence clause omits the admissible coding that the Check of §7.4 shows to be necessary, and `Suggested.lean` still omits admissible boundedness and states `Σ` collection and `Δ₁` separation only for transitive models, although both can be stated at the pins. The rewritten title and description agree with the head except for one page number. There are five small corrections and two format notes, none blocking; one of the corrections is new, because main has since gained TransitiveModelsAndAbsoluteness, which owns the Mostowski collapse and `H_κ`. Two points are left for the human reviewers.

## R01 (P2) — The Summary's statement of the Scott-sentence result omits the admissible coding, and the Check of §7.4 refutes it as written

The Summary (README line 28) says that when `ω ∈ A`, the language is countable and the rank is below `o(A)`, "its Scott sentence is in `L_A`". A reader who stops at the Summary takes away a statement the README itself refutes.

The second Check of §7.4 (line 1148) is the counterexample: `M = ℕ` with empty relations `R_n` whose arities follow a non-hyperarithmetic real, `R_n` coded by `n`. Then `structCode κ e ∈ L_{ω₁ᶜᵏ}`, `ω ∈ A`, the language is countable and the rank is small, yet no Scott sentence has its code in `A`. The clause also says "its Scott sentence", whereas §7.4 (line 1118) explains that `TauCeti.scottSentence M` need not have its code in `A` and the target is existential. The pull request's description already states the result correctly ("for a countable relational language admissible on `A` and `ω ∈ A`"); the README's Summary does not.

The smallest change: "when `ω ∈ A`, the language is countable with an admissible coding on `A`, and the rank is below `o(A)`, `M` has a Scott sentence in `L_A`".

## R02 (P2) — Admissible boundedness and the `KP`-model form of `Σ` collection can be stated at the pins, but `Suggested.lean` omits or narrows them

The Summary lists admissible boundedness (§6.5) and "`Σ` reflection and `Σ` recursion in `KP`" among the headline theorems. `Suggested.lean` has no statement of boundedness, and states `Σ` collection and `Δ₁` separation (§1.3) only for admissible sets (`exists_sigma_collection`, `exists_deltaOne_separation`), although the README states them "in every model of `KP⁺`" and truncation needs that form. The module docstring lists both under "Not prototyped" and names no missing carrier, so an implementer who closes every `sorry` has proved neither boundedness nor the Layer 1 results outside the transitive case.

Both can be stated with what the file declares. Appended to a copy of the file, the following two statements elaborate; the copy gives 39 `declaration uses sorry` warnings (the file's 37 and these two) and nothing else.

```lean
theorem probe_boundedness {L : FirstOrder.Language.{u, v}} {A : ZFSet.{0}}
    (hA : IsAdmissible A) [Countable A] {κ : SymbolCoding L} (hL : IsAdmissibleLanguage A κ)
    (R : L.Relations 2) {T : L.Theoryω} (hTA : ∀ σ ∈ T, code κ σ ∈ A)
    (hT : IsSigmaOnSet A (code κ '' T))
    (h : ∀ β < ordinalOf A, ∃ (N : Type) (_ : L.Structure N)
        (hwf : WellFounded fun x y : N => Structure.RelMap R ![x, y]),
        T.Model N ∧ ∃ x, β ≤ (hwf.apply x).rank) :
    ∃ (N : Type) (_ : L.Structure N), Nonempty N ∧ T.Model N ∧
      ¬ WellFounded fun x y : N => Structure.RelMap R ![x, y] := by
  sorry

theorem probe_sigma_collection_model {N : Type} [Language.set.Structure N] [Nonempty N]
    (hN : N ⊨ KP.theory) {p : ℕ} {φ : Language.set.Formula (Fin 2 ⊕ Fin p)} (hφ : IsSigma φ)
    (w : Fin p → N) (u : N)
    (h : ∀ x : N, Structure.RelMap mem ![x, u] → ∃ y, φ.Realize (Sum.elim ![x, y] w)) :
    ∃ v : N, ∀ x : N, Structure.RelMap mem ![x, u] →
      ∃ y : N, Structure.RelMap mem ![y, v] ∧ φ.Realize (Sum.elim ![x, y] w) := by
  sorry
```

The repair is to state the two in `Suggested.lean` (names are the author's), or to say in the docstring which carrier each lacks. The previous review also asked for the Mostowski collapse here; that part is withdrawn, because the collapse now has an owner on main (C05) and is cited, not stated.

## C01 — Step 4 of §3.1 uses the supremum form of `ω₁^x`, which is the first bullet of §3.4, and §3.4 lists §3.1 among its needs

Step 4 of the upper bound (line 423) concludes `o(W) ≤ ω₁^x` because every core ordinal is the order type of an `x`-computable well-order. HigherRecursionTheory §2.4 proves the supremum form only for the empty oracle, as the supplier contracts here say (line 1259); the relativized form is the first bullet of §3.4, which the needs line of §3.1 does not list, while §3.4 lists §§3.1–3.3.

That bullet does not depend on §3.1. Either move it (with Kleene normal form relative to `a`) before §3.1, or add "§3.4, first bullet" to the needs of §3.1 and say in §3.4 that only its third bullet needs §§3.1–3.3.

## C02 — Jensen's `Δ(v)` and his Claim are on printed page 25, not 26

Steps 4 and 5 of §6.3 (lines 957 and 963) cite "Jensen's `Δ(v)` (p. 26)" and the Claim on "p. 26". In the manuscript of 2012-07-21 both stand on the page whose running head is "Barwise Theory 25"; page 26 holds only the last two lines of the proof of Lemma 11. The rewritten description repeats the locator: "`Δ(v)` and the Claim on p. 26". Write p. 25 in all three places; "pp. 24–26" for the lemma as a whole is right.

## C03 — §5.4 claims to recover HigherRecursionTheory §9.3 but states its targets only for a finite relational language

§5.4 opens "Prove that §5.3 at `A = L_{ω₁ᶜᵏ}` … gives HigherRecursionTheory §9.3" (line 816), and then states its targets "for a computable coding of a finite relational language" (line 821). HigherRecursionTheory §9.3 is stated for the relational languages with a computable presentation of its §9.1, which may have infinitely many symbols. Either say "gives HigherRecursionTheory §9.3 for finite relational languages", or state the targets for a computable presentation (coding the `n`-th symbol by `n` is admissible on `L_{ω₁ᶜᵏ}`, a computable arity map being `Δ₁` there).

## C04 — The README describes `IsSigma` and the Layer 1–2 statements over `set⁺`, while `Suggested.lean` declares them over the pure language

§1.1 (line 197) defines `IsSigma` as the closure of the `Δ₀` formulas of `set⁺`; the Lean `IsSigma` is an inductive predicate on `Language.set.BoundedFormula`, and `definableSubsets` and `constructible` take no predicate. The module docstring says so; the README does not. One clause in §1.1 or the Conventions settles it, for example "`Suggested.lean` declares the case of the empty predicate".

## C05 — The Mostowski collapse of §1.6 and the sets `H(κ)` of §0.2 are now owned by TransitiveModelsAndAbsoluteness on main

Since the previous review, main has gained TransitiveModelsAndAbsoluteness. Its §4.1 defines the collapsing map of a set-like well-founded relation on a type of any universe into `ZFSet.{u}`, with the membership law, uniqueness, injectivity for extensional relations and the transitive range; its scope section says the first bullet of §1.6 here is the case `u = 0` and that the more general statement is the one owned. Its §0.4 defines `H_κ` (`ZFSet.hereditarilyLT κ`), transitive and inside `V_κ`, and its §2.3 proves collection in `H_κ` for regular uncountable `κ`. §1.6 (line 292) and §0.2 (line 133) here state the collapse and define `H(κ)` again, and the description's "the Mostowski collapse, which neither Mathlib nor Tau Ceti has" no longer tells a reader who plans it.

A roadmap on main is the earlier owner. In §1.6, replace the first bullet by a citation ("the collapse of TransitiveModelsAndAbsoluteness §4.1 at `u = 0`") and keep the well-founded core and truncation, which are this roadmap's; in §0.2, take `H_κ` from TransitiveModelsAndAbsoluteness §0.4 and keep "`H(κ)` is admissible" and `o(H(κ)) = κ` as this roadmap's statements. Add both to the needs lines, a `### From TransitiveModelsAndAbsoluteness` entry to the supplier contracts, and drop "the Mostowski collapse" from the Summary's headline list and from the ownership paragraph (line 1173). This is raised as a correction only because an incremental re-review does not raise untouched text as a finding; it should be settled before the roadmap merges, since two roadmaps then plan the same map.

## N01 — One sentence of the supplier contracts narrates the state of the Lean file

"The prototype carries stand-ins … HigherRecursionTheory's declarations replace them" (line 1261) describes a stage of the work. A timeless form: "`Suggested.lean` defines `omega1CKRel`, `omega1CK`, `IsSigma11`, `IsDelta11` with these meanings, since it cannot import HigherRecursionTheory".

## N02 — Four helper declarations have no docstring

`natCode_zero`, `natCode_injective`, `mem_of_pair_mem_left` and `mem_of_pair_mem_right`.

## Previous findings

- R01 — not repaired: README line 28 still reads "when `ω ∈ A`, the language is countable and the rank is below `o(A)`, its Scott sentence is in `L_A`". The description states it correctly; the file does not. Raised again as R01.
- R02 — not repaired: the module docstring still lists "admissible boundedness (§6.5)" and "Layer 1 is stated for admissible sets" under "Not prototyped" with no missing carrier. Raised again as R02, without the collapse (C05).
- C01 — not repaired: needs line of §3.1 unchanged. Raised again as C01.
- C02 — not repaired: lines 957 and 963 and the rewritten description still say p. 26. Raised again as C02.
- C03 — not repaired: line 821 unchanged. Raised again as C03.
- C04 — not repaired: line 197 unchanged. Raised again as C04.
- N01 — not repaired: line 1261 unchanged. Raised again as N01.
- N02 — not repaired: the four declarations have no docstring. Raised again as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary, Scott sentence in `L_A` (§7.4) | `A = L_{ω₁ᶜᵏ}`, `M = ℕ`, empty `R_n` with arities from non-hyperarithmetic `r`, `R_n ↦ n` | hypotheses of the Summary clause all hold (`structCode = (ω, {(n, ∅)})`); arity-1 occurrences `Δ₁` in any code give `r ∈ L_{ω₁ᶜᵏ}`: false | Summary clause false; §7.4 target true | R01 |
| §6.5 boundedness | `A = V_ω`, first-order c.e. `T`; rank of `≺^{M̲}` in `N` | ordinary compactness gives the ill-founded model; rank a core ordinal `≥` every `β ∈ A`, against §6.3 | true; statable: probe elaborates | R02 |
| §1.3 `Σ` collection in a model of `KP` | `V_ω`; ill-founded `N` | only bounded-`∀` step uses `Δ₀` collection; probe over `N ⊨ KP.theory` with `IsSigma φ` elaborates | true; Lean has transitive case only | R02 |
| §1.6 collapse | `(ℕ, <)`; empty relation on `ℕ`; main's §4.1 at `u = 0`, `X` small | collapse `ω`; constant `∅`; `Small.{0} X` gives `Small.{0} {y // r y x}`, so main's hypothesis holds and the laws coincide | true; same object as main's | C05 |
| §0.2 `H(κ)` | `κ = ℵ₁`; main's `x ∈ H_κ ↔ card (TC x) < κ` vs here "card `x < κ` hereditarily" | agree for regular `κ` (main's §0.4 states that characterization for regular `κ`) | true; same object | C05 |
| description, Layer 7 clause | same instance as R01 | description names the admissible coding; excluded instance has no admissible coding | description true | none |

The rows for the statements this round did not touch stand as in the previous review, of `1286ef8`. No changed section cites another roadmap, so the citation table of that review stands as well.

- The description's claims checked against the head: 8 layers (0–7); 37 `sorry` warnings (elaborated: 37, nothing else); the proved declarations it lists are proved in the file (`castLE` Check, `InternalDerives.mem`, the four Checks); `internalDerives_replaceConstants` is declared; "Not prototyped" list agrees with the module docstring; Jensen page list agrees with the README except p. 26 (C02). Not checked: the count of 26 unresolved references and the supplier's commit, which need the supplier's checkout.
- Library and roadmap texts opened this round: TransitiveModelsAndAbsoluteness on main, §§0.4, 2.3, 4.1 and its scope section, and its `Suggested.lean` (`collapse`, `mem_collapse`, in its own namespace, so no name clash); ConstructibleUniverse at its open head (cites this roadmap's §§0.1–0.2, 1.2, 1.4, 1.6, 2.1–2.4 as a consumer); InfinitaryLogic (Completed) scope.
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 150 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 37 `declaration uses sorry` warnings and nothing else; no `set_option`; nothing changed outside the folder.
- Source locators: none re-read; the 27 of the previous review stand (25 agree, 2 off by a page, C02).

Overlap check: read TransitiveModelsAndAbsoluteness (main), ConstructibleUniverse (open), InfinitaryLogic (Completed); HigherRecursionTheory, InfinitaryModelExistence and HanfNumbers stand as read in the previous review. The transitive collapse and `H_κ`: owner TransitiveModelsAndAbsoluteness, restated here (C05). `Def`, `L_α`, admissible ordinals, condensation: owner AdmissibleSets, cited by ConstructibleUniverse. Nothing shared with InfinitaryLogic, which names admissible sets and Barwise compactness as outside its scope.

Source independence: changed passages only; the folder did not change, so 0 new passages were compared and the previous result stands (9 passages against 4 sources, none shared; largest share Jensen, 29 of about 60 locators; contents compared with Jensen, Chapters 0–2: independent). Barwise's text and table of contents could not be read.

Research link: Layers 4–6 are Barwise's completeness and compactness theorems and Jensen's solid-model lemma (Jensen 2012, Chapter 2), which give Sacks's theorem (Sacks 1976). Layer 7 is Nadel's bound (Nadel 1974), in the forms stated by Marker (2013) and Montalbán (2025). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — mathematical logic. Headlines are in Barwise, Admissible Sets and Structures (Springer 1975; Cambridge University Press 2017), Nadel, Ann. Math. Logic 7 (1974), Sacks, Adv. Math. 20 (1976), Jensen in a World Scientific volume (2014); venues from Crossref records. No cited author is the pull request's author. Builds on Mathlib `ZFSet` and Tau Ceti's set-theory language.

## Not verifiable

- Barwise, *Admissible Sets and Structures*: every locator, as in the previous review; the Project Euclid pages return no text.
- Nadel 1974 and Sacks 1976 were not read; only their bibliographic records were. The README cites them for attribution.
- The description's statements about the supplier pull request (its commit and the count of unresolved references): the supplier's checkout was not available.
- Jensen's published chapter (World Scientific, 2014) was not compared with the manuscript the README cites by page.

## Source issues

- **Misprint** in Jensen, *Subcomplete Forcing and L-Forcing* (manuscript of 2012-07-21) at Chapter 2, proof of Lemma 10, p. 25: the source says the axioms "`β` is not admissible in `å`" range over all `β < α`; it should be `ω < β < α`, as the end of the same proof uses; affects nothing.
- **Misprint** in Jensen, *Subcomplete Forcing and L-Forcing* (manuscript of 2012-07-21) at Chapter 1, proof of Lemma 21, p. 16: the source says the model is a `ZFC⁻` model; it should be a `ZF⁻` model, as in the statement of the lemma; affects nothing.
- **Error** in Marker, *Lectures on Infinitary Model Theory* (Fall 2013) at footnote 12 to Definition 9.37, p. 120: the source says a countable ordinal is admissible exactly when it is some `ω₁^x`; it should exclude `ω`, since `L_ω` satisfies `KP` and `ω` is no `ω₁^x`; affects nothing.

## For the human reviewers

- **Licence.** Jensen's manuscript is read from a page under another person's account at the University of Bonn that hosts Jensen's papers (the URL in the README's References). Whether that is Jensen's own page is yours to decide.
- **Not tested.** Barwise's book, the second most cited source (19 section locators), could not be read: its sections and its table of contents were not compared with the roadmap.
