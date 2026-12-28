# Review of Forcing (pull request #7280 at 6911ccf)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. The 142 added lines give each of the 62 numbered sections its own `*Needs:*` paragraph and give the closing Checks of Layers 0–7 and 9 a heading of their own, which repairs both format notes of the previous review; the two goal catalogues are back at `main`'s copies, which settles the previous finding. No statement, source or Lean declaration changed. There are two small corrections (one on two `*Needs:*` lines, one on the pull request's description) and no format note; nothing new is left for a human to decide.

## C01 — The *Needs:* lines of 8.1 and 8.9 omit §7.2, where the ground-internal chain condition they prove is defined

Section 8.1 proves `M ⊨ "Fn(I, 2) is ccc"` and section 8.9 proves the "internal ccc theorem" of the ground's code quotient. The only section that defines a chain condition "using the ground's cardinal computation" is 7.2 (`TauCetiRoadmap/Forcing/README.md`, line 591); 7.1 defines the external ccc only. The new lines read `*Needs:* §§1.1, 4.1–4.2, 7.1; Mathlib finite sets and cardinals.` (line 670) and `*Needs:* §§4.1–4.2, 8.7–8.8; Mathlib well-founded recursion and countable additivity.` (line 748), so a reader who schedules 8.1 or 8.9 from them can reach either before the notion it proves is stated. No cycle arises from the addition: 7.2 needs §§0.3, 4.5–4.6, 5.6 and 7.1, none of which needs 8.1 or 8.9.

Adding §7.2 to both lines would do it; or, if the internal ccc of these two sections is meant to be read off the Conventions' paragraph on quantification scope alone, a clause in 8.1 and 8.9 saying so.

## C02 — The description still says the pull request changes the two goals lists, which this head no longer changes

The description says: "Outside the roadmap folders the pull request changes three files", and "The merge of `main` also regenerates the goals lists `goals/GRH-items.md` and `goals/LMFDB-items.md`". At this head `git diff --stat origin/main...HEAD -- goals` lists one file, the record `goals/fingerprint-changes/AutomorphismsOfTheAffinePlane-74a8f7ef.toml` (2799 insertions); the two lists are `main`'s copies. The text that would be right: "Outside the roadmap folders the pull request changes one file: it adds the record …", with the sentence on the goals lists removed.

## Deferred findings

- D01 — stands
- D02 — resolved: `goals/GRH-items.md` and `goals/LMFDB-items.md` no longer differ from the merge base; the only file changed under `goals/` is the fingerprint-change record.

## Previous findings

- R01 — repaired: deferred as D02 and now settled; the diff against the base under `goals/` shows the record file alone, so neither catalogue is changed.
- N01 — repaired: each of the 62 sections 0.1–9.5 now ends with its own paragraph, for example "*Needs:* §§0.2, 4.3–4.5." under 4.6; the section check reports no section without one. One omission is C01.
- N02 — repaired: Layers 0–7 and 9 put their closing Checks under a heading "### Checks" after the last numbered section and its *Needs:* line; Layer 8 has no closing Checks.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §0.2 countable Rasiowa–Sikorski (cited by the new lines of 1.3, 1.4, 4.6, 4.7, 9.1) | One-point order; `Fn(ℕ, 2)` with the countable tests "n in the domain"; `Fn(ℕ, 2)` with all dense sets | One point: filter `{p}` meets all. Countable tests: filter of restrictions of a real through any `p`, union total. All dense sets: for each real `x` the set of conditions not below `x` is dense, so no filter | Holds; countability is needed | none |
| §2.3 `p ≤* q ↔ i(p) ≤ i(q)` (cited by 2.4, 2.5, 6.1–6.4, 7.3, 9.2) | Preorder `{p, q, r₀, r₁}`, `rᵢ ≤ p, q` | `p ≤* q`: true, `i(p) = i(q) = ⊤`. `r₀ ≤* r₁`: false (incompatible), `i(r₀) = {r₀} ≰ {r₁}` | Both sides agree in both cases | none |
| §7.3 Check, distributivity needs separativity (7.3 now needs §§0.1, 0.5, 2.3–2.4) | `ℕ`, larger stronger; tails `{m ≥ n}` | Each tail dense open; intersection empty; any two conditions compatible, so one `≤*`-class and completion `{⊥, ⊤}` | Check true; it uses 0.5 and 2.3, both listed | none |
| §§8.1, 8.9 internal ccc against their new *Needs:* lines | Where the ground-internal chain condition is defined | 7.1: external ccc; 7.2: "using the ground's cardinal computation"; lines 670 and 748 list 7.1 and none of Layer 7 respectively | 7.2 not listed | C01 |
| *Needs:* graph of the 62 new lines | Forward edges 6.2 → 6.3 → 6.4; 2.5 against 7.1 | 6.4 needs §§2.1–2.3, 4.1–4.2, 4.5 only; 7.1 needs 2.5 and 2.5 needs no Layer 7 section; no path returns | No cycle; agrees with the section check | none |

