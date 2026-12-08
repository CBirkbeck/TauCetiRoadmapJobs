# Review of PadicHodgeTheory (pull request #4656 at 5ae1938)

**Verdict:** needs changes

**Summary.** An incremental re-review: `TauCetiRoadmap/PadicHodgeTheory/` is unchanged since `30a5c54` (0 lines), and so is PadicPeriodRings §7.3, so both findings of the previous review stand as written. §2.5 still defines the relative crystalline localization by inverting "all nonzero" local Tate periods, which differs from inverting a basis period on a cover with a profinite factor; and the semistable ⇒ de Rham implication that §3.5 imports is still proved in the supplier from the tensor injectivity `K⊗_(K₀)B_st→B_dR`, which only this roadmap's §0.5 states. One small correction and one format note are carried over, neither blocking; the description of the pull request now records the second finding as an open question for the author, which is the one thing a human is asked to settle.

## R01 (P2) — In §2.5, inverting every nonzero local Tate period is not equivalent to inverting a local basis period

The paragraph of §2.5 (README line 475) says: "On a pro-étale cover trivializing it, invert all nonzero local Tate periods, equivalently any local basis period." Over a field this is right, because every nonzero rational period is `a·t` with `a∈ℚ_pˣ`. On the pro-étale site it is not, and an implementer who follows the first clause builds a different sheaf from `𝔹_cris⁺[1/t]`, which the next paragraph of the same section uses.

Take a trivializing object `Ũ` with basis `ε`, the profinite set `S={0}∪{1/n}` and `U=Ũ×S`. Sections of the Tate module over `U` include `a·ε` for continuous `a:S→ℤ_p`; take `a(1/n)=pⁿ`, `a(0)=0` (continuous, since `pⁿ→0`). The period `a·t` is a nonzero section. Its restriction to the fibre `Ũ×{0}` is `0`, and `𝔹_cris⁺(Ũ)[1/t]` is not the zero ring, so `a·t` is not a unit of `𝔹_cris⁺(U)[1/t]`, nor of its restriction to any cover of `U` (some member meets that fibre). Inverting `a·t` therefore kills the sections over `Ũ×{0}`, while inverting `t` does not. With `a` nowhere zero, `a:S→ℚ_pˣ` is continuous with continuous inverse, `a·t` is a unit multiple of `t`, and the equivalence holds.

The smallest change: "invert the local periods that are nowhere zero, that is, local generators of the rational Tate local system; equivalently any local basis period." PadicPeriodRings §5.1's relative sentence gives no wording of its own to import, so the condition has to be stated here, where the sheaf is owned.

## R02 (P2) — The imported semistable ⇒ de Rham theorem rests, in the supplier, on a theorem only this roadmap's §0.5 states

§3.5 (line 656) says of crystalline ⇒ semistable ⇒ de Rham: "Their definitions and proofs belong to PadicPeriodRings". PadicPeriodRings §7.3, in its paragraph on the semistable-to-de Rham step, constructs `K⊗_{K₀}D_st(V)→D_dR(V)` "using the injective map `K⊗_{K₀}B_st→B_dR`". At this head the supplier states tensor injectivity only for `K⊗_{K₀}B_max⁺→B_dR⁺` and the crystalline ring (§5.4), and injectivity of `B_st→B_dR` without the tensor with `K` (§5.5); its §5.4 hands "associated-graded comparison theory" to PadicHodgeTheory §0.5. The tensor statement for `B_st`, with its proof by transcendence of `log_dR([p^♭]/p)` over `Frac(K⊗B_cris)`, is a target of this roadmap's §0.5 (line 223) and of no section of the supplier. So the supplier's proof uses a result of its consumer and §3.5 imports the conclusion back: a cycle between the two roadmaps that no `*Needs:*` line shows, and that the dependency check therefore cannot see. The last paragraph of the pull request's description records the same point as open ("referred to David before changing that proof target"); nothing in the files has moved since.

