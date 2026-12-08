# Review of PadicHodgeTheory (pull request #4656 at 30a5c54)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 62 changed lines since `e13c39f`. Every changed passage of `TauCetiRoadmap/PadicHodgeTheory/README.md` was read against PadicPeriodRings as this pull request renumbers it, and all 30 repointed citations resolve to sections that state what is imported. Two findings block: the new paragraph of §2.5 defines the relative crystalline localization by inverting "all nonzero" local Tate periods, which is not the same as inverting a basis period once the cover has a profinite factor; and the semistable ⇒ de Rham implication that §3.5 now imports is proved in the supplier from the tensor injectivity `K⊗_(K₀)B_st→B_dR`, which only this roadmap's §0.5 states, so the two roadmaps supply each other. There are one small correction and one format note, neither blocking, and one point for the human reviewers.

## R01 (P2) — In §2.5, inverting every nonzero local Tate period is not equivalent to inverting a local basis period

The new paragraph of §2.5 (README line 475) says: "On a pro-étale cover trivializing it, invert all nonzero local Tate periods, equivalently any local basis period." Over a field this is right, because every nonzero rational period is `a·t` with `a∈ℚ_pˣ`. On the pro-étale site it is not, and an implementer who follows the first clause builds a different sheaf from `𝔹_cris⁺[1/t]`, which the next paragraph of the same section uses.

Take a trivializing object `Ũ` with basis `ε`, a profinite set `S={0}∪{1/n}` and `U=Ũ×S`. Sections of the Tate module over `U` include `a·ε` for continuous `a:S→ℤ_p`; take `a(1/n)=pⁿ`, `a(0)=0`. The period `a·t` is a nonzero section. Its restriction to the fibre `Ũ×{0}` (a pro-étale map into `U`) is `0`, and `𝔹_cris(Ũ)=𝔹_cris⁺(Ũ)[1/t]` is not the zero ring, so `a·t` is not a unit of `𝔹_cris⁺(U)[1/t]`, nor of its restriction to any cover of `U` (some member meets that fibre). Inverting `a·t` therefore changes the ring and kills the sections over `Ũ×{0}`, while inverting `t` does not. With `a` nowhere zero, `a:S→ℚ_pˣ` is continuous with continuous inverse, so `a·t` is a unit multiple of `t` and the equivalence holds.

The smallest change: "invert the local periods that are nowhere zero, that is, local generators of the rational Tate local system; equivalently any local basis period." The supplier's relative sentence in PadicPeriodRings §5.1 gives no wording of its own to import, so the condition has to be stated here, where the sheaf is owned.

## R02 (P2) — The imported semistable ⇒ de Rham theorem rests, in the supplier, on a theorem only this roadmap's §0.5 states

§3.5 (line 656) now says of crystalline ⇒ semistable ⇒ de Rham: "Their definitions and proofs belong to PadicPeriodRings", and drops the route that was here ("Semistable⇒de Rham is proved here from §0.5's injectivity of `K⊗_(K₀)B_st→B_dR`"). PadicPeriodRings §7.3, in the paragraph on the semistable-to-de Rham step, constructs `K⊗_{K₀}D_st(V)→D_dR(V)` "using the injective map `K⊗_{K₀}B_st→B_dR`" and lists §§5.4–5.5 as what it needs. Its §5.4 gives the tensor embeddings for `B_max⁺` and `B_cris` only, and §5.5 gives injectivity of `B_st→B_dR` without the tensor with `K`. The tensor statement, with its proof by transcendence of `log_dR([p^♭]/p)` over `Frac(K⊗B_cris)`, is a target of this roadmap's §0.5 (line 223) and of no section of the supplier. So the supplier's proof uses a result of its consumer, and §3.5 imports the conclusion back: a cycle between the two roadmaps that no `*Needs:*` line shows. The description of the pull request records the same point as an open question.

Either repair is one sentence. (a) The implication does not need injectivity. A ring map `K⊗_{K₀}B_st→B_dR` gives `B_dR⊗_{K₀}D_st(V)→B_dR⊗_K D_dR(V)→B_dR⊗_{ℚ_p}V`; the composite is the scalar extension of `α_st`, an isomorphism; `α_dR` is injective because `B_dR` is a field with `B_dR^(G_K)=K`; hence `α_dR` is bijective, the first map is an isomorphism, and faithful flatness of `B_dR` over `K` gives `K⊗_{K₀}D_st(V)≅D_dR(V)`. So the supplier can drop the word "injective", and §0.5 here keeps the tensor injectivity as its own target, used for the filtered statements. (b) Otherwise move the tensor injectivity and its transcendence proof to PadicPeriodRings §5.5 and let §0.5 here import it, as it already imports the `B_max⁺` and `B_cris` embeddings. Under (a) this folder needs no edit; under (b) line 223 changes from "Prove" to an import.

