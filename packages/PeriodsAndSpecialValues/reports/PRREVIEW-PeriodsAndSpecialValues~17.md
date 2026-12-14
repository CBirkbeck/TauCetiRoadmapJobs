# Review of PeriodsAndSpecialValues (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 57 lines changed since `8c24f18`: the repaired proof route and the new locator of PS.1.9 (Hecke motives of algebraic Hecke characters), the ownership item and supplier paragraph of Scope and ownership, one new reference (Kufner), and the generated progress and status files brought in from main. The three small corrections of the previous review are repaired, the repaired route was recomputed and is sound, and the new locators were read in Kufner's text and support what they are cited for. The verdict is accepted: no findings, no small corrections and two format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## N01 — "the motives h¹ of abelian varieties with complex multiplication and of finite étale F-schemes"

Unchanged from the previous review: in the first paragraph of PS.1.9 (line 458) the phrase reads as h¹ of a finite étale scheme, which is zero; the Artin motives h⁰ are meant, as the route (line 460, "an Artin motive twisted by a Tate motive") and the Check on ℚ(i) show. "the motives h¹ of abelian varieties with complex multiplication and h⁰ of finite étale F-schemes" would say it.

## N02 — Untouched text: code-font names that the cited supplier does not declare

As in the two previous reviews: in PS.1.1 (line 216) and in the supplier contract for PotentialModularityAndCompatibleSystems (line 2534), `rankZeroSystem`, `partialLFunction`, `lFunction`, `partialLFunction_converges`, `partialLFunction_eq_of_lambda` and `completedLFunction` are attributed to §§1.7 and 1.15 of that roadmap, whose README and `Suggested.lean` do not contain them. Prose ("the rank-zero family of §1.7") would suit, in a separate pull request.

## Previous findings

The previous report (at `8c24f18`) had no findings; its small corrections and format notes are accounted for here.

- C01 — repaired: "let K be the maximal CM subfield of the Galois closure of F, which is Galois over ℚ … If K does not exist, χ is therefore a finite-order character times a power of N_F … Otherwise choose a finite extension F′ of F".
- C02 — repaired: the Layer PS.1 item ends "the Hasse–Weil predicates for abelian varieties and the Hecke motives of algebraic Hecke characters"; the supplier paragraph adds §AG2.0.4, GlobalNumberFields Layers 9–10, ComplexMultiplicationAndExplicitReciprocity §4.1 and the six ShimuraVarieties sections.
- C03 — repaired: "(for totally imaginary F, Kufner, Definition 3.2 and Theorem 3.3, p. 14, in the category of CM-motives of §3.1, pp. 11–12)", with Kufner added to the references.
- N01 — not repaired: the phrase stands at line 458; written again above as N01.
- N02 — not repaired (untouched text, lines 216 and 2534); written again above as N02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Route: K = maximal CM subfield of the Galois closure L of F is Galois over ℚ | conjugates of K in L | a conjugate of a CM field is CM and a compositum of CM fields is CM, so each conjugate lies in K | holds | none |
| "μ is constant if F contains no CM field, otherwise pulled back from the maximal CM subfield of F" | F = ℚ; F = ℚ(i); F = ℚ(∛2) | ℚ: χ = ρ·N^n, μ = n; ℚ(i): λ ↦ λ, μ = (1,0), K_F = F; ℚ(∛2): no CM subfield, μ constant though L ⊃ ℚ(ζ₃) | agrees with Kufner Remark 1.2 | none |
| "If K does not exist, χ is finite order times a power of N_F" | μ = n constant | χ·N_F^(−n) has type 0, hence finite order; M(χ) = Artin ⊗ ℚ(−n), type (n,n) = (μ(σ), μ(cσ)) | agrees with the fourth and fifth interface facts | none |
| K exists but F contains no CM field | F = ℚ(∛2), K = ℚ(ζ₃) | μ = n constant = pullback of the constant type ν = n on K, with ν(σ)+ν(cσ) = 2n; covered by the "Otherwise" branch | holds | none |
| F′ ⊇ K, so σ′ ↦ σ′\|_K makes sense | F′ ⊇ F Galois over ℚ | F′ contains the Galois closure of F, hence K | holds | none |
| Types of the ψ_A generate the types pulled back from K | G = Gal(K/ℚ), c central | type of ψ_A at τ is an indicator of a CM type through σ′\|_K; inverses of CM types are all CM types; indicators span `{ν : ν(σ)+ν(cσ) = w}` over ℤ (differences give e_σ − e_(cσ)) | holds | none |
| "among them is σ′ ↦ μ(σ′\|_F)" | μ pulled back from K_F ⊂ K | μ(σ′\|_F) = μ₀(σ′\|_(K_F)) = ν(σ′\|_K) with ν the pullback of μ₀ to K; ν(σ)+ν(cσ) constant | holds; equals the type of χ∘N_(F′/F) of the sixth interface fact | none |
| Locator: Kufner Definition 3.2 and Theorem 3.3 against PS.1.9's normalisation | idele norm; conductor | Kufner: geometric Frobenius acts by χ(π_v), idele norm has type −Σσ and is the inverse of the ideal norm; so the ideal norm N has type +1 and Frobenius Nv: ℚ(−1), as PS.1.9 | same convention | none |
| Same, weight | χ = N | Kufner Prop. 3.4(i): weight w with χχ̄ = ‖·‖^(−w); N = ‖·‖⁻¹ gives w = 2, the weight of ℚ(−1) | agree | none |

