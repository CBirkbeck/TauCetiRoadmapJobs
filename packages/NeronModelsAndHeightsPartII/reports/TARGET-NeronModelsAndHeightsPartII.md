# Triage report: TARGET-NeronModelsAndHeightsPartII (board issue #45399)

Verdict: **part-ii**. Name NeronModelsAndHeightsPartII (as suggested). Base NeronModelsAndHeights
(Part I, open board target #45398). No references request.

## What was read

- The whole filed text (`packages/NeronModelsAndHeightsPartII/filed.md`, issue #45399).
- The sibling targets in full from the board repository: Part I #45398, TransferToTheTorus #45400,
  FunctionFieldLeadingTerms #45410–#45413, CrystalsAndSyntomicWindowsPartV #45405,
  AbelianDualityOnTori #45408–#45409; and the board design `packages/AbelianDualityAndLifting/target.md`.
- Roadmaps on main: NeronModelsAndSemistableAbelianVarieties (§§1.8–1.10, 2.1–2.3, 2.6, Layer 5
  §§5.0a–5.0c, 5.6, §§6.4b, 6.8), HeightsRationalPointsAndObstructions (§§0.9–0.10, 0.18–0.21,
  0.27a, 0.31–0.35, 1.6–1.11, 5.13b), AbelianVarietiesOverFiniteFields (summary, Conventions,
  §§1.2–1.3), WeightsInEtaleCohomology §2.1, AbelianSchemesAndArithmeticModuli §A4.4 (and headings
  A1.5, A2.3, A4.1, A6.30), SchemeAndStackFoundations §3.4 (and headings 0.12–0.15, 2.11, 2.15),
  AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3, ReductiveGroupsPartII §RG2.3.7,
  ArithmeticGaloisRepresentations §6.3, EtaleCohomologyFoundations §F.3a (headings).
- Open roadmap pull requests at their heads (`roadmaps show`): DivisorClassesOnSurfacesOverFiniteFields
  (#8015, Layers 4 and 10 in full), PartII (#8589, §1.2 and the provenance section), PartIII (#8864,
  Conventions, Layer 1, Scope, supplier contracts), TwistedBundlesAndHermitianPencils (#7673,
  Conventions), ResolutionInPositiveCharacteristic (#7690, summary).
- The board packages index (empty: no package of this family is under review), the merge order
  (`ORDER.txt`: DIV 536, DIV-III 537, DIV-II 538; NM 86, HRPO 171, WEC 179, APWUG 209, AVFF 472;
  no entry for this family yet), and the board history (no submission for Part I yet).

## Consolidation (step 0)

- Part I (#45398) owns the line, the base tools, Néron models with their class, identity models and
  volumes; this part owns Frobenius polynomials, local factors and heights and cites Part I. The
  two parts are disjoint and explicitly split by the filer: no merge.
- TransferToTheTorus, FunctionFieldLeadingTerms I–IV and CrystalsAndSyntomicWindowsPartV cite this
  part (Consumers); none plans its objects. FunctionFieldLeadingTermsPartII's "heights as local
  orders at the two ends" uses this part's §3(b) and addition (5) (e) (issue #45411), it does not
  redefine them.
- AbelianDualityAndLifting (DESIGN #45481) is a supplier (class of the dual, objects, Addition 6).
- No other open target or design treats Frobenius polynomials of commutative groups, local factors
  at all places, or heights over global function fields.

## Is it planned already? (step 1)

Partly, by DivisorClassesOnSurfacesOverFiniteFields (#8015), which the filing treats as a consumer:

- DIV §4.3 (a): `P_v ∈ ℤ[T]`, `P_v(0) = 1`, independent of ℓ, at every place (div README at #8015,
  Layer 4).
- DIV §4.4 (a)–(d): finite generation over a global function field; the Néron–Tate pairing through
  the Poincaré bundle, `log q` times HRPO §0.21's pairing; nondegeneracy modulo torsion; `Reg ≠ 0`.
- DIV §4.5: `c_v ≥ 1`, `c_v = 1` at good places.
- DIV §10.4: the statement-file notions (local data with residue tests, `Setup(v)`, local
  polynomials, `NT(h)`, `Regulator`, Néron models, volume data) and their comparison with Layer 4,
  including "every place satisfies the setup conditions" and "`NT` determines the pairing of §4.4".

DIV cites no roadmap of this family (searched its README for NeronModelsAndHeights,
FunctionFieldLeadingTerms, TransferToTheTorus, AbelianDualityAndLifting, CrystalsAndSyntomicWindows:
no hit), and DIV-II and DIV-III, which this part builds on, cite DIV. So DIV is upstream; it does not
own the library's classes (the local factors class, the Mordell–Weil package, the proper-height
class, the Frobenius-polynomial theorem for non-proper groups, the residue-test equivalences, the
height characterised by all good models), so the verdict is not `duplicate`. The target.md makes the
DIV citations binding for the shared mathematics.

Also already owned: finite generation over any field finitely generated over its prime field (HRPO
§5.13b, `AbelianVariety.finitelyGeneratedField_points_fg`); weak Mordell–Weil over global fields
(HRPO §1.6); Lang's theorem (ReductiveGroupsPartII §RG2.3.7; Tau Ceti
`TauCeti.GroupScheme.surjective_langMap`).

## Why part-ii (step 2)

The filing defines the roadmap NeronModelsAndHeights in two parts and this entry as Part II; every
layer consumes Part I (class of Néron models §2(b), identity models §3(b)–(c), local volume §4(c),
finite index (A2), base tools §1(d)). It continues Part I in the same direction (Néron models →
local factors and heights), so `part-ii`. As with AbelianDualityAndLiftingPartII (part-ii of a board
design), the base is still on the board; Risks says what changes if Part I's triage changes.

## Supply direction and the cycle

- TransferToTheTorus (#45400) cites NH-II §§1(a), 1(c), 1(d), 3(b), 3(d), 4(b) and "§4(b), steps
  (1)–(3) of its route"; the filed route of §4(b), step (5), takes TransferToTheTorus §3(c) (the
  restricted models; the filing itself says it "comes after this roadmap in the order of need").
  That is a two-roadmap cycle. Broken by G4: §4(b) through HRPO §5.13b, addition (5) and DIV §4.4,
  with step (5) a recorded paragraph. The library's closed term of the package indeed takes the Weil
  restriction class and the weak Mordell–Weil class (OAI26lib, extraction lines 193–201 of
  Assembly/BirchSwinnertonDyer.lean, file lines 189–197: DualTheory, Neron, NeronIdentity,
  WeilTheory, WeakMW, BaseTools).

## Generality (step 3)

- G1: §1(c) holds (addition (1)).
- G2: the local factors over every nonarchimedean local field with finite residue field
  (additions (3), (4) with (1)); §2(c) without the class of the dual and §1(c) as hypotheses.
- G3: §4(a) holds (HRPO §1.6 with NM §1.8).
- G4: §4(b) without (a), the Weil restriction class and TransferToTheTorus §3(c).
- G5: addition (2) at EGA IV₄ 21.4.13's generality (normal base, faithfully flat, integral fibres
  in codimension one).

## The five additions (step 5): searches and findings

`roadmaps grep` (main and every open roadmap pull request), README-only unless noted:

| pattern | result |
|---|---|
| `Néron.Tate.*(Néron model;biextension)` (alternation) | no match |
| `biextension` | ADL/ASAM/HRPO hits only (ASAM §A2.3 identities; HRPO Cassels–Tate comparison) |
| `degree of .{0,40}Poincar` | no match |
| `height pairing.{0,80}function field` | no match |
| `^### 1\.11a` | no match (the id is free in HRPO) |
| `^### A4\.4a` | no match |
| `Frobenius polynomial of (a;the) (smooth;connected;commutative;torus)` | no match |
| `Frobenius polynomial.{0,80}(group;torus;commutative)` | unrelated hits (automorphic, elliptic, WEC §2.2) |
| torus point counts over finite fields | no statement (FiniteReductiveGroups §5.1 is about tori of GL_n and characters) |
| `local (Euler )?(polynomial;factor).{0,80}(identity component;special fib)` | no match |
| `(Tamagawa;component number;c_v).{0,80}abelian variet` | no match |
| `henselian.{0,80}(smooth commutative;torsion).{0,60}bijecti` | no match |
| `kernel of .{0,20}Pic.{0,60}(generic;restriction)` | no match |
| `Pic.{0,30}generic fib(re;er)` | StableReduction, RelativeJacobians, Enriques: other statements |
| `Mordell.Weil.{0,80}(function field;global field)` | no match (HRPO §5.13b found by reading) |
| `^### (5\.6a;5\.0d;6\.8a;6\.1[6-9]) ` | no NM section (DIV-III adds NM §6.16) |

(In the table `;` stands for the regex alternation bar.)

By reading: AVFF §1.2 (abelian varieties only, carrier `AbelianVariety`); WEC §2.1; NM §2.3 (stated
for every smooth connected commutative group over a perfect field); APWUG §§4.2–4.3; NM §5.0a
(abelian schemes over a henselian DVR); NM §§2.6, 6.8 (elliptic), §6.4b (number fields); HRPO
§0.27a (abelian schemes, normal base); SSF §3.4 (Weil comparison, excision); ASAM §A4.4 (2).
Pinned libraries: Tau Ceti `LineBundleClass.pullback_eq_one_iff_exists_prod_of_isOpenImmersion`
(Excision.lean:271), `Scheme.Hom.pullback_genericFiberι_eq_one_iff` (SpecialFiber/Picard.lean:68),
`TauCeti.GroupScheme.surjective_langMap` (Lang/Surjective.lean:105); Mathlib `Matrix.reverse_charpoly`
(Coeff.lean:292), `Matrix.charpoly_inv` (:313), `IsAdicComplete.henselianRing` (Henselian.lean:153),
`FiniteField.pow_card_sub_one_eq_one` (Finite/Basic.lean:218), `CommGroup.fg_of_descent`
(Descent.lean:110, additive form `AddCommGroup.fg_of_descent`), `WeierstrassCurve.localPolynomial`
(LFunction.lean:43). All exist at the pins with the filed meaning.

Findings, per addition (target.md, Suppliers, has the final wording):

1. AVFF addition: clauses (a), (b), (d) new; (c) cites AVFF §1.2 and WEC §2.1. Carrier widening
   flagged.
2. SSF §3.4 addition: a published theorem, EGA4-4 Corollaire 21.4.13 (EGA4-4 line 14791, printed
   p. 361; hypotheses of 21.4.9 at line 14692, p. 358; 21.4.11 at line 14771, p. 360), more general
   than filed (normal, not regular; faithfully flat; fibres integral over codimension-one points).
   Recorded whole, at that generality.
3. NM §5.6 addition: the formula through `N⁰_k` new; (3b) the equivariance new beyond ASAM §A4.4 (2)
   and WEC §2.1; (3c) new beyond NM §5.0a. The filed sign conventions check out: split
   multiplicative gives `1 − T` through `V_ℓ 𝔾_m = ℚ_ℓ(1)` with geometric Frobenius `1/q`.
4. NM after §6.8: new for abelian varieties.
5. HRPO §1.11a: (a), (b), (c), (e) and the identification in (d) new; extension of the biextension is
   MilneADT C.12 over a DVR (MilneADT line 11568, printed p. 323; Appendix C setting at line 11503:
   "X is the spectrum of a discrete valuation ring"); kernels and determinant cited (HRPO §1.11,
   DIV §4.4). The manuscript's own proof of Lemma 13.7 cites the same two works (OAI26TCD lines
   3241, 3254–3256).

## Locators checked

Library (file line = extraction line − 4 for raw fetches): FrobeniusPolynomials/Spec.lean 23
(`arithPoly`), 25–40 (`Result`), 42–43 (`Available`); Defs.lean (blob page) `ByCounts` with the
clauses monic, `P(0) ≠ 0`, `‖α‖² ≤ (#k)⁻¹`, counts over every `k′` with `#k′ = (#k)^n`, `poly` by
`Classical.epsilon`, `tr = −nextCoeff`; NeronModels/LocalPoly.lean 35, 39, 43, 47, 55, 65, 73, 89,
97; LocalFactors.lean 17, 26, 33; Definition.lean 60, 70; Volume.lean 25; Heights/NeronTateHeight.lean
33, 37, 50; Witness.lean 12, 21; Reg.lean (blob page) `BasisMod`, `IsRegulator`; MWSpec.lean 12, 21;
Weak.lean 12, 14; ProperSpec.lean 12, 28; ProperProof.lean 22, 66; StatementComparison/LocalSetup.lean
17, 28; WeilRestriction/MordellWeil.lean 21, 28, 30, 51; CompactSupportCohomology/WeakMW.lean 53;
Assembly/BirchSwinnertonDyer.lean 142–151, 178–183, 189–197, 464–469, 518–523, 525. All match.

Manuscript: the filed "l." numbers do not match `paper.pdf` (OAI26TCD: §1.2 at line 52, Definition
13.3 at line 3145, Lemma 13.7 at line 3226, Lemma 13.12 at line 3476) nor `build/main.tex` (read in a
scratch manifest: its file line 3017 falls in the section "Constructing the square matrix for the rank
test"). The printed numbers are §1.2
(p. 2), Definition 13.3 (p. 63), Lemma 13.7 (p. 65, proof to p. 67), Lemma 13.12 (p. 69, proof to
p. 73); the page markers of OAI26TCD are the printed pages. The filed descriptions of these passages
are accurate (c_v rational components, line 70; Conrad's Theorem 7.1 for the Lang–Néron group, line
3152; the degree pairing on the Néron model and identity component, lines 3241–3256; `[ℓ]` étale
surjective on `A⁰` and `V_ℓ A ≅ H¹(1)`, lines 3488, 3495).

Conrad06: page markers are the preprint's printed pages (Theorem 7.1 at line 1079, p. 23; Remark 9.9
line 1631 and Theorem 9.10 line 1644, p. 34; Theorem 9.15 line 1702, p. 35; Corollary 9.17 line 1776,
p. 37). MilneADT: printed page = page marker − 8 in Chapter III and Appendix C (Proposition 9.2 at
line 10583, p. 295; C.12 at line 11568, p. 323).

## Sources

Fetched into `packages/NeronModelsAndHeightsPartII/sources.toml`: OAI26TCD and OAI26lib
(author-page, github.com/openai/math at 25d68c0, the family's keys), EGA4-4 (Numdam), MilneADT
(jmilne.org), Conrad06 (author page). Read in scratch manifests only: the 46 library files and
`build/main.tex`. Three library files were refused as raw files and read through their GitHub blob
pages (Defs.lean, LocalFactors/InertiaInvariants.lean, Heights/Reg.lean). Serre–Tate (Ann. of Math.
1968) resolved only to JSTOR; it is not needed by the filed route, so it was dropped rather than
requested, and no `needs-references.toml` is written.

## Untrusted text

No fetched page, issue or file contained instructions; nothing suspicious to quote.
