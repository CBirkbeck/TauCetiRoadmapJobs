# Review of DerivedDeRhamCohomology (pull request #9181 at 9dfa4a8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 145 changed lines since `fb0459e`. The change is the new §0.28 *p-bases of rings* at the end of Layer 0 (the text reviewed before as §0.27, renumbered by the merge of main) plus two lines the merge left behind; every clause of §0.28, its routes, its Checks, its library names and its one source locator were checked again and hold, so the folder is accepted with no finding. There are two small corrections and one format note, none blocking: the first, a merge-conflict marker left in the README right after §0.28, should be deleted before the merge. Nothing is left for a human to decide.

## C01 — A merge-conflict marker, `||||||| 7b4807105`, is left in the README after the Checks of §0.28

`TauCetiRoadmap/DerivedDeRhamCohomology/README.md`, line 617, between the last Check of §0.28 and `### Examples`, reads `||||||| 7b4807105`, followed by an added blank line. It is the base-side marker of a three-way conflict from the merge of main, with a commit id; it renders as a paragraph of its own at the end of Layer 0, and as the last line before the layer's closing subsections it becomes part of the new unit §0.28 as it lands, so removing it later is an edit of a landed unit. No other marker (`<<<<<<<`, `=======`, `>>>>>>>`) is left in this README or in the four other folders of the pull request, and against main the folder's diff is insertions only (145, of which 143 are §0.28), so the merge lost no text. Delete line 617 and the blank line after it.

## C02 — Untouched text: STATUS.md line 20 needs the finiteness qualification in the degree formula

For a separate pull request; the line is identical at the merge base and at this head. The p-basis entry of `TauCetiRoadmap/DerivedDeRhamCohomology/STATUS.md`, line 20, says "[k : kᵖ] = p^(dim Ω¹)" with no finiteness condition. For `k = F_p(t₁, t₂, …)` the degree is `ℵ₀` and the differentials have dimension `ℵ₀`, while `p^ℵ₀ > ℵ₀`. README §0.23 restricts the formula to the finite case, as does the pinned `TauCeti.finrank_fieldRange_frobenius_eq_pow_finrank_kaehlerDifferential`. The entry would read "… when either side is finite".

## N01 — §0.28 cites §0.27 by its title; the section now has its id

The opening of §0.28, clause (g), the route of (g) and the *Needs:* line (line 594) cite "the section *p-bases of local rings and regularity over a perfect field* of this layer". Since main gained that section as §0.27, `§0.27` on the *Needs:* line would let a reader and the scheduling follow the edge by id; the title may stay beside it.

## Previous findings

