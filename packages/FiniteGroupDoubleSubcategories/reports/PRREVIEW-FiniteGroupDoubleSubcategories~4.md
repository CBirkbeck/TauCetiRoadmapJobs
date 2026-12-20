# Review of FiniteGroupDoubleSubcategories (pull request #6847 at 4176a8a)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the new Lean statement `isInvariantBicharacter_inverseTranspose` takes `κ` to be an arbitrary function, and without the 3-cocycle condition it is false (a counterexample on the group of order two is given). Every remark of the review of 277de91 is repaired, and the README's mathematics, recomputed here, is correct. There are one small correction and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — `isInvariantBicharacter_inverseTranspose` is false as stated: `κ` is not assumed to be a 3-cocycle, and `K`, `H` are not assumed normal or centralizing

Section 1.1 (line 64) says the Lean file states the inverse-transpose operation "for a 3-cocycle parameter κ:G→G→G→ℂˣ", and the docstring speaks of "normal subgroups which centralize each other". The signature has none of these: `κ` is any function, `K` and `H` any subgroups. An implementer cannot prove it.

Counterexample. Let `G = C₂ = {0, 1}`, `κ(1,0,1) = κ(0,1,1) = 2` and `κ = 1` at the other six triples, `K = ⊥`, `H = ⊤`, `B = 1`. Then `β_0(h,h′) = 1` for all `h, h′` (at `(1,1)`: `κ(0,1,1)κ(1,1,0)/κ(1,0,1) = 2·1/2`) and `β_h(0,0) = 1`, so the three laws hold for `B` on `(⊥, ⊤)`: each reads `1 = 1`. The conclusion's third law on `(⊤, ⊥)`, at first argument `1`, second argument `0` and `x = 1`, reads `1 = β_1(1,0) β_1(1,1) β_1(1,1)⁻¹ = β_1(1,0) = κ(1,1,0)κ(1,0,1)/κ(1,1,0) = 2`. This `κ` is not a normalized cocycle (`κ(1,0,1) ≠ 1`).

The first two laws of the inverse transpose are the first two laws of `B` with the roles exchanged, for any `κ`. The third is equivalent to `E_a(x⁻¹,h) = E_h(x,a)` for `a ∈ K`, `h ∈ H`, `x ∈ G`, where `E_a(x,h) = β_a(x,h)β_a(xh,x⁻¹)/β_a(x,x⁻¹)`; this is [NNW] Lemma 5.6(iii), whose proof uses the cocycle equation and that every conjugate of `a` commutes with `h`. A numerical test with a normalized coboundary 3-cocycle on `S₃` gives: true on the 15 pairs `(a,h)` all of whose conjugates commute, false at `a = h` a transposition and `x` a 3-cycle.

The smallest change is to add the hypotheses of the README to the signature; this form elaborates at the pins:

    theorem isInvariantBicharacter_inverseTranspose {κ : G → G → G → ℂˣ}
        (hκ : ∀ g₁ g₂ g₃ g₄ : G,
          κ g₂ g₃ g₄ * κ g₁ (g₂ * g₃) g₄ * κ g₁ g₂ g₃ = κ (g₁ * g₂) g₃ g₄ * κ g₁ g₂ (g₃ * g₄))
        (hκ1 : ∀ g l : G, κ g 1 l = 1) {K H : Subgroup G} [K.Normal] [H.Normal]
        (hcomm : ∀ a ∈ K, ∀ b ∈ H, a * b = b * a)
        {B : G → G → ℂˣ} (hB : IsInvariantBicharacter κ K H B) :
        IsInvariantBicharacter κ H K fun h a ↦ (B a h)⁻¹

## C01 — `metadata.toml` has no `core = true` line

The file holds only `topic = "math.QA"`. The roadmap builds algebra (fusion subcategories of finite-group doubles), and the roadmaps it stands on, BraidedFusionAndModularData and ConcreteFusionCategories, carry `core = true` after their topic. Without the key the roadmap is passed over by workers that choose among core roadmaps. Add `core = true` as the second line.

