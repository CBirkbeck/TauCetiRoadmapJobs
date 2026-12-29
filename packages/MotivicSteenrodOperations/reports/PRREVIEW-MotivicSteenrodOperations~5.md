# Review of MotivicSteenrodOperations (pull request #7211 at 8cfbaaa)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. This is an incremental re-review of 7 changed lines: the Check of §6.6 on the weight zero analogue now carries the scaling condition `φ(cx) = c φ(x)` that the statement of §0.2 has, and `metadata.toml` gained `core = true`, which settles one deferred point. There are no small corrections and no format notes; the deferred point on the second definition of `ν_i`-varieties in NormVarietiesAndRostVarieties stands on the board's record, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands
- D02 — resolved: `TauCetiRoadmap/MotivicSteenrodOperations/metadata.toml` now reads `topic = "math.KT"` followed by `core = true`.

## Previous findings

- none: the previous report, of `5a4b330`, raised no finding, small correction or format note; its carried points are D01 and D02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §6.6 Check (changed): weight zero operations `H̃^{2a+1,0} → H̃^{2aℓ+2,0}` vanishing on suspensions with `φ(cx) = cφ(x)` form the line of `βP^a` | `ℓ = 3, a = 1`, `φ = (βx)²`; `ℓ = 2`; `c = 2` | degree of `(βι)²`: `2·4 = 8 = 2aℓ+2`; vanishes on suspensions (a product); `φ(2x) = 4φ(x) = φ(x) ≠ 2φ(x)`: excluded by scaling, as needed; `ℓ = 2`: scaling is vacuous, `ι² = Sq^{2a+1}ι` | true; without the condition (the earlier wording) false for `ℓ = 3` | none |
| §0.2 weight zero statement, which the Check cites | product of `r` generators under `x ↦ cx`; `ℓ` odd | factor `c^r`; `c^r = c` for all `c` iff `r ≡ 1 mod ℓ−1`; `r ≥ 2` gives `r ≥ ℓ`, degree `≥ ℓ(2a+1) = 2aℓ+ℓ > 2aℓ+2` | agrees with the Check word for word in its hypotheses | none |
| `metadata.toml`: `core = true` | subject against the core areas | algebraic K-theory and motivic cohomology (`math.KT`): algebra, geometry, topology | core; key present, after the topic | none |

The rows for the untouched statements stand as in the previous review, of `5a4b330`.

Supplier citations of §6.6, the section the changed Check stands in:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.6 | UnstableMotivicHomotopyTheory §5.3 | yes, at this pull request's head: "5.3 Reduced cohomology, cofibre sequences and suspension isomorphisms" | yes | target 1 gives the long exact sequences of the cofibre sequences `sk_{r-1} → sk_r → S^r_s ∧ N_r V`, target 3 the simplicial suspension isomorphism, target 7 the `lim¹` sequence; for every pointed simplicial presheaf and coefficient ring |
| 6.6 | BordismFormalGroups §2.2 | yes, on main: "2.2 Steenrod algebras and mod-p Adams towers (F2.2)" | yes | defines `A_p`, states Milnor's theorem on the dual with `ξ_i`, `τ_i` and their degrees, and that the action on the product of degree-one classes of `(Bℤ/p)^n` at `p = 2` is free through degree `n`; all primes |

- Folder change since `5a4b330`: 7 lines (3 lines of the README replaced by 3, one line added to `metadata.toml`); no section, target, source, layer or Lean statement added or removed.
- Citations of the changed passage: §0.2 exists under the title "Bistable operations, Bocksteins, and operations in weight zero" and states the scaling condition, the dimension-one conclusion and the counterexample `x ↦ (βx)²` for `ℓ = 3`, `a = 1`. The changed sentence itself cites no other roadmap; the two supplier citations of its section are in the table above.
- Pull request text: the title and the bullet for this roadmap read against this head; no sentence contradicted, and the change (a corrected Check, the core key) removes or renames nothing they describe.
- Dependency check: `depcheck: 169 roadmaps, 1168 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 64 and 68) and nothing else; the file did not change.
- Automatic checks: all passed at this head. The other files changed since `5a4b330` lie in folders the pull request adds (AlgebraicCobordismAndDegreeFormulas, NormResidueIsomorphism, NormVarietiesAndRostVarieties, SeveriBrauerVarietiesAndMerkurjevSuslin, UnstableMotivicHomotopyTheory); none of their changed passages is one this roadmap cites for a changed section.
- Deferred point checked at this head: NormVarietiesAndRostVarieties §0.2 still defines `ν_i`-varieties and calls itself the one definition, while §4.4 here defines them too.
- Overlap check: read MotivicHomotopyAndCobordismDictionary, MotivesAndAlgebraicCycles, StableHomotopyKTheoryPartII, BordismFormalGroups; the classical Steenrod algebra and Milnor's dual are shared with BordismFormalGroups, which owns them (§2.2) and is cited; `ν_i`-varieties: D01.

Filed text: none found.

Source independence: changed passages only: 1 passage compared with 1 source (HW, whose Example 13.4.1 the roadmap says it departs from; the passage is the roadmap's own corrected statement, a formula and a dozen words); largest share HW, about 145 of about 225 locators; no layer added, removed or reordered, so the contents comparison stands as in the earlier review: independent.

Research link: Layers 4 and 6 are the Margolis exactness, the motivic degree theorem and the uniqueness of `βPⁿ` that Voevodsky (*On motivic cohomology with ℤ/ℓ-coefficients*, 2011) and Haesemeyer–Weibel (2019) use to prove the norm residue theorem; this rests on the README's overview and on HW §§6.7, 13.6–13.7 and 15.8, which I read.

Scope: mainstream mathematics — headline targets are stated in Voevodsky, Publ. Math. IHÉS 98 (2003), and Haesemeyer–Weibel, Annals of Mathematics Studies 200, Princeton University Press 2019; venues verified in the earlier round (Numdam; DOI 10.23943/princeton/9780691191041). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- HW Example 13.4.1 was not opened again in this round (no text of it is recorded for this roadmap here); the changed Check was verified by computation against §0.2, not against the source.
- The description beyond its bullet for this roadmap and its opening paragraphs describes the other folders of the pull request; those sentences were not checked here (each folder has a review of its own).

## Source issues

- none

## For the human reviewers

- none