## C01 — Four repointed citations still describe the supplier's old split between a finite-`K` core and a general-base extension

§0.1 (line 39) reads "Import Ax–Sen, almost descent, the cyclotomic normalized traces `R_n` and Tate–Sen cohomology from PadicPeriodRings §§1.1–1.9, 3.1–3.3; use its §§2.1–2.8 for the general-perfect-residue and character extensions"; lines 97, 257 and 1527 say the same of §§2.1–2.8. At this head the supplier's Layer 1 is already over an arbitrary perfect residue field, and its Layer 2 holds the comparison with Mathlib's `ℂ_p`, completed unramified descent (§2.5) and the character criterion (§2.8). §§3.1–3.3 are the de Rham rings and supply none of Ax–Sen, traces or Tate–Sen. A reader looking for the general-base Tate–Sen theorem is sent to the wrong layer. Text that would be right for line 39: "from PadicPeriodRings §§1.1–1.9, at its general perfect-residue base; use its §2.8 for the character criterion and §2.1 for the comparison with Mathlib's `ℂ_p`".

## N01 — Two slips of form in changed lines

In §3.3 (line 608) "BC §§6.1, Example 6.3.1" has a doubled section sign before a single section. In §0.4 (line 114) `ACris` and `BCrisPlus` are in code font, but neither is declared in the pinned Tau Ceti or in this folder's `Suggested.lean`: they are names PadicPeriodRings §§4.3 and 5.1 propose, and saying so lets a reader tell a proposal from a declaration.

## Questions for the author

- §3.1 (line 577) imports "the stable-line invertibility criterion from PadicPeriodRings §7.2" and keeps the classification of stable period lines (`P×t^i`, and `P₀×t^i` inside `B_st`) as a target here. In Brinon–Conrad the unit statement for `B_cris` is proved by exactly that classification (Prop. 9.1.6, pp. 131–132: the period is shown algebraic over the completed maximal unramified field, then to lie in its Witt-vector fraction field). PadicPeriodRings §7.2 names no route for the unit statement, so I could not tell whether the supplier proves the classification on the way, in which case the target here is a second statement of it, or proves the unit statement some other way. Which is intended?

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §0.4 (line 114): the affinoid presentation is a presentation of the canonical ideal-based `A_cris`; `B_cris⁺` its localization | `I=(ξ)`, `x=aξ`; `ξ'=uξ`; `p=2`, `n=2`; `R⁺=O_C` | `xⁿ/n!=aⁿ·ξⁿ/n!`, so `A[xⁿ/n! : x∈I]=A[ξⁿ/n!]`; unit `u` gives the same subalgebra; `ξ²/2` in both; field case is supplier §4.3; `A_cris[1/p]` matches supplier §5.1 | holds; no change |
| §2.5 (line 475): invert all nonzero local Tate periods ⇔ invert a basis period | `U=Ũ×S`, `S={0}∪{1/n}`, `a(1/n)=pⁿ`, `a(0)=0`; `a` nowhere zero; a field | `a·t≠0`, restricts to `0` on `Ũ×{0}`, not a unit of `𝔹_cris⁺(U)[1/t]`; nowhere-zero `a` is a unit; field: `a∈ℚ_pˣ` | fails as written: R01 |
| §3.1 (line 575): `D_B` specializes to the supplier's Layer 6 functors | `F=ℚ_p`, `G=G_K`, `B=B_cris,B_st,B_dR`; `B=B_dR⁺` | `(B⊗_{ℚ_p}V)^(G_K)` over `E=K₀,K₀,K` equals supplier §6.1's definitions; `t` spans a stable line and is a non-unit, so `B_dR⁺` is not regular | holds |
| §§3.3, 3.5 (lines 608, 656): crystalline ⇒ semistable ⇒ de Rham for arbitrary linear `V`, predicates by bijective `α` | `V=0`; trivial `V=ℚ̄_p`; general `V`; Tate-curve `V` for the `N=0` clause | zero maps bijective; `D_cris=K₀⊗ℚ̄_p`, `α` is tensor associativity; composite `B'⊗D_B→B'⊗D_B'→B'⊗V` bijective and second map injective, so bijective; `dim D_cris=1<2`, `N≠0` | holds; supplier's stated route: R02 |
| §3.5: crystalline ⇔ semistable with `N=0`, finite-dimensional continuous `V` | `D_cris=D_st^(N=0)` with both dimension criteria | `dim D_cris=dim V` iff `dim D_st=dim V` and `N=0` on `D_st` | holds |
| §0.1 (line 39): Tate–Sen values and character criterion against supplier §2.8 | `i=0`, `i≠0`; unramified `η(Frob)=1+p`, `p` odd; "Lie dimension ≤1" against "finite or open `ℤ_p`" | `H⁰=K`, `H¹=K·log χ`; both `0`; infinite image, trivial inertia image, one-dimensional; the two image conditions agree | holds; wording: C01 |
| Supplier contract paragraph (line 1515) against PadicPeriodRings Layers 1–7 | each clause looked up at this head | action §1.1; descent §2.5; criterion §2.8; de Rham §§3.1–3.3; envelope §§4.1–4.3; carriers §§5.1–5.5; tensor embeddings §5.4; functors §§6.1–6.2; §§7.1–7.3; sequence §7.4 | all resolve |
| `potentiallyMultiplicativeTwistReduction` (`Suggested.lean`, unchanged by the diff) | elaborated at this head | exit 0; "declaration uses sorry" at line 70 the only diagnostic | unchanged |

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; the rational predicates and `crystalline_isDeRham` are owned by PadicPeriodRings §7.3 and imported by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P5 and by this roadmap; the tensor injectivity `K⊗_(K₀)B_st→B_dR` is owned by this roadmap's §0.5 and used unowned by PadicPeriodRings §7.3 (R02); nothing else shared.

