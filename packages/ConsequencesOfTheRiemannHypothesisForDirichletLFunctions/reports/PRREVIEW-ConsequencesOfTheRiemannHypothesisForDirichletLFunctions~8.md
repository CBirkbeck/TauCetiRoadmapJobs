# Review of ConsequencesOfTheRiemannHypothesisForDirichletLFunctions (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 29 lines changed since 4b01d78: the new citations of ExplicitZetaBounds §7.11 (the region with `R₀ = 4.896`) and §5.3 (the Dirichlet zero count) point at sections that state what is used, and `Suggested.lean` elaborates under its new, narrower imports with its statements untouched. There are no findings and no small corrections, and two format notes, one carried over. Two facts are left for the human reviewers (the unrefereed formal proof behind every target, and its licence); their decision on the move of these sections out of GeneralizedRiemannHypothesisFromWindowBounds was applied.

## N01 — Code font for three predicates that no Lean file declares

RiemannHypothesisStatementsAndConsequences has a record form and a ray-class form of its predicate besides the Dirichlet one. This README writes them in code font: `d.GeneralizedRiemannHypothesis` and `riemannZetaData.GeneralizedRiemannHypothesis` (Conventions, line 115; 0.1, lines 249 and 252; 0.5, lines 400–401) and `φ̃.character.GeneralizedRiemannHypothesis` (0.3, lines 310 and 331). That roadmap's `Suggested.lean` declares only `DirichletCharacter.GeneralizedRiemannHypothesis`, and the supplier contracts here already put the other two in italics. Italics in these places would match the README's own convention for proposed names.

## N02 — Two sentences still quote ExplicitPrimeCounting's placeholder for the zero count of `ζ`

This change replaced the placeholder token for the Dirichlet zero count by the section that states the count (ExplicitZetaBounds §5.3, in 3.2 and 3.3). The parallel token for the count of `ζ` remains in two places: Conventions, line 175 ("the zero count that ExplicitPrimeCounting's routes take from `gap:explicit-zero-count-error`") and 2.8, line 1243. Both sentences are true, since ExplicitPrimeCounting on main still writes that token and both name ExplicitZetaBounds §5.2 as what gives the bound, but a reader who meets a `gap:` token here takes it for something this roadmap leaves open. The same treatment as in 3.2 would do: "the zero count of ExplicitPrimeCounting's routes (ExplicitZetaBounds §5.2)" at line 175, and "(ExplicitPrimeCounting §2.5 takes it from ExplicitZetaBounds §5.2)" at line 1243.

## Previous findings

- none: the previous review (at 4b01d78) raised no finding. Its format note N01 is not taken up and is repeated above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 1.4 (a), instances of §§7.3 and 7.11 as cases of (d) | `R₀ = 4.896`, `t₀ = 3` | `e^{2/4.896} = 1.5046 < 3`, so (d) applies; boundary at `t = 3`: `1 − 1/(4.896·1.09861) = 0.81409 > 1/2` | holds |
| 1.4 route, "boundaries lie right of `1/2`" | §7.11 at its least height | `0.81409` at `t = 3`, increasing in `t`; ExplicitZetaBounds §7.11 gives `0.9928907` at `3·10¹²` | holds |
| 3.2 / 3.3, Dirichlet zero counts from ExplicitZetaBounds §5.3 | `q = 3`, `T = 5/7`; conductor `1` | `ℓ = log(3·2.7143/2π) = 0.2593 ≤ 1.567`, so `N = 0`; §5.3 requires `q > 1`, so the principal character falls to §5.2, as the text says | holds |
| `Suggested.lean` header | new import list | elaborates: 13 `sorry` warnings, nothing else; the 13 theorems and 4 definitions are textually unchanged | holds |

The rows for the untouched statements stand as in the previous review, of `4b01d78`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 (heading, Origin, (a), route, Needs) | ExplicitZetaBounds §7.11 | yes, "The region with `R₀ = 4.896`", last unit of its Layer 7 | yes: no zero with `t ≥ 3`, `β > 1 − 1/(4.896 log t)`, given the named records; Bellotti–Trudgian–Yang, Theorem 1 | identical on main and at this head |
| 1.4 (Needs) | ExplicitZetaBounds §§7.2–7.6, 7.3a, 7.10, 8.1, 8.3, 8.3a, 8.4, 8.5 | yes, each heading present | yes (unchanged since the previous review; §7.3 keeps the chain `5.69693 … 5.558691`) | — |
| 1.4 (Needs) | ExplicitPrimeCounting §3.1(d); GeneralizedRiemannHypothesisFromWindowBounds §§5.1, 5.3 | yes | yes (unchanged) | — |
| Layer 1 Dependencies | ExplicitZetaBounds §7.11 | yes | yes | follows 1.4 |
| 3.2 (§6.1, §6.3 items) | ExplicitZetaBounds §5.3 | yes, "The explicit zero count for primitive Dirichlet L-functions" | yes: the count for primitive `χ` of conductor `q > 1`, given *BennettMartinOBryantRechnitzerRecord* | ExplicitPrimeCounting §§6.1 and 6.3 themselves cite §5.3 for the counts |
| 3.3 (route) | ExplicitPrimeCounting §6.5; ExplicitZetaBounds §§5.2, 5.3 | yes | yes: §6.5's route names the Dirichlet zero count as ExplicitZetaBounds §5.3 and lists it in its needs line | ExplicitPrimeCounting on main no longer writes a placeholder for this count |
| 3.2 (route, Needs) | GeneralizedRiemannHypothesisFromWindowBounds §§5.1, 5.3 | yes, "5.1 The generalized Riemann hypothesis for Dirichlet L-functions" and "5.3 Values and the critical strip" at this head | yes: §5.1 gives `χ.GeneralizedRiemannHypothesis` for every `χ` of every modulus, and §5.3 its strip form (a zero with `0 < Re s < 1` has `Re s = 1/2`, imprimitive characters included), which is what the route uses to place zeros at `β = 1/2` | the hypotheses cover the use: every modulus `N ≥ 1`, every character |
| 3.3 (route, Needs) | GeneralizedRiemannHypothesisFromWindowBounds §5.1 | yes, same heading at this head | yes: `χ.GeneralizedRiemannHypothesis` for every `χ : DirichletCharacter ℂ q`, the hypothesis of ExplicitPrimeCounting §6.5 word for word | it places the zeros and counts none, as 3.3 says |
| References (Bellotti–Trudgian–Yang) | ExplicitZetaBounds §7.11 | yes | yes | — |

