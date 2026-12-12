# Review of NEXPNotSubsetPPoly (pull request #5466 at 6c3f893)

**Verdict:** rejected

**Summary.** The roadmap's only headline, `NEXP ⊄ P/poly`, is an open problem: no source proves it, the README gives no argument for it, and its Layer 3 replaces it by a condition that is no easier and is itself called open. A roadmap specifies mathematics that can be built from cited results, so edits to the statements cannot repair this; the proven theory around it (circuits, `P/poly`, NEXP, the easy-witness theorem) would be a different roadmap with a different headline. There are two findings, two small corrections and two format notes; the scope question is also put to the human reviewers.

## R01 (P1) — The main target, and the Layer 3 milestone it is reduced to, are unproved statements with no source and no proof route

An implementer who reaches Layer 3 has nothing to implement: the text asks them to "pursue the condition by constructing such a verifier and proving its witness lower bounds, or state a different explicit route", and Layer 4 then asks for a proof of `∃ L, L ∈ NEXP ∧ L ∉ P/poly`. Neither has a locator, because no published proof exists. The README says so itself ("It does not claim the separation has been proved", line 3; "the main open milestone of this roadmap", line 52), and the literature agrees: Williams's survey of his ACC lower bound (arXiv:1111.1261, §1.3) names the exponential-time Merlin–Arthur class as the smallest uniform class known to lie outside `P/poly`, a class containing NEXP. `Suggested.lean` states the separation as `nexp_not_subset_ppoly` with `sorry` (line 94); that file is the acceptance test of what the finished roadmap proves, and every statement in it must be one we are sure of. This one may be false.

Layer 3 does not narrow the gap. Its condition is the negation of the conclusion of the easy-witness implication for one verifier (for every polynomial `q` some accepted `x` has no accepted witness of circuit complexity at most `q(|x|)`), so by Layer 2 it implies the target and is at least as hard; the roadmap supplies no step towards it.

No change to these sentences makes them supported. What can be planned is the proven theory: Boolean circuits and `P/poly` with their basic theory, NEXP in verifier form with its equivalence to the machine definition, and the theorem of Impagliazzo–Kabanets–Wigderson that `NEXP ⊆ P/poly` gives succinct witnesses (and its consequences), each with its locator, with the easy-witness theorem as the headline stated in `Suggested.lean` and the separation mentioned only as motivation. That is a new roadmap under another title and folder name, not a revision of this one.

## R02 (P2) — The easy-witness implication of Layer 2 is not stated precisely enough to be true as written

Layer 2 (line 33) says that under `NEXP ⊆ P/poly` "every accepted input of an NEXP verifier has an accepted witness whose bits are computed by a polynomial-size circuit". The verifier format of the roadmap (line 10, and `InNEXP` in `Suggested.lean`) allows witnesses of any length up to `2^{p(n)}`, while a circuit on `m` address bits describes a string of length exactly `2^m`. Take the verifier that accepts `pair x w` exactly when `|w| = 3`: every input is accepted, every accepted witness has length 3, and none is the truth table of a circuit. So the statement fails under the reading "the witness is the circuit's truth table" and needs an unstated convention (a prefix of the truth table together with its length, or padded witnesses of length exactly `2^{p(n)}`) under any other. The Check of Layer 3 that "the witness-length cap, address length, padding, and circuit-size bound must agree" (line 59) names the problem without settling it. The polynomial is also unquantified: the text does not say that one polynomial `q`, depending on the verifier only, bounds the circuit size by `q(|x|)` for all accepted `x`, which is the form Layer 3 negates.

State the implication with its quantifiers: for every `R` in P and polynomial `p` there is a polynomial `q` such that, if every NEXP language is in `P/poly`, each `x` with an accepted witness has one of the form "the first `ℓ` bits of the truth table of a well-formed circuit on `p(|x|)` (or the chosen number of) address inputs of size at most `q(|x|)`", with the convention for `ℓ` fixed. The same holds for Layer 1's "basic closure and representation properties needed by later layers" (line 17), which names no statement at all.

## C01 — The description's last paragraph is out of date