The rows for untouched statements stand as in the previous review, of `61292a5`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.7 | VonNeumannAlgebras Layer 2 | yes, on main: Layer 2, the paragraph after V2.RectangularL2 ("For finite measures develop the measure algebra modulo null sets with metric `μ(A△B)`") | yes | 8.7 consumes the quotient and its metric; completeness, `μ̄` and ccc are stated in 8.7 itself. The paragraph carries no section id, so the layer is the citable unit. |

- Changed passages read: all 62 new *Needs:* lines against the text of their sections and against the layers' Dependencies paragraphs (Layer 4 cites no Layer 2–3 section, Layer 5 none of Layers 2–3, as those paragraphs say); 9 new "### Checks" headings.
- Library declarations opened at the pin for the names the new lines carry: `Order.PFilter` (`Mathlib/Order/PFilter.lean`), `Order.idealOfCofinals` (`Mathlib/Order/Ideal.lean`), `Heyting.Regular` (`Mathlib/Order/Heyting/Regular.lean`), `LowerSet` (`Mathlib/Order/Defs/Unbundled.lean`), `MeasureTheory.Measure.infinitePi` (`Mathlib/Probability/ProductMeasure.lean`); `PSet`, `ZFSet` as before.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 165 roadmaps, 1107 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`, with no line for a section without needs.
- Elaboration of `TauCetiRoadmap/Forcing/Suggested.lean`: 20 `sorry` warnings and nothing else; the file is unchanged since `61292a5`, so the signatures and the three omitted preorder binders stand as reviewed.
- Record and fingerprints: all ten layers and their items remain; the 62 changed Forcing units are all read as `editorial`. Compared with the base, each unit gains a heading, a *Needs:* line and, in 3.3 and 4.1, declaration names; the closing Checks now lie outside the last numbered section, so the nine units formerly `strengthened` by them are no longer. No hypothesis or conclusion changes; the kinds are right.
- Overlaps: no cited id dropped by an open pull request, none defined only by an open revision; the other open pull request touching this roadmap still merges cleanly. Metadata: `topic = "math.LO"`, `core = true`.
- Seeded sample: none of the 15 sampled sections changed in statement or locator (each gained a *Needs:* line only); no source text was needed.
- Filed text: none found.

Overlap check: read TransitiveModelsAndAbsoluteness, MeasurableCardinalsAndUltrapowers, InfinitaryLogic (on main) and the scope comparison with AdmissibleSets, ConstructibleUniverse and FineStructureOfL as recorded; the change adds no object, so ownership is as before: Forcing owns the set language, the ZFC sentences and the Δ₀ fragment, TransitiveModelsAndAbsoluteness the class theory; nothing else shared.

Source independence: changed passages only; 62 *Needs:* lines and 9 headings compared, none of them source prose (section numbers and library names), none shared with a source. Largest locator share remains Karagila, 21 of about 43, as recorded previously; no layer was added, removed or reordered, so the arrangement comparison stands.

Research link: the forcing theorem, ZFC preservation and the Cohen model of ¬CH are the base of independence proofs (Kunen 2011; Jech 2003); Layers 3 and 6 are the setting of Hamkins–Seabold (2012) and of the Han–van Doorn (2019) formalisation; rests on the README's references.

Scope: mainstream mathematics — the change adds no target or source (its 62 headings title existing items). Its headline targets are textbook theorems in Jech, *Set Theory* (Springer Monographs in Mathematics, 2003; Crossref), formalised by Han–van Doorn (LIPIcs 141, ITP 2019; DataCite).

## Filed text

Filed text: none found.

## Not verifiable

- No new verification gap: the change cites no source. The source limitations recorded by the earlier reviews are outside this incremental change.

## Source issues

- none

## For the human reviewers

- none
