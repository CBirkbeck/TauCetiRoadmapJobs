# Review of DefectOfValuedFields (pull request #9165 at 973b775)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `8afd7be`. The change adds one supplier section at the end of Layer 4: §4.2, which says that a subfield separably closed in a henselian field is henselian, and that so is its closure, which is again separably closed. The statement, its three-step route and its three Checks were recomputed in every height, including the trivial valuation, a rank-two composite valuation and a case where the subfield is not dense. They hold, and they cover the use ResolutionInPositiveCharacteristicPartVI 5.4 makes of the section. Accepted with no findings. There is one small correction: an open pull request inserts a section at the same place in this README, and the description gives no order for the two. There are four format notes, two of them carried over on untouched text. Nothing is left for a human to decide.

## C01 — The description does not say that the open pull request of ResolutionInPositiveCharacteristicPartVII inserts DefectOfValuedFields §4.3 at the same place, or which of the two merges first

Pull request #9143 inserts `### 4.3 Krasner's lemma in closed-subfield form` directly after the last Check of §4.1, which is where this pull request inserts §4.2. The two heads conflict in this README. That §4.3 is numbered on the assumption that §4.2 is already there. Its README also cites ResolutionInPositiveCharacteristicPartVI §§7.1 and 10.4, which this pull request adds, so it can only merge after this one.

The description gives no order for this folder, and its generated merge-order paragraph even lists #9143 among the pull requests "which must merge first" (because of DerivedDeRhamCohomology §0.27). A sentence in the prose would settle it: "The open pull request of ResolutionInPositiveCharacteristicPartVII adds DefectOfValuedFields §4.3 at the same place; it merges after this one and is rebased on it."

## N01 — The route of §4.2 attributes continuity of roots to §4.1, which only cites it

Line 843 reads "(continuity of roots, §4.1)". This roadmap's §4.1 has no statement of continuity of roots. It only refers to "LocalFieldsRamificationPartII §4.1, stated for every valued field" inside the route of its fourth bullet. The third step of §4.2 also uses that section's uniqueness clause: above `kras(f)` the root is unique and `g` is separable. Writing "(continuity of roots, LocalFieldsRamificationPartII §4.1)" would send the reader straight to the statement. The *Needs:* line already cites it.

## N02 — In the first Check of §4.2 the bar denotes two different closures

Line 851 writes `ℚ̄` for the algebraic closure of `ℚ`, and the same line goes on to `K̄ = ℚ_p` for the topological closure in `M`. The Conventions write the algebraic closure as `Kᵃ`. `ℚ_p ∩ ℚᵃ` would avoid the clash, or the gloss "the algebraic elements of `ℚ_p`" alone would do.

## N03 — Untouched text: the Checks moved into §5.6 keep references written for their old place

This note is carried from the previous review. Under "Checks for §3.3." (line 1087), "the second assertion of the second bullet" (line 1088) can be read as referring to a bullet of §5.6. "§5.6, Checks" (lines 1091 and 1100) points at the section these Checks now stand in. "Of §3.3's second bullet" and "the second Check of this section" would be unambiguous. This is for a separate pull request.

## N04 — Untouched text: both Checks of §1.5 have residual defect `1`, so they also pass for the wrong formula `d(W/V) = d(W′/V′)`

This note is carried from the previous review. The Checks of §1.5 (lines 384–386) cannot tell the product formula from `d = d′`. Here is a Check that can. Let `k = 𝔽_p(t, sᵖ)ʰ` with the `t`-adic valuation, `K = k((π))` with the composite valuation, and `L = K(s)`. Then `e′ = 1`, `f′ = p` and `d′ = 1`, while `ē = f̄ = 1` and `d̄ = p`, so `d = p = 1·p`. This is for a separate pull request.

## Previous findings

The previous review of this folder read the other open pull request that changes it (at `dc779b7`). It had no findings and no small corrections. Of its three format notes:

- N01 concerns the hedge in §4.3. That section belongs to the other pull request and is not at this head, so the note does not apply here.
- N02 is not repaired. Lines 1087–1100 are untouched by this change, so the note is carried as N03.
- N03 is not repaired. Lines 384–386 are untouched, so the note is carried as N04.

## Verified sound

