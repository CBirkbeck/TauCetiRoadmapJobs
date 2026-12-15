# Review of SchemeAndStackFoundations (pull request #4629 at ce4bb71)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 88 changed lines since `72435ad`. It checks the supplier addition of §§0.32–0.34 and the AGLR reference against Stacks Lemma 15.51.8 (07QR), AGLR (arXiv v2) §2.2 and Stacks Morphisms §§29.48 and 29.56, with every Check computed and the consumer DiamondsAndVStacksPartII's citations of the new sections resolved. Changes are needed for one finding: §0.34 defines seminormal rings, which DiamondsAndVStacks D6.9 on `main` already owns as `IsSeminormalRing`, so one object now has two owners; the statements of §§0.32–0.34, their routes and their Checks are otherwise correct as written. There are three small corrections and no format note, and nothing is left for a human to decide.

## R01 (P2) — §0.34 defines seminormal rings a second time: DiamondsAndVStacks D6.9, on `main`, already owns the same predicate as `IsSeminormalRing`

With the change, two roadmaps own one object. An implementer of DiamondsAndVStacksPartII D10.13, whose proof sketch takes the seminormality of `A[1/π]` from DiamondsAndVStacks D6.9 and absolute weak normality from §0.34, meets two predicates that have to be bridged. PerfectoidTowers and CrystallineCohomology already consume D6.9's predicate.

§0.34 (line 2703) opens "A ring `A` is seminormal if for all `a, b ∈ A` with `a³ = b²` there is a unique `c ∈ A`…", and line 2708 asks to "Define *IsSeminormalRing*, … and their scheme forms". DiamondsAndVStacks README, "Affine seminormality predicate" in D6.9 (line 9022), defines the same predicate: reducedness with unique square–cube lifting, Stacks 0EUL. Its `Suggested.lean` declares it at line 231 as `TauCetiRoadmap.DiamondsAndVStacks.IsSeminormalRing`. On `ℚ`, `ℤ/4` and `k[t², t³]` both definitions give yes, no (`(0, 0)` has the two roots `0` and `2`) and no. The pull request does not change DiamondsAndVStacks. §0.34 cannot cite D6.9, because DiamondsAndVStacks takes SchemeAndStackFoundations §§1.20, 2.3 and 2.5 as suppliers.

The smallest repair, offered both ways, is the author's choice:

- (a) Drop *IsSeminormalRing* and the seminormal scheme form from the list of what §0.34 defines. Keep the square–cube clause inside the definitions of absolute weak normality and weak normality, as Stacks Definition 29.48.1 does. Add one sentence under Scope and ownership saying that seminormal rings and seminormalization are DiamondsAndVStacks D6.9's, and that D6.9's `IsSeminormalRing` is that clause.
- (b) Keep §0.34 as the owner, which the direction of supply favours. In this pull request, make D6.9's affine seminormality predicate cite §0.34; D6.9's item and its Checks stay.

## C01 — The change records no consumer of §§0.32–0.34 under Downstream consumers

A reader of this roadmap cannot see that DiamondsAndVStacksPartII rests on the new sections. §0.31's consumer, by contrast, is recorded (line 9933). DiamondsAndVStacksPartII cites §0.32 in D10.11 (its README line 1172), §0.34 in D10.13 (line 1202) and D11.20, and §0.33 in D11.20 (line 1714). Downstream consumers (lines 9895–9939) names none of these.

One sentence at the end of that section's last paragraph would record them, for example: "DiamondsAndVStacksPartII uses the G-rings of §0.32 in D10.11, absolute weak normality (§0.34) in D10.13 and D11.20, and the closed-point test of §0.33 in D11.20."

## C02 — §0.34's weakly normal schemes stand beside §0.26's `Scheme.IsWeaklyNormal` with no sentence relating them

An implementer finds two notions under one name in Layer 0. DiamondsAndVStacksPartII D10.13 has to explain the difference itself.

§0.26 (line 2284) defines weak normality for reduced schemes of finite type over a perfect field: every finite birational universal homeomorphism from a reduced scheme is an isomorphism (Zhu, §A.2.1, p. 49). §0.34 defines it by seminormality together with the condition on `x ∈ Q(A)` with `ℓx, x^ℓ ∈ A`. On §0.26's domain the two agree. The normalization is finite there, and the weak normalization is the largest subring of it that is universally homeomorphic over `A` (Stacks, Lemmas 29.56.1 (0H3J) and 29.56.10 (0H3T)). Both give "no" on `k[t², t³]` and both give "yes" on `k[t² − 1, t³ − t]` for odd `p`.

