# Review of CrystalsAndSyntomicWindowsPartIII (pull request #9802 at 5628443)
**Verdict:** accepted

**Summary.** Accepted for a human's final approval: no blocking finding remains. The unchanged roadmap retains its previous acceptance, and the title and description account for its targets, suppliers and the added complete-DVR comparison. There are no small corrections and one carried-forward format note; no additional question requires a human decision.

## N01 — Supplier sections on the Needs lines lack a section sign

In TauCetiRoadmap/CrystalsAndSyntomicWindowsPartIII/README.md, lines 560–562, `AbelianDualityAndLifting 1.1`, `CrystalsAndSyntomicWindows 2.3` and `CrystalsAndSyntomicWindowsPartII 1.1` would carry `§` before the id in the house style. Each id already has its own roadmap name; these are not ambiguous lists.

## Previous findings

- R01 — repaired: AdicSpacesPartIV §F1.19 retains the reduction through `p = 0`, `p = 1`, prime powers and coprime products (lines 6515–6532), before using noetherianity for flatness. The complete-DVR addition uses §F1.5 directly.
- C01 — repaired: the description still identifies the shared proposed id F1.19 and says the second addition to reach main renumbers its section and citations.
- C02 — repaired: the description names all four suppliers not on main and the weak-completeness section added by AbelianDualityAndLiftingPartII.
- N01 — not repaired: the unchanged Needs lines retain the missing section signs; repeated above as a format note.
- N02 — repaired: the naming citation remains outside the Needs line of §2.2, its Dependencies and the supplier contracts.
- N03 — repaired: AdicSpacesPartIV's downstream-consumer sentence, lines 6723–6725, still identifies this roadmap's use of §F1.19(i)–(ii) in §1.1(c).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.2(c), cited by the description: tiny points | `G = G_m`, `R = ℤ/9`, `a = 3` | Congruence kernel `{1,4,7}`; `tiny_3(0,1,2) = (1,4,7)`; `tiny_3(1) = tiny_3(4) = 4`, `3·1 = 3·4 = 3`. | Both clauses agree | none |
| F1.19 complete-DVR growth convention | `O = 𝔽₂[[u]]`, `B = O[Y]`, `x_n = Y^(2n+2)` | Degree `2(n+1)`; with `s = {Y²}`, each term uses `n+1` factors; both definitions sum to `Y²/(1−uY²)`. | Same weak-completion element | none |
| F1.19 complete-DVR noetherianity and reduction | `O = 𝔽₂[[u]]`, `B = O[Z]/(Z²)` | `B† = B = O ⊕ OZ`; both reductions modulo `u²` equal `𝔽₂[u,Z]/(u²,Z²)`; `u ∈ Jac(B) = (u,Z)`. | Covers nonreduced equal-characteristic case | none |
| F1.19(i) over a complete DVR | `X = ℙ¹_O`, standard two charts | Algebraic and dagger complexes both have `H⁰ = O`, `H¹ = 0`; Laurent series split into nonnegative and negative powers. | Compatible functions and cocycles agree as claimed | none |
| F1.19(iii) over a complete DVR | `X = ℙ¹_O`, `F = O(−2)` | Both have `H⁰ = 0`, `H¹ = O·T⁻¹`; quotient removes exponents `≥ 0` and `≤ −2`; comparison fixes `T⁻¹`. | Comparison preserves nonzero higher cohomology | none |

The rows for untouched statements stand as in the previous review, of `a0af173`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1(c) | AdicSpacesPartIV §F1.19 | present at this head, lines 6444–6585 | yes | The natural-number clauses consumed here are unchanged; the complete-DVR form is additional. |
| F1.19 | AdicSpacesPartIV §F1.5 | lines 3580–3666 | yes | Weak completion, presentation (b), (d), and the universal property cover complete DVRs in any characteristic. |

- Source locators newly checked: 0; none of the seven seeded targets changed. Their source verification is carried forward, rather than repeated.
- Library declarations opened: 2, `TauCeti.Dagger.weakCompletion.quotientPowEquiv` and `algHom_ext`, TauCeti/RingTheory/Dagger/WeakCompletion/Quotient.lean, lines 158 and 192; the namespace and parameter assumptions support the shortened citations.
- Signatures: inspected the 18 current elaborated types; the six theorem signatures retain their hypotheses. Direct elaboration of Suggested.lean succeeds with six `sorry` warnings only; no Lean statement changed.
- Automatic checks: every check passed at this head, including the targeted build and supplier-gap check; none set aside. Independent dependency check: `depcheck: 167 roadmaps, 1147 edges, 0 problem(s)`.
- Independent section check: `sections: 0 finding(s) against 83e3e2c0d9d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Change and prose audit: 0 changed lines in this folder since `a0af173`; only AdicSpacesPartIV/README.md changed outside it. The description names that supplier addition, its complete-DVR extension and the end-goal chain; nothing changes outside the two declared folders. No fingerprint transition; `core = true` is present.
- Filed text: one paragraph compared, the supplier addition under §1(c), board issue 45403; departures: none. Its filed natural-number clauses remain intact. Beyond the filed text: the added complete-DVR form, with its §F1.5 inputs, is a further target.

Overlap check: the previous audit read CrystalsAndSyntomicWindowsPartIV, CrystalsAndSyntomicWindowsPartII and AbelianDualityOnToriPartII; its ownership conclusions stand for this unchanged folder. The current overlap results report no conflicting change or dropped cited id. AdicSpacesPartIV §F1.19 continues to own the Čech comparison used here.

Source independence: changed passages only; 0 target-folder passages and 0 new source comparisons. The supplier extension uses the existing §F1.5 definitions and proof inputs, without adding a source citation. The previous wording audit stands; OAI26lib retains the largest share of locators. No layer was added, removed or reordered, so the arrangement audit was not repeated.

Research link: The layers are steps of the formal proof, in the OpenAI mathematics collection (2026), that the Birch–Swinnerton-Dyer formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal logarithm of HeightsRationalPointsAndObstructions §1.16 (Katz; Mattuck). Rests on the README's Summary and OAI26lib as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance for OAI26lib (github.com/openai/math, not refereed), where `WeakUniversality`, `exists_log`, `tiny_eq_iff` were opened. Field: arithmetic algebraic geometry. Author CBirkbeck matches no source author. Fit: Mathlib `GrpObj`, `DualNumber`; Tau Ceti weak completions, Čech cohomology, congruence subgroups.

## Not verifiable

- No new limitation in the changed passages. The previous review's limits on the two supplier packages and on the unopened OAI26lib ChartGAGA, ProjectiveComparison and TwistAcyclic files remain; those unchanged claims were not re-certified here.

## Source issues

- none

## For the human reviewers

- none
