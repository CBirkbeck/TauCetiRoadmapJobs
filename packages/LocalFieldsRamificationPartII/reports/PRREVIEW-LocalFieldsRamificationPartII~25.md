# Review of LocalFieldsRamificationPartII (pull request #9181 at 9dfa4a8)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding. Since `135ae01` the folder changed only in its two generated files, `PROGRESS.md` and `STATUS.md`, both brought in by the merge of main; `README.md` and `Suggested.lean` are unchanged, and the fingerprint record now carries the current pairs for Layer 5 and §§5.1–5.6. One small correction (on text inherited from main) and two format notes remain, none blocking; nothing is left for a human to decide beyond final approval.

## C01 — Untouched text: README §2.1 and the supplier contracts still leave two descent statements to SchemeAndStackFoundations

In `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, §2.1 (line 593) and the supplier contracts (lines 2033–2039) ask SchemeAndStackFoundations for descent of finite presentation and of étaleness along a faithfully flat source morphism (EGA IV 17.7.5(iv) and 17.7.7) without citing a section that states them, so the étale criterion of §2.1 rests on statements no roadmap owns. These lines are main's, not this pull request's. A separate pull request would state the two results as new sections at the end of SchemeAndStackFoundations Layer 1 and cite them here, or state them in this roadmap.

## N01 — In §5.7(b), `χ` and `γ` each name two things

In `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, lines 1469–1490, `χ^m` is the monomial basis of `A[M]` and `χ : M → Γ` is then the injective additive map of the graded-domain paragraph, while `γ` is the weight on `M` and, in clause (a), a degree. Distinct letters would remove the ambiguity.

## N02 — The README does not name the Lean target of §5.7(b)

`TauCetiRoadmap/LocalFieldsRamificationPartII/Suggested.lean`, line 250, declares `exists_gaussValuation_addMonoidAlgebra`; the README has no occurrence of the name, so a reader cannot match §5.7(b) to its formal statement. Naming it in §5.7(b) would do.

## Deferred findings

- D01 — resolved: the record file now carries the current fingerprint pairs for Layer 5 and §§5.1–5.6; all seven are read as editorial, and each is one.
- D02 — stands

## Previous findings

The review of `135ae01` had no P1 or P2 finding. Its other remarks:

- C01 — repaired: `goals/fingerprint-changes/DefectOfValuedFields-bc7bad19.toml`, lines 58–110, now records `5e5ce9e60ef6 → 2187cd892a64` for §5.1 and `61bb20dbfffb → 4f1170cfe893` for Layer 5, the present transitions (D01).
- C02 — not repaired: deferred (D02). §5.7 is still *Overrings and convex subgroups* at #8690 (README line 1385) and *The graded ring of a valuation and Gauss valuations* at #9170 (line 1441).
- C03 — not repaired: lines 593 and 2033–2039 are unchanged; inherited from main, written again as C01 above.
- N01 — not repaired: §5.7(b) unchanged (N01 above).
- N02 — not repaired: the README still has no occurrence of the name (N02 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `PROGRESS.md` new entry: over a `P`-closed field a subextension of `P`-number degree is trivial (`IsPClosed.eq_bot`, `IsPClosed.finrank_eq_one`) | `K=ℂ`, `P={2}`; `K=ℝ`, `P={2}`, `E=ℂ` | ℂ: only degree `1=2⁰`, `E=⊥`, finrank `1`. ℝ: `[ℂ:ℝ]=2`, `ℂ≠⊥`, so ℝ is not `2`-closed; hypothesis fails | entry agrees with the pinned declarations | none |
| §5.7(b) and `exists_gaussValuation_addMonoidAlgebra` (touched by N01, N02) | trivial `v`, `M=ℕ`, `γ(1)=g<1` multiplicatively; `f=1+X`, `h=X` | `w(f)=max(1,g)=1`; `w(h)=g`; `w(fh)=max(g,g²)=g=1·g`; `w'(X)≤g`, `w'(1)≤1` give `w'(f)≤1` | multiplicative and maximal; README minima are Lean maxima | none |
| Fingerprint kinds of Layer 5, §§5.1–5.6 | base and head text of Layer 5 | only the Dependencies paragraph gains one sentence on §5.7's inputs; §§5.1–5.6 statements identical; 0 deletions | editorial is right for all seven | none |

The rows for untouched statements stand as in the previous review, of `135ae01`.

- Change since `135ae01` in the folder: 49 lines, all in `PROGRESS.md` (5 added) and `STATUS.md` (22 replaced); against the merge base both files show no difference, so they are main's text. `README.md` and `Suggested.lean`: no difference since `135ae01`.
- Against the merge base the folder has 152 insertions and no deletion (README 135, Lean 17): all seven layers and every item retained; one Lean declaration added. `metadata.toml` has `core = true`.
- Pinned declarations opened: `IsPClosed`, `IsPClosed.finrank_eq_one`, `IsPClosed.eq_bot`, `IsSeparablyPClosed.finrank_eq_one` in Tau Ceti `TauCeti/FieldTheory/PExtension/Closed.lean`; the status file's seven layer ids (Layer 0 to Layer 6) match the README's layer headings.
- Elaboration of `Suggested.lean`: succeeds, twelve `sorry` warnings and nothing else. The worker's targeted build passes.
- Dependency check: `depcheck: 160 roadmaps, 1122 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against fb0459e8f4e0 (CYCLE, UNRESOLVED and HELD block)`.
- Supplier gaps: none new; the two inherited from main are C01. Outside the five folders of the pull request and its fingerprint record, the diff against main is empty.
- Pull request text: title and description read against this head; every sentence about this folder (one theorem appended to its `Suggested.lean`, the Dependencies, supplier-contract, consumer and reference lines for §5.7, the three adders of §5.7 and their order) still holds. No sources were re-read: the diff adds no locator.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | this layer's *The graded ring of a valuation and Gauss valuations* | yes, at #9170, README line 1441 | yes, as in the review of `135ae01` | unchanged passage; no changed section cites another roadmap |

Overlap check: read DefectOfValuedFields, GaloisCharacterizationOfPadicallyClosedFields, RamificationOfCompleteDiscretelyValuedFields as in the review of `135ae01`; the change adds no object, so nothing new is shared. Owners as before: DefectOfValuedFields the arbitrary-height theory, this roadmap the height-one comparison and §5.7, RamificationOfCompleteDiscretelyValuedFields the complete discrete theory. No cited id is dropped by an open pull request and no second copy appears.

Source independence: changed passages only. The 49 changed lines are generated progress and status text with no source locator; 0 passages to compare with sources. The largest source overall remains temkin17, as in the previous review; contents not compared anew, since no layer was added, removed or reordered.

Research link: §5.7 is the graded algebra of a valuation and its transcendence degree (Teissier 2003, §2.3 and Proposition 3.5, after Spivakovsky and Piltant), a tool of the valuative approach to local uniformization; the roadmap's tameness theorem is the input of Temkin 2017. Rests on the README and on Teissier 2003 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Annals of Mathematics 186 (2017), 97–126, verified from the print's own header. §5.7 rests on Teissier, Fields Institute Communications (AMS, 2003), with the series named on the arXiv text's header. No cited author matches the pull request's author.

## Not verifiable

- The previous review's source limitation for §5.7(b) and the first two clauses of (c) stands: these unchanged clauses have derivations, but no refereed locator was certified for them.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder flags the README and `Suggested.lean` of SaturationAndQuantifierElimination; that folder is one of this pull request's own and has a review of its own.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