One sentence in §0.34 saying that its scheme form agrees with §0.26's `Scheme.IsWeaklyNormal` on reduced schemes of finite type over a perfect field would settle it. A Check on the cusp would do as well.

## C03 — §0.33's first claim does not need `f` to be finite

As written, the section is narrower than the foundations statement, so a consumer with a non-finite map of finite-type `k`-schemes would have to restate it. The route uses finiteness only to make the diagonal closed. For any morphism of schemes locally of finite type over `k`, `Δ(Y)` is locally closed in the Jacobson scheme `Y ×_X Y`, and a locally closed subset that contains every closed point is the whole space. Finiteness, through integrality, is needed only for the universal-homeomorphism claim.

The author might state the universal-injectivity claim for `f` locally of finite type and keep finiteness for the second claim.

## Questions for the author

- §0.34 (v) rests on weak normality ascending along regular maps and descending along faithfully flat regular ones. The README cites this to AGLR's proof of Proposition 2.15, which invokes Manaresi (1980), Proposition III.3, and applies it to excellent rings only. Does Manaresi's statement hold for every regular map of Noetherian rings, as (v) states it? I could not read Manaresi's paper (no legal copy found).

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §0.32: `R^sh` of a Noetherian local G-ring is a G-ring (Stacks 15.51.8, 07QR) | `R = k`; `R = ℤ_p` | `k`: `R^sh = k^sep`, Artinian, G-ring. `ℤ_p`: `R^sh = ℤ_p^ur`, completion `W(𝔽̄_p)`; generic fibre `W(𝔽̄_p)[1/p]` a characteristic-0 field; closed fibre `𝔽̄_p` | holds; 07QR states it for `R^h` and `R^sh` | none |
| §0.32: `(R^sh)^∧` normal when `R^sh` is | `R = ℤ_p` | `ℤ_p^ur` is a DVR (normal); `W(𝔽̄_p)` is normal; regular map by `regular_map_completion` (§0.21) | holds | none |
| §0.33 closed-point test | `k[t^p] ⊂ k[t]` (char `p`); node normalization (char ≠ 2); `Spec ℂ → Spec ℝ` | Frobenius: `k[t,s]/(t−s)^p`, one point per fibre. Node: two points over the node, so the hypothesis fails. `ℂ⊗_ℝℂ ≅ ℂ×ℂ`: two points | statement and Checks hold; algebraic closure is needed | none |
| §0.33 without finiteness (C03) | `𝔸¹∖0 → 𝔸¹`; line with doubled origin `→ 𝔸¹` | open immersion: at most one preimage, universally injective; doubled origin: two preimages of `0`, so the hypothesis fails | general first claim consistent | C03 |
| §0.34 definitions vs AGLR Def. 2.12 and Stacks 29.48.1, 29.56.10 | `𝔽_p`; `𝔽_p[t]`; `k[t²,t³]`; `ℤ/4` | `𝔽_p`: `ℓ = p` forces `b = 0`, `c = a^{1/p}` unique, so awn. `𝔽_p[t]`: `(t, 0)` has no root, so not awn; normal, hence WN. Cusp: `c = t ∉ A`. `ℤ/4`: roots `0, 2` | agree; the `Q(A)` form ⇔ `z^p∣w^p, z∣pw ⇒ z∣w` | none |
| §0.34 (i) | Stacks 29.48.7 (0EUS); cusp in characteristic 0 | 0EUS gives an initial universal homeomorphism, an isomorphism iff the source is awn; `k[t]` is awn by (iv), so `X^awn = Spec k[t]` | holds | none |
| §0.34 (ii) | `A = ℤ_p + pO_L`, `B = O_L`, `L/ℚ_p` unramified quadratic | `A`: `x̄^p ∈ 𝔽_p ⇒ x̄ ∈ 𝔽_p`, so WN, torsion-free, awn. `Spec B → Spec A` is a 2-point homeomorphism; `𝔽_{p²}⊗𝔽_{p²}` has 2 points (not universal); `B ≠ A` | "universal" needed; Check true | none |
| §0.34 (iii) | cusp in characteristic 0; `𝔽_p[t]` | characteristic 0: `A^awn = k[t] = A^ν`. `𝔽_p[t]^awn` is the perfection, and `t^{1/p} ∉ 𝔽_p(t) = Q(A)` | holds; characteristic 0 needed | none |
| §0.34 (iv) | general; `𝔽_p[t]` | `ℓ` a nonzerodivisor, hence invertible in `Q(A)`: `x = b/ℓ` ↔ `(a,b) = (x^ℓ, ℓx)`; uniqueness by torsion-freeness. `𝔽_p[t]`: WN, not awn | holds; torsion-freeness needed | none |
| §0.34 (v) | `ℤ_p → ℤ_p[t]`; `𝔽_p → 𝔽_p[t]` | `ℤ_p`, `ℤ_p[t]` normal and torsion-free, both awn. `𝔽_p` awn, `𝔽_p[t]` not: torsion-free hypothesis needed | consistent; the ascent step is from AGLR Prop. 2.15 proof (Manaresi III.3) | question |
| §0.34 last sentence | `A = ℤ_p+pO_L`, `B = O_L`; `A = k[t]` | `O_L` over `A`: homeomorphism, not universal, so no contradiction. `A` normal: `B ⊆ A^ν = A` | holds | none |
| R01: §0.34 seminormal vs DiamondsAndVStacks D6.9 `IsSeminormalRing` | `ℚ`; `ℤ/4`; `k[t²,t³]` | both: yes; no; no | one predicate, two owners | R01 |
| C02: §0.34 WN vs §0.26 `Scheme.IsWeaklyNormal` | cusp; `k[t²−1, t³−t]`, `p` odd | cusp: both no. Node: §0.26 Check yes; §0.34: `x(1)^p = x(−1)^p ⇒ x(1) = x(−1)`, so yes | agree on the common domain | C02 |
| §0.31 (relied on by §0.32) | Stacks 15.51.14 (0AH2), 15.51.15 (0AH3) | 0AH2: completion of a G-ring along any ideal is regular. 0AH3: the henselization of a pair over a G-ring is a G-ring | locators hold | none |
| AGLR reference line (README line 10727) | arXiv v2, printed pages | Def. 2.12, Lemma 2.13 and Prop. 2.15 on p. 12; Prop. 2.18 on pp. 13–14 | true; the line states nothing else | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | §0.12 (strict henselization via `TauCeti.StrictHenselization.algebra`) | yes | yes | |
| §0.32 | §0.21 (`IsGRing`, `regular_map_completion`) | yes | yes | |
| §0.32 | §0.31 (*IsGRing.henselization*) | yes | yes (0AH3) | |
| §0.32 | Tau Ceti `StrictHenselization.algebra`, `Excellence.IsGRing` | yes (`RingTheory/StrictHenselization/Algebra.lean`, `RingTheory/RegularLocalRing/GRing.lean`) | yes; the statement, written against them, elaborates at the pins | |
| §0.33 | §0.23 (`isUniversalHomeomorphism_iff_isIntegralHom_universallyInjective_surjective`) | yes | yes | |
| §0.33 | Mathlib `UniversallyInjective.iff_diagonal`, `LocallyOfFiniteType.jacobsonSpace`, `pointEquivClosedPoint` | yes (`Morphisms/UniversallyInjective.lean`, `Morphisms/FiniteType.lean`, `AlgClosed/Basic.lean`) | yes | |
| §0.34 | §0.20 (Nagata: finite normalization) | yes | yes | |
| §0.34 | §0.21 (regular maps, `regular_map_completion`, excellent ⇒ G-ring) | yes | yes | |
| §0.34 | §0.23 (universal homeomorphisms) | yes | yes | |
| DiamondsAndVStacksPartII D10.11 | SchemeAndStackFoundations §0.32 | yes | yes | consumer |
| DiamondsAndVStacksPartII D10.13 | SchemeAndStackFoundations §0.34 (i)–(iii), (v) | yes | yes | consumer; also uses D6.9 (R01) |
| DiamondsAndVStacksPartII D11.20 | SchemeAndStackFoundations §0.33, §0.34 (ii), (iv) | yes | yes | consumer |