## N01 — The `*Needs:*` line of 6.1 mixes a layer and sections after one roadmap name

Line 190 has "InductionRestriction Layer 2, §§7.2–7.4". The repository's reader does take all three ids as InductionRestriction's (checked), but the house form names the roadmap again before each kind: "InductionRestriction Layer 2 and InductionRestriction §§7.2–7.4".

## N02 — Two locators are given by description where the source has a number

In 3.1 (line 121) "§6.1's symmetric/isotropic/Lagrangian proposition" is [NNW] Proposition 6.5; in 1.3 (line 81) "the proof following Lemma 5.6" is the proof of [NNW] Proposition 5.7.

## Verified sound

The remarks of the review of 277de91, at this head:

- R01 (double-centralizer theorem and dimension formula uncited): repaired. 0.4, 1.3, 2.3 and 3.2 now list "BraidedFusionAndModularData … 4.2" (lines 58, 82, 108, 128) and the contracts say "§4.2 supplies the double-centralizer theorem D″=D and FPdim(D)FPdim(D′)=FPdim(C)"; §4.2 of the open revision states exactly that.
- C01: repaired ("in the modular category C=Rep(D^κ(G))", with the `Rep(ℤ/4)` control, line 56). C02: repaired (all locators are numbers of arXiv v2; checked against the text, below). C03: repaired (§2.1.1 dropped; 6.1 cites InductionRestriction Layer 2). C04, C05: repaired in intent (`beta`, `IsInvariantBicharacter` and the inverse-transpose statement replace the old declarations), but the new statement lacks hypotheses: R01 above. C06: repaired (the docstring names the four headlines and the carrier each lacks). C07: repaired (26 targets, Layer 6, [GN], the dependency). N01, N02, N03: repaired (no process words left; `Subgroup.nilpotent_iff_lowerCentralSeries`; the three Lean names are in 1.1 and 3.2).