| Statement | Instances tried | README side | Computed side | Result | Change |
|---|---|---|---|---|---|
| §4.2, `K` henselian | `M = ℚ_p`, `K = ℚʰ`; `M = ℚ_p((t))` composite (rank 2), `K = ℚʰ`; trivial `W` | `K` with the restricted valuation is henselian | `ℚʰ` henselian (p-adic); constants algebraic over `ℚ` in `ℚ_p((t))` lie in `ℚʰ`; trivial valuation henselian | holds | none |
| §4.2 route, step 1 | `f` monic over `O_K`, simple residue root `ā` | simple root in `M` is separable over `K` | `f′(a)` a unit, so `a` is a simple root; minpoly irreducible with a simple root, hence separable; `a ∈ O_M ∩ K = O_K` | holds | none |
| §4.2, `K̄` henselian | `M = ℚ_p`, `K = ℚʰ`; `M = ℚ_p((t))` composite, `K = ℚʰ` | closure henselian | `K̄ = ℚ_p`; topology is `t`-adic, constants discrete, `K̄ = K = ℚʰ` | holds | none |
| §4.2 route, step 2 | `f = (X − a)h`, `g` over `O_K` close to `f` | roots `b_g ∈ K` converge to `a` | `h(b_g) ≡ h(a) = f′(a)` unit, so `v(b_g − a) = v(f(b_g) − g(b_g)) ≥ v(f − g)`, cofinal | holds | none |
| §4.2, `K̄` separably closed | `M = ℚ_p((t))` (`t`-adic), `K = ℚ(t)ᵃ ∩ M` | `K̄` separably closed in `M` | constant terms of elements of `K` are roots of `P(0, X) ≠ 0`, so `K̄ ∩ ℚ_p = ℚʰ`: a non-dense case | holds | none |
| §4.2 route, step 3 | `x` of degree `n` over `K̄`; `g` over `K` of degree `n` | Krasner, then the degrees give `β ∈ K̄(x)` | `K̄(x) ⊆ K̄(β)`, `[K̄(β) : K̄] ≤ n = [K̄(x) : K̄]`, so they are equal; `β ∈ M` separable over `K`, so `β ∈ K` | holds | none |
| Continuity-of-roots input | LocalFieldsRamificationPartII §4.1, `kras(f) < ε ≤ ε_{f,g}` | `g` separable, root `β` close to `x` | unique root within `ε`, `g` separable; `v(β − x) ≥ ε > kras(f) ≥ v(x − x′)`, as Krasner needs | holds | N01 (pointer) |
| Converse of §4.1, fourth bullet | `M = K̂`: `ℚ ⊂ ℚ_p` and `ℚʰ ⊂ ℚ_p` | separably closed in `K̂` implies henselian | `ℚ`: `√10 ∈ ℚ_3 ∖ ℚ`, not henselian; `ℚʰ`: separably closed and henselian | holds | none |
| First Check | `K = ℚ_p ∩ ℚᵃ` | `K` henselian, `K̄ = ℚ_p` | `K = ℚʰ`; algebraic over `K` implies algebraic over `ℚ`; `ℚ ⊆ K` is dense | holds | N02 (notation) |
| Second Check | `p = 3, 5`; `p = 2` | `1 + p²` is a `p`-adic square and not a rational one | `10 ≡ 1 mod 3`, `9 < 10 < 16`; `26`, `25 < 26 < 36`; `p = 2`: `5 ≢ 1 mod 8`, which is why `p` is odd | holds | none |
| Third Check | `ℚ((t))` composite with 3-adic, `a = 7` | complete, not henselian | `t`-adic topology, complete; `X² − 7` has residue root `1` and no root; `K = M` breaks the statement | holds | none |
| Consumer: ResolutionInPositiveCharacteristicPartVI 5.4, step 2 | `M` complete of height one, `K` the relative algebraic closure of `H` | `K̄` contains every element of `M` separable over `K̄` | height one and complete gives henselian; relatively algebraically closed gives separably closed; third assertion of §4.2 | covered | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | LocalFieldsRamificationPartII §4.1 | yes, on main (`### 4.1 Krasner's lemma, continuity of roots and decompletion`) | yes: continuity of roots over any valued field in both directions, with uniqueness and separability of `g` above `kras(f)` | used by steps 2 and 3 of the route |

Downstream use: ResolutionInPositiveCharacteristicPartVI 5.4, step 2, 4 clauses. `M` henselian → §4.2's hypothesis, through its "complete of height one" instance. `K` separably closed in `M` → §4.2's hypothesis, through the relatively algebraically closed instance (Mathlib `algebraicClosure`). The closure `K̄` → §4.2, the closure for the valuation topology. `K̄` separably closed in `M` → the third assertion of §4.2.

