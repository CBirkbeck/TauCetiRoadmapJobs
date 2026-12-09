# Review of IntegralHeckeAndGaloisDeterminants (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `a0d9a08`. I checked the new §3b.3 (the theorem, its route, the application to spherical Hecke algebras and the three Checks, each recomputed) and the new Downstream consumers row against SelmerIwasawaCohomologyPartII §7.2 and its contract. I also checked the pull request's text about this folder, ownership, the dependency order and the elaboration of `Suggested.lean`. There are no findings: the comparison of §3b.3 holds as stated, with one finite set of places for every ideal `I`, and its Checks are true. There are three small corrections, none blocking: the route uses finiteness of `End_A(M)`, which the pinned Mathlib does not supply for torsion modules; four passages that list Layer 3b's content do not mention §3b.3; and, in untouched text, a SemisimpleAlgebras link that an open revision breaks. There is one format note, also in untouched text. Nothing is left for a human to decide.

## C01 — The route of §3b.3 uses that `End_A(M)` is a finite `A`-module, which neither its *Needs:* line nor the pinned Mathlib supplies for the modules it is applied to

An implementer who reads "*Needs:* Mathlib `IsNoetherianRing`, `Module.Finite`" (line 2707) will look for an instance making `End_A(M)` finite and will not find one. The only one at the pin, `Module.Finite.linearMap` in `Mathlib/LinearAlgebra/FreeModule/Finite/Matrix.lean`, needs the source module to be free. The modules of the application are torsion cohomology, and so is `M = 𝔽_p²` over `ℤ_p` in the second Check, so neither is free. The step is true and takes two lines. Evaluation at `n` generators embeds `End_A(M)` in `Mⁿ`. Over a noetherian `A`, `Mⁿ` is a noetherian module (`isNoetherian_of_isNoetherianRing_of_finite`), and `isNoetherian_of_injective` passes this to `End_A(M)`; both are in `Mathlib/RingTheory/Noetherian/Basic.lean`.

The smallest repair has two parts. After "lands in a finite `A`-module" (line 2697), add "(evaluation at `n` generators embeds `End_A(M)` in `Mⁿ`, a noetherian `A`-module)". In the *Needs:* line, name those two declarations and `Algebra.adjoin_eq_span`, which gives the spanning by monomials.

## C02 — The layer guide, the scope, Layer 3b's Dependencies and the Mathlib contracts still list Layer 3b's content without §3b.3

These four passages enumerate what Layer 3b delivers or uses, and none of them mentions the new section. A reader who decides from them whether the roadmap owns the finite-support comparison will conclude that it does not. The phrase "finite support" occurs only at the new heading (line 2686) and in the new consumer row (line 4845). The passages are:

- the guide, "**Layer 3b** delivers maximal ideals of Galois type and non-Eisenstein ideals, with their dual and twist compatibility" (lines 82–83);
- the list of owned objects in Scope and ownership (lines 4855–4862), which stops at "maximal ideals of Galois type";
- the Dependencies of Layer 3b (lines 2727–2733), whose Mathlib sentence names only root scaling, reflection and characteristic polynomials;
- the Mathlib contracts that serve Layer 3b (lines 5097–5107).

None of them becomes false, since §3b.3 needs nothing from Layers 1 or 3a. Adding one clause to each would repair them, for example: "and the finite support of Hecke congruence quotients (§3b.3), which uses only noetherian finiteness from Mathlib".

## C03 — Untouched text: README, §1.2 (lines 1509 and 1520) and the link definition at line 5518, the SemisimpleAlgebras Layer 0 link breaks when that roadmap's open revision merges

The link points to the anchor `#layer-0-the-jacobson-radical-and-the-semisimplicity-criterion-supporting-api-optional`, which is the heading on `main` (line 169 of SemisimpleAlgebras). At the head of SemisimpleAlgebras' open revision (pull request #989) the heading is "## Layer 0: the Jacobson radical and the semisimplicity criterion" (line 62). It no longer has the parenthesis and no anchor line keeps the old slug, so both citations in §1.2 will point nowhere after that merge. The section and its subject are unchanged. The repair belongs to whichever of the two merges later: keep the old anchor as a line `<a id="…-supporting-api-optional"></a>` before the revised heading, or retarget this link to the new slug. This pull request did not write the link, and it does not block.

## N01 — Untouched text: README §1.2, line 1715: `ContinuousRep.IsAbsolutelyIrreducible` is in code font but is a proposed name declared nowhere at the pins

