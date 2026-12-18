# Review of InductionRestriction (pull request #6847 at 8acedea)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 22 changed lines since `bca30b5`. I checked the two new sections §7.9 and §7.10, the sentence added to the supplier contracts and the new reference, against the cited paper (read at its lemmas), the pinned Tau Ceti and Mathlib, and SemisimpleAlgebras on `main`. The stated identities of §7.9 and §7.10 are correct on every instance computed and are what the cited lemmas say, but five instructions in them ask for constructions and comparisons without saying between what or with what property, so those targets cannot be implemented or checked (one finding, P2). There are five small corrections and four format notes (one about untouched text); nothing is left for a human to decide.

## R01 (P2) — §7.9 and §7.10 ask for maps, comparisons and transports that are never specified

An implementer cannot tell what to build, and nobody can later say that the item is complete: the sentences name no source, no target and no property. In §7.9 (lines 1427): "Construct the projection, restriction and induction maps", "Compare α=1 with ordinary invariant-line Clifford/Frobenius theory" and "normalize and transport cohomologous cocycles and their characters". In §7.10 (line 1434): "Construct representative-independent maps and compare conjugation and cocycle gauges". The precise statements around them (the idempotent, its centrality, the dimension, the sum of squares, the two trace values) need none of these sentences, and the cited lemmas (Lemma 3.9 and Lemma 5.8 of the paper) state none of them, so each must stand on its own words.

The smallest change is to state each one or to cut it. Statements that are true and that I computed: the projection is `x ↦ x e_ρ` from `k^α[F]` onto the block `k^α[F] e_ρ`, an algebra map because `e_ρ` is central; for α = 1 the character ρ is an ordinary `F`-invariant linear character of `E` and the identity is the one for ordinary characters (Lemma 3.9 of the paper); for `α'(g, h) = α(g, h) c(g) c(h) c(gh)⁻¹` with `c(1) = 1`, the map `u'_g ↦ c(g) u_g` is an algebra isomorphism `k^α'[F] → k^α[F]`, the transported character is `ρ'(u'_e) = c(e) ρ(u_e)`, it is invariant exactly when ρ is, and `e_ρ'` maps to `e_ρ`; the trace of §7.10 does not depend on the coset representatives `t`, since `u_{te} e_ρ` is a scalar multiple of `u_t e_ρ`. The "restriction and induction maps" I could not identify at all: say between which module categories or character spaces they go, or drop the words.

## C01 — §7.9 and §7.10 stand under "Downstream consumers", outside Layer 7

A reader of Layer 7 does not find them: the layer ends with its Examples and Dependencies at line 1358, then come `## Worked examples` and `## Downstream consumers` (line 1406), and the two new `###` sections follow the consumers' list (lines 1421 and 1432). As headings they are subsections of the consumers' list, not units of the layer whose number they carry, and the layer's own record does not contain them. Move both, unchanged, to the end of Layer 7's units: after the Checks of §7.8 (line 1344) and before the layer's `### Examples`.

## C02 — The bookkeeping lists do not match the two new sections

Four places disagree with the new text. (a) The added sentence "The invariant scalar-block refinements in §§7.9–7.10 feed finite-group double subcategory dimensions and Gauss sums" (line 1590) is about a consumer but stands at the end of `### From Tau Ceti` in the supplier contracts, and names no roadmap; it belongs in `## Downstream consumers` as an entry "FiniteGroupDoubleSubcategories uses §§7.9–7.10" (its §0.3 and §3.3 cite them). (b) §7.9 newly needs SemisimpleAlgebras §§1.1–1.3 and 2.1–2.4, but the supplier contracts have no entry for that roadmap and Layer 7's Dependencies do not mention it. (c) The opening of Layer 7 (lines 982–988) and its Dependencies describe §§7.1–7.8 only. (d) "Scope and ownership" lists "the targets" and ends at §§7.6–7.8 (line 1459). A sentence at the end of each list repairs it.

## C03 — The source is cited by labels of its TeX file, which a reader of the paper cannot find

§7.9 cites "§§3.3 and 5.3 (original TeX labels `FR`, `lem-KE`)", §7.10 "§4.2 and §6.2, original `prop:gauss sum` and its twisted counterpart", and the References entry repeats the labels. The sections are right, but the labels are printed nowhere in the paper. In the arXiv version 2 the statements are Lemma 3.9 (ordinary case) and Lemma 5.8 (the α-projective case, which is exactly the sum-of-squares identity of §7.9), and Proposition 4.8 and Proposition 6.8 (the Gauss sums, whose proof uses the induced-character values of §7.10). Cite those numbers. The paper itself credits Lemma 5.8 to Naidu–Nikshych and to Clifford theory and Frobenius reciprocity for projective characters in Karpilovsky's monograph (its Theorem 7.8.1 and Proposition 7.4.8, which I did not open); naming that would give the statement its primary source.

## C04 — The needs line of §7.9 lists §7.4 and §§7.7–7.8, which neither its statement nor its route uses

