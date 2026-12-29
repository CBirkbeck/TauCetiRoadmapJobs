# Review of ExchangeableHypergraphs (pull request #5467 at 88eeaa7)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 111 lines changed since `ef57c53`. The previous review had no finding; its two small corrections and three format notes are all repaired at this head, and the repairs were checked: the two existence theorems of §5.2 no longer carry `1 ≤ k` and were recomputed at `k = 0`, the symmetry of `W` is now credited to §3.2, and the five newly qualified Tau Ceti names exist at the pin. No finding, no small correction and no format note arises. Kallenberg's monograph is still unread, and one licence question is left for the human reviewers.

## Previous findings

- none: the previous report, of `ef57c53`, had no finding (no R01). Its small corrections and format notes are accounted for here.
- C01 — repaired: §5.2 now reads "stated there through cylinder probabilities and without symmetry; the symmetry comes from the coding of §3.2"; Austin's Theorem 4.1 (p. 126) indeed asserts a measurable `W` only.
- C02 — repaired: `hk` is gone from `exists_hypergraphon_mixture` and `IsDissociated.exists_hypergraphon`; the Check says `1 ≤ k` is needed "for samples of a single hypergraphon to be dissociated" and gives the `k = 0` witnesses.
- N01 — repaired: `tfae_isDissociated`, `exists_hypergraphon_mixture`, `IsDissociated.exists_hypergraphon`, `map_comap_map_toSimpleGraph`, `map_toSimpleGraph_sampleArray`, `graphonMixtureLawEquiv_symm_graphLaw` are named at their bullets in §§4.3, 5.2, 5.3; each is declared in the Lean file.
- N02 — repaired: the bare names are now `TauCeti.Probability.*` throughout, and the contracts list `TauCeti.DenseGraphLimits.graphOfArray`, "through which `toSimpleGraph` is defined".
- N03 — repaired: the line of §3.1 reads "*Needs:* §§1.1–1.2, 1.4, 2.4; …"; §1.4 needs §§1.1 and 1.3 only, so no cycle arises.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §5.2 `exists_hypergraphon_mixture` without `1 ≤ k` | `k = 0`, `ρ(true) = p`; `p = 0, 1/2, 1` | `Fin 0` has `univ = ∅`, so edge iff `u ∅ < W (u ∅, _)`; `W (t, _) = 1{t < p}` gives edge iff `u ∅ < p`, probability `p` | true at `k = 0`; `k ≥ 1` unchanged | none |
| §5.2 `IsDissociated.exists_hypergraphon` without `1 ≤ k` | `k = 0`: `e.map f = ∅` for both embeddings | the bit is independent of itself, so `p ∈ {0, 1}`; constant `W = 0`: `u ∅ < 0` never; `W = 1`: `u ∅ < 1` almost surely | true at `k = 0` | none |
| §5.2 Check "`1 ≤ k` is needed for … dissociated", and the bullet "dissociated … when `1 ≤ k`" | `k = 0`, constant `1/2`; `k ≥ 1`, disjoint ranges | `k = 0`: both restrictions equal the one fair bit, `P(1,1) = 1/2 ≠ 1/4`; `k ≥ 1`: the two arrays read disjoint families of nonempty-set uniforms | Check true; bullet true | none |
| §5.2 credit to Austin, Theorem 4.1, p. 126 | the statement in the source | `W : [0,1]^(2^k − 1) → [0,1]` measurable, cylinder probabilities, no symmetry clause; `2^k − 1` = subsets of size `< k` | the new sentence is accurate | none |
| §4.3 `tfae_isDissociated` (name added) | elaborated type against the three bullets | dissociated; `ErgodicSMul FinitaryPerm`; extreme point of `exchangeableLaws k α`; hypothesis `JointlyExchangeable ρ` | prose and Lean agree | none |
| §3.1 needs, with §1.4 added | steps 2, 5, 6 | they use `LayeredExchangeable.map_enrich`, `unitIntervalCoding_perm`, `Enriched.orig`, all of §1.4; §1.4 → §§1.1, 1.3 | needs complete, acyclic | none |

The rows of the earlier reviews for the statements this change does not touch stand as in the previous review, of `ef57c53`.

No changed section cites another roadmap on a `*Needs:*` line (the changed lines of §§1.4, 2.2, 3.1, 3.3 and 5.2 name own sections, Mathlib and Tau Ceti only), so there is no supplier citation to tabulate.

