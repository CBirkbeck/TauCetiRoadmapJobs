# Review of AsymptoticDimension (pull request #6805 at 188fac7)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, Check and proof sketch was recomputed (the three equivalent forms, the union and product arguments, the covering theorem from the lemma of Knaster, Kuratowski and Mazurkiewicz, the tree and hyperbolic colourings) and none is false; `Suggested.lean` elaborates with `sorry` as its only warning. There are four small corrections and four format notes, none blocking. Left for a human: the main source, Office Hour 11 of the Clay–Margalit book, could not be read legally, so its eleven locators and the comparison of the arrangement with its contents are untested.

## C01 — The group statements of `Suggested.lean` are about `WordAsdimLE`, which the README never mentions and no statement ties to `AsdimLE`, although the direct statement elaborates at the pin

A reader who matches Layer 4 of the Lean file against §§4.1–4.3 finds a second predicate in place of `Metric.asdim P.WithWordMetric`, and nothing in either file says the two agree. They do agree: from `c` and `p` take `s i = c⁻¹(i)` and the fibres of `p` inside each colour; conversely choose for each `g` a colour whose family covers it and a representative of its patch. The module docstring gives as the reason that the type synonym of QuasiIsometries §3.1 is not at the pins, but Mathlib's `Group.Generators.normedGroup` (`Mathlib/Geometry/Group/WordMetric.lean`) already carries the word metric, and the following elaborated in a copy of the file:

    theorem probe_word (P : Group.Generators G ι) (n : ℕ) :
        WordAsdimLE P n ↔ @AsdimLE G P.normedGroup.toPseudoMetricSpace n := by sorry
    theorem probe_zero [Finite ι] (P : Group.Generators G ι) :
        @asdim G P.normedGroup.toPseudoMetricSpace = 0 ↔ Finite G := by sorry

The smallest change would be either to state the five group theorems on `@AsdimLE G P.normedGroup.toPseudoMetricSpace` (and `@asdim …`), or to keep `WordAsdimLE` and add the comparison `probe_word` as a statement, with one sentence in §4.1 of the README that names the unfolded form.

## C02 — The two hypotheses of §2.1 are the coarse embeddings of CoarseGeometryOfGroupsDictionary 1.6, which is on main, and the README does not say so

§2.1 (lines 135–137) writes out "for every `R` there is `S` …" and "for every `S` there is `R` …" and names the theorem `asdim_le_of_coarseEmbedding`. CoarseGeometryOfGroupsDictionary 1.6 defines exactly this notion (bornologous, and controlled from below) for pseudometric spaces, proves that quasi-isometric embeddings are coarse embeddings, and lists it among the objects it owns; it is the closest roadmap on main and the README does not mention it. A reader cannot tell that the hypothesis is an existing named notion. The hypotheses may stay written out; one sentence in §2.1 and a line under "From other roadmaps" saying that a map satisfying both is a coarse embedding in the sense of CoarseGeometryOfGroupsDictionary 1.6 would do.

## C03 — The route of §4.3 works with geodesic triangles in the Cayley graph, which needs HyperbolicGroups §2.1, and its `*Needs:*` line lists only §§2.2 and 4.1

The sketch (lines 339–347) fixes `δ` "such that geodesic triangles in the Cayley graph are `δ`-slim". HyperbolicGroups §4.1 defines a hyperbolic group by the four-point inequality on the word metric, which is not a geodesic space; §2.2 gives slim triangles only "for a geodesic space `X`", and the geodesic space in question is the realization of the Cayley graph, built in HyperbolicGroups §2.1 (its vertex map is an isometry with quasi-dense range, and the hyperbolicity passes over by §1.1 there). Add HyperbolicGroups §§1.1 and 2.1 to the `*Needs:*` line of §4.3 and to the Dependencies of Layer 4, or run the sketch on geodesic words with the four-point inequality directly.

## C04 — "Downstream consumers" lists HyperbolicGroups, which supplies §4.3 and uses nothing of this roadmap

Line 365 reads "**HyperbolicGroups**: §4.3 is a property of the groups defined there". HyperbolicGroups at its head cites no section of AsymptoticDimension (it names this roadmap only as one of its own consumers), and §4.3 here needs HyperbolicGroups; listed as a consumer it reads as a two-way dependency. Drop the bullet, or reword it as a remark that §4.3 is stated for the groups of HyperbolicGroups §4.1.