Adversarial table.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions: β and its twisted law (0.1) | [NNW] (14), (18); normalized coboundary on S₃, all 6⁴ quadruples | (18) holds numerically; β_e ≡ 1; same three factors as (14) | agrees | none |
| Conventions: three laws, normalization | C₂, κ=(−1)^(abc): β_1(1,1)=κ(1,1,1)=−1 | law 1 at h=h′=1: 1=(−1)⁻¹B(1,1)², so B(1,1)²=−1; law 2: 1=(−1)B(1,1)², the same; B(a,1)=β_a(1,1)=1 | consistent | none |
| 0.2 scalar criterion | finite-order operator with trace n; unipotent Jordan block | roots of unity summing to n are all 1; Jordan block has trace 2, not scalar, infinite order | holds; README excludes the second | none |
| 0.3 / 1.2 scalar-block sum | [NNW] Lemmas 3.9, 5.8 read; E=Z(Q₈), sign character | 2²=4=[Q₈:Z]; no degree-1 extension | holds | none |
| 0.4 centralization; saturation | Ω=1; Rep(ℤ/4), span of unit and faithful character | β factors all 1, reduces to Lemma 3.3; 2·2=4=dim, not tensor closed | holds with modularity, as now stated | none |
| 1.1 inverse transpose | laws 1, 2 exchanged; law 3 via E_a(x⁻¹,h)=E_h(x,a) | S₃ coboundary: true on 15 pairs with commuting conjugates; ℤ/4 nontrivial class: true; C₂ non-cocycle: 1≠2 | README true; Lean false | R01 |
| 1.2 dimension, centralizer | product of dimensions | \|K\|[G:H]·\|H\|[G:K]=\|G\|²=dim Rep(D(G)) | holds | none |
| 1.4 inverse classification | extremes | S(G,1,1): \|G\|², whole; S(1,G,1): 1, Vec | holds ([NNW] Thm 5.11) | none |
| 2.1 inclusion | S(1,H,1) ⊆ S(K,H,B); extremes | 1≤K, H≤H, B=1 on 1×H; (1,G,1) least, (G,1,1) greatest | holds ([NNW] Props 4.1, 6.1) | none |
| 2.2 φ, ψ | φ(a)(hh′) | β_a(h,h′)⁻¹ occurs in B and B′ alike, cancels in the quotient; φ is a homomorphism | holds | none |
| 3.1 criteria | S(1,H,1); [NNW] Prop 6.5 read | K=1≤H, B=1: symmetric and isotropic | holds | N02 |
| 3.2 nondegeneracy, primality | C₂ ordinary and twisted; S₃ | b(1,1)=B(1,1)²: +1 degenerate, −1 nondegenerate; S₃ has no normal centralizing pair with KH=G | holds ([NNW] Prop 6.7) | none |
| 3.3 Gauss sums | C₂ twisted, K=H=G | first formula (2/2)(1·1+1·(±i)) = 1±i; second (2/2)(1±i); ζ=(1±i)/√2, modulus 1 | both formulas agree ([NNW] Prop 6.8) | none |
| 4.2 cyclic p^n, twisted C₂ | C₂; ℤ/4 with nontrivial class | β_1(1,1)=−1, B(1,1)=±i, twists (1,±i); conjugation factor E ≡ 1 on ℤ/4 | holds | none |
| 4.4 Hopf quotients | identity, counit; S₃ | dimensions \|G\|² = 36 and 1 | consistent with 1.2 | none |
| 5.2 de-equivariantization | dimension count | \|K\|[G:H]/[G:H] = \|K\| | holds ([NNW] Remark 7.1, Thm 7.2) | none |
| 5.3 recognition | [NNW] Thm 7.2 read | iff with Tannakian Rep(G) and pointed de-equivariantization | agrees | none |
| 6.2 adjoint triple | K=G, H=1; [NNW] Prop 4.11 read | S([G,G], Z(G), 1) | holds | none |
| 6.3 series | n=1 | C^(1)=S([G,G],Z(G),1); C_(1)=S(Z(G),[G,G],1), FPdim \|Z(G)\|[G:[G,G]] | holds ([NNW] Cor 4.12) | none |
| 6.4 class and Checks | S₃; D₄; abelian; trivial | S(C₃,1,1): 3·6=18, stabilizes; D₄: S(C₂,C₂,1), 2·4=8, C^(2)=S(1,G,1)=Vec; class 1; class 0 | all as stated | none |
| `intersection_central_of_join_top` | one-tactic probe (`simp_all`, `aesop`) | neither closes it | a real statement (3.2) | none |
| `beta`, `IsInvariantBicharacter` | against the Conventions | same factors and denominators, law by law | agree | none |