An implementer would wait for the crossed-product equivalence and its restriction–induction comparisons before starting. §§7.7–7.8 are about ordinary representations of an inertia group `T ⊇ N` and modules over a crossed product of `T/N` on `End_N(V)`; §7.9 is about modules over the twisted group algebra of `F` itself, and its route (the idempotent `e_ρ`, the coset basis of `k^α[F] e_ρ`, Wedderburn for the block) uses the algebra of §7.3 and the factor sets of §7.2 only. §7.4 (the central extension of a factor set) is not used either. Reduce the list to §§7.2–7.3, or say in a clause what is taken from the others.

## C05 — "Characteristic zero" in §7.9 is more than the statements use

Every step uses only that `|F|` is invertible in `k` (and `|E|` alone for the idempotent and its centrality): the averaging that makes `k^α[F]` semisimple divides by `|F|`, and `e_ρ` divides by `|E|`. For instance over an algebraic closure of `𝔽₃` with `F = C₂`, `E = 1`, α = 1, the algebra is `k × k` and the sum of squares is `1 + 1 = 2 = [F:E]`. The rest of Layer 7 states its field hypotheses as narrowly as they are used; here "`k` algebraically closed with `|F|` invertible in `k`" would do, with characteristic zero as the case the cited paper treats.

## N01 — The new sections use another notation than §7.3 and another layout than the file

§7.3 writes the twisted group algebra `k_α[G]` with basis `e_g`; §§7.9–7.10 write `k^α[F]` with units `u_f`, and then use the letter `e` for the idempotent `e_ρ`. The formulas are outside code spans and the paragraphs are single lines of up to 673 characters in a file wrapped at 100. Using §7.3's notation (and another letter for the idempotent) and the file's wrapping would make the sections read as part of the layer.

## N02 — Two needs lines name Mathlib material in words only

"Mathlib finite-dimensional split algebras and subgroup cosets" (§7.9) and "Mathlib finite direct sums, traces and scalar multiplication" (§7.10) give a reader nothing to open. The declarations meant are presumably `IsSemisimpleRing.exists_algEquiv_pi_matrix_of_isAlgClosed` (already named in SemisimpleAlgebras §2.1), `LinearMap.trace` and the quotient `F ⧸ E`; name them, and Tau Ceti's `TauCeti.twistedMonoidAlgebra`, `TauCeti.TwistedMonoidAlgebra.basis` and `TauCeti.TwistedMonoidAlgebra.of_mul_of` for the carrier.

## N03 — A Check would pin the invariance condition of §7.9

The section insists that invariance is under conjugation by the units, not invariance of the function `e ↦ ρ(u_e)`, but gives no example where the two differ. One: `F = C₂ × C₂ = ⟨a, b⟩` with the class of §7.2 (`u_b u_a = −u_a u_b`), `E = ⟨a⟩`, `ρ(u_a) = 1`. The function is invariant since `F` is abelian, yet `ρ(u_b u_a u_b⁻¹) = −1`; `e_ρ = (1 + u_a)/2` is not central, the only simple module is two-dimensional with `u_a` acting as `diag(1, −1)`, and the sum of squares is `0`, not `[F:E] = 2`.

## N04 — Untouched text: `Suggested.lean`, `cliffordObstruction_eq_native` produces two linter warnings besides `sorry`

