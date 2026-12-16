# Review of QSeriesPartitionsAndMockModularForms (pull request #4856 at 3c041af)

**Verdict:** accepted

**Summary.** An incremental re-review of 37 changed lines since `bdfdddf`. Both small corrections of the previous review are repaired: §2.4 names the Tau Ceti declarations that prove the small-base q-binomial theorem and `Suggested.lean` no longer restates it, and the inherited supplier gap on analytic elliptic regularity is replaced in §8.3 by a derivation from the factorization `Δ_k=−ξ_(2−k)ξ_k` and three Mathlib declarations, which I checked step by step. No finding; one small correction (the kept `euler_qExponential` is now also a consequence of the declarations §2.4 names) and no format note, none blocking. One question on the description; nothing is left for a human to decide.

## C01 — `euler_qExponential` is kept with `sorry` although the declarations the new line of §2.4 names prove it

The new *In Tau Ceti:* line of §2.4 (README.md line 214) says that four pinned declarations are "the Euler identities", and the module docstring of `Suggested.lean` (changed in the same commit) drops the small-base q-binomial theorem because the pin proves it, yet still lists "the Euler identities" among the headlines stated with `sorry`. A reader cannot tell why one is dropped and the other kept, and the kept statement asks an implementer only for the substitution `z ↦ −z`. I elaborated a proof against the pins: the disc half is `⟨TauCeti.hasSum_inv_tprod_one_sub_mul_pow hq hz, TauCeti.summable_norm_pow_div_qPochhammer hq hz⟩` as it stands, and the entire half follows from `TauCeti.hasSum_tprod_one_sub_mul_pow hq (-z)` and `TauCeti.summable_norm_neg_one_pow_mul_pow_choose_two_mul_pow_div_qPochhammer hq (-z)` after the termwise identity `(−1)ⁿ·q^(n.choose 2)·(−z)ⁿ = q^(n(n−1)/2)·zⁿ` (`Nat.choose_two_right`, `neg_pow`); twelve lines in all, no error.

The smallest repair is the one already applied to `qBinomial`: either drop `euler_qExponential` from `Suggested.lean` and say in the docstring and in "How to read the build" that the Euler identities, like the small-base theorem, are proved at the pin (the bullet of §2.4 then describes them in prose and keeps its scalar-specialization adapter); or keep it and say in its docstring that it is a sanity check of the `(−1)ⁿ`, `z ↦ −z` comparison with the pinned form.

## Questions for the author

- Does the description state this roadmap's two changes other than the §2.8a citation? The part of the description I could read (through the paragraph on ReductiveGroupsPartIII) does not name this roadmap; its count "51 README files and twelve Lean files" is right at this head and includes this folder's `Suggested.lean`. At `bdfdddf` the description said that here "the only change is that MetaplecticAutomorphicForms §2.8a is cited in place of `gap:classical-metaplectic-model`". If that sentence still stands, it is now wrong; text that would be right: "In QSeriesPartitionsAndMockModularForms, MetaplecticAutomorphicForms §2.8a is cited in place of `gap:classical-metaplectic-model`; `gap:analytic-elliptic-regularity` is closed by §8.3's own derivation of real analyticity from `Δ_k=−ξ_(2−k)ξ_k` and Mathlib, so PDE is no longer a supplier and the roadmap declares no supplier gap; §2.4 names the Tau Ceti declarations that prove the small-base q-binomial theorem and the Euler identities, and `Suggested.lean` drops its restatement `qBinomial`."

## Previous findings

