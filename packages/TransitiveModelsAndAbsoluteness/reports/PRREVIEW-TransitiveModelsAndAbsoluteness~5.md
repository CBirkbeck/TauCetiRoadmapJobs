# Review of TransitiveModelsAndAbsoluteness (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** Accepted: the changed library citations resolve, the restored cofinality Check is true, and the surjection route proves the claimed conclusion. There are no blocking findings; one small correction and one format note remain from the previous review. The main source remains unread and is flagged for human reviewers.

## C01 — Untouched text: README Scope and ownership, lines 861–864, points bounded formulas to the wrong Forcing section

The pointer sends readers to the inherited membership structure and ZFC axioms instead of the bounded fragment. `TauCetiRoadmap/Forcing/README.md` §3.3, lines 231–238, defines that fragment; §4.1, lines 274–280, supplies the structure and axioms. In a separate change to this untouched sentence, distinguish Forcing §3.3 from §4.1. This carries forward C04.

## N01 — The list of absolute notions in §1.3 still lacks a precise source locator

In `TauCetiRoadmap/TransitiveModelsAndAbsoluteness/README.md`, lines 316–325, a lemma or page locator would let readers verify the list. This carries forward N01; the source text remains unavailable.

## Previous findings

The previous report had no R findings. Its other remarks are accounted for below.

- C01 — repaired: §5.2, lines 725–727, takes a function onto `x` from §2.4; injectivity is no longer requested or used.
- C02 — repaired: §2.2, lines 463–465, restores the least-model cofinality Check verbatim from the base.
- C03 — repaired: MeasurableCardinalsAndUltrapowers now imports only Mathlib and Tau Ceti and states `exists_embedding`; the description's 22 roadmap files and six substantive Lean changes match the diff.
- C04 — not repaired: the Scope paragraph still points bounded formulas to Forcing Layer 4 item 1; carried as C01, concerning untouched text.
- N01 — not repaired: §1.3 still gives no precise source locator for its list; carried as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.1 extensionality citation | transitive set `M = 2` | members of `0`: ∅; members of `1`: {0}; distinct elements have distinct member sets | same pinned theorem | citation only |
| §0.2 ordinal realization citation | `M = V_ω`; `x = 2`, `x = {1}` | realization/ordinal: true/true, false/false; `{1}` omits `0 ∈ 1` | agrees | citation only |
| §1.2 end-extension citation | inclusion `V_ω → V`; formula `0 ∈ 1` | true in both; every member of each finite-rank parameter remains in `V_ω` | agrees | citation only |
| §1.3 injection realization citation | `M = V_ω`; identity on 2; constant map 2 → 1 | formula/injection: true/true, false/false | agrees | citation only |
| §2.1 empty-set citation | `M = ∅`, `M = 1` | satisfaction/membership: false/false, true/true | agrees | citation only |
| §2.1 separation citation | `M = V_ω`, `z = 3`, predicate `y ≠ 1` | separated set `{0,2}`; rank 3 < ω, hence belongs to `M` | agrees | citation only |
| §2.2 restored Check | least `κ` with `V_κ ⊨ ZFC`; suppose cf κ > ω | countable witness-closure sequence has supremum γ < κ; `V_γ ≺ V_κ`, contradicting minimality; κ is limit > ω | cf κ = ω | restored |
| §5.2 surjection route | `f : α ↠ x`; j fixes ordinals and members of x; also x = ∅ | `ran(j f) = {j(f ξ) : ξ < α} = x = j x`; empty case α = 0, range ∅ | injectivity unnecessary | repaired |
| C01 Forcing pointer | Forcing §§3.3 and 4.1 | bounded fragment at 3.3; structure and axioms at 4.1 | pointer remains inaccurate | separate correction |
| N01 absolute singleton notion | x = ∅; y = {∅} or {∅,{∅}} | `x ∈ y ∧ ∀ t ∈ y, t = x`: true, false; same values as y = {x} | locator note only | unchanged |

Untouched statement rows stand as in the previous review of `4cd81a7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | Forcing Layer 4, item 1 | yes | partly | bounded fragment is §3.3; C01 |

No changed *Needs:* line cites another roadmap; the changed lines cite pinned libraries and this roadmap's own sections.

- Source locators: 0 newly certified; the changed citations to Jech Chapter 12 and Chapter 17 and Kanamori §§1, 5 remain subject to the previous paywall limitation.
- Six pinned declarations opened: TauCeti/ModelTheory/SetTheory/ZFSet.lean:178, 188, 198; Ordinal.lean:117; Function.lean:250; DeltaZero.lean:278.
- Record and fingerprints: six layers and all section ids retained; 29 classifications inspected against main, including 25 editorial and four strengthened; the restored Check is already on main.
- Scope of changes: 22 roadmap files and the authorized fingerprint record; PROGRESS.md and STATUS.md arrived from main, with no PR-owned changes outside the named folders.
- Automatic checks: all passed, including the targeted build and supplier-gap check; no failed check set aside. Rerun dependency output: `depcheck: 143 roadmaps, 709 edges, 0 problem(s)`.
- Rerun section output: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` exits 0, with 34 sorry warnings only; a separate probe successfully checks all 48 declaration signatures. The affected signatures retain their hypotheses; no Lean declaration changed, so no new padding probe was needed. Metadata has `core = true`.
- Filed text: none found.

Overlap check: read ConstructibleUniverse, FineStructureOfL, ZeroSharpAndTheCoveringLemma, WeaklyCompactCardinals, MeasurableCardinalsAndUltrapowers, HanfNumbers and Forcing; general transitive-model theory and collapse remain here, forcing syntax in Forcing, ultrapowers in MeasurableCardinalsAndUltrapowers, partition calculus in HanfNumbers, and constructibility/fine structure/sharps in their respective roadmaps. No ownership is added or moved by this update.

Source independence: changed passages only; six rewritten library citations compared with four pinned Tau Ceti files, naming the same declarations without borrowed prose. Two mathematical passages independently checked; their textbook wording was not accessible. Largest share remains Jech, 7 of 15 locators. No layer added, removed or reordered, so the previous arrangement limitation stands.

Research link: Layers 4–5 (collapse, critical points, embeddings of the universe, direct limits) are the tools of the theory of measurable cardinals and ultrapowers after Scott (Kanamori–Magidor 1978, §§2, 17); Layers 0–2 are the transitive-model theory (Jech 2003, Chapter 12) used by forcing. Rests on the README's summary and references.

Scope: mainstream mathematics — the headline targets are textbook theorems of Jech, Set Theory (Springer Monographs in Mathematics, 2003), Kanamori, The Higher Infinite (Springer, 2nd ed., 2009) and Kanamori–Magidor (Lecture Notes in Mathematics 669, Springer, 1978); for each, the sources service confirmed Springer's DOI prefix, but the pages are paywalled. The change only corrects.

## Not verifiable

- Jech (2003), Kanamori (2009), Kanamori–Magidor (1978) and Schindler (2014): the previous review found only paywalled Springer pages; no new legal text was supplied. Textbook wording and exact locators remain uncertified.

## Source issues

- none

## For the human reviewers

- Not tested: Jech, *Set Theory* (2003), carries 7 of the 15 locators and is paywalled; neither its text nor its table of contents was read, so the wording of the changed passages was not compared with it.
