# Review of HigherHidaAndColemanTheory (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: since `5ec944d` the folder changed only by a merge of `main` (the progress and status files, and one line number in the Tau Ceti contract); the pull request's own change is still the two citation lists of §2.2 and of Layer 2's Dependencies, which resolve at this head. There are no findings; one inherited small correction and two format notes on text of `main` remain, none blocking. The fingerprint classifications could not be verified; nothing new is left for a human to decide.

## C01 — Untouched text: README.md, Exact supplier contracts, still contains ten supplier-gap requests

The contracts (lines 1506–1730) still request the two solid-coefficient extensions, the coherent-correspondence and subcanonical-vanishing extensions, the two Igusa towers, the abelian-type affinoid basis, projective Banach cohomology, support duality and the Klingen integral model, as requests and not as citations of supplied statements. They are inherited from `main`; this pull request changes none of them. A separate pull request would state each extension in its supplier, at the end of the appropriate layer, and cite it, or state it here where it is special to this roadmap.

## N01 — Untouched text: README.md, the AdicCoefficientsAndComparisons contract uses slugs without section numbers

At lines 1495–1497 the three slugs are §§L2.3, L2.7 and L2.8, as the *Needs:* line of §2.2 now writes them. Adding the numbers before the slugs would let a reader match the two lists.

## N02 — Untouched text: README.md, From Tau Ceti, a line number after `HeckeCosetModule.instRingHeckeRing` no longer matches the pin

Line 1490 gives `TauCeti/NumberTheory/HeckeRing/Associativity.lean:484`; at the pinned Tau Ceti (`9843f4f`) the instance stands at line 540 of that file, and line 484 is inside a proof. The neighbouring `Commutativity.lean:442` is right at the pin. The declaration's name and file alone would not drift.

## Previous findings

- None: the review of `5ec944d` had no R-numbered finding. Its inherited C01 and N01 are unchanged and carried above.

## Verified sound

| Statement | Instances tried | Values computed (one side / other side) | Result | Change |
| --- | --- | --- | --- | --- |
| From Tau Ceti contract: `HeckeCosetModule.mul_comm_of_antiInvolution` (commutative when an anti-involution fixes every double coset), the changed line | Δ=S₃, H=1, ι=inversion; Δ=GL₂(ℚ_ℓ), H=GL₂(ℤ_ℓ), ι=transpose | S₃: ι sends coset {(123)} to {(132)}, hypothesis fails; (12)(13)=(132) ≠ (123)=(13)(12), ring ℤ[S₃] not commutative. GL₂: transpose fixes each K·diag(ℓ^a,ℓ^b)·K | Hypothesis is needed and is the pinned one (`h_fix`, `[CommSemiring R]`); README's wording agrees | none |
| §2.2 *Needs:* citing AdicCoefficientsAndComparisons §§L2.3, L2.7, L2.8 | A=ℤ/4, Y=𝔸¹_A⊂ℙ¹_A, F=O_Y², boundary parameter u | ker(u·)=0 on A[u]; Bl_(u)(ℙ¹_A)=ℙ¹_A; g⁻¹(Y)=Y; O² on ℙ¹_A restricts to F | Cartier boundary, strict refinement and rank-two extension over a nonreduced base, as L2.3, L2.7, L2.8 state | none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | AdicCoefficientsAndComparisons §L2.3 | head, line 1021 | yes: strictness from topological density, also non-reduced | heading carries the id and the former slug |
| §2.2 | AdicCoefficientsAndComparisons §L2.7 | head, line 1140 | yes: Cartier-boundary compactifications initial over noetherian affine S, strict refinements | same |
| §2.2 | AdicCoefficientsAndComparisons §L2.8 | head, line 1165 | yes: finite locally free extension, locally constant rank | same |
| §2.2 | AutomorphicBundlesPartII §3.1 | head, line 376 | yes: cohomological correspondences | unchanged supplier |
| §2.2 | AutomorphicBundlesPartII §3.10 | head, line 562 | yes: contracted support filtrations | unchanged supplier |

- Incremental diff: 48 lines, all brought by the merge of `main` (PROGRESS.md, STATUS.md, README line 1490: `Commutativity.lean:459` → `:442`). Base diff: two citation lists, README lines 146 and 273; no section, target, source, supplier or Lean declaration added or removed.
- Library declarations opened at the pin `9843f4f`: `HeckeCosetModule.mul_comm_of_antiInvolution` (TauCeti/NumberTheory/HeckeRing/Commutativity.lean, line 442), `HeckeCosetModule.instRingHeckeRing` (Associativity.lean, line 540), `TauCeti.Compactification` (AlgebraicGeometry/Compactification/Basic.lean, line 61).
- Cross-roadmap citations resolved: 5 (table above), plus SmoothRepresentationsOfLocalGroups §SR.4.1 at line 2891 for the changed contract line. None of the fifteen seeded targets lies in changed text.
- PR text: the sentence “In the other changed READMEs only citations change, or names and numbers that belong to one” covers this folder; counts confirmed against `main`: 91 READMEs, 15 `Suggested.lean` files, one classification file (107 files).
- Automatic checks at this head: all passed, the targeted build and the supplier-gap check included; ten gaps inherited. `depcheck: 169 roadmaps, 1187 edges, 0 problem(s)`. `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: no error, no warning; it has no declaration, so signature and one-tactic probes have no subject.
- Metadata: `topic = "math.NT"`, `core = true`.
- Filed text: none found.

Overlap check: the earlier audit read PadicFamiliesPartII, AutomorphicBundlesPartII and OverconvergentAutomorphicForms; its ownership conclusions stand, no object changed. The compactification inputs stay owned by AdicCoefficientsAndComparisons §§L2.3, L2.7, L2.8. No cited id is dropped by an open pull request; the one other open pull request touching this folder merges cleanly with this head.

Source independence: changed passages only — 0 passages and 0 new sources since `5ec944d` (the one changed README line alters a line number); the earlier comparison stands (largest locator share: BP-Coleman); arrangement not reopened, no layer changed.

Research link: the headline targets are the main theorems of Boxer–Pilloni on higher Hida theory for Siegel modular forms (2026) and higher Coleman theory (2021), with Pilloni's singular-weight results (2020); the changed §2.2 is the compactification input of BP-Hida §2.1. Rests on the README's Summary and References and on BP-Hida p. 7.

Scope: mainstream mathematics — number theory. Boxer–Pilloni, Épijournal Géom. Algébrique 6 (2022), art. 16 (venue read on the article's first page); Boxer–Pilloni, Invent. Math. 244 (2026) and Pilloni, Duke Math. J. 169 (2020), venues as the README gives them with DOIs, the author copies read carrying none; Higher Coleman theory is a preprint beside these. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made (the check failed or ran out of time); the kinds given in the pull request's classification file were not assessed.
- Humphreys-BGG remains uncertified and outside the change; it was not requested again.
- The earlier limitation on publisher verification of BP-Hida and Pilloni-Singular remains; no venue was rechecked in this incremental review.

## Source issues

- **Misprint** in BP-Hida at Lemma 2.1.5, printed p. 7: the source says to blow up the open scheme X along the boundary ideal; it should be the ambient compactification X̄ that is blown up; affects the proof.

## For the human reviewers

- none
