# Review of HilbertSpaceManifolds (pull request #7209 at f0552b3)
**Verdict:** needs changes

**Summary.** The mathematics holds up. Every headline statement, Check and worked route tested here is true, the Lean file elaborates with only `sorry` warnings, and the sampled Toruńczyk and Banakh–Repovš locators say what the README cites them for. Two ownership defects block acceptance, both in the routes. First, two auxiliary objects already have a second owner among open roadmaps: Birkhoff–Kakutani and discrete families. Second, four classical inputs that the routes of §§4.2, 5.1, 5.2 and 5.3 rely on are owned by no target, supplier or pinned declaration. There are four small corrections and two format notes. Nothing about scope is left for a human. One bullet for the human reviewers concerns a book that could not be read.

## R01 (P2) — Two auxiliary objects of this roadmap are also owned by other open roadmaps

Once both roadmaps merge, each of these objects has two owners. Implementers would build them twice, under two namespaces.

- §5.3 lists Birkhoff–Kakutani as its first target: a metrizable group has a left-invariant metric inducing its topology. LocallyCompactGroupsAndGleasonYamabe §0.3 (open pull request #7210, `TauCetiRoadmap/LocallyCompactGroupsAndGleasonYamabe/README.md`, line 159) owns the same statement for Hausdorff first countable groups, which is more general.
- The Conventions and §4.1 define discrete families and their API: members pairwise disjoint, closures discrete. MetrizationTheorems §1.1 (open pull request #3217, `TauCetiRoadmap/MetrizationTheorems/README.md`, line 63, and `IsDiscreteFamily` at line 28 of its `Suggested.lean`) defines the same notion, for an arbitrary index type, with the same API.

The pinned Tau Ceti `IsTopologicalGroup.metrizableSpace` (`TauCeti/Topology/Algebra/Group/Metrizable.lean`) gives metrizability only, not invariance, so it does not settle the first item.

Smallest change: keep one owner for each object. One option is to cite LocallyCompactGroupsAndGleasonYamabe §0.3 and MetrizationTheorems §1.1 and list them under `## Exact supplier contracts`, which orders this roadmap after both. The other is to keep the statements here and have those roadmaps cite this one. Either way, the pull request that merges second cites the first.

## R02 (P2) — Four inputs of the Layer 4–5 routes are owned by nobody

An implementer following these routes is blocked on theorems that no target here, no supplier section and no pinned declaration provides. Each is named only in prose.

- §5.3, the "no small ball is totally bounded" step. Its route uses Weil's theorem: a group with a precompact identity neighbourhood is a dense subgroup of its locally compact two-sided completion. Neither Mathlib nor Tau Ceti has precompact groups or the two-sided (Raikov) completion of a non-abelian group, and no roadmap plans them.
- §5.1, the general case. It uses Eidelheit's theorem: a non-normable Fréchet space has a quotient isomorphic to `ℕ → ℝ`. This is not in the pinned libraries or any roadmap. The Bartle–Graves step next to it is available: Mathlib's `LowerHemicontinuous.exists_continuous_selection` (Michael's selection theorem) applied to the fibres of the open quotient map. Citing it there would cover that step.
- §4.2, item 1. It uses Henderson's theorem that the metric cone over `ℓ²` is homeomorphic to `ℓ²`. This roadmap cannot derive it from its own characterisation without circularity, because item 1 is an input of that characterisation.
- §5.2, the reduction step. It uses the fact that a product of two noncompact Polish ARs contains a closed copy of `[0, ∞)` (Curtis and Vo-Thanh-Liem, cited through Toruńczyk 1981).

Smallest change: add each as a target of the section whose route uses it, with its hypotheses and a locator, or cite an owner.

- Eidelheit: Toruńczyk 1981 points to Bessaga–Pełczyński, p. 184.
- Curtis and Vo-Thanh-Liem: *Infinite products which are homeomorphic to Hilbert space*, Gen. Top. Appl. 10 (1979), 19–26, the paper Toruńczyk 1981 cites as [14].
- Henderson's cone theorem: the README already lists Henderson's 1971 *Corrections* paper, which needs its theorem number.
- Weil's theorem: a standard text on topological groups.

## C01 — The second Check of §1.1 puts `[0, ∞) × ℓ²` inside `[0, 1] × ℓ²`

Line 108 reads "`[0, ∞) × ℓ²`, which is an open subset of `[0, 1] × ℓ²`". Read literally this is false, because `[0, ∞)` is not a subset of `[0, 1]`. The intended fact holds through `[0, ∞) ≅ [0, 1)`. Suggested wording: "homeomorphic to `[0, 1) × ℓ²`, an open subset of `[0, 1] × ℓ²`".

## C02 — Several headline targets cite a paper without the theorem that states them

- §3.1 cites Toruńczyk 1974 without numbers. The statements are Theorem 3.2 (case `i = 1`, with `E₁(A) = ℓ²(A)`) and Theorem 4.3, and Corollary 3.4 is the form for retracts of `ℓ²`.
- §4.3 cites Toruńczyk 1981 without numbers. The characterisation of `ℓ²` is statement (i) of the introduction, p. 248.
- §1.2 (Anderson–Schori), §2.1 (Henderson 1970) and §5.3 (Dobrowolski–Toruńczyk) also give no theorem number.

Add the numbers. I could not read the last three texts (see below), so their numbers are the author's to supply.

## C03 — Two `*Needs:*` lines omit sections their routes use

- §5.3's route takes paths of small diameter from local path connectedness of the ANR `G`. That is AbsoluteRetractsAndExtensors §2.4, which is not on the line (line 587).
- §5.1's Banach-space route works with maps `Iⁿ → E`, which is the cube form of §4.1. §4.1 is not on the line (line 482).

## C04 — The description says each `Suggested.lean` "builds against the pinned Mathlib"

This roadmap's `Suggested.lean` builds only together with the `Suggested.lean` files of AbsoluteRetractsAndExtensors, CellLikeMapsAndNearHomeomorphisms and HilbertCubeAndZSets, which it imports (lines 4–6). Suggested wording: "Each `Suggested.lean` builds against the pinned Mathlib and the `Suggested.lean` files of its suppliers in this pull request". Alternatively, change the imports as N01 suggests and keep the sentence.

## N01 — `Suggested.lean` imports three other roadmaps' `Suggested` modules (lines 4–6)

The house rule allows only Mathlib and `TauCeti.*` imports. With these imports, the file's statements rest on definitions that are not at the pins and that change whenever a sibling roadmap is edited. AbsoluteRetractsAndExtensors handles the same situation for AlgebraicTopology §8.11 by restating the few definitions it needs. Here the definitions needed are AR, ANR, open covers, `𝒰`-closeness, `𝒰`-homotopies, near-homeomorphisms, Z-sets, Z-embeddings, `HilbertCube` and cell-like maps. Restating them in this namespace would serve, or the docstring could name the statements that depend on them as not statable.

## N02 — The README names none of the 25 declarations of `Suggested.lean`

A reader cannot match a prose statement to its formal one. Put each declaration's name in the item it formalises, for example `nonempty_homeomorph_l2_iff` in §4.3.

## Questions for the author

- §1.3, Z-set unknotting: is "any `𝒱` whose fourfold star refines `𝒰` serves" the constant of Anderson–McCharen, Theorem 4.2? The AMS site refused the fetch, so I could not check it.
- §5.1, convex sets: does statement (b) of Dobrowolski–Toruńczyk's abstract assume only "not locally compact" for a closed convex subset of a separable Fréchet space, as written, rather than "nowhere locally compact" or "infinite-dimensional"? The paper is paywalled.
- §2.2: are the hypotheses of Henderson–Schori's Theorem C (a normed `F` homeomorphic to `F^ℕ`, connected manifolds) and the label "H5" as written? The AMS site refused the fetch.

## Verified sound

| statement | instances tried | values computed on each side | result |
|---|---|---|---|
| Conv. discrete family | `{n}` in `ℝ`; `{1/n}` in `ℝ`; overlap `x ∈ A m ∩ A n` | `{n}`: nbhd `(x−½,x+½)` meets ≤1; `{1/n}`: every nbhd of 0 meets ∞ many; overlap ⇒ every nbhd meets both | definition right; disjointness claim true |
| 1.1 Polish, ANR | `M = ∅`, `ℓ²`, `ℓ²∖{0}`; non-metrizable line with two origins modelled on `ℓ²` | first three Polish ANRs; the last is excluded by `[MetrizableSpace M]` | holds |
| 1.1 Checks | half-space; `Q` vs `ℓ²` | `[0,∞)⊄[0,1]` literally (C01); `Q` compact open in itself, `ℓ²` has no compact-closure open set | C01 only |
| 1.2 stability | `M = ∅`; `M = s`; `M = ℝ` | `∅→∅` homeo; interleaving `h_k` has `ρ(h_k(x,y),x) ≤ 2^{-k}`; `ℝ×ℓ² ≅ ℓ² ≇ ℝ`, excluded | holds |
| 1.3 compact ⇒ Z-set | `K={0}⊂ℓ²`, `f:Q→ℓ²` | `−range f` compact, nowhere dense; `a_n→0` outside ⇒ `f+a_n` misses `K` | holds (Toruńczyk 1980 Sublemma) |
| 1.3 Z-embeddings | `A=∅`; `A=ℝ`, `f` constant; `M=∅`, `A≠∅` | empty map, range `∅` a Z-set; closed line near a point; no `f`, vacuous | holds |
| 1.3 unknotting | `A=B=∅`; `A={x}`, `B={y}` | `H=id`; small path ⇒ homeo moving `x` to `y` near `id` | holds; constant asked |
| 1.3 negligibility | `A=∅`; `A=span(e₀..eₙ)`; hyperplane | `Aᶜ=M`; infinite codim Z-set ⇒ `≅ℓ²`; hyperplane complement disconnected, not a Z-set | holds |
| 2.1 open embedding | `S¹×ℓ²`; `∅` | `≅(ℝ²∖0)×ℓ²` open in `ℝ²×ℓ²≅ℓ²`; `U=∅` | holds |
| 2.2 classification | `ℓ²∖0` vs `ℓ²`; `S¹×ℓ²` vs `ℓ²`; `ℝ` vs `ℝ²` | contractible ⇒ homeo; `π₁ ℤ` vs `0`, no hypothesis; finite-dim fails, excluded | holds |
| 3.1 factor | `X` = point, `S¹`, `ℚ`, Cantor set | `ℓ²`; `π₁=ℤ`, mfd `≇ℓ²`; `ℚ×{0}` closed not complete; product not locally connected | holds; hypotheses needed |
| 4.1 DAP | `ℓ²`, `f_n≡0`, unit balls; `ℝ`, length-1 intervals; `∅`; point | `g_n=e_n/2`, distance `1/√2`; ranges in `(−1,1)`, not discrete; vacuous true; ranges all `{p}` | definition separates |
| 4.1 cube form | `Q`-DAP ⇔ `I^k`-DAP | via `p_k:Q→I^k`, `s_k`, `ρ(s_k p_k x,x)≤2^{-k}`, Lebesgue number on `Q` | equivalence holds |
| 4.1 compact ⇒ Z-set | ANR with DAP, `f_n=f` | compact `K` meets finitely many members of a discrete family; one `g_n` misses `K` | holds |
| 4.2 char. of mfds | `∅`; point; `ℓ²_f` | both sides true; no chart, DAP fails; DAP true but not Polish, excluded | holds |
| 4.2 cell-like image | `ℝ×ℓ²→ℝ`; `ℓ²→`point | fibres `ℓ²` not compact, not cell-like; fibre `ℓ²` not compact, vacuous | holds |
| 4.3 char. of `ℓ²` | `ℓ²`, `ℝ`, `S¹×ℓ²`, `ℕ^ℕ`, `∅` | ✓/✓; AR, no DAP; DAP, not AR; DAP via depth `κ(x)`, not AR; not AR, `≇ℓ²` | iff holds |
| 4.3 Mathlib form | `X=∅` | retract hyp. fails at `Z=Unit` (no `C(Unit,∅)`) ⇒ forces nonempty | matches AR |
| 5.1 Anderson–Kadec | `ℕ→ℝ`; `ℝⁿ`; `ℓ^∞`; Banach route | `≅ℓ²`; excluded by `¬FiniteDimensional`; not Polish; `‖g−f‖<α/4+3α/4=α`, separation `≥α/4` | holds |
| 5.2 products | all `ℝ`; all `[0,1]`; one `ℝ`; all `ℕ`; Lemma | `s≅ℓ²`; `hnc` fails; `hnc` fails; not AR; coords `≤n₀` agree, rest differ `≤2^{-n₀-1}<αf(y)` | holds |
| 5.3 D–T | `ℝⁿ`, `S¹`, `ℤ^ℕ`, `S¹×ℝ^ℕ`, `ℚ` | loc. compact excluded; not ANR; `≅S¹×ℓ²`; not Polish | holds |
| 5.3 separated cubes | left-invariant `d`, `3δ`-separated `S` | `d(f(p)s,a)=d(s,f(p)⁻¹a)`; two points of `S` within `1.5δ` of one `δ/2`-centre are `<3δ` apart ⇒ finitely many fail | holds |
| 5.3 AR group | `ℝ^ℕ`; increasing homeos of `[0,1]` | `≅ℓ²`; `(1−t)f+tg` increasing, fixes `0,1` ⇒ convex AR, Polish, not loc. compact | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AbsoluteRetractsAndExtensors §1.2 | yes | yes, convex sets are ARs | |
| 1.1 | AbsoluteRetractsAndExtensors §3.1 | yes | yes, charted over an ANR ⇒ ANR | Lean form puts `H`, `M` in one universe |
| 1.1 | HilbertCubeAndZSets §§1.2, 4.1, 4.2 | yes | yes, regroupings, cap-set complements, `ℓ²≅s` | cap-set property of the two endface unions argued here |
| 1.2 | CellLikeMapsAndNearHomeomorphisms §§1.1–1.3 | yes | yes, complete form, dense range | |
| 1.3 | HilbertCubeAndZSets §§2.1, 2.2, 3.1, 4.1, 4.2 | yes | yes, local nature, products | |
| 1.3 | AbsoluteRetractsAndExtensors §§2.2, 2.3, 5.1; CellLike §§1.2, 1.3 | yes | yes | |
| 2.1, 2.2 | AlgebraicTopology §8.11 (main) | yes | yes, metric realization, ANR | |
| 2.1 | AbsoluteRetractsAndExtensors §3.3 | yes | yes, nerves | |
| 2.2 | HilbertCubeAndZSets §4.2 | yes | yes, `ℕ→ℓ²≅ℓ²` | |
| 3.1 | AbsoluteRetractsAndExtensors §§1.1, 1.3; CellLike §4.1 | yes | yes | |
| 4.1 | HilbertCubeAndZSets §§1.1, 2.2, 4.2; AbsoluteRetractsAndExtensors §2.1 | yes | yes, cube criterion item 3 | |
| 4.2 | CellLike §§1.1, 1.3, 4.1, 4.2; HilbertCubeAndZSets §2.2; AbsoluteRetractsAndExtensors §§2.2, 2.3, 3.3 | yes | yes | |
| 4.3, 5.3 | AbsoluteRetractsAndExtensors §§1.1, 1.2 | yes | yes | 5.3 also needs §2.4 (C03) |
| 5.1 | HilbertCubeAndZSets §4.2; AbsoluteRetractsAndExtensors §1.2 | yes | yes, Fréchet spaces are ARs | |
| 5.2 | AbsoluteRetractsAndExtensors §§1.3, 1.4 | yes | yes, countable products of ARs | |

- Source locators checked against the text: 31. Toruńczyk 1981: Prop. 2.1, Lemmas 2.2–2.3, Thm 3.1, Cor. 3.2, Lemmas 3.4–3.8, Thm 4.1, Rem. 4.2, Thm 5.1(a) and its Lemma, Appendix to §6 cases 1° and 3°, intro (i). Toruńczyk 1985: A1–A3, B1, B2, §C. Toruńczyk 1978: Prop. 5.1 proof, Thm 5.2. Toruńczyk 1980: §3 Sublemma. Toruńczyk 1974: Thms 3.2, 4.3, Cors 3.4, 4.4. Banakh–Repovš: Cor. 2.3(2), Lemmas 4.4, 4.5, 5.1.
- Library declarations opened at the pins: 7. Mathlib `PolishSpace`, `ChartedSpace`, `IsTopologicalGroup`, `LocallyConvexSpace`, `lp`, `LowerHemicontinuous.exists_continuous_selection` (`Topology/Semicontinuity/Michael.lean`); Tau Ceti `IsTopologicalGroup.metrizableSpace`. Mathlib's group completion (`Topology/Algebra/GroupCompletion.lean`) is for abelian groups only. No pinned statement of any target here was found.
- Cross-roadmap citations resolved: 15 table rows. The five sibling READMEs were read at this head, and AlgebraicTopology §8.11 on main.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`. No upward or cyclic edge. No other open pull request changes this roadmap, and nothing outside the five folders changes.
- Elaboration: `lake env lean` gives 22 `sorry` warnings and nothing else. A scratch `#check @` of all 24 declarations shows every binder in place. One-tactic probes (`infer_instance`, `simp`) close nothing, and every statable headline is stated.

Downstream use: characterisation of `ℓ²` (§4.3, the title result), 5 clauses: space → Mathlib; `≃ₜ L2` → Mathlib `Homeomorph`, `lp`; Polish → Mathlib `PolishSpace`; AR → AbsoluteRetractsAndExtensors §1.1; DAP → §4.1 (HilbertCubeAndZSets §1.1 `Q`, AbsoluteRetractsAndExtensors §2.1 covers, discrete families here, R01).

Downstream use: characterisation of `ℓ²`-manifolds (§4.2), 4 clauses: Polish → Mathlib; ANR → AbsoluteRetractsAndExtensors Conventions and AlgebraicTopology §8.11; `ChartedSpace L2` → Mathlib; DAP → §4.1.

Downstream use: Dobrowolski–Toruńczyk (§5.3), 6 clauses: `Group`, `IsTopologicalGroup`, `PolishSpace`, `LocallyCompactSpace` → Mathlib; ANR → AbsoluteRetractsAndExtensors §1.1; `ChartedSpace L2 G` → Mathlib. The Weil input of the route has no provider (R02).

Overlap check: read WhiteheadTorsionAndSCobordism, CantorSetAndCompactMetricSpaces (open and main), DiffeomorphismGroupsOfThreeManifolds, LocallyCompactGroupsAndGleasonYamabe and MetrizationTheorems. Birkhoff–Kakutani is shared with LocallyCompactGroupsAndGleasonYamabe §0.3, and discrete families with MetrizationTheorems §1.1; the owner of each is still to be settled (R01). WhiteheadTorsionAndSCobordism shares Q-manifold facts with HilbertCubeManifolds, not with this roadmap.

Source independence: 11 passages compared with 6 sources (Toruńczyk 1974, 1978, 1980, 1981, 1985; Banakh–Repovš). The longest shared run is 6 words, forced by the mathematics. The largest share is Toruńczyk 1981, about 14 of about 55 locators. Contents compared with Toruńczyk 1981 §§1–6: independent. Layers 1–3 have no counterpart there, §4.2 merges its §§2–4, and Layer 5 reorders §§5–6 and adds groups. Sakai's table of contents was not read.

Research link: Toruńczyk's characterisation (Layer 4) is how groups and homogeneous spaces are recognised as Hilbert manifolds: Dobrowolski–Toruńczyk 1981, Banakh–Zarichnyi 2008, Banakh–Repovš (Corollary 2.3). This rests on README §5.3 and on Banakh–Repovš §1, which I read.

Scope: mainstream mathematics — the headlines are stated in Toruńczyk, Fund. Math. 86 (1974), 111 (1981) and 125 (1985), whose venues were verified on the scanned title pages and running heads, and in Dobrowolski–Toruńczyk, Topology Appl. 12 (1981), verified by DOI. No cited author is the pull request's author.

## Not verifiable

- Anderson–Schori 1969 (Trans. AMS), Anderson–McCharen 1970 (Proc. AMS), Henderson–Schori 1970 (Bull. AMS): ams.org refused the fetch (HTTP 403), and the DOI landing page is JSTOR. The §1.2 attribution was checked only through Toruńczyk 1981, p. 251, which credits the near-homeomorphism of the projection to Anderson–Schori and to Schori.
- Cutler 1969 (Proc. AMS) and Henderson 1975 (Trans. AMS): hosted on ams.org, which refused the other AMS fetches; not attempted separately.
- Henderson 1970 (Topology 9), Henderson 1971 and Chapman 1971 (Gen. Top. Appl.), and Dobrowolski–Toruńczyk 1981 (Topology Appl.): Elsevier, paywalled according to the sources service. Dobrowolski–Toruńczyk was recorded as uncertified.
- Sakai 2020 (Springer), Bessaga–Pełczyński 1975 (PWN), Kadec 1967: no legal copy found or sought beyond the publisher. Every Sakai section number is unchecked.
- Anderson 1967 (Michigan Math. J.) and Banakh–Zarichnyi 2008: not fetched. Both are cited without a locator, or only for provenance.

## Source issues

- **Misprint** in Torunczyk1981 at §5 and the Appendix to §6, pp. 256–260: the product theorem is printed as Theorem 5.1, but the Remark after it, case 2° of the Appendix and a footnote call it 5.2 or 5.2(a); it should read 5.1 or 5.1(a); affects nothing.
- **Error** in Torunczyk1981 at Lemma 2.2, p. 251: the source says `π_K` is a near-homeomorphism for every Z-set `K`; it should require `K` to be a strong Z-set; affects a stated result (Proposition 2.1, Theorem 3.1); corrected in print at Toruńczyk 1985, Theorem B1 and §C.
- **Error** in Torunczyk1978 at Theorem 5.2(a), p. 105: the source says a complete ANR containing a Z-set whose complement is an `ℓ²`-manifold is an `ℓ²`-manifold; it should require a strong Z-set (Bowers–Walsh, Bestvina–Walsh examples); affects a stated result; corrected in print at Toruńczyk 1985, Theorem B1.

## For the human reviewers

- Sakai, *Topology of Infinite-Dimensional Manifolds* (Springer 2020), is cited in eight sections by section number and could not be read. Its table of contents was not set beside the layers. The order the README attributes to it (§2.2 factor theorem before §2.3 stability) differs from the order of the layers here.
