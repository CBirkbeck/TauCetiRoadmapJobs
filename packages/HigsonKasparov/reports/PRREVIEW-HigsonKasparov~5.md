# Review of HigsonKasparov (pull request #10264 at c343cad)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one change since the previous review is a clause of §10.2 saying that the faithful representation ρ acts on a Hilbert space in the universe of B, which is what the previous format note offered; the clause is true at the pin and agrees with the Lean statement. There is no small correction and no format note. The provenance and licence questions of the earlier reviews remain for the human reviewers.

## Previous findings

- N01 — repaired: §10.2 (line 499) now reads "a faithful representation ρ of B on a Hilbert space in the universe of B (the universe `TauCeti.CStarAction.RegularCrossedProduct.fromFull` requires; nothing is lost, …)". The previous report had no finding (R) and no small correction.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §10.2: ρ on a Hilbert space "in the universe of B", required by `fromFull` | README clause against the pin and the elaborated type of `bijective_unitizationK_map_fromFull` | pin: `fromFull` sits in a section with `{H : Type v}`, A : Type v; `regularAlgebra`, `of_injective` allow H : Type w. Lean theorem: `{A H : Type u_2}` | README = Lean = pin | none |
| §10.2: "nothing is lost … faithful representation on a separable Hilbert space in any universe" | B separable in Type v; B = 0; B = ℂ | GNS sum over a dense sequence of states is separable, hence ≅ ℓ²(ℕ) or ℂⁿ, which lift to Type v by `ULift`; B = 0: H = 0; B = ℂ: H = ULift ℂ | true | none |
| `bijective_unitizationK_map_fromFull` (statement cited by the changed text) | G trivial; ρ = 0 with G = ℤ, B = ℂ | trivial G: both crossed products B, map the identity, bijective; ρ = 0: K₀ ℤ → 0, excluded by `hρ` | unchanged and consistent with the new clause | none |

The rows for untouched statements stand as in the previous review, of `0e12853`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.2 | OperatorKTheory §1.3 | yes | yes | K₀ of a nonunital algebra; heading present at this head |
| 10.2 | OperatorKTheory §2.1 | yes | yes | K₁ of a unital algebra, polar deformation |
| 10.2 | OperatorKTheory §2.2 | yes | yes | nonunital K₁, functoriality |
| 10.2 | OperatorKTheory §5.1 | yes | yes | graded and Clifford conventions |
| 10.2 | OperatorKTheory §5.4 | yes | yes | KK_i(ℂ, B) ≃ K_i(B) |
| 10.2 | OperatorKTheory §6.3 | yes | yes | KK-equivalences induce isomorphisms |

The *Needs:* line of §10.2 did not change; OperatorKTheory did not change since `0e12853`, so the rows are as the previous review established them, with the headings confirmed present at this head.

- Source locators: none changed and none opened this round.
- Library declarations opened at the pin: `TauCeti.CStarAction.RegularCrossedProduct.fromFull`, `regularAlgebra` and `RegularCrossedProduct.of_injective` (`TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Regular.lean`): the universe of H is free for the last two and fixed to that of A for `fromFull`.
- Automatic checks: all of the worker's checks passed. Run again: `depcheck: 165 roadmaps, 1146 edges, 0 problem(s)`; `sections: 0 finding(s) against 9c8f9799ade2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HigsonKasparov/Suggested.lean` gives two `sorry` warnings (lines 80 and 97) and nothing else; the file did not change since `0e12853`.
- Changes outside the folder: `TauCetiRoadmap/OperatorKTheory/` only (the pull request's own supplier addition, unchanged since `0e12853`). `metadata.toml` has `core = true`. No fingerprint of an existing unit changes.
- Pull request text: title and description read against this head; nothing contradicted, and the added clause changes nothing they describe.
- Filed text: none found.

Overlap check: read OperatorKTheory, CStarClassification, FactorRigidity; nothing shared beyond what the earlier reviews recorded (KK products with OperatorKTheory, the Haagerup property with FactorRigidity, both cited); the diff adds no object.

Source independence: changed passages only; 1 passage compared with 0 sources: the added clause is a remark on a pinned library declaration and has no source counterpart. Higson–Kasparov has the largest share of the locators and remains unread; no layer was added, removed or reordered.
Research link: Kasparov–Skandalis (2003) use A(H), the Dirac extension and Higson–Kasparov's Theorems 6.10 and 7.8 to prove the Novikov conjecture for groups acting on bolic spaces (their §8, read); the README's Summary gives the Baum–Connes conjecture with coefficients for amenable and free groups.
Scope: mainstream mathematics — Higson–Kasparov, Invent. Math. 144 (2001); Kasparov–Skandalis, Ann. Math. 158 (2003); Guentner–Higson–Trout, Mem. AMS 148 (2000), as previously verified. Added Kasparov, Invent. Math. 91 (1988), and Tu, K-Theory 16 (1999), verified through [Kasparov's bibliography](https://as.vanderbilt.edu/math/bio/?who=gennadi-kasparov) and [Numdam's bibliography](https://www.numdam.org/articles/10.24033/asens.2283/).

## Filed text

Filed text: none found.

## Not verifiable

- Higson–Kasparov, p. 26, cited in §10.2 for the K-theory consequence of K-amenability: the article is paywalled and unread, as in the previous review; the locator did not change.
- Kasparov (1988) and Tu (1999), at the locators of §§11.3 and 11.6, remain unread; those passages did not change.

## Source issues

- none

## For the human reviewers

- Not tested: Higson–Kasparov carries the largest share of the locator occurrences (78 of 117 at the earlier count) and could not be read, so the wording and arrangement of Layers 2, 3, 5–9 were not compared with it.
- Licence: the README's Provenance section names FireflySentinel/bost-conjecture (Apache 2.0, by the pull request's author) as a source; the Lean file was not compared with it. Its headline statements are Higson–Kasparov's.
- Licence: the copyright line of `TauCetiRoadmap/HigsonKasparov/Suggested.lean` (line 2) names a person, not the pull request's account or the project.
