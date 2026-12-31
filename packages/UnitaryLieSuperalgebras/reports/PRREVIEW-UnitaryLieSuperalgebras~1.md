# Review of UnitaryLieSuperalgebras (pull request #10636 at b8a463e)
**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons that do not touch the truth of any statement: `Suggested.lean` does not build at this head because it imports the module of a roadmap that is not in the tree; §0.5 states as its own target the conjugacy of compact conjugations, which LieGroups §7.10 on main already states; and no theorem carries a locator into its source. Every statement, Check and worked example was recomputed and none was found false. There are two small corrections and two format notes, none blocking. The cited papers could not be read legally, so the comparison with the sources is left open and is noted for the human reviewers.

## R01 (P2) — `Suggested.lean` does not build at this head: its first import is a module that the tree does not contain

An implementer or a checker who builds `TauCetiRoadmap.UnitaryLieSuperalgebras.Suggested` at this head gets an error before any statement is read, so the file is no acceptance test yet. Line 1 is `import TauCetiRoadmap.LieSuperalgebras.Suggested`; the folder `TauCetiRoadmap/LieSuperalgebras/` is added by another open pull request and is absent here, and the build stops with "bad import". The description says so itself: it states that the file cannot be compiled here until that pull request merges. Every carrier of the eight theorems (`GlAction`, `OspAction`, `Highest`, `Simple`, `oddUnit`, `Idx`) comes from that module.

The cause is only the missing module: with the `Suggested.lean` of LieSuperalgebras at its open head placed in front of this file, the whole file elaborates at this repository's pins with `sorry` as the only warning, and the eight elaborated signatures agree with the README (table below). The smallest change is to rebase onto main once LieSuperalgebras is there, so that the import resolves; until then the file cannot be accepted in this form.

## R02 (P2) — §0.5 plans again the conjugacy of compact conjugations, which LieGroups §7.10 on main states, and the supplier contract misdescribes that section

Two roadmaps would own one theorem. §0.5, line 145, sets the target "Prove that two compact conjugations τ, τ′ of a semisimple complex Lie algebra are related by an automorphism exp(ad X)", and the contract under "From Tau Ceti" (line 716) says "LieGroups §7.10 proves conjugacy on the level of groups, which is not needed here." In `TauCetiRoadmap/RepresentationTheory/LieGroups/README.md`, §7.10 states the Lie algebra statement first: for compact semisimple conjugations τ, τ′ it writes `log σ = ad Z` and realises the conjugation of τ into τ′ by the inner automorphism of `exp(−Z/2)`; the group statement is built on it. The roadmap's own scope section says "LieGroups owns compact real forms of ordinary Lie algebras", which contradicts the target.

The pinned Tau Ceti has `TauCeti.IsCompactConjugation.exists_exp_ad_commute` and nothing that concludes equality or conjugacy, so the remaining step is unowned by the library but owned by LieGroups. Smallest change: on the *Needs:* line of §0.5 and §1.4 cite LieGroups §7.10 for the conjugacy, turn the second paragraph of §0.5 from a target into a remark (or drop it), and replace the contract sentence by one that says what §7.10 supplies.

## R03 (P2) — No theorem has a locator: the sources are named once, as whole papers, in the reference list

A reader cannot check any statement against the paper it is taken from, and the hypotheses of the source cannot be compared with those written here. The only pointers are the notes in the reference list ("The theorems of §§3.4–3.5", "The theorems of Layer 4", "The constituents in §3.7", "The two types of star operations", "Star operations"); no section gives a theorem, equation or page number. The classification theorems of §§3.4, 3.5, 4.1 and 4.3, the list of constituents in §3.7 and the statement of §0.5 on the two types are results of the cited papers and need the number of the theorem at the claim.

Smallest change: add the locator in parentheses at each of these claims. For the statements that the roadmap derives itself (§0.4, the last two paragraphs of §1.4, §3.1 without simplicity, §3.6, the integrality criteria at the end of §3.7, §5.1), say in one clause either which source states them, with its locator, or that they are derived here from the sections on the *Needs:* line.

## C01 — Two *Needs:* lines do not match what their sections use

The *Needs:* line of §3.3 (line 429) lists §3.2, but only the Check of §3.3 uses §3.2 (the remark that `(1 | 1,1)` is unitary although the hypothesis fails); the statement and its route use §§1.1–1.3 and LieSuperalgebras alone. As written, the tensor-power construction is scheduled behind the open half-line for no reason. Mark §3.2 as used by the Check only, or drop it from the line.