The `letI` that opens the proof (line 316) draws the style warning that `let` is preferred in a proof of a proposition, and the bound variable `c` in line 315 is reported as unused. The pull request does not change this file; for a separate pull request, `let` in the proof and `_c` remove both.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.9, `e_ρ` is idempotent with `u_e e_ρ = ρ(u_e) e_ρ` | general `E`, α; `E = 1` | `ρ(u_e)⁻¹ α(e', e) = ρ(u_e') ρ(u_{e'e})⁻¹`, so `u_e' e_ρ = ρ(u_e') e_ρ`, `e_ρ² = e_ρ`; `E = 1`: `e_ρ = 1` | true | none |
| §7.9, `e_ρ` central in `k^α[F]` iff ρ invariant | `C₂×C₂`, `E = ⟨a⟩`, nontrivial class; `C₄ ⊃ C₂` | `u_b e_ρ u_b⁻¹ = (1 − u_a)/2 ≠ (1 + u_a)/2`, `ρ(u_b u_a u_b⁻¹) = −1 ≠ 1`; `C₄` abelian, α = 1: both sides hold | true both ways | N03 |
| §7.9, `dim k^α[F] e_ρ = [F:E]` and `Σ (dim V)² = [F:E]` | `E = 1`, α = 1; `C₂×C₂`, `E = 1`, nontrivial α; `C₄ ⊃ C₂`, `ρ(g²) = −1`; `E = F` | `Σ = |F|`; `2² = 4 = 4`; characters `±i`: `1 + 1 = 2 = 2`; `1 = 1` | true | none |
| §7.9 without invariance | `C₂×C₂`, `E = ⟨a⟩`, ρ = 1 | left side `0`, right side `2` | false, so the hypothesis is needed and is stated | N03 |
| §7.9, "need not extend to a one-dimensional module" | `C₂×C₂`, `E = 1`, nontrivial α | block `M₂(k)`, no one-dimensional α-module | true | none |
| §7.9 over characteristic 3 | `F = C₂`, `E = 1` over `𝔽̄₃` | `k × k`, `1 + 1 = 2 = [F:E]` | holds without characteristic zero | C05 |
| §7.10, trace of `u_a` on `k^α[F] e_ρ` | `C₄ ⊃ C₂`, `ρ(g²) = −1`: `a = g²`, `a = g`; `C₂×C₂`, `E = 1` | `−1 − 1 = −2 = 2·(−1)`; `i + (−i) = 0`; trace of `u_a` on the regular module `0` | true | none |
| §7.10, `Σ_V dim(V) χ_V(a) = Tr(u_a)` | `C₂×C₂`, `E = 1`, `V = k²`, `u_a = X` | `2 · tr X = 0 = 0`; at `a = 1`: `2 · 2 = 4 = 4` | true | none |
| R01, gauge transport | `α' = α · c(g) c(h) c(gh)⁻¹` | `φ(u'_g) φ(u'_h) = c(g) c(h) α(g, h) u_{gh} = α'(g, h) φ(u'_{gh})`; `ρ'(u'_e) = c(e) ρ(u_e)` | consistent | R01 |
| §7.3 (cited by §7.9), `e_g e_h = α(g, h) e_{gh}` | pin | `TauCeti.TwistedMonoidAlgebra.of_mul_of`, `basis`, `isUnit_of` in `TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean` | present | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | SemisimpleAlgebras §§1.1–1.3 | yes, on `main` | yes: Schur over an algebraically closed field, isotypic components, simple modules as minimal left ideals | |
| §7.9 | SemisimpleAlgebras §§2.1–2.4 | yes, on `main` | yes: split Wedderburn form over an algebraically closed field (§2.1), simple modules enumerated by blocks (§2.2), `dim A = Σ dᵢ²` (§2.4); semisimplicity of `k^α[F]` is a target of §7.9 itself | not listed in the supplier contracts (C02) |

- Source locators checked against the text: 4 (Lemma 3.9, `NaiduNikshychWitherspoon2009` lines 325–329; Lemma 5.8, lines 849–853; Proposition 4.8 and its proof, lines 547–598; Proposition 6.8, lines 1026–1037).
- Library declarations opened at the pin: `TauCeti.twistedMonoidAlgebra`, `TauCeti.TwistedMonoidAlgebra.of`, `of_mul_of`, `isUnit_of`, `basis`, `finrank_eq_natCard`, `lift`, `domCongr` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`); no semisimplicity statement for the twisted algebra and no induction from a subgroup exists there, so §7.9 duplicates nothing at the pin.
- Cross-roadmap citations resolved: 2 (table above); the consumer's citations of §§7.9–7.10 (FiniteGroupDoubleSubcategories §0.3 and §3.3, in this pull request) read.
- Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: exit 0; warnings are `sorry` and the two of N04; the file is unchanged by the pull request, and no declaration was added for §§7.9–7.10, which are not among the overview's headline theorems.
- Seeded sample: none of the fifteen sampled targets lies in a passage the change adds, changes or affects; §§7.2, 7.3, 7.7 and 7.8 are cited by the new needs lines and were read for C04.
- The previous review of this folder is of another pull request (#6769, a section §5.4 that this head does not contain); none of its remarks applies to this change. The record at the merge base is kept: no heading removed or retitled, 22 insertions and no deletion.
- Pull request text read against the head: it says two targets are added to this roadmap and that the 55 existing headings are kept; both hold.

Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII, FiniteGroupInvariants, CharacterTheory; nothing shared. A search of the roadmaps on `main` and at the open heads for the projective sum-of-squares lemma, for semisimplicity of twisted group algebras and for the cited paper found the statement only in this pull request; the three other open pull requests that change this roadmap merge cleanly with this one.

Source independence: 5 passages compared with 1 source, changed passages only, none shared (the longest common run is the four words naming a normal subgroup of a finite group); largest share `NaiduNikshychWitherspoon2009`, 2 of the 2 source lines added; the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: The roadmap is the induction, Mackey and Clifford theory of Serre, Isaacs and Curtis–Reiner; the new sections are Lemma 5.8 of Naidu–Nikshych–Witherspoon (2009), used there to compute dimensions and Gauss sums of fusion subcategories of twisted quantum doubles. Rests on the README's references and the paper as read.

Scope: mainstream mathematics — the added statements are Lemmas 3.9 and 5.8 and the character computation of Proposition 4.8 of Naidu–Nikshych–Witherspoon, Int. Math. Res. Not. 2009, no. 22, 4183–4219 (journal reference read on the arXiv listing of 0810.0032); none of its authors is the pull request's author.

## Not verifiable

- The TeX labels `FR`, `lem-KE` and `prop:gauss sum`: the TeX source was not read, only the PDF of version 2, in which they are not printed (C03).
- Karpilovsky, *Projective representations of finite groups*, Theorem 7.8.1 and Proposition 7.4.8, to which the paper attributes Lemma 5.8: not opened; no remark depends on it.

## Source issues

- none

## For the human reviewers

- none
