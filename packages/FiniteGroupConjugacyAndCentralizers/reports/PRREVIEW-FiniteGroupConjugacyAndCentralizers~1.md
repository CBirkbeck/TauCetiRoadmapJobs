# Review of FiniteGroupConjugacyAndCentralizers (pull request #5469 at d99c949)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The folder has no `Suggested.lean`, although its headline theorems are statable against Mathlib today; the Frobenius-complement claim of §0.2 case 3 is false when the kernel or the complement is trivial; and §§1.1 and 3.5 restrict to six fields (and to q=7) class and centralizer theorems whose written proofs are uniform in q. Every order, class size, centralizer type and value of κ in the catalogue was recomputed and agrees. There are three small corrections and two format notes, and two points for the human reviewers.

## R01 (P1) — The folder has no `Suggested.lean`, so the roadmap has no acceptance test and nothing was built, although its headline theorems are statable at the pins.

`TauCetiRoadmap/FiniteGroupConjugacyAndCentralizers/` holds only `README.md` and `metadata.toml`. Without the Lean file there is no targeted build, and none of the automatic checks of the folder could run on this head; an implementer also has no formal statement to match the prose against.

The headlines need nothing beyond Mathlib. The following elaborates at the pin with `sorry` as the only warning (imports `Mathlib.GroupTheory.ClassEquation`, `Mathlib.GroupTheory.SpecificGroups.Alternating`, `Mathlib.Algebra.BigOperators.Finprod`):

```lean
noncomputable def kappa (G : Type*) [Group G] : ℕ :=
  ∑ᶠ c : ConjClasses G, Nat.card (ConjClasses (Subgroup.centralizer {Quotient.out c}))
theorem card_le_of_card_conjClasses_le (G : Type*) [Group G] [Finite G] (K : ℕ)
    (h : Nat.card (ConjClasses G) ≤ K) : Nat.card G ≤ K ^ 2 ^ (K - 1) := sorry
theorem kappa_ge_of_ten_le (G : Type*) [Group G] [Finite G]
    (h : 10 ≤ Nat.card (ConjClasses G)) : 3 * Nat.card (ConjClasses G) + 21 ≤ kappa G := sorry
theorem kappa_alternatingGroup_seven : kappa (alternatingGroup (Fin 7)) = 74 := sorry
```

The smallest change: add `Suggested.lean` in the house form, stating the order bound of §0.1, the bound `κ(G)≥3k(G)+21` of §0.3 and a few of the catalogue's values of κ on Mathlib's own carriers (`alternatingGroup (Fin 7)`, `Matrix.ProjectiveSpecialLinearGroup (Fin 2) F`, `DihedralGroup n`), with the one definition of κ they need; name in its docstring any headline that is not statable.

## R02 (P2) — In §0.2 case 3 the claim that `C` is a Frobenius complement with kernel `K` fails when `K` or `C` is trivial.

Case 3 (lines 107–118) takes "a finite abelian group" `K` and "a finite group" `C` acting fixed-point-freely and asks to "Prove that `C` is a Frobenius complement in `G` with Frobenius kernel `K`, in the sense of CharacterTheory §8.1". That section defines `TauCeti.IsFrobeniusComplement H` as proper, nontrivial and trivial-intersection. With `K=1` the hypothesis holds vacuously and `C=G` is not proper; with `C=1` it holds and `C` is trivial. The roadmap itself meets both boundaries ("The trivial kernel would give C₃", §3.2; "H=1 would give C₅", §3.4(e)).

The class and centralizer formulas of case 3 are true in both degenerate cases (`K=1`: `k=k(C)`, `κ=κ(C)`; `C=1`: `k=|K|`, `κ=|K|²`), so only the Frobenius sentence needs the hypothesis: "If moreover `K` and `C` are nontrivial, prove that `C` is a Frobenius complement …". A negative-control Check (`K=1`, `C=C₃`: `C=G` is not a complement) would pin it.

## R03 (P2) — §1.1 and §3.5 state for six fields, and for q=7, class and centralizer theorems that their own proofs establish for every q.

The argument of §1.1 ("One PSL₂ model and complete matrix-class argument", lines 233–254) never uses the value of q: it gives, for every prime power q, the classes of `PSL₂(F_q)`, `k=(q+5)/2` for odd q and `k=q+1` for even q, and each centralizer (`(F_q,+)`, `C_(n_s)`, `C_(n_n)`, and the dihedral group of order `2n` at the involution). The target, however, is only "For each of these six fields" (line 230). The same holds for `PGL(2,7)` in §3.5, whose eigenratio argument is that of `PGL₂(F_q)`, q odd, with `k=q+2`. A roadmap states the general theorem and specialises it; here an implementer would prove six instances of one statement and the library would lack the statement. §0.2 already does this correctly for the product, inversion and Frobenius families.

