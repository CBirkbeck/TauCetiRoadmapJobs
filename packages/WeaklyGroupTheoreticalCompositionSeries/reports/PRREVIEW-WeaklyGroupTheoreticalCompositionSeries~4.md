# Review of WeaklyGroupTheoreticalCompositionSeries (pull request #6976 at 578c698)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The induction step of 2.1 takes from §0.4 a fusion category whose centre is the common smaller term, but §0.4 as stated only handles a category `D` that is already given; the pull request commits eight compiled Python files outside the roadmap folder; and §0.5 defines normal Hopf subalgebras and their quotients a second time beside ExactSequencesOfTensorCategories §1.3. Of the previous review's five findings four are repaired and one (the central-step theorem) is repaired except for the point above. There are three small corrections and two format notes, none blocking; one point about the two open suppliers is left for a human.

## R01 (P2) — Section 2.1 obtains "the fusion category whose centre is the common smaller central term" from the reverse direction of §0.4, which does not produce one

In the centralizing case the two series are compared through `Z(C)⁰_{G×L} ≃ (Z(Cₙ₋₁))⁰_L`, and the induction needs a fusion category `D₀` with a braided equivalence `Z(D₀) ≃ Z(C)⁰_{G×L}`, so that a composition series of `D₀` followed by the step `Rep(L) ⊂ Z(Cₙ₋₁)` is a central series of `Cₙ₋₁` in the sense of §0.2. Section 2.1 says (line 350) "Use §§1.1–1.4 and the reverse direction of §0.4 to construct the fusion category whose centre is the common smaller central term". But both bullets of §0.4 (lines 166–170) quantify over a given pair `C, D`, and its reverse direction starts from "a specified braided equivalence `(E′)_G≃Z(D)`": it turns a known `D` into a graded category, and yields nothing when only the Tannakian `Rep(L) ⊂ Z(Cₙ₋₁)` is known. An implementer of 2.1 therefore has no target that gives `D₀`. The same existence is what Etingof–Nikshych–Ostrik use in the "if" half of their Proposition 4.2 (ENO line 576), and the source's proof of Theorem 4.4 passes over it silently (Natale line 472).

The smallest change: add to §0.4 the existence statement — for a fusion category `C` and a Tannakian `E ≃ Rep(G)` in `Z(C)` there are a fusion category `D` and a braided equivalence `(E′)_G ≃ Z(D)`, with `C` Morita equivalent to a faithful `G`-extension of `D` — with its route ([ENO] Proposition 2.9(i) after replacing `C` by a Morita-equivalent category in which `E` maps to `Vect`, as in the proof of Theorem 1.3), and cite that statement in 2.1. Section 2.1 should also say that `D₀` is weakly group-theoretical (closure under Morita equivalence and fusion subcategories, FusionArithmeticAndLifting §0.2) so that §0.3 gives it a composition series.

## R02 (P2) — The pull request adds eight compiled Python files under `.github/scripts/__pycache__/`

The head commit adds `gen_goals`, `gen_umbrella`, `roadmap_ids` and `section_fingerprints` as `.cpython-312.pyc` and `.cpython-39.pyc` under `.github/scripts/__pycache__/` (`git diff --stat origin/main...HEAD` outside the roadmap folder lists exactly these eight files). They are build residue of a local run of the repository's scripts, lie outside the roadmap folder, and do not belong in the repository. Remove them from the branch.

## R03 (P2) — Section 0.5 defines normal Hopf subalgebras and Hopf quotients, which ExactSequencesOfTensorCategories §1.3 already defines

