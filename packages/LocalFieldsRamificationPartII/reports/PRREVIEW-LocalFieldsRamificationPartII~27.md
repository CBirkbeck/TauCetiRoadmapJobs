# Review of LocalFieldsRamificationPartII (pull request #9181 at 078d2a2)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding. Since `9dfa4a8` the folder did not change (0 lines); the one commit since removes a leftover conflict marker in DerivedDeRhamCohomology. The pull request's title and description were read against this head, and every sentence about this folder and about the shared section numbers holds. One small correction (on text inherited from main) and two format notes remain, none blocking; nothing is left for a human to decide beyond final approval.

## C01 — Untouched text: README §2.1 and the supplier contracts still leave two descent statements to SchemeAndStackFoundations

In `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, §2.1 and the SchemeAndStackFoundations subsection of the supplier contracts ask that roadmap for descent of finite presentation and of étaleness along a faithfully flat source morphism (EGA IV 17.7.5(iv) and 17.7.7) without citing a section that states them, so the étale criterion of §2.1 rests on statements no roadmap owns. These lines are main's, not this pull request's. A separate pull request would state the two results as new sections at the end of SchemeAndStackFoundations Layer 1 and cite them here, or state them in this roadmap.

## N01 — In §5.7(b), `χ` and `γ` each name two things

In `TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`, §5.7(b) (lines 1469–1490), `χ^m` is the monomial basis of `A[M]` and `χ : M → Γ` is then the injective additive map of the graded-domain paragraph, while `γ` is the weight on `M` and, in clause (a), a degree. Distinct letters would remove the ambiguity.

## N02 — The README does not name the Lean target of §5.7(b)

`TauCetiRoadmap/LocalFieldsRamificationPartII/Suggested.lean`, line 250, declares `exists_gaussValuation_addMonoidAlgebra`; the README has no occurrence of the name, so a reader cannot match §5.7(b) to its formal statement. Naming it in §5.7(b) would do.

## Deferred findings

- D02 — stands

## Previous findings

The review of `9dfa4a8` had no P1 or P2 finding. Its other remarks:

- C01 — not repaired: §2.1 and the SchemeAndStackFoundations contracts are unchanged; inherited from main, written again as C01 above.
- N01 — not repaired: §5.7(b) unchanged (N01 above).
- N02 — not repaired: the README still has no occurrence of the name (N02 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.7(b) and `exists_gaussValuation_addMonoidAlgebra`, which the description cites as the one theorem appended (touched by N01, N02) | `M=ℤ/2`, trivial `v`, `γ=0`; `f=0`; `M=ℕ`, `γ(1)=g<1`, `f=1+X`, `h=X` | `(1+χ)(1−χ)=1−χ⁰=0` with both factors of value `0`: fails without unique sums. `f=0`: empty sup `=0=w(0)`. `w(fh)=max(g,g²)=g=1·g` | multiplicative under `UniqueSums`, false without; README minima are Lean maxima | none |
| §5.7(c), the formula `trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v` the description attributes to #9170's section | `K=k(t)`, `t`-adic | `gr_v K = k[τ,τ⁻¹]`, trdeg `1`; `rr(ℤ)=1`, `trdeg_k k = 0`; `1 = 1+0` | agrees with clause (c) of that section at #9170 | none |

The rows for untouched statements stand as in the previous review, of `9dfa4a8`.

- Change since `9dfa4a8`: 0 lines in the folder; outside it, two deleted lines of `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` (a conflict marker and a blank line before the Layer 0 Examples). Against the merge base the folder has 152 insertions and no deletion; all seven layers and every item retained; `metadata.toml` has `core = true`.
- Pull request text, read against this head: five sections added to suppliers (LocalFieldsRamificationPartII §5.7; SaturationAndQuantifierElimination §3.5; DerivedDeRhamCohomology §0.28; DefectOfValuedFields §§2.7 and 8.5), found under those ids; one theorem appended to this folder's `Suggested.lean` and three to SaturationAndQuantifierElimination's, none to the other two; this README's Layer 5 Dependencies, supplier contracts, downstream consumers (the new roadmap and DefectOfValuedFields §2.7) and references (Teissier 2003) carry the lines described; the five places said to mention §5.7 do. No sentence contradicted, no change of this folder unstated.
- Cross-roadmap facts of the description resolved at the open heads: #9170 (`c21305b`) has §5.7 *The graded ring of a valuation and Gauss valuations* in this README (line 1441), DerivedDeRhamCohomology §0.29 and DefectOfValuedFields §8.5; #8690 (`ae1cb72`) has §5.7 *Overrings and convex subgroups* (line 1385); main has DerivedDeRhamCohomology §0.27; #9143's README cites clause (f) of *p-bases of rings*.
- Elaboration of `Suggested.lean`: succeeds, twelve `sorry` warnings and nothing else. The worker's targeted build passes.
- Dependency check: `depcheck: 160 roadmaps, 1122 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against fb0459e8f4e0 (CYCLE, UNRESOLVED and HELD block)`.
- Supplier gaps: none new; the two inherited from main are C01. Fingerprints: the seven transitions of this folder (Layer 5, §§5.1–5.6) are recorded and read as editorial; the only change to them is one Dependencies sentence on §5.7's inputs, so editorial is right. Outside the five folders of the pull request and its fingerprint record, the diff against main is empty.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.7 | this layer's *The graded ring of a valuation and Gauss valuations* | yes, at #9170, README line 1441 | yes: graded ring, symbols, transfer of independence, clause (c) formula, clause (e) | unchanged passage; no changed section cites another roadmap |

Overlap check: read DefectOfValuedFields, GaloisCharacterizationOfPadicallyClosedFields, RamificationOfCompleteDiscretelyValuedFields as in the review of `9dfa4a8`; the change adds no object, so nothing new is shared. Owners as before: DefectOfValuedFields the arbitrary-height theory, this roadmap the height-one comparison and §5.7, RamificationOfCompleteDiscretelyValuedFields the complete discrete theory. No cited id is dropped by an open pull request and no second copy appears.

Source independence: changed passages only. No line of the folder changed since `9dfa4a8`; 0 passages to compare with sources. The largest source overall remains temkin17, as in the previous review; contents not compared anew, since no layer was added, removed or reordered.

Research link: §5.7 is the graded algebra of a valuation and its transcendence degree (Teissier 2003, §2.3 and Proposition 3.5, after Spivakovsky and Piltant), a tool of the valuative approach to local uniformization; the roadmap's tameness theorem is the input of Temkin 2017. Rests on the README and on Teissier 2003 as read.

Scope: mainstream mathematics — valuation theory. The headline tameness theorem is Temkin, Annals of Mathematics 186 (2017), 97–126, verified from the print's own header. §5.7 rests on Teissier, Fields Institute Communications (AMS, 2003), with the series named on the arXiv text's header. No cited author matches the pull request's author.

## Not verifiable

- The earlier reviews' source limitation for §5.7(b) and the first two clauses of (c) stands: these unchanged clauses have derivations, but no refereed locator was certified for them.
- The description's sentences about the contents of DefectOfValuedFields §8.5 and of SaturationAndQuantifierElimination §§1.3 and 2.2 were not read against those folders here; each has a review of its own.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder flags the README and `Suggested.lean` of SaturationAndQuantifierElimination; that folder is one of this pull request's own, its edits to existing lines are stated in the description, and it has a review of its own.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
