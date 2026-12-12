# Review of AutomorphicLFunctionsAndLocalFactors (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 71 lines changed since `e47c8ec`: accepted, with no finding, no small correction and one format note, which does not block. The change is the merge of `main` into the branch: in AL.2.2.1 the adelic level `U₁` is now cited to the number-field levels of AdelicAlgebraicGroups §§5.2 and 5.5, the paired Hadamard theorem is cited through §0.29c, and the generated progress and status files arrive; every new citation resolves and states what is used. Left for a human: the paywalled sources, as before.

## N01 — The id AL.3.9.7 is added by two open pull requests with different subjects

This pull request adds `AL.3.9.7 The local converse theorem for GL(n)`; the open pull request that closes the supplier gaps of the automorphic roadmaps adds `AL.3.9.7 The Rankin–Selberg analytic card` to the same layer. The second to merge renumbers its addition and its citations.

## Previous findings

The previous review, of `e47c8ec`, had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Seeded sample: Check for the theta-Mellin formula (AL.3.5.1, untouched) | point mass, n=2, `|det g|=3`, θ₀=5, `|a|=2`, η=1, s=1 | `3¹·5·2^(2·1)=60`; exponent without n: `3·5·2¹=30`; CogdellColumbia line 264–267: `|a|^(ns)`, ξ=0 removed, `Re(s)>1`, η unitary, printed p.4 | holds |
| AL.2.2.1: `U₁=∏_v K₁(P_v^n_v)` is `K₁(N)` of AdelicAlgebraicGroups §5.2, `N=∏P_v^n_v` | entries at v with `N𝒪_v=P_v^n_v`; v∤N | AL: `g₂₁∈Pⁿ, g₂₂−1∈Pⁿ`; §5.2: `c∈NÔ, d−1∈NÔ`; §5.5 local comap: `c∈N𝒪_v, d−1∈N𝒪_v`; n_v=0 gives `GL₂(𝒪_v)` both sides | agree |
| AL.2.2.1: `ι_v` sends the local `K₁` into `U₁` | `K₁(P_v^n_v)`, identity elsewhere | §5.5 defines the local level as the comap of `K₁(N)` along `ι_v`, so `ι_v(K₁(P_v^n_v))⊆K₁(N)`; coordinate at v returns the element | holds |
| AL.2.2.1: over ℚ, comparison with the `ℤ̂` levels | N=1; `diag(u,1)`, `diag(1,u)`, N=3, u=2 | §5.2 ℤ̂ levels: `c≡0, d≡1 mod N` (last row); N=1 gives `GL₂(ℤ̂)`; `diag(2,1)∈K₁(3)`, `diag(1,2)∉K₁(3)`, matching the Check of AL.2.2.1 | agree |
| Targets stated elsewhere: AL.2.5.2 ↔ AnalyticNumberTheoryPartI §§0.29a–0.29c | `f=cosh`, δ=1, zeros `±i(k+½)π` | §0.29a product form, §0.29b coefficients ≥0, §0.29c strict positivity for non-polynomial f: `cosh⁽ᵏ⁾(x)>0` for x>0 | §0.29c exists and belongs to the theorem |

The rows of the previous reviews for the untouched statements (AL.3.2.4, AL.3.3.2a, AL.3.3.8a, AL.3.7.1a, AL.3.9.7) stand as in the previous review, of `e47c8ec`.

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.2.2.1 | AdelicAlgebraicGroups Layers 0–1 | yes | yes | restricted products, integral points |
| AL.2.2.1 | AdelicAlgebraicGroups §1.2 | yes | yes | restricted-product realization |
| AL.2.2.1 | AdelicAlgebraicGroups §1.5 | yes | yes | compact open subgroups and product levels |
| AL.2.2.1 | AdelicAlgebraicGroups §4.5 | yes | yes | degree of a Hecke correspondence as a relative index |
| AL.2.2.1 | AdelicAlgebraicGroups §5.2 | yes | yes | *number-field-congruence-levels*: `K₁(N)` for an ideal N of a number field; the `ℤ̂` levels |
| AL.2.2.1 | AdelicAlgebraicGroups §5.5 | yes | yes | *local-congruence-levels*: `ι_v`, local comaps, product description, compact open |
| Targets stated elsewhere (AL.2.5.2) | AnalyticNumberTheoryPartI §§0.29a–0.29c | yes | yes | paired Hadamard factorization, nonnegativity, strict positivity |
| Supplier contracts, AdelicAlgebraicGroups entry | AdelicAlgebraicGroups §§5.2, 5.5 | yes | yes | agrees with AL.2.2.1; the supplier's consumer table names AL.2 for both sections |

