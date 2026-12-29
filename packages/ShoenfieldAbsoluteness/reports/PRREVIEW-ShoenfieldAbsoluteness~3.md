# Review of ShoenfieldAbsoluteness (pull request #10161 at 9b2c6b9)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (the forcing-relation form of §3.1 now takes `p ≤ o`, and the two-condition preorder is a negative-control Check), and the 107 changed lines introduce no new finding. There are one small correction (the chapter given for Kanamori §13) and two format notes, none blocking. One point is left for the human reviewers: no cited text could be read, so wording and arrangement were not compared with a source.

## C01 — Kanamori's "Forcing and Sets of Reals" is the book's third chapter, not "Chapter 2"

The reference entry now reads "§13, "`Π¹₁` Sets and `L`" (in Chapter 2, "Forcing and Sets of Reals" …)". The book's six chapters after the preliminaries are, in order, Beginnings, Partition Properties, Forcing and Sets of Reals, Aspects of Measurability, Strong Hypotheses, Determinacy (the public article on the book lists them so; the publisher's contents page asked for a login), so the chapter that holds §13 is Chapter 3. Write "Chapter 3"; the title given for §13 is asked about below.

## N01 — Form of `Suggested.lean` (carried)

The header still imports all of Mathlib and the `Suggested` modules of TransitiveModelsAndAbsoluteness and SecondOrderArithmetic; the file is meant to import only Mathlib and Tau Ceti modules. The three long lines are now within 100 characters.

## N02 — "equivalently" in item 2 of §3.1 introduces a special case

"equivalently, for every `p : P.Cond` when `o` is a greatest element" is the case of the `p ≤ o` statement in which every `p` is below `o`, not an equivalent statement; "in particular" would say it.

## Questions for the author

