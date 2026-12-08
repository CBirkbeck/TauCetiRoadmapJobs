# Review of FiniteTensorAndExactModuleCategories (pull request #4742 at 966a316)

**Verdict:** needs changes

**Summary.** Needs changes. The mathematics of the layers agrees with the sources at every locator read (EGNO §§1.8, 4.2, 6.1, 7.3, 7.5–7.6, 7.8–7.10, 7.12; DSPS §§1–2), and no stated result was found false. Three findings block: the folder has no `Suggested.lean` although its headline theorems can be stated at the pins; 0.1 and the supplier contracts name Tau Ceti declarations and a transport API that the pinned library does not contain; and 0.3 consumes an Eilenberg–Watts theorem from NoncommutativeFlatness §0.10, which states none. There are five small corrections and two format notes; nothing is left for a human beyond the usual approval.

## R01 (P2) — The folder has no `Suggested.lean`, although the headline theorems are statable at the pinned Mathlib

A roadmap's acceptance test is its `Suggested.lean`; without it the targeted build of the roadmap's module fails and nothing fixes the carriers (which action class, which notion of module functor, left or right modules) that the README leaves to "existing APIs". The folder at this head holds only `README.md` and `metadata.toml`.

The headlines are statable now. Mathlib at the pin has `CategoryTheory.MonoidalCategory.MonoidalLeftAction`, `CategoryTheory.Functor.LeftLinear`, `CategoryTheory.RigidCategory`, `CategoryTheory.MonoidalLinear`, `CategoryTheory.Projective`, `CategoryTheory.Injective`, `CategoryTheory.Simple`, `CategoryTheory.IsArtinianObject`, `CategoryTheory.IsNoetherianObject`, `CategoryTheory.Mod`. I wrote, against a single `import Mathlib`, a predicate for a finite `k`-linear abelian category (finite-dimensional Homs, Artinian and Noetherian objects, `EnoughProjectives`, a finite set of simple representatives), the definition of 2.1,

    def IsExactModule (C M) … [MonoidalLeftAction C M] : Prop :=
      ∀ (P : C) (m : M), Projective P → Projective (MonoidalLeftActionStruct.actionObj P m)

and the two statements "an additive `F : M ⥤ N` with `[F.LeftLinear C]` and exact source preserves finite limits and colimits" (2.2) and "`Projective m ↔ Injective m` in an exact module category" (2.1); both elaborate with `sorry` as the only warning. The smallest change: add `Suggested.lean` with these definitions (real bodies) and the headline theorems of 2.1, 2.2, 3.2 (in the existential form of EGNO Corollary 7.10.5(i): an algebra object `A` and a module equivalence with its right modules) and 3.3, and say in the module docstring which headline, if any, is not statable and which carrier it lacks.

## R02 (P2) — 0.1 and the supplier contracts cite Tau Ceti declarations, files and a transport API that the pinned Tau Ceti does not have

An implementer told to "reuse … rather than redefining covers, uniqueness or equivalence transport" will look for these and find nothing, and the plan for transporting covers and hulls through the finite algebra model has no owner. In 0.1 (lines 63–66) the names `TauCeti.HasProjectiveCover` and `Functor.hasProjectiveCover_obj_iff` occur nowhere in the pinned Tau Ceti or Mathlib. `TauCeti/CategoryTheory/Projective/Cover.lean` declares `TauCeti.IsEssentialEpi` with `isIso_of_isSplitEpi`, `isIso_of_comp_eq`, `exists_iso`, `exists_comp_eq_and_isSplitEpi`, `comp` and `isEssentialEpi_of_isIso`; neither it nor `TauCeti/CategoryTheory/Injective/Envelope.lean` contains any statement about a functor or an equivalence, and those two files are alone in their directories, so the contract "`Projective/Cover.lean`, `Injective/Envelope.lean` and their abelian extensions supply essentiality, uniqueness and transport" (lines 235–236) is true for essentiality and uniqueness only. (`TauCeti.IsEssentialEpi.exists_iso`, `TauCeti.IsEssentialMono.exists_iso`, `TauCeti.exists_isProjectiveCover_of_finite` and `TauCeti.exists_projectiveCover` do exist as cited.)

The smallest change: drop the two names and the words "abelian extensions" and "transport" from the contract, and make "an equivalence of categories preserves and reflects essential epimorphisms from projectives, and dually essential monomorphisms into injectives" a target of 0.1 in prose, with its hypotheses.

## R03 (P2) — NoncommutativeFlatness §0.10 states no Eilenberg–Watts theorem, so the representability input of 0.3 has no owner