Supplier citations of the sections (all sections are new).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuasiHopfAlgebrasAndTwists §§4.1–4.3 | yes (main) | yes | |
| 0.1 | HopfBraidingAndDoubles §§1.1–1.3, 2.2, 3.1–3.2 | yes (main) | yes | |
| 0.1 | PivotalSpherical §§8.1–8.3, 11.5 | yes (main) | yes | |
| 0.1 | TensorMoritaAndCentres §3.2 | yes (main) | yes | |
| 0.2 | QuasiHopfAlgebrasAndTwists §4.3 | yes | yes | |
| 0.2 | InductionRestriction §§7.2–7.4 | yes (main) | yes | |
| 0.3 | QuasiHopfAlgebrasAndTwists §§2.1, 3.2, 4.4 | yes | yes | |
| 0.3 | InductionRestriction §§7.9–7.10 | yes (this pull request) | yes | dimension sum and induced trace |
| 0.3 | CohomologyOfGroups §6.1 | yes (main) | yes | |
| 0.4 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes (main) | yes | |
| 0.4 | BraidedFusionAndModularData §4.2 | open revision only | yes | D″=D and the product formula; dependency declared |
| 1.1 | CohomologyOfGroups §6.1 | yes | yes | |
| 1.2 | PivotalSpherical §§6.2–6.3 | yes | yes | |
| 1.3 | BraidedFusionAndModularData §4.2 | open revision only | yes | |
| 1.3 | InductionRestriction §§7.2–7.4 | yes | yes | |
| 2.3 | BraidedFusionAndModularData §§0.1, 4.2 | main; open revision | yes | |
| 2.4 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 3.1 | BraidedFusionAndModularData §0.1 | yes | yes | |
| 3.1 | PivotalSpherical §§10.1, 11.5 | yes | yes | |
| 3.2 | BraidedFusionAndModularData §§0.1–0.2, 1.2, 4.2 | main; open revision | yes | |
| 3.3 | InductionRestriction §7.10 | yes (this pull request) | yes | |
| 3.3 | BraidedFusionAndModularData §3.1 | yes | yes | |
| 4.1 | HopfBraidingAndDoubles §§3.1–3.2 | yes | yes | |
| 4.2 | ConcreteFusionCategories §§2.1–2.2 | yes (main) | yes | |
| 4.4 | NonsymmetricTannakaReconstruction §§1.3, 2.2–2.4, 6.1–6.3 | yes (main) | yes | |
| 4.4 | HopfBraidingAndDoubles §§1.2, 3.1–3.2 | yes | yes | |
| 4.4 | BraidedFusionAndModularData §1.2 | yes | yes | |
| 5.1 | ConcreteFusionCategories §4.1 | yes | yes | |
| 5.1 | TensorMoritaAndCentres §3.2 | yes | yes | |
| 5.1 | BraidedFusionAndModularData §0.2 | yes | yes | |
| 5.2 | TensorGroupActionsAndEquivariantization §§0.1–0.2, 1.1–1.3, 2.1–2.2 | yes (main) | yes | |
| 5.2 | ConcreteFusionCategories §0.1 | yes | yes | |
| 5.2 | FiniteTensorAndExactModuleCategories §1.2 | yes (main) | yes | |
| 5.3 | TensorGroupActionsAndEquivariantization §§0.1–0.2, 1.1–1.3, 2.1–2.2 | yes | yes | |
| 5.3 | TensorMoritaAndCentres §§0.1–0.2, 2.2 | yes | yes | |
| 5.3 | ConcreteFusionCategories §§0.1, 4.1 | yes | yes | |
| 6.1 | InductionRestriction Layer 2, §§7.2–7.4 | yes | yes | Frobenius reciprocity; N01 |
| 6.2 | BraidedFusionAndModularData §§4.2, 4.4 | open revision only | yes | (K_ad)′ by \|S_XY\|=d_Xd_Y |
| 6.3 | BraidedFusionAndModularData §§4.5–4.6 | open revision only | yes | (C^(n))′=C_(n); U(C)≃G(C)∨ |
| 6.4 | BraidedFusionAndModularData §4.5 | open revision only | yes | symmetric terms at 2n≥c; its Check hands the group formulas to this roadmap |

- Source locators checked against the text: every [NNW] number on the `Source:` lines (65 locators) exists in arXiv v2 and head the statements they are cited for; the statements of Lemmas 2.1, 3.9, 4.10, 5.6, 5.8–5.10, Definition 5.4, Propositions 4.1, 4.2, 4.11, 6.5–6.8, Corollary 4.12, Remarks 4.6, 5.12, 7.1 and Theorem 7.2 were read. The [Z] and [GN] numbers were not opened again.
- Library declarations: the Mathlib names of Layer 6 were opened at the previous head and are unchanged here; the pinned Tau Ceti has no twisted double or fusion-subcategory carrier, as the module docstring says.
- Cross-roadmap citations resolved: 122 read mechanically, every cited heading found on main or in this pull request, except §§4.2, 4.4–4.6 of BraidedFusionAndModularData and BasedRingsAndFusionGradings §3.4, which are at the head of the open pull request listed under "Depends on" and whose text was read.
- Dependency check: `depcheck: 50 roadmaps, 169 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: nine `UNRESOLVED` lines, all of the form `BraidedFusionAndModularData §4.2: not in the README` (or §4.4, §4.5, §4.6), at lines 58, 82, 108, 128, 200, 211 and 217; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. These sections exist at the head of the open revision the description lists under "Depends on", and resolve once it is on main.
- Elaboration: `Suggested.lean` elaborates with `sorry` as its only warnings (two). `#check` types compared with the README: no section binder lost; the hypotheses missing from one statement are R01.
- Downstream use: classification ([NNW] Theorem 5.11), 7 clauses: `Rep(D^κ(G))` modular → QuasiHopfAlgebrasAndTwists §§4.2–4.3 and 0.1; fusion subcategory → Conventions, BraidedFusionAndModularData §0.1; triples → 1.1; S(K,H,B) and its dimension → 1.2, InductionRestriction §7.9; centralization criterion → 0.4; D″=D and the dimension formula → BraidedFusionAndModularData §4.2; inverse maps → 1.3–1.4.
- Downstream use: nondegeneracy and primality ([NNW] Proposition 6.7), 4 clauses: transparent centre → 2.4; radical of b → Conventions, 2.2; K∩H central → 3.2 (`intersection_central_of_join_top`); complementary factor → BraidedFusionAndModularData §§0.2, 1.2, 4.2. Recognition theorem ([NNW] Theorem 7.2), 4 clauses: group-theoretical → ConcreteFusionCategories §4.1; realization → 5.1; pointed de-equivariantization → 5.2, TensorGroupActionsAndEquivariantization §§2.1–2.2; converse → 5.3, TensorGroupActionsAndEquivariantization §1.3. None statable in Lean at the pins, as the docstring says; the scalar law that is statable needs the binders of R01.

