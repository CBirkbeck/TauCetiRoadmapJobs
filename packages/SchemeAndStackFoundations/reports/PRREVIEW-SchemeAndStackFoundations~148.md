# Review of SchemeAndStackFoundations (pull request #6668 at 8768789)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 81 changed lines since `05dde72`. I checked the new §4.12a, the added sentence in §4.12, and the added lines in Downstream consumers and Scope and ownership. Parts (i) and (ii) of §4.12a match Stacks Lemma 38.31.1 (081R) and Theorem 38.30.7 (0815) hypothesis by hypothesis. The deduction of §4.12's integral proper case, the comparison with §4.11's strict transform, the proof route and all five Checks hold, and I verified each one by computation. There is no finding. There are two small corrections (one about untouched text in §4.12), one format note and one question for the author, none blocking. Nothing is left for the human reviewers to decide.

## C01 — The route for (i) uses three properties of strict transforms and an embedding lemma that §4.12a neither states nor gives locators for

An implementer who follows the route has to find these facts in Stacks. §4.12a defines the strict transform of a module itself, and neither §4.11 nor StableReduction Layer 4 states them for that object. The route relies on them in two places. The step "along a further blow-up the strict transform of a piece that is already flat is its base change" (line 7831) needs two facts: the strict transform along a composite blow-up is the strict transform of the strict transform (Stacks, Lemma 31.34.6 (080I)), and a strict transform that is flat over the points of the centre equals the pullback (Lemma 31.34.3 (080F)). The passage from the pushforward of `O_W` to `W` itself needs strict transforms to commute with affine pushforward (Lemma 31.34.4 (080G)). The embedding of each affine `W` into `𝔸^n_S` (line 7826) is Morphisms, Lemma 29.40.2 (04II), stated there for quasi-affine `W`. The domination by the blow-up of the product ideal is already in Tau Ceti as `Scheme.IdealSheafData.blowupMulFst` (`TauCeti/AlgebraicGeometry/Blowup/Product.lean`). A one-sentence fix would list the first three as properties of *blowupStrictTransformModule*, with their tags, and add the tag 04II at the embedding.

## C02 — Untouched text: §4.12, line 7767, states the module version of `flattening_by_blowup` without asking that `F` be flat over `U`, and the new text reads it with that hypothesis

The new sentence at line 7780 and the last sentence of §4.12a's comparison paragraph (line 7822) call §4.12's module version a case of (ii). (ii) requires `F_U` flat and of finite presentation. Read literally, the clause "the module version for finite-type quasi-coherent `F`" keeps only the hypothesis that `f` is flat over `U`, and that version is false. Take `X = S = 𝔸²_k`, `f` the identity, `U = S` and `F = O/(x)`. The only `U`-admissible blow-up is the identity, and the strict transform `F` is not flat. Adding "flat over `U`" after `F` in §4.12 would make both new sentences exact. This repair belongs to §4.12's own statement and does not block this change.

## N01 — The new lines write §4.11's and §4.12's proposed names in code font

`strictTransformModule`, `strictTransform` and `strictTransform_eq_blowup` (lines 7803–7804) and `flattening_by_blowup` (lines 7780 and 7816) are in code font, which marks a declaration of `Suggested.lean`, but `Suggested.lean` declares none of them. This copies the usage of untouched §§4.11–4.12. §4.12a's own proposed names are in italics, and italics here too would tell the reader they are proposals.

## Questions for the author

