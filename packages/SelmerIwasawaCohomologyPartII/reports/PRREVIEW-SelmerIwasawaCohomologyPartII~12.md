# Review of SelmerIwasawaCohomologyPartII (pull request #4856 at c55486b)

**Verdict:** accepted

**Summary.** An incremental re-review of 48 changed lines since `cb1d41f`. Accepted with no finding. The whole change is two generated files, `STATUS.md` and `PROGRESS.md`, which arrive with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged. The mathematics the two files state (special inert primes of ℚ(i), the quartic places at 17 and 103, the norm of an extended ideal) was recomputed and agrees with README §1.5. One format note on untouched text stands, not blocking; nothing is left for a human to decide.

## N01 — Untouched text: 102 lines of the README carry locators into a text extraction that a reader does not have

Examples are "ltxzz line 6617" in §7.2 and "ltxzz-published line 1533" in §1.5. A reader holding the arXiv or published version cannot resolve them. Most stand beside a theorem, definition or page number, so dropping the line numbers loses nothing. For a separate pull request.

## Previous findings

The previous review had no finding (R-numbered) and no small correction; its one format note is accounted for here.

- N01 (previous) — not repaired: untouched text, for example "(ltxzz-published, Definitions 3.3.1–3.3.4 and Remark 3.3.3, p. 147; ltxzz-published line 1533; …)" in §1.5; kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `STATUS.md`, named results: q special inert in ℚ(i) iff q ≡ 3 (mod 4); README §1.5 Gaussian Checks | q = 2, 3, 5, 7, 11, 13 | 2 ramified and even: no; 3, 7, 11 inert, norm 9, 49, 121: yes; 5, 13 split: no | agrees with README (3 accepted; 5, 2 rejected) | none |
| `STATUS.md`, norm of extended ideal N(v𝓞F) = N(v)^[F:K] | K=ℚ, F=ℚ(i), v=(3), (5), (2); F=K | 9=3², 25=5², 4=2²; degree 1 gives N(v) | holds, split and ramified included; README "norm 9" | none |
| `STATUS.md`, recognition: p unramified and one prime above v with f = [F:K] implies v𝓞F prime | Σ eᵢfᵢ = n with f₁ = n | forces g = 1, e₁ = 1; without full degree (5 in ℚ(i): f = 1, g = 2) fails | holds; hypothesis needed | none |
| `STATUS.md`, frontier: (17, √2−6) special inert, not very special (README §1.5) | √2 ≡ 6: 36 ≡ 2 mod 17; α² ≡ 3; 7 mod 17 | 3 nonsquare mod 17 (inert); 7 nonsquare mod 17 (not split in ℚ(√2,√7)) | agrees with README | none |
| `STATUS.md`, frontier: (103, √2−38) very special | 38² = 1444 ≡ 2 mod 103; α² ≡ 35; 7 mod 103 | 35 nonsquare (inert); 7 a square (splits in ℚ(√2,√7)) | agrees with README | none |
| `STATUS.md`, coverage: predicate "odd prime absolute norm, unramified in F, prime in 𝓞F" against README §1.5 | README: v≠0, v prime, absNorm a prime p≠2, p unramified at every prime of 𝓞F, v𝓞F prime | prime absNorm gives v≠0 and prime, so the clauses coincide; v with absNorm p² rejected by both | same predicate | none |
| `STATUS.md`, coverage block: layer ids | README layers at head and at the merge base | Layer 1–8 in both, 8 ids in the block, none renamed | consistent | none |

The rows for untouched statements stand as in the previous review, of `cb1d41f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| `STATUS.md`, frontier (very special inertness) | ShimuraVarieties §5.1 | yes, "CM types, reflex fields and reflex norms", on `main` | yes: the reflex fields the reflex closure is formed from; same citation as README §1.5 *Needs:* | generated text; no README section changed |
| `STATUS.md`, frontier (Layer 2) | PELModuliPartII (integral models) | yes, §§8.1, 8.2, 8.7 on `main` | yes, as the README's contract cites them | generated text |

- Source locators read against the text: none; the change adds no locator and no seeded sample target falls in a changed passage.
- Library declarations opened: the pinned Tau Ceti (`f98bd9c`) was searched for `IsSpecialInert` and has none, so no item of §1.5 is realised at the pin and no *In Tau Ceti:* line is due; the status files describe a later library commit (`03c4c88`).
- Cross-roadmap citations resolved: 2 (the table above).
- Dependency check output: `depcheck: 33 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against `main` the folder differs by 14 lines of `README.md` (the hermitian citation, as in the previous review); `STATUS.md` and `PROGRESS.md` do not differ from `main`'s; 8 layers of 8 present with their titles.
- Automatic checks: all pass on the worker's run. Changes outside the folder lie in the pull request's 38 roadmap folders only (38 READMEs, 4 Lean files).
- Elaboration of `Suggested.lean`: exit 0, no output; the file is unchanged, declares nothing, so the `#check` comparison and the one-tactic probe have no subject.
- Pull request text: title and description read against this head; the bullet on this roadmap ("gap hermitian-local-global … becomes a citation of HermitianFormsAndLattices §§3.1–3.2 and 3.4 … AdelicAlgebraicGroups is no longer a supplier") matches the folder's change against `main`; "README files (38) and four Lean files" matches; nothing contradicted. The 17 gaps the README declares are those `main` has (17 "must provide" contracts at this head), raised once in earlier rounds and not blocking.

Overlap check: read IgusaVarietiesAndTorsionConcentrationPartII, PELModuliPartII, PotentialAutomorphyInfrastructurePartII (the third list is empty); the change touches no object of the roadmap; nothing shared. The two ids listed as added twice (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, EndoscopicTransferAndUnitaryTraceComparison §2.17) are not cited by this roadmap: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 2 generated files compared with ltxzz-published at Definitions 3.3.1–3.3.4 (the only source passage they bear on), none shared beyond the definition's conditions; largest share ltxzz; no layer added, removed or reordered, so contents not compared.

Research link: Layers 5–8 state the two explicit reciprocity laws and the rank-zero and rank-one theorems of Liu–Tian–Xiao–Zhang–Zhu (arXiv 2019, published 2022) toward the Beilinson–Bloch–Kato conjecture for Rankin–Selberg motives; the changed citation supplies Landherr's theorem behind their uniformization data. Rests on the README's references and ltxzz as read.

## Not verifiable

- Whether the 17 gaps still declared will be met is a contract on the suppliers, not certified here.
- The library declarations that `STATUS.md` and `PROGRESS.md` name (for example `Ideal.IsSpecialInert`) are of a Tau Ceti commit later than the pin; they were not opened, only their stated mathematics was checked.

## Source issues

- none

## For the human reviewers

- none