Overlap check: read SemisimpleCentralDoubleQuotients, FusionArithmeticAndLifting, ConcreteFusionCategories, BraidedFusionAndModularData (open revision), BasedRingsAndFusionGradings; nothing shared (SemisimpleCentralDoubleQuotients consumes §§3.2 and 4.1–4.3 of this roadmap, which exist under those ids; the revision of BraidedFusionAndModularData §4.5 leaves the group formulas for `Rep(D(G))` to this roadmap; no other roadmap states the triple classification).

Source independence: 20 passages compared with 1 source (NNW; [Z] and [GN] were compared at 277de91 and not again), none shared; largest share NNW, 65 of 72 locators; contents compared with NNW: independent (its untwisted §§3–4 and twisted §§5–6 are merged into Layers 1–3, its §4.3 is Layer 6, its remarks are Layer 4; the order 1 → 2 → 3 is forced by the `*Needs:*` lines of 2.1 and 3.1).

Research link: Layers 1–3 are the classification and prime criterion of Naidu–Nikshych–Witherspoon (2009), answering Müger's (2003) prime-factorization question for twisted doubles; Layer 5 is their characterization of braided group-theoretical categories; Layer 6 specializes Gelaki–Nikshych (2008). Rests on the README's sources, read.

Scope: mainstream mathematics — headline targets are in Naidu–Nikshych–Witherspoon, International Mathematics Research Notices 2009 (venue verified in Crossref, DOI 10.1093/imrn/rnp084), and Gelaki–Nikshych, Adv. Math. 217 (2008) (from the former's bibliography); no cited work is by the pull request's author; suppliers are roadmaps on main.

## Not verifiable

- [EGNO] (Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories*): not read; no statement of a layer is cited to it.
- [Z] and [GN]: not opened again at this head; their locators are those verified at 277de91 and are unchanged in substance.
- The counterexample of R01 was computed by hand and numerically, not checked in Lean.

Automatic checks set aside as false positives: the change reported outside the roadmap folders is the record `goals/fingerprint-changes/InductionRestriction-9e9aceb8.toml`, which the repository's own fingerprint check requires in the same pull request as the two sections added to InductionRestriction; it is no stray edit.

## Source issues

- **Gap** in NNW at Lemma 5.6(iii), p. 18: the source says the conjugation identity between β_k and β_h holds whenever h and k commute; it should assume every conjugate of k commutes with h (its proof applies part (i) to a conjugate), as for normal centralizing K, H; affects nothing.
- **Gap** in NNW at Lemma 2.1, p. 4: the source says two centralizing full abelian subcategories with product of dimensions dim(C) are fusion and mutual centralizers; it should be assumed that C is modular, as the proof uses; affects a stated result.

## For the human reviewers

- none
