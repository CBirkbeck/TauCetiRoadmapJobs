# Review of InvariantDescriptiveSetTheory (pull request #6757 at 1036491)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of an unchanged folder (0 lines since the previous review of the same head), and this round read the pull request's title and description against the head; they describe it correctly, with one locator listed that the README does not carry. The previous review had no findings; its three small corrections and four format notes are not repaired and are written again, so there are four small corrections and four format notes, none blocking. The locators into Kechris's book and the Kechris–Tucker-Drob notes remain unchecked against the texts, which is left to the human reviewers.

## C01 — The References table gives Becker–Kechris p. 3 for Burgess's theorem of §1.5, but that page states only the orbit form of §4.1

A reader who opens BK at p. 3 for the theorem of §1.5 finds a statement about Polish `G`-spaces only (at most `ℵ₁` orbits or perfectly many, credited to Burgess); nothing there concerns an arbitrary analytic equivalence relation. The row "§1.5 Burgess's theorem | Burgess (1978), as stated in BK p. 3" (References table) therefore points at a page without the general statement; the row "§4.1 orbit count | BK p. 3" is the right use of it.

The smallest change: in the §1.5 row cite Burgess (1978) alone, marked as not checked like the other such locators. The theorem is unaffected: §1.5 proves it by the route of Layer 1.

## C02 — The first Example of Layer 1 says the three alternatives are realized, and its examples realize two

"Equality on Cantor space, `E₀`, and `burgessExample` realize the three alternatives of the trichotomy with antichain, antichain, and exactly `ℵ₁` classes" (Layer 1, Examples): the antichain alternative is covered twice, the `ℵ₁` alternative once, and none of the three has countably many classes. Either say "two of the three alternatives", or add a relation with countably many classes (equality on `ℕ`, or `⊤` on a nonempty Polish space, as in the Check of §1.5).

## C03 — §5.6 never asks for continuity of the translation action of `c₀`, which §5.5 needs before it applies

§5.5 is a theorem about Polish `G`-spaces, which by the Conventions carry `ContinuousSMul`. §5.6 asks for separability of `c₀` and for turbulence and then deduces `not_isClassifiable_cZero` from §5.5; continuity of `(g, x) ↦ g + x` from `c₀ × ℝ^ℕ` (sup norm on the first factor, product topology on the second) is not listed. At the pins `PolishSpace (Multiplicative CZero)` and `ContinuousSMul (Multiplicative CZero) (ℕ → ℝ)` both fail to synthesize, so the one-line deduction does not elaborate as it stands. The statement of `not_isClassifiable_cZero` is unaffected.

The smallest change: add to §5.6 "prove that the action is continuous (sup-norm convergence implies coordinatewise convergence)", next to the separability target.

## C04 — The description lists a locator, CBER p. 133, that the README does not cite

Under "Locators checked against the sources" the description has "Proposition 3.12; pp. 18–19 (including the citation of CDST 18.10 for Lusin–Novikov), p. 63 and p. 133". The README at this head cites CBER pp. 18, 18–19, 63 and 75 and no p. 133, so a reader cannot tell which statement that page was checked for. If it is the page on which CBER defers the disjoint markers to Conley–Miller (§2.3 says so without a page), add the page there; otherwise drop "and p. 133" from the description. Every other sentence of the title and description was compared with the head and holds (the values are under the table below).

## N01 — Several Tau Ceti declarations are written without their namespace

In steps 2 and 4 and the *Needs:* line of §5.4, `scottHeight_le_selfStabilizationOrdinal_add_omega0`, `nonempty_equiv_of_bfEquiv_of_scottHeight_le` and `measurableSet_setOf_bfEquiv` appear bare, while the supplier contracts write them as `TauCeti.…` and `TauCeti.RelationalConfiguration.…`. A bare backticked name reads as a declaration of this roadmap, which `Suggested.lean` does not have. Write the qualified names, as the Check of §5.4 already does for the second.

## N02 — The README records the state of the work in several places