I checked the general statements on values outside the catalogue: `PSL₂(F₃)≅A₄` gives `(3+5)/2=4`, `PSL₂(F₂)≅S₃` gives `2+1=3`, `PSL₂(F₁₇)` gives 11; `PGL₂(F₃)≅S₄` gives 5 and `PGL₂(F₅)≅S₅` gives 7, the class numbers §3.3 computes for `S₄` and `S₅`.

The smallest change: make the target of §1.1 the theorem for every finite field (class representatives, `k`, the four centralizer types, with their hypotheses on the parity of q and on `q mod 4`), keep the six tables as its specialisations, and do the same for `PGL₂(F_q)`, q odd, in §3.5 with the table at q=7 as its instance. The small cases q=2,3 then serve as Checks.

## C01 — §0.1 gives no source for the order bound and the finiteness theorem.

Every other section cites the literature it rests on; §0.1 (lines 66–87), a headline, cites none. The finiteness of the groups with a given class number is Landau's theorem, and the explicit bound is the standard effective form of his argument. Add the reference with its locator to §0.1 and to References.

## C02 — The Summary names what the roadmap serves only in its second paragraph.

The roadmap is a supplier: its catalogue exists for the rank count of HopfBraidingAndDoubles §3.8 (the 33 models with `κ≤50`), and §0.1 for QuasiHopfAlgebrasAndTwists §4.4. The opening two sentences describe the catalogue and do not say this; the second paragraph does ("It feeds HopfBraidingAndDoubles …"). Moving that clause to the opening sentences would let a reader place the catalogue at once.

## C03 — The description and the supplier contracts disagree on which sections of CharacterTheory are used, and the description does not say that there is no Lean file.

The description says the roadmap builds on "CharacterTheory §§8.1, 9.1", and every `*Needs:*` line cites only those two; the contract under "From CharacterTheory" (line 1548) says "Sections 8.1–8.2 supply `TauCeti.IsFrobeniusComplement`, the Frobenius kernel and its complement property", all of which are in §8.1. Write "Section 8.1" there. Once R01 is repaired, the description should also say that the folder carries `Suggested.lean` and which headlines it states.

## N01 — The "Authorship and sources" paragraph narrates the drafting.

"drafted with **sol 6.1** as part of HopfBraidingAndDoubles, and reorganized into this roadmap" (lines 32–36) is history that a reader a year from now cannot use; the credit itself is welcome. The description already carries the attribution; the README would read better with the credit and without the history.

## N02 — Wording slips.

§1.2, line 363: "The fixed subgroup fixed subgroup of τ". §1.1, line 254: "checked against Landauer" is a note on the drafting, not mathematics.

## Questions for the author

