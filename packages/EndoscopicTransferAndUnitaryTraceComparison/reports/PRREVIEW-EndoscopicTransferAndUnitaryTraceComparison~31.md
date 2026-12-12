# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 129 lines changed since `6f088b9`. Accepted, with two small corrections and one format note, none blocking. The change is a merge of `main` (which brings §2.17, the split of the weighted orbital terms out of §11.0a, and five added supplier citations, all identical to `main`'s text) and the pull request's own renumbering of its centralizer citation from ReductiveGroups §7.1 to §7.5, which resolves and states what §1.3 uses. The description still does not mention the handover of §1.3's centralizer facts (C01) and names no order with the other open pull request that changes this README (C02). Two points are left for the human reviewers, carried from the previous review.

## C01 — The description does not say that the centralizer facts of §1.3 are no longer targets of this roadmap

Carried from the previous review; the description is unchanged on this point. On `main`, §1.3 has the reductivity of `G_δ⁰`, the connectedness of `G_δ` for simply connected `G_der` and the torus criterion for strongly regular elements as its own targets ("The centralizer facts used here are also targets"). At this head the paragraph (line 142) reads "These facts are not targets of this section" and takes them from ReductiveGroups §7.5 (a), (c), (d), (e); the *Needs:* lines of §§10.1 and 10.25 also gain ClassicalArithmeticCompletion §7.12b and GL2AutomorphicRepresentationsAndTransfer §R16.0.1. The description mentions this folder only for §10.26a, and the centralizer move only from the side of OrbitMeasuresOnAdelicGroups 4.1 and of the sections added to ReductiveGroups.

A sentence such as the following would be right: "In EndoscopicTransferAndUnitaryTraceComparison, §1.3 keeps the statements on centralizers of semisimple elements and now consumes them from ReductiveGroups §7.5 instead of proving them; §§10.1 and 10.25 cite ClassicalArithmeticCompletion §7.12b and GL2AutomorphicRepresentationsAndTransfer §R16.0.1 for the Weil–Deligne local constant."

## C02 — Another open pull request changes this README, and the description states no order between the two

