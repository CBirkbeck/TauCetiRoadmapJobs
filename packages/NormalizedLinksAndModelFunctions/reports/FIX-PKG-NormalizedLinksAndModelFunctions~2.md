# FIX-PKG-NormalizedLinksAndModelFunctions~2

Review settled: `REV-PKG-NormalizedLinksAndModelFunctions` (one finding F01, two small corrections, two
format notes). The review's adversarial table calls the finding "R01"; it is F01. Its "For the human
reviewers" and "Questions for the author" sections list no finding, and nothing was changed for them.

## F01 (P2) — applied

README, route of 3.1. Old: "a seminorm on a discrete valuation ring with centre its maximal ideal is
`e^{−λ·ord}`". New: such a `p ≤ 1` has support `0` (then `e^{−λ·ord}`, `λ ∈ (0, ∞)`) or the maximal
ideal (the trivial point); `ϖ` is in the maximal ideal, so `|ϖ| = e⁻¹` excludes the trivial point and
fixes `λ = 1/N_E`.

## C01 (small correction) — applied

Scope, "Outside this roadmap". Old: "the Part II, …PartII, which consumes this roadmap together with
an owner of toroidal embeddings". New: "a Part II roadmap built on this one, under the proposed name
…PartII, which no roadmap states and on which nothing here depends; … it needs toroidal embeddings,
under the proposed roadmap name ToroidalEmbeddings". Next bullet: "proposed Part II".

## C02 (small correction) — applied

`sources.toml`: every entry was compared with the README's citations section by section (script over
the `### k.n` headings), not only the entries the review names. `cited_for` gains the missing sections
(Fa 1.3, 1.4, 3.2; dF 1.1; and Conventions, Downstream consumers, Scope where cited). Locators cited
nowhere are dropped from Fa, BBT, dF, BFJ08, BdFFU, Th and HS. Details below.

## N01 (format note) — applied

`Suggested.lean`: the three 101-character lines are rewrapped: the module docstring bullet on 5.1–5.7
(its rewrap pushed a later line to 103 characters, so the bullet was rewrapped to its end), the body of
`SameOrbit` (the equation split after `=`) and the docstring of `FlagIdeal.eval`. No line now exceeds
100 characters (counted in characters, not bytes). No declaration changed.

## N02 (format note) — applied

Route of 2.5. Old: "a semivaluation with `ν(𝔪) = 1` is nonnegative with centre `𝔪` and finite on `𝔪`".
New: "… with centre `𝔪` and with `ν(𝔪)` finite". Read element by element, the old wording excluded
the semivaluation of the first Check of 2.6 (`ord_w` on `𝒪/(u)`, infinite on `u ∈ 𝔪`, `ν(𝔪) = 1`),
which lies in the slice.

## Evidence

