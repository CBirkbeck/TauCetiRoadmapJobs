# FIX-RT-ResolutionInPositiveCharacteristic~1

This round answers two red-team reviews, RT-ResolutionInPositiveCharacteristic~1a and ~1b. They raise four findings (all P2), eleven small corrections and five format notes.

Files changed:
- `packages/ResolutionInPositiveCharacteristic/README.md`
- `packages/ResolutionInPositiveCharacteristic/Suggested.lean` (reordered only; no statement changed)
- three units: `additions/blowup-points-of-submodules.md`, `additions/stable-large-powers.md` and `additions/colons-localisation-factorial.md`

Unchanged: `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json`. Every unit keeps its id and its place.

## RT-ResolutionInPositiveCharacteristic~1b/F01 (P2) — applied

**Verified.** The pinned `IsLocalization.map_colon` is at `TauCeti/RingTheory/Localization/Colon.lean`, line 24. It is about colon ideals inside the ring: `(I.colon J).map = (I.map).colon (J.map)` for ideals `I`, `J`, with `J` finitely generated.

The unit's colon is a different one: the fractional colon `(A : M)`, taken in `K`. Take `A = k[x]` and `M = (x)`. The fractional colon is `x⁻¹A`, but the library's colon with `I = A` is `A`. So the route sentence was false.

**Changed** (`additions/colons-localisation-factorial.md`).
- Old: "(a): for an ideal `M` this is Tau Ceti's `IsLocalization.map_colon`. In general `⊆` is clear; …", and `IsLocalization.map_colon` on the *Needs:* line.
- New: "(a): `⊆` is clear; …". The common-denominator argument proves (a) unaided, and the declaration is gone from *Needs:*.
- Same unit: (a) now says `0 ∉ S`. Without it `S⁻¹A` is not a subring of `K`.

## RT-ResolutionInPositiveCharacteristic~1a/F01, RT-ResolutionInPositiveCharacteristic~1a/F02, RT-ResolutionInPositiveCharacteristic~1b/F02 (P2) — applied

The three items of 1b/F02 are settled here: item 1 is 1a/F01, item 3 is 1a/F02, and item 2 is 1b/F02's own.

