# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #5289 at a20f6c9)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 52 changed lines since `e63e000`. Checked: the new §5.7 (the reductions of generic tame types of `GL₂(k_F)`) and the four list lines added for it, against BHHMS23 Proposition 2.4.3 and its proof, LLHL19 Definition 2.2.1 and Corollary 2.3.5 (arXiv v4), and PadicLocalLanglandsForGL2Qp §4.12 at this head. The three Checks and four further instances were recomputed. One finding: for cuspidal types, nothing §5.7 cites supports the clause "each with multiplicity one". The clause is true, and the repair is a locator that §§5.4–5.5 of this README already use (P2). There are four small corrections and one format note, none blocking. Two corrections are on the new text: the route names the wrong source for the formula, and it applies `t_{μ−η}` at base points outside the domain §3.2 states. Three remarks concern untouched text. Nothing is left for a human to decide.

## R01 (P2) — For cuspidal types, nothing §5.7 cites gives the clause "each with multiplicity one"

An implementer proving §5.7 for `r = 2` is sent to a result that gives only the set of constituents, not their multiplicities. The statement of §5.7 (lines 1728–1733) asserts "exactly the `2^f` pairwise distinct Jordan–Hölder constituents … each with multiplicity one" and cites "BHHMS23, Proposition 2.4.3 and its proof, p. 16".

- **What the cited result gives.** Proposition 2.4.3 is an equality of sets, `JH(σ̄(τ)) = {F(t_{μ−η}(sw^{−1}(ω − ν))) : ω ∈ Σ}` (BHHMS23 lines 722–732). Its proof only places `sw^{−1}(Σ − ν)` in the domain of `t_{μ−η}` and quotes a formula from another paper (lines 733–740). Neither says anything about multiplicities.
- **The principal-series case is covered.** For `r = 1` the route through §5.3 does give multiplicity one: BHHMS23 Lemma 6.2.1(i), p. 58, says the principal series is multiplicity-free.
- **The cuspidal case is not.** For `r = 2`, nothing on the *Needs* line (§§3.1–3.4, 5.3, 5.4; PadicLocalLanglandsForGL2Qp §4.12) says anything about multiplicities in the reduction of `Θ(θ)`.
- **The clause is true.** The last paragraph of the proof of BHHMS23 Lemma 4.1.2, p. 27, records that irreducible `E[GL₂(k)]`-modules have multiplicity-free reduction, after Diamond's Propositions 1.1 and 1.3. In the second Check the dimensions agree with this: `5 + 11 = 16 = dim Θ`.

The smallest change is to add that locator, "BHHMS23, last paragraph of the proof of Lemma 4.1.2, p. 27", after "each with multiplicity one". §§5.4 and 5.5 already cite it.

## C01 — The route sends the reader to LMS22 for a formula that BHHMS23 quotes from Dotto–Le

The route says the reduction formula is one "which the proof of BHHMS23 quotes in the coordinates of LMS22" (line 1737). The proof of Proposition 2.4.3 (p. 16) in fact takes it from Dotto–Le, *Diagrams in the mod p cohomology of Shimura curves*, Proposition 2.15, and notes that Dotto–Le's translation map is an `η`-shift (BHHMS23 lines 739–740; bibliography line 5516). LMS22 §2 does not have the formula: it counts `JH(R_s(μ))` and computes the obvious weights of a type (LMS22 lines 250–275, Proposition 2.11). A reader who looks for the formula in LMS22 will not find it.

Two possible fixes: name Dotto–Le, Proposition 2.15, with a reference entry; or drop the attribution ("which the proof of BHHMS23 quotes, in a translation map that is the `η`-shift of the one of §3.2").

## C02 — §5.7 evaluates `t_{μ−η}` at base points that §3.2 does not define it for

A reader who takes §3.2 literally cannot evaluate the formula of §5.7 for some admissible data. §3.2 introduces `Λ_W^λ` and `t_λ` "for regular `λ`", but the hypotheses of §5.7 do not make `μ − η` regular.

An example: `f = 1`, `p = 17`, `s = w = 1`, `ν = (7, −6)` (so `n = 6`) and `μ = (12, −6)`.

- The hypotheses hold: `μ − sw^{−1}ν − η = (4, 0)` is 1-deep.
- The base point is not regular: `μ − η = (11, −6)` has `r = 17`.
- Formula (14) of §3.2, read for this `λ`, still gives the right answer: `t_{(11,−6)}(−13) = (0, −11)` and `t_{(11,−6)}(−12) = (5, 0)`. These are `Sym^{11} ⊗ det^5` and `Sym^5`, the constituents of the first Check, as they must be, since the type is the same.