Section 0.5 opens (lines 199–201) "define a normal Hopf subalgebra by stability under both adjoint actions and form the Hopf quotient `H/HA⁺`", and then says the Hopf exact sequences it reads come from ExactSequencesOfTensorCategories §1.3. That section, at its open head, already has "define normal Hopf subalgebras by stability under the left and right adjoint actions, normal Hopf ideals and the categorical kernel/cokernel of Hopf maps" and the exact sequences `K→H→H′`. The object then has two owners, and the two definitions can drift (the supplier's is for Hopf algebras with bijective antipode, this one for finite-dimensional ones).

The smallest change: in 0.5 replace "define … and form" by a sentence that takes normal Hopf subalgebras, the quotient `H/HA⁺` and exact sequences from ExactSequencesOfTensorCategories §1.3, and keep as owned here what is new: composition series and factors, their Jordan–Hölder theorem, the reduced convention, and the grading correspondence.

## C01 — The `*Needs:*` line of 0.3 still cites FusionExtensionsAndBrauerPicard §1.1, which the section no longer uses

That section is the isomorphism `BrPic(C) ≃ Aut_br(Z(C))`. Since 0.3 now builds the central series from §0.4, nothing in its statement or route uses it (line 158). Drop the item, so that 0.3 is not scheduled behind it.

## C02 — The description is written for an earlier head

"12 unresolved references to the separate suppliers #6418 and #6942, retained as merge dependencies": at this head no `*Needs:*` line names either supplier (they are named in prose and in the supplier contracts), and the section check reports nothing. The Sources paragraph names only Natale's article, while §§0.4–0.6 now rest on Etingof–Nikshych–Ostrik, Gelaki–Naidu–Nikshych, Gelaki–Nikshych and two further papers of Natale. Say that the roadmap owns the central-step theorem and the Hopf and bicrossed-product prerequisites, with these sources, and that the two open suppliers are cited in prose.

## C03 — `metadata.toml` lacks `core = true`

The roadmap is algebra (fusion categories); the neighbouring ConcreteFusionCategories and FusionExtensionsAndBrauerPicard, with the same topic `math.QA`, carry the key. Add the line after the topic.

## N01 — Process text in the README and the Lean docstring

Pull-request numbers and "still open" stand in thirteen places (lines 47–53, 103, 136, 154, 227, 288, 375, 397, 424, 455, 551, 554), with "When a supplier merges, its citations move…"; "Once the categorical series carrier lands" is in the module docstring; "prerequisite contracts added in §§0.4–0.6" and "Keep this endpoint correction as a source check" narrate the text's history. The roadmap names and section numbers alone say the same. (That the two suppliers are named in prose and not on the `*Needs:*` lines is understood: a name that is not in the tree is rejected there.)

## N02 — `Source:` sentences inside `*Needs:*` paragraphs

In 0.1–0.4, 0.6, 1.1–1.4 and 2.1–3.3 the source locators follow the needs in the same paragraph, where every sentence is read as a prerequisite. A line break before `Source:` separates them.

## Questions for the author

- Sections 0.5, 0.6 and 3.2 treat `Rep(H)` of a semisimple Hopf algebra as a fusion category with gradings and Morita witnesses. Which supplier section gives that carrier? The `*Needs:*` lines cite ConcreteFusionCategories §0.1 (pointed categories) and FusionExtensionsAndBrauerPicard §2.1 (components of a grading); a search of the READMEs on main for "semisimple Hopf" found nothing, but I did not search other phrasings.

## Verified sound

Previous findings at this head: R01 (trivial steps) repaired — "every `Gᵢ` is nontrivial", with the negative-control Check (lines 69–75, 97–100). R02 (central-step theorem) partly — §0.4 states it with witnesses, but only for a given `D` (R01 above). R03 (open suppliers) repaired in the form the checks admit — each consuming section names the supplier section in prose and the contracts list them; a probe copy with `FusionArithmeticAndLifting §0.2` on the `*Needs:*` line of 2.2 is refused as an unknown roadmap name. R04 (Hopf factors, bicrossed products) repaired — §§0.5–0.6 own them with sources (but see R03 above). R05 repaired — `QuasiHopfAlgebrasAndTwists §4.2`. C01–C03 and N02–N03 repaired; N01 partly (N01 above).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 composition iff factors simple | `Vect ⊊ Vec_{ℤ/2}`; `U/N = Gᵢ` simple, `N ⊆ G_D ◁ U` | trivial step now excluded; `G_D = N` or `U`, so no intermediate term | true | none |
| 0.1 coarsening | `q:G→Q`, `G=ℤ/4`, `ker q = ℤ/2` | neutral part `C_{ker q}=Vec_{ℤ/2}`, factors `ℤ/2, ℤ/2` | true | none |
| 0.2 dimension formula | `E ⊂ Z(Cᵢ)` nondegenerate | `FPdim (E′)_G = FPdim(Cᵢ)²/|G|² = FPdim(Cᵢ₋₁)²` | `FPdim Cᵢ = |G|·FPdim Cᵢ₋₁` | none |
| 0.2 length zero iff `Vect` | `n=0`; `n≥1`, `|Gᵢ|≥2` | `FPdim = 1`; `FPdim ≥ 2` | true | none |
| 0.3 induced central series | `Vec_{ℤ/2}` over `Vect` | `E=⟨e⟩` in the toric code, `E′=E`, `(E′)_G = Vect` | true | none |
| 0.4 (ENO Thm 1.3, Prop 2.9, Lemma 3.4; GNN Thm 3.5, Cor 3.7) | `G=1`; `C=Vec_{ℤ/2}`, `D=Vect` | Morita iff centres equivalent; as in 0.3 | matches sources; only for given `D` | R01 |
| 0.5 Hopf factors (HopfJH Def 1.1, Thm 1.2, Ex 4.6) | `H=k`; `kG`, `k^G` | source: `k` simple, length 1; reduced: empty; group and dual group algebras of factors | consistent with stated convention | R03 |
| 0.5 grading idempotents (GN Thm 3.8 proof) | `H=k^G` | `p_g=δ_g`, `Δ(δ_g)=Σ_{ab=g}δ_a⊗δ_b`, `S(δ_g)=δ_{g⁻¹}` | true | none |
| 0.6 matched pair, cocycles, `ω` (GT-Hopf (3.1)–(3.12)) | `a,b,c∈F`; `a,b,c∈Γ` | `τ_c(1,1)σ_1(b,c)=1`; `τ_1(a,b)σ_a(1,1)=1`; nine formulas agree with the source up to renaming | true | none |
| 1.1 (Prop 4.2, Lemma 2.3) | toric code, `E=⟨e⟩`, `D=⟨m⟩` | `m∉E′`, `F(m)` in degree 1 | consistent | none |
| 1.2 (Lemma 4.1) | `Z(Vec_{ℤ/p})`, `E={(0,χ)}`, `K={(a,0)}` | both neutral parts `Vect` | true | none |
| 1.3 (Lemma 4.3) | `L=1`; `L=G₁` | both sides `B_{G₁}⁰` | true | none |
| 1.4 (Lemma 2.4, Prop 2.5) | `E∩D_e=Vect` | `FPdim E_h=1`, `E` pointed, `H` cyclic of prime order, `H◁G` | true | none |
| 2.1 common refinement | `C=Vec_{ℤ/2×ℤ/3}`, `G=ℤ/3`, `L=ℤ/2` | `J=Rep(ℤ/6)`, common term `Vect`, `r=0`, `n=m=2` | true; `D₀` unprovided in general | R01 |
| 2.2 Jordan–Hölder (Thm 4.4) | `Rep(S₃)`, `Vec_{S₃}`; `Vec_{ℤ/4}` | `{ℤ/2,ℤ/3}` both; `{ℤ/2,ℤ/2}` | true | none |
| 2.3 solvable iff prime cyclic factors; central-step length | `Rep(S₃)`; `Rep(A₅)`; `Vec_{ℤ/4}` over `Vec_{ℤ/2}` | solvable; `{A₅}` not; `1+1=2` | true | none |
| 3.1 additivity (Cor 5.1) | `Rep(S₃)=(Vec_{ℤ/3})^{ℤ/2}`; `G=1` | `{ℤ/2}+{ℤ/3}`; `0+ℓ(D)` | true | none |
| 3.2 (Cor 5.2–5.3, Ex 5.4) | `n=5`; `n=6` | categorical `{A₅,ℤ/2}`, Hopf `4+1=5`; categorical `{A₆,ℤ/2}`, Hopf `2+Ω(6)=4` | as stated | none |
| 3.3 (opening of §5.4, Cor 5.5–5.6) | `Vec_{ℤ/2}` | `Z ≃ Vec_{(ℤ/2)²}` as fusion category: `{ℤ/2,ℤ/2}`, `2·1=2` | true | none |
| `FactorProfile`, `ofGroupCompositionSeries_eq` | elaboration; reading the proofs | all four theorems proved, marked as sanity checks; docstring names §§2.2, 2.3, 3.1, 3.3 as not statable | consistent with README | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | FusionExtensionsAndBrauerPicard §2.1 | yes | yes | components of a faithful grading |
| 0.1 | ConcreteFusionCategories §§0.1, 4.1 | yes | yes | `Vec_G^ω` |
| 0.1 (prose) | FusionArithmeticAndLifting §0.1 | yes, open head | yes | "Define extension towers" |
| 0.2 | TensorMoritaAndCentres §§3.1–3.3 | yes | yes | |
| 0.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 0.2 | BraidedFusionAndModularData §0.1 | yes | yes | centralizer |
| 0.2, 0.3, 2.2, 2.3, 3.1 (prose) | FusionArithmeticAndLifting §0.2 | yes, open head | yes | predicates, closure under extension and equivariantization |
| 0.3 | TensorMoritaAndCentres §§2.2, 3.2–3.3 | yes | yes | Morita transport |
| 0.3 | FusionExtensionsAndBrauerPicard §1.1 | yes | not used | C01 |
| 0.4 | TensorMoritaAndCentres §§2.2, 3.1–3.3 | yes | yes | |
| 0.4 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2 | yes | yes | |
| 0.4 | FusionExtensionsAndBrauerPicard §2.1 | yes | yes | |
| 0.4 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 0.5 | FusionExtensionsAndBrauerPicard §2.1 | yes | yes | gradings; `Rep(H)` carrier: question |
| 0.5 | ConcreteFusionCategories §0.1 | yes | partly | pointed case only |
| 0.5, 3.2 (prose) | ExactSequencesOfTensorCategories §1.3 | yes, open head | yes | also defines what 0.5 defines; R03 |
| 0.6 | ConcreteFusionCategories §§0.1, 4.1 | yes | yes | |
| 0.6 | TensorMoritaAndCentres §§1.1–1.2, 2.2 | yes | yes | dual category, Morita witness |
| 1.1 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2 | yes | yes | |
| 1.1 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 1.1 (prose) | ExactSequencesOfTensorCategories §§0.1–0.2, 1.1 | yes, open head | yes | normality, kernel, `Rep(G)→C^G→C` |
| 1.2 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.2; BraidedFusionAndModularData §0.1 | yes | yes | |
| 1.3 | TensorGroupActionsAndEquivariantization §§2.1–2.2, 3.1–3.2; FusionExtensionsAndBrauerPicard §4.1 | yes | yes | |
| 1.4 | TensorGroupActionsAndEquivariantization §§3.1–3.2; FusionExtensionsAndBrauerPicard §§2.1, 4.1 | yes | yes | |
| 2.1 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 2.2 | TensorMoritaAndCentres §§2.2, 3.2–3.3 | yes | yes | |
| 2.3 | TensorMoritaAndCentres §2.2 | yes | yes | |
| 3.1 | TensorGroupActionsAndEquivariantization §§1.1, 1.3 | yes | yes | crossed product, Morita comparison |
| 3.1 | FusionExtensionsAndBrauerPicard §4.2 | yes | yes | |
| 3.2 | ConcreteFusionCategories §§0.1, 4.1 | yes | yes | |
| 3.3 | PivotalSpherical §§6.4, 11.1–11.4 | yes | yes | Deligne product, fusion centre |
| 3.3 | TensorMoritaAndCentres §§3.1–3.3 | yes | yes | |
| 3.3 | QuasiHopfAlgebrasAndTwists §4.2 | yes | yes | proves `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)` |

- Source locators checked against the text: all sixteen sections; 24 numbered items in five sources (Natale arXiv v2; ENO Theorem 1.3, Proposition 2.9, Lemma 3.4, Proposition 4.2; GNN Theorem 3.5, Corollary 3.7; GN Theorem 3.8; HopfJH Definition 1.1, Theorem 1.2, Examples 4.6, 4.7, 5.15; GT-Hopf Theorem 1.3, §§3–4).
- Library declarations opened at the pin: `TauCeti.GroupCompositionSeries`, `.extension`, `.jordan_holder`, `.factors`, `.card_factors`, `.factors_eq`, `.factors_add`, `TauCeti.compositionFactors`, `TauCeti.compositionLength` (`TauCeti/GroupTheory/CompositionSeries/`), `TauCeti.IsoClass` (`TauCeti/Algebra/Category/Grp/FiniteGrp.lean`). No fusion-category, Tannakian-subcategory or de-equivariantization carrier was found at the pins.
- Cross-roadmap citations resolved: 33 rows above; section headings read on main for all, content opened this round for QuasiHopfAlgebrasAndTwists §4.2, ConcreteFusionCategories §0.1, FusionExtensionsAndBrauerPicard §§1.1, 2.1, 4.1, and the two open suppliers at their heads.
- Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: no error, no warning, no `sorry`; the five elaborated types agree with the README (no section variables involved).
- Automatic checks: two failed and both are real — pull-request numbers in the README (N01) and files outside the folder (R02).
- Downstream use: Jordan–Hölder theorem 2.2 (README summary), 7 clauses: fusion category over `k` → PivotalSpherical Layers 6, 11; weakly group-theoretical → FusionArithmeticAndLifting §0.2; central step → 0.2 with TensorGroupActionsAndEquivariantization §3.2, BraidedFusionAndModularData §0.1; simple factors → Mathlib `IsSimpleGroup`; equivalence of factor families → 0.2, `Multiset TauCeti.IsoClass`; existence of a series → 0.3, 0.4; induction on the smaller common term → no provider for its fusion category (R01).
- Downstream use: additivity 3.1, 3 clauses: profile → 2.2; extension is a central step → 0.4; equivariantization Morita to crossed product → TensorGroupActionsAndEquivariantization §1.3. Twisted-double criterion 3.3, 2 clauses: `Rep(D^ω(G)) ≃ Z(Vec_G^ω)` → QuasiHopfAlgebrasAndTwists §4.2; Morita invariance → 2.2 with TensorMoritaAndCentres §3.3.

Overlap check: read FusionArithmeticAndLifting, ExactSequencesOfTensorCategories, BraidedFusionWittAndCores, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization; shared: normal Hopf subalgebras and quotients, owner ExactSequencesOfTensorCategories §1.3 (R03); extension towers and the predicates, owner FusionArithmeticAndLifting §§0.1–0.2, consumed here; nothing else. Matched pairs, bicrossed products, Hopf composition series and the central-step theorem have no other owner on main or at those heads.

Source independence: 12 passages compared with 5 sources, none shared beyond formulas and standard terms; largest share Natale (arXiv:1506.00250), 21 of about 30 locators; contents compared with Natale: Layer 0 joins its §§2.1, 3 with material of four other papers, Layer 1 joins §2.3 with the lemmas of §4, Layer 2 joins Theorem 4.4 with the opening of §5; the order is forced by the `*Needs:*` lines of 2.1 and 3.1–3.3: independent.

Research link: the headline is Natale's Jordan–Hölder theorem (Math. Z. 283, 2016) for the weakly group-theoretical categories of Etingof–Nikshych–Ostrik (Adv. Math. 226, 2011); its factors give a necessary condition for braided equivalence of twisted doubles. Rests on the source, §§1 and 5.

Scope: mainstream mathematics — headline targets are in S. Natale, Mathematische Zeitschrift 283 (2016), 367–379 (venue verified in Crossref in the previous round; text read on arXiv); notions from Etingof–Nikshych–Ostrik, Adv. Math. 226 (2011), per the source's bibliography. No cited author is the pull request's author. No carrier at the pins; suppliers are roadmaps on main.

## Not verifiable

- The section pointers into Etingof–Gelaki–Nikshych–Ostrik (§§4.14, 7.12, 8.20, 9.6–9.8) carry no statement of the README and were not opened.
- The results Natale's proofs import (Drinfeld–Gelaki–Nikshych–Ostrik Theorem 5.11, Corollary 4.31, Lemma 4.32; Müger Proposition 7.7) were read only as she quotes them.
- The 3-cocycle identity for the Kac cocycle of 0.6 was not computed in general; only its formula and its two restrictions were checked.
- The numbering of the published versions against the arXiv versions cited was not compared.

## Source issues

- **Gap** in Natale at Definition 3.1 and Lemma 3.2, printed p. 7: the source allows non-strict inclusions and arbitrary factor groups, so a trivial step refines any series; it should be that factor groups are nontrivial; affects a stated result.
- **Misprint** in Natale at Definition 3.5, printed pp. 8–9: the source says equivalence is a bijection of the index sets starting at 0; it should be a bijection of the steps 1 to n with 1 to m; affects nothing.
- **Misprint** in Natale at the proof of Theorem 4.4, printed p. 11: the source says the neutral part for `L` is the centre of the term of index n−1 of the second series; it should be index m−1; affects nothing.
- **Error** in Natale at the proof of Theorem 4.4, printed p. 12: the source says the common smaller term has r ≥ 1 composition factors; it should be r ≥ 0, since that term can be trivial; affects nothing.
- **Gap** in Natale at the proof of Theorem 4.4, printed pp. 11–12: the source says the common de-equivariantized term has a central series, without giving a fusion category of which it is the centre; it should be supplied by the existence form of the extension theorem; affects the proof.
- **Misprint** in Natale at §5.1 and Corollary 5.1, printed p. 12: the source says `D` is group-theoretical; it should be weakly group-theoretical, which is what the proof uses; affects nothing.
- **Error** in Natale at Example 5.4, printed p. 14: the source says, for n ≥ 5, the Hopf factors include the dual group algebra of the alternating group on n−1 letters; it should be n ≥ 6; affects nothing.
- **Misprint** in GT-Hopf (arXiv:math/0208054) at equation (3.9), printed p. 4: the source says the two normalisations at the identity take the arguments of the other cocycle; it should be σ at the identity of the acting group with arguments in F, and τ likewise with arguments in the other group; affects nothing.

## For the human reviewers

- The two suppliers FusionArithmeticAndLifting and ExactSequencesOfTensorCategories are open pull requests of the same author; they are named in prose and in the description's dependency block only, not on any `*Needs:*` line (README lines 47–53), so the merge order rests on that block.
