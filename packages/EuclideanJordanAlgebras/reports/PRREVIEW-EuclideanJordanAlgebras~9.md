# Review of EuclideanJordanAlgebras (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** Incremental re-review of the 86 lines changed since `279a23c`: accepted, no finding. The three small corrections of the previous review are repaired and the repairs are sound: the rank-one statement of §6.3 no longer assumes simplicity and is true as restated, the account of Tau Ceti names declarations that exist at the pin, and "Koecher's theorem" is marked as this roadmap's name. No small correction remains; four format notes are carried over, none blocking. For the human reviewers: Faraut–Korányi remains unread, and the ownership note on the compact Albert algebra stands.

## N01 — In §6.4 (lines 660 and 668), "that layer" and "Layer 8" still follow "LieHighestWeight §8.5"

"that section" would fit the antecedent, and line 668 and the heading "From LieHighestWeight Layer 8" of the supplier contracts (line 871) could name §8.5 too. Under that heading the Jordan identity is now, correctly, a Tau Ceti instance; it would sit as well under "From Tau Ceti".

## N02 — Untouched text (Scope and ownership, line 806): the roadmap it delimits itself against is not named

"the roadmap on the mathematical foundations of quantum systems (its §1.6, §1.8, §2.1 and §2.3)" is QuantumFoundations, on `main` with those four sections; naming it lets a reader find it.

## N03 — In §1.1 (line 145), the Faraut–Korányi citation is by chapter only

§1.1 cites "Chapter II" with no result number.

## N04 — Untouched text (`Suggested.lean`, docstring of `spectralTrace`, line 122): "`0` when there is none" reads as "no primitive idempotent"

"and `0` when no such functional exists" would say what the definition does.

## Previous findings

- none: the previous report (of `279a23c`) had no finding (no R01).
- Its C01 — repaired: §1.1 has an `*In Tau Ceti:*` line of four declarations, the contracts name `isInternal_peirceSpaces`, and §6.4 and the contracts call the Jordan identity "an `IsCommJordan` instance in Tau Ceti"; all exist at the pin.
- Its C02 — repaired: `simple_rank_one (hr : rank J = 1)` has no simplicity hypothesis; §6.3 reads "every EJA of rank `1`, simple or not, is isomorphic to `ℝ`" and lists §2.3 among its needs.
- Its C03 — repaired: the summary and §4.3 read "the statement this roadmap calls Koecher's theorem".
- Its N01 — not repaired: lines 660 and 668; written again as N01. Its N02–N04 are unchanged; written again under the same numbers.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 (text, line 659, and *Needs:*) | LieHighestWeight §8.5 | yes, at this head (heading at line 1663 of its README) | yes: carrier, coordinate product, `NonAssocCommRing`/`Module ℝ`, `IsCommJordan`, formal reality, trace and cubic, characteristic identity, trace-form associativity, diagonal frame and Peirce products, dimension 27 | its README changed since `279a23c` only outside §8.5 (hunks at lines 439, 2245, 2575, 2665) |
| §6.4 (*Needs:*) | CompactQuantumMetricSpaces §0.2 | yes ("Positive maps and states", line 199) | yes, as in the previous review; its README is unchanged since `279a23c` | — |

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §6.3 / `simple_rank_one`: rank one implies `J ≅ ℝ`, simplicity not assumed | `ℝ`; `ℝ²`; zero algebra; dual numbers `ℝ[ε]/(ε²)` | `ℝ`: rank 1, identity map. `ℝ²`: rank 2, excluded. Zero: only the empty frame, rank 0, excluded (and `0 ≄ ℝ`). Dual numbers: frame `{1}`, rank 1, dimension 2, but `ε² = 0` so not formally real | holds; formal reality is needed and is a binder of the elaborated type | none |
| §6.3, the route "each `ℝ[x]` has dimension at most 1 and contains `x` and `e ≠ 0`" | rank 1 with `e = 0` | `e = 0` forces `J = 0`, `dim ℝ[x] = 0`, rank 0, contradicting rank 1; so `e ≠ 0`, `ℝ[x] = ℝe`, `x ∈ ℝe` | holds, by the definition of rank in §2.3 | none |
| §4.3, unital linear order isomorphism is a Jordan isomorphism | `ℝ²` coordinate swap; `ℝ²` scaling `(s,t) ↦ (2s,t)` | swap: fixes `e`, preserves the cone and the product. Scaling: preserves the cone, `f(e) = (2,1) ≠ e`, `f(e²) = (2,1) ≠ f(e)² = (4,1)` | holds; agrees with the Check that the unit hypothesis is needed | none |
| §1.1 `*In Tau Ceti:*` line | `npowRec_add` at `m = n = 1` | `npowRec 2 x = x * (x * 1)` against `npowRec 1 x * npowRec 1 x = (x*1)*(x*1)`: both `x ∘ x` | the four declarations state power-associativity, commuting `L`, and closure and associativity of the span, under `IsSMulRegular J 2` | none |
| §6.4, Jordan identity of the compact Albert algebra | the instance at the pin | `instance : IsCommJordan (CompactAlbertAlgebra R)` in `TauCeti/Algebra/AlbertAlgebra/Compact/Jordan.lean`, for `R` with `2` invertible; `R = ℝ` qualifies | the README's sentence is true at the pin | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `279a23c`.