BHHMS23 defines `Λ^μ_W` and `t_μ` for every `μ ∈ X*(T)` (pp. 15–16). One sentence in §5.7 saying that `t_{μ−η}` is §3.2's formula for every base point would make the statement well-defined. Alternatively, rewrite it through the root-lattice shift of §3.2's API with the regular base point `μ − sw^{−1}ν − η + sw^{−1}η`.

## C03 — Untouched text: seven supplier gaps inherited from `main` remain declared

The README still carries the tokens `barthel-livne-finite-codimension`, `barthel-livne-ordinary-classification`, `ordinary-irreducible-hecke-presentation`, `fixed-central-character-ext1-finite`, `ext1-finite-length-into-compact-induction`, `filtered-grade-equality` and `enveloping-auslander-regular`. They appear in §§1.1, 1.4, 1.6, 2.4–2.5, 4.2 and 4.4, in the Dependencies of Layers 1, 2 and 4, in Scope and ownership, and in the "must provide" contracts. A reader looking for who proves these statements finds contracts instead of sections.

At this head, the suppliers state four of them:

- FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.16, R07.5.17 and R07.5.18;
- PadicLocalLanglandsForGL2Qp §6.13.

The other open revision of this roadmap supplies the two Iwasawa ones through NoncommutativeAndEquivariantIwasawa §§0.16–0.17. A repair for a separate pull request, once that revision is settled:

- cite those six sections and drop their tokens and contracts;
- state the `Ext¹` finiteness into `I(σ)` for every `p` in PadicLocalLanglandsForGL2Qp, as a new section at the end of its Layer 2, or state it here.

## C04 — Untouched text: the last step of §4.2's route still has no provider

The route of §4.2 ends with "the change-of-rings spectral sequence" for a central regular sequence (line 1309), and its first Check uses "the commutative support formula". Neither the *Needs* line nor a cited section provides these two facts:

- for a module killed by a central regular sequence of length `r` in a noetherian ring, `j_A(N) = j_{A/I}(N) + r`;
- for a finitely generated module `N` over a polynomial ring `S` over a field, `j_S(N) = dim S − dim Supp N`.

BHHMS23 uses both in the proof of Lemma 5.1.3, pp. 47–48. Stating them in §4.2 with that locator would repair it.

## N01 — Untouched text: `Suggested.lean` line 239 uses a deprecated Mathlib name

`continuous_subtype_val` is deprecated at the pinned Mathlib in favour of `continuous_subtypeVal`, and it is the only warning other than `sorry`.