The open pull request "Close 111 declared supplier gaps of the automorphic forms and representations roadmaps" (#4856, same author) also revises `TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/README.md`: at its head it adds sections after §2.17 and in Layers 4, 7 and the worked examples, and edits the supplier-contract bullets next to the ReductiveGroups bullet this pull request rewrites (this head's lines 5499–5503), so the two heads do not merge cleanly. Whichever merges second must be rebased, and a reader of either description cannot tell which.

One sentence in the description would settle it, for example: "This pull request and the supplier-gap pull request both revise EndoscopicTransferAndUnitaryTraceComparison; the second to merge is rebased on the first, and neither restates the other's changes."

## N01 — In §10.26a (line 4055), "the constituents of `V−(dim V)·1`" has no constituents when `V` is a sum of trivial characters

Carried unchanged. Read as a virtual representation, `V−(dim V)·1` is then zero, so "the largest break" is a maximum over nothing; with `V=1` and `χ` unramified the conclusion `(V⊗χ)^{I_F}=0` would fail. The *Hypotheses* paragraph and the first Check fix the intended reading. Wording such as "the largest break of the constituents of `V` and of the trivial character" would say it in the statement.

## Previous findings

The previous review (of `6f088b9`) had no finding; its small correction and its format note are accounted for here.

- C01 (description silent on §1.3's centralizer facts) — not repaired: the description still names this folder only for §10.26a; line 142 now reads "These facts are not targets of this section" with ReductiveGroups §7.5; raised again as C01.
- N01 (§10.26a, constituents of `V−(dim V)·1`) — not repaired: line 4055 unchanged; raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / supplier or source) | Result | Change |
|---|---|---|---|---|
| §1.3 centralizer facts, now cited as ReductiveGroups §7.5 (changed) | §7.5 (a), (c), (d), (e) at this head; `PGL₂`, `diag(1,−1)`; regular `s` in a torus | (a) `C_G(s)°` reductive, roots `{α: α(s)=1}`; (c) connected if `G^der` simply connected; (d) commutative ⇒ maximal torus; (e) defined over `k`. `PGL₂`: 2 components, `G^der` not s.c. | each clause stated where cited | none |
| §2.17 weight Check (moved from §11.0a; `main`'s text) | rank-one weight space, lattice covolume 1; projections `{0,1}` and `{0,0}` | hull `[0,1]` length 1; hull `{0}` length 0; constant weight 1 gives 1, 1 | Check true and separates the two models | none |
| §2.17 bound `N(G)=sup(ψ(rank G),dim G)` against §11.0a and §11.0c Checks | `GL₁`, `GL₂`, `GL₄` | `ψ(1)=2`, `N=2`, `p>3`; `ψ(2)=6` (φ(6)=2, φ(d)>2 for d>6), `N=6`, `p>7`; `ψ(4)=12`, `dim=16`, `N=16`, `p>17` | agrees with the Checks of §§11.0a, 11.0c | none |
| §§4.10b, 11.0a, 11.0b *Needs:* after the split | order of sections | §4.10b → §2.17 (Layer 2); §11.0a → §§2.17, 4.10b; §11.0b → §§2.17, 11.0a; no Layer 4 line cites §11.0a | no cycle; every in-README pointer to §2.17 or §11.0a lands on the section that states the thing | none |
| Kottwitz surjectivity citation, now ReductiveGroupsPartII §RG2.4.5 | RG2.4.2 and RG2.4.5 at this head | *kottwitz-quotient* under RG2.4.2 (README line 5491); *kottwitz-rational-surjectivity* under RG2.4.5 (line 6414): `κ_G: G(E)→(π₁(G)_I)^σ` surjective | each label under the section now cited | none |
| §10.26a hypothesis (untouched) | `V=1`, `χ` unramified | `V−(dim V)·1=0`: no constituents; `(V⊗χ)^{I_F}=V≠0` | wording, fixed by the Hypotheses paragraph | N01 |

The rows of the previous review for untouched statements stand as in that review, of `6f088b9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 | ReductiveGroups §7.5 (a), (c), (d), (e) | yes, "7.5 Centralizers of semisimple elements", at this head (added by this pull request) | yes | over an algebraically closed field of any characteristic; (e) gives the descent to `F`; also cited at line 142 and in the supplier contracts (line 5501) |
| §1.3 | ReductiveGroups Layers 2, 4, 6, 7, 8 | yes, all five layer headings | yes | unchanged part of the line; the line glosses Layer 8 as "Isogeny and existence theorems", the heading is "split groups and pinnings" (its guide calls it classification and existence) |
| §1.6 | ReductiveGroups Layer 7; §§9B, 9B.3, 9B.9 | yes: "Layer 7: structure theory", "9B. Pinned groups and their explicit carriers", "9B.3 Pinned comparison", "9B.9 Elementary subgroups and further pinned constructions" | yes | §9B.9 is the added citation: identification of explicit carriers with the pinned groups |
| §1.6 | ReductiveGroupsPartII §RG2.1.5 | yes, "RG2.1.5 arithmetic invariants: π₁, z-extensions and the Kottwitz homomorphism" | yes | the `z`-extension used to reduce to simply connected derived group |
| §1.6 | ProfiniteCohomology Layer 9 | yes, "Layer 9: the Galois interface: Hilbert 90 and Kummer theory" | yes | Hilbert 90 for the induced torus of the `z`-extension |
| §1.12 | ReductiveGroupsPartII §§RG2.1.5, RG2.3.7, RG2.4.2, RG2.4.5 | yes, all four ("Lang's theorem and lifting"; "Iwahori–Bruhat decomposition, the affine Tits system and double cosets"; "positive-level intersections, Frobenius-fixed lifting and rational surjectivity") | yes | *kottwitz-quotient* is under RG2.4.2 and *kottwitz-rational-surjectivity* under RG2.4.5, as the line says; same ids in Layer 1 Dependencies (line 565) and the contracts (lines 5447, 5501) |
| §2.17 | AutomorphicSpectralTheory §§6.10, 6.15 | yes, "6.10 Weighted orbital integrals", "6.15 Invariantization by Levi recursion" | yes | ordinary (untwisted) case, extended here to twisted spaces |
| §3.3 | ReductiveGroups Layers 2, 7; §§9B, 9B.3, 9B.9 | yes, as in the row of §1.6, and "Layer 2: Lie algebra and the adjoint representation" | yes | §9B.9 is the added citation |
| §3.4 | ReductiveGroups Layer 2; §§9B, 9B.3, 9B.9 | yes, as above | yes | §9B.9 is the added citation |
| §6.4 | AutomorphicSpectralTheory §§7.0a–7.0b, 7.3 | yes, "7.0a Cyclic twisted objects and normalized characters", "7.0b Local matching and twisted character transfer", "7.3 Unitary and residual-Speh Shintani lift" | yes | §7.3 is the added citation: Shintani identity for irreducible unitary `π`, Speh lifting formula |
| §6.4 | ReductiveGroupsPartII §RG2.5.1 | yes, "RG2.5.1 the dual group and its Galois action" | yes | unchanged part of the line |
| §6.12 | AutomorphicSpectralTheory §§7.0a–7.0b, 7.3 | yes, as in the row of §6.4 | yes | §7.3 added for the unitary and residual classes |
| §6.12 | SmoothRepresentationsOfLocalGroups §SR.3.3 | yes, "SR.3.3 Tempered representations and the conditional Langlands classification" | yes | §6.12 keeps SR.3.3's tempered-support hypothesis, as that section states it; unchanged part of the line |
| §7.1 | PELModuli §§M2.1, M2.3, M2.6, M2.8, M2.9 | yes: "Rigidity of polarized automorphisms", "No automorphisms at neat level", "Formal smoothness at good primes", "Representability and smoothness", "The universal family at neat level" | yes | unchanged part of the line; titles agree with the glosses |
| §7.1 | AbelianSchemesAndArithmeticModuli Layer A1; §§A2.4, A2.5, A2.6, A2.8 | yes: "Layer A1: Rigidity and normalized line bundles"; "Ample cohomology, Riemann–Roch and the degree of `φ_L`", "Polarizations", "Representatives and the graph bundle", "Projective presentations over normal bases" | yes | unchanged part of the line |
| §7.1 | AlgebraicModuliForArithmeticGeometry §2.1 | yes, "2.1 Hilbert families and graph parameters" | yes | `Hilb^P` of fixed Hilbert polynomial, used for the bounded Hilbert presentation; unchanged part of the line |
| §7.1 | SchemeAndStackFoundations §§1.2–1.6, 1.14a | yes, 1.2 to 1.6 (descent of quasi-finite morphisms to quotients by étale equivalence relations) and "1.14a Artin's bootstrap and fppf descent of algebraic spaces" | yes | §1.14a is the added citation; same in Layer 7 Dependencies (line 2913) |
| §11.0a | AutomorphicSpectralTheory §§6.10, 6.15 | yes, as in the row of §2.17 | yes | — |
| §11.0a | ReductiveGroupsPartII §RG2.3.6 | yes, "RG2.3.6 Moy–Prasad filtrations" | yes | the line's gloss is "Moy–Prasad lattices" |
| §11.0b | AutomorphicSpectralTheory §§6.10, 6.15 (written AS.6.10, AS.6.15) | yes, as in the row of §2.17 | yes | — |
| §11.0c | AutomorphicSpectralTheory §§6.6, 6.12–6.16 (written AS.6.6, AS.6.12–AS.6.16) | yes: "6.6 Coarse trace formula", "6.12 Fine geometric expansion", "6.13 Fine spectral expansion", "6.14 Almost compact invariant Fourier spaces", 6.15, "6.16 Invariant trace formula" | yes | unchanged part of the line |

- Cross-roadmap citations resolved: every roadmap citation of the *Needs:* lines of the changed sections (§§1.3, 1.6, 1.12, 2.17, 3.3, 3.4, 6.4, 6.12, 7.1, 11.0a, 11.0b, 11.0c; §4.10b cites none), 21 rows in 9 roadmaps, each heading opened at this head; the ids the change adds are ReductiveGroups §§7.5, 9B.9, ReductiveGroupsPartII §RG2.4.5, AutomorphicSpectralTheory §§6.10, 6.15, 7.3 and SchemeAndStackFoundations §1.14a. ReductiveGroups §7.5 is defined only at this head; `main` ends Layer 7 at §7.4.
- Supplier text read: ReductiveGroups §7.5 statement and route; ReductiveGroupsPartII *kottwitz-rational-surjectivity*; AutomorphicSpectralTheory §7.3 opening.
- Source locators checked against the text: 0 new. No seeded target lies in a passage this pull request changes; §2.17 and the reduced §11.0a are word for word `main`'s text (the folder differs from `main` by 53 lines, none of them in §2.17 or Layer 11).
- Roadmap as record: against the merge base no heading is removed or retitled and one is added (§10.26a); §11.0a and §2.17 have the same headings on `main`; `Suggested.lean` is unchanged since `6f088b9`.
- Changes outside the folder: all lie in the pull request's own roadmap folders or family index files; nothing outside `TauCetiRoadmap/`.
- Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII; nothing shared by the change. Weighted orbital integrals: ordinary case owned by AutomorphicSpectralTheory §6.10, twisted extension by §2.17 here, which cites it. Centralizers of semisimple elements: owner ReductiveGroups §7.5, cited by §1.3. The pull request drops no id of this roadmap and cites none that an open pull request drops; one other open pull request changes this README (C02).
- Automatic checks: the worker's run passed every check. Dependency check output: `depcheck: 37 roadmaps, 188 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean` gives no output; the file declares nothing (its docstring names every headline as not statable), so there is nothing to `#check` or probe.

Source independence: changed passages only; 0 passages compared, since the lines this pull request changed since `6f088b9` are section ids of other roadmaps and the remaining changed text is `main`'s own, merged in. Largest share of the linked locators: Shin, *Galois representations arising from some compact Shimura varieties*, 29 of 455; contents not compared, since the pull request adds, removes and reorders no layer.

Research link: §10.26a is Deligne–Henniart's twist formula for local constants (1981). §10.27 uses it in Henniart's highly ramified argument, by which the trace-defined local Langlands correspondence for `GL_n` (Scholze, cited in §10.1) is shown to match pair `ε`-factors. Rests on README §§10.1 and 10.27 and on DeligneHenniart1981 lines 19–30.

## Not verifiable

- Jacquet–Shalika 1985, cited in an untouched paragraph of §10.27 (line 4083): the linked copy is on a personal web space whose owner the link does not establish as an author, so it was not opened.

## Source issues

- none

## For the human reviewers

- Record: §1.3 on `main` has the centralizer facts as its own targets; this head keeps the statements and consumes them from ReductiveGroups §7.5 (line 142). No recorded decision names this handover. ReductiveGroupsPartIII (README line 984, on `main`) still cites §1.3 for the reductivity.
- Licence: the README links Jacquet–Shalika, *A lemma on highly ramified ε-factors* (§10.27, line 4083; References), to a Columbia mathematics web space under `~hj`; whether that is an author's page was not settled, and the copy was not read.