0.3 says "Consume the ordinary Eilenberg–Watts and linear-enrichment suppliers of NoncommutativeFlatness §0.10" and the contract says "Section 0.10 supplies ordinary Morita/Eilenberg–Watts and its linear enrichment". §0.10 on main states two targets: the equivalence `Mod (proj C) ≌ Mod C` with the four-way Morita characterisation (`TauCeti.ModCat.nonempty_modCatProjEquiv`, `TauCeti.ModCat.morita_tfae`) and its ring form (`TauCeti.isMoritaEquivalent_tfae`). Eilenberg–Watts appears there once, inside the proof route of the implication from an equivalence `E` to invertible bimodules; no statement about a colimit-preserving or right-exact functor that is not an equivalence is made, and the linear enrichment stated is that of the Morita characterisation. So "its stated colimit and linearity hypotheses" (line 105) refers to hypotheses that are not stated anywhere, and the step that 3.1 rests on (a left-exact linear functor on a finite category is representable) is derived from a theorem nobody owns.

The smallest change: state the finite theorem as 0.3's own target, "an additive `k`-linear functor `A-mod → B-mod` between finite-dimensional module categories is of the form `V ⊗_A -` for a `(B, A)`-bimodule `V` if and only if it is right exact" (EGNO Proposition 1.8.10, whose proof by free presentations needs nothing from §0.10), and cite NoncommutativeFlatness §0.10 only for the Morita characterisation, in 0.3 and in the contract.

## C01 — In 2.1 the locator "Lemmas 7.6.1–3" does not cover "projective iff injective"

EGNO 7.6.2 is a corollary (an exact module category with finitely many simple classes is finite), Lemma 7.6.3 says only that `P ⋅ m` is injective for `P` projective, and the equivalence of projective and injective is Corollary 7.6.4. Write "Lemma 7.6.1, Lemma 7.6.3 and Corollary 7.6.4".

## C02 — 2.1 asks to prove enough projectives, which the Conventions already assume

The Conventions make every module category finite, hence with enough projectives; EGNO Lemma 7.6.1 has content because its module categories are only locally finite (Definition 7.3.1 says locally finite, while the Conventions say "finite … following" it). Either state this item for a locally finite abelian module category with exact action (and then add Corollary 7.6.2), or replace it by what the argument still gives in the finite case: the epimorphism `P₀ ⋅ m → m` from a projective, for `P₀` the projective cover of the unit.

## C03 — The locator of 0.2, "[EGNO] §6.1", holds only one of its three statements

Exactness of the tensor product in each variable is EGNO Proposition 4.2.1 and "projective ⊗ any object is projective" is Proposition 4.2.12; §6.1 quotes the latter and proves only Proposition 6.1.3 (the dual of a projective is projective, hence projectives are injective). Cite 4.2.1 and 4.2.12 in 0.2 and add §4.2 to the reference entry.

## C04 — "Module generator" in 3.2 is not defined

"Establish the hypotheses … for a module generator in an exact one" can mean the second hypothesis itself (every `n` is a quotient of some `X ⋅ m`), in which case only right exactness of `[m,-]` remains to be established, or the condition of the cited Corollary 7.10.5(ii) (the class of `m` generates the Grothendieck group as a `ℤ₊`-module over that of `C`, i.e. every simple object is a subquotient of some `X ⋅ m`). In an exact module category the two agree (a simple subquotient `S` of `X ⋅ m` has its projective cover as a summand of `P₀ ⋅ (X ⋅ m)`, so every object is a quotient of some `Y ⋅ m`), so no result changes; define the term at its first use and, if the subquotient form is meant, list this equivalence as the thing to prove.

## C05 — Three sentences of the description do not describe this change

"Three new directories pass the repository metadata topic checker … The centre amendment changes only its existing README" describes the companion pull requests: this one adds one folder with `README.md` and `metadata.toml`. "Finite module reconstruction and balanced products additionally use [DSPS]": balanced products are excluded by this roadmap's scope section. The description names ArtinAlgebras and NoncommutativeFlatness as suppliers but not PivotalSpherical §6.5, which the README's contracts list. Text that would be right: "Adds the roadmap FiniteTensorAndExactModuleCategories (README and metadata; no `Suggested.lean`). Suppliers: ArtinAlgebras §§1.3, 2.3, NoncommutativeFlatness §0.10, PivotalSpherical §6.5. DSPS is used for the reconstruction under right exactness and Corollary 2.26."

## N01 — Process and instruction wording

"reuse landed" (line 68) narrates the library's history; several sentences instruct the implementer rather than state mathematics ("Do not identify them…", "this step must not assume…", "Do not use this comparison as a premise…"). A timeless statement of the same content ("right and left modules are compared only through the explicit equivalence of 1.2") reads better. In 0.1 the `*Needs:*` line runs on into further targets ("Then obtain projective covers…"); a reader cannot tell where the needs end.

