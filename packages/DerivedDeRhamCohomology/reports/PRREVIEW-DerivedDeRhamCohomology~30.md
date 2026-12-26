# Review of DerivedDeRhamCohomology (pull request #9170 at 3420867)
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `73c8dcc`. Accepted: both repairs are correct. Clause (b) of §0.27 no longer asks for `[CharP B p]` in Lean and its prose now says "a `k`-algebra (so `p = 0` in `B`)", which is true and makes the statement apply to `K⟦T⟧` with no instance supplied by hand; the new consumer sentence for DefectOfValuedFields §8.5 matches what that section uses. No finding; three small corrections (one on the pull request's description, one on untouched text in §0.23, one on the shared id §0.27), no format notes, nothing left for a human to decide.

## C01 — The description says that the pull request of ResolutionInPositiveCharacteristicPartVI (#9165) also adds a §0.27 to DerivedDeRhamCohomology; at its head it does not

The description reads "DerivedDeRhamCohomology §0.27 by #7897, #9143 and #9165 (ResolutionInPositiveCharacteristicPartV, PartVII and PartVI) and by #9181". At the heads read for this review, #7897 adds "0.27 p-bases of local rings and regularity over a perfect field", #9143 "0.27 Intersections and the Frobenius chain of a p-independent family" and #9181 "0.27 p-bases of rings", while #9165 (at `00fcf61`) changes nothing in `TauCetiRoadmap/DerivedDeRhamCohomology/`: its README ends Layer 0 at §0.26. The description's own shared-folders list agrees (`DerivedDeRhamCohomology`: #7897 → this pull request → #9181 → #9143). The sentence would be right as "DerivedDeRhamCohomology §0.27 by #7897 and #9143 (ResolutionInPositiveCharacteristicPartV and PartVII) and by #9181". Everything else the description says of this folder holds at this head: one section added at the end of Layer 0, three declarations appended, and consumer entries for ResolutionInPositiveCharacteristicPartIII and for DefectOfValuedFields §8.5.

## C02 — §0.27 of this roadmap is also added, with other content, by three other open pull requests; the second to merge renumbers its addition and its citations

ResolutionInPositiveCharacteristicPartV (#7897), PartVII (#9143) and PartII (#9181) each add a different §0.27 to this README. The description fixes the order (PartV first, then this pull request, whose section takes the next free id, with ResolutionInPositiveCharacteristicPartIII's citations following); DefectOfValuedFields §8.5 cites the section by its title and needs no change. Nothing is stated twice: none of the three states the Jacobian criterion, the unique lift into a complete algebra or the equivalence of clause (c) as a target.

## C03 — Untouched text: README §0.23 (lines 296–334) and `Suggested.lean` (lines 49–85): the pinned Tau Ceti now proves §0.23, which should name the declarations instead of restating them with `sorry`

For a separate pull request; this change leaves §0.23 alone, and it is unchanged since the previous review. At the Tau Ceti pin, `TauCeti.IsPBasis` and `TauCeti.isPBasis_iff_fintype` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (`TauCeti/RingTheory/Kaehler/PBasis.lean`), `TauCeti.finiteDimensional_kaehlerDifferential_iff`, `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential`, `TauCeti.exists_isPBasis` and `TauCeti.IsPBasis.finite_iff_finiteDimensional` realise the section. §0.23 keeps its statement and gains an *In Tau Ceti:* line naming these, and `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff` leave `Suggested.lean`.

## Previous findings

The previous review, of `73c8dcc`, had no finding; its four small corrections are accounted for.

- C01 — repaired: the Lean statement of 0.27(b) has no `[CharP B p]`; prose and docstring read "a `k`-algebra (so `p = 0` in `B`)". The application to `PowerSeries K` now elaborates with no extra instance. No new problem.
- C02 — repaired: "DefectOfValuedFields §8.5 uses the p-bases of fields of §0.23, and clause (c) of §0.27 to count the members of p-bases of a function field over a perfect field, of its residue field and of a subfield of that residue field."
- C03 — not a repair of this folder (the shared id §0.27): written again as C02, with the list of pull requests as it is now (three, not four); the description's list is C01.
- C04 — not repaired, and not this pull request's text: written again as C03, `Untouched text:`.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.27(b) without `CharP B p` | `B = 0` (any `I`) | `B/I = 0`; exactly one `k`-algebra map `K → 0` (`1 ↦ 1 = 0`); it lifts `φ` and sends `x_i` to `b_i = 0` | exists and unique: true | none |
| 0.27(b), `I = ⊤` | `IsAdicComplete ⊤ B` | Hausdorff: `⋂ ⊤^n = ⊤ = 0`, so `B = 0`; reduces to the row above | true (was excluded by the old binder) | none |
| 0.27(b), `I = 0` | any `k`-algebra `B` | `B/I = B`, `ψ = φ`, `b_i = φ(x_i)` forced | true | none |
| "so `p = 0` in `B`" | `k ⊆ K`, `char K = p` | `(p : k) = 0` since `k → K` is injective; `(p : B) = algebraMap(p) = 0`; `(n : B)` a unit for `p ∤ n` unless `B = 0` | true; equals old hypothesis exactly when `B ≠ 0` | none |
| 0.27(b) route, square-zero step | `B = K[ε]/ε²`, `φ = id`, `b = (t+ε)`, `K = k(t)` | `(a+ε)^p = a^p + p·a^(p−1)ε = a^p` uses only `p = 0` in `B`; `ψ(f) = f + f′ε` | route needs `p·B = 0`, which the `k`-algebra gives | none |
| 0.27(b) Lean on `K⟦T⟧` | `B = PowerSeries K`, `I = span {X}` | `existsUnique_lift_of_isPBasis p k K (PowerSeries K) _ hx φ b hb` elaborates, no `CharP K⟦X⟧ p` | README = Lean; consumer's use direct | none |
| README (b) = Lean (b) | `#check @` of the declaration | binders: `Field k`, `PerfectField k`, `Field K`, `CharP K p`, `Algebra k K`, `CommRing B`, `Algebra k B`, `IsAdicComplete I B`; conclusion `∃! ψ`, lifts `φ`, `ψ (x i) = b i` | clause by clause equal | none |
| consumer sentence for DefectOfValuedFields §8.5 | §8.5 route at this head | §0.23: definition and `f = p^s`; clause (c): for `K/k` in (a), for `κ_K/k` in (b ⇐), for `L = k(ȳ) ⊆ κ_K` in (b ⇒) | three counts, as the sentence says | none |

The rows of the previous review for the untouched statements (0.27(a), 0.27(c), their Checks and routes, §0.23) stand as in the previous review, of `73c8dcc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.27 | §0.23 (this roadmap) | yes | yes: finite p-bases and their characterisation by differentials | *Needs:* line unchanged by the diff; no other roadmap cited |
| consumer entry | DefectOfValuedFields §8.5 | yes, at this head | its *Needs:* cites §0.23 and the section of Layer 0 by title; route uses clause (c) three times | consumer citation |
| consumer entry | ResolutionInPositiveCharacteristicPartIII §§2.1, 2.4, 3.2, 4.1 | yes, at this head | §3.2 step 1 uses clause (b) for `τ : K → K⟦T⟧`; no use relies on a `CharP` hypothesis on `B` | unchanged entry, affected statement |

- Changed passages read: 2 in the README (clause (b), line 420; the consumer sentence, lines 5408–5410), 2 in `Suggested.lean` (docstring and binders of `existsUnique_lift_of_isPBasis`). Seeded sample: none of the fifteen sampled targets lies in the changed or affected text. No section, target or source added.
- Library at the pins: Mathlib's adic-completeness instance for `PowerSeries` used by the probe (it elaborated); the two Tau Ceti p-basis files named in C03 are present.
- Cross-roadmap: DefectOfValuedFields §8.5 (lines 1553–1605) and ResolutionInPositiveCharacteristicPartIII's citations of §0.27 read at this head; the Layer 0 headings of this README at the heads of #7897, #9143, #9165, #9181 read (C01, C02).
- Automatic checks: all passed at this head. My runs: "depcheck: 169 roadmaps, 952 edges, 0 problem(s)"; "sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD block)". No change outside the four roadmap folders of the pull request. No fingerprint of an existing unit of this folder changes.
- Elaboration: `lake env lean` of `Suggested.lean` gives eleven `sorry` warnings and nothing else. One-tactic probe (`simp [IsPBasis]`, `rfl`, `aesop`) does not close the changed theorem.
- Record: no layer or item removed, retitled or renumbered; §0.27 remains the last unit of Layer 0.
- Filed text: none found.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology; nothing shared. The other open additions of a §0.27 are to this same roadmap, which owns them all (C02).

Source independence: changed passages only; 3 passages (the reworded clause (b), its docstring, the consumer sentence) compared with 1 source, Stacks Project Tag 07P2 as cited in §0.23, none shared; the changed text cites no source; largest share of the README's locators Bhatt12; contents not compared, since no layer is added, removed or reordered.

Research link: §0.27 extends the p-basis theory of §0.23 (Matsumura, Commutative Ring Theory, §26; Stacks Tag 07P2), which Layer 0 uses for F-finiteness; the roadmap's headline targets are the derived de Rham comparisons and the description of `A_cris` of Bhatt, 2012. Rests on the README's Summary and sources.

Scope: mainstream mathematics — §0.27 states textbook p-basis theory of fields of characteristic p: Matsumura, Commutative Ring Theory, Cambridge University Press, 2nd ed. 1989, §26 (cited in §0.23; not opened), and Stacks Project Tag 07P2 (opened). No cited work is by the pull request's author; a maintainer has decided the pull request is in scope.

## Not verifiable

- Matsumura, *Commutative Ring Theory*, §26 (cited in §0.23): no legal copy found; the changed passages cite no source and were checked directly, so no stated result depends on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
