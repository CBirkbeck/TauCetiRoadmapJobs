# Review of FiniteTensorAndExactModuleCategories (pull request #4742 at 2b1b40f)

**Verdict:** needs changes

**Summary.** Needs changes, for two reasons. The regular-object identity of 0.5 is written with projectives `P_i` that 0.1 defines as arbitrary projectives mapping onto the simples, and with that reading the identity is false; and two headline statements (representability of the internal Hom, 3.1, and "right exact in `C` implies exact in both variables", 3.3) can be stated at the pins with the file's own definitions but are neither in `Suggested.lean` nor named in its docstring. The three findings of the previous review are repaired, the last one partly (it is the second finding here). There are five small corrections and two format notes; one fact about the authorship paragraph is left to the human reviewers.

## R01 (P2) — In 0.5 the identity `[X] R_C = FPdim(X) R_C` is false for the only `P_i` the text defines

A reader who takes `P_i` from 0.1 proves, or tries to prove, a false statement, and the five roadmaps that cite §0.5 inherit a wrong `FPdim(C)`. In 0.1 (lines 49–52) `P_i` is "a projective object with an epimorphism `P_i→S_i`", chosen "before using projective covers"; 0.5 (lines 125–127) then writes `R_C = Σ_i FPdim(S_i)[P_i]` and `FPdim(C) = Σ_i FPdim(S_i) FPdim(P_i)` without saying what `P_i` is.

Take `C = Rep(ℤ/2)` over a field of characteristic not 2, with simples `1` and `s`. The choice `P_1 = 1 ⊕ s`, `P_s = s` satisfies 0.1. Then `R_C = 1 + 2s`, `[s] R_C = 2 + s`, while `FPdim(s) R_C = 1 + 2s`; and `Σ FPdim(S_i) FPdim(P_i) = 3`, not `FPdim(C) = 2`. With projective covers (`P_1 = 1`, `P_s = s`) both sides are `1 + s` and the sum is 2, as in EGNO Definitions 6.1.6 and 6.1.7 and Proposition 6.1.11.

The smallest change: in 0.5 write "where `P_i` is the projective cover of `S_i` (0.1)", and the same in 0.4 where `P_i ⊠ Q_j` are called projective covers.

## R02 (P2) — Two headline statements are statable at the pins and are absent from `Suggested.lean`

