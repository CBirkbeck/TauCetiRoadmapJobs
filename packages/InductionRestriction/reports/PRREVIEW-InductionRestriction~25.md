# Review of InductionRestriction (pull request #6847 at 277de91)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** needs changes

**Summary.** An incremental re-review: this folder has not changed since `8acedea` (the two commits since then change only FiniteGroupDoubleSubcategories), so the one finding of the previous review stands as it was: §7.9 and §7.10 still ask for maps, comparisons and transports without saying between what or with what property (P2). The identities stated in §§7.9–7.10 remain correct on the instances recomputed. There are six small corrections (five carried over, one new about the pull request's description, which the two new commits made wrong) and four format notes, none blocking; nothing is left for a human to decide.

## R01 (P2) — §7.9 and §7.10 ask for maps, comparisons and transports that are never specified

An implementer cannot tell what to build, and nobody can later say that the item is complete: the sentences name no source, no target and no property. In §7.9 (line 1427): "Construct the projection, restriction and induction maps", "Compare α=1 with ordinary invariant-line Clifford/Frobenius theory" and "normalize and transport cohomologous cocycles and their characters". In §7.10 (line 1434): "Construct representative-independent maps and compare conjugation and cocycle gauges". The precise statements around them (the idempotent, its centrality, the dimension, the sum of squares, the two trace values) need none of these sentences, and Lemma 3.9 and Lemma 5.8 of the cited paper state none of them, so each must stand on its own words.

The smallest change is to state each one or to cut it. Statements that are true and that I computed: the projection is `x ↦ x e_ρ` from `k^α[F]` onto the block `k^α[F] e_ρ`, an algebra map because `e_ρ` is central; for α = 1 the character ρ is an ordinary `F`-invariant linear character of `E` and the identity is the one for ordinary characters (Lemma 3.9 of the paper); for `α'(g, h) = α(g, h) c(g) c(h) c(gh)⁻¹` with `c(1) = 1`, the map `u'_g ↦ c(g) u_g` is an algebra isomorphism `k^α'[F] → k^α[F]`, the transported character is `ρ'(u'_e) = c(e) ρ(u_e)`, it is invariant exactly when ρ is, and `e_ρ'` maps to `e_ρ`; the trace of §7.10 does not depend on the coset representatives `t`, since `u_{te} e_ρ` is a scalar multiple of `u_t e_ρ`. The "restriction and induction maps" I could not identify: say between which module categories or character spaces they go, or drop the words.

## C01 — §7.9 and §7.10 stand under "Downstream consumers", outside Layer 7

Layer 7 ends with its Examples and Dependencies before `## Worked examples` (line 1360); `## Downstream consumers` opens at line 1406, and the two new `###` sections follow its list (lines 1421 and 1432). As headings they are subsections of the consumers' list, not units of the layer whose number they carry. Move both, unchanged, to the end of Layer 7's units: after the Checks of §7.8 and before the layer's `### Examples`.

## C02 — The bookkeeping lists do not match the two new sections

(a) The sentence "The invariant scalar-block refinements in §§7.9–7.10 feed finite-group double subcategory dimensions and Gauss sums" (line 1590) is about a consumer but stands at the end of `### From Tau Ceti` in the supplier contracts and names no roadmap; it belongs in `## Downstream consumers` as "FiniteGroupDoubleSubcategories uses §§7.9–7.10" (its §0.3 and §3.3 cite them). (b) §7.9 needs SemisimpleAlgebras §§1.1–1.3 and 2.1–2.4, but the supplier contracts have no entry for that roadmap and Layer 7's Dependencies do not mention it. (c) The opening of Layer 7 and its Dependencies describe §§7.1–7.8 only. (d) "Scope and ownership" lists the targets and ends at §§7.6–7.8. A sentence at the end of each list repairs it.

## C03 — The source is cited by labels of its TeX file, which a reader of the paper cannot find

§7.9 cites "§§3.3 and 5.3 (original TeX labels `FR`, `lem-KE`)", §7.10 "§4.2 and §6.2, original `prop:gauss sum` and its twisted counterpart", and the References entry (line 1619) repeats the labels. The sections are right, but the labels are printed nowhere in the paper. In arXiv version 2 the statements are Lemma 3.9 (ordinary case), Lemma 5.8 (the α-projective case, the sum-of-squares identity of §7.9), and Propositions 4.8 and 6.8 (the Gauss sums, whose proofs use the induced-character values of §7.10). Cite those numbers.

## C04 — The needs line of §7.9 lists §7.4 and §§7.7–7.8, which neither its statement nor its route uses

An implementer would wait for the crossed-product equivalence and its restriction–induction comparisons before starting. §§7.7–7.8 are about ordinary representations of an inertia group and modules over a crossed product on `End_N(V)`; §7.9 is about modules over the twisted group algebra of `F` itself, and its route (the idempotent `e_ρ`, the coset basis of `k^α[F] e_ρ`, Wedderburn for the block) uses the algebra of §7.3 and the factor sets of §7.2 only. Reduce the list (line 1430) to §§7.2–7.3, or say in a clause what is taken from the others.

## C05 — "Characteristic zero" in §7.9 is more than the statements use

Every step uses only that `|F|` is invertible in `k`: the averaging that makes `k^α[F]` semisimple divides by `|F|`, and `e_ρ` divides by `|E|`. Over an algebraic closure of `𝔽₃` with `F = C₂`, `E = 1`, α = 1, the algebra is `k × k` and the sum of squares is `1 + 1 = 2 = [F:E]`. "`k` algebraically closed with `|F|` invertible in `k`" would do, with characteristic zero named as the case the cited paper treats.

## C06 — The pull request's description no longer describes FiniteGroupDoubleSubcategories as it is at this head

Two sentences were made wrong by the two commits after `8acedea`, which add a Layer 6, "ordinary central series and nilpotence" (§§6.1–6.4), to that roadmap. "FiniteGroupDoubleSubcategories has 22 targets" (and "24 targets" in the validation paragraph, counting the two of this folder): the head has 26 numbered sections there, 28 with §§7.9–7.10. "The roadmap does not … include the source's central-series formulas": Layer 6 states the upper and lower central series and the exact nilpotency class. Write the counts of this head and replace the last clause by a sentence naming Layer 6. The sentences about this folder (two targets added, the 55 existing section ids kept) hold: 22 insertions, no deletion, no heading removed.

## N01 — The new sections use another notation than §7.3 and another layout than the file

§7.3 writes the twisted group algebra `k_α[G]` with basis `e_g`; §§7.9–7.10 write `k^α[F]` with units `u_f` and use `e` for the idempotent `e_ρ`. The formulas are outside code spans and the paragraphs are single lines of up to 673 characters in a file wrapped at 100.

## N02 — Two needs lines name Mathlib material in words only

"Mathlib finite-dimensional split algebras and subgroup cosets" (§7.9) and "Mathlib finite direct sums, traces and scalar multiplication" (§7.10) give a reader nothing to open. Presumably `IsSemisimpleRing.exists_algEquiv_pi_matrix_of_isAlgClosed`, `LinearMap.trace`, the quotient `F ⧸ E`, and Tau Ceti's `TauCeti.twistedMonoidAlgebra`, `TauCeti.TwistedMonoidAlgebra.basis` and `TauCeti.TwistedMonoidAlgebra.of_mul_of` are meant; name them.

## N03 — A Check would pin the invariance condition of §7.9

`F = C₂ × C₂ = ⟨a, b⟩` with the nontrivial class (`u_b u_a = −u_a u_b`), `E = ⟨a⟩`, `ρ(u_a) = 1`: the function `e ↦ ρ(u_e)` is invariant since `F` is abelian, yet `ρ(u_b u_a u_b⁻¹) = −1`; `e_ρ = (1 + u_a)/2` is not central, and the sum of squares is `0`, not `[F:E] = 2`.

## N04 — Untouched text: `cliffordObstruction_eq_native` in `Suggested.lean` carries a `letI` in its statement and draws two linter warnings

The statement (line 313) introduces `Nontrivial V` by `letI` inside the theorem's type, so a user of the theorem meets a `let`-bound instance in the conclusion; an instance binder `[Nontrivial V]` would state the same thing plainly. The `letI` that opens the proof (line 316) draws the style warning that `let` is preferred, and the bound variable `c` (line 315) is reported as unused. The pull request does not change this file; this is for a separate pull request.

## Previous findings

- R01 — not repaired: line 1427 still reads "Construct the projection, restriction and induction maps" and line 1434 "Construct representative-independent maps and compare conjugation and cocycle gauges"; written again above as R01.
- C01–C05, N01–N04 of the previous report — not repaired (the folder has no changed line); written again above under the same numbers, N04 extended to the `letI` in the statement.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.9, `e_ρ` idempotent and the sum of squares (touched by R01) | `C₄ = ⟨g⟩ ⊃ C₂`, α = 1, `ρ(g²) = −1` | `e_ρ = (1 − g²)/2`, `e_ρ² = (2 − 2g²)/4 = e_ρ`; block dimension 2; characters `g ↦ ±i`: `1 + 1 = 2 = [F:E]` | true | none |
| §7.10, trace of `u_a` on the block (touched by R01) | same; `a = g²`, `a = g` | `−1 − 1 = −2 = 2·ρ(g²)`; `i + (−i) = 0` | true | none |
| R01, gauge transport `u'_g ↦ c(g) u_g` | `α' = α · c(g) c(h) c(gh)⁻¹` | left `c(g) c(h) α(g, h) u_{gh}`; right `α'(g, h) c(gh) u_{gh} = α(g, h) c(g) c(h) u_{gh}` | equal | R01 |
| §7.9 without characteristic zero (C05) | `F = C₂`, `E = 1` over `𝔽̄₃` | `k × k`, `1 + 1 = 2 = [F:E]` | holds | C05 |
| §2.1.1 and §§7.2–7.4, cited by the consumer's new §6.1 | headings at this head | §2.1.1 at line 382; §§7.2–7.4 in Layer 7 (from line 980) | present | none |

The rows for the other statements stand as in the previous review, of `8acedea`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | SemisimpleAlgebras §§1.1–1.3 | yes, on `main` (`3b82798`) | yes: Schur, isotypic components, simple modules as minimal left ideals | |
| §7.9 | SemisimpleAlgebras §§2.1–2.4 | yes, on `main` (`3b82798`) | yes: split Wedderburn form, block dictionary, dimension count | not listed in the supplier contracts (C02) |

- Change since `8acedea`: none in this folder; the two later commits change `TauCetiRoadmap/FiniteGroupDoubleSubcategories/README.md` only (47 insertions, 2 deletions), which the pull request owns. No change outside the pull request's own folders.
- Source locators: none new; the four of the previous review (Lemmas 3.9 and 5.8, Propositions 4.8 and 6.8 of `NaiduNikshychWitherspoon2009`) stand. The seeded sample falls in no changed passage.
- Cross-roadmap citations resolved again: 2 (table above); the consumer's citations of this roadmap at this head (§§2.1.1, 7.2–7.4, 7.9–7.10) all resolve.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: exit 0; 13 `sorry` warnings and the two linter warnings of N04. The file is unchanged by the pull request.
- Automatic checks: the two that flagged something (the `letI` in a statement, the two build warnings) are real and are N04; the note on `import Mathlib` is not a remark.
- The head merges with `main` without conflict; the three other open pull requests that change this roadmap are reported to merge cleanly with this one.
- Pull request text read against this head: C06.

Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII, FiniteGroupInvariants, CharacterTheory; nothing shared.

Source independence: changed passages only; no passage changed since `8acedea`, so the previous comparison stands (5 passages compared with 1 source, none shared; largest share `NaiduNikshychWitherspoon2009`, 2 of the 2 source lines the pull request adds); the arrangement was not compared, since no layer is added, removed or reordered.

Research link: The roadmap is the induction, Mackey and Clifford theory of Serre, Isaacs and Curtis–Reiner; the new sections are Lemma 5.8 of Naidu–Nikshych–Witherspoon (2009), used there to compute dimensions and Gauss sums of fusion subcategories of twisted quantum doubles. Rests on the README's references and the paper as read.

Scope: mainstream mathematics — the added statements are Lemmas 3.9 and 5.8 and the character computation of Proposition 4.8 of Naidu–Nikshych–Witherspoon, Int. Math. Res. Not. 2009, no. 22, 4183–4219 (journal reference read on the arXiv listing of 0810.0032); none of its authors is the pull request's author.

## Not verifiable

- The TeX labels `FR`, `lem-KE` and `prop:gauss sum`: the TeX source was not read, only the PDF of version 2, in which they are not printed (C03).
- Karpilovsky, *Projective representations of finite groups*, Theorem 7.8.1 and Proposition 7.4.8, to which the paper attributes Lemma 5.8: not opened; no remark depends on it.

## Source issues

- none

## For the human reviewers

- none