- The route for (ii) is only the citation of Stacks 0815. That proof uses étale-local dévissage (Lemma 38.3.2 (057S)), the étale-local reduction (Lemma 38.30.6 (0814)), Lemma 38.10.1 (05I3) and Lemma 38.11.1 (081N). I found no roadmap on main or at an open head that states them. AdicSpacesPartIII R2.7 states the formal analogues, but it consumes this roadmap, so it cannot supply them. Is (ii) meant to be proved inside §4.12a from Stacks Chapter 38, and if so should its needs line say so? §4.12 on main is in the same position. What stopped me: this is a choice of plan, not a checkable error.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §4.12a `U`-admissible blow-up | `U = S`; `U = ∅`, `J = 0`; `S = 𝔸¹`, `J = (t)`, `U = 𝔾_m` | `V(J) = ∅` forces `J = O_S`, `b = id`; `Bl_0 S = ∅`; blow-up of an invertible ideal is `id`. Matches Stacks 080K | holds |
| §4.12a strict transform, scheme-theoretic closure | `S = 𝔸¹`, `J = (t)`, `F = k[t]/(t)` and `F = k[t]` | `t`-power torsion `F`, strict transform `0`; torsion `0`, strict transform `k[t]`. `pr⁻¹E` locally principal, so the open is retrocompact (Stacks 080C) | holds |
| §4.12a agrees with §4.11 when `S ∖ V(J)` dense | `J = (x,y)` on `𝔸²`; `J = 0` on `𝔸²` | `b` proper (finite type, 02NS), `S'∖E` dense (`E` Cartier), so a §4.11 witness; `J = 0` gives an empty open, correctly excluded | holds |
| (i) `flattening_by_admissibleBlowup` | Stacks 081R; `U = S`; `U = ∅` | Same hypotheses and conclusion; `U = S` gives flat + lfp + qcqs ⇒ fp; `U = ∅`, `J = 0` gives an empty strict transform | holds |
| (ii) `flattening_by_admissibleBlowup_module` | Stacks 0815 (1)–(5); `F = O/(x)` on `𝔸²`, `U = S` | Same five hypotheses and conclusion. Negative control: `F_U` not flat gives identity only, `F` not flat, so the hypothesis is needed | holds |
| deduction of §4.12 | `S = 𝔸²`, `U = 𝔸²∖0`, `X = Bl_0𝔸²` | `J ≠ 0`, `S'` integral (02ND); both strict transforms equal `Δ`; `g ≠ 0`, `g^n s = 0`, `B` flat over domain gives `s = 0` | holds |
| route: embedding of `W` | `W` affine, so quasi-affine | 04II gives the immersion; `V = ∪ Spec O(V_j)[x,1/x_j]` quasi-compact; `V → S` fp since `S` is qs | holds |
| route: product centre | `J = ∏ J_W` | `V(J) = ∪ V(J_W)` misses `U`; `Bl_J → Bl_{J_W}` (080A, `blowupMulFst`); flatness kept (080I, 080F); fp from qcqs `f` | holds (C01) |
| route: generic-flatness remark | Stacks 052A; Noetherian versus general integral `S` | dense `U` with `X_U → U` flat and fp; quasi-compact only when `S` is Noetherian, as the text says | holds |
| Check 1, the node | `xy = 0`, `I = (x,y)` | chart `k[x,t]/(x²t)` modulo `x`-torsion is `k[x]`, overlap empty, so `S' = 𝔸¹ ⊔ 𝔸¹`; `X ×_S X = Δ ⊔ 2 points`; strict transform `Δ` flat | holds |
| Check 2, `Bl_0𝔸² ∖ {p}` | fibre over `0` | fibre `ℙ¹ ∖ p`, not proper; strict transform is the graph `Γ ≅ X`, and `Γ → S'` is an open immersion, so flat | holds |
| Check 3, total transform | `Bl ×_{𝔸²} Bl` | components `Δ` and `E × E`, both of dimension 2; `E × E` lies over `E`, does not dominate, so not flat | holds |
| Check 4, `U = S` | `V(J) = ∅` | only `id`; flat + lfp + qcqs ⇒ fp | holds |
| Check 5, `k[t]/(t)` | `S = X = 𝔸¹`, `U = 𝔾_m` | `F_U = 0`; `Bl_{(t)} = id`; strict transform `0`, flat; `F` is torsion, not flat | holds |
| §4.12 new sentence (line 7780) | literal versus intended module clause | intended reading is (ii)'s special case; literal reading fails on `F = O/(x)`, `U = S` | holds under intended reading (C02) |
| Downstream consumers lines | CrystallineCohomologyPartII §1.5, AdicCoefficientsAndComparisonsPartII §0.6 at this head | §1.5 cites §4.12a (i) over a reduced affine Noetherian `Y`; §0.6 takes both parts "as stated" | true |
| Scope and owned-here lines | grep of all roadmaps for 081R/0815/Raynaud–Gruson | AdicPartII §0.6 now cites §4.12a; AdicSpacesPartIII R2.7 assigns the scheme case to this Layer 4; no other owner | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.12a (definition) | StableReduction Layer 4: blow-up of a quasi-coherent ideal of finite type | yes, §4.1 on main | yes: Tau Ceti `IdealSheafData.blowup`, `isProper_blowupToBase` for locally finitely generated ideals | |
| §4.12a *Needs* | StableReduction Layer 4: strict transforms along blow-ups | yes, layer intro and §4.1 on main | yes for schemes (Tau Ceti `ker_blowupBaseChangeHom`); the module version is defined in §4.12a | route facts: C01 |
| §4.12a *Needs* | §4.11 `strictTransform_eq_blowup` (in this roadmap) | yes, line 7704 | yes, same hypotheses (finite-type centre, dense complement) | |
| §4.12 (statement and untouched *Needs*; the added sentence points it to §4.12a) | StableReduction Layers 2, 4: the blow-up of `U`-admissible blow-ups, projective morphisms | yes, on main: §2.5 (projective morphisms, relative `Proj`) and §4.1 (blow-ups as projective morphisms) | yes: §4.1 gives the blow-up of a finite-type quasi-coherent ideal, proper and projective in §2.5's sense; "`U`-admissible" itself is defined in §4.12a | `chow_lemma` is kept off this edge; StableReduction names this roadmap only in its scope (§0.3), as a consumer of its Layers 0–4 |
| §4.12 (untouched *Needs*) | JacobianChallenge Layer C (C.1 proper coherence, which consumes `chow_lemma`) | yes, on main: C.1 and its supplier list cite §4.12 for `chow_lemma` | not a supply edge: named to show that `chow_lemma` (needs §0.9, §4.11 only) closes no cycle through StableReduction Layer 2, which consumes Layer C | the roadmap-level loop here → StableReduction → JacobianChallenge → here is broken at section level; dependency check reports 0 problems |
| Downstream consumers | CrystallineCohomologyPartII §1.5 | yes, this head | consumer of (i) | |
| Downstream consumers | AdicCoefficientsAndComparisonsPartII §0.6 | yes, this head | consumer of (i) and (ii) | |