## N01 — Locators without numbers

The three citations of bellDranishnikov08 give no theorem number: in the arXiv version 2 the equivalent forms are Theorem 19, the finite union theorem is Corollary 26 (it states only `≤`), the control functions with `k` families are Lemma 36 and the product theorem is Theorem 37; brodskiyDydakLevinMitra08, Section 2, is Theorem 2.4 there. engelking78 is cited with no theorem number. roe03 and gromov93 stand in the References and are cited nowhere by key.

## N02 — The module docstring does not say which headline theorems are not stated

It lists what is stated. Quasi-isometry invariance (no `Metric.QuasiIsometric` at the pins), `Group.asdim` as a value, the bound `1 ≤ asdim` for coarsely connected spaces (no `Metric.ripsGraph`) and `Group.IsHyperbolic` are not stated or are written out; a sentence naming each with the carrier it lacks would complete it.

## N03 — The lemma of Knaster, Kuratowski and Mazurkiewicz is in the pinned Tau Ceti

`TauCeti.knaster_kuratowski_mazurkiewicz` (`TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.lean`) is at the pin, for points of a real normed space. The supplier contracts name it without its namespace and only under the roadmap; a line "From Tau Ceti" with the full name would let a reader find it.

## N04 — §3.3 lists QuasiIsometries §5.3, which nothing in §3.3 uses

§5.3 there is about the word metric of `Fin n → ℤ`; `Metric.asdim (Fin n → ℤ) = n` in §3.3 is for the sup metric and needs only a quasi-dense isometric embedding (QuasiIsometries §§1.4–1.5). §5.3 is used in §4.2, where it is listed.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 dimension zero at a scale, chains | `ℤ`; `{n²}`; `r = 0`; bounded `s`; empty `X` | `ℤ`: holds iff `r < 1`; squares: chain of `0` ends at `(⌊(r−1)/2⌋+1)² ≈ r²/4`; `∅`: `AsdimLE ∅ 0`, proved in a copy | true | none |
| 1.1 `asdim ≤ n ↔ AsdimLE` | no `n`; least `n` | infimum over empty subtype is `⊤`; attained in `ℕ`; not closed by `simp` or `rfl` | true | none |
| 1.2 (a)⟹(b)⟹(c) | scale `2r`; closed `λ`-neighbourhoods | ball of radius `r` has diameter `≤ 2r`: one member per colour, `n+1` in all; `x ∈ N_λ(U)` iff ball meets `U`; bound `D + 2λ` | true | none |
| 1.2 (c)⟹(a) | `λ = (n+1)(r+1)` | gaps sum to `λ`, one `≥ r+1`; `S x ≠ S y` gives `2·dist ≥ 2r+2`, so `dist > r` | true | none |
| 1.2 Checks | intervals `[kR,(k+1)R]`; all `[k,k+R]`; singletons | three intervals need length `R > 2r`; `R+1` members per point; singletons give multiplicity `1` with `asdim ℤ = 1` | true | none |
| 2.1 coarse embeddings | projection `ℤ² → ℤ`; `n ↦ n²` | pull-back families: `r`-disjoint from `S`-disjoint, bounded by the `R` of `D`; values `2 > 1`; `1` and `0` | true | C02 |
| 2.2 finite unions | sketch; `ℝ = Iic 0 ∪ Ici 0`; points of `ℤ` | two `V` within `r` of one `U` are `≤ D+2r` apart; bound `E+2D+2r`; values `1 = max(1,1)`; `1 ≠ 0` | true | none |
| 2.3 `m`-family form and products | `ℤ`, `n=1`, `m=3`; `ℤ × ℤ` | step `m → m+1`: new family `r`-disjoint by `i ∈ S∖S'`; gap `R+1`, each integer in `2`; `(b+1)+(a+1) > a+b+1`; `3` against `2` | true | none |
| 3.1 line, squares | parity of `⌊m/R⌋`; `ℚ` | patches of `R` points, same colour `R+1` apart; chain argument gives `≥ 1` | true | none |
| 3.2 trees | line; star; classes in `A k` | diameter `≤ 4r−2`; classes `≥ 2r+2` apart; `A k`, `A (k+2)` `≥ r+1` apart; halves of diameter `r−1` | true | none |
| 3.3 covering theorem | `n = 0`, `1`; one set; half-open pair; repeated sets | labels lie in `S` on each face; `n+1` distinct labels give `n+1` members; `n=0`: facet empty, one member | true | N03 |
| 3.3 normed spaces | `n = 0`; lower bound | `1`-separated points in a bounded set are finite; `n` colours, `n+1` members: two of one colour meet, contradiction | true | N04 |
| 4.1 groups | `BS(1,2)`; `ℤ` with `(1)`, `(2,3)`; all elements as generators | `a^(2^k) = t^k a t^(−k)`, length `≤ 2k+1`; both `1`; infinite `ι` gives `WordAsdimLE P 0` on `ℤ` | true | C01 |
| 4.2 `ℤⁿ`, free groups | `d = 0`; `k = 1`; `F₂ × F₂` | trivial group: all `n`; `ℤ`: `1`; `2 ≤ asdim ≤ 1+1` | true | none |
| 4.3 hyperbolic groups | `R/2 > δ`; free group; `ℤ` with `(1)` | `d(x,[g,g']) ≥ R/2`, so `d(x,x') ≤ 2δ`; ball of radius `R/4` meets `≤ 2N` sets; `c=0`, `N=1`, bound `1` | true | C03 |
| `WordAsdimLE` against `AsdimLE` | both directions; `r : ℕ` against `ℝ≥0` | colours `c⁻¹(i)`, fibres of `p`; monotone in `r`, `D` rounded up | equivalent | C01 |
| `exists_wordAsdimLE_of_fourPoint` | HyperbolicGroups §1.1 distance form | same inequality after relabelling, constant `2δ` against `δ : ℕ` | same class | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | QuasiIsometries §§1.3–1.5 | yes, open head | yes | embedding = coarse Lipschitz and coarse anti-Lipschitz; quasi-inverse in §1.4 |
| 3.1 | QuasiIsometries §2.1 | yes, open head | yes | `Metric.ripsGraph` |
| 3.3 | KakutaniFixedPointAndContinuousGames §4.1 | yes, main | yes | points of a real normed space, nonempty finite index type; also at the pin |
| 3.3 | QuasiIsometries §§1.5, 5.3 | yes, open head | §1.5 yes; §5.3 not used here | N04 |
| 4.1 | QuasiIsometries §§3.1, 3.3, 3.4, 5.1, 5.2 | yes, open head | yes | finite balls, change of generators, Lipschitz homomorphisms, finite index and finite kernel |
| 4.2 | QuasiIsometries §§3.2, 5.3 | yes, open head | yes | Cayley distance is word length; `ℤⁿ` and Euclidean space |
| 4.2 | EndsOfGroups §3.1 | yes, open head | yes | Cayley graph of `FreeGroup α` for `FreeGroup.of` is a tree |
| 4.2 (Check) | GrowthOfGroups §1.4 | yes, open head | yes | `ℤ^d`, `ℤ^e` quasi-isometric iff `d = e` |
| 4.3 | HyperbolicGroups §§2.2, 4.1 | yes, open head | yes, for a geodesic space | the route also needs §2.1: C03 |

