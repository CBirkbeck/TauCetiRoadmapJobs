# Review of ExchangeableHypergraphs (pull request #5467 at ef57c53)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the five lines changed since `2bab342`. The Check of §2.4 no longer claims that the lower colours must be trivial, and what remains of it was recomputed and is true; `metadata.toml` now files the roadmap as core, which is right for a roadmap in probability. The previous review had no finding, and none arises. Its two small corrections and three format notes are untouched by this change and are written again below; none blocks. Kallenberg's monograph is still unread, and one licence question is left for the human reviewers.

## C01 — §5.2 attributes a symmetric `W` to Austin's Theorem 4.1, which asserts no symmetry

In the second bullet of §5.2 (line 683): "There is a measurable symmetric `W : I × (ProperFace k → I) → I` … This is Austin's form of the Elek–Szegedy theorem (Theorem 4.1, p. 126), stated there through cylinder probabilities". A reader who opens Theorem 4.1 finds a measurable `W` on `[0,1]^(2^k − 1)` and no symmetry. The symmetry is this roadmap's own, and it does follow: `W` comes from the symmetric coding of §3.2 by integrating out the top uniform, which the position permutations fix. Say so, as §3.1 does for Theorem 3.14: for instance "…stated there through cylinder probabilities and without symmetry; the symmetry comes from §3.2".

## C02 — The hypothesis `1 ≤ k` is not needed by the two existence statements that carry it

The third Check of §5.2 (line 705) says "The hypothesis `1 ≤ k` is needed" and shows it for one claim only: the sample of a single hypergraphon is not dissociated at `k = 0`. The two theorems that take `hk : 1 ≤ k` in `Suggested.lean`, `exists_hypergraphon_mixture` and `IsDissociated.exists_hypergraphon`, hold at `k = 0` as written. There `ProperFace 0` is empty and the sample is `decide (u ∅ < W (u ∅, _))`; for a law with `ρ(true) = p`, taking `W (t, _) = 1` for `t < p` and `0` otherwise gives an edge exactly when `u ∅ < p`; a dissociated law has `p ∈ {0, 1}` and the constant `W = p` works. Scope the Check to what it shows ("needed for the dissociation of single-hypergraphon samples; the two existence statements also hold at `k = 0`, where they say nothing about hypergraphs"), and keep or drop `hk` in Lean as a convention.

## N01 — The six admitted theorems of Layers 4 and 5 are not named in the README

`tfae_isDissociated`, `exists_hypergraphon_mixture`, `IsDissociated.exists_hypergraphon`, `map_comap_map_toSimpleGraph`, `map_toSimpleGraph_sampleArray` and `graphonMixtureLawEquiv_symm_graphLaw` appear only in the Lean file, while §§2.2–3.2 name theirs. Naming each at its bullet in §§4.3, 5.2 and 5.3 would let a reader match prose to statement.

## N02 — Three Tau Ceti theorems are written without their namespace

`map_volume_unitIntervalCoding`, `map_prod_infinitePi_eq_of_ae_map_eq` and `jointlyExchangeable_iff_exists_map_jointArray_eq` (§§2.2, 3.1, 3.3, 5.2 and the contracts) are `TauCeti.Probability.*` declarations at the pin; bare, they read as names this roadmap declares, and a reader who looks for them in `Suggested.lean` finds nothing. The contracts also omit `TauCeti.DenseGraphLimits.graphOfArray`, through which `toSimpleGraph` is defined.

## N03 — The `*Needs:*` line of §3.1 omits §1.4

Steps 2, 5 and 6 of §3.1 use `LayeredExchangeable.map_enrich`, `unitIntervalCoding_perm` and `Enriched.orig`, all of §1.4; the line (line 524) lists §§1.1–1.2 and 2.4 only.

## Previous findings

- none: the previous report, of `2bab342`, had no finding (no R01). Its small corrections C01 and C02 and its format notes N01–N03 are not touched by this change and are written again above under the same numbers.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.4, Check "The enrichment must stay in the conclusion", first sub-bullet as changed | every top set carries fair `B`, lower colours `Unit`; then grade zero also `B`; then lower colours i.i.d. independent of `B` | trivial lower: `assemble` gives (trivial, all `1−B`) =ᵈ (trivial, all `B`), sampled form holds; grade 0 `= B`: (`B`, all `1−B`) ≠ᵈ (`B`, all `B`), fails; i.i.d. lower: holds | true; the dropped "must be trivial" was an overclaim | none |
| §2.4, second sub-bullet (joint law) against the first | same `B` example | enrichment records top colours `B` of sets through the reservoir, sampled top `1−B`: pair `(B, 1−B)`; `ρ` gives `(B, B)` | true, consistent with the changed sentence | none |
| §2.3, Check "The reservoir is needed" (same example, cited by the changed text) | copied `B`, trivial lower; lower levels carrying `B` | given trivial even lower colours two copies of `B` dependent; lower levels `= B` determine it | true | none |
| §5.2 existence statements at `k = 0` (C02) | `ρ(true) = p`; `p ∈ {0,1}` | `W(t) = 1{t < p}`: edge iff `u ∅ < p`, probability `p`; constant `W = p` for dissociated | true without `hk` | C02 |