Dependency check output: `depcheck: 45 roadmaps, 214 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: 6 changed passages only compared with 1 source (BC, at Def. 5.1.1, Thm. 5.2.1, Prop. 9.1.6, Prop. 9.1.9, Lemma 9.2.13, Lemma 3.2.6), none shared; largest share BC, about 33 of the README's locators, FO next with about 30 and not readable; contents not compared, since the diff adds, removes and reorders no layer.

Research link: The README's summary and sources place the roadmap in Fontaine's period-ring theory and the comparison theorems: Scholze's de Rham comparison for rigid spaces, the crystalline and semistable comparisons (Tsuji; Colmez–Nizioł), Colmez–Fontaine's weakly admissible ⇒ admissible, and Coleman–Iovita's criterion for good reduction of abelian varieties. Rests on the README.

- Source locators checked against the text: 28 in Brinon–Conrad, all in changed or affected lines, each at the stated printed page (the file's pages carry the printed numbers).
- Library declarations opened: none new; the diff changes no Lean. A search of the pinned Tau Ceti for `ACris` and `BCrisPlus` found neither.
- Cross-roadmap citations resolved: 30 repointed citations of PadicPeriodRings, against its README at this head; 2 of FiniteFlatGroupsAndIntegralPadicHodgeTheory (§R07.P5).
- Merge base against head: 10 layers at both, no heading removed or added, no Lean declaration changed.
- Automatic checks: all passed on this head; elaboration of `Suggested.lean` exits 0 with `sorry` the only warning; the one-tactic probe was not repeated, the file being unchanged.
- Changes outside the folder: all in the roadmap folders this pull request itself revises.
- Downstream use: not repeated in a review of a change; the diff alters no headline statement.

## Not verifiable

- Fontaine–Ouyang, *Theory of p-adic Galois representations*: no legal copy found through the sources service; its locators in changed lines (Props. 6.28, 6.11, Thm. 6.14, Defs. 6.29, 6.52 and others) were not checked.
- Scholze, Tan–Tong and Brinon's memoir: cited in lines the diff touches only by a section number of PadicPeriodRings; not opened.
- The supplier's own proofs in PadicPeriodRings §§7.2–7.3 are that folder's review; only what this roadmap imports was resolved.

## Source issues

- **Misprint** in BC at the proof of Lemma 9.2.13, printed p. 145: the source says the filtration structure is on `K⊗_{K₀}B_st)` with an unmatched closing bracket; it should be `K⊗_{K₀}B_st`; affects nothing.

## For the human reviewers

- **Scope of the record.** At the merge base §3.5 proved semistable ⇒ de Rham itself; at this head (README line 656) it imports the implication from PadicPeriodRings §7.3, which this pull request also writes. The statement stays in §3.5; its route moved to the supplier.
- **Not tested.** Fontaine–Ouyang, the second most cited source (about 30 locators against Brinon–Conrad's 33), could not be read legally; the wording of changed passages was compared with Brinon–Conrad only.
