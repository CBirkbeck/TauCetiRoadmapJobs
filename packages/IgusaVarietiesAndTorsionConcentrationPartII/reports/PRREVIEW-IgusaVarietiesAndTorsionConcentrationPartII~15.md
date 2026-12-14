# Review of IgusaVarietiesAndTorsionConcentrationPartII (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 59 lines changed since `a3c0f35`: accepted, with no finding. The change is the merge of `main`, which brings the generated `STATUS.md` and `PROGRESS.md` of this folder; `README.md` and `Suggested.lean` are unchanged, and the folder's two generated files equal those on `main`. Two small corrections and two format notes remain, all about text this change does not touch and none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Three supplier gaps that the roadmap has on `main` stay declared

The README still asks its suppliers for three statements instead of citing sections that state them: base change and Galois representations for division-algebra unitary groups (AutomorphicGaloisRepresentationsPartII, Layer AG2.2), the discrete local comparison (Layer AG2.7), and parts (b) and (c) of the stable trace identity for `Res_{F⁺/ℚ}U(V) × T` (EndoscopicTransferAndUnitaryTraceComparison §§8.21, 6.25). All three are on `main` already and this pull request does not introduce them, so they do not block. The repair, here or in a later pull request, is the same as for a new gap: state each as a new section at the end of the supplier's layer and cite it, or state it in this roadmap if it is special to it.

## C02 — Untouched text: the pinned Tau Ceti proves both statements of §8.8, which `Suggested.lean` still states with `sorry`

A reader of §8.8 and of `Suggested.lean` takes the two existence theorems for auxiliary primes as open, while the library at the pin has them. `MonoidHom.IsCompletelySplitStronglyGenericPrime.infinite_setOf_isCompletelySplitStronglyGenericPrime` (`TauCeti/NumberTheory/GaloisRepresentation/Genericity/DecomposedGeneric.lean`) is §8.8(a), and `MonoidHom.IsStronglyGenericPrime.infinite_setOf_isStronglyGenericPrime_degree_one` (`TauCeti/NumberTheory/GaloisRepresentation/Genericity/StrongGenericPrimes.lean`) is §8.8(b), on the predicates `MonoidHom.IsStronglyGenericPrime` and `MonoidHom.IsCompletelySplitStronglyGenericPrime`, which say what `IsStrongGenericAt` and `IsCompletelySplitStrongGenericPrime` say (a prime as a `HeightOneSpectrum`, the residue cardinality as `absNorm`, and one chosen Frobenius with a lemma that every lift gives the same condition). The generated status file that this merge brings says the same.

§8.8 is the roadmap's own item and keeps its statement. The smallest change is a line under it, `*In Tau Ceti:*` with the two declarations and the two predicates, and the removal of the two `sorry` restatements from `Suggested.lean`, whose docstring then says that the statable headlines are proved at the pin. The pins have not moved since the previous review, so this does not block and can go in a separate pull request.

## N01 — Untouched text: locators give line numbers of a text extraction

Many locators of the README (52 of them) carry line numbers of a text extraction that a reader of the published papers cannot resolve, for example "CS17 lines 4422–4434" in §8.8. Each already has its theorem or printed page beside it, so the line numbers can simply be dropped, in a separate pull request.

## N02 — Untouched text: the same supplier layer is cited in two forms

The *Needs:* line of §11.4 (line 524) writes "AlgebraicModularFormsAndSerreWeights Layer 5, §5.10", while the route above it (line 522), the Layer 11 dependencies (line 633) and the supplier contract (line 799) keep "R15.5, §5.10". Both resolve; one form throughout would spare a reader the lookup.

## Previous findings

The previous report (at `a3c0f35`) had no finding; its remarks at this head:

- C01 — not repaired: three `gap:` slugs remain (5, 8 and 5 occurrences); on `main` already, written again as C01.
- N01 — not repaired: untouched text, written again as N01.
- N02 — not repaired: lines 522, 633 and 799 keep "R15.5, §5.10", line 524 "Layer 5, §5.10"; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §8.8(b) `infinite_setOf_isStrongGenericAt_degree_one`, which the changed status text cites as proved | `n = 1`; `n = 2`, `k = 𝔽₂`; the pinned theorem | `n = 1`: no pair `i ≠ j`, predicate is "unramified, `v ∤ ℓ`". `ℓ = 2`: `q_v ≡ 1`, order-3 element has ratio `ω ∉ {1}`. Pin: `absNorm v` = `#(𝓞 F/v)` | nonvacuous; same statement as the pinned theorem (C02) |
| §8.8(a) `infinite_setOf_isCompletelySplitStrongGenericPrime` | pinned predicate against the roadmap's | both: `p` prime, `ncard primesOver = finrank ℚ F`, strong genericity at every prime containing `p`; maximal = height one in `𝓞 F` | same statement as the pinned theorem (C02) |
| §8.5(1) `ι(T_{i,v}) = T_{n,v}⁻¹T_{n−i,v}`, which the changed status text cites | `i = 0`; `i = n`; `n = 1` | `i = 0`: `1 ↦ T_n⁻¹T_n = 1`. `i = n`: `T_n ↦ T_n⁻¹T_0 = T_n⁻¹` = class of `ϖ⁻¹`. `n = 1`: `[ϖ] ↦ [ϖ⁻¹]` | consistent; the status text states the same formula |