The rows of the previous review for untouched statements stand as in that review, of `8c24f18`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.1.9 | GlobalNumberFields Layers 9–10 | yes (completed roadmap) | yes: Hecke characters, conductors, `AlgebraicInfinityType` | the classification of types by CM subfields is cited to Kufner Remark 1.2 |
| PS.1.9 | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes, "Attached character, coefficient components and Frobenius" | yes: ψ_A and its infinity type | |
| PS.1.9 | ShimuraVarieties §§5.3, 5.5 | yes | yes: full CM action; number-field models | K is now fixed before F′ is chosen |
| PS.1.9 | ShimuraVarieties §§5.8, 5.10, 7.0b, 7.0i | yes | yes | sentences unchanged since the previous review |
| PS.1.9 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes | yes | unchanged |
| PS.1.9 | MotivesAndAlgebraicCycles Layer 1, §6.10, MC.2 | yes | yes | unchanged |
| Scope and ownership, supplier paragraph | the suppliers above | yes | yes | names exactly the sections of the *Needs:* line of PS.1.9 |

- Source locators checked against the text: 4, all in Kufner (arXiv v1): Remark 1.2 on printed p. 7 (Kufner line 346); §3.1 on pp. 11–12 (lines 544, 604); Definition 3.2 and Theorem 3.3 on p. 14 (lines 728, 742); the restriction "for totally imaginary F" is the source's own (line 725). The reference entry's title, author and arXiv version agree with the text's first page.
- Seeded sample ("Fixed-fibre projective map", "Residue coordinates and the small prime"): in PS.8, outside the change; stands as checked in the earlier review.
- Cross-roadmap citations resolved again at this head: 12 sections of 5 roadmaps; PS.1.9 is cited only by AutomorphicPadicLFunctionsPartII.
- Library: `Suggested.lean` unchanged; elaboration exit 0, 13 warnings, all `declaration uses sorry`; the change touches no Lean statement.
- Automatic checks: the worker's run passed every check on this head; one note about the bare `import Mathlib`, form only.
- Dependency check: `depcheck: 24 roadmaps, 136 edges, 0 problem(s)`.
- Record check: against main the folder differs in the README only (50 insertions, 7 deletions; 0 headings removed, 5 added); the progress and status files are main's own, brought in by the merge of main.
- Pull request text: its paragraph on PS.1.9 describes the section, the Dependencies sentence and the supplier contracts as this head has them; the repairs since `8c24f18` change nothing it states.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared with the changed passages (a search of the roadmaps on main and at the open heads for Hecke motives finds only PS.1.9 and its consumer AutomorphicPadicLFunctionsPartII §5.9). The two other open pull requests that touch this README do not touch the changed lines.

Source independence: changed passages only; 3 passages (the locator sentence of PS.1.9, the opening of its route, the reference entry) compared with 1 source, Kufner, none shared (the route's classification sentence is the README's own wording of Remark 1.2, stated for infinity types where the source states it for characters); largest share and contents not compared again (no layer added, removed or reordered).

Research link: The roadmap states Deligne's critical-value conjecture (Deligne, 1979), the Bloch–Kato conjecture (1990) and the Burns–Flach equivariant Tamagawa number conjecture (2001), and plans Brown's theorem on mixed Tate motives over ℤ (2011); PS.1.1 supplies the motivic Euler products they use. Rests on the README's summary and references.

## Not verifiable

- Whether Deligne's text states the motive of an algebraic Hecke character in the form of PS.1.9: the manifest records it as cited by locator only, so it was not read; the section now cites Kufner, which was read.

Automatic checks set aside as false positives: a hand run of the checks lists the pull request's other roadmap folders as changes outside this folder; they are the pull request's own folders, each with its own review, and the diff against main shows no change outside the roadmap folders.

## Source issues

- none

## For the human reviewers

- none
