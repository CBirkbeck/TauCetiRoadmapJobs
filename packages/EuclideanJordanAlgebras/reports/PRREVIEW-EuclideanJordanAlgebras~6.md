# Review of EuclideanJordanAlgebras (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** Incremental re-review of the 42 lines changed since `1fc077c`: accepted, no finding. The whole change is in the two generated files `STATUS.md` and `PROGRESS.md`, which arrived by merging `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and the pull request's own change to this folder is still the three citations of LieHighestWeight §8.5, which resolve at this head. Three small corrections and four format notes are carried over, none blocking; only N01 concerns text this pull request changes. For the human reviewers: Faraut–Korányi remains unread, and the ownership note on the compact Albert algebra stands.

## C01 — Untouched text (README §1.1, §6.4 and the supplier contracts): the account of Tau Ceti predates the pinned commit

At the pinned Tau Ceti `f98bd9c` an implementer finds more than the README says, and one name it gives is missing. `peirceLinearEquiv` (From Tau Ceti, line 849) is declared nowhere in the pinned library; the decomposition at one idempotent is `TauCeti.Jordan.isInternal_peirceSpaces`. `IsCommJordan (CompactAlbertAlgebra R)` is an instance at the pin (`TauCeti/Algebra/AlbertAlgebra/Compact/Jordan.lean`), yet §6.4 (line 657) and line 872 call it a target of LieHighestWeight. The first half of §1.1 is proved in `TauCeti/Algebra/Jordan/PowerAssoc.lean`.

Smallest repair: replace the missing name, say that the pin proves the Jordan identity, and add an `*In Tau Ceti:*` line to §1.1.

## C02 — Untouched text (`Suggested.lean`, `simple_rank_one`, line 255; README §6.3): rank one already forces `J ≅ ℝ`, so simplicity is not needed

If `rank J = 1` the one-member Jordan frame is `{1}`, so `1` is primitive and the spectral theorem gives `J = ℝ·1`. The statement is true as written, but `hs` hides that rank one suffices. Either drop `hs`, or keep it and say in §6.3 that every EJA of rank one is `ℝ`.

## C03 — Untouched text (README summary, line 15, and §4.3): the cited source does not attribute the theorem to Koecher

Westerbaan–Westerbaan–van de Wetering, Proposition 36 (printed p. 356), proves the statement of §4.3 but gives it no name; it cites Koecher only for the Koecher–Vinberg theorem. Either add a locator for the attribution, or say that the name is this roadmap's.

## N01 — In §6.4 (lines 654 and 657), "that layer" now follows "LieHighestWeight §8.5"

"that section" would fit the new antecedent. The heading "From LieHighestWeight Layer 8" of the supplier contracts could name §8.5 too.

## N02 — Untouched text (Scope and ownership, line 800): the roadmap it delimits itself against is not named

"the roadmap on the mathematical foundations of quantum systems (its §1.6, §1.8, §2.1 and §2.3)" is QuantumFoundations, on `main` with those four sections; naming it lets a reader find it.

## N03 — Untouched text (README §1.1, line 145): one Faraut–Korányi citation is by chapter only

§1.1 cites "Chapter II" with no result number.

## N04 — Untouched text (`Suggested.lean`, docstring of `spectralTrace`, line 123): "`0` when there is none" reads as "no primitive idempotent"

"and `0` when no such functional exists" would say what the definition does.

## Previous findings

- none: the previous report (of `1fc077c`) had no finding (no R01).
- Its N01 is not repaired: lines 654 and 657 still read "that layer". Written again as N01.
- Its C01–C03 and N02–N04 lie in text unchanged since `1fc077c` (`README.md` and `Suggested.lean` are byte-identical to that head); written again under the same numbers.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 (text, line 653, and *Needs:*) | LieHighestWeight §8.5 | yes, at this head (heading at line 1663 of its README) | yes: carrier, Jordan product, `NonAssocCommRing`/`Module ℝ`, `IsCommJordan`, trace, cubic, characteristic identity, trace-form associativity, formal reality, diagonal frame and Peirce products, dimension 27 | since `1fc077c` its README changed only in *Needs:* lines and cross-references (§7.1, §8.3, §8.4, §8.6); §8.5's statements are unchanged |
| §6.4 (*Needs:*) | CompactQuantumMetricSpaces §0.2 | yes ("Positive maps and states") | yes, as in the previous review; its README is unchanged since `1fc077c` | — |
| Summary (line 34) | LieHighestWeight §8.5 | yes, at this head | yes: the compact Albert algebra | — |

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.3, `Tr L_p ≥ 1` for a nonzero idempotent (cited by the changed status text as the next target) | `ℝ`, `p = 1`; `Herm₂(ℝ)`, `p = diag(1,0)`; `p = 0` | `Tr = 1` (equality); `dim J_1 + ½·dim J_½ = 1 + ½ = 3/2`; `p = 0` gives `0 < 1`, so "nonzero" is needed | holds | none |
| §1.2, spectral theorem with distinct coefficients (the changed status text says it is §1.2) | zero algebra; `ℝ²`, `x = (3,3)` | empty system, empty sum `0 = 1`; one idempotent `(1,1)` with coefficient `3`, not two with equal coefficients | holds; status text agrees with §1.2 | none |
| §6.4, compact Albert algebra of §8.5: rank 3, `d = 8`, dimension 27 | dimension formula against §8.5's "dimensions 27/26" | `3 + 8·3·2/2 = 27`; trace-zero part `26` | holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `1fc077c`.

