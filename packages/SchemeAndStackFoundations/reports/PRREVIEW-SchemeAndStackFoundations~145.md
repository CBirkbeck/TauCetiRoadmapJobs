# Review of SchemeAndStackFoundations (pull request #4629 at fba72bb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 104 changed lines since `72435ad`. It checks the supplier addition of §§0.32–0.34, the added Downstream-consumers sentence and the AGLR reference line: the statements, routes and Checks were recomputed, the library names of §0.33 opened at the pins, the relation of §0.34 to §0.26 and to DiamondsAndVStacks D6.9 computed, and the consumer's citations resolved. The previous review's finding (a second owner of seminormal rings) and its three small corrections are repaired at this head, and no finding remains: accepted, with no small correction and no format note. One question to the author stays open (the generality of the ascent step in §0.34 (v)); nothing is left for a human to decide.

## Questions for the author

- §0.34 (v) states ascent of weak normality along every regular map of Noetherian rings, citing AGLR's proof of Proposition 2.15. That proof takes the step from Manaresi (1980), Proposition III.3, and applies it to excellent rings only (`aglr` lines 714–723). Does Manaresi's statement carry a further hypothesis (for instance finite normalization) that (v) should repeat? I could not read Manaresi's paper: no legal copy was found.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §0.32: `R^sh` of a Noetherian local G-ring is a G-ring (Stacks 15.51.8, 07QR) | `R = k`; `R = ℤ_p` | `k`: `R^sh = k^sep`, a field. `ℤ_p`: `R^sh = ℤ_p^ur`, completion `W(𝔽̄_p)`; generic fibre a characteristic-0 field extension, closed fibre `𝔽̄_p` | holds; both Checks true | none |
| §0.33 first claim, now for `f` locally of finite type | `𝔸¹∖0 → 𝔸¹`; doubled-origin line `→ 𝔸¹`; `Spec k(t) ⊔ Spec k(t) → 𝔸¹` | open immersion: ≤ 1 preimage, universally injective. Doubled origin: 2 preimages of `0`, hypothesis fails. Two generic points: hypothesis holds vacuously, not injective, not locally of finite type | holds; finite type of `Y` needed and stated | none |
| §0.33 route: complement of `Z = Δ(Y)` is `(Y×_X Y ∖ cl Z) ∪ (cl Z ∖ Z)` | `Z` locally closed in a Jacobson space | `Z` open in `cl Z`, so `cl Z ∖ Z` closed; a nonempty open or closed subset of a Jacobson space meets the closed points; closed points are `k`-points `(y₁, y₂)`, `y₁ = y₂` | route valid | none |
| §0.33 second claim and Checks | `k[t^p] ⊂ k[t]`; node, char ≠ 2; `Spec ℂ → Spec ℝ` | Frobenius: one point per fibre, finite surjective, not an isomorphism. Node: 2 points over the node. `ℂ⊗_ℝℂ ≅ ℂ×ℂ`: 2 points | hold | none |
| §0.34 definitions (square–cube condition as a clause) | `𝔽_p`; `𝔽_p[t]`; `k[t²,t³]`; `ℤ/4` | `𝔽_p`: awn. `𝔽_p[t]`: `(t, 0)` has no root for `ℓ = p`, not awn; normal, so weakly normal. Cusp: `c = t ∉ A`. `ℤ/4`: `(0,0)` has roots `0, 2` | as stated | none |
| §0.34: square–cube condition ⇔ DiamondsAndVStacks D6.9 predicate | `ℚ`; `ℤ/4`; `k[t²,t³]`; `x² = 0` | both: yes; no; no. Uniqueness over `(0,0)` forces `x = 0` when `x² = 0`, so the condition alone gives reducedness; D6.9 writes `x² = y³`, `x = z³`, `y = z²` | equivalent, variables exchanged, as the sentence says | none |
| §0.34 (i)–(iii) | cusp in char 0; `𝔽_p[t]` | cusp: `A^awn = k[t] = A^ν`. `𝔽_p[t]^awn` is the perfection, `t^{1/p} ∉ 𝔽_p(t)`: characteristic 0 needed in (iii) | hold | none |
| §0.34 (ii) Check | `A = ℤ_p + pO_L`, `B = O_L`, `L/ℚ_p` unramified quadratic | `x̄^p ∈ 𝔽_p ⇒ x̄ ∈ 𝔽_p`: weakly normal. `Spec B → Spec A` bijective; `𝔽_{p²}⊗_{𝔽_p}𝔽_{p²}` has 2 points; `B ≠ A` | "universal" needed; Check true | none |
| §0.34 (iv), (v) | `ℤ_p → ℤ_p[t]`; `𝔽_p → 𝔽_p[t]` | torsion-free: `x = b/ℓ ↔ (a,b) = (x^ℓ, ℓx)`. `ℤ_p`, `ℤ_p[t]` both awn. `𝔽_p` awn, `𝔽_p[t]` not: torsion-freeness needed | consistent; ascent step is the open question | question |
| §0.34, new passage: scheme form equals §0.26's in characteristic `p` | cusp, `p = 2, 3, 5`; `k[t²−1, t³−t]`, `p` odd | `ℓ ≠ p`: `ℓ` unit, clause empty; `ℓ = p`: `px = 0`, clause is `x^p ∈ A ⇒ x ∈ A`. Cusp: `t^p ∈ A`, `t ∉ A`: no on both sides. Node: `x(1)^p = x(−1)^p ⇒ x(1) = x(−1)`: yes on both | agrees with §0.26's `p`-th-root criterion and its Checks | none |
| §0.34, new passage: `p`-th-root closure gives the square–cube condition | `p = 2, 3, 5, 7` | `c = b/a` (or `0`) in each field factor; `c^p = a`, `b`, `ab`, `a²b`; in general `a^k b` for `p = 2k+3`. Uniqueness: `(c − c′)³ = c³ − 3c³ + 3c³ − c³ = 0` | holds | none |
| Downstream-consumers sentence (README lines 9953–9955) | DiamondsAndVStacksPartII D10.11, D10.13, D11.20 at this head | D10.11 cites §0.32 (its line 1172); D10.13 §0.34 (1194, 1202); D11.20 §0.34 and §0.33 (1706, 1714) | true; names sections and consumer only | none |
| AGLR reference line (README lines 10743–10744) | arXiv v2 | Proposition 2.15 on printed p. 12, Theorem 2.16's proof on p. 13 | true; states nothing else | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | §0.12, §0.21, §0.31 | yes | yes | Tau Ceti `StrictHenselization.algebra`, `Excellence.IsGRing` at the pin |
| §0.33 | §0.23 | yes | yes | Mathlib `UniversallyInjective.iff_diagonal`, `Scheme.Hom.isLocallyClosed_range`, the immersion instance on `pullback.diagonal f`, `LocallyOfFiniteType.jacobsonSpace`, `nonempty_inter_closedPoints`, `pointEquivClosedPoint` all at the pin |
| §0.34 | §0.20, §0.21, §0.23, §0.26 | yes | yes | §0.26 gives `isWeaklyNormal_iff_pClosed`, the criterion the new passage uses |
| §0.34 | DiamondsAndVStacks D6.9 (relation only, not a need) | yes (`main`, unchanged here) | yes: reducedness with unique square–cube lifting | a consumer of this roadmap; named as the owner of seminormality, no supply taken |
| DiamondsAndVStacksPartII D10.11, D10.13, D11.20 | SchemeAndStackFoundations §§0.32, 0.34, 0.33 | yes | yes | consumer; its own contract paragraph still words §0.33 for finite morphisms and §0.34 as supplying seminormal rings (that folder's review) |

- Earlier findings, at this head: R01 repaired (§0.34 no longer defines a seminormal predicate; line 2712 "The square–cube condition alone is seminormality, equivalent to the affine seminormality predicate of DiamondsAndVStacks D6.9"); C01 repaired (lines 9953–9955); C02 repaired (lines 2742–2747 relate §0.26); C03 repaired (§0.33 is stated for morphisms locally of finite type, finiteness only in the second claim).
- Source locators checked against the text: AGLR v2 Proposition 2.15 and its proof (`aglr` lines 711–723); Stacks 07QR, AGLR Definition 2.12, Lemma 2.13 and Proposition 2.18 are unchanged since the previous review, which read them.
- Library declarations opened at the pins: Mathlib `Morphisms/Immersion.lean` (`Scheme.Hom.isLocallyClosed_range`, the instance `IsImmersion (pullback.diagonal f)`), `Morphisms/UniversallyInjective.lean`, `Morphisms/FiniteType.lean`, `Topology/JacobsonSpace.lean`, `AlgClosed/Basic.lean`.
- Cross-roadmap citations resolved: DiamondsAndVStacks D6.9 (README and `Suggested.lean`'s `IsSeminormalRing`); DiamondsAndVStacksPartII D10.11, D10.13, D11.20 at this head.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 142 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` succeeds with 66 warnings, all `declaration uses sorry`. `Suggested.lean` is unchanged, so no signature comparison or padding probe applies; the new sections carry no Lean declaration, as §0.31 carries none.
- Record: against `72435ad` no layer or item is removed or retitled; 3 headings and 104 lines are added, none removed; §§0.32–0.34 follow §0.31 at the end of Layer 0, before its Examples. Seeded sample: none of its fifteen targets lies in changed or affected text.
- Pull request text: its paragraph on this roadmap (§0.32; §0.33 for morphisms locally of finite type; §0.34 weakly and absolutely weakly normal rings) agrees with the head.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations and StackPointsAndResidualGerbes; nothing shared. Seminormal rings stay with DiamondsAndVStacks D6.9, which §0.34 now names instead of redefining. The other open pull requests that change this folder add no §0.32–§0.34.

Source independence: changed passages only; 6 passages compared with 2 sources (AGLR v2 §2.2, Stacks More on Algebra 15.51), none shared beyond the defining formulas the mathematics forces; largest share of the locators the change adds: AGLR, 6 of 7; contents not compared, since the change adds, removes or reorders no layer.

Research link: §§0.32–0.34 are the commutative-algebra inputs of Anschütz–Gleason–Lourenço–Richarz (2022) §2.2, used for full faithfulness of `X ↦ X^♢` on absolutely weakly normal formal schemes and the uniqueness of local models; rests on README §0.34, AGLR v2 §2.2 and DiamondsAndVStacksPartII D10.11–D11.20.

## Not verifiable

- Manaresi (1980), *Some properties of weakly normal varieties*, Proposition III.3, the step behind §0.34 (v): no legal open copy found (publisher's landing page only).

## Source issues

- **Misprint** in AGLR at §2.2, paragraph after Definition 2.12, p. 12 (arXiv v2): the source says the weak normalization is the initial homeomorphism through which the normalization factors; it should be the initial universal homeomorphism (Stacks Lemma 29.56.5 (0H3N)); affects nothing.
- **Misprint** in AGLR at §2.2, pp. 12–13 (arXiv v2): the source refers to Theorem 2.12, Theorem 2.14 and Theorem 2.17; it should be Definition 2.12, Definition 2.14 and Lemma 2.17, as in arXiv v1; affects nothing.

## For the human reviewers

- none