The rows for statements the change does not touch stand as in the previous review, of `a3c0f35`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| generated status text (no README section changed) | AutomorphicGaloisRepresentationsPartII AG2.7 | yes: «Layer AG2.7: Residual representations, Hecke ideals and arithmetic exports» | yes | named only as what §8.5(3) waits on |
| §11.5 (unchanged; the description's bullet on this folder) | EndoscopicTransferAndUnitaryTraceComparison §6.30 | yes: «6.30 Extensions of the CM quadratic character with minimal ramification» | yes | as in the previous review |

- Change read: 59 lines in `STATUS.md` and `PROGRESS.md`, both generated and equal to `main`'s; `README.md` and `Suggested.lean` identical to `a3c0f35`; pins unchanged.
- Record against the merge base: 36 changed README lines, 0 headings removed or added, 4 layers kept, 0 Lean declarations changed.
- Library declarations opened at the pin: 5 (`MonoidHom.IsStronglyGenericPrime`, `MonoidHom.IsStronglyGenericAt`, `MonoidHom.IsCompletelySplitStronglyGenericPrime` and the two theorems of C02, in `TauCeti/NumberTheory/GaloisRepresentation/Genericity/`).
- Seeded sample: none of the 15 targets lies in a changed passage; no source locator was added or changed, so none was re-opened.
- Dependency check: `depcheck: 24 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note about the bare `import Mathlib`, not a remark). Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 89, 104) and nothing else.
- Changes outside the folder against `main`: 59 files, all in the 51 roadmap folders the pull request names as its own.
- Description against the head: the bullet on this folder (§6.30 cited in §11.5 and Scope, AG2.3 kept, only #4629 conflicting, with a stated order), the sentence on `gap:unitary-torus-igusa-trace` gaining one sentence, and "51 README files and eight Lean files" agree with this head.

Overlap check: read IgusaVarietiesAndTorsionConcentration, EndoscopicTransferAndUnitaryTraceComparison, AutomorphicGaloisRepresentationsPartII; nothing shared anew. No open pull request drops an id this README cites; #4629 conflicts with this README and the description orders the two; #5417 merges cleanly. The two ids that this pull request and another both add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7 with #3027, SmoothRepresentationsOfLocalGroups §SR.5.4 with #5277) are not cited by this README, and the description already says which is renumbered.

Source independence: changed passages only; the 59 changed lines are generated status text with no source wording, so 0 passages needed comparing with the sources; largest share of locators CS17, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 8–11 prove Caraiani–Scholze 2017, Theorems 1.1 and 6.3.1, on the generic part of the cohomology of compact unitary Shimura varieties; §11.9 is the genericity input of Liu–Tian–Xiao–Zhang–Zhu 2022 for Rankin–Selberg motives. Rests on the README's references and on CS17 as read.

## Not verifiable

- The proof of [Shin-BCU] Proposition 1.4, cited by part (c) of gap:unitary-torus-igusa-trace: not opened; part (c) is unchanged.
- The head of #4629 was not opened; that it conflicts with this README, and that #5417 does not, rests on the computed list of open pull requests that change this folder.
- The description's counts over the whole pull request (149 declarations, 106 units, 27 suppliers): they concern other folders and were not checked here.
- The generated status text names Hecke-ring declarations (the inversion formula for `T^{(j)}`) that are not at the Tau Ceti revision this branch pins; the file is keyed to a later library revision and was not checked against it.
- The pull request's branch has moved past `bdfdddf` since this head was taken (its description now counts nine Lean files); the later commits were not reviewed here.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder lists the pull request's own other roadmap folders (53 files); the diff against `main` shows no file outside the 51 folders the pull request names.

## Source issues

- **Misprint** in CS17 at Theorem 5.5.7, p. 747: the source says base change away from `p` is applied to the `S`-unramified Igusa class; it should be base change away from `S`, as the proof uses; affects nothing.

## For the human reviewers

- none