"marked *unverified*" (Conventions and nine locators), "`Suggested.lean` proves the coding, the reduction and the last step; …" (§2.4) and "This step is proved in `Suggested.lean`" (§5.5) describe the state of checking and of the Lean file, not the mathematics. A locator that was not opened can simply be given; what the Lean file proves is said in its own docstring.

## N03 — About twenty helper declarations of `Suggested.lean` have no docstring

`IsLarge.mono`, `IsLarge.nonempty`, `not_isLarge_iUnion_nat`, `not_isLarge_union`, the `FreeTwo.height_*` and `FreeTwo.kerPart_*` lemmas, `FreeTwo.measurable_code`, `FreeTwo.code_a_inv` and `FreeTwo.code_mul_zpow` carry none. One line each would do.

## N04 — Layers 2 to 5 of the Lean file are stated in `Type`, Layer 1 in `Type u`, and the README does not say so

`IsCBER`, `IsUniversalCBER`, `IsHyperfinite` and the Layer 4–5 statements take `W P G : Type`. Nothing is lost mathematically, but the Conventions could say that the Lean statements of Layers 2–5 are in universe `0`.

## Questions for the author

- §5.3 uses "The turbulent points are comeagre (KTD, Remark 2.12)" with the definition of §5.2, where an action is turbulent when every orbit is meagre and some dense orbit is turbulent. Does Remark 2.12 state comeagreness for exactly this definition, or for one that already asks for a comeagre set of turbulent points? I could not read the notes. If the remark assumes more, §5.3 needs the lemma as a target.
- §4.2 says the converse of Effros's theorem "would also give" the Polishness of `G ⧸ H` for a closed subgroup `H`. Is it Sierpiński's theorem, not the converse, that gives the quotient? Not checked either way.

## Previous findings

- none: the previous review, of this same head, had no finding (R). Its small corrections C01–C03 and format notes N01–N04 are not repaired (the folder is unchanged) and are written again above under the same numbers.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.4 `F₂` coding, as the description states it ("the marker at `-1` forces any translation between codes into `H`") | `g = a`, `π g = 1`; general `g`; `g ∈ H` | `(g•q)(w) = q(g⁻¹w)` is `true` on height `π g − 1`, `false` below; a code is `true` on height `−1`, `false` below `−1`; so `π g − 1 = −1`; for `g = a`, `a•q` is `false` on height `−1`, not a code | sound; description agrees with §2.4 | none |
| Description, "Admitted: the 25 remaining `sorry` targets" with its breakdown | declarations of `Suggested.lean` whose body is `sorry`, counted by name | 25: constituent 1, fusion 1, `ℵ₁` count 1, `bijective_lift_kerGen` 1, embedding into `E₀` 1, other Layers 2–5 theorems 20; elaboration gives 25 warnings, all `sorry` | agrees | none |
| Description, "Proved in Lean" list | each named declaration looked up | `burgess`, `burgess_trichotomy`, `burgess_orbitRel`, `not_isClassifiable_of_isTurbulent`, `isUniversalCBER_shiftRel_freeGroup_two`, `FreeTwo.borelReducible_shiftRel_H`, `analyticSet_graph_burgessExample`, `not_hasCantorAntichainOn_burgessExample`, `exists_isLarge_split`: no `sorry` in body | agrees | none |
| Description, "all 26 sections", "six layers", pins | headings and manifest counted | 26 numbered `###` sections; Layers 0–5; Lean `v4.37.0-rc1`, Mathlib `9a422c5b43`, Tau Ceti `f98bd9c3c2` | agrees | none |
| Description, "the three [edges] to HigherRecursionTheory §8.3 (from §§0.2, 4.2 and 5.4)" | every `*Needs:*` line read | §8.3 on the *Needs:* lines of §0.2, §4.2 and §5.4 only | agrees | none |
| Description, CBER locators checked | each listed locator searched in the README | all present except p. 133 (README: pp. 18, 18–19, 63, 75) | one stray locator | C04 |

The rows for the roadmap's own statements stand as in the previous review, of `1036491`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2, §4.2, §5.4 (description: "Depends on") | HigherRecursionTheory §8.3 | yes, at its open head (a new roadmap, not on main) | yes | "an analytic subset of a Polish space has the Baire property, and hence so does a coanalytic one" |
| §0.2 (description: "which is on `main`") | VonNeumannAlgebras V4.0.Decomposition | yes, on main | yes | Lusin–Novikov with its countable-partial-map enumeration |