- Downstream use: a group with injective homomorphisms from `ℤⁿ` for every `n` has `Group.asdim = ⊤` (LamplighterGroups, ThompsonGroupF, RightAngledArtinGroups cite §4.2), 5 clauses: finitely generated group → Mathlib `Group.FG`; `Group.asdim` → §4.1; injective homomorphism → Mathlib; monotonicity → §4.1, `WordAsdimLE.of_injective`; value `n` for `ℤⁿ` → §§3.3, 4.2, `wordAsdimLE_freeAbelian_iff`.
- Downstream use: a hyperbolic group has finite asymptotic dimension (§4.3; GromovHyperbolicGroups leaves it to this roadmap), 3 clauses: hyperbolic group → HyperbolicGroups §4.1; multiplicity form → §1.2 (b); finite balls → QuasiIsometries §3.1. In Lean the two probes of C01 elaborated; they needed the instance `P.normedGroup.toPseudoMetricSpace` given explicitly.
- Source locators checked against the text: 4 (bellDranishnikov08 Theorem 19, Corollary 26, Lemma 36 and Theorem 37, lines 286–298, 401–402, 724–761; brodskiyDydakLevinMitra08 Theorem 2.4, lines 116–172).
- Library declarations opened at the pin: `TauCeti.knaster_kuratowski_mazurkiewicz` (`TauCeti/Analysis/Convex/KnasterKuratowskiMazurkiewicz.lean`), `Group.Generators.wordLength`, `groupNorm`, `normedGroup` (`Mathlib/Geometry/Group/WordMetric.lean`), the topology of `Convexity.StdSimplex` (`Mathlib/Geometry/Convex/ConvexSpace/Topology.lean`). No asymptotic dimension, quasi-isometry or covering theorem at either pin.
- Cross-roadmap citations resolved: 9 rows above, all found.
- Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 17 `sorry` warnings and nothing else. One-tactic probe: `asdim_le_iff` and `asdim_int` are not closed by `simp` or `rfl`; no statement is padding. Elaborated types compared with the README statements: no binder lost, nothing changed.
- Nothing outside the roadmap folder changes. The title and description agree with the head.

