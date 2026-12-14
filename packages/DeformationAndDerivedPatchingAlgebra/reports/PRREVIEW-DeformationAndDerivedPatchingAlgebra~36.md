# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at 3c1951c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `6dc83a9`. All 18 arrive by the merge of `main`: they are §1.17 (power-invariance of local and complete semilocal rings, with the coefficient field in characteristic `p`), its consumer sentence, its Tau Ceti contract and its reference, and they are identical to the text on `main`; the pull request's own change of this folder is as the previous review read it. §1.17 was nevertheless checked against Hamann's paper, the pinned libraries and its consumer, and is correct. The folder is accepted with no finding; one small correction (two counts of the description that the merge of `main` made stale) and one carried format note, neither blocking. Nothing is left for the human reviewers.

## C01 — The description counts eight Lean files and three corrected declaration names; after the merge of `main` the head shows seven and, in this folder, one

A reader who checks the description against the diff finds a file and two sentences that are no longer part of the change.

"README files (24) and eight Lean files" and "The eight files build": the diff against `main` now has 24 `README.md` files and seven `Suggested.lean` files (ArithmeticKTheoryPartII, CompletedCohomologyAndLocalGlobalCompatibility, EllipticCurveModularityPartII, EllipticCurveModularityTotallyReal, GL2ModularityLifting, IntegralIwasawaTheory, NoncommutativeAndEquivariantIwasawa). `ModpRepresentationsOfGL2OverLocalFields/Suggested.lean`, which the same paragraph names for `continuous_subtypeVal`, no longer differs from `main`. Say "seven Lean files", "The seven files build", and name only `NoncommutativeAndEquivariantIwasawa/Suggested.lean` for that rename.

"three because they named a declaration that neither pinned library has": the two sentences of this folder that named the regular-local global dimension theorem now read `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` on `main` as well, so the diff of this folder corrects one such sentence (the finite-length quotient, `Ideal.isFiniteLength_quotient_of_isMaximal_radical`). If no other folder supplies the other two, the counts are "one" and, for the total, "Fourteen existing sentences".

## N01 — Untouched text: §2.5's source line (line 433) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They stand in the supplier contracts, after §2.5; "below" would be accurate.

## Previous findings

- The previous review, of `6dc83a9`, had no finding (no R01) and no small correction.
- N01 ("contracts above") — not repaired, untouched text: N01 above.

## Verified sound

The diff since `6dc83a9` adds §1.17 and changes no other statement. The folder's `Suggested.lean` is unchanged and §1.17 has no Lean statement (it is not a headline).

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §1.17, first paragraph: `A[[X_1..X_n]]≅S[[Y_1..Y_n]]` implies `A≅S`, `A` local or complete Noetherian semilocal | `A=k`, `n=1`; `A=k[[Z]]`, `S=k`, unequal variable counts; induction step `A′=A[[X_1..X_(n−1)]]` | `k[[X]]≅S[[Y]]`: `S≅W/(Y)`, a DVR modulo a uniformiser, `=k` | `k[[Z]][[X]]≅k[[Y_1,Y_2]]` with `dim k[[Z]]=1≠0=dim k`; `A′` local with maximal ideal `(𝔪,X_i)` | holds; Hamann Theorems 4, 5, 8, pp. 155, 156, 158; the first Check is the right negative control |
| §1.17, second paragraph: `{x : x^q=x}` is the unique coefficient field | `A=F_4[[U]]`; `A=F_2[[U]]/(U²)`; `x∈𝔪` with `x^q=x` | `F_4[[U]]`: constants `F_4`, 4 solutions; `F_2[U]/(U²)`: `x²=x` gives `{0,1}` (`U²=0≠U`, `(1+U)²=1≠1+U`) | `x(1−x^(q−1))=0`, `1−x^(q−1)` unit, `x=0`; `(x−y)^q=x^q−y^q` for `q` a power of `p`, also `p=2` | holds; one solution per residue class, `q` in all |
| §1.17, untwisting: `σ_α⁻¹∘φ` is `k`-linear when `J` has generators over `F_p` | `k=F_4`, `S=k[[U]]`, `φ` = Frobenius on coefficients; `J=(U_1U_2)` of the consumer | `φ∘ι_A=ι_S∘α` with `α=Frob`; `σ_α⁻¹∘φ∘ι_A=ι_S∘α⁻¹∘α=ι_S` | second Check: `σ_Frob⁻¹∘σ_Frob=id`; `σ_α(U_1U_2)=U_1U_2`, so `σ_α` descends to `S` | holds; without `F_p`-generators `σ_α(J)≠J` in general, and the hypothesis is stated |

Rows for all other statements stand as in the previous review, of `6dc83a9`.

§1.17's `*Needs:*` line cites Tau Ceti and Mathlib only, no other roadmap, so there is no table of supplier citations this round; those of the earlier reviews stand.

- Source locators checked against the text: 3 (Hamann, *On power-invariance*, Theorem 4 at line 101 of its text, printed p. 155; Theorem 5 at line 157, p. 156; Theorem 8 at line 235, p. 158; the journal's open copy). Theorem 5's proof splits a complete semilocal ring into complete local factors, which is the Noetherian case the README states. None of the 15 seeded targets lies in the changed passage; the README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.residueFieldSection` and `TauCeti.eq_residueFieldSection` (`TauCeti/RingTheory/LocalRing/CoefficientField.lean`: `[CommRing k] [IsLocalRing R] [Algebra k R] [IsAdicComplete (maximalIdeal R) R]`, formally smooth residue field for the section, moreover formally unramified for uniqueness, as the contract sentence says); `Algebra.FormallyEtale.of_isSeparable` (`Mathlib/RingTheory/Etale/Field.lean`, `[Algebra.IsSeparable K L]`).
- Cross-roadmap citations resolved: 1, the consumer sentence. LocalGaloisDeformationRingsPartII is on `main` (identical at this head), its §6.3 states `R/ϖ≅𝔽[[U_1,…,U_(f+4+m)]]/(U_1U_2,…,U_(2m−1)U_(2m))`, relations over `𝔽_p`, and its Dependencies and supplier contract cite §1.17 for exactly this.
- Record against `main`: §1.17 is the next id after §1.16 at the end of Layer 1, before `### Examples`; the folder at this head differs from `main` by §§4.8, 4.9, one consumer sentence, one corrected contract sentence and two references (32 insertions, 2 deletions); 9 layers kept, 0 headings removed, no Lean declaration changed.
- Duplication: no pinned library file and no other roadmap states power-invariance; LocalGaloisDeformationRingsPartII and HilbertModularVarietiesAndShimuraCurvesPartII cite it, the former from §1.17.
- Open pull requests: no id dropped or defined only by a revision; #3027 and #5417 merge cleanly; the pull request that conflicted in this README at `6dc83a9` is now on `main` and merged into this head. The double addition of SmoothRepresentationsOfLocalGroups §SR.5.4 belongs to that folder's review.
- Dependency check: `depcheck: 24 roadmaps, 104 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed on this head. Elaboration of `Suggested.lean` exits with 18 `sorry` warnings and nothing else.
- Files changed outside the folder since `6dc83a9` are those of the merge of `main`; against `main` the pull request changes only the 24 roadmap folders it names as its own.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, HilbertModularVarietiesAndShimuraCurvesPartII; nothing shared (HilbertModularVarietiesAndShimuraCurvesPartII cites Hamann's theorem, it does not state it).

Source independence: 3 passages compared with 1 source (Hamann 1975), changed passages only, none shared (the README states the three theorems in one sentence of its own and adds the remark on abstract isomorphisms and the induction); arrangement not compared, as no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