- §§3.1–3.4 are, by the README's own account, Theorems 1–4 of [VLsocle86] in order, and their subsections carry that paper's case letters (a)–(g), including cases that contribute no model ("Case (b): only the trivial auxiliary factor fits"). Is the division of Layer 3 the source's? I could read only the bibliographic record of that article, not its text. If it is, a division by the mathematics (inversion extensions, Frobenius groups by complement, almost simple groups, central extensions) with the α value as a column would be the roadmap's own.
- The References say the texts of [VLsocle86] and [VLproperties86] "were not read". The reported statements (for example the class formula `k=6+(5h−3)/2` in §3.3(b), and the inequality `d≥1+3(β−1)+α` in §3.5) are used only in remarks; can you confirm them at their locators, or drop the formulas that no target uses?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.1 order bound | K=1; S₃ (k=3); induction step | K=1: `|G|≤1`; S₃: 6≤3⁴=81; `d_j≤(k−j+1)k^(2^(j−1)−1)≤k^(2^(j−1))` | true | C01 |
| §0.2 case 2 | S₃; H=1,m=4; H=C₃,m=4 | 3, κ=8; C₄: k=4; B₃: k=6, κ=32 | true | none |
| §0.2 case 3 | A₄; K=1; C=1 | k=4, κ=14; formulas give k(C), κ(C); Frobenius claim fails | formulas true, Frobenius claim false at boundary | R02 |
| §0.2 case 4 | n=2, n=4, n=12 | V₄: k=4; D₈: k=5, κ=22; k=9, κ=86 | true | none |
| §0.3 ℓ values | z from `3/4≤(5−z)/(2z)` | z≤2, g≤8; k≤4 gives z≤1.6, contradiction; D₈ attains 8 | true | none |
| §0.3 κ bound | counts `≤ℓ(j)−1`: 1,2,3,7 | sorted lower bounds 2,3,4,5,5,5,5,6,6 sum 41; `k+41+2(k−10)=3k+21` | true | none |
| §0.4 table | all (α,k) with k≤9 | β≤k−α−1: (5,7)→1; (5,8)→2; (5,9)→3; (6,8)→1; (6,9)→2; (7,9)→1 | true | none |
| §1.1 tables | q=5,7,9,11,13,8 | class sums 60,168,360,660,1092,504; κ=22,32,44,58,74,74 | true | R03 |
| §1.1 primitive roots | 2,3,1+i,2,2 | orders 4,6,8,10,12 | true | none |
| §1.2 A₇ | eight even cycle types; K | sizes sum 2520; k(K)=(48+120+48)/24=9; κ=74 | true | none |
| §1.3 | κ list | 22,32,44,58,74,74,74 | true | none |
| §2.1 | abelian groups of order ≤9 | 1+1+1+2+1+1+1+3+2=13 | true | none |
| §2.2 | D₈,Q₈,D₁₆,Q₁₆,SD₁₆ | κ=22,22,46,46,46; `(aⁱt)²=a⁴ⁱ` in SD₁₆; involutions 5,1,9,1,5 | true | none |
| §3.1 | h=3,…,15 | `(h²+7)/2`=8,16,28,44,64,88,116; commutator `v²` | true | none |
| §3.2 | F₄,F₇,F₁₃,F₁₆,F₁₉; B,E | `(h²+26)/3`=14,25,65,94,129; 2³,3³,7³≡1; `2h²+14`=32,64 | true | none |
| §3.3 | C₃×S₃; C₄ complements; S₄,S₅ | 72; `(h²+63)/4`=22,36,58,88; 21; 39 | true | none |
| §3.4 | (c),(d),(e),(f) | 56; 44; `(h²+124)/5`=49,76; `(h²+175)/8`=32,100; AB=−BA, a²+b²=−1 at p=3,5 | true | none |
| §3.5 M(9) | class sizes; `x²`, `yxy` | 1+80+45+90+144+180+90+90=720; `x²=a(ξ)⁻¹`, `yxy=x³`; κ=57 | true | none |
| §3.5 PGL(2,7) | N, norm, sizes | N=[[1,5],[2,1]], norm 5; sum 336; κ=65; α=4 | true | R03 |
| §3.6 | ten rows | match §§2.2, 3.3, 3.5 | true | none |
| §3.7 | p=7,13,19; SL₂(F₃) | 3³,4³,8³≡−1; `(h²+215)/6`=44,64,96; `tAt⁻¹=B`, `tBt⁻¹=AB`; κ=42 | true | none |
| §3.8 | GL₂(F₃), C₂³⋊C₇, S₃², D₂₄ | 2+16+12+18=48, κ=56; 58; 64; 86 | true | none |
| 33 models with κ≤50 | whole catalogue | exactly 33 entries have κ≤50, the count of [CGR] Theorem 2 | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | CharacterTheory §8.1 | yes | yes | definition requires proper and nontrivial (R02) |
| 0.4 | FiniteGroupInvariants §§0.3, 0.7 | yes | yes | trivial intersection and socle as join |
| 1.1 | CharacterTheory §9.1 | yes | yes | four class families with centralizer sizes |
| 1.3 | FiniteGroupInvariants §0.7 | yes | yes | socle of a simple group is the group |
| 2.1 | FiniteGroupInvariants §0.9 | yes | yes | invariant factors, uniqueness |
| 3.1 | FiniteGroupInvariants §§0.3, 0.7 | yes | yes | |
| 3.2 | CharacterTheory §8.1; FiniteGroupInvariants §§0.3, 0.7 | yes | yes | |
| 3.3 | CharacterTheory §8.1; FiniteGroupInvariants §§0.3, 0.7 | yes | yes | |
| 3.4 | CharacterTheory §8.1; FiniteGroupInvariants §§0.3, 0.7 | yes | yes | |
| 3.5 | CharacterTheory §9.1; FiniteGroupInvariants §§0.3, 0.7 | yes | yes | |
| 3.7 | CharacterTheory §8.1; FiniteGroupInvariants §§0.3, 0.7 | yes | yes | |
| 3.8 | CharacterTheory §9.1; FiniteGroupInvariants §§0.3, 0.7 | yes | yes | |

