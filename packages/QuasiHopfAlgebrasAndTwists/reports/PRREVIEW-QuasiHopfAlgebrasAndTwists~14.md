# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 1bdeb1c)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 64 lines changed since `14e5a67`, all in 1.2. The new proof route for one-sided rigidity and for bijectivity of `S` is correct and matches [EGNO] at every locator it gives, but two sentences need changing: the uniqueness of the positive character of a transitive ℤ₊-ring is listed as still to be implemented although the pinned Tau Ceti proves it, and the structure constants of `Gr(C)` are called positive where they are only nonnegative. There are three small corrections and one format note, none blocking; the questions left for a human are those of the previous review plus the language of the new block.

## R01 (P2) — 1.2 lists the positive-character theory of ℤ₊-rings as work still to be done, but the pinned Tau Ceti already proves it

The closing paragraph of the new block (lines 166–168) names the "章3 positive-matrix／positive-character suppliers" among the things that "仍是本節需要的實作目標", and no supplier or declaration is cited for them anywhere in the section. An implementer reads this as an instruction to prove [EGNO] Proposition 3.3.6(3) and 3.3.13(1) again inside this roadmap.

The pin has them, in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`: for a ring with a finite ℤ-basis `b`, `Module.Basis.ringHom_eq_of_nonneg` says two characters to `ℝ` that are nonnegative on `b` agree, under the one-sided transitivity hypothesis `∀ j l, 0 < ∑ i, b.repr (b j * b i) l` (which is the `X·Y₁` half of [EGNO] Definition 3.3.1); `Module.Basis.exists_ringHom_apply_pos` and `Module.Basis.existsUnique_ringHom_nonneg` give existence and uniqueness when the structure constants are nonnegative. Preservation of dimensions by the dualization map is then one application: `FPdim ∘ [D]` is a character of `Gr(C)` that is nonnegative on the simple classes (a character of the opposite ring is a character of the ring, the target being commutative), so it equals `FPdim`.

The smallest change: in the needs of 1.2, cite these three declarations for the Chapter 3 input, and keep as targets of this section only what the pin lacks: the simple-class basis of `Gr(C)` for a finite ring category with left duals, its nonnegative structure constants, and transitivity ([EGNO] Lemma 4.5.1 and Proposition 4.5.4).

## R02 (P2) — The structure constants of `Gr(C)` are nonnegative, not positive

Lines 126–127 say that Lemma 4.5.1 proves "Gr(C) 的正整數 structure constants 與 associativity". In `Vec_(C₂)` with simple objects `1` and `g`, `g⊗g ≅ 1`, so the coefficient of `g` in `g·g` is `0`: the constants are not positive. Positivity is what transitivity adds, and only for a sum over the basis, so an implementer who takes the sentence literally states a hypothesis no fusion ring satisfies. The same word recurs at line 170 ("only-left-dual positive Gr(C)").

[EGNO] Lemma 4.5.1 (p. 72) proves associativity only; the constants are the Jordan–Hölder multiplicities of (4.7), nonnegative by definition, and the pinned hypothesis is `0 ≤ b.repr (b i * b j) l`. Write "非負整數" (nonnegative integer) at line 126 and drop "positive" at line 170, or say "ℤ₊-ring" as the first paragraph of the block already does.

## C01 — The paragraph labelled `*Source／Needs:*` reports on the reading of the source instead of listing what the section needs

Lines 163–174 say which copy of [EGNO] was read, that an errata list of a given date was consulted, that "本輪未重新核原 PDF download/hash", and that "source選段 qualification 不代表新增 native proofs 已完成"; line 152 calls the argument "本節明列的人類接合". None of this is mathematics and all of it describes one moment of the work, so a reader a year from now cannot tell what still holds. The same paragraph is followed by a second `*Needs:*` line (176), so the section has two.

Would one needs line do: 0.2, 1.1, FiniteTensorAndExactModuleCategories §0.1, the three pinned declarations of R01, and the [EGNO] locators already given (Propositions 2.10.8, 4.2.9, 4.2.10, 4.5.4, Lemmas 4.2.11, 4.5.1, Exercise 2.10.7(b), Definition 4.2.3)? The page reference "PDF84–85" at line 118 is a position in one file; the printed pages 67–68 beside it are enough.

## C02 — Two different routes to bijectivity of `S` now stand in 1.2

The older sentence (lines 109–110) says to "use the right-dual module identities to prove antipode bijectivity"; the new block (lines 146–151) proves it from the kernel of `S` acting by zero on every left dual and the regular module being a left dual, and says it does not use a right-dual formula for `S⁻¹`. The second is the argument that is spelled out and I checked it (for `H = k[C₂]`: the regular module is the dual of itself, so `S(h) = 0` gives `h·1 = h = 0`). Reword the older sentence so that it names the same route, or say that both are meant.

## C03 — Untouched text: NonsymmetricTannakaReconstruction is named as a supplier (2.2, 2.3 and the supplier contracts) but is not on `main`

Unchanged since the earlier reviews and already in the README on `main`: the citations of NonsymmetricTannakaReconstruction §4.2 resolve only at the head of an open pull request; the description lists it as a dependency. The change does not touch these sentences and nothing is asked here.

## N01 — The new block of 1.2 is written in Chinese inside an English README, with words the README does not define

Lines 117–174 are in Chinese with English terms; the rest of the README is in English, so most readers cannot follow the section's proof route. "exporter", "adapter" and "native proof" are not standard terms and are not defined. Section numbers are glued to their nouns ("Proposition4.2.10", "Lemma4.5.1"). Would the block be rewritten in English prose, with those words replaced by what is meant (a target of this section, a comparison lemma, a proof in the library)?

## Previous findings

- none: the previous report (at `14e5a67`) was an acceptance with no finding (no R01). Its small correction at this head:
- C01 (previous) — untouched; carried as C03.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2: a finite ring category with simple unit and left duals has right duals | `Vec_G`; `Vec_M`, `M={1,e}`, `e²=e` (negative control) | `Vec_G`: `δ_g* = δ_(g⁻¹)`, all FPdim 1, `D` permutes simples. `Vec_M`: `δ_e⊗Y ≅ 1` has no solution, no left dual | holds; left duals needed |
| 1.2: two-sided transitivity from left duals only | `Vec_(C₂)`, `X=g`, `Z=1`; general `X`, `Z` | `Y₁=g`: `g·g=1∋Z`; `coev≠0` puts `1` in `X⊗X*`, `ev≠0` puts `1` in `X*⊗X` | holds, as [EGNO] 4.5.4 |
| 1.2: "正整數 structure constants" of `Gr(C)` | `Vec_(C₂)` | coefficient of `g` in `g·g` is 0 | false as written: R02 |
| 1.2: `[D]` preserves FPdim by uniqueness of the nonnegative character | pinned `Module.Basis.ringHom_eq_of_nonneg`; `Vec_(C₂)` | hypothesis used: one-sided transitivity only; both characters send `1, g` to `1, 1` | holds; already at the pin: R01 |
| 1.2: `ker S = 0` from the regular module being a left dual | `k[C₂]`, `S(g)=g⁻¹`; `h∈ker S` general | `(hf)(v)=f(S(h)v)=0`; transport to `H`: `h·1=h=0`; `k[C₂]`: `S` is the identity matrix | holds |
| 1.2: descent of `det S ≠ 0` from the algebraic closure | `ℚ[C₃]` | `S` swaps `g, g²`: `det = −1` over `ℚ` and over its closure | holds |

Rows for the untouched statements stand as in the previous review, of `14e5a67`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FiniteTensorAndExactModuleCategories §0.1 | on main | yes: projective generator, finite-dimensional algebra model through `Hom(P,-)`, projective covers and their uniqueness | citation unchanged by the diff |

- Source locators checked against the text: 12, all in [EGNO] (author's final version): Exercise 2.10.7(b), Proposition 2.10.8, Definition 3.3.1, Propositions 3.3.6(3) and 3.3.13(1), Proposition 4.2.1, Definition 4.2.3, Propositions 4.2.9 and 4.2.10 and Lemma 4.2.11 (printed pp. 67–68), Lemma 4.5.1, Proposition 4.5.4, Remark 5.13.3; all agree (egno lines 2520–2540, 3001–3031, 3121–3133, 3614–3721, 3901–3927, 5853).
- Library declarations opened: `Module.Basis.ringHom_eq_of_nonneg`, `Module.Basis.exists_ringHom_apply_pos`, `Module.Basis.existsUnique_ringHom_nonneg` (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`); `TauCeti.SplitK0.frobeniusPerronChar` (`TauCeti/CategoryTheory/Semisimple/FrobeniusPerron.lean`), which is for fusion categories only and is not what 1.2 needs.
- Cross-roadmap citations resolved: FiniteTensorAndExactModuleCategories §0.1 on main; its §0.5 read for ownership (finite tensor categories, after rigidity; no second owner of the one-sided statement found on main or at the open heads).
- Record: no layer, heading or `Suggested.lean` declaration removed; `Suggested.lean` unchanged; nothing changed outside the folder.
- Automatic checks: all passed (a note on `import Mathlib`, not a remark). Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 73 and 82).
- Pull request text: title and description read against the head; the description states this round's change (the one-sided rigidity source and the `ker S = 0` route) and that only `README.md` changes; no sentence contradicted.
- Overlap facts: one other open pull request touches this roadmap (the core-roadmap marking) and merges cleanly; no cited id dropped, none defined only by an open revision.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles owns the untwisted finite-group simples and rank bound; 4.3–4.4 here own the twisted family, whose `α=1` case is that one.