Either repair is one sentence. (a) The implication does not need injectivity. Any ring map `K⊗_{K₀}B_st→B_dR` gives `B_dR⊗_{K₀}D_st(V)→B_dR⊗_K D_dR(V)→B_dR⊗_{ℚ_p}V`; the composite is the scalar extension of `α_st`, an isomorphism; `α_dR` is injective because `B_dR` is a field with `B_dR^(G_K)=K`; hence `α_dR` is bijective, the first map is an isomorphism, and faithful flatness of `B_dR` over `K` gives `K⊗_{K₀}D_st(V)≅D_dR(V)`. So PadicPeriodRings §7.3 can drop the word "injective", and §0.5 here keeps the tensor injectivity as its own target, used for the filtered statements. (b) Otherwise move the tensor injectivity and its transcendence proof to PadicPeriodRings §5.5 and let §0.5 here import it, as it already imports the `B_max⁺` and `B_cris` embeddings. Under (a) this folder needs no edit; under (b) line 223 changes from "Prove" to an import. Under either, the supplier contract of BreuilKisinModules that takes "the embedding `K ⊗_{K₀} B_st → B_dR`" from PadicPeriodRings §§5.4–5.5 should name the section that ends up stating it.

## C01 — Four citations still describe the supplier's old split between a finite-`K` core and a general-base extension

§0.1 (line 39) reads "Import Ax–Sen, almost descent, the cyclotomic normalized traces `R_n` and Tate–Sen cohomology from PadicPeriodRings §§1.1–1.9, 3.1–3.3; use its §§2.1–2.8 for the general-perfect-residue and character extensions"; lines 97, 257 and 1527 say the same of §§2.1–2.8. At this head the supplier's Layer 1 is already over an arbitrary perfect residue field, its Layer 2 holds the comparison with Mathlib's `ℂ_p` (§2.1), completed unramified descent (§2.5) and the character criterion (§2.8), and §§3.1–3.3 are the de Rham rings, which supply none of Ax–Sen, traces or Tate–Sen. The supplier-contract paragraph of this README (line 1515) already has it right. Text that would be right for line 39: "from PadicPeriodRings §§1.1–1.9, at its general perfect-residue base; use its §2.8 for the character criterion and §2.1 for the comparison with Mathlib's `ℂ_p`".

## N01 — Two slips of form

In §3.3 (line 608) "BC §§6.1, Example 6.3.1" has a doubled section sign before a single section. In §0.4 (line 114) `ACris` and `BCrisPlus` are in code font, but neither is declared in the pinned Tau Ceti or in this folder's `Suggested.lean`: they are names PadicPeriodRings §§4.3 and 5.1 propose, and saying so lets a reader tell a proposal from a declaration.

## Questions for the author

- §3.1 (line 577) imports "the stable-line invertibility criterion from PadicPeriodRings §7.2" and keeps the classification of stable period lines (`P×t^i`, and `P₀×t^i` inside `B_st`) as a target here. In Brinon–Conrad the unit statement for `B_cris` is proved by exactly that classification (Prop. 9.1.6, pp. 131–132). PadicPeriodRings §7.2 names no route for the unit statement, so I could not tell whether the supplier proves the classification on the way, in which case the target here is a second statement of it. Which is intended?

## Previous findings

- R01 — not repaired: line 475 unchanged, "invert all nonzero local Tate periods, equivalently any local basis period". Raised again as R01.
- R02 — not repaired: line 656 unchanged; PadicPeriodRings §7.3 still uses "the injective map `K⊗_{K₀}B_st→B_dR`", stated only in §0.5 here. Raised again as R02.
- C01 — not repaired: lines 39, 97, 257, 1527 unchanged. Carried as C01.
- N01 — not repaired: lines 608 and 114 unchanged. Carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §2.5 (line 475): invert all nonzero local Tate periods ⇔ invert a basis period | `U=Ũ×S`, `S={0}∪{1/n}`, `a(1/n)=pⁿ`, `a(0)=0`; `a` nowhere zero; a field | `a·t≠0`, restricts to `0` on `Ũ×{0}`, not a unit of `𝔹_cris⁺(U)[1/t]`; nowhere-zero `a` is a unit; field: `a∈ℚ_pˣ` | fails as written: R01 |
| §§3.3, 3.5 (lines 608, 656): semistable ⇒ de Rham for arbitrary linear `V` | `V=0`; general `V` with a non-injective ring map `K⊗B_st→B_dR` allowed | zero maps bijective; composite `B_dR⊗D_st→B_dR⊗D_dR→B_dR⊗V` bijective, second map injective, so both bijective without injectivity of the ring map | statement holds; supplier's stated route: R02 |
| §0.5 (line 223): `K⊗_(K₀)B_st→B_dR` injective, against the supplier's sections | searched PadicPeriodRings for every `K⊗` at this head | §5.4: `K⊗B_max⁺→B_dR⁺` and crystalline; §5.5: `B_st→B_dR` only; §7.3 uses `K⊗B_st→B_dR` | owned here only: R02 |
| `potentiallyMultiplicativeTwistReduction` (`Suggested.lean`, unchanged) | elaborated at this head | exit 0; "declaration uses sorry" at line 70 the only diagnostic | unchanged |