- Change since `1fc077c`: `STATUS.md` (+21/−12) and `PROGRESS.md` (+9), both identical to `main`'s copies; the folder's difference from `main` is still 6 lines of `README.md`. The pins are unchanged (Mathlib `9a422c5`, Tau Ceti `f98bd9c`).
- The status text's section references (§0.1, §0.2, §1.1 scalar extension `K ⊗ J` used by §2.4, §1.3, §2.1 `J_1(c) = ℝ c`, §2.3) were each matched to the README's headings and lines 141, 168, 202, 268. The declarations it links (`spectralResolution` and others) are of a later Tau Ceti commit than the pin: `TauCeti/Algebra/Jordan/` at the pin has no `Spectral.lean`, so no statement of `Suggested.lean` is proved at the pin.
- Source locators checked: 0 new; the changed passages cite no source and no target of the seeded sample falls in them.
- Library declarations opened at the pin: the directory `TauCeti/Algebra/Jordan/` (six modules; `peirceLinearEquiv` absent from the whole library).
- Cross-roadmap citations resolved: LieHighestWeight §8.5 (this head), CompactQuantumMetricSpaces §0.2, QuantumFoundations §§1.6, 1.8, 2.1, 2.3 (its only change since `1fc077c` is in §9.1).
- Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass at this head (one note on the bare `import Mathlib`, not a remark). Elaboration: 30 warnings, all `declaration uses sorry`; no error.
- Pull request text: the description's general sentence that citations naming a single section's object now name that section covers this folder's change; the head contradicts no sentence of it. Every other folder the pull request changes is one of its own roadmap folders. The other open pull request that touches this roadmap merges cleanly with this one.

Overlap check: read GammaBetaAndLaplaceIntegralsOnMatrixCones and ZonalPolynomialsOfMatrixArgument (open; the lines where they cite this roadmap) and QuantumFoundations (`main`, §1.6); the third list is empty; RieszDistributionsAndFractionalIntegralsOnMatrixCones as in the previous review. The open roadmaps take the Jordan structure theory from this roadmap, its owner; QuantumFoundations owns the JB-algebra forms of the quadratic representation, inverses and positivity, this roadmap the forms without a norm. The change moves no object.

Source independence: changed passages only, 30 added lines of generated status text compared with 0 sources; they cite no source and carry no source wording. Largest share: Faraut–Korányi, 25 of 32 locators. Contents not compared again: no layer added, removed or reordered.

Research link: The README's sources tie the roadmap to research. The sequential-product layer is van de Wetering (2020), Proposition 3.9 and Theorem 4.2, in finite dimension. Koecher's theorem of §4.3 is Westerbaan–Westerbaan–van de Wetering (2019), Proposition 36 (read). The faces of §3.5 are those Lourenço (2021) uses for error bounds on symmetric cones.

## Not verifiable

- Faraut–Korányi, *Analysis on Symmetric Cones*: not read; no legal copy is on record (a book of Oxford University Press). Its 25 locators lie in untouched text.
- Foulis–Bennett and Gudder–Greechie (§7.1): paywalled; untouched text.
- The end of the pull request's description was not available to this review (the copy read stops in its paragraph on SurfaceGroupCharacterVarieties); the part read does not name this folder.

## Source issues

- none

## For the human reviewers

- **Not tested.** Faraut–Korányi carries 25 of the 32 locators, and no legal copy was found. This review compared only the changed passages, which cite no source.
- **Ownership.** LieHighestWeight §8.5 plans the Albert-specific spectral decomposition, trace-one primitives and three-element frames. §6.4 here (lines 660–664) derives them as instances of Layers 1–2 and leaves those targets to LieHighestWeight.