Overlap check: read QuasiIsometries, HyperbolicGroups, EndsOfGroups, GrowthOfGroups, RightAngledArtinGroups, CoarseGeometryOfGroupsDictionary, GromovHyperbolicGroups; asymptotic dimension is owned only here; coarse embeddings: CoarseGeometryOfGroupsDictionary 1.6 (C02); the word metric and hyperbolic groups are stated both by CoarseGeometryOfGroupsDictionary (1.4, 4.1, on main) and by QuasiIsometries §3.1 and HyperbolicGroups §4.1, which this roadmap cites and whose own reviews settle the owner.

Source independence: 7 passages compared with 2 sources (bellDranishnikov08, brodskiyDydakLevinMitra08), none shared; largest share clayMargalit17, about 15 of 22 locators, text and contents not readable; contents compared with bellDranishnikov08 (Sections 3, 4, 7, 9, 10 against Layers 1–4): independent.

Research link: Finite asymptotic dimension is the hypothesis of Yu's theorem on the Novikov conjecture (Bell–Dranishnikov 2008, Introduction); the union and product theorems are those of Bell–Dranishnikov 2008 and Brodskiy–Dydak–Levin–Mitra 2008; §4.3 is Roe 2005. Rests on the README's references and the two texts read.

Scope: mainstream mathematics — Bell–Dranishnikov, Topology Appl. 155 (2008); Brodskiy–Dydak–Levin–Mitra, J. London Math. Soc. 77 (2008); Roe, Proc. Amer. Math. Soc. 133 (2005), all three verified in Crossref records; Clay–Margalit (eds.), Princeton University Press 2017, not opened. No cited author matches the pull request's author.

## Not verifiable

- clayMargalit17, Office Hour 11 (Theorem 11.3, Exercises 7, 8, 9, 12, 13, 14, 17, 18, Projects 6 and 7, §§11.4 and 11.8): no legal copy found; the statements they are cited for were checked by computation and, where they overlap, against bellDranishnikov08.
- roe05: the publisher's page refused the request; the title, journal, volume and pages were confirmed from the Crossref record and from the bibliography of bellDranishnikov08. The sketch of §4.3 was checked by computation, not against the paper.
- engelking78: not read; the covering theorem of §3.3 was derived from the lemma of Knaster, Kuratowski and Mazurkiewicz as the README does.
- Ownership against open pull requests was checked through the search of their heads; the board's packages list is empty.

## Source issues

- **Misprint** in bellDranishnikov08 at Lemma 36, proof, arXiv version 2, p. 18: the source says the enlarged members are bounded by the old bound plus `2k`; it should be plus `2r`, as in the recursion of the statement; affects nothing.
- **Misprint** in bellDranishnikov08 at Theorem 37, proof, arXiv version 2, p. 18: the source says any `n + 1` of the families cover `X` and any `m + 1` cover `Y`, with `asdim X = m`, `asdim Y = n`; it should be `m + 1` for `X` and `n + 1` for `Y`; affects nothing.
- **Misprint** in bellDranishnikov08 at Section 7, definition before Lemma 36, arXiv version 2, p. 17: the source indexes the `k` families from `0` to `k`; it should be from `1` to `k`, as in the lemma's proof; affects nothing.

## For the human reviewers

- Not tested: clayMargalit17 carries about 15 of the 22 source locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it (README lines 97–236, 299, 318, 381–384).
- Licence: the References name D. Kaysin's `lean-coarse-geometry` as an existing formalization "with no asymptotic dimension"; the repository was not opened, so that sentence and any likeness of the Lean to it are unchecked (README line 426).
