# Review of SchemeAndStackFoundations (pull request #7673 at 2c3f882)
**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines since `825b153`, together with a first reading of the pull request's title and description as they now stand. The one change is a sentence in §2.26 relating the plain limit `H^i(X, ℤ_ℓ(1))` to the cohomology of the derived limit; it is correct (it is the Milnor sequence) and settles the earlier remark about the symbol. Accepted, with one small correction (the description names two of the three other pull requests that add a §2.26) and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The description names two other pull requests that append a §2.26 to Layer 2; there are now three

The description says "Two other open pull requests also append a section numbered 2.26 at the end of SchemeAndStackFoundations Layer 2", naming RankGapsOnThickCrosses (#7685) and RankGapsOnThickCrossesPartII (#7710). The pull request of DivisorClassesOnSurfacesOverFiniteFields (#8015) now does so too: at its head `TauCetiRoadmap/SchemeAndStackFoundations/README.md` has "### 2.26 Universe invariance of sheaf cohomology" (line 6696) right after §2.25, cited from its own README (lines 1645 and 2054), and that head conflicts with this one in this README. A reader of the description would not expect the third collision.

The paragraph would be right as "Three other open pull requests …: RankGapsOnThickCrosses (#7685; …), RankGapsOnThickCrossesPartII (#7710; the two-lattice sequence) and DivisorClassesOnSurfacesOverFiniteFields (#8015; universe invariance of sheaf cohomology)", the rest unchanged: of any two, the one that merges later renumbers its addition and its citations.

## N01 — The downstream consumers do not name the roadmap §2.26 was written for

`## Downstream consumers` (line 10147) still has no sentence for §2.26. One would complete the record, for example "TwistedBundlesAndHermitianPencils uses the ℓ-adic Kummer sequence of §2.26 in its Conventions and §§0.1, 1.1–1.3 and 4.3".

## Previous findings

- none: the previous report (of `825b153`) had no finding. Its small corrections and format note:
- C01 (colliding §2.26 additions) — partly repaired: the description now says "Two other open pull requests also append a section numbered 2.26"; a third has appeared since (C01 above).
- C02 (symbol of the plain limit) — repaired: "The natural map from the `i`-th cohomology of the derived limit … onto the plain limit has kernel `lim¹_n H^(i−1)(X_ét, μ_(ℓⁿ))` …; every statement below is about the plain limit."
- N01 (downstream consumers) — not repaired: repeated as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.26, added sentence: `H^i(R lim_n RΓ(X_ét, μ_(ℓⁿ))) → lim_n H^i` is onto with kernel `lim¹_n H^(i−1)` | Milnor sequence of a tower of complexes; `i = 0`; `Spec ℂ`, `i = 1`; `Spec ℂ(t)`, `i = 2` | `0 → lim¹ H^(i−1) → H^i(R lim) → lim H^i → 0`; `H^(−1) = 0`, both `ℤ_ℓ`; `lim¹ ℤ/ℓⁿ = 0`, both `0`; transitions of `ℂ(t)^×/ℓⁿ` onto, `lim¹ = 0`, both `0` | holds | none |
| "the two agree … for instance when the groups `H^(i−1)(X_ét, μ_(ℓⁿ))` are finite" | finite tower; abstract tower `ℤ ← ℤ ← …` by `×ℓ` | finite groups are Mittag-Leffler, `lim¹ = 0`; `lim¹ = ℤ_ℓ/ℤ ≠ 0`, so a hypothesis is needed in general | holds | none |
| "every statement below is about the plain limit" | `ellAdic_kummer_sequence`, `ellAdic_tower_strict`, `ellAdic_kummer_kernel` and their route | each uses only the levels `H^i(X_ét, μ_(ℓⁿ))` and the transitions of `kummer_transition`; no derived limit enters | true | none |

The rows for the untouched statements stand as in the previous review, of `825b153`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.26 (changed sentence) | no other roadmap; own §§2.11, 2.22 as before | yes | yes | the added sentence adds no need |

- Source locators: the added sentence carries none and needs none (the Milnor sequence for a tower of complexes of abelian groups); the seeded sample's 15 targets lie outside the change.
- Consistency inside the README: the paragraph on interfaces consumed by the arithmetic roadmaps (item (iv), line 10505) allows `lim H^q` in place of `H^q R lim` only under a stated `lim¹` vanishing; the added sentence agrees with it.
- Merge base against head: 101 insertions, 0 deletions in the folder; one heading added (§2.26), no layer or item removed or retitled, no Lean declaration changed. Nothing changes outside the three folders the pull request names.
- Checks run at this head: `depcheck: 90 roadmaps, 386 edges, 0 problem(s)`; `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`; the worker's automatic checks all passed. `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` elaborates with exit 0 and 66 `sorry` warnings, nothing else.
- Pull request text read against the head: the title names the roadmap the pull request adds; for this folder the description says it adds §2.26 as a new section at the end of a layer and nothing else, and that κ's kernel, when `H²(X, ℤ_ℓ(1))` is finitely generated, is the saturated `ℤ_ℓ`-span of Chern classes; both agree with the head. One sentence is out of date (C01).
- Overlaps: the heads of #7685 (§§2.26–2.29), #7710 (§2.26) and #8015 (§2.26) opened and read; no id this README cites is dropped by an open pull request, and this pull request drops none.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, StackPointsAndResidualGerbes, FunctorOfPoints (main), EtaleCohomologyFoundations (open) as in the previous review; nothing shared (owner of §2.26's statements: SchemeAndStackFoundations). Only the id 2.26 is shared, with the additions of RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII and DivisorClassesOnSurfacesOverFiniteFields on other subjects (C01).

Source independence: 1 passage compared (changed passages only: the added sentence of §2.26) with 1 source (item (iv) of this README's own interface paragraph, the only other text on the point; the sentence cites no external source), none shared beyond formulas and standard names; largest share: none, §2.26 has no locator; arrangement not compared (no layer added, removed or reordered).

Research link: §2.26 is the ℓ-adic Kummer sequence that Tate (1966, Séminaire Bourbaki exposé 306, §5) uses to tie the Tate conjecture for divisors over a finite field to the Brauer group; TwistedBundlesAndHermitianPencils builds its reduction on it. Rests on the previous review's reading of Tate and on the consumer's README.

Scope: mainstream mathematics — §2.26 (étale cohomology, Brauer groups) is the ℓ-adic Kummer sequence of Tate, Séminaire Bourbaki vol. 9 (1966), exposé 306, §5, p. 435 (venue read from the Numdam copy). Its finite-level inputs are Stacks 03P8 and 03PL. The author (`CBirkbeck`) is not an author of these sources.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
