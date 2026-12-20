# Review of ZeroSharpAndTheCoveringLemma (pull request #7262 at 8ee223a)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (the route of 0.2 now expands `set`, not `set_c`, and the constants occur only in the sentences of `T` that decide an instance), and so are its small corrections and its format note, except the `core = true` key, which is deferred. The repairs introduced no new problem: the re-indexed Properties II–IV, the restated Lemma 3.12 with cardinals of `J_κ` and the shortened Lemma 3.19 were recomputed. There are one small correction and one format note, none blocking. Left for a human: no cited source could be read, so locators and wording were not compared with the texts.

## C01 — The contract "ConstructibleUniverse §0.2 (the levels `L_α`, …)" points at a section that proves facts about the levels and does not define them.

A reader who opens ConstructibleUniverse §0.2 for the definition of `L_α` (as the Needs line of 0.2 and the entry under "From ConstructibleUniverse", line 601, suggest) finds five properties of the levels and a sentence sending them to AdmissibleSets §2.1; the definition is in ConstructibleUniverse's Conventions ("`L_α` is AdmissibleSets' `constructible α`"). The supply is sound, since ConstructibleUniverse carries the hierarchy to this roadmap; only the wording misleads. The entry would be right as "§0.2 (the basic properties of the levels `L_α` of its Conventions, and `|L_α| = |α|` for infinite `α`)".

## N01 — The new clause of the route of Lemma 3.12 (lines 424–425) compresses two steps.

`ρ̄ = ρ_{n+1}(J_α)` is the first projectum of the `n`-th reduct, so FineStructureOfL Lemma 2.2 makes it a cardinal of that reduct, whose domain `J_{ρ_n(J_α)}` contains `J_κ̄`; and `ρ = π(ρ̄)` is then a cardinal of `J_κ` because `π` is `Σ₁`-elementary and "is a cardinal" is `Π₁`. A clause naming the reduct and the elementarity of `π` would spare the reader the reconstruction.

## Questions for the author

- The route of 2.1 still says "Iterating gives decreasing classes `M_α` with fixed points `ρ_α`". If ultrapowers by `U` are iterated, MeasurableCardinalsAndUltrapowers §§3.2 and 4.3 are missing from the Needs line; if the `M_α` are Skolem hulls in `L`, a clause saying so would settle it. I could not open Kanamori–Magidor §10.
- Is the fifth item of 0.2 Kanamori–Magidor's Theorem 7.0, and is it there credited to Ehrenfeucht and Mostowski? I could not open the text.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: "Expand `FirstOrder.Language.set`, not `set_c`, by a function symbol for each Skolem term … the constants occur only in these sentences, not in the template's language."
- C01 — repaired: "Written with the formulas `Λ` and `Sat` of ConstructibleUniverse §1.5"; both names are those of that section at this head.
- C02 — repaired: Lemma 3.19 no longer has the clause; it reads "a witness for `X` contained in `X' ≺₁ X` is a witness for `X'`, and if `X = Y ∩ J_κ` …".
- C03 — not repaired: deferred (D01)
- C04 — repaired: the description reads "`ConstructibleUniverse` is stated for every universe; `FineStructureOfL` and `ZeroSharpAndTheCoveringLemma` work in universe `0` and use it at `u = 0`."
- N01 — repaired: the constants are indexed from `0` in `M(T, X)`, in the route of 0.2 and in Properties II–IV, as in the Conventions and 1.5.
- Question on Lemma 3.12 — settled: the lemma now gives "an infinite cardinal `ρ < κ` of `J_κ`", which is what the route produces and what Corollary 3.13 uses.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.2 route, language `set` + Skolem symbols | member `x₀ ∈ x₁`, terms `(x₀, x₁)` and relabelling; `m = 0` | decided by `c_0 ∈ c_1`, `c_1 ∈ c_2`: equivalent in `T`; no term can be a constant; `m = 0` uses sentences of `set` | coherent; R01's instance no longer arises | none |
| 0.2 route, witness and finite satisfiability | `IsSkolemTemplate.exists_realize_iff` at the pin, `b = (c_0..c_{m-1})` | any model of `T` with its definable Skolem functions realizes `Δ` at `b` exactly as `T` decides | holds | none |
| 0.2 `M(T, X)`, indexing from `0` | `n = 0, 1, 2`; `X = ∅` | sentences of `set` in `T`; `φ(c_0)`; `φ(c_0, c_1)`; hull of `∅` | agrees with Conventions and 1.5 | none |
| 1.2 Property II | `n = 0`; `n = 1` | `t() < c_0` or not an ordinal; `t(c_0) < c_1` | old form shifted by one | none |
| 1.2 Property III | `n = 1`, `i = (1)`, `j = (2)`; `n = 0` | `t(c_0, c_1) ≤ c_0 → = t(c_0, c_2)`; excluded by `n ≥ 1` (no `c_{-1}`) | old form shifted by one | none |
| 1.2 Property IV | `n = 0`; `i_1 = n`; `i_1 > n` | `t(c_i⃗) < c_0 → t(c_i⃗) = t(c_j⃗)`; usual remarkability; hypothesis `< c_n < c_{i_1}` stronger, equality transfers by indiscernibility | equivalent to the usual form; IV gives III | none |
| 1.4 route, third item | names against ConstructibleUniverse §1.5 | `Λ(y, γ)` and `Sat(X, n, s)` are its formulas, both `Σ₁` | cited as stated | none |
| 3.2 Lemma 3.12, first clause | `ρ̄ = ρ_{n+1}(J_α) < κ̄ ≤ ρ_n(J_α)` | `ρ̄` cardinal of the reduct on `J_{ρ_n} ⊇ J_κ̄` (Lemma 2.2); `π(ρ̄)` cardinal of `J_κ` by `Σ₁`-elementarity; `ρ̄ ≥ ω`; `π(ρ̄) < κ` | holds for `J_κ`-cardinals | N01 |
| 3.2 Lemma 3.12, second clause | `ρ ∈ X`; `ρ ∉ X`; `ρ = ω` | `X ∩ J_ρ ≺₁ J_ρ` by the `Σ₁` Skolem function; collapse point `ρ̄'` is a cardinal of `J_κ̄` (else `π` of a surjection collapses `ρ`); `J_ω` | holds; `J_κ`-cardinals suffice | none |
| 3.2 Corollary 3.13 with the new 3.12 | induction step at `κ`, `κ ⊄ X` | `X ∩ J_ρ ∈ L` by hypothesis at `ρ < κ`, `X = h''(ρ ∩ X) ∈ L` | holds | none |
| 3.4 Lemma 3.19 without the dropped clause | use in Corollaries 3.20, 3.21 and in 3.5 | they use existence of a witness, restriction to `X'` and non-membership in `Y` only | nothing lost | none |

