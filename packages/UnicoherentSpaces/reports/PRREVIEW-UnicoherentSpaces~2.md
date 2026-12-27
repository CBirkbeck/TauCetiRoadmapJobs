# Review of UnicoherentSpaces (pull request #9267 at 44b024c)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduced no new problem. The two Tau Ceti lemmas that were not in the pinned library are replaced by two short facts derived in §2.1 from declarations that are at the pins, and I recomputed both derivations; the two hypotheses dropped from §2.4 and §5.1 are indeed unnecessary, and `Suggested.lean` still elaborates with `sorry` as its only warning. There are no small corrections and two format notes, neither blocking. Stone's paper still could not be read, so the four new locators into it are unchecked, and the human reviewers have four facts to weigh.

## N01 — The new References entry on other Lean developments narrates and instructs

The entry (README lines 644–654) says the developments were "found after this roadmap was written" and that "an implementer should check both again before starting, and coordinate with their authors". A README is timeless and gives no instructions; the facts (which repository states which of §0.1, §0.3, §1.3, §1.4, §1.5, §4.1) can stay, and the history and the advice would sit better in the pull request's description, which already has them.

## N02 — §2.4 waits for §2.1 although it uses only a Mathlib lemma from it

The *Needs:* line of §2.4 (line 225) cites §2.1 for the nonempty frontier, which is not a target of §2.1 but a consequence of Mathlib's `nonempty_frontier_iff`. Read mechanically, §2.4 is then scheduled behind the two preconnectedness lemmas of §2.1, which it does not use. Citing Mathlib `nonempty_frontier_iff` on that line instead would remove the wait.

## Previous findings

- R01 — repaired: §2.1 now derives "the frontier inclusion" from the pinned `TauCeti.frontier_connectedComponentIn_subset_compl_interior` and "the nonempty frontier" from Mathlib's `nonempty_frontier_iff`; the seven *Needs:* lines and "From Tau Ceti" cite §2.1 and that lemma. Both absent names are gone.
- C01 (small correction) — repaired: `exists_isClosed_sides` has no `s.Nonempty`; the proof of §2.4 treats `s = ∅` with `a = univ`, `b = ∅`.
- C02 (small correction) — repaired: the docstring of `IsPreconnected.inter_of_union_eq_univ` says it is the class field reordered; the two `example`s say they check instance search and are not targets.
- N01 (format note) — largely repaired: the Stone entry now gives Theorem 2 (c) for §1.2 and its §3.4 for §1.3; §1.4 has no locator, which needs none.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 the frontier inclusion | `F = sᶜ` in the pinned lemma; `s = ∅`; `x ∈ s` | `(interior sᶜ)ᶜ = closure s`; `frontier C ⊆ closure C ⊆ closure sᶜ`; so `⊆ closure s ∩ closure sᶜ = frontier s`. `s = ∅`: `C` clopen, both sides `∅`. `C = ∅`: `∅` | true; needs local connectedness only, as stated | none |
| 2.1 the nonempty frontier | `s` nonempty, `x ∉ s`; `s = ∅` (excluded) | `x ∈ C`, `C ⊆ sᶜ ≠ univ`; Mathlib: `(frontier C).Nonempty ↔ C.Nonempty ∧ C ≠ univ` in a preconnected space. `s = ∅`, `X` connected: `C = univ`, frontier empty | true; `s` nonempty is needed | none |
| 2.4 two sides, without `s` nonempty | `s = ∅`; `s = univ` | `s = ∅`: `h = k = ∅`, `a = univ`, `b = ∅`: `sᶜ ⊆ a ∪ b`, `a ∩ s = ∅ = h`, `b ∩ s = ∅ = k`. `s = univ`: `a = h`, `b = k` | true; Lean signature equals the README | none |
| 5.1 sides of a component, any `x` | `x ∈ p ∪ q`; `p = q = ∅` | `c = ∅`: `a = univ`, `b = ∅`, `closure c ∩ a = ∅ ⊆ p`; route: §2.4 with `s = closure c = ∅`, now allowed. `c = X`: `a = b = ∅` | true; Lean takes `x` explicitly with no hypothesis, as the README says | none |
| 2.3, 2.5, 3.1, 3.4, 3.5, 3.6, 3.9 (*Needs:* lines) | hypotheses of each against those of the two facts | each section that cites the frontier inclusion assumes a locally connected space; 2.3 and 3.9 cite the nonempty frontier in a (pre)connected space with `s` nonempty | hypotheses cover the use | N02 (2.4) |
| References, Stone entry: "two open sets covering the space have disjoint frontiers … the graph is a tree when it is finite" | `U ∪ V = univ`, both open | `frontier U ⊆ Uᶜ ⊆ V`, `frontier V ∩ V = ∅`: disjoint. With `b₀(U ∪ V) = 0`: components of `U ∩ V` = vertices − 1 ≥ edges, graph connected, so a tree | the sentence follows from the quoted formula; the formula itself was not read in Stone | none |