## Verified sound

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §5.7: `R_s(ν)` is the inflation of `σ(τ̃(s,ν))` (PadicLocalLanglandsForGL2Qp §4.12) | `f = 1`, `p = 17`: `s = 1`, `ν = (5,0)`; `s ≠ 1`, `ν = (6,0)` | `Ind_B([x]^5 ⊗ 1)`; `e = (6, 102)`, `Θ([x]^6)` | §4.12: `θ_F` through geometric `Art_F`, `Art_{F₂}`; second character `(θ^q)_F`, `102 = 17·6 = q·e₁` | Agree; none |
| §5.7: identification with LLHL19's Deligne–Lusztig representation | LLHL19 Def. 2.2.1: `α_j = s₁⁻¹⋯s_j⁻¹(μ_j)`, no `η` | §5.7: `a_j` the same | Cor. 2.3.5, arXiv v4 printed p. 15: `σ(τ(w,μ)) ≅ R_w(μ)` for regular `τ` (Def. 2.2.9: distinct characters) | Agree; none |
| Characters of `τ(sw^{−1}, μ − sw^{−1}ν)` distinct | `r = 1` with 1-deep data; boundary `μ − ν − η = (15,0)`, `p = 17` | `e₁ − e₂ = Σ c_j p^j`, `2 ≤ abs(c_j) ≤ p − 2`: nonzero, `< q − 1` | at `r = 15` (not 1-deep) `τ = ω^{16} ⊕ 1 = 1 ⊕ 1`, scalar | Holds; the hypothesis is needed |
| Constituents, principal series | Check 1; `p = 5`, `μ − ν = (2,0)`; `p = 17`, `μ − ν = (15,0)` | `{Sym^{11}⊗det^5, Sym^5}`; `{Sym²⊗det², Sym²}`; `{Sym^1⊗det^{15}, Sym^{15}}` | `Ind_B` of `{x^r, 1}`: `Sym^r`, `Sym^{p−1−r}⊗det^r`, the same; dimensions `18, 6, 18` | Agree; none |
| Constituents, cuspidal | Check 2; `p = 5`, `s ≠ 1`, `μ = (2,1)` | `{Sym^4⊗det, Sym^{10}⊗det^6}`; `{det, Sym²⊗det²}` | Diamond's form, `ψ = x^{i+(p+1)j}`: `Sym^{i−2}⊗det^{j+1}`, `Sym^{p−1−i}⊗det^{i+j}`, the same; dims `16 = p−1`, `4 = p−1` | Agree; multiplicity clause → R01 |
| Hypothesis `ν_j = (1 + n_j, −n_j)` | `ν = (2,1) = η + (1,1)`, `μ = (6,0)`, `p = 17` | type `ω^4 ⊕ ω^{−1}`, constituents `Sym^5⊗det^{−1}`, `Sym^{11}⊗det^4` | a reading mod central weights keeps `ν̄ = 1` and gives `Sym^5`, `Sym^{11}⊗det^5` | That reading is false; §5.7's agrees with BHHMS23 (`Λ_R ⊆ X*(T)`, p. 12); none |
| Domain of `t_{μ−η}` | `ν = (7,−6)`, `μ = (12,−6)`, `p = 17` | `μ − η = (11,−6)`, `r = 17`; (14) gives `(0,−11)`, `(5,0)` | same type as Check 1: `Sym^{11}⊗det^5`, `Sym^5` | Holds with `t` read for every base point; C02 |
| Multiplicity one | `f = 1`, `p = 17`, cuspidal | `5 + 11 = 16 = dim Θ` | Prop. 2.4.3 is a set equality (BHHMS23 lines 726–732); p. 27: reductions multiplicity-free (lines 1282–1283) | True; locator missing → R01 |
| API: twist rule | add `(b,b)`; `r = 1` and `r = 2`, `f = 1` | `e ↦ e + B(1,1)`, resp. `e + B(1+q)(1,1)` | `ω_{2f}^{B(1+q)} = ω_f^B` (Conventions); `Θ(θ·χ∘N) ≅ Θ(θ)⊗χ∘det` (§4.12 Check) | Agree; none |
| API: depends on `τ` only | swap `θ₁, θ₂`; `θ ↦ θ^q` | `e₂ ≡ q e₁` mod `q² − 1` for `r = 2` | §4.12: `Ind(θ₁⊗θ₂) ≅ Ind(θ₂⊗θ₁)`, `Θ(θ) ≅ Θ(θ^q)` | Agree; none |
| Check 3 (arithmetic normalisation) | `x^{−5} = x^{11}`, `p = 17` | `Ind_B([x]^{−5} ⊗ 1)` → `Sym^{11}`, `Sym^5⊗det^{11}` | differs from `{Sym^5, Sym^{11}⊗det^5}` | True; none |
| §5.3, which §5.7's route uses for `r = 1` | BHHMS23 Lemma 6.2.1(i) | cited at pp. 58–59 | line 2997, page 58: `Ind_I^K χ_λ^s` multiplicity-free, constituents `F(t_λ(−η_J))` | Agree; none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.7 | PadicLocalLanglandsForGL2Qp §4.12 | yes, added at this head | yes: `Ind(θ₁⊗θ₂)` and `Θ(θ)` for every finite `F`, geometric `Art_F`, `Art_{F₂}`, `σ = σ^cr` for non-scalar types, lattice independence | its coefficient hypothesis is met by §5.7's `(p^{2f}−1)`-st roots of unity |
| Layer 5 Dependencies (line 1774) | PadicLocalLanglandsForGL2Qp §4.12 | yes | yes | names only what §5.7 needs |
| Supplier contracts (lines 2678–2680) | PadicLocalLanglandsForGL2Qp §4.12 | yes | yes: the bullet matches §4.12's types, twist rule and reduction | no statement or instruction in it |
| Downstream consumers (line 2306) | LocalGaloisDeformationRingsPartII §0.5 | yes, at this head | its route and *Needs* cite §5.7 | true |

- Earlier remarks: the previous review (a different head, no findings) raised three remarks on untouched text. None is repaired here (the gap tokens appear 36 times; §4.2 and `Suggested.lean` line 239 are unchanged); they stand as C03, C04 and N01.
- Source locators checked against the text:
  - BHHMS23: Def. 2.3.1 (pp. 13–14), the root lattice `Λ_R ⊆ X*(T)` (p. 12), Remark 2.4.1 and Prop. 2.4.3 with its proof (p. 16), Lemmas 2.4.4 and 2.4.6 (p. 17), proof of Lemma 4.1.2 (p. 27), Lemma 6.2.1 (p. 58), bibliography;
  - LLHL19 (arXiv v4, read in its arXiv text): Def. 2.2.1, Def. 2.2.9, Props. 2.3.2 and 2.3.4, Cor. 2.3.5 (printed p. 15);
  - LMS22 §2 (Prop. 2.11).
