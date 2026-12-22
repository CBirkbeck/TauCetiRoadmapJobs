# Review of NeukirchUchida (pull request #6839 at c176823)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of 66 changed lines. The three remarks of the previous review are repaired: Uchida 1979 is cited directly, and its pages 359, 360–361 and 361 hold what the README now says they hold; `Suggested.lean` imports only Mathlib and restates `IsSolvablyClosed` with the supplier's body; the description matches the head. One format note, not blocking. The new page locator into Hoshi–Nishio 2022 could not be checked, and the questions left for a human are unchanged.

## N01 — The module docstring of `Suggested.lean` says what will happen to the file later

"once that definition is in Tau Ceti, this copy is replaced by an import" (module docstring, line 24) describes a future edit, not the file. The clause before it already says why the definition is restated; the sentence could stop there.

## Previous findings

The previous report had no finding; its remarks are accounted for here.

- C01 — repaired: Summary and §3.1 read "Uchida 1979, Theorem, p. 359"; §1.2 cites "p. 361, where the count of pairs is below `p`", §2.1 "pp. 360–361"; the reference has "359–362"; Uchida 1981 is gone and nothing cites it.
- C02 — repaired: the description now says the supplier branch's commits "change `TauCetiRoadmap/DecompositionGroupsOfNumberFields/` and add the Frobenius-lift criterion to LocalAnabelianGeometry §2.2", with its record, and names `core = true`.
- N01 — repaired: the header imports six Mathlib modules and no roadmap's module; `IsSolvablyClosed` is declared in the file with the body of DecompositionGroupsOfNumberFields §0.1. One sentence of the new docstring is this report's N01.
- Question on Hoshi–Nishio 2022, Lemma 2.4 — answered in the text: the Check of §3.3 now reads "Lemma 2.4, p. 8, for every quadratic `k/ℚ_p`". The article could not be read, so the answer is under Not verifiable.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `IsSolvablyClosed F` (Lean, restated; Conventions) | `F = ℚ`, `X² − 2`; `F = ℚ^ab`, `X³ − 2`; `F` separably closed; wrong variant "abelian Galois group" | `ℚ`: group `C₂` solvable, no splitting, so false. `ℚ^ab`: group `S₃` over `ℚ`, solvable, no splitting, so false; the abelian variant would accept `ℚ^ab`. Separably closed: true | the body equals the supplier's, token for token; the Check of §3.1 excludes the abelian variant | none |
| Layer 1 opening and §1.2: `p ≡ 1 mod #H` suffices for the count (Uchida 1979, pp. 360–361) | `#H = 1`; `#H = 6`, `p = 7`; the count for fixed `n₁` | pairs `(n₂, u₁)` with `n₂ h n₁ = h u₁`: `n₂` fixes `u₁`, so at most `#N₂ ≤ #H`; `#H = 1`: 1 < 2; `#H = 6`: 6 < 7 | count below `p`, as Uchida 1979 p. 361 says; `p ≡ 1 mod #H` is on p. 360 with no other size condition | none |
| §3.1 and Summary: existence (Uchida 1979, Theorem, p. 359) | direction of `τ` on each side | Uchida: `τ : Ω₁ → Ω₂`, `σ(g) = τ g τ⁻¹`; README: `τ : Ω₂ ≃ Ω₁`, `σ(g) = τ⁻¹ g τ`; the two are inverse to each other | same statement; uniqueness is in the source's Theorem too | none |
| §2.1: equivariant embeddings at finite level (Uchida 1979, pp. 360–361, solvably closed `Ω_i`) | the source's set `T(K₁)` | isomorphisms `K₁ → K₂` with `σ(h) = τ h τ⁻¹` on `H₁`; shown non-empty on pp. 360–361, limit taken on p. 360 | supports "for solvably closed `Ω_i`" | none |
| §3.3 Check: the sentence on NSW VII §5 | Ishii's note, Thm 1.3 | the automorphism `ψ` of `W/W³ ⋊ G` does not preserve the kernel of `W/W³ → V/V³` for any central unit `ε ≠ 1` | "contains a mistake" is what the note shows; the sentence about `α` is not verifiable | none |

Statements the change does not touch stand as in the previous review, of `8062793`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | DecompositionGroupsOfNumberFields §0.1 | yes, this pull request | yes | the definition restated in Lean is the one of §0.1 |
| 3.1 | DecompositionGroupsOfNumberFields §0.1 | yes, this pull request | yes | passage reflowed only |
| 3.1 | DecompositionGroupsOfNumberFields §4.3 | yes, this pull request | yes | §4.3 unchanged since `8062793` |
| 3.3 | DecompositionGroupsOfNumberFields §0.1 | yes, this pull request | yes | needs line unchanged |