In the other direction, the Check of §4.1 (line 577) uses the chain of LieSuperalgebras §5.1, which the *Needs:* line of §4.1 does not list; a word saying that the Check alone uses it would do.

## C02 — The module docstring does not say which headline theorems the file leaves out

The summary's headline that `osp(M|2n)` with `M ≠ 2` and `psl(n|n)` with `n ≥ 2` have only trivial simple unitary modules has no statement in `Suggested.lean`, and neither have §0.5, §3.7 and §5.1; the docstring says only that the file "suggests forms for selected targets". A reader cannot tell an omission from a statement that cannot be written. The carriers are indeed missing (no module of `osp(M|2n)`, `sl(m|n)` or `psl(n|n)` is declared anywhere), so one sentence naming these theorems and the missing carriers would settle it. The general statement of §1.4 (if `L₀ = [L₀, L₀]`, the odd part acts by zero on every finite-dimensional unitary module) could be stated over `LieSuperalgebras.SuperBracket` with a star operation and a module given by a linear map; it is offered, not required.

## N01 — The mathematics is written in TeX delimiters throughout

`$…$` and `$$…$$` are used on almost every line of the README (first at line 5), where the house style asks for Unicode with ASCII in code spans.

## N02 — Form of `Suggested.lean`

The namespace is `UnitaryLieSuperalgebras`, not `TauCetiRoadmap.UnitaryLieSuperalgebras`; `GlUnitary`, `OspUnitary`, `HasGlWeight`, `HasOspWeight`, `gl_unitary_one_iff`, `gl_unitary_two_iff` and `GlUnitary.exists_real_weight` have no docstring; and none of the seventeen Lean names appears in the README, so a prose statement cannot be matched to its formal one by name.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 star axioms, real form | gl(m\|n) conjugate transpose; `X ↦ −X̄`; `X,Y ∈ u₁` | odd–odd: `[X,Y]† = [Y†,X†]`; `−conj[X,Y]` vs `+conj[X,Y]`; `[X,Y]* = −[X,Y]` | holds, Check true | none |
| 0.2 stars of the two families | `[ψ_i,φ_j]`, `[a_ij,ψ_k]`; `g ψ_i† g⁻¹`; θ on `E_{iμ}` | both sides `a_ji − δΩ`; `= φ_i`; both sides `−E_{ĩμ̃}` | holds | none |
| 0.3 forms | gl(1\|1): `(E_{1̄1}*,E_{1̄1})`, `(E_{11̄}*,E_{11̄})`; rescaling constant | `1`, `−1`; `\|c\| = 1`, `u² = c` | holds | none |
| 0.4 same even part | exchange case; preserving case | `c` real, `\|a\|⁻² = \|c\|`; `\|c\| = 1`, `a/ā = c̄` | holds | none |
| 0.5 compact stars | `−X^T` on `E_{iμ}`; osp map on `[ψ_i,φ_j]`; θ for m = n; `diag(1,−1,1)` | `−E_{μi} = E_{iμ}^⋄`; `a_ij + δΩ` both sides; str form `−1` vs `+1`; fixed points su(1,1) | holds; conjugacy paragraph duplicated | R02 |
| 1.1, 1.2 forms, tensor, dual | odd `X`; dual sign; natural module of gl(1\|1) | `‖Xv‖² + ‖X*v‖²`; factor `(−1)^[X]`; `λ+ω = 1` and `−1` | holds | none |
| 1.3 lines, both types | `χ_s`; `h_β` under both forms | `s̄ = s`; eigenvalues `≥ 0` and `≤ 0` | holds | none |
| 1.4 no unitary modules | trace of `[X,X*]`; `E′` for sl(m\|n); sl(n\|n) | `2 tr(X*X) = 0`; `str E′ = 0`, `E′* = ±E′`; sum of brackets = identity | holds | R02 (needs line) |
| 2.1 even components | gl₂, κ = (1,0); `a_ij†` in gl₂ₙ | ℂ² standard; `a_ji` | holds | none |
| 2.2 induced form | gl(1\|1) | norms `1`, `λ+ω`; levels orthogonal since `Λ(E)` real | holds | none |
| 2.3 positivity criterion | gl(2\|1), Λ = (1,0\|−1) | level one values `2`, `−2`; both components survive | holds | none |
| 3.1 necessity | gl(1\|2), Λ = (x\|0,0) | `‖v₁‖² = x`, `‖v₂‖² = x(x−1)` | holds | none |
| 3.2 open half-line | gl(2\|1), Λ = (c,c\|0), both odd roots | `2Σ = 4c+2`, `(S,S) = −2`, value `4c+4 ≥ 4c` | holds | none |
| 3.3 tensor powers, vectors | gl(1\|1) (1\|2); gl(1\|2) (1\|1,1); degree count | `ΣN_c = N`; `W = Λ³V`, vector `z²`; hypothesis fails, `2 > 1` | holds | C01 |
| 3.4 type (1) | natural module m ≥ 2, m = 1; n = 1; equal ω | `μ = 1`; `μ = 2`; `λ_m+ω ≥ 0`; `{0,…,n−2} ∪ [n−1,∞)`; cases exclusive | holds | R03 |
| 3.5 type (2) | transport by θ; gl(2\|1); dual natural | `λ₁+ω₁ = k−m`, `λ_k = λ₁`; `≤ −1` or `λ₁=λ₂=−ω`; `k = m` | holds | R03 |
| 3.6 lowest components | natural module; gl(2\|2) (1,1\|0,0) | `μ₁ = 1`, `Λ̄ = δ₁`; `μ_i = 1`, 3 levels, `Λ̄ = (0,0\|2,0)`, dims 1,4,3; factor `≥ 1`, then `0` | holds | none |
| 3.7 constituents | m = n = 1; coordinate sum; converse | hooks `(k\|N−k)`; sum `= N` iff `κ_{m+1} ≤ n`; `ω_n = 0`, `λ_m = μ−1` | holds | R03 |
| 4.1 osp type (1) | n = 1, Λ = (0\|ω) | `(Λ,β),(ρ,β),(ν,β) ≥ 0`; dim 4; factors `−ω`, `2−ω` | holds | R03, C01 |
| 4.2, 4.3 osp lowest, type (2) | (1,0,…\|−1); λ = 0; natural module | `(0\|−2n)`, `2n` levels; factors `λ₁−λ_i+i−p−1`; `ω ∈ {0, n+1..2n} ∪ (2n,∞)`; `ω = 1` neither | holds | R03 |
| 5.1 sl(m\|n) | sl(1\|1); m = n, x = 0 | `x ≥ 0`; only Λ = 0 up to twist | holds | none |
| table of small modules | osp(2\|4) (1,0\|−1); gl(2\|2) (1,0\|0,−1) | level one `5+1 = 6`; `c₂ = −2`, `c₁ = 0` with `ω₁ ≠ ω₂`; type (2) fails | holds | none |
| Lean: eight theorems | index shifts `m+1`, `n+1`, zero-based `j` | `> n` for `> n−1`; `= j` for `μ−1`; `i − m` for `k − m`; `2(n+1) − j` | agree with README | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | LieSuperalgebras §§1.1–1.2, §2.1, §3.1 | yes | yes | open head |
| 0.2 | LieSuperalgebras §3.1, §§3.5–3.6 | yes | yes | θ, generators, root vectors |
| 0.3 | LieSuperalgebras §0.4, §1.5, §2.4, §3.6 | yes | yes | |
| 0.4 | LieSuperalgebras §§1.1–1.3 | yes | yes | Schur for the even part |
| 0.5 | LieSuperalgebras §3.1, §3.3, §§3.5–3.6 | yes | yes | LieGroups §7.10 missing: R02 |
| 1.1 | LieSuperalgebras §1.3 | yes | yes | |
| 1.2 | LieSuperalgebras §1.4 | yes | yes | |
| 1.3 | LieSuperalgebras §3.2, §3.6 | yes | yes | |
| 1.4 | LieSuperalgebras §§1.2–1.3, §§3.3–3.7 | yes | yes | |
| 2.1 | LieSuperalgebras §§3.5–3.6, §4.1 | yes | yes | |
| 2.2 | LieSuperalgebras §2.3, §§4.3–4.4 | yes | yes | |
| 2.3 | LieSuperalgebras §§4.1–4.2, §4.5, §5.4 | yes | yes | |
| 3.1 | LieSuperalgebras §3.2, §3.6 | yes | yes | |
| 3.2 | LieSuperalgebras §3.6, §§4.2–4.3, §5.2 | yes | yes | |
| 3.3 | LieSuperalgebras §0.3, §1.4, §3.2, §4.4 | yes | yes | |
| 3.4 | LieSuperalgebras §§4.4–4.5, §5.2 | yes | yes | |
| 3.5 | LieSuperalgebras §3.1, §4.4 | yes | yes | |
| 3.6 | LieSuperalgebras §3.1, §3.6, §4.5, §5.2 | yes | yes | |
| 3.7 | LieSuperalgebras §0.3, §1.4, §§4.4–4.5 | yes | yes | |
| 4.1 | LieSuperalgebras §3.6, §§4.2–4.3, §5.2 | yes | yes | Check also uses §5.1: C01 |
| 4.2 | LieSuperalgebras §3.6, §4.5, §§5.1–5.2 | yes | yes | |
| 4.3 | LieSuperalgebras §3.6, §4.5, §5.2 | yes | yes | |
| 5.1 | LieSuperalgebras §§3.2–3.3, §5.3 | yes | yes | includes m = n |