**Item 1 (= 1a/F01): the missing clause of the addition to LocalUniformization.** Filed §5 *Needs* ends its LocalUniformization addition with "if M ⊆ A and M·R = R for a point R, then R is a localisation of A". The source has it as `IsPoint.localizationOf_of_unit` (OAI26lib, BL/LocalRings.lean; OAI26lib line 176 of that file's extraction). The unit had only clauses (a)–(e). The clause is true:
- By route (0), R·M = R·g with g ∈ M ⊆ A a unit of R.
- So g ∉ 𝔭 = m_R ∩ A, and A_𝔭 ⊆ R is local with A_𝔭·M = A_𝔭.
- R dominates A_𝔭, so minimality gives R = A_𝔭.

Changed:
- Old: (a)–(e).
- New: clause (f), its route and two Checks (the localisation at (x), and a fractional M ⊄ A for which (f) fails) in `additions/blowup-points-of-submodules.md`.
- The README contract line for LocalUniformization §2.6 gains (f) and `IsPoint.localizationOf_of_unit`.
- The Checks of 4.2 ("The unit span") and 5.6 ("Unit marking") now cite (b) and (f) for "the blow-up points are the local localisations of A".

**Item 2: the filed form of the stability statement.** Filed §8 *Needs*, clause (a) of the addition to IntegralClosureOfIdealsAndReductionsPartII, reads: there is N such that, for d ≥ N and x ∈ A, if every member g of some generating set of 𝔦 has g^m·x ∈ 𝔦^(d+m), then x ∈ 𝔦^d. The source states it as `eventually_mem_pow_of_generators` (OAI26lib, IC; extraction lines 178–181). The unit had only the colon form.

Changed (`additions/stable-large-powers.md`):
- Old: (a) colon form, (b).
- New: (a), then clause (a′), the filed form. It is stated with A, 𝔦 and N as in (a), "in particular for every nonzero ideal of a Noetherian domain", with its route: finitely many generators, one m, and the count of s(m − 1) + 1 factors.
- (b)'s route now ends "by (a′)".
- The ε-Check now also refutes (a′) without a nonzerodivisor.
- The README contract line for §6.9 lists (a′).

**Item 3 (= 1a/F02): the comparison with ResolutionOfSingularitiesCharacteristicZero.** I opened that roadmap on main:
- §5.1 (README line 764) principalises by a finite sequence of blow-ups in smooth centres.
- §5.5 (line 814) glues the local constructions through the invariant.
- §7.15 (line 1141) has, in its third paragraph, "semi-strict principalization in one blowup" on regular Noetherian quasi-excellent ℚ-schemes. Its centre avoids the strictly monomial locus, and after it the ideal is invertible and étale-locally monomial.

Changed, in *Nearby objects*:
- The first bullet cites §§5.1 and 5.5 at its two claims. It gains two sentences: §7.15's one-blow-up form, and what (R)_k asks instead (the support V(a) is prescribed; the monomial form is Zariski-local along an SNC divisor; the powers are integrally closed).
- "Here there is one blow-up and no invariant" → "Here, too, there is one blow-up, but no invariant and no canonical local procedure."

## RT-ResolutionInPositiveCharacteristic~1a/C02, RT-ResolutionInPositiveCharacteristic~1b/N03 — disputed (for this round)

Both ask the *Needs:* lines to cite `SchemeAndStackFoundations §4.26`, `LocalUniformization §§0.5 and 2.6` and so on, instead of "SchemeAndStackFoundations Layer 4 (monomial ideals along SNC)". Both say so on condition that the units are already in the suppliers, and they are not on main.

Test: a scratch copy of the README with only 1.1's *Needs:* changed to `SchemeAndStackFoundations §4.26`. The section check then reports:

```text
UNRESOLVED: TauCetiRoadmap/ResolutionInPositiveCharacteristic/README.md:52: SchemeAndStackFoundations §4.26: not in the README
sections: 1 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

So the change belongs to the port, after the worker applies the units. Conventions, *Sections added to suppliers*, already gives each id, and every Dependencies paragraph names the exact section.

## Small corrections and format notes

- **1a/C01, 1b/C06** (the two adders of SchemeAndStackFoundations §0.32): no edit. §0.32 is the next free id on main; the second to merge renumbers its addition and citations.
- **1a/C03, 1b/C01** — applied. *Downstream consumers*: "A Part II … has GAR_k … as its subject" → "A planned Part II … would have …; no roadmap of the library proves GAR_k", with "would give" after it. There is no such folder on main or in the merge order.
- **1a/C04** — applied, with a corrected name.
  - 5.3 *Needs:* gains Mathlib `Algebra.instFormallySmoothMvPolynomial`. The review's `Algebra.FormallySmooth.instFormallySmoothMvPolynomial` does not exist: the instance is declared in `namespace Algebra` (`Mathlib/RingTheory/Smooth/Basic.lean`, line 110), and `#check @Algebra.instFormallySmoothMvPolynomial` elaborates.
  - 5.6 and 7.1 *Needs:* gain IntegralClosureOfIdealsAndReductions §1.1, and their Dependencies sentences name it.
  - The From Mathlib bullet on formal smoothness lists the instance.
- **1a/C05** — applied. 8.1 gains: "The route uses no perfectness of k: a scheme smooth over any field has regular local rings, and the other steps hold over every field." Checked at the pins: `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` needs only a locally Noetherian base with regular stalks, and `isProjectiveOver_blowup` needs any ring. The Lean signature keeps `[PerfectField k]`, as the filed statement does.
- **1b/C02** — applied. The literature claim had no source.
  - Summary, old: "In positive characteristic and dimension above three the statement is not known in the published literature". New: "In positive characteristic the library records resolution for surfaces and threefolds and otherwise takes it only as a hypothesis".
  - *Nearby objects*, old: "open in the published literature". New: "the library takes resolution in positive characteristic only as a hypothesis, as LogicAndDefinabilityInNumberTheoryPartII does with RS(𝔽₂) in its Conventions".
  - Both say what the filed "Why it matters" says. I checked them against main: AdicCoefficientsAndComparisonsPartII §§0.11–0.12; LogicAndDefinabilityInNumberTheoryPartII lines 26–27; elsewhere only alterations or "under resolution of singularities".
- **1b/C03** — applied, in Conventions. The source's strongly quasi-projective morphisms (f quasi-compact, (f, g) an immersion; OAI26lib GEO/Proj/Defs.lean, `IsQuasiProjective`, extraction line 85) are the H-quasi-projective ones. The reason: S × Proj ℤ[x_i : i ∈ I] is ℙ^(#I−1)_S, or empty, separated and quasi-compact over S.
- **1b/C04** — applied. 1.1: "R′ a Noetherian local ring" → "R′ a local ring … (so φ is onto and R′, a quotient of R, is Noetherian)".
- **1b/C05** — applied. After 2.2: "integral and Noetherian" → "integral and locally Noetherian". This matches the pinned `isProper_blowupToBase_of_isLocallyNoetherian [IsLocallyNoetherian X]` and `isIntegral_blowup [IsIntegral X] (hI : I.support ≠ ⊤)`, and filed §9(c).
- **1a/N01** — applied. 2.3 gains the Check *Smooth X* (filed §1 Check): every nonzero a meets the hypothesis, and (R)_k principalises it.
- **1a/N02, 1b/N01** — applied. In `Suggested.lean` the section comments now follow the README:
  - `IsMonomialIdeal` stands under "Layer 1: Monomial ideals under retractions";
  - the integral-closure definitions stand under "Layer 2";
  - `IsHProjective`, `IsHQuasiProjective` and `ResolutionByProjectiveModifications` moved to Layer 8, in a section `Projectivity` with the same implicit `{X Y : Scheme.{u}}`;
  - `ResolutionHypothesis` moved to Layer 9, before its theorem.

  This is a pure reordering. The 35 elaborated types are unchanged (below).
- **1b/N02** — applied in part.
  - "it was read as text; nothing in it was built" → "it is read here as text, and no build of it is relied on".
  - "a … Lean library that was not built here" → "… on whose build nothing here relies".
  - "this roadmap adds" (Scope and supplier contracts) is kept: it is the brief's own wording for supplier additions, and the port revises those lines when the units become supplier sections.
- **1b, question on 4.2** — answered by a correction. A J = ∅ instance of GAR_k gives support and smooth, monomial blow-up points, not integrally closed powers or marks. So "That is the affine case of (R)_k, stated in K" → "That is principalisation on Spec A, stated in K: the affine case of 7.1 without its clause on integrally closed powers."

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.6 (f) | A = k[x, y], M = (x, y), R = A_(x) | y ∉ (x), so y is a unit and R·M = R; m_R ∩ A = (x); R = A_(x) | holds | Check |
| §2.6 (f) | R₀ = k[x, y/x]_(x, y/x), same M | R₀·M = x·R₀ ≠ R₀; y/x ∈ R₀ but y/x ∉ A_(x, y) | hypothesis R·M = R needed | Check |
| §2.6 (f), M ⊄ A | M = A + A·(y/x), R₀ as above | chart A[M/1] = k[x, y/x]; 1 ∈ M gives R₀·M = R₀; m ∩ A = (x, y); y·g = x·f forces x ∣ g, so g(0, 0) = 0 | M ⊆ A needed | Check |
| §2.6 (f), M = A | every blow-up point R | R·A = R, so R = A_(m_R ∩ A) | agrees with the 4.2 and 5.6 Checks | cites (f) |
| §6.9 (a′) | A = k[x], 𝔦 = (x), N = 0 | x^m·f ∈ (x^(d+m)) iff ord f ≥ d | holds | none |
| §6.9 (a′), no nonzerodivisor | k[ε]/(ε²), d = 2, g = x = ε, m = 1 | g·x = 0 ∈ 𝔦³ = 0; ε ∉ 𝔦² = 0 | fails, as (a) assumes | Check extended |
| §6.9 (a′), the count | s = 2, m = 2 | s(m − 1) + 1 = 3 factors from 2 generators: some gᵢ twice | g_i^m·x ∈ 𝔦^(d+m) times 𝔦^1 lies in 𝔦^(d+3) | none |
| §6.9 (a′), m = 0 | all exponents 0 | x ∈ 𝔦^d directly; g·𝔦^(d+m) ⊆ 𝔦^(d+m+1) raises m to 1 | holds | route says "one m ≥ 1" |
| §6.9 (a′), infinite generating set | A Noetherian | 𝔦 is finitely generated by finitely many members of the set | finite subset suffices | route |
| §6.9 (b) via (a′) | k[x, y], 𝔦 = (x, y) | nonzero elements of 𝔦 generate it; every power is integrally closed | consistent with the third Check | none |
| §10.4 (a), without the false sentence | A = k[x], M = (x), S = {xⁿ} | (A : M) = x⁻¹A, S⁻¹ of it = k[x, x⁻¹] = (k[x, x⁻¹] : k[x, x⁻¹]); library's ideal colon (A :_A (x)) = A ≠ x⁻¹A | route proves (a); the library lemma does not apply | sentence removed |
| §10.4 (a), 0 ∈ S | any S containing 0 | S⁻¹A is the zero ring, not a subring of K | 0 ∉ S needed | added |
| Conventions: strongly quasi-projective vs H-quasi-projective | I = ∅; 𝔸¹_k → Spec k; S = Spec k[x₁, x₂, …], X = S ∖ V(x₁, x₂, …) | Proj ℤ = ∅ forces X = ∅; (f, [1 : t]) is a quasi-compact immersion and f is quasi-compact; the open immersion with constant g is not quasi-compact, so both notions exclude it | agree | sentence |
| 1.1 without "Noetherian" | R = k[x, y]_(x, y), R′ = k[x]_(x), φ : y ↦ 0, ε the inclusion | φ∘ε = id, so φ is onto and R′ = R/(y) | Noetherian automatically | parenthesis |
| 2.2 remark, locally Noetherian | 𝔸¹ with infinitely many origins | integral and locally Noetherian, not quasi-compact; the three Tau Ceti lemmas need nothing more | holds | wording |
| 2.3 Check *Smooth X* | X = 𝔸², a = (x², y²) | every O_X,x is regular, so the hypothesis holds for every a ≠ 0 | (R)_k gives a monomial f⁻¹a along an SNC divisor | Check |
| 4.2 gloss | A = k[x, y], a = (x, y), J = ∅ | GAR's two clauses give V(I) = V(a), regular blow-up points, cut ideal (x); integrally closed powers are not among them | "7.1 without its clause on powers" is exact | wording |
| *Nearby objects*, RoSC0 §7.15 | a = (x²y³) on 𝔸²_ℚ | strictly monomial everywhere: §7.15's centre is empty; (R)_k needs V(I) = V(xy), and I = (xy), a Cartier divisor, gives the identity | both give the identity; centres are prescribed differently | sentences |
| 8.1, perfectness | k = 𝔽_p(t) | (R)_k is false (Check of 2.3), so the implication is vacuous; the route's lemmas need no perfectness | sentence true | sentence |
| Summary, literature sentence | main READMEs | AdicCoefficientsAndComparisonsPartII §§0.11, 0.12 (surfaces, threefolds); LogicAndDefinabilityInNumberTheoryPartII RS(𝔽₂) a hypothesis for d > 3; Jan16, after Definition 4.18 (Jan16 line 1898): resolution in characteristic zero | sourced | wording |

## Checks

**Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristic/Suggested.lean`, run from the content checkout, exits 0. It prints 12 warnings, all "declaration uses `sorry`", and no errors. No `TauCeti.*` module needed building.

**Signatures.** A scratch copy of `Suggested.lean` with `#check @…` for all 35 declarations elaborates. All 35 elaborated types are identical, token for token, to the worker's `signatures.md`, so the reordering lost no binder. `#check @Algebra.instFormallySmoothMvPolynomial` elaborates too.

**Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 67 roadmaps, 242 edges, 0 problem(s)
```

**Section check** (`gate --sections`):

```text
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve`). The same four leads as before: SchemeAndStackFoundations §4.26, LocalUniformization §§0.5 and 2.6, and StableReduction §2.9. All are this package's own additions.

### Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes | integrally closed ideals; the notion is that roadmap's |
| 7.1 | IntegralClosureOfIdealsAndReductions §1.1 | main, line 68 | yes | as for 5.6 |
| *Nearby objects* (prose) | ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5, 7.15 | main, lines 764, 814, 1141 | yes | sequence of smooth blow-ups; gluing by the invariant; one-blow-up semi-strict principalisation |
| *Nearby objects* (prose) | LogicAndDefinabilityInNumberTheoryPartII, Conventions | main, lines 26–27 | yes | RS(𝔽₂) as a hypothesis for d > 3 |
| unit §2.6 (f) | LocalUniformization §2.1 (its *Needs:*) | main | yes | unchanged needs line; (f) rests on route (0) and `IsLocalization.AtPrime` |
| unit §6.9 (a′) | IntegralClosureOfIdealsAndReductions §1.1 (its *Needs:*) | main | yes | (a′) rests on (a) |

## For the maintainer

- No Lean name changed, and no name other roadmaps cite changed. `Suggested.lean` was reordered only.
- The three units keep their ids (LocalUniformization §2.6, IntegralClosureOfIdealsAndReductionsPartII §§6.9 and 10.4) and their places. Only their bodies changed: a new clause (f), a new clause (a′), and a corrected route.
- At the port, once the units are applied, the *Needs:* lines can switch to the section ids (1a/C02, 1b/N03).
- The SchemeAndStackFoundations §0.32 collision with the open revision stays as before: the second to merge renumbers.
- The Summary has 534 words, against 532 before.

## Beyond the filed text

- In unit §2.6: the route of (f), and two Checks (the localisation at (x); a fractional M for which (f) fails).
- In unit §6.9: the route of (a′) in the colon form's generality (Noetherian ring, nonzerodivisor), and the ε-Check extended to (a′).
- In unit §10.4: the condition 0 ∉ S.
- In Conventions: the comparison of strongly quasi-projective with H-quasi-projective morphisms.
- In 8.1: the sentence that its route uses no perfectness.
- In *Nearby objects*: what (R)_k asks beyond §7.15.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (Check: for X smooth, (R) contains principalisation of every nonzero a) | 2.3, Check *Smooth X* | same (Check carried) |
| §2(a) (strongly quasi-projective) | Conventions, *Reading the library* | reworded: identified with H-quasi-projective, with the reason |
| §5, Needs (addition to LocalUniformization §2.1: "if M ⊆ A and M·R = R for a point R, then R is a localisation of A") | LocalUniformization §2.6 (f), the unit; contract line | same (clause restored after 1a/F01, 1b/F02) |
| §6 (statement of GAR) | 4.2 | same; only the gloss on J = ∅ reworded |
| §8, Needs (addition to IntegralClosureOfIdealsAndReductionsPartII §6.6, clause (a)) | IntegralClosureOfIdealsAndReductionsPartII §6.9 (a′), the unit; contract line | same (carried beside the colon form after 1b/F02; the colon form (a) stays as the more general statement it follows from) |
| §9(c) (blow-up of an integral, locally Noetherian X) | 2.2, paragraph after the route | same ("locally Noetherian" restored) |
| §12(c) (§3 uses no perfectness) | 8.1, sentence after the route | same |
| §12(e) (ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5, 6.2, 7.15) | *Nearby objects*, first two bullets | same (§§5.1, 5.5, 7.15 restored after 1a/F02, 1b/F02) |
| "Why it matters" (in higher dimension only as a hypothesis) | Summary; *Nearby objects* | reworded (unsourced literature claim replaced after 1b/C02) |