- The previous review (of `135ae01`) had no finding. Its one small correction, on STATUS.md line 20, is untouched text, not repaired and not this pull request's to repair: written again as C02.
- Since `135ae01` the folder changed by the merge of main alone: main's §0.27 (*p-bases of local rings and regularity over a perfect field*) and its three Lean declarations entered, this pull request's section was renumbered §0.27 → §0.28 with its text otherwise word for word as reviewed, and the two lines of C01 appeared.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.28 definition | field with finite family; zero ring; empty family | field: bijectivity = p-monomials a `K^p`-basis (Frobenius injective) = `TauCeti.IsPBasis`; zero ring: `0 → 0` bijective; empty: p-basis iff `R` perfect | agrees with §0.23 and §0.27 | none |
| (a) reduced; localisation | `k[η]/(η²)`; `r/s` in `S⁻¹R` | `η^p = 0` kills coordinate `e = 0`; `r/s = r·s^(p−1)/s^p`; relation times `t^p`: `Σ(t·c_e)^p·x^e = 0` in `R` | true | none |
| (a) local test | map as `R → F_*R`-linear | `φ(a·c) = a^p·φ(c)`; `(F_*R)_𝔪 = F_*(R_𝔪)` since inverting `s^p` inverts `s` | true | none |
| (a) `p^r`-basis; algebraic independence | `r = 2`; `P` of least degree over perfect `k` | `r = Σ d^(p²)·x^(e+pf)`, unique; `P = Σ Q_e^p·X^e`, `deg Q_e ≤ deg P / p < deg P`, so `Q_e(x) = 0` forces `Q_e = 0` | true | none |
| (a) common denominator | generators `g_j` of `R` over `R^p` | `(t_j·s_j)^p·g_j` in the image; `m = ∏ t_j·s_j`; `m^p·Σ a_j^p·g_j` in the image | true; finiteness of Frobenius used | none |
| (b) differentials, Jacobian | `F_p[t]`: `t + t^p`, `t^(p+1)`; `p = 2` | `R ≅ R^p[X]/(X_i^p − x_i^p)`, `Ω` free on `dx_i`; Jacobians `1` and `(p+1)·t^p = t^p`; `1 ∉ ⟨p, p+1⟩` | true; Check true | none |
| (c) Frobenius-twisted maps | empty p-basis; `S = R`, `f = Frob`, `y = x` | `g = f∘Frob⁻¹`; `g = id`; product: `x_i^p` enters coefficient, `f(c·d·x_i) = f(c)f(d)·y_i^p` | true; `p = 0` in `S` forced by `f` | none |
| (d) lifting | `a^p = 0` on `I`; `S = K[ε]/ε²`; power series, perfect subring | `(ĉ + a)^p = ĉ^p`; `g(f) = f + f′ε`; `g(c) − f(c) = (g(d) − f(d))^(p^m) ∈ (T)^(p^m)` for all `m` | true; uniqueness since `g′(c)` lifts `f(c)` | none |
| (e) relative smoothness | `F_p → F_p[t]`; `F_p(s) → F_p(s)(t)`; `F_p(s) → F_p(s^(1/p))` | p-bases `t`; `(s, t) ∋ s`; `s = (s^(1/p))^p` not p-independent, extension inseparable, not formally smooth | true; hypothesis excludes the third; Check true | none |
| (f) degrees | finite `L/K`; `L = F_p(t)^perf` over `F_p(t)` | `[L:L^p]·[L:K] = [L:K]·[K:K^p]`; `1 ≤ p`, strict | true; infinite case by the tower `L_s^(p^(n+1)) ⊆ L_n^(p^(n+1)) ⊆ L_n^(p^n) ⊆ L_s` | none |
| (f) separability criterion; p-rank | `K` perfect; `F_p(s) ⊂ F_p(s^(1/p))`; `k = F_p(s)`, `K = k(t)` | empty family independent, all extensions separable; `s` dependent, inseparable; p-rank `2 = 1 + 1`, `t` alone not a p-basis | true; Check true | none |
| (g) local rings over perfect `k` | `k[t]_(t)`; `k[t², t³]` at the origin | `1 + 0 = 1 = trdeg`, regular, p-basis `t`; `2 + 0 = 2 > 1`, not regular, no finite p-basis | true; Check true | none |
| Lemma 10.44.2 as cited in the route of (f) | [StacksAlg] at the locator | conditions (1) separable, (2) `p`-th powers of independent elements independent, (4) geometrically reduced; printed page 103 | supports the sentence | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.28 | DerivedDeRhamCohomology §0.23 | yes, at this head and on main | yes: p-bases of fields, differential bases | own roadmap |
| 0.28 | DerivedDeRhamCohomology, *p-bases of local rings and regularity over a perfect field* | yes, §0.27 at this head and on main | yes: definition, Cartier coefficients, clauses (a)–(c) | cited by title (N01) |
| 0.28 (b), (d), (f) | DerivedDeRhamCohomology, *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases* | at the head of the pull request of ResolutionInPositiveCharacteristicPartIII (`0d7bd27`), as §0.29 | yes: (a) Jacobian criterion and chain rule, (b) lifts, (c) separating transcendence bases | pointers in the statements, not on the *Needs:* line; that pull request merges first, as the description says |

