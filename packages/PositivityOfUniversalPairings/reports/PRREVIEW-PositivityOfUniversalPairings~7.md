# Review of PositivityOfUniversalPairings (pull request #7249 at 8ad644b)
**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the seven lines changed since `b076030`. The one changed passage, the sentence in Downstream consumers on what TopologicalQuantumFieldTheories leaves to this roadmap, now says "in dimensions at most four" and agrees with that roadmap's own scope paragraph at its head and with this roadmap's Scope and ownership. The previous review had no finding; its two small corrections and one format note are not yet applied and are written again, none blocking, with its one question. The human reviewers are left the same three points as before.

## C01 — §8.3 lets the two end identifications of `T² × [0, 1]` differ by any `φ ∈ GL(2, ℤ)`, but its case list covers only `SL(2, ℤ)`

A reader checking that the first family is exhaustive finds no case for `φ = diag(1, −1)` or the swap `[[0, 1], [1, 0]]`: neither is `±I`, of order 3, 4 or 6, parabolic, nor an orientation-preserving Anosov map (line 753). These cannot occur: two elements of the oriented `Ṁ(S)` differ by an orientation-preserving identification, so `φ ∈ SL(2, ℤ)`, and there the list is complete. Writing `φ ∈ SL(2, ℤ)` fixes it; the same applies to the identifications of `∂K̃` in the second family.

## C02 — `metadata.toml` does not say that the roadmap is core

The file holds only `topic = "math.GT"`. The roadmap is geometric topology, a core area, and the neighbouring roadmaps on main (GeometricTopology, GraphManifolds, FourManifolds) carry `core = true` after the topic. Without the key, workers that choose core roadmaps pass this one over. Add the line `core = true`.

## N01 — One sentence of §12.3 narrates

"Every step on which the proof of Theorem A rests now has an argument" (line 1508) reads as a report on an earlier state of the text; dropping "now" says the same.

## Questions for the author

- §10.2 asserts that every reflection preserving the fibre induces the same identification `r_*(b_i) ≡ −b_{r(i)}` modulo `f`. What is the argument or the source? I could not derive it from SeifertFiberedSpaces §§5.3–5.5, and the pairwise weighting rests on it.

## Previous findings

The previous review, of `b076030`, had no finding (no R01). Its other remarks at this head:

- C01 (§8.3, `GL(2, ℤ)`) — not repaired: line 753 still reads "the end identifications differing by `φ ∈ GL(2, ℤ)`". Written again as C01.
- C02 (`core = true`) — not repaired: `metadata.toml` is still the single line `topic = "math.GT"`. Written again as C02.
- N01 (§12.3 narrates) — not repaired: line 1508 still has "now has an argument". Written again as N01.
- The remark closing the previous overlap check (TopologicalQuantumFieldTheories said "in every dimension") — repaired on both sides: this README lines 1741–1744, and TopologicalQuantumFieldTheories' scope at its head, both say "dimensions at most four".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Downstream consumers: TopologicalQuantumFieldTheories §3.2, zero Gram norm implies vanishing in every unitary TQFT | `S = S¹`, `A₁ = A₂ = D²`, `c = (1, −1)`; `c = (1, 1)` | Gram `Z(S²)·[[1,1],[1,1]]`: `c†Gc = 0` and `Z(D²) − Z(D²) = 0`; `c = (1,1)`: `4 Z(S²) = ‖2Z(D²)‖²`, zero iff `Z(D²) = 0` | true | none |
| Downstream consumers: "leaves universal pairings in dimensions at most four … to this one" | TopologicalQuantumFieldTheories' scope at its head; this README's Scope and ownership (line 1749); summary (line 12) | supplier: "owns universal pairings in dimensions at most four … every statement about them in those dimensions"; here: "in dimensions at most four"; dimension ≥ 5 owned by neither | consistent | none |
| Same sentence: "Theorem A (§12.3) and §§14.3–14.5" | headings of this README | §12.3, §14.3, §14.4, §14.5 exist; dimension 3 and dimension 4, both ≤ 4 | consistent | none |

The rows for the untouched statements stand as in the previous review, of `b076030`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers | TopologicalQuantumFieldTheories §3.2 | yes (at its open head) | yes | fourth item: the Gram matrix is positive semidefinite and a combination with zero Gram norm has `Σ c_j Z(A_j) = 0`; that roadmap's own consumers list names this use |