The rows for the untouched statements stand as in the previous review, of `8460ea7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| — | no changed section cites another roadmap | — | — | library citations only |

- Library declarations opened at the pins: `TauCeti.frontier_connectedComponentIn_subset_compl_interior` (`TauCeti/Topology/ConnectedComponents.lean`: locally connected space, any `F`, conclusion `⊆ (interior F)ᶜ`), `Set.closure_connectedComponentIn_inter_self` (same file), `IsPreconnected.subset_of_disjoint_frontier` (`TauCeti/Topology/Frontier.lean`), `TauCeti.simplyConnectedSpace_sphere_euclideanSpace` (`TauCeti/AlgebraicTopology/Sphere/SimplyConnected.lean`), Mathlib `nonempty_frontier_iff` (`Mathlib/Topology/Connected/Clopen.lean`, needs `PreconnectedSpace`). The two names of the earlier R01 occur nowhere in the README or the Lean file.
- Automatic checks: the dependency check reports `depcheck: 156 roadmaps, 886 edges, 0 problem(s)`; the section check reports `sections: 0 finding(s)`; `lake env lean` on `Suggested.lean`: 53 `sorry` warnings and nothing else. No `set_option`, no `lemma`. The elaborated types of the two changed declarations were compared with §2.4 and §5.1: equal, no lost binder. No fingerprint changes; no file outside the folder differs from the merge base.
- Seeded sample: of its targets, 2.4, 2.5 (its *Needs:* line), 1.2, 1.3 and 5.2 (their new Stone locators) fall in the changed passages; the mathematics is in the table, the Stone locators under `## Not verifiable`.
- Other Lean developments: the file `PaperLib/Topology/Connected/Unicoherent.lean` of `google-deepmind/formal-papers` was fetched; it has `IsUnicoherentSpace` (a `def`), `Homeomorph.isUnicoherentSpace_iff`, `IsUnicoherentSpace.of_isClosedMonotoneSurjection`, `isUnicoherentSpace_real` (via conditionally complete linear orders) and `not_isUnicoherentSpace_circle`, as the README says.
- Duplication and ownership: the diff adds no object. A search of every roadmap on main and at the open heads for unicoherence finds this roadmap only.
- Pull request text: title and description agree with the head: a new roadmap, `math.GN`, core (`metadata.toml` has `core = true`); the description's note that §2.1 states the two frontier facts from the pinned lemma and `nonempty_frontier_iff` is what the head does; `Suggested.lean` imports Mathlib only. The dropped hypotheses of §2.4 and §5.1 are not a change the description must state.
- Headline theorems: unchanged by the diff, all still stated in `Suggested.lean`.
- Filed text: none found.

Overlap check: read PoincareBendixson, ArcwiseConnectedness; nothing shared (the first owns Jordan separation of surfaces, the second arcs and injective paths; neither states unicoherence or a frontier theorem, and this roadmap states neither of theirs).

Source independence: changed passages only: 2 passages compared with 2 texts (the new paragraph of §2.1 with the docstring of the pinned Tau Ceti lemma; the new References entry with the fetched `formal-papers` file), none shared; the new Stone sentences could not be compared, Stone (1949) being unreadable; largest share Kuratowski, *Topology* II, as before, contents not compared; no layer added, removed or reordered.

Research link: The headline targets are the unicoherence theorems of Kuratowski (1929, 1968), Eilenberg (1936) and Stone (1949), as the README's References give them; inside Tau Ceti they are the general-space form of Janiszewski's first theorem in the plane separation files. Rests on the README and on Eilenberg (1936), Part I, read.

Scope: mainstream mathematics — general topology. Kuratowski, *Topology* II (Academic Press and PWN, 1968; venue from the README, not verified); Stone, Trans. Amer. Math. Soc. 65 (1949), by its DOI record; Eilenberg, Fund. Math. 26 (1936), pp. 61–112, text read. No cited work is the author's.

## Filed text

Filed text: none found.

## Not verifiable

- Stone (1949), the locators the change adds: Theorem 2 (c) (§3.3 there), §3.4 there, Theorem 6 (§6.1 there) and Lemma 6.2. The publisher's archive again refused the request (HTTP 403); not read. The earlier Stone locators and Kuratowski's *Topology* II remain unread, as in the previous review.
- `DRMacIver/topology-by-example`: the repository and its Apache 2.0 licence for code were confirmed from its front page; the declaration `isUnicoherent_of_lifts` and its restriction to continua were not located.
- The namespace `TopologicalSpace.` of `IsUnicoherentSpace` in `formal-papers`, and that repository's licence, were not confirmed from the fetched file, which carries no licence header.

Automatic checks set aside as false positives: the check against `sorry` in the body of an instance flagged `SimplyConnectedSpace.unicoherentSpace` and `UnicoherentSpace.prod`; both are instances of a `Prop`-valued class, so they are theorems written as instances and carry no data.

## Source issues

- none

## For the human reviewers

- Licence: the description says every target is proved in the author's private Lean development, which the roadmap does not cite; the References list the Isabelle/HOL lemmas (`HOL-Analysis.Further_Topology`) that correspond to about fifteen targets. Names and statements here differ from Isabelle's.
- Licence: the References now name `google-deepmind/formal-papers`, whose `PaperLib/Topology/Connected/Unicoherent.lean` states §0.1, §0.3, §1.4 and §4.1. Names here differ by Mathlib's conventions only (`not_unicoherentSpace_circle` against `not_isUnicoherentSpace_circle`); here a class with `IsPreconnected`, there a `def`.
- Provenance: by the References (Eilenberg entry) and the description, §1.1, §5.1, §5.2 and the second statement of §3.5 are in no cited source in this form; the References now give Stone's Theorem 6 as a counting form of §5.2, unread by me. I proved each independently and found them true.
- Not tested: Kuratowski's *Topology* II has the largest share of the locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it; the same holds for Stone (1949). Eilenberg (1936) was compared.
