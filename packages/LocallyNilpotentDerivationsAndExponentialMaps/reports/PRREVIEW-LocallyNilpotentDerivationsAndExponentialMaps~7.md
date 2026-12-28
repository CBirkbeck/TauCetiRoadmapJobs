# Review of LocallyNilpotentDerivationsAndExponentialMaps (pull request #7280 at 61292a5)
**Verdict:** accepted

**Summary.** Accepted: since the head last reviewed, the folder gained only the two generated record files that the merge of `main` brought in; `README.md` and `Suggested.lean` are unchanged, and every earlier finding stays repaired. There is one small correction (the description does not say that the pull request now also regenerates two goals lists) and one inherited format note, neither blocking. One question is left for a human: whether the regenerated lists should travel with this pull request.

## C01 — The description does not say that the pull request now regenerates `goals/GRH-items.md` and `goals/LMFDB-items.md`

A reader of the description expects changes in the fifteen roadmap folders and one fingerprint record; the merge of `main` at this head also rewrites the two generated goals lists (395 and 118 changed lines against the merge base), mostly in entries of roadmaps the pull request does not touch (ProfiniteCohomology, MetaplecticAutomorphicForms, ArithmeticGaloisDuality and others; none of this roadmap). I ran the repository's generator in its read-only mode on this head: it reports `Goals in sync: GRH (4844 items), LMFDB (1196 items)`, so both files are exactly what the generator makes of this tree and carry no hand-written text. The smallest repair is one sentence in the description: "The merge of `main` also regenerates `goals/GRH-items.md` and `goals/LMFDB-items.md` with `gen_goals.py --fix`; they equal the generator's output at this head." Dropping the two files from the pull request would do as well, since the lists are regenerated on `main` after a merge.

## N01 — Untouched text: README References, the Kojima and Saha entries, omit their publication years

In `TauCetiRoadmap/LocallyNilpotentDerivationsAndExponentialMaps/README.md` (References, lines 907 and 919) the two entries still give no year. They are unchanged from the merge base; completing them belongs to a separate pull request.

## Previous findings

- N01 — not repaired: the Kojima entry reads "Colloq. Math., as cited by Kuroda" and the Saha entry gives the arXiv number only; unchanged base text, carried above as a format note.

The previous report had no finding and no small correction of its own; the repairs it confirmed (four headline signatures in `Suggested.lean`, the three names in §§1.3, 2.1 and 5.5, the removed redundant cancellation variant) stand, as neither file changed.

## Verified sound

| statement | instances tried | stated side | computed side | result / change |
|---|---|---|---|---|
| §1.1 `D₁ⁿ = n! Dₙ`, cited by the new generated status text | translation on ℚ[x], a = x², n = 2 | D₁²(x²) = 2!·D₂(x²) | φ(x²) = x² + 2xt + t²: D₁ = 2x, D₂ = 1; D₁²(x²) = 2 = 2·1 | holds |
| same, characteristic 2 | translation on 𝔽₂[x], a = x² | D₁² = 2·D₂ = 0, yet D₂ ≠ 0 | D₁(x²) = 2x = 0, D₁² = 0; D₂(x²) = 1 | holds; D₁ does not determine φ, as §1.1 says |
| §1.1 non-example cited by the status text | x ↦ x + t + t² on ℚ[x] | not an exponential map | φ_s∘φ_t(x) = x + s + s² + t + t²; φ_{s+t}(x) differs by 2st ≠ 0 | holds |

The rows for every other statement stand as in the previous review, of `cc81feb`: the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.5 | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes, on main (`### 1.1 The additive identity`) | yes | unchanged section; resolved again at this head |
| §§3.2, 4.4 | PolynomialDecompositionAndRittTheory §2.1 | yes, on main (`### 2.1 Polynomial generators and the correspondence`) | yes | unchanged sections; resolved again |

- Change checked: 51 lines since `cc81feb`, all in the generated `STATUS.md` and `PROGRESS.md`, both identical to `main`'s copies; `README.md`, `Suggested.lean` and `metadata.toml` (`core = true`) are unchanged. No section, target, source or layer is added, removed or reordered.
- Source locators checked: none new; the diff adds no locator, and the seeded sample falls in no changed passage.
- Library declarations opened: the pinned Tau Ceti has no `TauCeti/RingTheory/ExponentialMap/` yet, so no item of the README is realised at the pin and no `*In Tau Ceti:*` line is owed.
- Dependency check: `depcheck: 160 roadmaps, 1058 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` exits 0 with `sorry` warnings only; the targeted build and the supplier-gap check passed in the worker's run.
- Fingerprints: 26 units of this folder, 23 editorial and 3 strengthened (§§3.2, 4.2, 4.5), none unclassified and each read by the check as recorded; the texts are those reviewed at `cc81feb`.
- Changes outside the folders: the fingerprint record and the two generated goals lists; the generator, run read-only on this head, reports both lists in sync.
- Filed text: none found.

Overlap check: read AutomorphismsOfTheAffinePlane on main and at the head of #6810 (the only closest-roadmap entry; the two pull requests merge cleanly), AdditivePolynomialsAndWoundUnipotentGroups §1.1 and PolynomialDecompositionAndRittTheory §2.1. Owners are unchanged: plane automorphisms, additive polynomials and polynomial Lüroth there; exponential maps and their invariants here. Nothing is shared.

Source independence: changed passages only; the diff adds no prose of the roadmap's own (two generated files, compared with no source), so nothing is shared. Largest share remains Kuroda, 20 of about 59 source mentions, as recorded previously; no layer was added, removed or reordered, so the earlier arrangement check stands.

Research link: Layers 4 and 5 are the exponential-map proof of cancellation for the plane (Crachiola and Makar-Limanov 2008; Bhatwadekar and Gupta 2015; Kuroda 2017) and the Makar-Limanov computations that Sai Krishna (arXiv 2023) uses toward characterising affine three-space in positive characteristic. This rests on the README's motivation and Kuroda §1.

Scope: mainstream mathematics — headline targets stated in J. Algebra 284 (2005) and 320 (2008), Proc. Amer. Math. Soc. 134 (2006), J. Algebraic Geom. 15 (2006), J. Pure Appl. Algebra 213 (2009), J. Algebra Appl. 14 (2015), Osaka J. Math. 54 (2017); venues verified from Kuroda's and Sai Krishna's reference lists and arXiv headers.

## Filed text

Filed text: none found.

## Not verifiable

- No new item. The earlier limitations on paywalled sources remain; no locator was checked again in this round.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged `goals/GRH-items.md` and `goals/LMFDB-items.md`; both are generated lists, they equal the generator's output on this head byte for byte, they hold no authored text and no entry of this roadmap, so nothing in them is this folder's to review (C01 asks the description to mention them, and the question below is for a maintainer).

## Source issues

- none

## For the human reviewers

- The head regenerates `goals/GRH-items.md` and `goals/LMFDB-items.md` (identical to the generator's output at this head). The contribution guide leaves these to the regeneration on `main`; decide whether they stay in the pull request or are dropped to avoid conflicts.