## N02 — Reference and locator style

[EO] is listed under References and cited nowhere. "[EGNO] §§7.9.4–7.9.7" in 3.1 are numbered statements (Lemma 7.9.4 to Proposition 7.9.7), not sections. A Check separating the internal-Hom convention from its mirror would be useful: for `C` acting on itself, `[m,n] = n ⊗ m*`, not `m* ⊗ n`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1 projective generator by length induction | `Vec`; `A = k[ε]/(ε²)`-mod | `Vec`: `P = k`. `A`-mod: `S = k`, `P = A`; length 2 object `A`: lift `P → S` plus `P → εA` is epi. `End(P) = Aᵒᵖ = A`, dim 2 | holds | none |
| 0.1 supplier ArtinAlgebras §1.3, §2.3 | read on main | §1.3: progenerator `P` gives `Hom(P,-)` onto f.p. right `End P`-modules; §2.3: duality exchanges proj/inj, hulls as duals of covers | as cited | none |
| 0.1 cited Tau Ceti names | six names grepped at the pin | four found; `HasProjectiveCover`, `hasProjectiveCover_obj_iff` absent; no functor statement in `Cover.lean`/`Envelope.lean` | fails | R02 |
| 0.2 tensor exact, projectives preserved, proj = inj | `Rep(ℤ/p)` in char `p`; `Vec` | `k[G] ⊗ X ≅ k[G]^(dim X)` projective; `k[G]* ≅ k[G]`; `k[G]` self-injective. EGNO 4.2.1, 4.2.12, 6.1.3 | holds; locator short | C03 |
| 0.3 representability and direction of Yoneda | `T₂(k)`: simple projective `S`, projective-injective `P` | `Nat(Hom(P,-), Hom(S,-)) ≅ Hom(S,P) = k`; reversed convention gives `Hom(P,S) = 0` | "`W → V`" correct (EGNO 1.8.11, 1.8.12) | none |
| 0.3 adjoints | `F = V ⊗_A -` | right adjoint `Hom_B(V,-)`, finite-dimensional; DSPS Cor. 1.9 | holds | none |
| 0.3 supplier NoncommutativeFlatness §0.10 | read on main | two targets: Morita four-way equivalence, ring form; Eilenberg–Watts only inside a proof route, for equivalences | not a stated supplier | R03 |
| 1.1 exactness in module variable | any `X` | `X ⋅ -` has adjoints `X* ⋅ -`, `*X ⋅ -` (EGNO Ex. 7.3.2, DSPS Lemma 2.14) | holds | none |
| 1.2 presentation `Y⊗A → X⊗A → N → 0` | `C = Vec`, `A = k[ε]/(ε²)`, `N = k` | `A → A → k → 0`, `X = Y = k`, map `ε` | holds (EGNO Ex. 7.8.14) | none |
| 2.1 definition of exact | `Vec` on `A`-mod, `A = k[ε]/(ε²)` and `A = k × k` | first: `k ⋅ k = k` not projective, not exact; second: semisimple, exact, 2 components | definition separates | none |
| 2.1 enough projectives, proj iff inj | finite convention | already assumed finite; EGNO 7.6.1, 7.6.3, Cor. 7.6.4 | true; redundant; locator off | C01, C02 |
| 2.2 module functor with exact source is exact | `k ⊗_A - : A-mod → Vec`, `A = k[ε]/(ε²)` (source not exact) | `Tor₁(k,k) = k ≠ 0`: not exact, so exactness hypothesis is needed; EGNO 7.6.9; adjoints in §7.12 | holds | none |
| 3.1 internal Hom convention | `Vec` on `A`-mod; regular action | `[m,n] = Hom_A(m,n)`; `Hom_k(X, Hom_A(m,n)) = Hom_A(X⊗m, n)`; regular: `[m,n] = n ⊗ m*` | matches EGNO (7.21), (7.25) | N02 Check |
| 3.1 right-exact-in-`C` version | DSPS Remark 2.16 | representability needs `C` finite and action right exact in `C` | as stated | none |
| 3.2 reconstruction | `Vec` on `A`-mod, `A = k[ε]/(ε²)`: `m = A`, `m = k`, `m = 0` | `m = A`: `[A,A] = A`, modules = `A`-mod. `m = k`: `[k,k] = k`, `Vec ≠ A`-mod; (i) fails (`Hom(k,A) → Hom(k,k)` is 0), (ii) fails. `m = 0`: zero category | both hypotheses needed; EGNO 7.10.1 | none |
| 3.2 projective generator case | `m` projective generator | (ii): `n` quotient of `kⁿ ⋅ m`; (i): `X ⋅ m` projective so `Hom_C(X,[m,-])` exact (DSPS Lemma 2.25) | holds | none |
| 3.2 "module generator" | exact `M`, quotient versus subquotient form | equivalent via summand of `P₀ ⋅ X ⋅ m` | holds; term undefined | C04 |
| 3.3 right exact in `C` implies exact in both | DSPS Cor. 2.26; `Vec` on any finite `M` | `X ⋅ m = m^(dim X)`, exact in both; proof via forgetful functor from `Mod-A(C)` | holds, `C` rigid needed and assumed | none |
| Checks 1–4 | `Vec` examples | exact iff semisimple (EGNO Ex. 7.5.4); `k` not projective over `k[ε]/(ε²)`; regular module exact (Ex. 7.5.5); `[0,0] = 0` | all true | none |
| Headlines in Lean | scratch file, `import Mathlib` | 2.1 definition, 2.2 and proj-iff-inj statements elaborate; `sorry` only warning | statable, absent | R01 |