- Cross-roadmap citations resolved for the changed passages: 9 rows above, against ExplicitZetaBounds and ExplicitPrimeCounting (both identical on main and at this head) and GeneralizedRiemannHypothesisFromWindowBounds at this head.
- Source locators checked against the text: 0 this round; the change adds no locator (Bellotti–Trudgian–Yang, Theorem 1, was cited before and only its supplier section number changed).
- Library declarations opened at the pins: none new; the five import lines the change adds all resolve at the pins (the file elaborates).
- Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else. The elaborated types of the 17 declarations were compared with the README statements as the previous review did: no statement changed, none lost a binder.
- Automatic checks: all pass but two reports. The dependency check gives `depcheck: 37 roadmaps, 172 edges, 0 problem(s)`, with no UPWARD or CYCLE line; the roadmap is not in the merge order yet and is placed after its last supplier. The report of a supplier gap at line 175 is set aside (below, and N02). Nothing outside the roadmap folders named for this pull request is changed against the base.
- The pull request's text: part 3 of the description (the 35 old → new numbers, "§0.9 is new", four statements unchanged, nine headline theorems, four definitions with the same bodies) holds at this head; it says nothing that the new section number, the removed placeholder or the import list contradicts, and none of those is a change a reader must be told of.
- Seeded sample: of the fifteen targets, only 1.4 falls in the changed passages; its heading's sections were read as in the table above.

Overlap check: read GeneralizedRiemannHypothesisFromWindowBounds (main and head), ExplicitPrimeCounting and ExplicitZetaBounds (main; the open revision changes neither §5.3, §7.11 nor a number cited here), ExplicitNumberFields (head); nothing shared beyond what the previous review recorded: the conditional theorems belong to the roadmaps named in the headings, the main theorems to GeneralizedRiemannHypothesisFromWindowBounds §§5.1–5.3, the discharges and records stated here to this roadmap. No other open pull request changes this folder, and none drops an id it cites.

Source independence: changed passages only: 7 changed README passages compared with 0 sources, each being a section number or a clause naming a supplier section and carrying no wording of a source; largest share johnston-yang-2023, 5 of about 66 reference locators, as in the previous review; contents not compared again, the change adding, removing and reordering no layer.

Research link: The targets are the unconditional forms of published conditional theorems, among them von Koch (1901), Littlewood (1928), Weil (1952), Schoenfeld (1976), Bach–Sorenson (1996), Li (1997), Dudek (2015), Carneiro–Milinovich–Soundararajan (2019), Grenié–Molteni (2019) and Garcia–Grenié–Lee–Molteni (2026); the hypothesis comes from GeneralizedRiemannHypothesisFromWindowBounds §§5.1–5.3. Rests on the README and the six sources read in the previous review.

## Not verifiable

- Bellotti–Trudgian–Yang (2026), Theorem 1, was not opened this round: the change moves its citation from ExplicitZetaBounds §7.3 to §7.11 and it was checked only as §7.11 states it.
- The items the previous review listed (the 71 further ordinates of *ZetaZeroReciprocalLowRange*, the numerical tests of 2.4, 2.9 and 3.3, the unopened books and Littlewood (1928), Schoenfeld (1976), Hoffstein (1980/81)) are in untouched text and were not taken up again.

Automatic checks set aside as false positives: the report of a supplier gap at line 175, where the README quotes the placeholder token that ExplicitPrimeCounting's own text on main uses for the zero count of `ζ` and says which section of ExplicitZetaBounds gives it, so the sentence describes another roadmap's file and leaves nothing to be provided; and the report that the roadmap is not in the merge order, which holds for every roadmap this pull request adds.

## Source issues

- none

## For the human reviewers

- Decision applied (move of 2026-11-24): GeneralizedRiemannHypothesisFromWindowBounds at this head ends at §5.3; its former §§5.4–5.6 and 6.1–6.32 are the 35 sections 0.1–0.8, 1.1–4.7 here, with the four Lean declarations unchanged, as the description lists. Nothing beyond the decision.
- Decision on family sections stated in general roadmaps: nothing in this folder falls under it.
- Scope: every target rests on GeneralizedRiemannHypothesisFromWindowBounds §§5.1–5.3, whose source is a formal Lean proof announced on 20 November 2026 (`TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/README.md`), not a refereed publication. The conditional theorems discharged here are published, except the preprints the Origin labels mark.
- Licence: the family index says the formal proof was published without a licence; this roadmap cites it only through GeneralizedRiemannHypothesisFromWindowBounds and takes no declaration from it.