Downstream use: CrystallineCohomologyPartII §1.5's flattening step, 6 clauses: qcqs base → `Y` affine Noetherian; quasi-compact `U` → Noetherian; dense `U` with `f` flat over it → §4.12 `generic_flatness` on components; `f` finite type and qs → proper; `X_U → U` lfp → Noetherian; `U`-admissible blow-up with a flat strict transform → §4.12a (i) and its definition.

- Stacks locators checked against the cached book (page markers equal printed pages) and the current chapter PDF: 14 (080A, 080C, 080D, 080E, 080F, 080G, 080I, 080K, 080N, 02ND, 04II, 052A, 0815 on pp. 3514–3515, 081R on p. 3516).
- Library declarations opened at the Tau Ceti pin: `ker_blowupBaseChangeHom`, `ker_blowupMap`, `blowupStrictTransformIso` (`Blowup/StrictTransform/Basic.lean`); `blowupMulFst` (`Blowup/Product.lean`); `blowupCompIso` (`Blowup/Composition.lean`); `comap_ker_blowupMap_subschemeι_blowupMap_of_flat` (`Blowup/StrictTransform/Restriction.lean`); `flat_blowupToBase_comp` (`Blowup/Flat.lean`). The pinned Mathlib and Tau Ceti have no flattening theorem and no admissible blow-up predicate.
- Cross-roadmap citations resolved: 7 (StableReduction Layer 4 on main; CrystallineCohomologyPartII §1.5 and AdicCoefficientsAndComparisonsPartII §0.6 at this head; AdicSpacesPartIII R2.7, DirectSummandsAndBigCohenMacaulay's AdicPartII §0.6 citation, JacobianChallenge's §4.12 citations and EtaleCohomologyFoundations' blow-up passage on main).
- README at the merge base compared with this head: no layer or item removed or renumbered; one heading added (§4.12a); §4.12 gains one sentence.
- Other open pull requests that change this roadmap (#2450, #4629, #4787, #5417, #6636) all keep §§4.11–4.13 as they are and add no §4.12a.
- Automatic checks: all passed. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, 66 warnings, all `declaration uses sorry`, no error. The change touches no Lean file, and the elaborated signatures of the 128 declarations show no lost section binder.
- Seeded sample: none of the fifteen sampled targets (§§0.2a, 0.7, 0.7a, 0.28, 1.7, 1.8, 1.10, 1.11, 1.15, 2.9a, 2.19, 4.2, 4.10, 4.18, 5.6) lies in a changed or affected passage, so this change review did not re-check them. The changed text flags no locator as unverified.
- Hidden-character and process-word scan of the 79 added lines: none.

Dependency check: `depcheck: 37 roadmaps, 154 edges, 0 problem(s)`.

Overlap check: read PurityForFlatCohomology, VirtualFundamentalClassPartII, EtaleCohomologyFoundations and JacobianChallenge (the two vocabulary lists; the results list is empty). EtaleCohomologyFoundations uses admissible blow-ups for compactification but owns no flattening, and JacobianChallenge cites only §4.12's `chow_lemma`, so nothing is shared. I also read AdicCoefficientsAndComparisonsPartII (§0.6 now cites §4.12a) and AdicSpacesPartIII (formal flattening; scheme case assigned here): the owner of scheme flattening is SchemeAndStackFoundations. Ownership against the 39 open pull requests was checked by searching all open heads for 081R, 0815 and Raynaud–Gruson.

Source independence: changed passages only; 7 passages compared with 1 source (Stacks: 080K, 080D–080E, 081R, 0815, the proof of 081R, 052A, 02ND). The longest shared run is the conclusion of (i), about 14 words, which is a list of hypotheses and a conclusion fixed by the mathematics; the route restates the proof of 081R in other words and order. Largest share: Stacks, 9 of 9 locators in the added text. Contents not compared, since no layer was added, removed or reordered.

Research link: §§4.12–4.12a are Raynaud–Gruson flattening by blow-up (Raynaud–Gruson 1971) in Stacks' form. Bhatt–Scholze 2017 use it in Lemma 2.6 and §2 for v-descent, and CrystallineCohomologyPartII §1.5 follows them. This rests on the README's consumers paragraph and bhatt-scholze-2017 lines 211, 224 and 768.

## Not verifiable

- none

## Source issues

- **Misprint** in stacks-project at Lemma 38.31.1 (081R), proof, p. 3516 (also More on Flatness, Lemma 31.1, chapter p. 93): the source says the pushforward of the strict transform's structure sheaf is flat over the base S; it should be flat over the blow-up S′; affects nothing.

## For the human reviewers

- none