- The 71 changed lines are `main`'s text, brought in by the merge: 10 lines of the README (AL.2.2.1, one line of the list of targets stated elsewhere, one supplier-contract entry) and the generated `PROGRESS.md` and `STATUS.md`. Against `main` the folder still changes by 121 insertions and 6 deletions in the README only.
- Source locators checked against the text: 1 (Cogdell, Columbia lectures, §1.1.3, p.4).
- Cross-roadmap citations resolved at this head: 8 (table above); AdelicAlgebraicGroups §§5.2 and 5.5 are also on `main`.
- Record: the merge-base README has 6 layers; none removed or retitled; 0 headings removed, 5 added; `Suggested.lean` unchanged by the pull request.
- Dependency check: `depcheck: 37 roadmaps, 175 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: exit 0, 14 `sorry` warnings and nothing else.
- Automatic checks: all passed. No file outside `TauCetiRoadmap/` differs from the merge base.
- The pull request's text against this head: no sentence about this folder is contradicted; the five added sections fall under "49 existing roadmaps receive 196 sections".

Overlap check: read AutomorphicLFunctionsAndLocalFactorsPartII, AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, LocalFactorsOfTwistsAndTypes, AdelicAlgebraicGroups; shared: the number-field levels `K₁(N)` and their local factors (owner AdelicAlgebraicGroups §§5.2, 5.5; AL.2.2.1 cites them and keeps only the local groups and the coset system); the exponent bound and the local converse theorem as in the previous review (owners AL.3.3.8a and AL.3.9.7).

Source independence: changed passages only. 2 passages (AL.2.2.1 and its source line) compared with 1 source (Cogdell, Columbia lectures, at the sampled locator), none shared; the changed lines add no source locator; largest share of the added sections' locators Jacquet–Piatetski-Shapiro–Shalika 1983, 10 of 34, not readable (paywalled); no layer added, removed or reordered, so the arrangement was not compared.

Research link: the added AL.3 sections are the local Rankin–Selberg theorems of Jacquet–Piatetski-Shapiro–Shalika (1983), the generic unitary dual of Bernstein (1984) and Tadić (1986), and the local converse theorems of Henniart (1993) and Jacquet–Liu (2018), which Henniart (2002) uses to characterise the local Langlands correspondence for GL(n). Rests on the README's sources and Henniart 2002 §1.9, Jacquet–Liu p.3, read.

## Not verifiable

- Jacquet–Piatetski-Shapiro–Shalika, *Rankin–Selberg convolutions* (Amer. J. Math. 1983): paywalled; its locators in AL.3.2.4, AL.3.3.2a and AL.3.3.8a were not read.
- Henniart, *Caractérisation … par les facteurs ε de paires* (Invent. Math. 1993): paywalled; §3 was not read.
- Bernstein, *P-invariant distributions on GL(N)* (LNM 1041, 1984): paywalled; §8.9 was not read.
- Jacquet–Shalika, *On Euler products … I* (Amer. J. Math. 1981): paywalled; Proposition (1.5) and Corollary (2.5) were not read.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the added sections' locators, Jacquet–Piatetski-Shapiro–Shalika 1983 (10 of 34), is paywalled. Wording and arrangement were not compared against it, nor against Henniart 1993, Bernstein 1984 or Jacquet–Shalika 1981.
- The two recorded decisions of the human reviewers concern roadmaps under RiemannHypothesisForDirichletLFunctions; neither bears on this folder, which removes nothing.
