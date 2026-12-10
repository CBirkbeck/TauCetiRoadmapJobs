# Review of SmallRamificationAndAbelianVarietyBaseCasesPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `e63e000`. The change replaces four declared supplier gaps with citations of the new FiniteFlatGroupsAndIntegralPadicHodgeTheory sections §§R07.3.20, R07.3.21, R07.3.22 and R07.6.11. This review checked each of those sections against its use in §§1.7, 2.3, 2.5 and 2.6. It also checked the Fontaine93 locators of those sections, the dependency direction, the elaboration and the pull request's text. Each new section exists, states what the roadmap uses with hypotheses that cover the use (at p=7, r=3 and at c=1+r/(p−1)), and keeps the roadmap's orientation and weight conventions. Accepted with four small corrections and no format notes. Two of the corrections are about untouched or inherited text. One bookkeeping fact is left for the human reviewers.

## C01 — The ownership paragraph does not list the FiniteFlatGroupsAndIntegralPadicHodgeTheory sections that the change now cites

A reader who looks up who owns the weight-zero, rank-one and oriented-splitting statements, or the refined upper-break bound, will not find them under "Scope and ownership". The sentence beginning "General Fontaine–Laffaille categories, torsion functors, safe-range lattice equivalence and generic ramification criteria belong to FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.4–R07.3.17 and R07.6.2–R07.6.5" is at line 586. The changed needs lines of §§1.7, 2.3, 2.5 and 2.6 (lines 244, 344, 382, 400), the two dependency paragraphs (lines 270, 444) and the supplier contracts (lines 630–636) now consume §§R07.3.20–R07.3.22 and R07.6.11. Would add "R07.3.20–R07.3.22" and "R07.6.11" to that list.

## C02 — The description gives a reason for keeping `fl-acris-truncation` that this README contradicts

In the table of declarations not closed, the row for this roadmap says: "The presentation of `A_cris/p` and its comparison with the consumer's functor are written in neither README, without a locator." The head gives a locator for the presentation: the contract at line 628 cites Fontaine93 §3.1, and §1.4 cites Fontaine93 §§3.1, 3.3 Lemma 1 and 3.5. Fontaine93 §3.1 (printed p. 8) recalls the divided-power description of `A_cris/p` with its filtration and the maps φᵢ. What has no locator is the identification with the Fontaine–Laffaille functor Uₛ on objects killed by p. Would read: "Neither README states the divided-power presentation of `A_cris/p` (located at Fontaine93 §3.1), and its identification with Uₛ on objects killed by p has no locator."

## C03 — Two supplier gaps inherited from `main` remain declared

`gap:fl-acris-truncation` remains declared in §1.4, its needs line, the Layer 1 dependencies and the contract at line 628. `gap:completed-unramified-inertia` remains declared in §0.2, the Layer 0 dependencies and the contract at line 660. Neither is introduced by this change, and neither blocks. For the first, would state the killed-p `A_cris` realization in FiniteFlatGroupsAndIntegralPadicHodgeTheory as a new section at the end of Layer R07.3 (after §R07.3.22), with the locator Fontaine93 §3.1, and cite it. For the second, LocalFieldsRamification is a completed roadmap, so would state the identification of the Galois group of Frac W(F̄ₚ) with inertia in G_ℚₚ as a section of this roadmap, with a sentence saying that it belongs with LocalFieldsRamification's unramified extensions.

## C04 — Untouched text: README, Scope and ownership, line 586, still lists ArithmeticGaloisRepresentations without §1.16

This is the previous review's remark, not repaired. The pull request does not touch this text, so it belongs to a separate pull request. The sentence "Continuous representation operations, restrictions and global unramifiedness belong to ArithmeticGaloisRepresentations §§1.1–1.3, 1.6, 1.9 and 2.2" leaves out §1.16. The needs lines of §§1.5, 2.1 and 2.4, both dependency paragraphs and the contract at line 648 all cite §1.16. Would add "and kernel fields of finite torsion representations (§1.16)".

## Verified sound