ArithmeticGaloisRepresentations writes it in italics as a proposal (its README line 627). Neither the pinned Mathlib nor the pinned Tau Ceti has the name, so italics would match its owner.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3b.3 comparison `J_{I,W}M = J_I M` for `W ⊇ V₀` (lines 2688–2696) | `V = ∅`; `B = 0`; `M = 0` | `V=∅`: `H_∅=H` (image of `A`), `J_{I,∅}=J_I`. `B=0`: `J_I=H`, `1∈J_{I,W}`, both sides `M`. `M=0`: both `0`. | Holds | None |
| Same, infinite `V` | `A=ℤ_p`, `H=ℤ_p[T_v : v∈ℕ]`, `M=𝔽_p`, all `T_v↦0`, `φ(T_v)=0` | `Ψ(H)=ℤ_p·(1,1)`, so `V₀=∅`. `I=pℤ_p`: `J_I M=0=(pℤ_p)M`. `I=0`: `J_0M=0`, `J_{0,∅}=0`. | Holds | None |
| Same, one `V₀` for every `I` | Data of Check 2, `W={1}`, `I=0` and `I=pℤ_p` | `Ψ(H)=span{(1,1),(diag(0,1),0)}`, so `V₀={1}`. `I=0`: `(T₁)M=𝔽_p e₂=J_0M`. `I=pℤ_p`: `(p,T₁)M=𝔽_p e₂=J_IM`. | Holds, same `V₀` | None |
| Route: `End_A(M)×B` finite, then `Ψ(H)` spanned by finitely many monomials | `M=𝔽_p²` over `ℤ_p` (torsion) | `End=M₂(𝔽_p)` embeds in `M²`, so it is finite. `Module.Finite.linearMap` needs `Module.Free`, which fails here. Finitely many generators of `Ψ(H)` give finitely many monomials. | True; library input not named | C01 |
| Application: `H` generated by the `T_{v,i}` (GLₙ Hecke algebra has `T_{v,n}⁻¹`) | `u=Ψ(T_{v,n})`, a unit in the finite `O`-algebra `End(M)×O_λ` | `u⁻¹` is integral over `O`. Multiplying its equation by `u^{m−1}` puts `u⁻¹` in `O[u]`, so dropping the inverse changes no `Ψ(H_W)`. | Holds as worded | None |
| Application: ramified `O_λ`, all `m ≥ 1` | `E=ℚ_p`, `O_λ=ℤ_p[√p]`, `I=λ^m` | `O_λ` is free of rank 2 over `ℤ_p`, so `B` is finite. `J_I=φ⁻¹(λ^m)`. The same `V₀` serves every `m` and `J_0`. | Holds | None |
| Direct-sum clause (line 2696) | `M=M₁⊕M₂` | `J(M₁⊕M₂)=JM₁⊕JM₂` for every ideal `J`. `V₀(M₁)∪V₀(M₂)`, or `V₀` of the sum, serves both. | Holds | None |
| Check 1: `V` finite, `V₀=V` | `V={1,2}` | `W⊇V` forces `W=V`. `J_{I,V}=J_I∩H=J_I`. | True (sanity) | None |
| Check 2: `V₀` depends on `M` | `T₁↦diag(0,1)`, `T₂↦0`, `φ=0` on `𝔽_p²` | `J_0M=𝔽_p e₂`, `M/J_0M≅𝔽_p`. With `W={2}`, `(T₂)` acts by `0`, quotient `𝔽_p²`. For `M=𝔽_p`, `T₁↦0`, `V₀=∅` works. | True | None |
| Check 3: `V₀` depends on `φ` | `M=ℤ_p`, `T₁,T₂↦1`, `φ(T₁)=1`, `φ(T₂)=0` | `α(H)=ℤ_p=α(ℤ_p)`. `J_0M⊇T₂M=M`. With `W={1}`, `(T₁−1)` acts by `0`, quotient `ℤ_p≠0`, so `2∈V₀`. | True | None |
| Downstream consumers row (line 4845) against SelmerIwasawaCohomologyPartII §7.2 (line 665) and its contract (line 968) | Consumer omits `A∪Σ⁺p` from `T_O^(Σ⁺min)` and compares `Mⁱ/J₁` mod `λᵃ` | §3b.3 gives this when the omitted places avoid `V₀`, with `A=O`, `B=O_λ`. The contract keeps the prescribed-place case and Frobenius detection. | Agree | None |
| Layer guide, scope, Dependencies, Mathlib contracts (lines 82, 4855–4862, 2727–2733, 5097–5107) | Search for §3b.3's subject | "finite support" occurs only at lines 2686 and 4845. None of the four passages names §3b.3 or noetherian finiteness. | Incomplete, nothing false | C02 |
| §1.2 link to SemisimpleAlgebras Layer 0 (line 5518) | Heading on `main`; heading at the open revision's head | `main` line 169: "…criterion (supporting API, optional)". Revision line 62: no parenthesis, no kept anchor line. | Breaks at that merge | C03 |
| Description: "IntegralHeckeAndGaloisDeterminants \| §3b.3"; new units "at the end of its layer … with an identifier the README did not use"; "README files only" | Diff of this folder against `a0d9a08` | +35/−0 lines. One heading after §3b.2, before Examples. "3b.3" absent at the merge base. No Lean change. | True at this head | None |
| Description: SelmerIwasawaCohomologyPartII "`gap:hecke-finite-support` … §3b.3 compares congruence quotients only when the omitted places avoid a finite set" | §3b.3 at lines 2701–2706 | §3b.3 requires the omitted places to be disjoint from one finite set. | True | None |