- Source locators checked against the text: 21 (EGNO 15, DSPS 6), all found; three imprecise (C01, C03, N02).
- Library declarations opened at the pin: 6 Tau Ceti names (4 present in `TauCeti/CategoryTheory/Projective/Cover.lean`, `TauCeti/CategoryTheory/Injective/Envelope.lean`, `TauCeti/Algebra/Module/ProjectiveCover/Existence.lean`, `TauCeti/Algebra/Module/ProjectiveCover/ModuleCat.lean`), 2 files (`Monoidal/Action/Exact.lean`, `Monoidal/Mod/InternalHom.lean`), 10 Mathlib carriers.
- Cross-roadmap citations resolved: ArtinAlgebras §1.3, §2.3; NoncommutativeFlatness §0.10; PivotalSpherical §6.5 (all on main; §6.5 also at the two open revisions).
- Dependency check: `depcheck: 46 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line. All three suppliers are on main.
- Automatic checks: one failed (the folder lacks `Suggested.lean`), real, raised as R01. No `Suggested.lean`, so no targeted build, no one-tactic probe and no `#check` comparison were possible; nothing was changed.
- Downstream use: reconstruction `M ≌ RightMod_C([m,m])` (consumer: TensorMoritaAndCentres, "algebra reconstruction"), 7 clauses: finite tensor category → Conventions, Mathlib `RigidCategory`, `MonoidalLinear`, `Simple`; finite module category → Conventions, Mathlib `MonoidalLeftAction`; `[m,n]` → 3.1; algebra `[m,m]` → 3.1; right modules with left action → 1.2, Mathlib `Mod`; module equivalence → 1.1; hypotheses (i), (ii) → 3.2.
- Downstream use: an additive module functor out of an exact module category is exact (consumer: TensorMoritaAndCentres), 4 clauses: exact module category → 2.1; module functor → 1.1, Mathlib `Functor.LeftLinear`; additivity → Mathlib `Functor.Additive`; exactness → Mathlib `PreservesFiniteLimits`, `PreservesFiniteColimits`. Scratch statement elaborates.
- Overlap check: read TensorMoritaAndCentres, BraidedFusionAndModularData, PivotalSpherical (main and its two open revisions), OcneanuRigidity, NoncommutativeFlatness; reconstruction for the canonical algebra of a fusion category is owned by PivotalSpherical §6.5 and the general theorem by this roadmap; TensorMoritaAndCentres consumes it and owns nothing shared; nothing else shared.

Source independence: 11 passages compared with 2 sources, none shared; largest share EGNO, 13 of 19 locators; contents compared with EGNO: independent (Layer 0 draws on its Chapters 1, 4, 6 and two suppliers; Layer 1 joins §§7.1–7.2 with §7.8 ahead of §7.5; §§7.3, 7.4, 7.7, 7.11 have no counterpart; 3.3 is DSPS; the order internal Hom before reconstruction is forced by 3.2's needs).

Research link: The targets are the foundations of finite tensor categories of Etingof–Ostrik (2004) as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) and Douglas–Schommer-Pries–Snyder (arXiv 2014); they are prerequisites of categorical Morita equivalence and the centre (EGNO §7.12–7.13). Rests on the README's references and the texts read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- The description states that no Lean was run and that drafting and the author-side review were assisted by an AI system; the folder has no `Suggested.lean` (R01).
- EGNO was read in the authors' final version on an author's page, which carries the publisher's notice restricting redistribution; only locators are used in the README.