"The local Lean build is still compiling the pinned Mathlib dependency tree, so its result is pending." At this head `Suggested.lean` elaborates with the one expected `sorry` warning. The first sentence, "Adds the reviewed roadmap", also leaves a reader unsure which review is meant. Text that would be right: "Adds a new roadmap folder `NEXPNotSubsetPPoly` (README, `Suggested.lean` with 17 definitions and one admitted theorem); it uses the conventions of SatisfiabilityComplexity §§4.1–4.3; `Suggested.lean` elaborates."

## C02 — The source line of Layer 2 gives no locator for the theorem it rests on, and the other layers cite nothing

The easy-witness implication is credited to Impagliazzo–Kabanets–Wigderson by title only (line 44); a reader cannot tell which theorem of that paper is meant or with which hypotheses. Give its theorem number there. Layers 1, 3 and 4 carry no locator: for Layer 1 the definition of circuit families and `P/poly` in Arora–Barak, Chapter 6 (already in the references) would be cited at the definitions.

## N01 — Two sentences instruct rather than state

"No declaration stating the separation is to be treated as proved until its proof is complete" (line 70) and "copy any needed declarations verbatim into this roadmap's `Suggested.lean`" (line 74) address a contributor's process. The second would read as a fact: "`Suggested.lean` carries verbatim copies of `IsPolyTime`, `delim`, `pair` and `InP` of that roadmap, because a roadmap module cannot be imported."

## N02 — The layers have no numbered units and three of them no needs line

Layers are prose paragraphs without `### k.n` units, so a statement cannot be cited from another roadmap by id; Layers 2 to 4 have no `*Needs:*` line although Layer 2 uses Layer 1 and SatisfiabilityComplexity §§4.1–4.3, Layer 3 uses Layers 1 and 2, and Layer 4 uses Layer 3. The module docstring of `Suggested.lean` does not say that the file is not the roadmap.

## Questions for the author

- Is the arrangement of the references' locators (Arora–Barak §2.6.2 for NEXP; Williams, Theorem 5.3 and §5 for the easy-witness statement) taken from the published versions? I could read neither text, so I could not confirm that §2.6.2 defines NEXP in the verifier form used here rather than by nondeterministic time, nor what Theorem 5.3 states.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| `nexp_not_subset_ppoly` (Layer 4) | search for a proof or source | README lines 3, 52: open; Williams survey arXiv:1111.1261 §1.3 (Williams2014 line 85): smallest class known outside P/poly is MA_EXP ⊇ NEXP | unsupported | R01 |
| Layer 3 condition | negate Layer 2's conclusion for fixed `(R, p)` | ¬(∃q ∀ accepted x ∃ witness of complexity ≤ q(\|x\|)) = ∀q ∃x every witness > q(\|x\|): the Layer 3 condition verbatim | implies target, no easier | R01 |
| Layer 2 easy-witness implication | verifier `R = {pair x w : \|w\| = 3}` | accepted witness lengths: {3}; truth-table lengths: {2^m} = {1,2,4,…}; 3 ∉ set | fails/undefined as written | R02 |
| Layer 2, IKW statement | Williams survey Theorem 5.1 | there: for SUCCINCT 3SAT instances `x`, circuit of poly(\|x\|) size, O(\|x\|) inputs, truth table a satisfying assignment (fixed length) | source form has exact-length witnesses | R02 |
| `PPoly` | `L = ∅`; `n = 0`; undecidable unary language | `∅`: output `const false`, size 0 ≤ p = 0; `n = 0`: `List.ofFn x = []`, const wire decides; unary: n−1 AND gates then const, p = X | definition admits non-computable families as line 9 says | none |
| Check "negation needs a gate" | `n = 1`, zero gates | outputs available: `x₀`, `true`, `false`; `¬x₀` not among them; one gate with `op = fun a _ => !a` gives it | true | none |
| Check "refers to a later gate is malformed" | gate 0 reading `.gate 0`, `.gate 1` | `availableBefore g 0` needs `0 < 0`, `1 < 0`: false | true; self-reference also excluded | none |
| Check "finitely many hard lengths" (Layer 1) and "infinitely many suffice" (Layer 4) | hard lengths `n₁..n_k`; ¬PPoly | add constant `max` slice size (≤ finite) to p: PPoly holds; ¬PPoly applied to `p + c` for all c gives lengths → ∞ | both true | none |
| `InNEXP` | `p = 0`; wrong variant `\|w\| ≤ p(n)` | `p = 0`: `\|w\| ≤ 1`; wrong variant is `InNP` of SatisfiabilityComplexity (line 236 of its Lean file); `2 ^ p.eval` distinguishes them | exponential cap present; verifier time poly in `\|pair x w\| = 2\|x\|+1+\|w\|` | none |
| `pair`, `delim`, `IsPolyTime`, `InP` | compare with SatisfiabilityComplexity `Suggested.lean` lines 221–232 | bodies identical character for character; `pair [] [] = [false]` | verbatim copies, other namespace | none |
| Mathlib `Turing.TM2ComputableInPolyTime` | opened at the pin | `(ea : α → List αΓ) (eb : β → List βΓ) (f : α → β)`, so `id id f` typechecks on `List Bool` | matches use | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and dependencies | SatisfiabilityComplexity §§4.1–4.3 | yes, on main | yes: `IsPolyTime` (4.1), `delim`, `pair` (4.2), `InP` (4.3) | on main, so earlier in the order |