**F01, the dichotomy.** A discrete valuation ring `𝒪` has exactly two primes, `0` and `𝔪`, and the
support `{p = 0}` of a centred seminorm is a prime inside the centre `𝔪` (1.1). For a unit `a`,
`p(a)·p(a⁻¹) = 1` with both factors at most `1`, so `p(a) = 1`. Support `𝔪`: `p` is `1` on units and `0`
on `𝔪`, the trivial point. Support `0`: `c = p(t) ∈ (0, 1)` for a uniformizer `t` (positive as `t ∉ 0`,
below `1` as `t ∈ 𝔪`), and `p(a·tⁿ) = cⁿ`, so `p = e^{−λ·ord}` with `λ = −log c ∈ (0, ∞)`. The reviewer's
counterexample (`k[u]_{(u)}`, `p(u) = 0`) is the second case. `ξ_E ∈ 𝒳_k = V(ϖ)`, so `ϖ ∈ 𝔪_{ξ_E}`, and
`p(ϖ) = e^{−λ·N_E}` equals `e⁻¹` exactly when `λ = 1/N_E`. The stated result (uniqueness of `x_E`) is
unchanged. Pattern search: the README has no other classification of seminorms on a discrete valuation
ring. 1.3 route ("`exp(−ord)` pulled back … is the point") and the last Check of 3.1 (`exp(−ord_η)` is
divisorial) construct a point and classify nothing. 1.7, Check 4 ("a seminorm on `k` bounded by `1`
is trivial") is correct for a field, by the unit argument above. 5.2 defines `Mon` through
LocalUniformization §1.2 and never uses the classification.

**C01, existence checks.** `roadmaps grep --fixed NormalizedLinksAndModelFunctionsPartII`: "no match on
main or in any open roadmap pull request". There is no board package of that name, and it is not in
the merge order. Toroidal embeddings: no roadmap on main or in an open pull request owns them, and
ToricWeakFactorization (open) says so in the same words ("under the proposed roadmap name
ToroidalEmbeddings"). The board does hold a triaged target `packages/ToroidalEmbeddings/target.md`
(verdict design, no README). It owns toroidal schemes, Kato fans and cone complexes, and lists "the
embedding of the cone complex in a Berkovich space and Thuillier's retraction (a proposed
NormalizedLinksAndModelFunctionsPartII)" as outside its scope. So the repaired bullet names that
proposed owner instead of saying that none exists. Both names are scope prose without a `§` locator,
so they add no dependency edge (depcheck below is unchanged).

**C02, the manifest, entry by entry** (old → new; "cited for +" lists the added sections).

| id | locators dropped (cited nowhere in README or `Suggested.lean`) | locators changed or added | cited for + |
|---|---|---|---|
| Fa | 2.1, 2.2, 2.5, 2.28, Proposition 4.21, Proposition 5.7, proof of Theorem 6.4 | `2.21-2.23, 2.26-2.28` → `2.21-2.27` (README 2.1 cites (2.21)–(2.26), 2.2 cites (2.27)) | 1.3, 1.4, 3.2 |
| BBT | §2.4.1 | — | — |
| dF | §2.1, Lemma 2.7 | Proposition 5.1 moved to "scope only" (cited only in Scope) | 1.1 |
| BFJ08 | §1.2, §1.7, Definition 1.7 | `§§1.1-1.7` → `§§1.1, 1.3-1.6`; "Setting" kept (2.5 and 5.6 name BFJ08's standing hypotheses) | Conventions |
| JM | — | — | Scope and ownership (§§5-7) |
| BdFFU | §2.3, Definition 2.1 | `(2.2)` recorded (cited in 5.2) | Conventions, Scope and ownership (§§3-5) |
| BJ | — | — | Downstream consumers |
| BFJ16 | — | — | Conventions, Downstream consumers |
| MN | — | — | Scope and ownership (§§4-6) |
| Th | Définition 4.1; scope §§2-3 | Th's scope `cited_for` now lists Corollaire 3.27, cited in Scope | — |
| HS | Proposition 6.8.10 | — | — |

ACP, EGA1 and ZS2 already agreed with the README. The edited file parses as TOML, and no `url`,
`sha256`, `status` or `licence_class` changed. The review names four of the dropped locators for Fa
(4.21, 5.7, proof of 6.4, (2.28)) and one each for HS, Th and dF. The table also covers the other
unused locators found by the same comparison (Fa 2.1, 2.2, 2.5; BBT §2.4.1; dF §2.1; BFJ08 §1.2, §1.7,
Definition 1.7; BdFFU §2.3, Definition 2.1; Th §§2-3).

## Adversarial pass (statements added or changed)

| statement | instance | computed | result |
|---|---|---|---|
| 3.1 route, dichotomy | `𝒪 = k[u]_{(u)}`, `p = 1` on units, `0` on `(u)` | support `(u) = 𝔪`, `p(u) = 0`; the old sentence needed `e^{−λ} = 0`, impossible | old false; new: second case, true |
| 3.1 route, dichotomy | `p = e^{−2·ord}` on `k[u]_{(u)}` | support `0`, `p(u) = e^{−2}`, `λ = 2` | first case, true |
| 3.1 route, `λ = 1/N_E` | `𝒳 = Spec R[x]`, `E = 𝒳_k`, `N_E = 1` | `p(ϖ) = e^{−λ} = e⁻¹` gives `λ = 1`; `x_E` is `|Σ aᵢxⁱ| = max|aᵢ|` | agrees with 2.4, first Check |
| 3.1 route, `λ = 1/N_E` | node `xy = ϖ` blown up, `N_E = 2`, `ord_E(x) = 1` | `e^{−2λ} = e⁻¹`, `λ = 1/2`, `v(x) = 1/2` | agrees with 3.1, third Check |
| 3.1 route, exclusion | trivial point of `𝒪_{𝒳,ξ_E}` | `p(ϖ) = 0 ≠ e⁻¹` (`ϖ ∈ 𝔪_{ξ_E}`) | excluded, as stated |
| 3.1 route, exhaustiveness | primes of a DVR; a field | `Spec 𝒪 = {0, 𝔪}`; a DVR is not a field, so `𝔪 ≠ 0` and `t` exists | two cases cover all |
| 3.1, last Check | `𝒪_{Y,η} = F[t]_{(t − 1/π)}`, `exp(−ord_η)` | support `0`, `λ = 1`; its trivial point `σ(η)` is not divisorial (3.1, first bullet) | consistent |
| 2.5 route, `ν(𝔪)` finite | `ord_𝔪` on `k[u, w]_{(u,w)}` | `ν(𝔪) = 1`, centre `{ν > 0} = 𝔪` | in the slice |
| 2.5 route, `ν(𝔪)` finite | `ord_w` on `𝒪/(u)` (2.6, first Check) | `ν(u) = ∞`, `ν(w) = 1`, `ν(𝔪) = min(∞, 1) = 1` | in the slice; old elementwise reading excluded it |
| 2.5 route, `ν(𝔪)` finite | `σ(ζ)` | `ν = ∞` on `𝔪`, `ν(𝔪) = ∞` | outside `T(X, {ζ})`; it is the extra point of BFJ08's `V̂` (2.5, second Check) |
| Scope, proposed Part II | name searched on main, open heads, board packages, merge order | 0 hits; 0; 0; absent | "no roadmap states" true |
| Scope, toroidal embeddings | main, open heads, board | no roadmap; ToricWeakFactorization: "proposed roadmap name ToroidalEmbeddings"; board target at design | "proposed roadmap name" true |
| `SameOrbit` (rewrapped) | elaborated type | `{X : Scheme} → CentredSeminorm X → CentredSeminorm X → Prop`, as before | unchanged |

## Checks run

- **Elaboration.** `lake env lean packages/NormalizedLinksAndModelFunctions/Suggested.lean` from the
  content checkout ran in about 3 s, exit 0: nine `declaration uses sorry` warnings (lines 133, 140,
  177, 183, 190, 200, 239, 260, 287), nothing else. `import Mathlib` is the only import, so no Tau
  Ceti module needed building.
- **Signatures.** A scratch file with `Suggested.lean` followed by `#check @name` for every declaration
  was elaborated once. The 23 named declarations print the same types as before this round, and each
  matches its README statement (locally Noetherian for `CentredSeminorm.t2Space`,
  `NormalizedLink.t2Space`, `exists_homeomorph_slice`, `exists_homeomorph_puncturedTube_of_isProper` and
  the criterion; Noetherian for `NormalizedLink.compactSpace`, `exists_approx_log_absIdeal` and
  `FlagIdeal.exists_approx_eval`; `IsClosed Z` and `interior Z = ∅` in the criterion). The one anonymous
  `TopologicalSpace` instance has a private generated name, so `#check` could not name it; its
  statement is unchanged. No binder was lost. The edits to the file are whitespace and docstring
  wrapping only.
- **Dependency check** (run after the last README edit):

  ```
  depcheck: 45 roadmaps, 163 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or `moved:` line. This is the same count the review reports before the edits.
- **Citations.** `roadmaps resolve` on the edited README: cross-roadmap citations found nowhere: none;
  Lean names found nowhere: none. The two earlier leads (`CentredSeminorm.absIdeal`,
  `FlagIdeal.exists_approx_eval`) are declared in `Suggested.lean`. The resolver also printed "Lean names
  outside TauCetiRoadmap were not checked: no pinned Lake packages on this host". No library name was
  added or changed this round.
- **Gate failures listed in the brief:** none were listed.

## For the maintainer

- No Lean name changed, and no README section, layer id or target id changed. No supplier gap was
  added, and `design/plan.json` is untouched.
- Ownership: the repairs add no construction, so no ownership question is new. `overlaps.md` lists no
  open pull request that changes this roadmap or drops an id it cites.
- The scope now names the board target ToroidalEmbeddings (design stage, no README) as the proposed
  owner of toroidal embeddings, and NormalizedLinksAndModelFunctionsPartII as a proposed Part II. That
  target already lists "a proposed NormalizedLinksAndModelFunctionsPartII" for Thuillier's retraction, so
  the two descriptions agree. If ToroidalEmbeddings is renamed at its design stage, this sentence should
  follow.
- The review's question for the author (ConeComplexesAndSubdivisions lists this roadmap as consuming
  its Layers 0–1, while 3.3 and 5.1 of that roadmap are also used here) asks nothing of this package.
  The author of ConeComplexesAndSubdivisions may wish to extend that consumer line.
- Nothing in the review text was suspicious or instruction-like.
