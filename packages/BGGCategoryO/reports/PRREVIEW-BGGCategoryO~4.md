# Review of BGGCategoryO (pull request #7170 at 3f835ad)
**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review (the representative in the classification of projective functors of §3.3 is now the minimal `μ`, with the `sl₂` Check that separates it from the maximal one; the BGG–Lepowsky resolution of §7.4 now requires `L(λ)` finite-dimensional), and its three small corrections and format note. The repairs introduce no new problem; the Gabber–Kac theorem newly stated in `Suggested.lean` elaborates, is true in the generality written, and is not closed by a one-tactic probe. There are no small corrections and no format notes. Left for humans as before: Humphreys, the most-cited source, and Soergel 1990, Kumar, Kac–Kazhdan and Cline–Parshall–Scott could not be read here.

## Questions for the author

- §4.3 cites "Soergel Theorem 12 and the Bemerkung after it" for `V ∘ Θ_s ≅ C ⊗_{C^s} V`, and §4.4 cites "Soergel Theorems 10 and 11" for the equivalences of blocks. Is that the paper's numbering? Soergel 1990 could not be read here (the publisher refuses the request), so the assignment of the three numbers is still unchecked.
- §0.2 cites "Humphreys Theorem 3.3" for the fact that every simple object of `O` has endomorphism ring `k`; §2.2 cites the same theorem for `Ext^1_O(M(μ), M(λ)^∨) = 0`. Is the first locator intended? Humphreys could not be read here.

## Previous findings

- R01 — repaired: "each class has a representative with `λ` dominant and `μ` minimal in `W_λ° · μ`" (§3.3), with a new Check at `sl₂`, `λ = −1`: representative `μ = −2`, value `P(−2)`.
- R02 — repaired: "for `λ` dominant integral with `L(λ)` finite-dimensional (`⟨λ, α^∨⟩ ∈ ℕ` for every simple `α`), as in §2.6" (§7.4); the Check of §7.2 now says `λ ∈ Λ_I^+`.
- C01 — repaired: `eq_bot_of_disjoint_cartanSubalgebra` is stated in `Suggested.lean` and named in §1.1; the "not statable" entry is gone and the overview lists the theorem.
- C02 — repaired: §2.4 "`O_λ ≃ A_λ-mod` (finitely generated left modules, `A_λ` acting by precomposition)"; §6.2 "`A_λ = End_O(P_λ)^op` the algebra of §2.4 … the duality of §2.2 gives `A_λ ≅ End_O(P_λ)` (BGS §1.3)".
- C03 — repaired: the Endomorphismensatz bullet of §4.1 now carries "(i) the image …" and "(ii) its kernel …", which the route refers to.
- N01 — repaired: the docstring of `IsKacKazhdanStep` says "README §1.4"; that of `IsReflectionStep` now says "README Conventions", where the reflection step is introduced.

## Verified sound

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.3 classification, minimal `μ` | `sl₂`, `λ = −1`, class `{(0,−1), (−2,−1)}`; `λ = 0` | minimal `μ = −2`: translation out of the wall, `M(−1) ↦ P(−2)` (§3.1 Check); `W_0° = 1`, nothing changes | holds | none |
| §3.3 new Check | `pr_{χ_0}(E ⊗ M(−1))`, `E` finite-dimensional | Verma factors `M(−1+ν)`, `ν = ±1` equally often; `aP(0) + bP(−2)` has `a+b` factors `M(0)`, `b` factors `M(−2)`: `a = 0` | holds | none |
| §7.4 BGG–Lepowsky | `sl₂`, `𝔭 = 𝔟`, `λ = −ρ`; `λ = n ≥ 0` | `⟨−1, α^∨⟩ = −1 ∉ ℕ`: excluded; `0 → M(−n−2) → M(n) → L(n) → 0`, `m = 1` | holds | none |
| §7.2 Check, `𝔭 = 𝔤` | `sl₂`, `λ = n`; `λ = −1` | `Λ_I^+ = ℕ`: `M_I(n) = L(n)`, dimension `n+1`; `−1 ∉ Λ_I^+`, no `M_I(−1)` | holds | none |
| §2.4 `A_λ-mod` | `f ∈ Hom(P, M)`, `a, b ∈ End P` | `(f∘a)∘b = f∘(ab)`: right `End P`-module, so left over `End(P)^op`; StratifiedAlgebras S2.2 says the same | holds | none |
| §6.2 `A_λ ≅ End_O(P_λ)` | `sl₂` principal block; general | quiver algebra with `pi = 0` has the arrow-swapping anti-automorphism; in general `A-mod ≃ O_λ ≃ O_λ^op ≃ A^op-mod` fixing simples, `A` basic | holds | none |
| §6.2 locators | BGS lines 58–63, 238–240, 1640 | §1.1: `O_0 ≅ Mof-(End_O P)`, right modules; §1.3: both algebras are their own opposites by the duality on `O` | as cited | none |
| §1.1 and Lean `eq_bot_of_disjoint_cartanSubalgebra` | `I = ∅`; `A = (2)`, `dim H = 2`; `A = diag(2,2)`; non-minimal `H` | `𝔤 = H`, `J ∩ H = J`; `sl₂ × centre`: nonzero ideals contain `h` or a central element of `H`; `[f₁,f₂] = 0` by Serre; `H = H_min ⊕ c`, `c` central | holds | none |
| Lean, changed declarations | `#check @`; `simp`, `rfl`, `exact?`, `aesop` | binders `Fintype I`, `Field K`, `CharZero K`, `FiniteDimensional K H`, `A : SymmetrizableDatum I`, `R`; none of the four tactics closes it | holds | none |