- none: the previous report (of `bdfdddf`) had no finding.
- Its C01 — repaired: §2.4 carries "*In Tau Ceti:* `TauCeti.hasSum_qPochhammer_mul_pow_div_qPochhammer`, `TauCeti.summable_norm_qPochhammer_mul_pow_div_qPochhammer` (the small-base identity), …"; `qBinomial` is gone from `Suggested.lean`. The repair leaves C01 above.
- Its C02 — repaired: §8.3 reads "*Needs:* §8.1; §8.2; Mathlib `differentiableAt_iff_restrictScalars`, `DifferentiableOn.analyticAt`, `AnalyticAt.restrictScalars`"; no `gap:` token, contract or PDE citation remains in README.md.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.4 (bullet untouched, section changed) | HabiroCyclotomicCompletions §1.1 | yes, "1.1 Elementary q-calculus and its consumers" on `main` | yes | defines the integral infinite Pochhammer product in `ℤ[[q]][[t]]` with `t`-constant coefficient one |
| §8.3 (through its *Needs:* §8.2) | AutomorphicSpectralTheory §1.16 | yes, "1.16 Kloosterman sums and hyperbolic Laplacians" at this head | yes | `Δ_k f=−y²(∂ₓ²+∂ᵧ²)f+iky(∂ₓ+i∂ᵧ)f` for real `k`, `f` C²; that README is unchanged since `bdfdddf` |
| §8.3, Layer 8 Dependencies (changed lines) | no other roadmap; PDE no longer cited | n/a | n/a | the three Mathlib declarations exist at the pin in the files the contract row names |

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / other side | Result |
|---|---|---|---|---|
| §8.3 route: `∂barτF=(i/2)y^(−k)conj(ξ_kF)` | F=y, k=0; F=log y, k=1; F=y^(1−k), any k | ξ₀(y)=1 → i/2; ξ₁(log y)=1 → i/(2y); ξ_k(y^(1−k))=1−k → (i/2)(1−k)y^(−k) | (∂x+i∂y)/2 gives i/2; i/(2y); (i/2)(1−k)y^(−k) | holds; inverts §5.3's `ξ_kF=2iy^k conj(∂barτF)` since 1/(−2i)=i/2 |
| §8.3 route: `Δ_kF=0 ⇒ ∂barτ(ξ_kF)=0` | general C² F, y>0 | `−ξ_(2−k)ξ_kF = −4y²∂τ∂barτF+2iky∂barτF` (expanded with ∂barτy^k=(ik/2)y^(k−1)) | §1.16: `−y²(∂x²+∂y²)F+iky(∂x+i∂y)F`, the same expression | holds; `ξ_(2−k)G=2iy^(2−k)conj(∂barτG)` vanishes iff `∂barτG=0` |
| §8.3 route: primitive in conj(τ−τ₀) | h=Σa_mn w^m w̄^n, H=Σa_mn w^m w̄^(n+1)/(n+1) | ∂barτH=h, H real analytic on the same polydisc | F−H is C¹ with ∂barτ=0, so holomorphic by the two Mathlib declarations | holds; negative control F=y is harmonic, not holomorphic: H=(i/2)w̄, F−H=Im τ₀−(i/2)w |
| §2.4 small-base identity ↔ removed `qBinomial` | elaborated at the pin | the removed statement, ℂ, ‖q‖<1, ‖z‖<1 | anonymous pair of the two named declarations: accepted, no error | the removed statement is exactly what the pin proves |
| §2.4 Euler, entire form (C01) | q=1/2, z=3; and elaborated | Σ q^(n(n−1)/2)zⁿ/Pₙ(q;q)=34.2758209950 | Π(1+zq^j)=34.2758209950; pinned form at −z: proof elaborates | holds; follows from the pin |
| §2.4 `qBinomial_largeBase` (docstring sentence changed) | a=0.3+0.2i, q=2+i, z=1.5−0.5i, ‖az/q‖=0.255, 30 terms | 0.5215654797+0.9692077832i | P(z/q;q⁻¹)/P(az/q;q⁻¹), 400 factors: 0.5215654797+0.9692077832i | holds; not a pinned declaration, so rightly kept |

The rows for the untouched statements stand as in the previous review, of `bdfdddf`.

- Change since `bdfdddf`: README.md 25 lines, `Suggested.lean` 12 lines; against the merge base, one heading removed ("From TauCetiRoadmap.PDE", a supplier-contract subsection, not a layer or item) and one Lean declaration removed (`qBinomial`); 11 layers at the merge base and at the head, none removed or retitled.
- Library declarations opened at the pin: 10 (the six `TauCeti.*` declarations of §2.4's line and `TauCeti.qPochhammer`, in `TauCeti/Analysis/SpecialFunctions/QPochhammer.lean`, `…/QPochhammer/Binomial.lean`, `TauCeti/Algebra/Ring/QPochhammer/Basic.lean`; `differentiableAt_iff_restrictScalars`, `DifferentiableOn.analyticAt` with `[CompleteSpace E]`, `AnalyticAt.restrictScalars`, in the three Mathlib files the contract row names).
- Source locators: none lies in changed text (§8.3 keeps its BruinierFunke2003 locator, untouched); no target of the seeded sample falls in a changed passage.
- Cross-roadmap citations resolved: 2 (table above).
- Dependency check: `depcheck: 35 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QSeriesPartitionsAndMockModularForms/Suggested.lean`: 18 `sorry` warnings (19 before the removal), no error, nothing else. The worker's automatic checks all passed. No surviving signature changed.
- Outside the folder the pull request changes only roadmap folders it names as its own (63 files, all under `TauCetiRoadmap/`).
- Overlap check: read HalfIntegralWeightModularForms, HabiroNahmSeries, ModularForms; nothing shared. The one other open pull request touching this folder merges cleanly with this head; no cited id is dropped by an open pull request, and the five doubly-added ids listed for this pull request are in other folders.

Source independence: changed passages only; 3 passages compared (the §8.3 route, the §2.4 line, the docstring sentence) with 1 source (BruinierFunke2003 §3, which asserts regularity without this argument), none shared; largest share Zwegers2002, 26 of the parenthesised locators, as in the previous review; arrangement not compared, as no layer is added, removed or reordered.

Research link: Layers 5–6 and 10–11 state Zwegers' completion of Appell–Lerch sums (Zwegers 2002, Theorem 1.11) and its use by Bringmann–Ono (2006) for rank generating functions as harmonic Maass forms; Layer 8 is the Bruinier–Funke (2003) theory of weak Maass forms; Layer 4 the Watson (1938) and Atkin (1967) congruences. Rests on the README summary and the two sources read.

## Not verifiable

- The description past the point where the quoted text is cut: whether it states this roadmap's changes (the question above).

## Source issues

- none

## For the human reviewers

- none
