# Review of InductionRestriction (pull request #6847 at 4176a8a)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 137 changed lines since `bca30b5`. The change adds §§7.9–7.10 at the end of Layer 7 with their bookkeeping; every statement of the two sections was recomputed (the idempotent, the centrality criterion, the coset basis, the sum of squares, the two trace values, the gauge transport) and the four locators were read in the cited paper, and the finding of the previous review is repaired. Accepted, with two small corrections and three format notes, none blocking; nothing is left for a human to decide.

## C01 — The last target of §7.9 holds only for invariant `ρ`, and the bullet does not say so

The third bullet of the Targets opens "for invariant `ρ`"; the fourth (the projection) and the seventh (the simple modules of the block and `∑ (dim V)² = [F : E]`, line 1385) carry no such clause, and read alone the seventh is false: the section's own first Check (`C₂ × C₂`, `E = ⟨a⟩`, `ρ (e_a) = 1`) has sum `0`, not `2`, and `S₃ ⊃ C₃` with `ρ (r) = ω` has no simple module on which `r` acts by the scalar `ω`, so again `0 ≠ 2`. The intended reading is clear, since "the block" exists only when `e_ρ` is central. Open the fourth bullet with "for invariant `ρ`, in the remaining targets," or repeat the clause in the seventh; the fifth and sixth bullets hold for every `ρ` and may say so.

## C02 — The "Ordinary case" paragraph of §7.9 does not say whether the comparison is a target

The paragraph (line 1391) states that for `α = 1` the identity "is the ordinary sum-of-squares identity over the simple `k[F]`-modules lying over `ρ` (Layer 5, `FDRep.LiesOver`)". This is a comparison between modules over `k_1[F]` and objects of `FDRep k F`, between "`e_a` acts by `ρ (e_a)`" and "lies over `ρ`" (they agree for invariant `ρ`: a nonzero map from `k_ρ` gives `e_ρ V ≠ 0`, and a central idempotent acts on a simple module by `0` or `1`; on `C₄ ⊃ C₂` with `ρ (g²) = −1` both pick the two characters `g ↦ ±i`). The needs line lists neither `FDRep.LiesOver` nor the identification of `k_1[F]`-modules with representations, and the Dependencies paragraph says the section uses nothing of Layer 5. Either write "Prove" and add `FDRep.LiesOver` and `TauCeti.isProjectiveRepEquivAlgHom` to the needs line, or mark the paragraph as a remark.

## N01 — Three inputs of the needs lines are still named in words, and the gauge isomorphism has a name at the pin

"`TensorProduct` and restriction of scalars" (§7.9) and "finite direct sums" (§7.10) give nothing to open. The map `e'_g ↦ c(g) e_g` of the Gauge paragraph is Tau Ceti's `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary` (with `TauCeti.TwistedMonoidAlgebra.equivOfCoboundary_of`), in the same convention `α'(g, h) c(gh) = α(g, h) c(g) c(h)`; the needs line lists only the existence statement `nonempty_algEquiv_of_cohomologyClass_eq`, which does not give the formula.

## N02 — The new reference gives no journal, and two blank lines were added around the reference list

The entry cites the arXiv version only; the paper appeared in Int. Math. Res. Not. 2009, no. 22, 4183–4219 (the journal reference of its arXiv listing). A blank line now separates the entry from the list it belongs to, and a second blank line precedes `## References`.

## N03 — Untouched text: `cliffordObstruction_eq_native` in `Suggested.lean` carries a `letI` in its statement and draws two linter warnings

The statement (line 313) introduces `Nontrivial V` by `letI` inside the theorem's type; an instance binder would state the same thing plainly. The `letI` opening the proof (line 316) draws the style warning that `let` is preferred, and the bound variable `c` (line 315) is reported as unused. The pull request does not change this file; this is for a separate pull request.

## Previous findings