The rows for the untouched statements stand as in the previous review, of `20b605b`.

- Source locators checked against the text: 2 (BGS §1.1 and §1.3, the two the change adds); the sampled targets that fall in changed passages (§§1.1, 6.2) rest otherwise on Kumar and Humphreys, unreadable here.
- Library declarations opened at the pin: `TauCeti.KacMoody.cartanSubalgebra` (`Algebra/Lie/KacMoody/Triangular.lean`, the range of `cartanElement`), `TauCeti.CartanRealization` (independent roots and coroots), `TauCeti.KacMoody.PresentedLieAlgebra` (Chevalley and Serre relations, `Algebra/Lie/KacMoody/Basic.lean`); no Gabber–Kac statement at the pin (the module docstring of `Basic.lean` mentions the theorem only).
- Cross-roadmap citations resolved for the changed sections: 6 rows, below.
- Dependency check output: `depcheck: 48 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the eleven `sorry` warnings; no `set_option`, no sorried data. The worker's automatic checks all passed at this head.
- Pull request text: the description already lists the Gabber–Kac statement among those of `Suggested.lean`; no sentence contradicts this head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.1 | KacMoody §§1.1–1.3 | main | yes | §1.3: invariant form, nondegenerate root-space pairings |
| §2.4 | StratifiedAlgebras S2.2, S2.3, S8.1 | main | yes | S2.2: `Hom(P, −)` onto finitely generated left modules over `End(P)^op`, the convention §2.4 now states |
| §4.1 | ReflectionInvariantTheory §3.5 | main | yes | coinvariant algebra |
| §6.2 | KazhdanLusztigCombinatorics §1.4 | main | yes | inverse KL polynomials |
| §6.2 | SoergelBimodules §§1.3–1.4 | open head | yes | character, Soergel's theorems |
| §6.2 | SoergelBimodules §4.5 | open head | yes | Soergel's conjecture in characteristic zero |

Overlap check: read SoergelBimodules, KacMoody, LieHighestWeight (scope as recorded in the previous round; the change moves no ownership). Soergel bimodules and Soergel's conjecture: SoergelBimodules. Kac–Moody algebra, invariant form: KacMoody; §1.1 derives `𝔯 = 0` from its §1.3 and the new Lean statement is declared in no other roadmap. Nothing else shared.

Source independence: changed passages only; 6 passages compared with 2 sources (BGS, Bernstein–Gelfand), none shared; largest share Humphreys, about 76 of 136 locators in the layers, text unreadable; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: Layer 5 extends the Kazhdan–Lusztig multiplicity theorem to all blocks by Soergel's functor (Soergel 1990) and grades the principal block through Elias–Williamson (2014, Theorem 1.1); Layer 6 is the Koszul duality of Beilinson–Ginzburg–Soergel (1996, Theorems 1.1.1, 1.1.3). Rests on the sources read (BGS, Elias–Williamson).

Scope: mainstream mathematics — BGS, J. Amer. Math. Soc. 9 (1996) (read: first page of the text); Bernstein–Gelfand, Compositio Math. 41 (1980) (read: running head, Numdam); Elias–Williamson, Ann. of Math. 180 (2014) (arXiv text read); Humphreys, AMS GSM 94 (2008), not opened. The author `kim-em` is an author of no cited source.

## Not verifiable

- Humphreys, GSM 94: no legal copy readable here; the Humphreys locators of the changed passages (Theorems 9.16, 10.8, §13.12) are unchecked, the statements being verified by computation only.
- Kumar 2002 (Birkhäuser): paywalled; Definition 1.5.6 and Corollary 3.2.10, cited in §1.1 and in the new docstring, are unchecked.
- Soergel 1990 (J. Amer. Math. Soc. 3): the publisher refuses the request; Endomorphismensatz 3 and Bemerkung 2 (§4.1) are unchecked.

## Source issues

- none

## For the human reviewers

- Not tested: Humphreys, the source with the largest share (about 76 of 136 locators), could not be read here, so wording and arrangement were compared with it through its section numbers only; Soergel 1990, Kumar, Kac–Kazhdan and Cline–Parshall–Scott were not read either.
- Licence: the description says the author read "the 2008 preprint version" of Humphreys' book; the status of that copy was not settled here.