- Change since `279a23c`: `README.md` (29 lines), `Suggested.lean` (5), and `STATUS.md`, `PROGRESS.md`, `metadata.toml`, the last three identical to `main`'s (a merge of `main`; `core = true` is on `main`). The pull request's own change to the folder is 40 lines of `README.md` and `Suggested.lean`.
- Source locators checked: 1. Westerbaan–Westerbaan–van de Wetering, Proposition 36, printed p. 356 (WWvdW2019 line 476): a unital order isomorphism between EJAs is a Jordan isomorphism; the source gives the statement no name, as the README now says. Of the seeded sample only §1.1 falls in the changed passages; its change cites no source.
- Library declarations opened at the pin (Mathlib `9a422c5`, Tau Ceti `f98bd9c`, both unchanged): `TauCeti.Jordan.npowRec_add`, `commute_mulLeft_npowRec`, `mul_mem_span_range_npowRec`, `mul_assoc_of_mem_span_range_npowRec` (`TauCeti/Algebra/Jordan/PowerAssoc.lean`); `TauCeti.Jordan.isInternal_peirceSpaces` (`TauCeti/Algebra/Jordan/Peirce.lean`); the `IsCommJordan` instance above.
- Elaborated signature of `simple_rank_one` compared with §6.3: it carries `IsCommJordan J`, `Module.Finite ℝ J` and `IsFormallyReal J`, and no simplicity hypothesis; README and Lean agree.
- Dependency check: `depcheck: 113 roadmaps, 507 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Automatic checks: all pass at this head (one note on the bare `import Mathlib`, not a remark). Elaboration: 30 warnings, all `declaration uses sorry`; no error.
- Pull request text: the description's entry for this roadmap (rank one without simplicity, marked strengthened; the Albert Jordan identity as Tau Ceti's instance; "Koecher's theorem" as this roadmap's name) agrees with the head; the head contradicts no sentence of it. No other open pull request changes this roadmap, and this one drops no id.
- Filed text: none found.

Overlap check: read RieszDistributionsAndFractionalIntegralsOnMatrixCones and ZonalPolynomialsOfMatrixArgument (open), GammaBetaAndLaplaceIntegralsOnMatrixCones and QuantumFoundations (`main`), as in the previous review; the third list is empty; nothing newly shared. The matrix-cone roadmaps take the Jordan structure theory from this roadmap, its owner; QuantumFoundations owns the JB-algebra forms, this roadmap the forms without a norm. The change moves no object.

Source independence: changed passages only, 2 passages (§4.3 and §6.3) compared with 1 source, none shared. Largest share: Faraut–Korányi, 25 of 32 locators. Contents not compared again: no layer added, removed or reordered.

Research link: The README's sources tie the roadmap to research. The sequential-product layer is van de Wetering (2020), Proposition 3.9 and Theorem 4.2, in finite dimension. Koecher's theorem of §4.3 is Westerbaan–Westerbaan–van de Wetering (2019), Proposition 36 (read). The faces of §3.5 are those Lourenço (2021) uses for error bounds on symmetric cones.

Scope: mainstream mathematics — Faraut–Korányi, Oxford University Press 1994 (publisher's page) carries the structure theory, symmetric cones, Koecher–Vinberg and classification; Westerbaan–Westerbaan–van de Wetering, EPTCS 287 (2019), read from the paper; van de Wetering, J. Pure Appl. Algebra 224 (2020), venue as the README gives it. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: no fingerprint report was available for this head, so the kinds the pull request's record under `goals/fingerprint-changes/` gives for this roadmap's units were not checked.
- Faraut–Korányi, *Analysis on Symmetric Cones*: not read; no legal copy is on record. Its 25 locators lie in text unchanged since `279a23c`, among them Corollary IV.1.5 on the *Needs:* line of §6.3.
- Foulis–Bennett and Gudder–Greechie (§7.1): paywalled; untouched text.
- The journal venue of van de Wetering (2020) was not confirmed on the publisher's page; the arXiv version is the one cited by number.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi carries 25 of the 32 locators, and no legal copy was found. This review compared only the changed passages, which draw on Westerbaan–Westerbaan–van de Wetering alone.
- **Ownership.** LieHighestWeight §8.5 plans the Albert-specific spectral decomposition, trace-one primitives and three-element frames. §6.4 here (lines 666–670) derives them as instances of Layers 1–2 and leaves those targets to LieHighestWeight.
