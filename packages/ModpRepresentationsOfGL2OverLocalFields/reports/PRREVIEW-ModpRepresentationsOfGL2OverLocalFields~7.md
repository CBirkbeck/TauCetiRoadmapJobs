# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #5289 at 463f53a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 60 changed lines since `e63e000`. Checked: the new §5.7 (reductions of generic tame types of `GL₂(k_F)`), the four list lines and two reference entries added for it, and the one-word change in `Suggested.lean`, against BHHMS23 §2.4, Proposition 2.4.3 with its proof and the proof of Lemma 4.1.2, DL21 Proposition 2.15, LLHL19 Corollary 2.3.5 and PadicLocalLanglandsForGL2Qp §4.12 at this head; the three Checks and three further instances were recomputed. The finding and the two small corrections that the previous review made on §5.7 are repaired, and so is its format note; no finding remains. Two small corrections on untouched text are carried for a separate pull request, neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README, §§1.1, 1.4, 1.6, 2.4–2.5, 4.2, 4.4 and the supplier contracts: seven supplier gaps inherited from `main` remain declared

The README still carries the tokens `barthel-livne-finite-codimension`, `barthel-livne-ordinary-classification`, `ordinary-irreducible-hecke-presentation`, `fixed-central-character-ext1-finite`, `ext1-finite-length-into-compact-induction`, `filtered-grade-equality` and `enveloping-auslander-regular` (32 occurrences), with their "must provide" contracts. A reader looking for who proves these statements finds contracts instead of sections.

At this head the suppliers state four of them: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.5.16–R07.5.18 and PadicLocalLanglandsForGL2Qp §6.13. The repair, for a separate pull request: cite those sections and drop their tokens and contracts; cite the sections of NoncommutativeAndEquivariantIwasawa that state the filtered grade equality and the Auslander regularity of enveloping algebras once that roadmap has them; and state the `Ext¹` finiteness into `I(σ)` for every `p` in PadicLocalLanglandsForGL2Qp as a new section at the end of its Layer 2, or state it here.

## C02 — Untouched text: README, §4.2: the last step of the route has no provider

The route of §4.2 ends with "the change-of-rings spectral sequence" for a central regular sequence (line 1309), and its first Check uses "the commutative support formula" (line 1317). Neither the *Needs* line nor a cited section provides the two facts: for a module killed by a central regular sequence of length `r` in a noetherian ring, `j_A(N) = j_{A/I}(N) + r`; and for a finitely generated module `N` over a polynomial ring `S` over a field, `j_S(N) = dim S − dim Supp N`. BHHMS23 uses both in the proof of Lemma 5.1.3, pp. 47–48; stating them in §4.2 with that locator would repair it.