The acceptance test then fixes neither the direction of the internal Hom nor the weaker action hypothesis that 3.1–3.3 are built around. The Summary's second headline is that internal Homs are representable (3.1), and 3.3 states the theorem of DSPS Corollary 2.26. The module docstring says of 3.3 only that it "is a separate construction in the README", and does not mention 3.1; neither is said to lack a carrier. Both elaborate against `import Mathlib` in the file's own variable block, with `sorry` as the only warning:

    theorem internalHom_representable (hC : IsFiniteLinear k C) (hM : IsFiniteLinear k M)
        (hlin : ∀ m : M, (MonoidalLeftAction.actionRight C m).Linear k)
        (hrex : ∀ m : M, PreservesFiniteColimits (MonoidalLeftAction.actionRight C m))
        (m n : M) :
        ((MonoidalLeftAction.actionRight C m).op ⋙ yoneda.obj n).IsRepresentable := by sorry

    theorem action_exact_of_rightExact (hC : IsFiniteLinear k C) (hM : IsFiniteLinear k M)
        (hlin : ∀ m : M, (MonoidalLeftAction.actionRight C m).Linear k)
        (hlin' : ∀ X : C, (MonoidalLeftAction.actionLeft M X).Linear k)
        (hrex : ∀ m : M, PreservesFiniteColimits (MonoidalLeftAction.actionRight C m)) :
        IsFiniteLinearAction k C M := by sorry

The smallest change: add these two statements (names are the author's choice). For the Layer 0 results that the description advertises and other roadmaps cite (the finite Deligne product of 0.4, the Frobenius–Perron dimension of a nonsemisimple finite tensor category of 0.5), say in the docstring that they are not statable and which carrier is missing, as is already done for 3.2. The reason given for 3.2 is right: neither pinned library has right modules over an algebra object with a left `C`-action.

## C01 — The adjoint formula of 0.5 rests on two theorems that are not targets

"For a surjective tensor functor `F:C→D` with right adjoint `I`, prove `FPdim(I(X)) = FPdim(C)/FPdim(D) · FPdim(X)`" is EGNO Lemma 6.2.4, whose proof uses Theorem 6.2.1 (`F(R_C) = FPdim(C)/FPdim(D) · R_D`), which in turn uses Theorem 6.1.16 (a surjective tensor functor between finite tensor categories sends projectives to projectives). Neither appears in 0.5 or its `*Needs:*` line, and 6.1.16 is not a formal step: without it `Hom(F(R_C), -)` is not additive on exact sequences. Add both as targets of 0.5 with their locators. "Surjective" should also be defined where it is used: in EGNO (Definition 1.8.3) it means that every object of `D` is a subquotient of some `F(X)`, which is not essential surjectivity.

## C02 — The finite Eilenberg–Watts statement of 0.3 does not say that `A` and `B` are finite-dimensional

As written (lines 86–89) the algebras are unconstrained and only the modules are finite-dimensional. For `A = k[x]`, `B = k`, the functor sending a finite-dimensional module to its generalised 0-eigenspace is exact and `k`-linear, and equals `k[[x]] ⊗_A -`; on `k[x]/(xⁿ)` it has dimension `n`, while `V ⊗_A k[x]/(xⁿ)` has dimension at most `dim V`, so no finite bimodule represents it. The route ("Construct the bimodule as `F(A)`") already needs `A` in `A-mod`. Write "for finite-dimensional `k`-algebras `A`, `B`", as EGNO does before Definition 1.8.8.

## C03 — `R_C` of 0.5 is not an element of the Grothendieck group

The coefficients `FPdim(S_i)` are real algebraic integers, not integers (the golden ratio already in the Fibonacci category), so `R_C` lives in the Grothendieck group of projectives tensored with `ℝ` (EGNO uses `K₀(C) ⊗_ℤ ℂ`), on which the Grothendieck ring acts from both sides. 0.5 starts "from `TauCeti.AbelianK0`" and never extends scalars. One clause naming the module in which the identity `[X] R_C = FPdim(X) R_C = R_C [X]` is stated would settle it.

## C04 — "Opposite-algebra comparison" in the Conventions does not make sense for an algebra object of a non-braided `C`

Line 42–43: "Algebra modules in reconstruction are right modules; their left-module implementation uses the explicit opposite-algebra comparison." For the ordinary algebra `End(P)` of 0.1 this is correct. For an algebra object `A` of a tensor category the opposite multiplication needs a braiding, which the roadmap does not assume. What is available is `A` as an algebra in the monoidal opposite `Cᴹᵒᵖ`, whose left modules are the right `A`-modules; say that.

## C05 — Four sentences of the description do not describe this pull request

"This PR changes only `…/README.md` and `Suggested.lean`": it adds the folder, with `metadata.toml` as a third file. "The attribution for an existing roadmap is limited to this amendment": the roadmap is new. "all 11 final source hashes", "the 11 roadmap folders" and "import-only files explain missing carriers" describe a family of pull requests; here there is one folder and its Lean file states two theorems. Text that would be right: "Adds the roadmap FiniteTensorAndExactModuleCategories (README, `Suggested.lean` with the theorems of 2.1 and 2.2, metadata). The reconstruction of 3.2 is not statable at the pins."

## N01 — Locators

The Source line of 0.4 (EGNO Proposition 4.6.1, Corollary 4.6.2) covers the monoidal structure only; the product and its universal property are Definition 1.11.1 and Proposition 1.11.2, and the simples, projective covers, Grothendieck ring and `FPdim(C ⊠ D)` carry no locator. The References entry for [EGNO] omits §1.11, §7.3 and §7.12, which the text cites or needs.

## N02 — Process wording and the Lean docstring

The module docstring ends "OD elaboration evidence for these signatures is recorded separately in the submission ledger", which a reader cannot follow up; the README's authorship paragraph speaks of "author-side source/interface repairs". The docstring does not say that the roadmap is the README. The three definitions of `Suggested.lean` are not named in the README, so 2.1's definition cannot be matched to `IsExactModule` by search.

## Verified sound

Earlier findings: R01 (no `Suggested.lean`) partly repaired, the file exists with 2.1 and 2.2 and names 3.2 as not statable, 3.3 still absent (R02 above). R02 (absent Tau Ceti names, transport API) repaired: "Equivalence transport of covers and envelopes is a target of 0.1, not an existing abelian-extension API". R03 (Eilenberg–Watts unowned) repaired: "Prove the finite Eilenberg–Watts theorem here". C01–C04 repaired (2.1 now cites "Lemmas 7.6.1, 7.6.3, Corollary 7.6.4 and Proposition 7.6.7"; `P₀ ⋅ m → m`; 0.2 cites 4.2.1, 4.2.12, 6.1.3; module generator defined). C05 replaced by a new description (C05 above). N02 repaired.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 projective generator, algebra model | `Vec`; `k[ε]/(ε²)`-mod | `P = A`, `End(P)ᵒᵖ = A`, dim 2; ArtinAlgebras §1.3 gives `Hom(P,-)` onto f.p. right `End P`-modules; EGNO Def. 1.8.6, DSPS Prop. 1.4 | holds | none |
| 0.2 tensor exact, projective ⊗ any, proj = inj | `Rep(ℤ/p)`, char `p` | `k[G] ⊗ X ≅ k[G]^(dim X)`; `k[G]* ≅ k[G]`; EGNO 4.2.1, 4.2.12, 6.1.3 found | holds | none |
| 0.3 Eilenberg–Watts | `A = k[x]`, generalised 0-eigenspace | `dim F(k[x]/xⁿ) = n`; `dim V ⊗ k[x]/xⁿ ≤ dim V` | fails without `A` finite-dimensional | C02 |
| 0.3 Yoneda direction, adjoints | `T₂(k)`: simple projective `S`, projective-injective `P` | `Nat(Hom(P,-),Hom(S,-)) = Hom(S,P) = k`; reversed gives `Hom(P,S) = 0`; DSPS Cor. 1.9 | "`W→V`" correct | none |
| 0.4 Deligne product | `Rep(ℤ/p) ⊠ Rep(ℤ/p)`, char `p` | `= Rep(ℤ/p × ℤ/p)`: one simple `1 ⊠ 1`, cover `k[G] ⊠ k[G]` of dim `p²`, `Gr = ℤ ⊗ ℤ = ℤ` | holds; locators short | N01 |
| 0.5 regular object | `Rep(ℤ/2)` with `P_1 = 1 ⊕ s`; with covers; `Rep(ℤ/p)` char `p` | non-cover: `[s]R = 2 + s ≠ 1 + 2s`, sum 3 ≠ 2; covers: `1 + s`, 2; `Rep(ℤ/p)`: `R = [k[G]]`, `FPdim = p`, sum of squares 1 | false for 0.1's `P_i` | R01, C03 |
| 0.5 `FPdim(I(X))` | forgetful `Rep(G) → Vec` | `I(X) = Fun(G) ⊗ X`, `FPdim = |G| dim X = (|G|/1) dim X`; EGNO 6.2.4 via 6.2.1, 6.1.16 | holds; inputs unlisted | C01 |
| 1.1 exactness in module variable | any `X` | `X ⋅ -` has both adjoints `X* ⋅ -`, `*X ⋅ -`; EGNO Ex. 7.3.2 | holds | none |
| 1.2 presentation `Y⊗A → X⊗A → N → 0` | `Vec`, `A = k[ε]/(ε²)`, `N = k` | `A → A → k → 0`, map `ε`; EGNO Ex. 7.8.14 | holds | none |
| 2.1 exact; proj iff inj; components | `Vec` on `k[ε]/(ε²)`-mod; on `(k × k)`-mod | first: `k ⋅ k = k` not projective, not exact; second: exact, 2 components; injective ⇒ projective via `m ↪ I(1) ⋅ m` | holds; EGNO 7.5.1, 7.6.1, 7.6.3, 7.6.4, 7.6.7 | none |
| 2.2 module functor from exact source is exact | `k ⊗_A - : A-mod → Vec`, `A = k[ε]/(ε²)` | `Tor₁(k,k) = k ≠ 0`, source not exact, functor not exact; EGNO 7.6.9, §7.12 | hypothesis needed, holds | none |
| 3.1 representability, convention | regular action | `Hom(X ⊗ m, n) = Hom(X, n ⊗ m*)`; evaluation `n ⊗ m* ⊗ m → n`, `m` on the right; EGNO (7.20)–(7.21), DSPS Remark 2.16 | holds | none |
| 3.2 reconstruction | `Vec` on `k[ε]/(ε²)`-mod: `m = A`, `k`, `0` | `m = A`: `[A,A] = A`; `m = k`: `[k,k] = k`, `Vec ≠ A`-mod, both hypotheses fail; `m = 0`: zero category | both hypotheses needed; EGNO 7.10.1, 7.10.5; DSPS 2.24, 2.25 | none |
| 3.3 right exact in `C` ⇒ exact in both | `Vec` on any finite `M` | `X ⋅ m = m^(dim X)`; DSPS Cor. 2.26 via 2.18 and Lemma 2.14 | holds | none |
| Checks (five) | as stated | `Vec`: exact iff semisimple (EGNO Ex. 7.5.4); `k` not projective over `k[ε]/(ε²)`; regular module exact (4.2.12); `[0,0] = 0` | all true | none |
| Lean `projective_iff_injective` | `M = 0`; one-tactic probe | zero category: both sides hold; `simp`, `rfl`, `infer_instance`, `tauto`, `aesop` all fail | true as stated, not padding | none |
| Lean `module_functor_exact` | one-tactic probe; `N` hypotheses | `simp`, `infer_instance`, `tauto`, `aesop` fail; `P ⋅ n = 0 ⇒ n = 0` needs right exactness in `C` on `N`, present in `hactN` | true as stated, not padding | none |
| Lean `IsFiniteLinearAction` | additivity | `Functor.Linear` at the pin has no additivity prerequisite; additivity follows from `PreservesFiniteLimits` | intended object | none |
| Headlines 3.1, 3.3 in Lean | scratch copy of the file | both statements elaborate, `sorry` the only warning | statable, absent | R02 |
| Headline 3.2 in Lean | grep for a `MonoidalLeftAction` on `Mod_` categories | none in Mathlib or Tau Ceti at the pins | not statable, docstring right | none |

- Source locators checked against the text: EGNO 27 (author's final version; numbering as cited), DSPS 7 (arXiv v3); all found; 0.4's incomplete (N01).
- Library declarations opened at the pin: `TauCeti.exists_isProjectiveCover_of_finite`, `TauCeti.exists_projectiveCover`, `TauCeti.IsEssentialEpi.exists_iso`, `TauCeti.IsEssentialMono.exists_iso`, `TauCeti.AbelianK0`, `TauCeti.SplitK0.frobeniusPerronChar`, `TauCeti.frobeniusPerronDim`, the files `Monoidal/Action/Exact.lean` and `Monoidal/Mod/InternalHom.lean`; Mathlib `Functor.Linear`, `MonoidalLeftAction.actionLeft`/`actionRight`, `Functor.LeftLinear`. All present.
- Cross-roadmap citations resolved on main: ArtinAlgebras §1.3, §2.3; NoncommutativeFlatness §0.10; PivotalSpherical §6.4, §6.5, Layer 6 (also at its two open revisions).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Automatic checks: all passed. Elaboration of a scratch copy: `sorry` the only warning on the file's own declarations; `#check @name` on the five declarations agrees with the README statements of 2.1 and 2.2, nothing dropped (the two flagged category binders are present).
- Downstream use: reconstruction `M ≌ RightMod_C([m,m])` (TensorMoritaAndCentres and ConcreteFusionCategories cite §§3.1–3.2), 7 clauses: finite tensor category → Conventions, Mathlib `RigidCategory`, `MonoidalLinear`; finite module category → Conventions, `IsFiniteLinear`, `MonoidalLeftAction`; `[m,n]` → 3.1; algebra `[m,m]` → 3.1; right modules with left action → 1.2 (no pinned carrier); module equivalence → 1.1, `Functor.LeftLinear`; hypotheses → 3.2.
- Downstream use: `FPdim(C)` and `FPdim(C ⊠ D) = FPdim(C) FPdim(D)` (BraidedFusionAndModularData, TensorFibreFunctorsAndReconstruction, TensorGroupActionsAndEquivariantization cite §§0.4–0.5), 5 clauses: Grothendieck ring → 0.5, `TauCeti.AbelianK0`; `FPdim` → 0.5; `P_i` → no unambiguous provider (R01); real scalars → none stated (C03); `C ⊠ D` → 0.4.
- Overlap check: read TensorMoritaAndCentres, TensorFibreFunctorsAndReconstruction, ConcreteFusionCategories, PivotalSpherical, OcneanuRigidity; the split semisimple Deligne product and the fusion Frobenius–Perron character are owned by PivotalSpherical (§6.4, Layer 6) and the general finite ones by this roadmap, which compares; semisimple module categories by symbols are OcneanuRigidity's, on the same Mathlib carrier; the open roadmaps consume §§0.1–0.5, 1.1–1.2, 3.1–3.2 and own nothing shared.

Source independence: 12 passages compared with 2 sources, none shared beyond forced statements; largest share EGNO, about 30 of 36 locators; contents compared with EGNO: independent (Layer 0 draws on chapters 1, 3, 4, 6 in a different order; Layers 1–3 take §7.8 before §7.5 and add DSPS §2, the order forced by 3.2 needing 1.2 and 3.1).

Research link: Layers 2–3 are the exact module categories and reconstruction theorem of Etingof–Ostrik and Ostrik as presented in Etingof–Gelaki–Nikshych–Ostrik (2015, ch. 7), with the weaker-hypothesis form of Douglas–Schommer-Pries–Snyder (arXiv 1406.4204); they are prerequisites of categorical Morita theory. Rests on the README's sources, both read.

## Not verifiable

- none; both cited sources were read (EGNO from an author's page, DSPS from arXiv).

Automatic checks set aside as false positives: none failed; the list of Lean declarations counts the word "on" of the module docstring (after "structure") as a declaration.

## Source issues

- none

## For the human reviewers

- Authorship: the README (lines 19–23) and the description credit drafting to an AI system named "sol 6.1" and state that no independent expert review is claimed; whether a README carries this paragraph is yours to decide.
