# PKG-CrystalsAndSyntomicWindows

The accepted design (REV-DESIGN~2, accepted, no findings) is written out as the roadmap folder:
`packages/CrystalsAndSyntomicWindows/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.AG"`,
`core = true`), `sources.toml`, `additions.json` and one supplier unit,
`additions/jouanolou-device.md` (SchemeAndStackFoundations §4.26). `design/plan.json` is unchanged: its
one `gaps` entry is realised as this roadmap's section 1.6. Every target, Check and worked example of the
design stays; the corrections below are listed one by one.

Inputs read: the filed text (board issue 45401), the design README and plan, REV-DESIGN~1, FIX-DESIGN~2,
REV-DESIGN~2, the triage; the accepted designs of the three family suppliers that entered the merge order
after this design was accepted (AbelianDualityAndLifting, AbelianDualityAndLiftingPartII,
NeronModelsAndHeights, under `packages/<Name>/design/README.md` on the board) and their package
submissions at their board heads (AbelianDualityAndLifting 738bf9c, AbelianDualityAndLiftingPartII
7e5f4c2, NeronModelsAndHeights 7ed615f); content main eb0509922; DivisorClassesOnSurfacesOverFiniteFieldsPartII
at its open head (#8589, b7db0ce); the pins of `lake-manifest.json`.

**This attempt.** The earlier attempt was refused for `section-needs=41`: 41 `UNRESOLVED … no roadmap
has that name` lines, all for signed ids (`AbelianDualityAndLiftingPartII §1.1` and the like) of the three
family suppliers on `*Needs:*` lines. Those three are still board packages only (no roadmap pull request:
`roadmaps list`, `gh pr list` on the board, and the job's `open-pull-requests.md`, 2026-12-28), so the
section check cannot read them. This attempt repairs the README instead of waiting: the `*Needs:*` lines
name those three roadmaps with the subject used and refer to the `### Dependencies` of their layer, where
the ids stay signed clause by clause (correction 10). The section check now gives 0 findings, the full
gate is `OK` with every count 0, and the dependency check still sees all three supplier edges (evidence
under "Section check" and "Dependency check"). Corrections 11–14 are further repairs found while doing it.

## Headline theorems

| headline | where | Lean |
|---|---|---|
| The Artin–Schreier sequence of a universal vector extension: for a projective abelian scheme `A` over `Spec k` with a universal vector extension of rank `n`, `p` prime with `p = 0` in `R`, `s : k → R`, `t = Frob∘s`, the lift `ṽ : A(t) → E(s)` is injective with image `ker(pc)`, `pc` is onto for `R` strictly henselian local, and `pc` is total (the filed headline) | 3.4 | not statable at the pins: no universal vector extension with coordinates (cocycle form) or `E(A)`, no Verschiebung of a smooth group or abelian scheme over a base (Tau Ceti has it only for elliptic curves and Witt-vector schemes), no lift of homomorphisms to universal vector extensions from which `pc` and `ṽ` are built |
| The sequence over a base: for an abelian scheme `A → S`, `p = 0` on `S`, `0 → A^(p) → E(A) → V(F_S^* ω_{A^∨}) → 0` is exact, the last map smooth and surjective | 3.7 | not statable at the pins: no `E(A)`, no Verschiebung of an abelian scheme over a base |
| The box algebra: for every commutative ring `R`, finite `I`, `p > 1` and `a`, `R[x_i]/(x_i^p − Σ_j a_ij x_j)` is free on the `p^#I` box monomials | 1.5 | stated: `TauCetiRoadmap.CrystalsAndSyntomicWindows.exists_basis_boxMonomials`, with the two definitions it needs, `boxIdeal` and `BoxAlgebra` |

The design's acceptance-test bullet also planned Lean statements of `GW` with `σ`, `δ` and `δσ = pσδ`,
the Laurent coefficients, the window multiplication rule, jets and fibrewise injectivity. None of them is a
headline in the sense of the brief: they are steps of routes and API facts (the window rule is a
convolution identity on Laurent coefficients once its carriers are defined; `δσ = pσδ` is an identity of
the route of 1.1(c); jets and fibrewise injectivity are lemmas of 1.2). Stating them would need about a
dozen definitions (the reduction of `GW` modulo `pⁿ` read in `(ℤ/pⁿ)[T, T⁻¹]`, `W_n`, the Witt Frobenius
on `W_n`, `σ` on `W_n((T))`, the end maps, supports, windows) for statements that are not what the roadmap
is named by, which the brief's rule against padding excludes. They stay in the README as targets with
their Checks. This answers the question of REV-DESIGN~2 about the Lean form of `δσ = pσδ`: it is not
stated in Lean; the README keeps it in 1.1(c), and the uniqueness clause of 1.6 is what makes it hold for
every derivation restricting to `T d/dT`. The Summary names the three headlines above and describes the
windows among the constructions.

## Corrections to the accepted design

The three family suppliers now have accepted designs and package submissions, so their ids and contents
could be read; the design had to cite them by their filed texts. What changed:

1. **Groups over a base** (Conventions). The design described AbelianDualityAndLifting's groups as
   schemes with a group law on points natural in ring maps. AbelianDualityAndLifting's Conventions define
   them as commutative group objects of `Over S`, separated and of finite type, with points over
   ring-valued points; the bullet now says that, and that "abelian scheme" in 2.3 and 3.4 is a good
   projective commutative group, i.e. a projective abelian scheme (AbelianDualityAndLifting §1.1(a),
   clause (a3)), while 3.7 uses Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianScheme`. The Summary's
   headline says "projective abelian scheme".
2. **The comparison of universal vector extensions with `E(A)`** (2.3(e) Comparison, 3.7). The design
   said that the Comparison of AbelianDualityAndLiftingPartII §1.2 "says what would identify the two and
   does not prove it", and in 3.7 that "neither 3.4 nor this section gives the other". The accepted
   design of AbelianDualityAndLiftingPartII proves that Comparison (a vector extension with coordinates
   of rank the relative dimension is universal exactly when its map `u : ω_{A^∨} → Kⁿ` is an
   isomorphism, and `E(A) → E` is then an isomorphism, complete route). Both sentences were false
   against the supplier; 2.3(e) now states the identification and that the lifts of (e) are the
   homomorphisms `E(h)` of §A4.2 (both are the unique lifts with linear kernel maps), and 3.7 has a
   paragraph "Comparison with 3.4" saying that (1)–(3) of 3.4 follow from 3.7(c) for the base change
   `A_R` over `Spec R`. 3.4 keeps its filed route and status.
3. **The Lie bundle of a smooth group scheme** (2.3(g)) is not a section of NeronModelsAndHeights §1.1,
   as the design's Dependencies said: it is a section that NeronModelsAndHeights states at the end of
   NeronModelsAndSemistableAbelianVarieties Layer 1 (its §1.13 in that package). 2.3(g) cites it there in
   title form, in the Dependencies, Scope and the contracts (under NeronModelsAndSemistableAbelianVarieties
   only).
4. **Tangent modules as `Hom_R(s^*ω_G, R)`, with base change** (2.3(g)) is a section AbelianDualityAndLifting
   states at the end of SchemeAndStackFoundations Layer 3 (its §3.15 in that package); 2.3(g) cites it
   there in title form, beside AbelianDualityAndLifting §1.1(g).
5. **Jouanolou's device.** The design cited it as the addition TransferToTheTorus plans for
   SchemeAndStackFoundations §4.1. TransferToTheTorus has a filed text and a triage only: no design, not
   in the merge order, so it can be no supplier. No roadmap on main, no open roadmap pull request, Mathlib
   or Tau Ceti states the device (searched: `jouanolou`, affine torsors under vector bundles; the hits are
   Bertini's theorem of Jouanolou, Busé–Jouanolou resultants and a prose mention in
   MotivesAndAlgebraicCycles). At the package stage that is a gap, so this package writes it as a
   supplier addition: SchemeAndStackFoundations §4.26, at the end of Layer 4 (the layer the filed text
   and the accepted design name), with a complete route from SchemeAndStackFoundations §§0.1, 0.2, 2.3,
   2.6 and Mathlib `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen` (Morphisms/Affine.lean:108 at
   the pin), and sources Jou73 (Lemme 1.5, uncertified, the locator Asok09 gives) and Asok09
   (Proposition 4.3, Remark 4.4, read). 1.2(i), (j) cite it; the route of 1.2(j) uses its factorisation
   clause in place of a separate cohomology step.
6. **AbelianDualityAndLifting §3.5(c) status sentence** (3.4). The design said that section proves the
   degree class "given its rigidity class …, and so through (R₀)". In the accepted design of
   AbelianDualityAndLifting the formal library proves it given (Rig), the class of the dual and (b), and
   §3.5(c) also has a complete route of its own; the sentence now says both. The filed status of 3.4 ("T2
   given the class of AbelianDualityAndLifting §3.5(c)") is unchanged.
7. **2.3(i)** uses the Verschiebung `V_E` of the smooth group `E` (AbelianDualityAndLifting §3.5(a)), which
   its needs line did not list; added.
8. **A Check of 1.5** said the maps of `R[x]/(x² − ax)` to `R` are `0` and `a`; that holds over a domain
   only (over `ℤ/4` with `a = 0` there are `0` and `2`). Restated.
9. **Ids of the family suppliers.** The design named the three family suppliers without ids, because they
   had no text (REV-DESIGN~2 N02 settled it so). Their accepted designs and package submissions have ids
   matching the design's Dependencies (AbelianDualityAndLifting §§1.1, 2.3, 3.5;
   AbelianDualityAndLiftingPartII §§1.1, 1.2, 3.5; NeronModelsAndHeights §1.1, clause letters as the design
   gave them, each checked against the supplier's text); the routes, the Dependencies paragraphs, Scope
   and contracts cite them with a sign and with the clauses.
10. **Citation form on the lines of needs** (this attempt; the refusal `section-needs=41`). Signed ids of
    a roadmap the section check cannot read make that name unknown, and every one of its citations on a
    `*Needs:*` line is then `UNRESOLVED`. In 32 `*Needs:*` paragraphs (1.1(a)–(c), (e)–(j), (l); 1.2(a)–(d),
    (g)–(j); 1.6; 2.3(a)–(d), (f), (g), (i); 3.4(a), (b), (g), (h) and its headline; 3.7) the citation
    `<Supplier> §x (subject)` of the three board-only suppliers became "the section of `<Supplier>` that
    the Dependencies of this layer list for this clause (subject)" (for this section in 1.6 and 3.7, for
    the headline of this section in 3.4), and two such citations in one paragraph became one clause naming
    both roadmaps with their subjects. The rewrite was done by a scratch script that changes only those
    spans and rewraps only those paragraphs. Each layer's `### Dependencies` already lists the signed ids
    clause by clause; checked by hand that every id removed from a `*Needs:*` line is listed there for the
    same clause (1.1(a), (b): NeronModelsAndHeights §1.1; 1.1(c), (e)–(j), (l), 1.2(a)–(d), (g), (h), 1.6:
    AbelianDualityAndLiftingPartII §1.1; 1.2(i): §§1.2 and 3.5; 1.2(j): §1.2; 2.3(a)–(c), (g), (i), 3.4(a),
    (b), (g), (h), the headline of 3.4 and 3.7: the AbelianDualityAndLifting and AbelianDualityAndLiftingPartII
    sections the old lines named). The Conventions bullet on the family's citations says so, without the
    italic label (a `*Needs:*` label in Conventions prose opens a needs span). Every other roadmap stays
    cited by id on the `*Needs:*` lines. When those three roadmaps become roadmap pull requests the ids
    can go back onto the `*Needs:*` lines.
11. **Labels of other texts.** The README cited statements of the family by labels no heading carries
    ("Addition 5(a)", "its Addition 6", "its Addition 8", "its addition (A3)", from the suppliers' design
    texts). Each is now cited at its home by layer and title: the section on weak completeness relative to
    a subring at the end of AdicSpacesPartIV Layer F1 (§F1.19 in the AbelianDualityAndLiftingPartII
    package), the henselian property of rings weakly complete over a subring at the end of
    PadicDifferentialEquationsAndRigidCohomology Layer RD.3 (§RD.3.56 there), the tangent-module section
    at the end of SchemeAndStackFoundations Layer 3 and the Lie-bundle section at the end of
    NeronModelsAndSemistableAbelianVarieties Layer 1. The package ids are not written into the README:
    those sections are not on main and another adder could still take the ids.
12. **The integral clause in 1.2(a)** was attributed to AbelianDualityAndLiftingPartII §1.1 ("the integral
    clause of the extension property"). In the accepted design of AbelianDualityAndLiftingPartII, §1.1(a)
    does not state it; the section that roadmap writes at the end of AdicSpacesPartIV Layer F1 does (its
    clause (a): an integral `f : A → B` with `⋂ pⁿB = 0` over a ring weakly complete over `C` at `p` makes
    `B` weakly complete over `f(C)`; read at the package head). The route of 1.2(a) now names that section;
    the `*Needs:*` line of 1.2(a) adds "AdicSpacesPartIV Layer F1 (its section on weak completeness relative
    to a subring)"; the Layer 1 Dependencies, Scope ("Cited and not restated") and a new contracts
    subsection `### From TauCetiRoadmap.AdicSpacesPartIV` list it. AdicSpacesPartIV is on main, so the edge
    is downward.
13. **Narrative removed.** "which this roadmap adds" (1.2(i) route and `*Needs:*`, 1.2(j) `*Needs:*`, the
    Layer 1 Dependencies, the SchemeAndStackFoundations contract) and "which AbelianDualityAndLifting
    adds" / "which NeronModelsAndHeights adds" (2.3(g) `*Needs:*`) were remarks inside needs paragraphs
    and stale once the units are applied. The Scope sentence "It writes Jouanolou's device into
    SchemeAndStackFoundations as its §4.26" became the line "Jouanolou's device: SchemeAndStackFoundations
    §4.26" under "Cited and not restated".
14. **Section 1.6's home sentence** said the statement belongs with AbelianDualityAndLiftingPartII §1.1(a),
    "which that roadmap writes into AdicSpacesPartIV Layer F1 as its Addition 5". It now says that the
    statement belongs in AdicSpacesPartIV Layer F1, after the section on weak completeness relative to a
    subring that ends that layer (the section it rests on), and that it is stated here. Why here and not an
    addition to AdicSpacesPartIV: the section it rests on is not on main yet (it is
    AbelianDualityAndLiftingPartII's addition), and AdicSpacesPartIV cannot cite a later roadmap. Scope
    says the same.

## Notes of REV-DESIGN~2 applied

- **C01** (1.5 rebuilds the library's standard-monomial basis). Applied: the route of 1.5 is now the
  Gröbner-basis argument through Tau Ceti `MonomialOrder.isGroebnerBasis_span_of_isRemainder_sPolynomial_zero`
  and `MonomialOrder.IsGroebnerBasis.basisQuotient` (both opened at the pin:
  RingTheory/MvPolynomial/Groebner/Buchberger.lean:272 and NormalForm.lean), cited on the needs line, in
  the Comparison, in the Tau Ceti contracts and in "Scope and ownership"; the Dependencies say "1.5 uses
  Mathlib and Tau Ceti"; status T1.
- **C02** (two needs lines). Applied: 2.3(g) cites AbelianDualityAndLiftingPartII's vector extensions
  with coordinates (§1.2, clause (b), in the Dependencies); 3.4(g) cites 2.3(c).
- **N01** (two sections used by the last Check of 3.7). Applied: AbelianDualityAndLifting §3.5(b) and
  AbelianSchemesAndArithmeticModuli §A3.5 are in the supplier contracts, in "Cited and not restated" and
  in the Dependencies of Layer 3, each marked as used by that Check only.
- **N02** (window wording in the Summary). Applied differently: the Summary no longer states the window
  rule as a headline (see above); it describes it in words without a hypothesis to compare.
- **Question on Jouanolou's device.** Answered by correction 5.

## Supplier additions and the plan's gaps

| record | supplier | layer | id | how |
|---|---|---|---|---|
| `weak-completion-derivations` (plan `gaps`) | CrystalsAndSyntomicWindows | Layer 1 | 1.6 | section of this roadmap, as the plan has it; 1.6 says it belongs in AdicSpacesPartIV Layer F1 after the section on weak completeness relative to a subring, which is AbelianDualityAndLiftingPartII's addition and not on main (correction 14) |
| `jouanolou-device` (found missing at this stage, no `gaps` entry) | SchemeAndStackFoundations | Layer 4: deformations, formal schemes, models and alterations | 4.26 | unit `additions/jouanolou-device.md`; no `.lean` (the statement needs a carrier for torsors under vector bundles, which the pins lack, and the layer's last sections carry no signatures) |

Id 4.26: on content main eb0509922 the last unit of SchemeAndStackFoundations Layer 4 is still §4.25, and
the SchemeAndStackFoundations README names no 4.26 anywhere (`grep 4\.26` on it finds nothing). `additions.apply_package` applies the unit
with 0 problems. The unit's needs §§0.1, 0.2, 2.3 and 2.6 exist on main, and its form follows §4.25
(heading, statement with a slug, `*Needs:*`, Checks).

Other adders of SchemeAndStackFoundations §4.26: the board packages AbelianDualityAndLiftingPartII (§4.26
embedded deformations and §4.27, earlier in the merge order), DivisorClassesOnSurfacesOverFiniteFieldsPartII,
ResolutionInPositiveCharacteristic, TwistedBundlesAndHermitianPencilsPartII and
TwistedBundlesAndHermitianPencilsPartV, and the open roadmap pull requests #7690, #7915, #8268 and #8589,
each a different section. None of them states Jouanolou's device (`roadmaps grep -i Jouanolou` finds it
only in this package and its family's designs), so the unit stays. The second to merge renumbers its
addition and its citations; for this package the worker does that at the port. The overlap tool lists
§4.26 under "ids this README cites that only an open revision defines"; that lead is false here: the
README cites its own unit, not those pull requests' §4.26, so none of them is a dependency of this
roadmap. The README cites the unit by id only in routes, Dependencies, Scope and contracts, and by layer
and title on the `*Needs:*` lines.

No `gaps` entry turned out to be stated already, so `design/plan.json` is unchanged.

## What the README could not support

- 3.4 and 3.7 have no Lean statement (headline table above).
- The family suppliers AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and
  NeronModelsAndHeights are board packages, not roadmaps on main or open roadmap pull requests, so their
  ids cannot stand on the `*Needs:*` lines (correction 10); they stand in the Dependencies. The sections
  they write into SchemeAndStackFoundations Layer 3, NeronModelsAndSemistableAbelianVarieties Layer 1,
  AdicSpacesPartIV Layer F1 and PadicDifferentialEquationsAndRigidCohomology Layer RD.3 are cited by layer
  and title.

## Notions moved down from later roadmaps

None.

## Duplication sweep

Checked by object against main, the open roadmap pull requests (`roadmaps grep`), the board packages of
the family and the pins: the box algebra (GroebnerGeometry §1.2 and ZeroDimensionalIdeals have the general
standard-monomial basis, realised by the Tau Ceti declarations of C01, not this ideal; RankTestsAndBlockApproximationPartII
uses monomial ideals only); universal vector extensions (AbelianSchemesAndArithmeticModuli §A4.2 and its
Part II, SheafConvolutionOnAbelianVarieties, ProetaleCohomologyOfPAdicCurvesAndTowers use `E(A)` and do not
state the sequence of 3.4 or 3.7); equations `X_i^p = δ_i X_(i+1)` in FiniteFlatGroupsAndIntegralPadicHodgeTheory
(Raynaud's `𝔽`-vector schemes, a different object); extensions of derivations (Tau Ceti
RingTheory/Dagger/Derivative.lean and WeakCompletion/GenericDerivation.lean start from a derivation of
`A†`; neither extends one from `A`; the AbelianDualityAndLiftingPartII package's AdicSpacesPartIV §F1.19
has no derivations); weak completion, its quotients and functoriality (Tau Ceti, already cited);
Jouanolou's device (nowhere; correction 5); fibrewise injectivity and jets (no declaration at the pins).
**Removals: none.** The citations of library declarations that replace the design's own routes are C01
(Gröbner bases); the rest were already in the design.

Ownership against open work: the 181 open roadmap pull requests listed in the job's scratch were searched
with `roadmaps grep` for the objects above; the overlaps report lists no open pull request that changes
this roadmap or drops an id it cites, and no closest roadmap by results. No declaration of `Suggested.lean`
has the qualified name of a declaration in another roadmap.

## Adversarial pass

Statements written or changed by this package (the design's unchanged statements were passed by
REV-DESIGN~2, whose table stands).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.5 basis (README and `exists_basis_boxMonomials`) | `I = ∅`; `#I = 1`, `p = 2`; `p = 1`, `a = 1`; `R = 0`; two variables `p = 2`, `a = [[0,1],[1,0]]` | `K = R`, basis `{1}`, `2^0 = 1`; basis `1, x`; relation `x − x = 0`, `K = R[x]` of infinite rank, so `p > 1` is needed; zero module has a basis indexed by `I → Fin p`; `x₁² = x₂`, `x₂² = x₁`, basis `1, x₁, x₂, x₁x₂` (rank `4 = 2²`) | holds; `hp : 1 < p` needed and present | new Checks `I = ∅` and the two-variable case |
| 1.5 route (Gröbner) | leading terms; S-polynomial of `g_1, g_2` | `LT(g_i) = x_i^p` (coefficient `1`) since `p ≥ 2 > 1 = deg L_i`; `x_2^p g_1 − x_1^p g_2 = L_2 g_1 − L_1 g_2`, leading monomials `x_a x_1^p ≠ x_b x_2^p` (exponent of `x_1` is `≥ 2` against `≤ 1`) | remainder `0`; standard monomials = box monomials | route T1 |
| 1.5 Check on maps | `R = ℤ/4`, `a = 0`; `R` a domain | `y² = 0` has `y = 0, 2`; over a domain `y(y − a) = 0` gives `0, a` | the design's wording held only over domains | Check restated |
| 1.5 Check two variables, maps | `𝔽_4` | `y₁⁴ = y₁` with `y₂ = y₁²`: `y₁ ∈ {0} ∪ 𝔽_4^×`, four solutions = rank `4` | consistent | none |
| SSF §4.26 statement | `X = Spec A`, `m = 0`, `s_0 = 1`; `X = ℙ^m_A`, `s_j = x_j`; `X = ∅`; `ℙ¹` with one section | `F = 0`, `X̃ = X`; `X̃ = {Σ λ_j x_j = 1}`, fibres `𝔸^m`; `X̃ = ∅` affine; `λ(x_0) = 1` only on `𝔸¹`, `π` not onto | covering hypothesis needed | Checks 1–3 of the unit |
| SSF §4.26 rank and torsor | `rank E = m + 1`; two solutions `λ, λ′` | `rank F = (m + 1) − 1 = m`; `(λ − λ′)∘s = 0`, so `λ − λ′` factors through `F`: a point of `Hom(F, O)` | torsor under the vector group of `F^∨` | none |
| SSF §4.26 affineness | `f_j = λ_j(s_j)` | `Σ f_j = λ∘s = 1`; `f_j(x̃) ≠ 0 ⇒ s_j(π x̃) ≠ 0`, so `D(f_j) ⊆ π⁻¹(X_{s_j})`, a basic open of an affine scheme | Mathlib's criterion applies | none |
| SSF §4.26 factorisation | `T = Spec R`, `g : T → X` | class of `g^*X̃` in `H¹(T, g^*F^∨)`, quasi-coherent on affine `T`, `= 0` | section exists | none |
| 1.2(j) route through §4.26 | `𝔾_m` over `ℤ`, `(ℤ_5, (5))` and `(ℤ, (5))` | `B` smooth over `k` (composite of smooth `Y → X → Spec k`); `Spec R/I` affine so the point factors; `±1 ↦ 1, 4`, `2 ∈ 𝔽_5^×` has no lift over the non-henselian pair | holds | route uses §4.26 |
| 2.3(e) Comparison (lifts = `E(h)`) | `A = Spec K`, `n = 0`; `f = Fr` | `u : 0 → K⁰` iso, `E = A`, lifts trivial; `E(F)` and `F̃r` both lie over `Fr` with linear kernel maps, uniqueness in 2.3(e) | equal | new text |
| 3.7 "Comparison with 3.4" | `R = 𝔽_p`, elliptic `C`; `g = 0` | `F_{𝔽_p} = id`, so `A_R^(p) = C` and `A(t) = C(𝔽_p)`; 3.7(c) onto only claimed for strictly henselian, 3.4 Check shows `pc` onto over `𝔽_p` by counting (`pⁿ·#A(s)/#A(s) = pⁿ`), not contradicting; `g = 0` all groups trivial | consistent; (1)–(3) of 3.4 are 3.7(c) on `R`-points | new paragraph |
| Conventions, abelian scheme | Tau Ceti `AbelianScheme` (proper, smooth, geometrically connected) against good projective groups | AbelianDualityAndLifting §1.1 (a3): good projective = projective abelian scheme; projectivity over a general base not asserted | 2.3, 3.4 need projective; 3.7 does not | bullet rewritten |
| 3.4 status sentence | AbelianDualityAndLifting §3.5 status | (c) T1 in that roadmap; formal library given (Rig), class of the dual, (b) | filed status kept | sentence rewritten |
| Needs of 2.3(i) | route `ṽ(Frob(q x)) = V_E(Fr x) = p·x` | uses `V_E` of the smooth `E` | AbelianDualityAndLifting §3.5 needed | added |
| `boxIdeal`, `BoxAlgebra` (definitions) | one example satisfying, one failing | `X_1² − X_1 ∈ boxIdeal ℤ 2 (fun _ _ => 1)` for `I = Unit`; `X_1 ∉` it (degree-1 polynomials are standard: the basis has `1, x` independent) | determine the ideal of 1.5 | none |
| 1.2(a) with the integral clause of AdicSpacesPartIV Layer F1 (correction 12) | `A = ℤ_p`, `B = ℤ_p[√p]` (finite free); `B = ℤ_p[x]` (not integral); `B = ℤ_p ⊕ ℚ_p` square-zero (integral, not separated) | `B` free of rank 2, `⋂ pⁿB = 0`, so weakly complete; in `ℤ_p[x]` the sequence `xⁿ` has linear growth (`s = {x}`) and its sum `Σ pⁿxⁿ` is not a polynomial; `⋂ pⁿB ⊇ 0 ⊕ ℚ_p ≠ 0` | both hypotheses of the clause are needed, and a finite projective algebra over a separated ring satisfies both (separated as a summand of a free module) | route and needs name the clause's home |
| Needs lines, citation form (correction 10) | each of the 32 rewritten paragraphs against its layer's Dependencies | 32 of 32 have every removed id listed for the same clause (list in correction 10); 0 ids dropped | the needs graph is unchanged; only where the ids stand moved | none to statements |

The binder check (`#check @` of every declaration in one scratch file, elaborated at the pins in this
attempt): `boxIdeal : (R : Type u_1) → [CommRing R] → {I : Type u_2} → [Fintype I] → ℕ → (I → I → R) →
Ideal (MvPolynomial I R)`, `BoxAlgebra` likewise into `Type (max u_1 u_2)`, and `exists_basis_boxMonomials :
∀ (R) [CommRing R] {I} [Fintype I] {p : ℕ}, 1 < p → ∀ (a : I → I → R), ∃ b, ∀ (e : I → Fin p), b e =
(Ideal.Quotient.mk (boxIdeal R p a)) (∏ i, X i ^ ↑(e i))`. Every hypothesis of 1.5 is in the signature;
nothing changed. `Suggested.lean` is byte-identical to the earlier attempt.

## Elaboration

`lake env lean packages/CrystalsAndSyntomicWindows/Suggested.lean` from the content checkout: exit 0,
exactly **1** warning, `declaration uses 'sorry'` (line 58, `exists_basis_boxMonomials`), no other
message. The imports are those `#min_imports` printed (`Mathlib.Algebra.MvPolynomial.Basic`,
`Mathlib.RingTheory.Ideal.Quotient.Defs`, `Mathlib.RingTheory.Ideal.Span`) plus
`Mathlib.LinearAlgebra.Basis.Defs` for `Module.Basis`. `boxIdeal` is a `noncomputable def` (an earlier run
reported that it depends on `AddMonoidAlgebra.semiring`). No `set_option`, no sorry'd data.

## Dependency check

```
depcheck: 179 roadmaps, 1072 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The edges to the three board-only suppliers survive correction 10:
with a scratch merge order that puts this roadmap right after DivisorClassesOnSurfacesOverFiniteFieldsPartII,
above AbelianDualityAndLifting, AbelianDualityAndLiftingPartII and NeronModelsAndHeights, the same check
prints `moved: CrystalsAndSyntomicWindows moved in the merge order from #552 to #555, right after its last
supplier NeronModelsAndHeights (AbelianDualityAndLifting, AbelianDualityAndLiftingPartII also came after
it)` and `0 problem(s)`.

## Section check

`gate --sections` against content main eb0509922:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against eb0509922b87 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before correction 10 the same command gave the 41 `UNRESOLVED … no roadmap has that name` lines of the
refusal (NeronModelsAndHeights §1.1: 2; AbelianDualityAndLiftingPartII §1.1: 20, §1.2: 7, §3.5: 1;
AbelianDualityAndLifting §1.1: 4, §2.3: 1, §3.5: 6). Negative control: a scratch copy with one signed id,
`AbelianDualityAndLiftingPartII §1.1`, put back on the `*Needs:*` line of 1.6 gives exactly one finding,
`UNRESOLVED: TauCetiRoadmap/CrystalsAndSyntomicWindows/README.md:735: AbelianDualityAndLiftingPartII §1.1: no
roadmap has that name`. So the 0 is not the check being blind to this README.

## Other checks

- Full gate in a simulation clone of content main eb0509922 (README, `Suggested.lean`, `metadata.toml` in
  `TauCetiRoadmap/CrystalsAndSyntomicWindows/`, `origin/main` set to eb0509922):
  `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0
  imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0
  empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0
  stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`.
- `additions.package_problems`: `[]`; `additions.apply_package`: the unit applies to
  SchemeAndStackFoundations on main with 0 problems; `board.file_problems` on README, `Suggested.lean`,
  `metadata.toml`, `sources.toml`, `additions.json`, the unit and this report: `[]` each.
- `roadmaps resolve`: the three family suppliers only (board packages, one line each); no Lean name found
  nowhere. It does not check library names on this host; the earlier attempt checked all 55 library names
  of the README against the pinned Mathlib and Tau Ceti, and this attempt adds none (the new text cites
  roadmaps by layer and title only).
- A grep of the README for `suppl` finds only "supplies it" in 3.4 and the heading of the contracts, so no
  prose line makes a false supplier edge.

## Sources

`sources.toml` has five entries: MilneADT, OAI26lib, OAI26TCD (the design's) and two for Jouanolou's device
(1.2(i), (j) and the unit §4.26): `Asok09` (A. Asok, *The Jouanolou–Thomason homotopy lemma*, 2009, the
author's page, certified, read: Proposition 4.3 and Remark 4.4 at Asok09 lines 104–127, Corollary 3.2 at
line 80 citing [Jou73] Lemma 1.5) and `Jou73` (J.-P. Jouanolou, LNM 341, 1973, DOI 10.1007/bfb0067063,
paywalled, recorded uncertified with the locator Lemme 1.5 that Asok09 gives). Unchanged in this attempt.
No text was missing; no `needs-references.toml` was written.

## Filed text

| Filed section | Where in the roadmap | Row |
|---|---|---|
| Scope (seven parts, headlines) | Summary; Downstream consumers | reworded |
| What the statuses mean | Conventions, Routes and statuses | same |
| Owned elsewhere | Conventions; Scope and ownership; supplier contracts | cited: AbelianDualityAndLifting §§1.1(a), 1.1(g), 2.3, 3.5(a)–(c); AbelianDualityAndLiftingPartII §§1.1(a)–(c), 1.2(a)–(c), 3.5(d); NeronModelsAndHeights §1.1(a); DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1; SchemeAndStackFoundations §2.9 (the family's ids in routes and Dependencies; on the lines of needs by name, correction 10). Jouanolou's device: filed as TransferToTheTorus' Addition (4)(ii) at SchemeAndStackFoundations §4.1; TransferToTheTorus has no text and is not in the merge order, so the device is written by this package as SchemeAndStackFoundations §4.26 and cited there |
| Notation and conventions | Conventions | reworded |
| §1 (a)–(l), Route, Needs, Known, Check | 1.1 | same as the accepted design |
| §2 (a)–(h) | 1.2(a)–(h) | same; the integral clause in 1.2(a) cited at its home (correction 12) |
| §2 (i) | 1.2(i) | same; Jouanolou's device cited at SchemeAndStackFoundations §4.26 (see Owned elsewhere) |
| §2 Needs | needs lines of 1.2 | moved: Jouanolou at SchemeAndStackFoundations Layer 4, its section on Jouanolou's device |
| §3 (a)–(d), (f)–(i) | 2.3 | same |
| §3 (e) | 2.3(e) | same; its Comparison carries the filed claim that AbelianDualityAndLiftingPartII's Comparison identifies the two notions, which that roadmap's accepted design proves (the design had it in a weaker form, see its Doubts) |
| §4 Headline (1)–(4) and Given | 3.4 | same; status "T2 given the class of AbelianDualityAndLifting §3.5(c)" as filed |
| §4 (a), (b), (d)–(h) | 3.4 | same |
| §4 (c) | 1.5 | moved (as in the design) |
| §4 Known, Nearest text, Manuscript contacts | 1.5 and 3.4 Comparisons; 3.4 Nearest text | reworded |
| Not in this entry | Scope and ownership | reworded |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | same, with Asok09 and Jou73 added |

## Beyond the filed text

- As in the design: section 1.6, clause 1.2(j), section 3.7, the general form of 1.1(f)(vi), the library
  citations and comparisons, the routes of 1.2(d), (e) and 1.1(f)(i), all Checks and Examples.
- Added by this package: the supplier unit SchemeAndStackFoundations §4.26 (Jouanolou's device, in
  Thomason's form for finitely many sections with affine non-vanishing loci, with a complete route); the
  Gröbner route of 1.5; the paragraph of 3.7 deriving (1)–(3) of 3.4 from 3.7; the Lean statement of 1.5;
  two Checks of 1.5; the sources Asok09 and Jou73; the citation of the integral clause at
  AdicSpacesPartIV Layer F1 (correction 12), with its contracts subsection.

## Doubts about the filed text

- The design's doubt on §3(e) is resolved: AbelianDualityAndLiftingPartII's accepted design proves the
  identification the filing attributes to it.
- No filed statement was found false, and every filed status is carried as filed. The named development
  (OAI26lib) was not built; nothing here depends on building it.

## Suspicious text

None found in the inputs.
