# Review of GaloisActionOnEtaleCohomology (pull request #8864 at 7eb372a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 38 changed lines since `9b8bfb4`. The change is one supplier addition, §2.7 at the end of Layer 2. Both of its statements are true at the generality given, on `Spec 𝔽_q`, `Spec 𝔽_{q²}`, the pointless conic and the real circle, and all four of its Checks are correct: (a) is the Frobenius fibre sequence for torsion sheaves on a quasi-compact quasi-separated scheme over a finite field, and (b) is rational Galois descent of Picard groups over any field. Accepted with no findings; three small corrections, all about bookkeeping (an unneeded supplier edge on the *Needs:* line, route inputs the pinned Tau Ceti has but the line does not name, and Layer 2's Dependencies and supplier contracts not mentioning what §2.7 uses), one format note and one question, none blocking and nothing left for a human to decide.

## C01 — §2.7's *Needs:* line lists SchemeAndStackFoundations §3.6, which neither part uses

Line 330 makes §2.7 wait for SchemeAndStackFoundations §3.6, so an implementer of the fibre sequence is held up behind §3.6's own prerequisites (JacobianChallenge Layers D–E, ClassFieldTheory Layer 5) although neither route touches Picard schemes of curves. §3.6 appears in §2.7 only in the comparison "this extends SchemeAndStackFoundations §3.6" (line 304). The general statement (b) gives the curve case, not the other way round, and §3.6 actually proves more for curves: injectivity, with the cokernel inside `Br(k)`. The smallest repair is to drop §3.6 from the *Needs:* line and keep the comparison sentence, which could say "§3.6 proves the sharper form for curves". (a) and (b) also have different needs, SchemeAndStackFoundations §2.5 for (a) and §2.11 for (b). Layer 2's Dependencies could say which part uses which.

## C02 — The route of §2.7 uses facts about `Ẑ` and profinite cohomology that its *Needs:* line does not name

The route of (a) rests on three facts: `G_k ≅ Ẑ` with Frobenius as a topological generator; `H¹(Ẑ, M) = M/(1 − φ)M` for discrete torsion `M`; and the vanishing of `Hⁿ(Ẑ, M)` for `n ≥ 2`. The route of (b) rests on the torsion of positive-degree continuous cohomology. All four are at the pin, but the *Needs:* line names none of them, so a reader cannot tell that they are already available:

- `TauCeti.FiniteField.galoisGroupEquivZHat`, with `galoisGroupEquivZHat_apply_frobenius` (`FieldTheory/Finite/GaloisZHat.lean`);
- `TauCeti.zHat.h1AddEquivCoinvariants` (`Topology/Algebra/Group/Profinite/ZHat/Coinvariants/Basic.lean`, for discrete torsion `M`);
- `TauCeti.zHat.cohomologicalDimensionAt_eq_one` and `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion` (ProfiniteCohomology §11.6);
- `TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology` (ProfiniteCohomology §10.7).

Add them, or ProfiniteCohomology §§10.7 and 11.6, to the *Needs:* line, and list them under "From Tau Ceti" in the supplier contracts.

## C03 — Layer 2's Dependencies paragraph and the SchemeAndStackFoundations contract do not mention what §2.7 uses

Neither list says that Layer 2 now uses SchemeAndStackFoundations §2.5 (the filtered-colimit theorem) or `hilbert90` of §2.11:

- the Dependencies paragraph of Layer 2 (line 338) lists only SchemeAndStackFoundations §§2.1, 2.2, 2.15;
- the SchemeAndStackFoundations entry under Exact supplier contracts (line 618) names §2.11 only as `artinSchreier_sequence`, and the import list under Scope and ownership (line 552) describes §2.11 only as Artin–Schreier.

A reader of the contracts therefore sees an incomplete supplier interface. The repair is a sentence appended at the end of line 338 and of the contract entry, naming §2.5 (`cohomology_filtered_colimits`) and §2.11 (`hilbert90`) as used by §2.7.

## N01 — §2.7 could carry the locator that the References already give for (a)

The README's References already list milneLEC §14. On pages 98–99 it gives `Hʳ(Γ, M) = M^Γ, M_Γ, 0` for torsion `M` and the resulting short exact sequences for a curve over a finite field. That would be a natural source line for (a) beside its route.

## Questions for the author

- The route of (a) obtains the derived statement "`RΓ(X, A)` is the fibre of `1 − φ^*`" from "the composite-functor form `RΓ(X, A) = RΓ(G_k, RΓ(Y, A|Y))` of the spectral sequence of §2.5". However, §2.5 states only the spectral sequence, its `E_2` identification and its edge map, not a derived isomorphism. The long exact sequence, which is what DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1 uses, does follow from §2.5 as stated. Is the derived form meant to come from SchemeAndStackFoundations §2.1 (`derivedPushforward_comp`) together with §2.15 (`etale_galois_comparison`)? If so, would you name them in the route? I could not settle whether you intend the derived form as part of §2.5.

## Previous findings

