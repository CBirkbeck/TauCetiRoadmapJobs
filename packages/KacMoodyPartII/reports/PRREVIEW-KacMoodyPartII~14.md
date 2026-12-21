# Review of KacMoodyPartII (pull request #7243 at 2a31b30)
**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `97a7d62`, all in `README.md`: the route sentence of 5.5 on (G_l.1)–(G_l.3) and the consumers paragraph "Comparison with canonical bases". Both changes are correct: the first was checked against Kashiwara 1991, §7.2, and the second against `main` and the open CyclotomicHeckeAlgebras roadmap. The previous review had no finding, and this one has none: accepted, with two small corrections (one in untouched text, one on the record of fingerprint changes) and no format note, none blocking. The two coordination points with roadmaps on `main` remain for the human reviewers.

## C01 — Untouched text: the Needs lines of 5.2 and 6.3 and the Dependencies of Layers 5 and 6 list QuantumEnvelopingAlgebras sections without a section sign

The Needs line of 5.2 (`README.md` line 718) reads "QuantumEnvelopingAlgebras 0.3, 3.1", that of 6.3 (line 1007) "QuantumEnvelopingAlgebras 1.2–1.3, 2.2, 3.1–3.2", and the Dependencies paragraphs of Layers 5 and 6 (lines 876 and 1043) are written the same way. This roadmap has sections 2.2, 3.1 and 3.2 of its own, so a tool that reads these lines section by section can take the unsigned `3.1` and `2.2` for this roadmap's and lose the supplier's. The form that cannot be misread is `QuantumEnvelopingAlgebras §§0.3 and 3.1`, `QuantumEnvelopingAlgebras §§1.2–1.3, 2.2 and 3.1–3.2`, and likewise in the two Dependencies paragraphs. This change did not write these lines; carried over from the previous review, for this or a separate pull request.

## C02 — The pull request classifies none of the fingerprint changes it causes

Merged with `main`, this head changes the fingerprint of 58 units of the roadmap (the layers and sections, through the reworded opening material, and 5.2, 5.5, 5.6 and 6.3 through their own text), and the pull request has no record file under `goals/fingerprint-changes/` saying which are editorial and which strengthened. Without it the completion recorded for a unit cannot be carried over or withdrawn on a stated ground; 5.5 and 5.6, which now state the integrality and the characterization for every symmetrizable datum, are the units where the answer matters. The record is written with `tauceti-roadmap fingerprints --pr 7243 --kinds FILE`.

## Previous findings

- none: the previous review, of `97a7d62`, had no finding (R). Its other remarks at this head:
- C01 (description said `Suggested.lean` adds `laurentZ`) — repaired: "`Suggested.lean` adds `exists_integralBasis_irreducible` and moves `laurentZ` before its first use".
- C02 (unsigned QuantumEnvelopingAlgebras sections) — not repaired: "*Needs:* 0.1, 1.2; QuantumEnvelopingAlgebras 0.3, 3.1." Written again as C01 above.
- N01 ("both in review") — repaired: "GeometricKLRAlgebras (its §3.6 and Layer 6) and CyclotomicHeckeAlgebras consume 5.5–5.6 for every symmetrizable datum".
- N02 ((G_l.3) called an isomorphism) — repaired: "The isomorphisms are (G_l.1)–(G_l.2) of §7.2, proved together with (G_l.3) by induction on the height".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.5 route: "(G_l.1)–(G_l.2) isomorphisms, proved together with (G_l.3)" | Kashiwara 1991 §7.2, the three statements; §7.3 opening | (G_l.1), (G_l.2): each "is an isomorphism"; (G_l.3): `G(b) ∈ fᵢⁿU⁻` for `b ∈ f̃ᵢⁿB(∞)`, a membership; §7.3 proves `G_l` from `G_(l−1)` | the sentence is true as written | none |
| 5.5 kernel sentence, which the route feeds (cited by the changed text) | `A₂`, `i = 1`, `n = 1`, degree `α₁+α₂` | `Σ_(k≥1) θ₁^(k) f_A = Aθ₁θ₂`; `ε₁(θ₁θ₂) = 1`, `ε₁(θ₂θ₁) = 0`; right side `Aθ₁θ₂` | holds; uses (G_l.3) as a membership, consistent with the new wording | none |
| Consumers paragraph: the two roadmaps "consume 5.5–5.6" | GeometricKLRAlgebras on `main`; CyclotomicHeckeAlgebras at its open head | GeometricKLRAlgebras cites KacMoodyPartII §5.3 Checks, §6.3, §1.2 and Layer 3 comparison; CyclotomicHeckeAlgebras cites KacMoodyPartII §5.5 twice | true of both; no state of either roadmap asserted | none |
| Needs lines of 5.2, 6.3 (untouched) | ids `3.1`, `2.2`, `3.2` | each is also a section of this roadmap | misreadable | C01 |

The rows for the untouched statements stand as in the previous review, of `97a7d62`.