Previous review (pull request #4867 at `3e2190b`), remark by remark:

- C01 (scope line 586 without ArithmeticGaloisRepresentations §1.16): not repaired. The sentence is unchanged and lies in untouched text that this change does not affect. Raised again above as C04.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.7 route and needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.11 | yes (new in this pull request) | yes | c≥1 real, (p−1)c∈ℤ, Pₘ for all m>c ⇒ u≤c; K any complete DVF with perfect residue field, more general than used |
| §1.7 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.6.2–R07.6.3 | yes | yes | v₀(𝔇)=u−ι; Pₘ ⇒ u<m+1/e |
| §1.7 needs | PadicPeriodRings §0.3 | yes | yes | Serre numbering over perfect residue fields |
| §2.3 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.20 | yes (new) | yes | any M∈MF_tor^[0,0], any finite length: inertia trivial on Uₛ(M) |
| §2.3 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.5 | yes | yes | strict exactness forces Fil¹=0 on the middle term |
| §2.3, §2.6 needs | ArithmeticGaloisRepresentations §2.2 | yes | yes | unchanged citation |
| §2.5 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.22 | yes (new) | yes | 0≤j<i≤r≤p−2, sub ω^j, quotient ω^i, pU=0, U≅Uₛ(M): splits; same orientation as §2.5 |
| §2.5 needs | LocalFieldsRamification Layer 3 | yes, through its table of former layer numbers | yes | tame conjugation, different (unchanged) |
| §2.5 needs | SmallRamificationAndAbelianVarietyBaseCases §§1.1, 1.9 | yes | yes | unchanged |
| §2.6 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.21 | yes (new) | yes | M free of rank one over W_n(k) in MF_tor^[i,i], 0≤i≤p−2: χₚ^i·η, η unramified |
| Layer 1 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.4–R07.3.17, R07.6.2–R07.6.3, R07.6.11 | yes | yes | — |
| Layer 2 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20–R07.3.22 | yes | yes | — |
| Supplier contracts, lines 630–636 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20, R07.3.21, R07.3.22, R07.6.11 | yes | yes | each contract matches the section clause by clause |

Adversarial pass:

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| §1.7 via §R07.6.11, p=3, r=1 | L=ℚ₃(√−3) | c=3/2, (p−1)c=3∈ℤ; e=2 tame, u=1≤3/2, ι=1/2, v₀(𝔇)=1/2<3/2 | holds |
| §1.7 boundary: ℤ/9(1), not killed by 3 | L=ℚ₃(ζ₉) | u=2, e=6; §R07.6.3(ii): Pₘ⇒m>11/6, so Pₘ fails on (3/2,11/6]; v₀(𝔇)=3/2 | correctly excluded |
| §R07.6.11 integrality at p=7, c=3/2 | wild e=42 | u≤3/2+1/42; 252u≤384, 252u∈7ℤ ⇒ 252u≤378=7·54 ⇒ u≤3/2 | holds |
| §R07.6.11 Check | ℚ₂(√2)/ℚ₂ | i_G=v_L(2√2)=3; #G₀,#G₁,#G₂=2,2,2; eu=6, u=3; v_K(𝔇)=3/2=3−3/2 | holds |
| §R07.6.11 hypothesis c≥1 | p=3, c=1/2, L=ℚ₃(√−3) | m≤1: β=0 gives v(β²+3)=1≥m, no embedding in ℚ₃; Pₘ fails on (1/2,1], so hypothesis fails | no counterexample; c>1 at the use anyway |
| §2.3 via §R07.3.20 | M=W₂(𝔽₇), φ⁰=σ | Uₛ=W₂(F̄₇)^{σ=1}=ℤ/49, trivial action; matches the ℤ/49 Check | holds |
| §2.3 negative Check | a(g) with χ₇(g)≡8 mod 49 | 8⁶≡43 mod 49, a=(43−1)/7=6; matrix of order 7, ramified, so not weight-zero FL | holds |
| §2.5 via §R07.3.22, p=7, r=3 | all 16 pairs (i,j) | j<i: 6 split locally; i=j: 4 via §2.3; i<j: a=1,2,3; 7^(47/42)≈8.82, 7^(53/42)≈11.65<12, 7^(59/42)≈15.4>12 | exception only (0,3) |
| §R07.3.22 orientation | Kummer extension of 1+7 over ℚ₇ | 8≢1 mod 49, so 8 is not a 7th power; nonsplit, sub 𝔽₇(1), quotient 𝔽₇: sub weight above quotient weight | outside §R07.3.22, as required |
| §R07.3.22 module side | MF_tor^[0,1], p odd | N weight 1 sub, M/N weight 0: Fil¹M=N, φ⁰∣N=pφ¹=0, φ⁰(M) a complementary line | splits, as stated |
| §2.6 via §R07.3.21 | ℤ/49(1), n=2, i=1≤5 | inertia by χ₇ mod 49, image (ℤ/49)ˣ of order 42; twist k=𝔽₇, λ=a≠1 nontrivial unramified, removed globally by Minkowski | holds |
| §R07.3.21 at p=2 | range 0≤i≤p−2 | only i=0 | agrees with "positive range at two is empty" |

- Downstream use (changed route only): the bound of §1.7, 6 clauses: M∈MF_tor[0,r] killed by p → FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.4; kernel field L → ArithmeticGaloisRepresentations §1.16; Pₘ for m>1+r/(p−1) → §1.6; Pₘ for all m>c ⇒ u≤c → §R07.6.11; v₀(𝔇)=u−ι with ι>0 → §R07.6.2; Serre numbering → PadicPeriodRings §0.3 (and RamificationOfCompleteDiscretelyValuedFields §3a.1 through §R07.6.11).
- Fontaine93 locators checked against the text, 5. Theorem 2 at printed p. 3 (Fontaine93 lines 108–115). §3.8 with its Remark at printed pp. 11–12 (lines 400–414): the route u−1/e<m, then the integrality step of Fontaine 1985 §1.8, matches §R07.6.11. §2.3 Lemma 1 at printed pp. 5–6 (lines 184–197, footnote line 228: Fil¹M=0 gives an unramified realization, which is §R07.3.20). §2.5 Lemma 3 at printed pp. 6–7 (lines 220–239). §2.6 Lemma 4 at printed pp. 7–8 (lines 240–273: inertia through χⁱ on a cyclic constituent, which is §R07.3.21). The other seeded targets lie in text that the change neither touches nor affects.
- Library and supplier objects opened: `NumberField.finrank_eq_one_of_unramified` (`Mathlib/NumberTheory/NumberField/ExistsRamified.lean`, at the pin); RamificationOfCompleteDiscretelyValuedFields §3a.1 (#G₀=e, G₁ is the Sylow p-subgroup of G₀); FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.5–R07.3.7, R07.6.2–R07.6.4 and R07.6.11 at this head.
- Cross-roadmap citations resolved on the changed lines: 13 (table above). The supplier's downstream list names this roadmap's §§1.7, 2.3, 2.5 and 2.6.
- Record kept: no heading, layer or item removed or retitled; `Suggested.lean` unchanged; the folders changed outside this one are the pull request's own. `main` has moved to `5ffcf86` with no change to this folder or to FiniteFlatGroupsAndIntegralPadicHodgeTheory.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 149 edges, 0 problem(s)`. Elaboration with `lake env lean`: two `declaration uses sorry` warnings (`lowDegreeHodgeVanishing`, `geometricK3_hasBadWittPrime`), nothing else; no `set_option`, no sorry'd data.
- Overlap check: read SmallRamificationAndAbelianVarietyBaseCases, PadicHodgeTheory and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The local weight-zero, rank-one, oriented-splitting and refined-break statements are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20–R07.3.22 and R07.6.11 and are cited here. This roadmap's §§2.3, 2.5 and 2.6 are their global counterparts and are not restatements. Nothing else is shared, and no other open pull request changes this roadmap.
- Source independence: changed passages only; 11 changed lines compared with 1 source (Fontaine93 Theorem 2, §§2.3, 2.5, 2.6, 3.8), none shared; largest share Fontaine93, 32 of 39 source mentions; arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layer 3 is Fontaine's 1993 vanishing of hⁱʲ for i≠j, i+j≤3 on smooth proper schemes over ℤ (Fontaine93, Theorem 1). Layer 4 is the K3 consequence that Schröer (2023) uses to show that no Enriques surface exists over ℤ. This line rests on the README and on Fontaine93, which was read.

## Not verifiable

- none: every changed passage was checked against the head, the pins or Fontaine93.

## Source issues

- none

## For the human reviewers

- **Declared gap bookkeeping.** The board's design plan for this roadmap still lists `gap:fl-weight-zero-unramified`, `gap:fl-rank-one-inertia`, `gap:fl-oriented-mod-p-splitting` and `gap:pm-remove-inverse-e`. At this head the README cites FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20, R07.3.21, R07.3.22 and R07.6.11 instead.