- Source locators checked against the text: 0 of 0 (the README gives none; no cited text could be read).
- Library declarations opened at the pin: `TauCeti.IsLieConjugation`, `TauCeti.IsCompactConjugation` (`Algebra/Lie/CompactRealForm/Basic.lean`), `TauCeti.IsCompactConjugation.exists_exp_ad_commute` (`…/Inner.lean`), `TauCeti.IsGlDominantIntegral`, `TauCeti.isGlHighestWeightVector_basisWedge_ofRowLens`, `Matrix.sum_polynomialOperator_mvPolynomialMinor`, Mathlib `Matrix.mvPolynomialMinor`, `YoungDiagram`, `LinearMap.IsSymm`: all present.
- Cross-roadmap citations resolved: 23 *Needs:* lines against LieSuperalgebras at its open head, all found; LieGroups §7.10 read on main.
- Dependency check: `depcheck: 158 roadmaps, 1084 edges, 0 problem(s)`. Section check: `0 finding(s)`, citations of LieSuperalgebras read against its open head.
- Elaboration: fails at this head on the first import (R01); a scratch copy with the supplier's file in front elaborates with `sorry` as the only warning; `#check` of the eight theorems compared with the README, no difference.
- Padding: no declaration restates a definition or closes from one library lemma, decided by reading.
- Downstream use: classification for gl(m|n), type (1), 6 clauses: module by matrix units → LieSuperalgebras §3.2; simple, finite-dimensional → LieSuperalgebras §§1.3, 4.4; highest weight in D₊ → LieSuperalgebras §4.4; star of type (1) → §0.2; unitary → §1.1; admissible → Layer 3 opening. Stated in Lean as `gl_unitary_one_iff`.
- Downstream use: classification for osp(2|2n), 5 clauses: module by generators → LieSuperalgebras §3.5; simple → §4.4 there; weight → §4.4 there; star → §0.2; unitary → §1.1. Stated as `osp_unitary_one_iff`, `osp_unitary_two_iff`.
- Filed text: none found.