Supplier citations of the changed sections (5.5, whose route sentence the diff changes; the consumers paragraph has no Needs line):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.5 | KacMoody §2.1 | yes, on `main`: "2.1 Simple reflections and the Weyl group as a Coxeter group" | yes | 5.5 uses `W`, the length `ℓ` and `wλ` for `w = sᵢw'`, `ℓ(w) = ℓ(w') + 1` (extremal vectors); §2.1 defines the simple reflections on `H_Q*`, the Weyl group, the length, and proves stability of `P`. Untouched by the diff. |

The other items of the Needs line of 5.5 (5.2, 5.3, 5.4, 3.5) are this roadmap's own. The consumers paragraph names two roadmaps that use this one, checked in the table above.

- Source locators checked against the text: 4 (Kashiwara 1991 §7.2, (G_l.1), (G_l.2), (G_l.3), at Kashiwara1991 lines 1528–1539; the opening of §7.3 at lines 1540–1541). The other locators of the changed sentence (Lemmas 7.1.1, 7.1.2, 7.3.1, 7.3.4, Proposition 7.4.1, Corollary 7.4.2, Lemmas 7.5.1, 7.5.2, Theorem 7, (6.1.5), (7.3.2), (7.3.4), (7.5.6)) are the same as at `97a7d62`, where they were checked; the diff only reflows them.
- Seeded sample: none of the sampled targets (0.1, 1.2, 1.5, 2.1–2.3, 3.3, 5.6, 6.4, 7.1–7.3, 7.5–7.7) has a changed statement; 5.6 is named by the changed consumers paragraph and its statement is untouched.
- Cross-roadmap citations resolved: KacMoody §2.1 (`main`), the supplier citation of 5.5; mentions: GeometricKLRAlgebras (`main`), CyclotomicHeckeAlgebras (open, a new roadmap).
- Lean: no Lean line changed. `lake env lean` on `Suggested.lean` gives `sorry` as the only warning (14 theorems).
- Automatic checks: all passed. Dependency check: `depcheck: 55 roadmaps, 189 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 66e1f2072b0b (CYCLE, UNRESOLVED and HELD block)`. Nothing changed outside the folder; `metadata.toml` has `core = true`.
- Record against the merge base: no layer or heading removed, retitled or added.
- The pull request's text against this head: the description's sentences on 5.5 ("the induction on the height is §7 ((G_l.1)–(G_l.3) of §7.2)"), on the new consumers paragraph and on `Suggested.lean` agree with the head; nothing left unstated.
- Fingerprints: 58 units change, none classified (C02).

Overlap check: read QuantumEnvelopingAlgebras, KacMoody, QuantumGroupsAtRootsOfUnity, KLRAlgebras, GeometricKLRAlgebras (main) and CyclotomicHeckeAlgebras (open). Shared objects and owners, unchanged by this diff: the freeness of `f_A` and `V_A(λ)` over `A` and the integrality of `G(b)` for every datum, KacMoodyPartII 5.5, with KLRAlgebras and GeometricKLRAlgebras §3.6 giving independent proofs (see the human reviewers' section); nothing else shared.

Source independence: changed passages only. 1 passage (the route sentence of 5.5) compared with 1 source (Kashiwara 1991, §7.2–§7.3), none shared beyond the labels of the statements; largest share Banff, about 69 of 150 locator mentions; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 5's integrality and characterization are Kashiwara 1991, Theorem 7 and Proposition 6.1.1, and Lusztig's canonical basis (Lusztig 1993); the README's Downstream consumers send them to QuantumGroupsAtRootsOfUnity and to the comparison of indecomposable projectives of KLR algebras with canonical bases. Rests on the README and Kashiwara1991.

Scope: mainstream mathematics — the added targets are Kashiwara 1991, Theorem 7 and Proposition 6.1.1 (Duke Math. J. 63, no. 2, 1991; venue read on the scan's first page); the surrounding theory is Kashiwara 1993 (Duke Math. J. 69) and Lusztig 1993 (Birkhäuser, Progress in Mathematics 110, not opened).

## Not verifiable

- Lusztig 1993 (Lemma 24.2.1; Theorem 14.2.3): no legal copy; not touched by this change.
- The description's claim that `negGlobalAt`, `hwGlobalAt` and `integralCanonicalBasis` of `lie-lean` build with only the three standard axioms: the repository was not built.
- Kashiwara 1991 was read through OCR of an image-only scan; the display of (G_l.1) is garbled, and its being an isomorphism was read from the sentence that follows it and from the sentence after (G_l.2) on the inverses of "these isomorphisms".

## Source issues

- none

## For the human reviewers

- KLRAlgebras (main), Scope and its §6.2, says it owns the freeness of `_𝒜f` and `V_𝒜(Λ)` for every symmetrizable datum, "which KacMoodyPartII proves in finite type". After this pull request KacMoodyPartII 5.5 states it for every datum.
- GeometricKLRAlgebras (main) §3.6 says "KacMoodyPartII §6.3 proves this in finite type only" and attributes the leading-coefficient argument to §6.3; that argument is now in KacMoodyPartII 5.6. QuantumGroupsAtRootsOfUnity cites 6.3 for (G1) and (W), which 6.3 now refers to 5.6.
- Kashiwara 1991 was read from the scan on Kashiwara's own page on the RIMS server; this review classed it as the author's own page.