The rows of the previous review, of `2bab342`, for the statements this change does not touch stand as written there.

No changed section cites another roadmap on a `*Needs:*` line; §2.4 needs §§1.3, 2.2–2.3, Mathlib and Tau Ceti only, so there is no supplier citation to tabulate.

- Definitions opened for the changed Check: `Layered`, `Enriched`, `Enriched.orig`, `enrich`, `sampleTop`, `assemble` in `TauCetiRoadmap/ExchangeableHypergraphs/Suggested.lean`: `assemble` keeps the original colour of every grade, grade zero included, and replaces the top level, as the computation above uses.
- Library declarations opened at the pin: 4 (`map_volume_unitIntervalCoding` and `map_prod_infinitePi_eq_of_ae_map_eq` in `Probability/Kernel/Randomization.lean`; `jointlyExchangeable_iff_exists_map_jointArray_eq` in `Probability/Exchangeability/Arrays/AldousHoover/Joint/Representation.lean`; `JointlyExchangeable.exists_dissociated_coding` in `Probability/Exchangeability/Arrays/AldousHoover/Decomposition.lean`).
- Dependency check: `depcheck: 163 roadmaps, 1101 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check is unavailable in this checkout. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` (unchanged since `2bab342`) elaborates with eleven `declaration uses sorry` warnings and nothing else.
- `metadata.toml`: `topic = "math.PR"`, `core = true`; the roadmap builds representation theorems for exchangeable arrays, which is probability, a core area by the content repository's "Filing a roadmap".
- The pull request's title and description: no sentence is contradicted by this head; the two changes (a Check's overclaim dropped, the core key) alter nothing the description states.
- Seeded sample: of its targets only §2.4 falls in the changed passages; its locator (Austin, Proposition 3.13, p. 108) is unchanged and was read at the previous review.
- Filed text: none found.

Overlap check: read DenseGraphLimits, Exchangeability, RandomGraphs; nothing shared (as in the previous review; the change adds no object).

Source independence: changed passages only: 1 passage (the first sub-bullet of the Check of §2.4), an example of the roadmap's own with no counterpart at a source locator, none shared; largest share Austin 2008, 17 of 23 locators; arrangement not compared again (no layer added, removed or reordered). Kallenberg 2005 could not be read.

Research link: The headline is the Hoover–Kallenberg representation in the form of Austin (2008, Theorems 2.9 and 3.14); §5.2 is the Elek–Szegedy limit object as Austin's Theorem 4.1; §5.3 meets Diaconis–Janson (2008, Theorem 5.3), which DenseGraphLimits asks for. Rests on the sources read.

Scope: mainstream mathematics — Austin, Probability Surveys 5 (2008), read from the article's running head; Kallenberg, Springer 2005, as listed in Austin's bibliography; Diaconis–Janson, Rendiconti di Matematica 28 (2008), not verified. Probability; no headline rests on the author's repository; built directly on Tau Ceti's two-dimensional theorems.

## Filed text

Filed text: none found.

## Not verifiable

- Kallenberg 2005, Theorem 7.15 and §7.4, p. 318 (§0.2, §3.2), Theorem 7.22, Corollary 7.23 and §7.6 (scope): the monograph is behind the publisher's paywall and no legal copy is held; cited by locator only.
- Kallenberg 1992, Hoover 1979, Aldous 1981: listed in the References without a locator; not opened.
- The section check could not be run: the checkout does not carry it.

Automatic checks set aside as false positives: the fully qualified Tau Ceti theorem `TauCeti.Probability.JointlyExchangeable.exists_dissociated_coding`, which exists at the pin, was reported as a claimed declaration of this roadmap because the roadmap declares a predicate of the same short name; the three bare Tau Ceti names reported with it are real and are format note N02.

## Source issues

- **Gap** in Austin 2008 at proof of Proposition 3.12, p. 107: the source says the tested cylinders involve colours of every rank on sets meeting the reservoir, and are measurable for its σ-algebra; it should be that the σ-algebra, defined on pp. 106–107 from top-rank colours only, is enlarged to every rank; affects the proof.

## For the human reviewers

- Licence: the README's References name the public repository `cameronfreer/graphon` as related formal work (its owner is the pull request's author); `Suggested.lean` was not compared with it.
- Not tested: Kallenberg 2005 (5 of 23 locators) could not be read; wording and locators were not checked against it.
