# Review of SelmerIwasawaCohomologyPartII (pull request #4856 at 453ffe3)

**Verdict:** accepted

**Summary.** An incremental re-review of 40 changed lines since `c55486b`. Accepted with no finding. The whole change is the two generated files `STATUS.md` and `PROGRESS.md`, which arrive with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged. The mathematics the new passages state (the completions at a special inert prime, the quartic field of `X⁴ + 6X² + 7`, the primes above 17 and 103) was recomputed and agrees with README §1.5. One small correction (a count in the pull request's description) and one format note on untouched text, neither blocking; nothing is left for a human to decide.

## C01 — The description counts fifteen changed Lean files; the head changes fourteen

A reader who checks the description against the diff finds one file fewer than announced and cannot tell which change was withdrawn. The description says "The pull request changes 51 README files and fifteen Lean files." Against the merge base with `main` this head changes 65 files: 51 `README.md` (which matches) and 14 `Suggested.lean`. The text that would be right is "51 README files and fourteen Lean files", or the fifteenth file named if one is meant that the diff no longer shows. Nothing the description says about this roadmap is affected: its bullet (gap hermitian-local-global becomes a citation of HermitianFormsAndLattices §§3.1–3.2 and 3.4; AdelicAlgebraicGroups no longer a supplier) matches the folder's 14 changed README lines.

## N01 — Untouched text: 102 lines of the README carry locators into a text extraction that a reader does not have

Examples are "ltxzz line 6617" in §7.2 and "ltxzz-published line 1533" in §1.5. A reader holding the arXiv or published version cannot resolve them. Most stand beside a theorem, definition or page number, so dropping the line numbers loses nothing. For a separate pull request.

## Previous findings

The previous review had no finding (R-numbered) and no small correction; its one format note is accounted for here.

- N01 (previous) — not repaired: untouched text, for example "(ltxzz-published, Definitions 3.3.1–3.3.4 and Remark 3.3.3, p. 147; ltxzz-published line 1533; …)" in §1.5; kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `STATUS.md`/`PROGRESS.md`: v special inert over p gives K_v ≅ ℚ_p, F_w unramified of degree [F:K], residue size p^[F:K]; README §1.5 | K=ℚ, F=ℚ(i), v=(3); F=K; CM quadratic | N(v)=p gives f(v/p)=1; p unramified in F gives e(v/p)=1, so [K_v:ℚ_p]=1; v𝓞F prime and unramified gives e=1, f=[F:K]; ℚ(i) at 3: ℚ₃(i), residue size 9; F=K: ℚ_p, size p | holds; quadratic case is README's "F⁺ᵥ≃ℚp", norm p² | none |
| `PROGRESS.md`: α²=√2−3 has minimal polynomial X⁴+6X²+7; primes other than 2, 7 unramified; 7 ramifies | (α²+3)²=2; discriminant of X⁴+aX²+b is 16b(a²−4b)² | α⁴+6α²+7=0; 16·7·8²=2¹⁰·7 (README §1.5 Check: 2¹⁰·7); N(√2−3)=9−2=7, so √2−3 generates a prime of norm 7 dividing the relative discriminant to odd power | holds | none |
| `STATUS.md`/`PROGRESS.md`: (17, √2−6) special inert, (17, √2+6) splits | 6²=36≡2 mod 17; α²≡6−3=3; α²≡−6−3≡8 | 3 has no square root mod 17 (inert); 8=5² mod 17 (splits) | holds; agrees with README Check "α² reduces to 3, a nonsquare" | none |
| `STATUS.md`/`PROGRESS.md`: (103, √2−38) special inert | 38²=1444≡2 mod 103; α²≡35 | 35 has no square root mod 103 (inert); norm 103, 103∤2·7 (unramified) | holds; agrees with README | none |
| `STATUS.md` frontier: 17 not very special, 103 very special over F⁺rflx=ℚ(√2,√7) (README §1.5) | 7 mod 17; 7 mod 103 | 7 has no square root mod 17 (does not split); 7=25² mod 103 (splits) | agrees with README Checks | none |
| `STATUS.md` frontier: small-prime exclusion "ℓ ≤ 4n" (README §1.6, L1: ℓ>4n) | n=2: ℓ=7, 11 | 7≤8 excluded by L1; 11>8 not excluded by L1 | same threshold as README lines on L1 and "Admissible not small prime" | none |
| `STATUS.md` coverage block: layer ids | README layers at head and merge base | Layer 1–8 in both; 8 ids in the block, none renamed | consistent | none |

The rows for untouched statements stand as in the previous review, of `c55486b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| `STATUS.md`, frontier (very special inertness) | PELModuli §M0.26 | yes, "The reflexive closure of a CM field", on `main` | yes: the reflexive closure the predicate is defined with; README §1.5 *Needs:* cites §§M0.25–M0.26 | generated text; no README section changed |
| `STATUS.md`, frontier (very special inertness) | ShimuraVarieties §5.1 | yes, "CM types, reflex fields and reflex norms", on `main` | yes: the reflex fields that are intersected | generated text |
| `STATUS.md`, frontier (Layer 2) | PELModuliPartII (smooth and semistable unitary integral models) | yes, §§8.1, 8.2, 8.7 on `main` | yes, as the README's contract cites them | generated text |
| `STATUS.md`, frontier (§1.6) | AutomorphicGaloisRepresentationsPartII, LocalGaloisDeformationRings | both folders on `main` | yes, the suppliers README Layer 1 Dependencies names (AG2.5–AG2.7; §§1.6, 2.3, 2.12, 2.20) | generated text |

- Source locators read against the text: 1 (seeded sample §1.5, the only sampled target a changed passage bears on): ltxzz-published Definitions 3.3.1–3.3.4 and Remark 3.3.3, printed p. 147 (ltxzz-published line 1529–1556): reflexive closure as F joined with the intersection of the reflex fields of all CM types; special inert = inert, p odd and unramified in F, F⁺_p = ℚ_p; very special = also split completely in F⁺rflx. README §1.5 and the status files agree. The sampled §1.6 is touched only through the threshold ℓ>4n, compared with the README (row above).
- Library declarations opened: the pinned Tau Ceti (`f98bd9c`) searched for `IsSpecialInert`: none, so no item of §1.5 is realised at the pin and no *In Tau Ceti:* line is due; the status files describe a later library commit (`b31dc62`).
- Cross-roadmap citations resolved: 5 (the table above).
- Dependency check output: `depcheck: 43 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against `main` the folder differs by 14 lines of `README.md` (the hermitian citation, as in the previous reviews); `STATUS.md` and `PROGRESS.md` do not differ from `main`'s; 8 layers of 8 present with their titles. The coverage block's `readme_sha` is that of `main`'s README, as generated there.
- Automatic checks: all pass on the worker's run. Changes outside the folder: 65 files against the merge base, all `README.md` or `Suggested.lean` of the pull request's 51 roadmap folders.
- Elaboration of `Suggested.lean`: exit 0, no output; the file is unchanged, declares nothing, so the `#check` comparison and the one-tactic probe have no subject.
- Pull request text: title and description read against this head; the bullet on this roadmap matches the folder's change against `main`; "51 README files" matches; "fifteen Lean files" does not (C01). The 17 gaps the README declares are those `main` has, raised once in earlier rounds and not blocking.

Overlap check: read IgusaVarietiesAndTorsionConcentrationPartII, PotentialAutomorphyInfrastructurePartII, IgusaVarietiesAndTorsionConcentration (the third list is empty); the change touches no object of the roadmap; nothing shared. The ids listed as added twice (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are not cited by this roadmap: the second to merge renumbers its addition and its citations. The other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; 2 generated files compared with ltxzz-published at Definitions 3.3.1–3.3.4 (the only source passage they bear on), none shared beyond the definition's conditions; largest share ltxzz; no layer added, removed or reordered, so contents not compared.

Research link: Layers 5–8 state the two explicit reciprocity laws and the rank-zero and rank-one theorems of Liu–Tian–Xiao–Zhang–Zhu (arXiv 2019, published 2022) toward the Beilinson–Bloch–Kato conjecture for Rankin–Selberg motives; the changed citation supplies Landherr's theorem behind their uniformization data. Rests on the README's references and ltxzz as read.

Scope: mainstream mathematics — number theory; headline targets are the theorems of Liu, Tian, Xiao, Zhang, Zhu, Invent. Math. 228 (2022), 107–375 (Springer), venue read on the article's first page; no cited author is the pull request's author; lowest rung (§1.5, special inert primes) already formalised in Tau Ceti.

## Not verifiable

- Whether the 17 gaps still declared will be met is a contract on the suppliers, not certified here.
- The library declarations that `STATUS.md` and `PROGRESS.md` name (for example `Ideal.IsSpecialInert.fieldRange_eq_unramifiedExtension`) are of a Tau Ceti commit later than the pin; they were not opened, only their stated mathematics was checked.
- The published venue of liu-tian and of ltxzz-deformation was not verified (both read as arXiv preprints); neither carries a headline target.

## Source issues

- none

## For the human reviewers

- none