## Verified sound

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §5.7 Check 1 (principal series) | `f=1`, `p=17`, `s=w=1`, `ν=η`, `μ=(6,0)` | `ω−ν̄ ∈ {−1,0}`; `t_{(5,0)}(−1)=(0,−11)`, `t_{(5,0)}(0)=(5,0)`: `Sym^{11}⊗det^5`, `Sym^5` | `Ind_B(x^5⊗1)`: `Sym^5`, `Sym^{p−1−5}⊗det^5`; dims `6+12=18=p+1` | Agree; none |
| §5.7 Check 2 (cuspidal) | `f=1`, `p=17`, `s≠1`, `w=1`, `ν=η`, `μ=(6,1)` | `μ−sν=(6,0)`, `e=(6,102)`; `t_{(5,1)}(0)=(5,1)`, `t_{(5,1)}(1)=(0,−10)`: `Sym^4⊗det`, `Sym^{10}⊗det^6` | Diamond's form for `Θ(x^{i+(p+1)j})`, `i=6`, `j=0`: `Sym^{i−2}⊗det^{j+1}`, `Sym^{p−1−i}⊗det^{i+j}`; dims `5+11=16=p−1` | Agree; none |
| §5.7 Check 3 (arithmetic normalisation) | `x^{−5}=x^{11}`, `p=17` | `Ind_B(x^{11}⊗1)`: `Sym^{11}`, `Sym^5⊗det^{11}` | differs from `{Sym^5, Sym^{11}⊗det^5}` | True; none |
| §5.7: `t_{μ−η}` at a non-regular base point (new sentence) | `p=5`, `s=w=1`, `ν=(2,−1)`, `μ=(4,−1)` | `μ−ν−η=(1,0)` 1-deep; `μ−η=(3,−1)`, `r=4=p−1`; `Λ={−4..−1}∋−3,−2`; `t(−3)=(0,−2)`, `t(−2)=(2,0)` | type `ω²⊕1`, `Ind_B(x²⊗1)`: `Sym²`, `Sym²⊗det²`; dims `3+3=6` | Agree; the sentence is needed and true |
| §5.7: 1-deep puts `sw^{−1}(ω−ν̄)` in `Λ_W^{μ−η}` | general; `p=17` Check 1; `p=5` above | `1<⟨μ−sw^{−1}ν,α^∨⟩<p−1`, shift by `{−1,0,1}`: `0<⟨·⟩<p`, i.e. `0≤r+ω′≤p−2` | BHHMS23 proof of Prop. 2.4.3 (line 736–738): the same inequality | Agree; none |
| §5.7: multiplicity one (new locator) | `f=1` cuspidal, `p=17`; principal series | `2^f` values of an injective `t`; `5+11=16`, `6+12=18` | BHHMS23 p. 27 (lines 1282–1284): irreducible `E[GL₂(k)]`-modules residually multiplicity-free | Supported; previous finding repaired |
| §5.7 route: DL21 Proposition 2.15, p. 14 (new locator) | DL21 lines 901–929, printed page 14 | formula quoted by BHHMS23's proof; "`η`-shift" | DL21: `t′_μ(ω′)=w̃′·(μ−η+ω′)`, BHHMS23: `w̃′·(μ+ω′)`; `JH(R_w(μ−η+ν))={F(t_μ(−η+ν+wω_J))}` | Agree; previous correction repaired |
| §5.7: `Λ_W^λ`, `t_λ` for every base point (BHHMS23 §2.4, pp. 15–16) | BHHMS23 lines 683–708 | §3.2's range `0≤r_i+ω_i≤p−2` and two branches | `Λ^μ_W` for `μ∈X*(T)`: `0≤⟨μ̄+ω,α^∨⟩<p−1`; equation (14), same branches, parity at `j+1` | Agree; none |
| §5.7: identification with LLHL19's `R_w(μ)` | LLHL19 (arXiv v4) Cor. 2.3.5 | "Corollary 2.3.5, p. 15", regular types | line 549, between printed pp. 15 and 16; regular = distinct characters (Def. 2.2.9) | Agree; none |
| §5.4 (cited by §5.7 for lattice independence; sampled target) | BHHMS23 p. 27 | `[L⊗P̃_σ : V]=[V̄ : σ]`, left side lattice-free | proof of Lemma 4.1.2, last paragraph, printed p. 27 | Agree; none |
| §3.2 (cited by §5.7; sampled target) | `λ=(5,0)`, `ω=−1`, `p=17` | `(0,−11)` | equation (14), p. 16: `(b−1−n, a+n+δ−p+1)=(0,−11)` | Agree; none |
| `exists_coind_approximation_of_lattice` (one word changed) | elaboration at the pins | `continuous_subtypeVal` | elaborates; statement unchanged; no deprecation warning | Previous format note repaired |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.7 | PadicLocalLanglandsForGL2Qp §4.12 | yes, added at this head | yes: `Ind(θ₁⊗θ₂)` and `Θ(θ)` for every finite `F`, geometric Artin maps, twist rule, lattice-independent reduction | coefficient hypothesis met by §5.7's `(p^{2f}−1)`-st roots of unity |
| Layer 5 Dependencies | PadicLocalLanglandsForGL2Qp §4.12 | yes | yes | names only what §5.7 needs |
| Supplier contracts, the §4.12 bullet | PadicLocalLanglandsForGL2Qp §4.12 | yes | yes: matches §4.12's types, twist rule and reduction | no statement or instruction in it |
| Downstream consumers | LocalGaloisDeformationRingsPartII §0.5 | yes, at this head | its statement and dependency line cite §§3.1, 3.2, 3.4, 5.7 | true |