- Source locators checked against the text: 5, all in Uchida 1979 (Theorem p. 359; `p ≡ 1 mod #H` p. 360; the construction pp. 360–361; the count of pairs p. 361; the page range 359–362), and Ishii's note, Thm 1.3, for the sentence of §3.3. Witnesses: Uchida 1979 lines 6, 14–16, 60, 98–101.
- Library declarations opened: `Polynomial.Gal`, `Group.IsSolvable` as used in `Mathlib/FieldTheory/AbelRuffini.lean`; no declaration named `IsSolvablyClosed` in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: the supplier's §§0.1 and 4.3 are untouched since `8062793`; its §0.6 gained a page locator only, its §4.2 Check was reworded, and one Lean statement of its §3.2 changed, none cited by a changed passage here.
- Dependency check: `depcheck: 79 roadmaps, 289 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. Signs of the needs lines: 0 problems. Every automatic check passed.
- Elaboration of `TauCetiRoadmap/NeukirchUchida/Suggested.lean`: succeeded, `sorry` the only warning (9 theorems); the elaborated types of the 12 declarations were compared, and only `IsSolvablyClosed` is new. The dropped `[Fintype H]` on `twistedAugmentation` is as before: its type does not need it.
- Files outside the folder: against the base the pull request changes `TauCetiRoadmap/DecompositionGroupsOfNumberFields/`, `TauCetiRoadmap/LocalAnabelianGeometry/` and the fingerprint record of the latter, all its own; nothing else.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Overlap check: read DecompositionGroupsOfNumberFields, LocalAnabelianGeometry, FilteredLocalGaloisGroups; `IsSolvablyClosed` is owned by DecompositionGroupsOfNumberFields §0.1 and restated here under this roadmap's own namespace with a citation of the owner; nothing else shared.

Source independence: changed passages only: 6 passages compared with 2 sources (Uchida 1979, Ishii's note), none shared beyond a five-word phrase the mathematics forces; largest share NSW, 11 of about 46 locators; NSW's text and contents could not be read; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976, 1979). Layer 2 is the step that Saïdi–Tamagawa 2022 and Corato–Saïdi 2023 use for the m-step solvable forms; rests on the README and on the texts read.

Scope: mainstream mathematics — Uchida, Tôhoku Math. J. 31 (1979) and J. Math. Soc. Japan 28 (1976), Neukirch, Astérisque 41–42 (1977) and Invent. Math. 6 (1969), read on the papers; Saïdi–Tamagawa, J. reine angew. Math. 789 (2022), by Crossref; NSW (Springer) not read; the diff adds repairs and sources, no target.

## Filed text

Filed text: none found.

## Not verifiable

- Hoshi–Nishio 2022, Lemma 2.4, p. 8, that it covers every quadratic `k/ℚ_p`, and that `α` is defined on the generators of NSW (7.5.14): the article is behind the publisher's paywall and the first author's page links only to the publisher; no legal copy was read.
- NSW (7.5.14), (7.5.15), VII §5 pp. 422–423 and XII §2: no legal copy was read; the pages of VII §5 are confirmed only through Ishii's note and the errata.
- The description's statement that the author of `adamtopaz/NeukirchUchida` agreed to its use: not something a review can check.

## Source issues

- **Error** in NSW at Ch. VII §5, pp. 422–423 (the discussion after Theorem 7.5.15): the source says an endomorphism `ψ` of a free operator group induces an automorphism giving a nontrivial outer automorphism of `G_{ℚ_p}`; it should be that `ψ` does not preserve the relevant kernel, so the construction fails; affects a stated result; corrected in print at NSW errata, entry "p. 422–423 (noticed by S. Ishii)".

## For the human reviewers

- Provenance (README, last section before References): it says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) agreed to its use and that no code is taken; the absolute form in `Suggested.lean` is said to be the lean-eval statement `neukirch_uchida`. Neither repository was read.
- Corato–Saïdi, which carries Layer 2's relative form, is arXiv:2307.07834v1; Crossref lists no journal version. Uchida 1979 and Saïdi–Tamagawa 2022 (both refereed) use the same step.
- Not tested: NSW has the largest share of the locators (11 of about 46) and could not be read, so wording and arrangement were not compared with it.
- The Check of §3.3 says a construction in NSW VII §5 "contains a mistake". The errata kept by A. Schmidt say so at pp. 422–423, and Ishii's note (author's web page, not refereed) shows it. The sentence carries no target.