- Changed passages: one sentence (README lines 1741–1744); no section, target, source, layer or Lean statement added, removed or changed. Nothing changed outside the folder.
- Cross-roadmap citations resolved for the change: 1 (TopologicalQuantumFieldTheories §3.2, with that roadmap's scope and downstream-consumers paragraphs read at its head).
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else, as before; the file is unchanged since `b076030`.
- Dependency check: `depcheck: 55 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 73 lines, all `UNRESOLVED … no roadmap has that name`, for eleven suppliers that are open pull requests; no `CYCLE`, `HELD`, `NO-NEEDS` or `UNSECTIONED` line.
- Check of signs on citations: 0 problems.
- Pull request text: the title and description agree with this head; the description already says "dimensions at most four" and lists TopologicalQuantumFieldTheories among the suppliers that merge first. The change needs no mention there.
- Seeded sample: none of the fifteen sampled sections is touched by the change; their source checks stand as in the previous review.

Overlap check: read TopologicalQuantumFieldTheories, SeifertFiberedSpaces, CharacteristicSubmanifoldsOfThreeManifolds (the first again at its head, the other two as in the previous review); shared object: universal pairings and their positivity, owned by this roadmap in dimensions at most four, and both roadmaps now say so in the same words; bordism categories and Gram positivity, TopologicalQuantumFieldTheories §§1.4, 3.2 (cited).

Source independence: changed passages only; 1 passage compared with 2 sources (CFW, FKNSWW), none shared: the sentence describes another roadmap and has no counterpart in a source. No layer is added, removed or reordered, so the arrangement stands as compared before (largest share CFW, 88 of about 125 lines with a source citation; independent).

Research link: the headline targets are the positivity theorems of Freedman–Kitaev–Nayak–Slingerland–Walker–Wang (2005), posed to measure what unitary TQFTs can detect, and Calegari–Freedman–Walker's Theorem A (2010); Kreck–Teichner (2008) settle dimensions at least five. Rests on the README's summary and references and on CFW §1 and FKNSWW §1 as read.

Scope: mainstream mathematics — the headline targets are stated in CFW, J. Amer. Math. Soc. 23 (2010) 107–188, and FKNSWW, Geom. Topol. 9 (2005) 2303–2317; venues read from the arXiv journal reference and the printed running heads. No cited author is the pull request's author.

## Not verifiable

- Freedman–Quinn, *Topology of 4-manifolds*, §7.1D (§14.5): a book; no open copy.
- Wall, *On simply-connected 4-manifolds*, Theorem 2, and *Diffeomorphisms of 4-manifolds*, Theorem 2 (§14.2): J. London Math. Soc. 1964, paywalled.
- Myers 1993, Theorem 1.1, and Hatcher's *Notes*, Theorem 2.3: not fetched; cited through suppliers or in a Check.
- CFW's numbering in the published JAMS version: read in arXiv v3. FaulhuberSteinerberger's in J. Math. Anal. Appl.: read in the arXiv version.
- The full routes of §§8.4–8.5, 10.2 and 12.1: not verified step by step (unchanged since the previous review).

Automatic checks set aside as false positives: the 73 unresolved-citation lines of the section check. Each is a needs-line citation of one of eleven suppliers that are still open pull requests (TopologicalQuantumFieldTheories, SphereSystemsInThreeManifolds, CharacteristicSubmanifoldsOfThreeManifolds, SeifertFiberedSpaces, GeometrizationAndItsConsequences, ScalarCurvatureAndHyperbolicVolume, TopologicalManifolds, WhiteheadTorsionAndSCobordism, SurgeryTheory, FourDimensionalTorusSurgery, GeometricTopologyPartII). The check reads a tree that does not contain them; every cited section exists at its supplier's head, the description lists them as dependencies, and the lines will remain until those pull requests merge.

## Source issues

- none (no source locator was opened anew in this incremental re-review; the fourteen issues of the previous review, of `b076030`, stand as reported there)

## For the human reviewers

- Theorem A's plan rests on about sixteen steps the README marks as having no proof in the literature (listed in §12.3), and on its claim that CFW's Lemma 4.22 and Theorems 3.20 and 3.27 are false as published. No refereed source contains these repairs.
- The reviews recomputed the counterexamples of §§7.1, 7.2, 8.5 and 11.3, the mixed pairs of §8.3 and the Checks. They did not verify step by step the routes of §§8.4–8.5, 10.2 and 12.1, on which Theorem A rests.
- The complexities `c_κ`, `c_S♯` and the cusp term `Θ` are defined in this roadmap and in no cited source; the headline statements themselves are those of the two refereed papers, with corrected hypotheses in §§9.1, 14.3 and 14.5.