- Is the title of Kanamori §13 "`Π¹₁` Sets and `L`", as the reference entry now has it, or "`Π¹₁` Sets and `Σ¹₂` Sets"? And does §13 state Lévy's `Σ₁`-absoluteness (§2.4 cites it for that)? I could not open a legal copy of the contents or the text.
- Does Mostowski 1955 (now cited in §2.1 with "compare") contain the `Σ¹₁`/`Π¹₁` absoluteness theorem? The volume and pages are right (the journal's own record), but the text could not be read; the theorem is often credited to a 1959 note of Mostowski on models of second-order arithmetic.
- §2.3 now says that Jech's Theorem 25.20 is stated for inner models with `DC`. That agrees with my recollection; I could not open the text to confirm it.

## Previous findings

- R01 — repaired: "for every condition `p : P.Cond` with **`p ≤ o`** (so that every generic filter through `p` contains `o` …)"; Summary and second Check reworded; third Check gives the two-condition preorder.
- C01 — repaired: "A. Mostowski, "Contributions to the theory of definable sets and functions", *Fundamenta Mathematicae* **42** (1955), 271–275"; §2.1 cites Jech, Theorem 25.4 first.
- C02 — repaired: "(stated in `wellFounded_iff_internal`), and equivalently …"; "(stated in `shoenfield_sigma12_rel`; the dual `Π¹₂` statement follows immediately via `ProjectiveFormula.realize_neg`)".
- C03 — repaired: "`Σ¹₁`/`Π¹₁` number-quantifier contraction holds without Choice via leftmost branches of Kleene trees in §1.2".
- N01 — partly repaired: no line of `Suggested.lean` exceeds 100 characters; the imports are unchanged (N01 above).
- N02 — repaired: `IsFinSeq`, `finSeqs`, `tr_φ` and `checkAssign` no longer occur; the notions are in prose.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.1 item 2, `p ≤ o` | `p = o`; two incomparable `o`, `p`; `o` greatest | `Order.PFilter` is upward closed, so `p ∈ G`, `p ≤ o` give `o ∈ G`, check names evaluate to ground sets; incomparable `p` is excluded; greatest `o`: all `p` | true as stated | none |
| 3.1 item 1, `o ∈ G` | trivial preorder; `G` with `o ∉ G` | extension `= M`, all three sides equal; `o ∉ G` excluded by hypothesis and by the setup | sound | none |
| 3.1 third Check | preorder `{o, p}` discrete; `a = 0`, `a' = 1` | coinitial sets are `{o, p}` only, `{p}` upward closed and directed, generic, unique through `p`; `checkCode o y` has pairs with condition `o`, valuation `∅`; `M ⊨ a(0)=0`, `M ⊭ a'(0)=0` | Check true | none |
| 3.1 second Check | `p ≤ o`, countable `M` | generic `G ∋ p` exists, `o ∈ G`; truth in extension equals truth in `M` by §2.3 | true | none |
| 2.3 `shoenfield_sigma12_rel`, README bullet against Lean | `Π¹₂` half; `D = univ` | Lean quantifies `φ : Sigma12 r n` only, bullet now says so; `Π¹₂` via `realize_neg` on both sides; `D = univ` gives the `ω₁` form | README = Lean | none |
| 0.2 `wellFounded_iff_internal`, README bullet against Lean | `A = ∅`; third clause | Lean: two-way equivalence, bullet now names it for that; rank clause from `exists_exact_rank_surj` (`γ = 0`, `ρ = ∅`) and the converse (a rank function has no descending sequence) | README = Lean | none |
| 1.1 number-quantifier contraction in `C` | `Σ¹₁`; `Σ¹₂` | `Σ¹₁`: leftmost branch of a tree on `ω`, no choice; `Σ¹₂` clause removed | sound | none |
| Summary, forcing sentence | `p ≤ o` | agrees with item 2 | sound | none |

The rows of the untouched statements stand as in the previous review, of `b33a251`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TransitiveModelsAndAbsoluteness §§0.1, 1.4, 2.1 | yes | yes | class structure; recursion; `ω ∈ C` |
| 0.2 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | absoluteness of well-foundedness |
| 2.3 | TransitiveModelsAndAbsoluteness §§1.4, 2.4 | yes | yes | ordinals of a transitive model; inner models |
| 2.4 | TransitiveModelsAndAbsoluteness §§0.3–0.4, 1.1–1.2, 4.1–4.2 | yes | yes | `hereditarilyLT`; `Σ_n`-elementary maps; collapse |
| 3.1 | Forcing §§4.5–4.7, 5.1–5.6 | yes | yes | definability, truth lemma, generic filters over a countable ground (through any condition); extension properties and ZFC |

§§1.1 and 2.1, also changed, cite no other roadmap on their *Needs:* lines.

- Source locators checked against the text: 0 (no cited text readable legally); two bibliographic entries checked: Mostowski 1955 against the journal's record (right), Kanamori's chapter order against the public article on the book (C01).
- Library declarations opened at the pin: `Order.PFilter` (Mathlib `Order/PFilter.lean`: nonempty, downward directed, upward closed), `TauCeti.Forcing.checkCode`, `TauCeti.Forcing.CodedPreorder.mk_val_decodeName_checkCode` (hypothesis `q ∈ G`), `TauCeti.Forcing.CodedPreorder.exists_mem_isGeneric_codedDenseSets` (`[Countable M]`, any `p`), `TauCeti.Forcing.PName.Forces`.
- Cross-roadmap citations resolved: 5 rows above, against the roadmaps on main.
- Elaboration: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else; the diff changes no statement in it (line breaks only), so the one-tactic probe of the previous review stands.
- Automatic checks: dependency check `depcheck: 168 roadmaps, 1150 edges, 0 problem(s)`; section check `sections: 0 finding(s)`; no supplier gap; no fingerprint change; no change outside the folder; `metadata.toml` has `math.LO` and `core = true`. The one form check that failed (imports) is N01.
- Pull request text: title and description agree with the head (Mostowski 1955 named; a new roadmap, four layers, four suppliers on main, ZFC grounds in Layer 3, Tau Ceti pin `9843f4fa`); no correction.
- Overlap check: read TransitiveModelsAndAbsoluteness, Forcing, MeasurableCardinalsAndUltrapowers, ConstructibleUniverse, AdmissibleSets, FineStructureOfL (as in the previous review; the diff adds no object); nothing shared beyond what is cited.
- Filed text: none found.

Source independence: changed passages only; 0 passages compared with 0 sources (no cited text could be read); largest share Jech 2003, 13 of 30 locators; contents not compared: the diff adds, removes and reorders no layer.

Research link: Mostowski, Shoenfield (1961) and Lévy (1965) absoluteness are the standard tools by which `Σ¹₂` statements are shown invariant under forcing and between inner models, as presented in Jech 2003, Chapter 25 and Kanamori 2009; this rests on the README's reference list, not on a text read.

Scope: mainstream mathematics — Shoenfield, Mostowski and Lévy absoluteness: Jech, *Set Theory* (Springer, 2003); Kanamori, *The Higher Infinite* (Springer, 2009); Lévy, Mem. Amer. Math. Soc. 57 (1965); newly cited Mostowski, Fund. Math. 42 (1955), verified on the journal's record. Texts not read. No source is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- Jech 2003 (Chapters 12, 25; Theorems 25.4, 25.20 and its `DC` hypothesis; Lemma 25.25): paywalled.
- Kanamori 2009, §13 (its title and whether it states Lévy's theorem): the publisher's page asked for a login.
- Kunen 1980, Chapter IV §§3–5 and §7, Chapter VII: no legal copy found.
- Lévy 1965, Theorem 36; Shoenfield 1961; Moschovakis 2009: no legal copy found or not opened.
- Mostowski 1955: the journal's page is on a host the sources service does not classify; the text was not read.

## Source issues

- none

## For the human reviewers

- Not tested: Jech 2003 carries the largest share of the locators (13 of 30) and neither its text nor its contents page could be read, so the wording and the arrangement of the README were not compared with any source.