- Cross-roadmap citations resolved:
  - PadicLocalLanglandsForGL2Qp §4.12 (this head) and §4.4 (`main`);
  - LocalGaloisDeformationRingsPartII §0.5 and its supplier entry (this head), and its contracts `tame-types-unramified` and `deligne-lusztig-reduction` (`main`), which give the BHHMS23 p. 16 and LLHL19 p. 15 locators that §5.7 reuses;
  - FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.16–R07.5.18 and PadicLocalLanglandsForGL2Qp §6.13, for C03.
- Duplication: no roadmap on `main`, open, or on the board states the finite-group reduction formula. LocalGaloisDeformationRingsPartII §0.5 (on `main`) states the type-level form and now routes through §5.7. HilbertModularVarietiesAndShimuraCurvesPartII consumes that form. DeligneLusztigTheory (open) treats characteristic zero only.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`, with no UPWARD or CYCLE line. PadicLocalLanglandsForGL2Qp is on `main` and earlier in the merge order.
- Record:
  - 52 insertions, 0 deletions;
  - no heading, layer, item or Lean declaration is removed or renumbered;
  - §5.7 ends Layer 5 before its Examples, and the id was unused;
  - the other open revision of this roadmap has no §5.7 and merges cleanly with this one.
- Elaboration: `Suggested.lean` is unchanged by this pull request. It gives 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214) and the deprecation at line 239 (N01).
- Pull request text: what the description says of this roadmap agrees with this head: one unit, §5.7, ending Layer 5; tokens kept for §§R07.5.16–R07.5.18 and §6.13; `ext1-finite-length-into-compact-induction` not closed. The second adder of AlgebraicModuliForArithmeticGeometry §7.10.3 concerns that folder's review.
- Downstream use: LocalGaloisDeformationRingsPartII §0.5, `JH(σ̄(τ))` for `τ = τ(sw^{−1}, μ − sw^{−1}ν)`, 6 clauses:
  - `σ(τ)` as an inflation → PadicLocalLanglandsForGL2Qp §4.12 and §5.7's `R_s(ν)`;
  - the constituents → §5.7;
  - `t_{μ−η}` and `Σ` → §3.2;
  - 1-deep → §3.1;
  - lattice independence → §5.4 and §4.12;
  - `ν ∈ η + Λ_R` → §5.7's `ν_j = (1 + n_j, −n_j)` (with `Λ_R ⊆ X*(T)`).

Overlap check: read ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, LocallyAnalyticRepresentationsOfLocalGroups and SmoothRepresentationsOfLocalGroups (open, by vocabulary), and HilbertModularVarietiesAndShimuraCurvesPartII and LocalGaloisDeformationRingsPartII (`main`, by vocabulary and results). The object of the change, the constituents of reductions of generic tame types of `GL₂(k_F)`, has one owner, this roadmap's §5.7. LocalGaloisDeformationRingsPartII §0.5 cites it, and HilbertModularVarietiesAndShimuraCurvesPartII consumes §0.5. Nothing else is shared.

Source independence: changed passages only. 6 passages compared (the definition of `R_s(ν)`, the statement, the route, the two API bullets, the contract bullet for §4.12) with 3 sources (BHHMS23 Prop. 2.4.3 and its proof, LLHL19 §§2.2–2.3, LMS22 §2). Nothing is shared beyond formulas and terms the mathematics forces; the longest common run is four words, "translation map … η-shift". Largest share of the changed passages' locators: BHHMS23 and LLHL19, one each (BHHMS23 has the most locators in the whole README). Arrangement not compared, since no layer is added, removed or reordered.

Research link: §5.7 is the reduction formula for generic tame types of `GL₂(k_F)` that Breuil–Herzig–Hu–Morra–Schraen (BHHMS23, Prop. 2.4.3) use for multi-type deformation rings and their Gelfand–Kirillov bound for mod `p` cohomology of Shimura curves. It rests on Le–Le Hung–Levin (LLHL19, Cor. 2.3.5). Based on the README summary and BHHMS23 §§2.4 and 4.1.

## Not verifiable

- Dotto–Le, Proposition 2.15, the result BHHMS23's proof quotes, is not among this roadmap's sources and was not read. Whether it states multiplicity one is unknown; R01 rests on what BHHMS23 and §5.7's *Needs* line state.
- Diamond 2007, Propositions 1.1 and 1.3, were not read; the multiplicity-freeness is taken from BHHMS23, p. 27.

## Source issues

- none

## For the human reviewers

- none
