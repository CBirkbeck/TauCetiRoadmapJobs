# Review of SmallRamificationAndAbelianVarietyBaseCasesPartII (pull request #5289 at 95512ee)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `e63e000`. The change replaces four declared supplier gaps by citations of FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20, R07.3.21, R07.3.22 and R07.6.11, which the same pull request adds. Each of the four sections was read at this head against its use in §§1.7, 2.3, 2.5 and 2.6, with the orientation of the splitting statement, the weight range at p=7, r=3 and the integrality step at c=1+r/(p−1) recomputed; the Fontaine93 locators of the changed sections, the dependency direction, the elaboration and the pull request's text were checked as well. No finding. Accepted with four small corrections (two about untouched or inherited text) and one format note, none blocking; the folder is unchanged since the previous review, so its four small corrections stand as before. One bookkeeping fact is left for the human reviewers.

## C01 — The ownership paragraph does not list the FiniteFlatGroupsAndIntegralPadicHodgeTheory sections the change now cites

A reader who looks under "Scope and ownership" for the owner of the weight-zero, rank-one and oriented-splitting statements, or of the refined upper-break bound, does not find them. The sentence at line 586 gives "FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.4–R07.3.17 and R07.6.2–R07.6.5", while the changed needs lines of §§1.7, 2.3, 2.5 and 2.6 (lines 244, 344, 382, 400), both dependency paragraphs (lines 270, 444) and the supplier contracts (lines 630–636) consume §§R07.3.20–R07.3.22 and R07.6.11. Would add "R07.3.20–R07.3.22" and "R07.6.11" to that list.

## C02 — The description's reason for keeping `fl-acris-truncation` is contradicted by this README

In the description's table of declarations not closed, the row for this roadmap says: "The presentation of `A_cris/p` and its comparison with the consumer's functor are written in neither README, without a locator." The head does give a locator for the presentation: the contract at line 628 cites Fontaine93 §3.1, and §1.4 cites Fontaine93 §§3.1, 3.3 Lemma 1 and 3.5; Fontaine93 §3.1 (printed p. 8, Fontaine93 lines 285–293) recalls the divided-power description of `A_cris/p` with its filtration and the maps φᵢ. What has no locator is the identification with the Fontaine–Laffaille functor Uₛ on objects killed by p. Would read: "Neither README states the divided-power presentation of `A_cris/p` (located at Fontaine93 §3.1), and its identification with Uₛ on objects killed by p has no locator."

## C03 — Two supplier gaps inherited from `main` remain declared

`gap:fl-acris-truncation` (§1.4, its needs line, the Layer 1 dependencies, the contract at line 628) and `gap:completed-unramified-inertia` (§0.2, the Layer 0 dependencies, the contract at line 660) are on `main` already; this change introduces neither, and neither blocks. For the first, would state the killed-p `A_cris` realization in FiniteFlatGroupsAndIntegralPadicHodgeTheory as a new section at the end of Layer R07.3 (after §R07.3.22), with the locator Fontaine93 §3.1, and cite it. For the second, LocalFieldsRamification is a completed roadmap, so would state the identification of the absolute Galois group of Frac W(F̄ₚ) with inertia in G_ℚₚ as a section of this roadmap, with a sentence saying that it belongs with that roadmap's unramified extensions.

## C04 — Untouched text: README, Scope and ownership, line 586, lists ArithmeticGaloisRepresentations without §1.16

For a separate pull request. The sentence "Continuous representation operations, restrictions and global unramifiedness belong to ArithmeticGaloisRepresentations §§1.1–1.3, 1.6, 1.9 and 2.2" leaves out §1.16 (kernel fields of finite torsion representations), which the needs lines of §§1.5, 2.1 and 2.4, both dependency paragraphs and the supplier contract cite. Would add "and kernel fields of finite torsion representations (§1.16)".

## N01 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by this pull request and by #4856

The second to merge renumbers its addition and its citations. The description already says so; this roadmap's README does not cite that section.

## Verified sound

Previous review (same pull request at `e8a2a56`; the folder and the four cited supplier sections are unchanged since that head), remark by remark. It had no finding.