- Previous review: it had no findings to repair. Its format note on §1.2 stands as N01 and its deferred anchor remark as C03, both in untouched text.
- Merge-base README against head: no layer, item or heading removed or retitled. One heading added (`### 3b.3`), with a new id. No Lean declaration added, removed or restated, and `Suggested.lean` is unchanged.
- Source locators checked against the text: 0. The changed passages carry no locator, and the targets of the seeded sample (0.1, 0.4, 0.5, 0.7, 1.2, 1.4, 1.5, 2.1, 4.1, 4.2, 5.2, 5.3, 6.1, 6.2, 6.4) lie outside the change and are not affected by it. Without a locator, the route of §3b.3 was checked step by step instead.
- Library declarations opened at the pin:
  - `Module.Finite.linearMap` (`Mathlib/LinearAlgebra/FreeModule/Finite/Matrix.lean`, needs `Module.Free`);
  - `isNoetherian_of_isNoetherianRing_of_finite` and `isNoetherian_of_injective` (`Mathlib/RingTheory/Noetherian/Basic.lean`);
  - `Algebra.adjoin_eq_span` (`Mathlib/Algebra/Algebra/Subalgebra/Lattice.lean`).
- Cross-roadmap citations resolved: 3.
  - SelmerIwasawaCohomologyPartII §7.2 and its contract at this head;
  - SemisimpleAlgebras Layer 0 on `main` and at its open revision's head;
  - ArithmeticGaloisRepresentations §1.7 on `main`.
- Ownership: searched the roadmaps on `main` and every open roadmap pull request for the object (finite support or contraction of Hecke congruence quotients, removing Hecke operators at a finite or auxiliary set of places). The only statement is §3b.3 and its one consumer. PotentialAutomorphyInfrastructure states Taylor–Wiles localizations of `T^{S∪Q}` without this comparison. No file outside the pull request's own roadmap folders changed.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 48 roadmaps, 179 edges, 0 problem(s)`, with no UPWARD or CYCLE line; the consumer SelmerIwasawaCohomologyPartII is later in the merge order (423) than this roadmap (29).
- Elaboration: `lake env lean` on `Suggested.lean` gave 20 `sorry` warnings and no other message. The six binders the signature report flags are false leads: the `HasDerivedCategory` instances are present in the elaborated types, and `cycleTerm` does not use `[Algebra A R]`. No padding probe was run, because no declaration changed.
- Downstream use: SelmerIwasawaCohomologyPartII §7.2, the PI8/PII8 comparison, 5 clauses. Finite modules `Mⁱ` over `O` → consumer. `T_O^(Σ⁺min)` generated by the `T_{v,i}` → consumer. Eigensystem `T_O→O_λ` → consumer. One finite set, uniform in `a`, beyond which omission changes no quotient → §3b.3. Auxiliary places and Frobenius classes outside it → consumer (Chebotarev).

Overlap check: read DerivedModuleAlgebra, LanglandsParameterStacks, AmitsurLevitzki and DeformationAndDerivedPatchingAlgebra (the vocabulary lists; the results list is empty), and PotentialAutomorphyInfrastructure, found by searching for the object. The object the change adds, finite support of Hecke congruence quotients, is owned here only (§3b.3), and SelmerIwasawaCohomologyPartII §7.2 is its consumer. Nothing else is shared.

Source independence: changed passages only. Compared 2 passages (§3b.3 with its Checks, and the consumer row) with the 1 cached text (Chenevier, which has no comparable passage); none shared. Largest share is Chenevier, 83 of 267 linked locators, unchanged by the change. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 1 and 4–5 develop Chenevier's determinants (2014), the algebraic form of Scholze's Corollary 5.1.11 and Theorem 5.4.1. Layer 6 is the integral Ribet theorem of Dasgupta–Kakde–Silliman–Wang (2023). The new §3b.3 serves the auxiliary-place conditions PI8/PII8 of Liu–Tian–Xiao–Zhang–Zhu as SelmerIwasawaCohomologyPartII §7.2 cites them. This rests on the README and that consumer.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