- The change: 29 inserted lines, in `README.md` only. The merge base and the head agree outside lines 830–858, and main has not changed the folder since the merge base. §4.2 is the last unit of Layer 4, before its Examples, a heading like §4.1, with the next free id. The README's older mentions of "4.2" (lines 926, 974, 1308) all follow a source key. The section has no record line, no gap, no HTML comment and no hidden text, and the change adds no list line. No Layer 4 section has a signature in `Suggested.lean`, so no declaration is owed.
- Lean: a probe of §4.2 elaborates against the pin as the README states it. It uses `ValuationSubring M` with `HenselianLocalRing`, a `Subfield` closed under separable elements, and the closure for `Valued.mk' W.valuation`. `Suggested.lean` is unchanged and elaborates with 15 `sorry` warnings and no other message.
- Library declarations opened: Mathlib `HenselianLocalRing` (Mathlib/RingTheory/Henselian.lean), where a simple residue root of a monic polynomial lifts, the criterion step 1 uses. Tau Ceti `RingTheory/Henselian/` and `RingTheory/Valuation/Henselian.lean` hold no passage of henselianity to relatively separably closed subfields.
- Sources: K10a, proof of Lemma 4.13 (arXiv version, p. 38; K10a line 1508), uses the first assertion of §4.2, and KN Lemma 2.4 (KN line 241) gives the direction of §4.1. §4.2 cites neither: it derives its statement in its route, from §4.1 and LocalFieldsRamificationPartII §4.1.
- Seeded sample: only 4.2 falls in the change. It carries no locator, and the README flags no locator as unverified.
- Automatic checks: the worker's run passed every check. My runs: the dependency check gave `depcheck: 150 roadmaps, 775 edges, 0 problem(s)`, with no UPWARD or CYCLE line. The section check gave `sections: 0 finding(s) against 8afd7be9a1db`. In the full gate run on this folder alone, the supplier-gap check gave `gaps=0` and every other check 0, except `outside-folder`. That check lists the three files of ResolutionInPositiveCharacteristicPartVI, the new roadmap folder this pull request adds, so it is no finding. The other folders this pull request changes are its named supplier additions.
- Filed text: none found.

Overlap check: read LocalFieldsRamificationPartII on main (§§1.3, 4.1) and at its open revision (whose new §4.6 gives the separable closedness of a henselian height-one `K` in `K̂`, the direction of §4.1's fourth bullet). Also read LocalUniformization and AxKochenErshov on main, GaloisCharacterizationOfPadicallyClosedFields §1.1 (relative closures of `p`-henselian fields, extending uniquely to `F̃′ ∩ F(p)`), and PadicallyClosedFields Layer 2 (an iff for `p`-valued fields of equal `p`-rank). None states that a relatively separably closed subfield of a henselian field, or its closure, is henselian, so §4.2 is owned here. The other open pull request that changes this folder is the subject of C01.

Source independence: changed passages only. Four passages of §4.2 (statement, route, *Needs:* line, Checks) were compared with K10a (proof of Lemma 4.13), KN Lemma 2.4, the docstring of Mathlib's `Henselian.lean` and LocalFieldsRamificationPartII §4.1. Nothing is shared beyond words the mathematics forces. Largest share: K10a, 75 of 328 source-key mentions. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 2 and 8 (defectless fields, stability, inertial generation) are the valuation-theoretic input of Knaf–Kuhlmann's local uniformization (2005, 2009). Layers 5 and 7 classify prime-degree defect extensions for deeply ramified fields (Kuhlmann–Rzepka 2023). §4.2's first assertion is a step of K10a's proof of Lemma 4.13. This rests on the README's summary, KR23's abstract and K10a.

Scope: mainstream mathematics — Kuhlmann's refereed papers carry the headline targets: K10a, Illinois J. Math. 54 (2010), verified on Project Euclid; KR23, Trans. Amer. Math. Soc. 376 (2023), verified on the AMS listing. The added §4.2's first assertion is used in K10a (proof of Lemma 4.13), and its route derives the rest from §4.1.

## Filed text

Filed text: none found.

## Not verifiable

- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81 and KV14 are settled as uncertified, and no text of them is held. None is cited in the changed passage.
- The description's sentences about the other six roadmap folders were not checked here. Each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