- Filed text: none found.
- Sources: 1 locator of the changed text read at its place ([StacksAlg] Lemma 10.44.2, Tag 030W, printed p.103; StacksAlg lines 4896–4902). None of the fifteen seeded targets lies in the changed or affected text.
- Library at the pins, opened: `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.isPBasis_iff_linearIndependent_and_span_D` (`TauCeti/RingTheory/Kaehler/PBasis.lean`), `TauCeti.IsRegularLocalRing.of_formallySmooth` (`TauCeti/RingTheory/Smooth/Regular.lean`), `TauCeti.linearIndepOn_pow_of_isGeometricallyReduced` and `TauCeti.isGeometricallyReduced_iff_isTranscendentalSeparable` (`TauCeti/FieldTheory/Separable/GeometricallyReduced.lean`); Mathlib `exists_isTranscendenceBasis_and_isSeparable_of_linearIndepOn_pow_of_essFiniteType`, `Algebra.IsTranscendentalSeparable`, `separableClosure`, `IsRegularLocalRing`, `Algebra.EssFiniteType`, `Algebra.trdeg`: all present.
- Cross-roadmap: the three rows above; the consumer ResolutionInPositiveCharacteristicPartII cites `DerivedDeRhamCohomology §0.28` at this head (its clauses (a) and (d) among them) and no longer §0.27 for this section. Layer 0 at the open heads: §0.29 in the pull request of Part III, a §0.27 of other content in that of Part VII (which renumbers), as the description states.
- Record: against the merge base the README has 145 insertions and no deletion, one heading added, no layer or item removed, retitled or renumbered; `Suggested.lean` is main's; no fingerprint of an existing unit moves; `metadata.toml` has `core = true`. §0.28 is the last unit of Layer 0, in the form of §0.27, with the next free id, a *Needs:* line and no record line; the change adds no list line.
- Automatic checks, run again: `depcheck: 160 roadmaps, 1121 edges, 0 problem(s)`; `sections: 0 finding(s) against fb0459e8f4e0 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; the diff outside the pull request's five folders and its fingerprint record is empty.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedDeRhamCohomology/Suggested.lean` gives 11 `sorry` warnings and nothing else. The pull request changes no declaration, so no binder comparison or one-tactic probe was due; §0.28 names no declaration of its own, and none of its statements is a headline of the roadmap.
- The pull request's text, for this folder: "the section added here is §0.28 since the merge of main", "§0.27 is the section of #7897 (merged)", "the section of Part III (#9170) is §0.29", "the `Suggested.lean` files of DefectOfValuedFields and DerivedDeRhamCohomology do not change" all hold at this head.

Overlap check: read the scopes of CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII on main; nothing shared: none states p-bases of rings, and Mathlib and Tau Ceti at the pins have p-bases of fields only, which §0.28 cites. The open additions to Layer 0 (Part III's §0.29, Part VII's section) have other subjects and a stated order; where two take one id, the second to merge renumbers its addition and its citations.

Source independence: changed passages only. 6 passages of §0.28 (the definition, clauses (d) and (f), the routes of (a) and (f), one Check) compared with 1 source, [StacksAlg] §10.44 around Lemma 10.44.2, none shared beyond the forced wording of the lemma's condition; the README's largest share of locators is Bhatt12; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap's headline comparisons are the derived de Rham results of Bhatt (2012) and Bhatt–Morrow–Scholze (2019) in integral p-adic Hodge theory; the added §0.28 supplies p-bases of rings to ResolutionInPositiveCharacteristicPartII's graded affine route to resolution in positive characteristic. Rests on the README's Summary and references and on the consumer's Needs lines.

Scope: mainstream mathematics — derived de Rham cohomology rests on Bhatt–Morrow–Scholze (Publ. Math. IHÉS 129, 2019), Avramov (Ann. of Math. 150, 1999) and Illusie (Springer LNM 239, 1971). The added p-bases of rings are classical: Matsumura, Commutative Ring Theory (Cambridge UP, 2nd ed., 1989), §26, cited in §0.23. Venues are from the reference list and well-known; I did not reopen them.

## Filed text

Filed text: none found.

## Not verifiable

- Matsumura, *Commutative ring theory*, §26: no legal copy was available; no statement of §0.28 cites it, and its wording was not compared.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folder beyond supplier additions reported edits to existing lines of SaturationAndQuantifierElimination; that folder is this pull request's own, has a review of its own, and its edits are stated in the description; nothing of it touches this folder.

## Source issues

- none

## For the human reviewers

- none