- Source locators checked against the text: [CGR] Theorem 2 (printed p. 13), the ℓ values and the counting argument (printed p. 14), formula (2.25); [PS20] definition (pp. 1–2), Tables 1–2 (pp. 4, 6), class count (p. 6), notation remark (p. 1); [VLnil85] Examples on p. 212, Theorem 2 and Examples 1–2 on p. 213 (`d₄(p)=2p²−1`, `d₅(2)=11`, Hall–Senior and Rodemich). All agree with the README.
- Library declarations opened at the pin: `sum_conjClasses_card_eq_card` (`Mathlib/GroupTheory/ClassEquation.lean`), `MulAction.card_orbit_mul_card_stabilizer_eq_card_group`, `commGroupOfCyclicCenterQuotient`, `DihedralGroup.card_conjClasses_odd`, `Equiv.Perm.card_isConj_eq`, `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`, `alternatingGroup.isSimpleGroup`, `TauCeti.IsFrobeniusComplement`, `TauCeti.card_conjClasses_GL2`: all exist.
- Cross-roadmap citations resolved: 5 sections of 2 suppliers, both on main; consumers HopfBraidingAndDoubles §§3.7–3.8 and QuasiHopfAlgebrasAndTwists §4.4 cite §§0.1, 0.3 and the model sections, and restate neither bound.
- Dependency check: `depcheck: 170 roadmaps, 1170 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the pull request's own folders.
- Elaboration: there is no `Suggested.lean` to elaborate; the probe of R01 elaborates with `sorry` as the only warning.
- Downstream use: HopfBraidingAndDoubles §3.8 rank count, 3 clauses: κ as `Σ k(C_G(g))` → Conventions; the 33 models with centralizers → §§1.1, 1.3, 2.1, 2.2, 3.1–3.4, 3.7; `κ≤50 ⇒ k≤9` → §0.3. QuasiHopfAlgebrasAndTwists §4.4, 1 clause: order bound → §0.1.
- Overlap check: read GlaubermanZStar, FiniteTwoTransitiveGroups, OddOrderTheorem; nothing shared (none states class tables, centralizers or the class-number order bound; `PGL₂` there appears only as a permutation group).
- Filed text: none found.

Source independence: 8 passages compared with 3 sources (CGR, PS20, VLnil85), none shared; largest share VLsocle86, 7 of 19 bracketed citations; its text and contents could not be read, so the arrangement of Layer 3 was not compared with it.

Research link: the catalogue and `κ(G)=Σ k(C_G(g))` are the count of primaries in Coste–Gannon–Ruelle (2000), Theorem 2 and (2.25), which rests on the classification by class number of Vera López and Vera López (1985, 1986); from the README's References and the text of CGR.

Scope: mainstream mathematics — finite group theory; Vera López, Rend. Sem. Mat. Univ. Padova 73 (1985), verified on Numdam; Vera López, Rev. R. Acad. Cienc. 80 (1986), record verified on EuDML; Coste–Gannon–Ruelle read as arXiv hep-th/0001158v2, journal not verified; Israel J. Math. 51, 56 cited by DOI, not opened. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- [Landauer], printed p. 3 and Table I: the thesis is on a host the sources service does not classify; the list of seven simple groups agrees with the class numbers computed in §§1.1–1.2.
- [VLsocle86] and [VLproperties86]: only the bibliographic records could be read; Theorems 1–4, Lemma 4, Theorem 2 and the Corollary were not checked at their locators.
- [VL85], [VL86]: cited by DOI, paywalled, not opened.

## Source issues

- **Error** in CGR at Theorem 2, printed p. 13: the source says the dihedral group of order 18 has 43 primaries; it should be 44, from `(m²+7)/2` at m=9; affects a stated result.
- **Error** in CGR at Theorem 2, printed p. 13: the source says `Z₂×S₃` has 44 primaries; it should be 32, the product `4·8`; affects a stated result.
- **Error** in CGR at Theorem 2, printed p. 13: the source says the Frobenius group `Z₇⋊Z₃` of order 21 has 32 primaries; it should be 25, from `5+7+7+3+3`; affects a stated result.
- **Error** in CGR at Theorem 2, printed p. 13: the source says `PSL₂(F₇)` has 35 primaries; it should be 32, from `6+5+3+4+7+7`; affects a stated result.

## For the human reviewers

- Not tested: the source cited most, [VLsocle86], could not be read; whether §§3.1–3.4 and their case letters reproduce the arrangement of its Theorems 1–4 was not compared (README lines 513–1035).
- Licence: the README links two articles on `dmle.icmat.es` and a thesis on `thesis.caltech.edu`, hosts the sources service does not classify; their status as legal copies was not settled.