The previous review of this folder was of another pull request (#7019). It had no findings. Its two format notes, on the "R4" citations of AdicSpacesPartIV at lines 105 and 191 and on locators given as line numbers of text extractions (for example line 38), concern text this change does not touch and still stand. Its deferred finding D01 (that the §4.4 theorem belongs in ClassicalAdicEtaleCohomology Layer 11) also stands untouched. None is raised again here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.7(a), `X = Spec 𝔽_q`, `A = ℤ/m` | `Y = Spec Ω`, `φ` trivial on `ℤ/m` | `H⁰(X) = H⁰(Y) = ℤ/m`, `1 − φ = 0`, coker `ℤ/m = H¹(𝔽_q, ℤ/m) = Hom(Ẑ, ℤ/m)`, `H¹(Y) = 0` | exact; matches Check 1 and SchemeAndStackFoundations §2.15 Check | none |
| §2.7(a), `X = Spec 𝔽_{q²}`, `A = ℤ/m` (φ nontrivial) | `Y = Spec Ω ⊔ Spec Ω`, `φ` swaps | `1 − φ : (a,b) ↦ (a−b, b−a)`; ker = diagonal `ℤ/m = H⁰(X)`; coker `≅ ℤ/m` via `a+b`, `= H¹(𝔽_{q²}, ℤ/m)` | exact | none |
| §2.7(a), `X = Spec 𝔽_q`, `A = μ_m`, `(m,q) = 1` | `q = 2, m = 3`; `q = 7, m = 3` | `1 − φ` = mult. by `1 − q`: `q=2`: ker = coker = 0 = `μ_3(𝔽_2)`, `𝔽_2^×/cubes`; `q=7`: both `ℤ/3`, `μ_3(𝔽_7)`, `𝔽_7^×/𝔽_7^{×3}` | exact; Kummer agrees | none |
| §2.7(a) negative control, `A = ℤ` (Check 2) | `X = Spec 𝔽_q` | `H¹(𝔽_q, ℤ) = Hom_cont(Ẑ, ℤ) = 0` vs coker `ℤ` of `1 − φ = 0` on `H⁰(Y, ℤ)`; `H²(𝔽_q, ℤ) = ℚ/ℤ` | fails without torsion, as the Check says | none |
| §2.7(a) modulo `m` for non-torsion `A` | `A = ℤ`; `A = ℚ` | `ℤ ⊗^L ℤ/m = ℤ/m` (row 1); `ℚ ⊗^L ℤ/m = 0`, both sides `0` | holds | none |
| §2.7(a) direction (Check 3) | `1 − φ⁻¹` vs `1 − φ` | `−φ⁻¹(1 − φ) = −φ⁻¹ + 1 = 1 − φ⁻¹`; `−φ⁻¹` invertible | same kernel, cokernel and fibre | none |
| §2.7(b), pointless conic over `ℝ` (Check 4) | `X_ℂ ≅ ℙ¹_ℂ`, `G = ℤ/2` | `Pic X ≅ ℤ` (degree-2 generator) `→ ℤ` image `2ℤ`; kernel `H¹(G, ℂ^×) = 0`; coker `ℤ/2 ↪ H²(G, ℂ^×) = Br ℝ`; `ℚ⊗`: ×2 bijective | true; agrees with SchemeAndStackFoundations §3.6 Check | none |
| §2.7(b), real circle `x² + y² = 1` (nonzero kernel) | `Γ(X_ℂ, O^×) = ℂ^× · t^ℤ`, `σ(t) = t⁻¹` | `H¹(G, ℂ^×) = 0`, `H¹(G, ℤ_−) = ℤ/2`; `Pic X_ℂ = 0`; so the kernel is all of `Pic X = ℤ/2`, torsion; `ℚ⊗`: `0 → 0` | true | none |
| §2.7(b) rational surjectivity | discrete `M`, `m ⊗ 1/n` invariant, stabiliser `U` | `Σ_{G/U} gm` is `G`-invariant and equals `(G:U)·m` in `ℚ ⊗ M` | the route's averaging argument holds | none |
| §2.7 placement and id | Layer 2 units before the change | last unit `### 2.6`; new `### 2.7` before `### Examples`; 0 lines deleted; "§2.7" elsewhere in README only after "PadicHodgeTheory" | rule met | none |
| §0.2 end theorem (headline, untouched) | `K` algebraically closed; `K = ℚ_p` | `G_K = 1`, `C = K`, `Aut_cont = {id}`; for `ℚ_p`, abstract non-continuous automorphisms of `ℂ_p` excluded by continuity | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | SchemeAndStackFoundations §2.5 | yes, on `main`; text unchanged at this head | yes: `cohomology_filtered_colimits` with its global form (terminal object in the basis; qcqs étale objects, finite coverings), so `Hᵠ(Y, A) = colim_n Hᵠ(Y, A[n])` is torsion | derivation left implicit |
| 2.7 | SchemeAndStackFoundations §2.11 | yes | yes: `hilbert90`, `H¹(X_ét, 𝔾_m) ≅ Pic X` for every scheme | contracts not updated (C03) |
| 2.7 | SchemeAndStackFoundations §3.6 | yes | not used: comparison only; §3.6 gives injectivity and cokernel in `Br(k)` for curves | C01 |

- Downstream use: DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1, the sequence `0 → H¹(Y_Ω, μ_{ℓⁿ})_φ → H²(Y, μ_{ℓⁿ}) → H²(Y_Ω, μ_{ℓⁿ})^φ → 0`, 5 clauses: `k` finite → §2.7(a); `Y` smooth projective, hence qcqs → §2.7(a); `μ_{ℓⁿ}` torsion → §2.7(a); `φ` either Frobenius → §2.7(a); short exact sequences → splicing of (a)'s long exact sequence. Its `ℚ_ℓ ⊗ Pic` descent → §2.7(b), using that `ℚ_ℓ ⊗_ℚ (−)^G = (ℚ_ℓ ⊗_ℚ −)^G` on discrete modules (finite-orbit argument of (b)'s route).
- Library declarations opened at the pin: `TauCeti.FiniteField.galoisGroupEquivZHat`, `galoisGroupEquivZHat_apply_frobenius`, `TauCeti.zHat.h1AddEquivCoinvariants`, `TauCeti.zHat.evalGen_surjective`, `TauCeti.zHat.cohomologicalDimensionAt_eq_one`, `TauCeti.zHat.subsingleton_continuousCohomology_two_of_isAddTorsion`, `TauCeti.ContinuousCohomology.isAddTorsion_continuousCohomology`, `TauCeti.FiniteEtaleScheme.etaleFundamentalGroupFiniteFieldEquivZHat`.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§2.5, 2.11, 2.15, 3.6 (at this head and on `main`; the change to that folder only adds lines); ProfiniteCohomology §§10.7, 11.6 and its worked example on `Hⁱ(Ẑ, −)` on `main`; DivisorClassesOnSurfacesOverFiniteFieldsPartIII §5.1 and its contracts at this head.
- Duplication: no roadmap on `main` or at an open head states (a) for torsion sheaves or (b) in general. EtaleDualityAndPerverseSheaves has the `ℚ̄_ℓ` derived-Hom analogue for constructible complexes (a different object). SchemeAndStackFoundations §3.6 has the sharper curve case.
- Dependency check: `depcheck: 130 roadmaps, 619 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check against the merge base: `sections: 0 finding(s) against 9b8bfb474af4`.
- Automatic checks: all passed at this head (the bare `import Mathlib` gets no remark). `Suggested.lean` is unchanged; elaboration gives one `sorry` warning, at line 120, and nothing else. The diff outside the five folders of the pull request is empty, the change deletes no line, and it adds no hidden characters.
- Record: no layer, item, heading or Lean declaration of this folder is removed or retitled against the merge base. No unit's fingerprint changes. The other open pull request that touches this folder has a head identical to `main` here and merges cleanly.
- Source locators: the change adds none, and the seeded sample falls entirely in untouched text, so none was rechecked. milneLEC §14 (printed pp. 98–99) was read for N01 and for the scope of (a).

Overlap check: read ClassicalAdicEtaleCohomology, EtaleCohomologyFoundations, DiamondEtaleCohomology; nothing shared with §2.7. Neither the Frobenius fibre sequence for torsion sheaves nor rational Picard descent is owned by any of them.

Source independence: changed passages only. 6 passages compared (statements (a) and (b), their two routes, the Checks of (a), the Check of (b)) with 2 texts (milneLEC §14, pp. 98–99; stacks03N1 §24, Tag 03P8); nothing shared beyond formulas. The change adds no locator and adds, removes or reorders no layer, so the arrangement was not compared.

Research link: Layers 3–4 give the `ℓ`-adic cohomology of qcqs rigid spaces its continuous Galois action and finiteness (Hansen–Zavyalov 2023, Theorems 3.3.1–3.3.2; Huber 2007, Corollary 5.6). The new §2.7 is the finite-field Hochschild–Serre sequence used for Brauer groups of surfaces over finite fields. Rests on README §§2.7, 3.1, 4.4 and milneLEC §14.

Scope: mainstream mathematics — de Jong–van der Put, Doc. Math. 1 (1996); Berkovich, Publ. Math. IHÉS 78 (1993); Huber, Ann. Inst. Fourier 57 (2007), venues read on first pages. §2.7 is the finite-field case of the roadmap's Hochschild–Serre sequence, stated for curves in milneLEC §14 (course notes).

## Filed text

Filed text: none found.

## Not verifiable

- huber1996, huber1994, sga4half and serreGC1997 are recorded as uncertified, and their texts were not read. The change cites none of them.
- The mathematics of the other four folders of this pull request was not reviewed here; each has a review of its own. Their text was read only where §2.7 relies on it (SchemeAndStackFoundations) or uses it (DivisorClassesOnSurfacesOverFiniteFieldsPartIII).

## Source issues

- none

## For the human reviewers

- none