Source independence: changed passages only; 6 passages compared with 1 source ([EGNO] §§2.10, 3.3, 4.2, 4.5, 5.13), none shared (the block outlines the proof of Proposition 4.2.10 in its own words and adds the `ker S` argument, which the source does not give); largest share [Kassel], about 20 of 55 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Drinfeld's quasi-Hopf algebras and gauge twists (Etingof–Gelaki–Nikshych–Ostrik 2015; Kassel 1995); the twisted double of Dijkgraaf–Pasquier–Roche 1990 with its modular data as in Coste–Gannon–Ruelle 2000 and the congruence property of Dong–Lin–Ng 2015; consumed by finite quasi-Hopf reconstruction. Rests on the README's sources and the three texts read.

## Not verifiable

- The errata list of [EGNO] that line 164 mentions: not read; the statements of the book itself were read.
- [Kassel] Proposition XV.3.2 to Theorem XV.3.9 (pp. 373–376), Exercises XV.6.1 and XV.6.4, equations (5.3)–(5.7) (p. 380): the book is behind the publisher's paywall.
- [DLN] printed pp. 2124 and 2128: only arXiv:1201.6644v7 was read.
- The description's statement that the hosted build passed: not opened; the local elaboration passes.

## Source issues

- **Misprint** in egno at the proof of Proposition 4.2.8, printed p. 67: the source says exactness of tensoring in a multiring category follows from Proposition 4.2.1, which is stated for multitensor categories; it should be the biexactness required in Definition 4.2.3; affects nothing.

## For the human reviewers

- Scope: `README.md` lines 117–174 (the new block of 1.2) are written in Chinese; the rest of the README is in English. Whether a roadmap may carry text in another language is yours to decide.
- Not tested: [Kassel] Chapter XV has the largest share of the locators (about 20 of 55) and could not be read; its numbers, pages and wording were not compared.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request (the description lists it as a dependency). Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound `|G|≤k^(2^(k−1))`, here for all `α`, there for `α=1`. Which one keeps it after both merge is yours to decide.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans. Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 describes a bounded family with a rank filter and disclaims a runtime claim. Whether this is mathematical background or a computational procedure is yours to judge.