- Title and description: 6 layer paragraphs, the out-of-scope list (5 items), the proof-status list (10 items) and the validation list read against the README, the Lean file and the manifest; one discrepancy (C04). The description says the pull request adds the roadmap, names its one supplier not on main and the merge order; nothing a reader must know is unstated.
- Cross-roadmap citations re-resolved this round: HigherRecursionTheory §8.3 (open head), VonNeumannAlgebras V4.0.Decomposition, ClassicalErgodicTheory §0.4, NoncompactQuantumSymmetry §M1.BorelRealization, CountableStructureSpacesPartII §6.1 (main): all found. The other rows stand as in the previous review.
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: succeeds; 25 warnings, all `declaration uses sorry`; no `set_option`, no sorried `def`.
- Changes outside the folder: none.
- Venues verified for the scope line on the publishers' pages: AMS journal page (Burgess 1978), Cambridge Core (Kechris's book; the Kechris–Tucker-Drob chapter in *Appalachian Set Theory 2006–2012*), AMS bookstore (Hjorth 2000); Becker–Kechris read on arXiv in the previous round.

Overlap check: read BorelEquivalenceRelations, CountableStructureSpacesPartII, GlimmEffros (and CountableStructureSpaces, HigherRecursionTheory); nothing shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; none changed, so 0 passages compared this round (previous round: 8 passages with 2 sources, none shared); largest share CBER, 34 of 68 locators; contents not compared with CBER, whose text could not be read.

Research link: Layers 1–5 state Burgess (1978), Feldman–Moore (1977), Dougherty–Jackson–Kechris (1994), Becker–Kechris (1993) and Hjorth's turbulence theorem (2000), the standard obstructions used in current work on Borel reducibility and classification problems; rests on the README's references, with BK93 and Tserunyan10 read.

Scope: mainstream mathematics — descriptive set theory: Burgess, Proc. AMS 69 (1978); Becker–Kechris, Bull. AMS 28 (1993); Kechris, CBER, Cambridge UP 2024; Kechris–Tucker-Drob, Appalachian Set Theory, Cambridge UP 2012; Hjorth, AMS 2000. Venues read on publishers' pages; no source is the pull request author's.

## Not verifiable

- CBER (Kechris, *The theory of countable Borel equivalence relations*): every locator (pp. 18–19, 63, 75; 3.3, 3.4, 3.10, 3.12, 3.15, 3.16, 6.7–6.10, 8.1–8.4, 8.23, 8.31, 8.32). Not fetched this round; the previous round found no legal copy.
- KTD (Kechris–Tucker-Drob notes): every locator (2.5–2.19, pp. 11–17). The public copy is on a workshop organiser's page, a third party's.
- CDST 8.19, 8G, 18.10; DJK 1.8, 5.1, 5.2; JKL 1.3; Burgess (1978); Effros (1965): paywalled or not fetched. DJK 7.1 is confirmed only as cited by Tserunyan.

Automatic checks set aside as false positives: the TeX scan flagged `y_{i-1}` in §3.3, which stands inside a code span that runs over a line break, so it is already in code font.

## Source issues

- none

## For the human reviewers

- Not tested: CBER has the largest share of the locators (34 of 68) and KTD the next (16); neither text nor its table of contents could be read legally, so wording and arrangement were not compared with them.
- Licence: the README cites CBER by its 2024 pre-publication version and KTD by lecture notes of 2011; both are published by Cambridge University Press (KTD as a chapter of *Appalachian Set Theory 2006–2012*). Whether to cite the published numbering is yours to decide.
- Licence: `Tserunyan10` is a one-page unpublished note on its author's page (References, last-but-one entry); §3.3 follows its argument, with DJK Theorem 7.1 as the published source of the statement.
- Merge order: the roadmap consumes HigherRecursionTheory §8.3, which is an open pull request by the same author and not on main; the description says this pull request merges after it.