Overlap check: read LieSuperalgebras (open), RepresentationTheory/LieGroups §7.10 and BGGCategoryO scope (main); LieSuperalgebras hands star operations, forms and tensor-power constituents to this roadmap and keeps the algebras and modules; conjugacy of compact conjugations is owned by LieGroups (R02). The other roadmaps of the closest lists share only vocabulary.

Source independence: 0 passages compared with 0 sources, because no cited text could be read legally; largest share not defined (the README has no locators); contents not compared. The six layers follow the dependencies and draw on four papers.

Research link: the headline theorems are those of Gould and Zhang (1990) on star representations of gl(m|n) and of Zhang and Gould (1990) for C(n+1) = osp(2|2n); §3.7 is the theorem of Sergeev (1985) and Berele and Regev (1987). This rests on the README's reference list.

Scope: mainstream mathematics — representation theory of Lie superalgebras; headline theorems in Journal of Mathematical Physics 31 (1990) and Letters in Mathematical Physics 20 (1990), tensor powers in Math. USSR-Sbornik 51 (1985) and Advances in Mathematics 64 (1987); venues verified from the DOI registry records; no cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fifteen sampled targets (0.1–0.5, 1.3, 1.4, 2.1, 2.3, 3.2, 3.3, 3.4, 3.6, 3.7, 5.1) against their sources: the README gives no locator, and the three Journal of Mathematical Physics papers of 1990 and the 1977 paper answer with a refusal at the publisher's page, the Letters in Mathematical Physics and Advances in Mathematics papers are behind a paywall, and the Sbornik translation was not served; no open copy was found. The mathematics was checked by computation instead.
- Whether the wording or the arrangement follows a source: not tested, for the same reason.

## Source issues

- none

## For the human reviewers

- Not tested: none of the seven cited papers could be read legally, so the statements were verified by computation and not against the sources, and wording and arrangement were not compared with them.
- The description names Mark Gould, an author of the cited papers, as willing to review the mathematics.