- Library declarations checked at the pin, by `#check` against the built module and by opening the files: 7 (`TauCeti.Probability.unitIntervalCoding`, `measurable_uncurry_unitIntervalCoding`, `map_volume_unitIntervalCoding`, `map_prod_infinitePi_eq_of_ae_map_eq` in `Probability/Kernel/Randomization.lean`; `ProbabilityTheory.Kernel.map_prod_eq_compProd_of_map`; `TauCeti.Probability.jointlyExchangeable_iff_exists_map_jointArray_eq` in `Probability/Exchangeability/Arrays/AldousHoover/Joint/Representation.lean`; `TauCeti.DenseGraphLimits.graphOfArray` in `Combinatorics/DenseGraphLimits/ExchangeableGraphLaw/AdjArray.lean`, used by `toSimpleGraph`).
- Source locators read again: 1 (Austin 2008, Theorem 4.1, p. 126; Austin 2008 line 2615). Seeded sample: of its targets §§1.4, 3.3, 4.3, 5.2 and 5.3 fall in changed passages; only names and the sentences above changed there, and no locator did.
- Elaboration: `Suggested.lean` elaborates with eleven `declaration uses sorry` warnings and nothing else; the elaborated types of the three touched theorems were printed and compared with the README; `ProperFace 0` empty and `Finset.univ = ∅` on `Fin 0` were confirmed by elaboration. No `set_option`, no sorried data.
- Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout. Nothing changes outside the folder.
- The pull request's title and description: no sentence is contradicted by this head. "(`k ≥ 1`)" for the hypergraphon mixture remains true; the count of eleven admitted targets and the three names it gives are unchanged.
- Headlines: the diff adds no section, target or source; the two restated theorems keep their names and lose only an unused hypothesis.
- Filed text: none found.

Overlap check: read DenseGraphLimits, Exchangeability, RandomGraphs; nothing shared (as in the previous reviews; the change adds no object).

Source independence: changed passages only: 2 passages (the credit sentence of §5.2 and the rewritten Check on `1 ≤ k`) compared with 1 source, none shared; largest share Austin 2008, 17 of 23 locators; arrangement not compared again (no layer added, removed or reordered). Kallenberg 2005 could not be read.

Research link: The headline is the Hoover–Kallenberg representation in the form of Austin (2008, Theorems 2.9 and 3.14); §5.2 is the Elek–Szegedy limit object as Austin's Theorem 4.1; §5.3 meets Diaconis–Janson (2008, Theorem 5.3), which DenseGraphLimits asks for. Rests on the sources read.

Scope: mainstream mathematics — Austin, Probability Surveys 5 (2008), read from the article's running head; Kallenberg, Springer 2005, as listed in Austin's bibliography; Diaconis–Janson, Rendiconti di Matematica 28 (2008), not verified. Probability; no headline rests on the author's repository; built directly on Tau Ceti's two-dimensional theorems.

## Filed text

Filed text: none found.

## Not verifiable

- Kallenberg 2005, Theorem 7.15 and §7.4, p. 318 (§0.2, §3.2), Theorem 7.22, Corollary 7.23 and §7.6 (scope): the monograph is behind the publisher's paywall and no legal copy is held; cited by locator only.
- Kallenberg 1992, Hoover 1979, Aldous 1981: listed in the References without a locator; not opened.
- The section check could not be run: the checkout does not carry it.

Automatic checks set aside as false positives: the fully qualified Tau Ceti theorem `TauCeti.Probability.JointlyExchangeable.exists_dissociated_coding`, which exists at the pin and is listed under the Tau Ceti contracts, was reported as a claimed declaration of this roadmap because the roadmap declares a predicate of the same short name.

## Source issues

- **Gap** in Austin 2008 at proof of Proposition 3.12, p. 107: the source says the tested cylinders involve colours of every rank on sets meeting the reservoir, and are measurable for its σ-algebra; it should be that the σ-algebra, defined on pp. 106–107 from top-rank colours only, is enlarged to every rank; affects the proof.

## For the human reviewers

- Licence: the README's References name the public repository `cameronfreer/graphon` as related formal work (its owner is the pull request's author); `Suggested.lean` was not compared with it.
- Not tested: Kallenberg 2005 (5 of 23 locators) could not be read; wording and locators were not checked against it.