The rows for untouched statements stand as in the previous review, of `30a5c54`.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; the rational predicates and the implications are owned by PadicPeriodRings §7.3 and imported by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P5 and by this roadmap; the tensor injectivity `K⊗_(K₀)B_st→B_dR` is owned by this roadmap's §0.5 and used unowned by PadicPeriodRings §7.3 (R02); nothing else shared.

Dependency check output: `depcheck: 45 roadmaps, 214 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: changed passages only; the folder has no changed passage since `30a5c54`, so 0 passages compared at this round (the previous round compared 6 with Brinon–Conrad, none shared); largest share BC, about 33 of the README's locators, FO next with about 30 and not readable; contents not compared, since no layer is added, removed or reordered.

Research link: The README's summary and sources place the roadmap in Fontaine's period-ring theory and the comparison theorems: Scholze's de Rham comparison for rigid spaces, the crystalline and semistable comparisons (Tsuji; Colmez–Nizioł), Colmez–Fontaine's weakly admissible ⇒ admissible, and Coleman–Iovita's criterion for good reduction of abelian varieties. Rests on the README.

- Source locators checked against the text: none new; no changed passage, and the seeded sample falls in no changed passage.
- Library declarations opened: none new; no Lean changed.
- Cross-roadmap citations resolved: PadicPeriodRings §§5.1, 5.4, 5.5, 7.3 reread at this head for R01 and R02; BreuilKisinModules' citations of §§0.5, 0.6, 3.5 of this roadmap resolve.
- Merge base against head: 10 layers at both, no heading removed or added, no Lean declaration changed.
- Automatic checks: all passed on this head; elaboration of `Suggested.lean` exits 0 with `sorry` the only warning.
- Changes outside the folder since `30a5c54`: BreuilKisinModules, DerivedDeRhamCohomology and SelmerIwasawaCohomology, all folders this pull request itself revises.
- Pull request text: read against this head; no sentence contradicted. Its closing paragraph states the open question of R02.

## Not verifiable

- Fontaine–Ouyang, *Theory of p-adic Galois representations*: no legal copy found through the sources service; its locators were not checked.
- The supplier's own proofs in PadicPeriodRings §§7.2–7.3 are that folder's review; only what this roadmap imports was resolved.

## Source issues

- **Misprint** in BC at the proof of Lemma 9.2.13, printed p. 145: the source says the filtration structure is on `K⊗_{K₀}B_st)` with an unmatched closing bracket; it should be `K⊗_{K₀}B_st`; affects nothing.

## For the human reviewers

- **Scope of the record.** At the merge base §3.5 proved semistable ⇒ de Rham itself; at this head (README line 656) it imports the implication from PadicPeriodRings §7.3, which this pull request also writes. The statement stays in §3.5; its route moved to the supplier.
- **Owner of the tensor injectivity.** The description refers to its author the choice of which roadmap states `K⊗_(K₀)B_st→B_dR` injective (R02); the files are unchanged until that is decided.
- **Not tested.** Fontaine–Ouyang, the second most cited source (about 30 locators against Brinon–Conrad's 33), could not be read legally; wording was compared with Brinon–Conrad only.