- Source locators checked against the text: Stacks 15.51.8 (07QR), 15.51.14 (0AH2), 15.51.15 (0AH3); AGLR v2 Def. 2.12, Lemma 2.13, Prop. 2.15 and Prop. 2.18 with proofs (pp. 12–14); Zhu §A.2.1 (p. 49). Stacks 29.48.1, 29.48.7 (0EUS), 29.48.10 (0H3H), 29.56.5 (0H3N) and 29.56.10 (0H3T) were read to test (i), (ii) and the definitions. The consumer's README already gives the 07QR and AGLR locators.
- Library declarations opened at the pins: Mathlib `UniversallyInjective.iff_diagonal`, `LocallyOfFiniteType.jacobsonSpace`, `pointEquivClosedPoint`; Tau Ceti `StrictHenselization.algebra`, `Excellence.IsGRing`, `UniversallyInjective.of_injective_of_isIso_residueFieldMap` (not the closed-point test). Neither library has seminormality or a G-ring result for the strict henselization.
- Cross-roadmap citations resolved: the consumer's D10.11, D10.13 and D11.20 at this head; DiamondsAndVStacks D6.9 (README line 9022, `Suggested.lean` line 231), on `main` and unchanged here. GeometricSatakeAndFusionPartII on `main` (line 1128) asks this roadmap for finite absolute weak normalization in characteristic 0, which §0.34 (iii) now states.
- Automatic checks: all passed. Dependency check: `depcheck: 33 roadmaps, 137 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with 66 warnings, all `declaration uses sorry`. `Suggested.lean` is unchanged (no declaration added, removed or restated), so no signature comparison or padding probe applies. The new sections carry no Lean declaration, as §0.31 does not.
- Record: against `72435ad` no layer or item is removed or retitled; 3 headings and 88 lines are added, 0 removed. The new units follow §0.31 at the end of Layer 0, before its Examples. No other open pull request or board package adds §0.32–§0.34 here. The two other open pull requests that change this README (WeightedBlowUps and QuasicoherentSheavesOnPrestacks) add only Layer 1 ids.
- Seeded sample: §§0.32 and 0.34 lie in changed text and were verified; §0.31, on which §0.32 rests, was verified; the other twelve targets lie in untouched text that the change neither cites nor affects.
- Earlier findings: the previous review read another pull request's change to this folder (§§1.28–1.29, absent at this head). It had no finding and no small correction, and its one format note does not apply here. The pull request's paragraph on this roadmap (§0.32, §0.33, §0.34, cited by D10.11, D10.13 and D11.20) agrees with the head.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations and StackPointsAndResidualGerbes (the closest-roadmap lists); none states G-rings under strict henselization, the closed-point test or weak normality. Seminormal rings are also owned by DiamondsAndVStacks D6.9 on `main` (R01). Seminormal and absolutely weakly normal rings are also planned by the open CommRingFactorizationSystems pull request (its F1 and F6), which this roadmap may not cite; being open, it would cite §0.34 once §0.34 is on `main`.

Source independence: changed passages only; 9 passages compared with 3 sources (Stacks More on Algebra, Stacks Morphisms, AGLR v2). The definitions of seminormal and absolutely weakly normal rings use the wording that Stacks Definition 29.48.1 and AGLR Definition 2.12 also use, which the mathematics forces; nothing else is shared. Largest share of the locators the change adds: AGLR, 6 of 7. Contents not compared, since the change adds, removes or reorders no layer.

Research link: §§0.32–0.34 are the commutative-algebra inputs of Anschütz–Gleason–Lourenço–Richarz (2022) §2.2. They serve its full faithfulness on absolutely weakly normal formal and proper schemes, used for the uniqueness of local models (Scholze–Weinstein conjecture), and Scholze–Weinstein's Proposition 18.4.1. This rests on README §0.34, AGLR v2 §2.2 and DiamondsAndVStacksPartII D10.11–D11.20.

## Not verifiable

- Manaresi (1980), *Some properties of weakly normal varieties*, Proposition III.3, the step of §0.34 (v) that AGLR invoke: the sources service found only the publisher's landing page, with no legal open copy.

## Source issues

- **Misprint** in AGLR at §2.2, paragraph after Definition 2.12, p. 12 (arXiv v2): the source says the weak normalization is the initial homeomorphism through which the normalization factors; it should be the initial universal homeomorphism (Stacks Lemma 29.56.5 (0H3N)); affects nothing.
- **Misprint** in AGLR at §2.2, pp. 12–13 (arXiv v2): the source refers to Theorem 2.12, Theorem 2.14 and Theorem 2.17; it should be Definition 2.12, Definition 2.14 and Lemma 2.17, as in arXiv v1; affects nothing.

## For the human reviewers

- none