- Earlier remarks: R01 (multiplicity locator) repaired by "each with multiplicity one (BHHMS23, last paragraph of the proof of Lemma 4.1.2, p. 27)"; C01 (wrong source for the formula) repaired by "(DL21, Proposition 2.15, p. 14), which the proof of BHHMS23 quotes", with a DL21 reference entry; C02 (domain of `t_{μ−η}`) repaired by the sentence "given by the formulas of §3.2 for every base point, regular or not"; N01 repaired in `Suggested.lean` line 239. C03 and C04 lie in untouched text and are not repaired; they stand as C01 and C02 above.
- Source locators checked against the text: 8 (BHHMS23 §2.4 pp. 15–16, equation (14), Proposition 2.4.3 and proof p. 16, proof of Lemma 4.1.2 p. 27; DL21 extension graph and Proposition 2.15 p. 14; LLHL19 Corollary 2.3.5 p. 15). Seeded sample: of its targets only §3.2 and §5.4 lie in text the change affects (§5.7 cites both); both checked, rows above.
- Cross-roadmap citations resolved: 4 (table above); PadicLocalLanglandsForGL2Qp and LocalGaloisDeformationRingsPartII are unchanged since the head the previous review read.
- Record: 59 insertions, 1 deletion; no heading, layer, item or Lean declaration removed or renumbered; §5.7 ends Layer 5 before its Examples and the id was unused on `main`.
- Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214) and nothing else. No Lean declaration added, so no padding probe was due; the elaborated signatures are unchanged.
- Pull request text: what it says of this folder agrees with this head (one unit §5.7 ending Layer 5; one line of `Suggested.lean`; six tokens kept, `ext1-finite-length-into-compact-induction` not closed; 24 README files). The other open pull request that edits this roadmap conflicts with this one only in another folder's README, not here.
- Downstream use: LocalGaloisDeformationRingsPartII §0.5, `JH(σ̄(τ))` for `τ = τ(sw^{−1}, μ − sw^{−1}ν)`, 6 clauses: `σ(τ)` as an inflation → PadicLocalLanglandsForGL2Qp §4.12 and §5.7's `R_s(ν)`; the constituents and multiplicities → §5.7; `t_{μ−η}`, `Σ` → §3.2 as extended in §5.7; 1-deep → §3.1; lattice independence → §5.4; `ν ∈ η + Λ_R` → §5.7's `ν_j = (1 + n_j, −n_j)`.

Overlap check: read ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, LocallyAnalyticRepresentationsOfLocalGroups and SmoothRepresentationsOfLocalGroups (open, by vocabulary), and HilbertModularVarietiesAndShimuraCurvesPartII and LocalGaloisDeformationRingsPartII (`main`); the reduction of generic tame types of `GL₂(k_F)` has one owner, this roadmap's §5.7, which LocalGaloisDeformationRingsPartII §0.5 cites; nothing else shared.

Source independence: changed passages only; 7 passages compared (the definition of `R_s(ν)`, the statement, the sentence on base points, the route, the two API bullets, the §4.12 contract bullet) with 3 sources (BHHMS23 §2.4 and p. 27, DL21 p. 14, LLHL19 §2.3), none shared beyond formulas and standard terms; largest share of the changed passages' locators BHHMS23, 3 of 5 (BHHMS23 also has the largest share in the whole README); arrangement not compared, no layer added, removed or reordered.

Research link: §5.7 is the reduction formula for generic tame types of `GL₂(k_F)` that Breuil–Herzig–Hu–Morra–Schraen (BHHMS23, Proposition 2.4.3) use for multi-type deformation rings and the Gelfand–Kirillov bound for mod `p` cohomology of Shimura curves, resting on Dotto–Le (DL21) and Le–Le Hung–Levin (LLHL19); from the README summary and BHHMS23 §§2.4, 4.1.

## Not verifiable

- Diamond 2007, Propositions 1.1 and 1.3 (residual multiplicity-freeness), not among this roadmap's sources and not read; taken from BHHMS23, p. 27, which is the locator §5.7 gives.
- Herzig 2009, Appendix, Theorem 3.4, on which DL21's proof of Proposition 2.15 rests, not read; §5.7 cites DL21's statement only.

## Source issues

- none

## For the human reviewers

- none