- C01 (scope line 586 without §§R07.3.20–R07.3.22, R07.6.11): not repaired; "§§R07.3.4–R07.3.17 and R07.6.2–R07.6.5" stands. Raised again as C01.
- C02 (description's reason for `fl-acris-truncation`): not repaired; the row reads as quoted in C02 above.
- C03 (two inherited gaps): unchanged, not blocking. Raised again as C03.
- C04 (untouched scope sentence without ArithmeticGaloisRepresentations §1.16): unchanged, untouched text. Raised again as C04.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.7 route and needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.11 | yes (added by this pull request) | yes | real c≥1, (p−1)c∈ℤ, Pₘ for all m>c ⇒ u≤c; any complete K with perfect residue field, wider than the use |
| §1.7 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.6.2–R07.6.3 | yes | yes | v_K(𝔇)=u−i; Pₘ ⇒ m>u−1/e |
| §1.7 needs | PadicPeriodRings §0.3 | yes | yes | Serre numbering and different over perfect residue fields; the later commits of this pull request do not touch §0.3 |
| §2.3 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.20 | yes (added) | yes | every M of weights [0,0], any finite length: inertia trivial on Uₛ(M) |
| §2.3 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.5 | yes | yes | strict exactness, so Fil¹=0 on the middle term |
| §2.3, §2.6 needs | ArithmeticGaloisRepresentations §2.2 | yes | yes | citation unchanged |
| §2.5 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.22 | yes (added) | yes | 0≤j<i≤r≤p−2, sub ωʲ, quotient ωⁱ, pU=0, U≅Uₛ(M): splits; same orientation as §2.5 |
| §2.5 needs | LocalFieldsRamification Layer 3 | yes (completed roadmap, through its table of former layer numbers) | yes | citation unchanged |
| §2.5 needs | SmallRamificationAndAbelianVarietyBaseCases §§1.1, 1.9 | yes | yes | citation unchanged |
| §2.6 needs | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.21 | yes (added) | yes | M free of rank one over W_n(k), single weight i, 0≤i≤p−2: χₚⁱ·η, η unramified |
| Layer 1 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.4–R07.3.17, R07.6.2–R07.6.3, R07.6.11 | yes | yes | — |
| Layer 2 Dependencies | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.4–R07.3.17, R07.3.20–R07.3.22 | yes | yes | — |
| Supplier contracts, lines 630–636 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20, R07.3.21, R07.3.22, R07.6.11 | yes | yes | each "Consume" sentence agrees with its section clause by clause |

Adversarial pass:

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| §1.7 through §R07.6.11, p=7, r=3 | c=3/2, wild e=42 | (p−1)c=9∈ℤ; u≤3/2+1/42; 252u≤384 and 252u∈7ℤ ⇒ 252u≤378 ⇒ u≤3/2; Serre bound 1/2 | holds | none |
| §1.7, p=3, r=1 | L=ℚ₃(√−3) | c=3/2; e=2 tame, u=1≤3/2, i=1/2, v₀(𝔇)=1/2<3/2 | holds | none |
| §1.7 Check, c=2.9 at p=2, e=4 | hypothesis (p−1)c∈ℤ dropped | u≤2.9+1/4=3.15; 4u≤12.6, 4u even ⇒ 4u≤12, u≤3>2.9 | Check true: route gives only u≤3 | none |
| §R07.6.11 sum formula | ℚ₂(√2)/ℚ₂; ℚ₃(ζ₉)/ℚ₃ | N=3, orders 2,2,2: 2u=6, u=3 (Serre break 2, +1); orders 6,3,3: 6u=12, u=2 (Serre break 1, +1) | holds | none |
| §R07.6.11 tame and unramified cases | e>1, p∤e; e=1 | u=#G₀·(1/e)=1≤c since c≥1; u=0 | holds; c≥1 is used exactly here | none |
| §2.3 through §R07.3.20 | M=W₂(𝔽₇), φ⁰=σ | Uₛ=W₂(F̄₇)^{σ=1}=ℤ/49, trivial action; agrees with the ℤ/49 Check | holds | none |
| §2.3 negative Check | χ₇(g)≡8 mod 49 | 8²≡15, 8³≡22, 8⁶≡43; a=(43−1)/7=6≠0, matrix of order 7 | ramified, so not weight zero | none |
| §2.5 through §R07.3.22, orientation | sub 𝔽₇(j), quotient 𝔽₇(i) | i>j: module N of weight i, M/N of weight j, φʲ(N)=7φʲ⁺¹=0, φʲ(M) a line complementary to N: splits | holds; Fontaine93 Lemma 3 has the same orientation | none |
| §R07.3.22, reversed orientation | Kummer class of 1+7 over ℚ₇ | 8≢1 mod 49, not a 7th power; nonsplit with sub 𝔽₇(1), quotient 𝔽₇: i=0<j=1 | outside §R07.3.22, treated by §2.5's discriminant argument | none |
| §2.5 exponents | a=1,2,3 | 41+6a=47,53,59; 7^(47/42)≈8.82, 7^(53/42)≈11.65<12, 7^(59/42)≈15.4>12 | exception only (i,j)=(0,3) | none |
| §2.6 through §R07.3.21 | ℤ/49(1): n=2, i=1 | 1≤p−2=5; inertia through χ₇ mod 49; unramified twist η removed globally by Minkowski | holds | none |
| §R07.3.21, §R07.3.22 at small p | p=2; p=3 | p=2: only i=0, no pair j<i; p=3: only (j,i)=(0,1) | agrees with "at p=2 there is no positive integral r<1" | none |

- Downstream use (the changed route only): the bound of §1.7, 6 clauses: M∈MFₜₒᵣ[0,r] killed by p → FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.4; kernel field L → ArithmeticGaloisRepresentations §1.16; Pₘ for m>1+r/(p−1) → §1.6; Pₘ for all m>c ⇒ u≤c → §R07.6.11; v₀(𝔇)=u−i with i>0 → §R07.6.2; Serre numbering → PadicPeriodRings §0.3.
- Fontaine93 locators checked against the text, 5: Theorem 2, printed p. 3 (Fontaine93 lines 108–115); §3.8 and its Remark, printed pp. 11–12 (lines 400–414: u−1/e<m, then the integrality step); §2.3 Lemma 1, printed pp. 5–6 (lines 184–197); §2.5 Lemma 3, printed pp. 6–7 (lines 220–239); §2.6 Lemma 4, printed pp. 7–8 (lines 240–273). Of the seeded targets, 2.3 and 2.6 fall in changed sections; the others lie in text the change neither touches nor affects.
- Library and supplier objects opened: `NumberField.finrank_eq_one_of_unramified` (`Mathlib/NumberTheory/NumberField/ExistsRamified.lean`, at the pin); RamificationOfCompleteDiscretelyValuedFields §3a.1; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20–R07.3.22, R07.6.2, R07.6.3, R07.6.11 at this head.
- Cross-roadmap citations resolved on the changed lines: 13 (table above). The supplier's list of consumers names this roadmap's §§1.7, 2.3, 2.5 and 2.6.
- Record kept: no heading, layer or item removed or retitled; `Suggested.lean` unchanged; every file changed outside this folder is a README of a folder the pull request owns. The pull request has since moved to `75e1bfe`, with this folder and the four cited supplier sections unchanged there.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 132 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration with `lake env lean`: two `declaration uses sorry` warnings (`lowDegreeHodgeVanishing`, `geometricK3_hasBadWittPrime`) and nothing else; no `set_option`, no sorry'd data.
- Overlap check: read SmallRamificationAndAbelianVarietyBaseCases, FiniteFlatGroupsAndIntegralPadicHodgeTheory, PadicHodgeTheory; the local weight-zero, rank-one, oriented-splitting and refined-break statements are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20–R07.3.22 and R07.6.11 and cited here (§§2.3, 2.5, 2.6 are their global counterparts over ℚ); nothing else shared. No other open pull request changes this roadmap.
- Source independence: changed passages only; 11 changed lines compared with 1 source (Fontaine93 Theorem 2, §§2.3, 2.5, 2.6, 3.8), none shared; largest share Fontaine93, 32 of 37 source mentions; arrangement not compared, since no layer is added, removed or reordered.
- Research link: Layer 3 is Fontaine's 1993 vanishing of hⁱʲ for i≠j, i+j≤3 on smooth proper schemes over ℤ; Layer 4 is its K3 consequence, which Schröer (2023) uses to show that no Enriques surface exists over ℤ. Rests on the README and on Fontaine93, which was read.

## Not verifiable

- none: every changed passage was checked against the head, the pins or Fontaine93.

## Source issues

- none

## For the human reviewers

- **Declared gap bookkeeping.** The design plan for this roadmap still lists `gap:fl-weight-zero-unramified`, `gap:fl-rank-one-inertia`, `gap:fl-oriented-mod-p-splitting` and `gap:pm-remove-inverse-e`; at this head the README cites FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.20, R07.3.21, R07.3.22 and R07.6.11 instead.