- R01 (maps, comparisons and transports unspecified in §§7.9–7.10) — repaired: the projection is now "a surjective algebra homomorphism `k_α[F] → k_α[F] e_ρ` with unit `e_ρ`", induction is `k_α[F] ⊗_{k_α[E]} k_ρ` with its adjunction to restriction of scalars, the gauge paragraph gives `e'_g ↦ c(g) e_g` and `ρ'(e'_a) = c(a) ρ (e_a)`, and §7.10 states independence of the representatives with its reason.
- C01 (sections outside Layer 7) — repaired: both stand after §7.8 and before the layer's Examples.
- C02 (bookkeeping lists) — repaired: a consumer line for FiniteGroupDoubleSubcategories, a `### From SemisimpleAlgebras` contract, the layer's opening and Dependencies, and the scope sentence now name §§7.9–7.10.
- C03 (TeX labels) — repaired: Lemma 3.9, Lemma 5.8, Propositions 4.8 and 6.8.
- C04 (needs line of §7.9) — repaired: "§§7.2–7.3".
- C05 (characteristic zero) — repaired: "`k` algebraically closed with `|F|` invertible in `k`", with a Check over an algebraic closure of `𝔽₃`.
- C06 (the description's counts) — repaired: "26 targets in seven layers", Layer 6 named.
- N01 (notation and layout) — repaired: `k_α[F]`, `(e_f)`, lines wrapped. N02 — partly: declarations are named, three inputs remain in words (N01 above). N03 (a Check for invariance) — repaired. N04 — untouched text, not changed; N03 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.9, `e_ρ` idempotent, `x e_ρ = ρ(x) e_ρ` | general; `C₄ ⊃ C₂`, `ρ(g²) = −1` | `e_b e_ρ`: coefficient `ρ(e_a)⁻¹ α(b,a) = ρ(e_b) ρ(e_{ba})⁻¹`; `e_ρ = (1 − g²)/2`, square `(2 − 2g²)/4` | true | none |
| §7.9, `e_ρ` central iff `ρ` invariant | general; `C₂ × C₂` twisted; `S₃ ⊃ C₃`, `ρ(r) = ω` | coefficient of `e_{faf⁻¹}`: `ρ(e_a)⁻¹ λ` against `ρ(e_{faf⁻¹})⁻¹`; `e_b e_ρ e_b⁻¹ = (1 − e_a)/2`; `s e_ρ s⁻¹ = e_{ρ̄}` | true both ways | none |
| §7.9, coset basis and dimension `[F : E]` | `E = F`; `E = 1`; `Q₈ ⊃ {±1}` | `e_{tb} e_ρ = α(t,b)⁻¹ ρ(e_b) e_t e_ρ`; dimensions 1, `|F|`, 4 | true | none |
| §7.9, sum of squares | `Q₈ ⊃ {±1}`, `ρ(−1) = −1`; `S₃ ⊃ C₃`, `ρ = 1`; `S₃ ⊃ C₃`, `ρ(r) = ω`; `C₂` over `𝔽̄₃` | `2² = 4 = [Q₈ : Z]`; `1 + 1 = 2`; `0 ≠ 2` (not invariant); `1 + 1 = 2` | true for invariant `ρ` | C01 |
| §7.9, induction is `k_α[F] e_ρ`, Frobenius reciprocity | `S₃ ⊃ C₃`, `ρ = 1` | both sides dimension 2; `Hom(Ind, sign)` and `Hom(1, Res sign)` both of dimension 1 | true | none |
| §7.9, Check on `C₂ × C₂` | `e_a² = e_b² = 1`, `e_b e_a = −e_a e_b` (§7.3) | `ρ(e_b e_a e_b⁻¹) = −1`; `e_a` has eigenvalues `1, −1` on `k²`; sum `0`, index `2` | true | none |
| §7.9, gauge | `α' = α · c(g) c(h) c(gh)⁻¹` | both sides `α(g,h) c(g) c(h) e_{gh}`; `e_{ρ'} ↦ |E|⁻¹ ∑ c(a)⁻¹ ρ(e_a)⁻¹ c(a) e_a = e_ρ`; conjugates: `c(f)` cancels | true; convention equals `equivOfCoboundary` | N01 |
| §7.9, ordinary case | `C₄ ⊃ C₂`, `ρ(g²) = −1` | scalar restriction: `g ↦ ±i`; lying over `ρ`: the same two | agree | C02 |
| §7.10, trace for `a ∈ E` | `Q₈`, `a = −1`; `S₃ ⊃ C₃`, `ρ = 1`, `a = r` | `2 · (−2) = −4 = 4 · (−1)`; `1 + 1 = 2 = 2 · 1` | true | none |
| §7.10, trace for `a ∉ E` | `Q₈`, `a = i`; `S₃`, `a = s`; `C₂`, `E = 1` | `2 · 0 = 0`; `1 − 1 = 0`; `0` | true | none |
| §7.10, gauge of the trace | `a ∈ E` | `[F : E] ρ'(e'_a) = [F : E] c(a) ρ(e_a)` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | SemisimpleAlgebras §§1.1–1.3 | yes, on `main` | yes: Schur's lemma, isotypic components, simple modules as minimal left ideals | |
| §7.9 | SemisimpleAlgebras §§2.1–2.4 | yes, on `main` | yes: split Wedderburn form over an algebraically closed field, block dictionary, `dim A = ∑ dᵢ²` | listed in the supplier contracts |

- Source locators read in the text: 4 of 4 (`NaiduNikshychWitherspoon2009` line 325, Lemma 3.9; line 849, Lemma 5.8; line 547, Proposition 4.8, whose proof at lines 578–596 uses the induced character and its vanishing off the normal subgroup; line 1026, Proposition 6.8) and the attribution to Karpilovsky (lines 847–848). The seeded sample falls in the change at §§7.9 and 7.10 only.
- Library declarations opened at the pin: `TauCeti.twistedMonoidAlgebra`, `TauCeti.TwistedMonoidAlgebra.of_mul_of`, `.basis`, `.equivOfCoboundary` (`TauCeti/Algebra/MonoidAlgebra/Twisted/Basic.lean`), `TauCeti.TwistedMonoidAlgebra.nonempty_algEquiv_of_cohomologyClass_eq` (`TauCeti/RepresentationTheory/ProjectiveRepresentation/SchurMultiplier.lean`), `IsSemisimpleRing.exists_algEquiv_pi_matrix_of_isAlgClosed`, `Subgroup.LeftTransversal`, `FDRep.LiesOver`. No semisimplicity statement or scalar idempotent for the twisted algebra exists at the pin, so §7.9 restates nothing.
- Cross-roadmap citations resolved: 2 (table); the consumer's citations of §§7.2–7.4 and 7.9–7.10 resolve at this head, and its §0.3 and §3.3 are the sections the new consumer line names.
- Record: no layer or item of the README at the merge base is removed or retitled (136 insertions, one line extended).
- Dependency check: `depcheck: 52 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean` at the pins: succeeds; 13 `sorry` warnings and the two linter warnings of N03. The pull request does not change the file; the two sections add no headline of the roadmap's opening summary.
- Ownership: searched every roadmap on `main` and at the open heads for the twisted-algebra block, projective Frobenius reciprocity and the sum of squares over a scalar restriction; no other owner. The two other open revisions of this roadmap add §5.4 and §0.2 and do not touch Layer 7.
- Pull request text read against this head: no sentence about this folder is contradicted.

Overlap check: read ModularCharactersAndBlocksPartII, ModularInduction, MetaplecticAutomorphicFormsPartII, FiniteGroupInvariants, CharacterTheory, QuasiHopfAlgebrasAndTwists; nothing shared.

Source independence: changed passages only; 5 passages compared with 1 source, none shared; largest share `NaiduNikshychWitherspoon2009`, 2 of the 2 source lines the change adds; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: The roadmap is the induction, Mackey and Clifford theory of Serre, Isaacs and Curtis–Reiner; the new sections are Lemma 5.8 of Naidu–Nikshych–Witherspoon (2009), used there for the dimensions and Gauss sums of fusion subcategories of twisted quantum doubles. Rests on the README's references and the paper as read.

Scope: mainstream mathematics — the added statements are Lemmas 3.9 and 5.8 and the character computation of Proposition 4.8 of Naidu–Nikshych–Witherspoon, Int. Math. Res. Not. 2009, no. 22, 4183–4219 (journal reference from the arXiv record of 0810.0032); none of its authors is the pull request's author.

## Not verifiable

- Karpilovsky, *Projective Representations of Finite Groups*, Theorem 7.8.1 and Proposition 7.4.8: not opened; the README cites them only as the paper's attribution, which was read in the paper.
- The journal reference of the paper was read from its arXiv record, not from the publisher's page.

Automatic checks set aside as false positives: the report of a file changed outside the roadmap's folder (the classification of the changed section fingerprints under `goals/fingerprint-changes/`, which the repository's contribution rules require in the same pull request; its "editorial" classification is right, since only Layer 7's opening and Dependencies changed for §§7.1–7.8).

## Source issues

- none

## For the human reviewers

- none