The rows for the untouched statements stand as in the previous review, of `5a1f464`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | HanfNumbers §§2.3–2.4 | yes (main) | yes | term model, generation, functoriality, stretching |
| 0.2 | ConstructibleUniverse §0.2 | yes | yes, the levels and their properties | definition is in its Conventions: C01 |
| 1.4 | ConstructibleUniverse §§1.1, 1.2, 1.5 | yes | yes | `Λ`, `Sat` |
| 3.2 | MeasurableCardinalsAndUltrapowers §3.1 | yes (main) | yes | `M`-ultrafilters |
| 3.2 | FineStructureOfL §§1.3–1.4, 2.1, 2.3, 5.1 | yes | yes | §2.1 Lemma 2.2 for the new clause; reducts of §2.3 are acceptable `J`-structures |
| 3.2 | ConstructibleUniverse §§0.3, 1.3–1.4, 2.2 | yes | yes | |
| 3.4 | TransitiveModelsAndAbsoluteness §§0.4, 3.3 | yes (main) | yes | |
| 3.4 | FineStructureOfL §§2.4, 4.2 | yes | yes | |

- Source locators checked against a text: 0 (see Not verifiable).
- Supplier sections opened this round: ConstructibleUniverse Conventions, §§0.2, 1.5; FineStructureOfL §§2.1, 2.2, 2.3, 5.1. Library declaration opened: Tau Ceti `FirstOrder.Language.EMTemplate.IsSkolemTemplate` (`ModelTheory/Infinitary/EM/SkolemTemplate.lean`).
- Cross-roadmap citations of the changed sections resolved: 8 rows above, none missing; no citation of AdmissibleSets remains in this folder.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`, no UPWARD and no CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` (unchanged since `5a1f464`) gives 15 `sorry` warnings and nothing else.
- No file outside the three roadmap folders of the pull request is changed.
- The pull request's title and description agree with this head: the levels `L_α` are taken from ConstructibleUniverse, and the dependency on the AdmissibleSets pull request holds through ConstructibleUniverse and FineStructureOfL.
- Overlap check: read MeasurableCardinalsAndUltrapowers, TransitiveModelsAndAbsoluteness, HanfNumbers, AdmissibleSets, Forcing (scopes as in the previous review; the change adds no object). Shared: the Ehrenfeucht–Mostowski term model (owner HanfNumbers §§2.3–2.4, cited); `L_α` (AdmissibleSets §2.1 through ConstructibleUniverse, cited); model ultrafilters and Ramsey cardinals (MeasurableCardinalsAndUltrapowers §§3.1, 1.4, cited).

Source independence: changed passages only; 0 passages compared with 0 sources, no cited text being readable; largest share Kanamori–Magidor 1978, about 30 of 59 numbered locators (Mitchell about 25); the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 3–4 are Jensen's covering lemma and its consequences for singular cardinals (Devlin–Jensen 1975; Mitchell 2010), the model for the core-model covering lemmas the Scope section names; Layers 1–2 are Silver (1971) and Kunen's theorem as in Kanamori–Magidor (1978). Rests on the README.

Scope: mainstream mathematics — Silver, Ann. Math. Logic 3 (1971); Kanamori–Magidor, Springer LNM 669 (1978); Mitchell and Schindler–Zeman, Handbook of Set Theory, Springer (2010); Jech, Springer (2003). Publishers confirmed by DOI through the sources service; field set theory; no cited author is the pull request's author; rests on roadmaps on main.

## Not verifiable

- Kanamori–Magidor 1978 (Definitions 7.1, 7.2, Lemmas 7.10, 7.12, 7.15 for the re-indexed passages of 0.2 and 1.2): Springer, paywalled; no other legal copy found by the previous review, and not searched again.
- Mitchell 2010 (Lemmas 3.12 and 3.19, changed in this round): Springer, paywalled; the preprint URL of the References was refused by the sources service. Whether Mitchell states Lemma 3.12 for cardinals of `L` or of `J_κ` could not be read; the statement at this head was checked on its mathematics.
- The locators of the fifteen sampled targets remain unverified, as in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: no text of any cited source was readable, Kanamori–Magidor (about 30 of 59 locators) and Mitchell (about 25) included; locators, wording and the comparison of the layers with their tables of contents were not checked.
- Licence: the References give Mitchell's preprint at people.clas.ufl.edu/wjm/files/covering.pdf; the sources service could not confirm that this is the author's own page.