- Source locators checked against the text: 0 of 3 cited sources readable; the easy-witness statement was compared with Williams's survey arXiv:1111.1261, Theorem 5.1 (not a source the README cites).
- Library declarations opened: `Turing.TM2ComputableInPolyTime` (`Mathlib/Computability/TuringMachine/Computable.lean`); no Boolean circuit, `P/poly` or NEXP in Mathlib or Tau Ceti at the pins (searched `PPoly`, `P/poly`, `NEXP`, `BooleanCircuit`, `Boolean circuit`).
- Cross-roadmap citations resolved: 1 of 1.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates; only warning `declaration uses sorry` at line 94. The 18 elaborated types were compared with the README; no section variables are used, none lost.
- One-tactic probe: the single theorem is an open problem, decided by reading; no padding declarations (17 definitions with real bodies, no sorry'd data, no `set_option`).
- Downstream use: `∃ L, L ∈ NEXP ∧ L ∉ P/poly`, 3 clauses: language → Mathlib `Language Bool`; `L ∈ NEXP` → `InNEXP` (Layer 2; SatisfiabilityComplexity §§4.1–4.3); `L ∉ P/poly` → `PPoly` (Layer 1). All clauses have providers; the proof has none (R01).
- Overlap check: read AlgebraicCircuitsAndValiantsClasses, CommunicationComplexity, SatisfiabilityComplexity; nothing shared (arithmetic circuits over a ring and VP/VNP there, Boolean circuits and `P/poly` here; SatisfiabilityComplexity owns `IsPolyTime`, `pair`, `InP`, cited here). No open roadmap states Boolean circuits, `P/poly` or NEXP.

Source independence: 6 passages compared with 1 source (Williams's survey arXiv:1111.1261), none shared; largest share Williams 2014, 2 of 4 locators; its text and contents, and those of Arora–Barak and Impagliazzo–Kabanets–Wigderson, could not be read, so the contents comparison was not made.

Research link: the target is the open circuit lower bound for NEXP; Layer 2 is the easy-witness theorem of Impagliazzo–Kabanets–Wigderson (2002), which Williams (2014) uses for NEXP ⊄ ACC. Rests on the README's references and Williams's survey arXiv:1111.1261, §§1.3 and 5.

## Not verifiable

- Arora–Barak, §2.6.2 and Chapter 6: no legal copy reachable (the draft's host was refused as not an author's page).
- Impagliazzo–Kabanets–Wigderson 2002: publisher's page paywalled; the author's page timed out.
- Williams 2014, Theorem 5.3 and §5: publisher's page refused; the arXiv id tried returned his survey, not the article.

## Source issues

- none

## For the human reviewers

- Scope: the sole headline theorem (README Layer 4; `Suggested.lean` line 94) is an open problem of complexity theory; no refereed source states it as a theorem, and the README (lines 3, 52) says it is unproved.
- Not tested: none of the three cited sources could be read, so wording and arrangement were not compared with them.
