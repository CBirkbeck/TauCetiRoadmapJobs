# Review of IntegralHeckeAndGaloisDeterminants (pull request #4867 at 7183661)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `a0d9a08`. I recomputed the new §3b.3 (the comparison `J_{I,W}M = J_I M`, its route, the application to spherical Hecke algebras and the three Checks) and read the new Downstream consumers row against SelmerIwasawaCohomologyPartII §7.2 and its contract; I also checked the pull request's text about this folder, ownership, the dependency order and the elaboration of `Suggested.lean`. The folder is unchanged since the previous review, which had no findings, and there are none now: the comparison holds as stated, with one finite set of places for every ideal `I`, and the Checks are true. Three small corrections and one format note remain, none blocking: the route uses finiteness of `End_A(M)`, which the pinned Mathlib does not supply for torsion modules; four passages listing Layer 3b's content omit §3b.3; and two remarks concern untouched text. Nothing is left for a human to decide.

## C01 — The route of §3b.3 uses that `End_A(M)` is a finite `A`-module, which neither its *Needs:* line nor the pinned Mathlib supplies for the modules it is applied to

An implementer who reads "*Needs:* Mathlib `IsNoetherianRing`, `Module.Finite`" (line 2707) will look for an instance making `End_A(M)` finite and will not find one that applies. The instance at the pin, `Module.Finite.linearMap` in `Mathlib/LinearAlgebra/FreeModule/Finite/Matrix.lean`, stands under `[Module.Free R M]` for the source module. The modules of the application are torsion cohomology, and `M = 𝔽_p²` over `ℤ_p` in the second Check is not free either. The step is true: evaluation at `n` generators embeds `End_A(M)` in `Mⁿ`, which is a noetherian module over a noetherian `A` (`isNoetherian_of_isNoetherianRing_of_finite`), and `isNoetherian_of_injective` passes this to `End_A(M)`; both are in `Mathlib/RingTheory/Noetherian/Basic.lean`.

The smallest repair: after "lands in a finite `A`-module" (line 2697) add "(evaluation at `n` generators embeds `End_A(M)` in `Mⁿ`, a noetherian `A`-module)", and name those two declarations, with `Algebra.adjoin_eq_span` for the spanning by monomials, in the *Needs:* line.

## C02 — The layer guide, the scope, Layer 3b's Dependencies and the Mathlib contracts still list Layer 3b's content without §3b.3

A reader who decides from these passages whether the roadmap owns the finite-support comparison will conclude that it does not: the phrase "finite support" occurs only at the new heading (line 2686) and in the new consumer row (line 4845). The passages are the guide, "**Layer 3b** delivers maximal ideals of Galois type and non-Eisenstein ideals, with their dual and twist compatibility" (lines 82–83); the list of owned objects in Scope and ownership (lines 4855–4862), which stops at "maximal ideals of Galois type"; the Dependencies of Layer 3b (lines 2727–2733), whose Mathlib sentence names only root scaling, reflection and characteristic polynomials; and the Mathlib contracts that serve Layer 3b.

Nothing in them becomes false, since §3b.3 uses nothing from Layers 1 or 3a. One clause in each repairs it, for example "and the finite support of Hecke congruence quotients (§3b.3), which uses only noetherian finiteness from Mathlib".

## C03 — Untouched text: README, §1.2 (lines 1509 and 1520) and the link definition at line 5518: the SemisimpleAlgebras Layer 0 link breaks when that roadmap's open revision merges

The link's anchor, `#layer-0-the-jacobson-radical-and-the-semisimplicity-criterion-supporting-api-optional`, is the heading of SemisimpleAlgebras on `main` (its line 169). At the head of that roadmap's open revision (pull request #989) the heading is "## Layer 0: the Jacobson radical and the semisimplicity criterion" (its line 62), without the parenthesis and with no anchor line keeping the old slug, so both citations of §1.2 will point nowhere after that merge. The section and its subject are unchanged. The repair belongs to whichever merges later: an anchor line with the old slug before the revised heading, or this link retargeted to the new slug. This pull request did not write the link.

## N01 — Untouched text: README §1.2, line 1715: `ContinuousRep.IsAbsolutelyIrreducible` is in code font but is a proposed name declared nowhere at the pins

Its owner, ArithmeticGaloisRepresentations (README line 627), writes it in italics as a proposal, and neither pinned library has the name; italics here would match.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3b.3 comparison `J_{I,W}M = J_I M` for `W ⊇ V₀` | `V = ∅`; `B = 0`; `M = 0` | `V=∅`: `H` is the image of `A`, `H_∅=H`. `B=0`: `J_I=H`, `1∈J_{I,W}`, both sides `M`. `M=0`: both `0`. | Holds | None |
| Same, infinite `V` | `A=ℤ_p`, `H=ℤ_p[T_v : v∈ℕ]`, `M=𝔽_p`, every `T_v↦0`, `φ(T_v)=0` | `Ψ(H)=ℤ_p·(1,1)`, `V₀=∅`. `I=0`: `J_0M=0=J_{0,∅}M`. `I=pℤ_p`: `J_I∋p`, `J_IM=0` both sides. | Holds | None |
| Same, one `V₀` for every `I` | Data of Check 2, `W={1}`, `I=0` and `I=pℤ_p` | `Ψ(H)` spanned by `Ψ(1), Ψ(T₁)`, so `V₀={1}`. `I=0`: `(T₁)M=𝔽_p e₂=J_0M`. `I=(p)`: `(p,T₁)M=𝔽_p e₂=J_IM`. | Holds | None |
| Route: `Ψ(H)` finite, spanned by finitely many monomials; `x`, `y` with `Ψ(x)=Ψ(y)` | `M=𝔽_p²` over `ℤ_p` | `End=M₂(𝔽_p)⊆M²`, finite. `φ(y)=φ(x)∈I` gives `y∈J_{I,W}`; `α(y)=α(x)` gives `xm=ym`. Pinned instance needs `Module.Free`. | True; library input unnamed | C01 |
| Application: `H` generated by the `T_{v,i}`; ramified `O_λ`; all `m ≥ 1` | `O_λ=ℤ_p[√p]` over `ℤ_p`; inverse of `T_{v,n}` | `O_λ` free of rank 2, so `B` finite. `u=Ψ(T_{v,n})` unit in a finite `O`-algebra: `u⁻¹∈O[u]`. `V₀` independent of `I=λ^m`. | Holds | None |
| Direct-sum clause | `M=M₁⊕M₂` | `J(M₁⊕M₂)=JM₁⊕JM₂` for every ideal `J`; `V₀` of the sum serves both summands. | Holds | None |
| Check 1: `V` finite, `V₀=V` | `V={1,2}` | `W⊇V` forces `W=V`, `J_{I,V}=J_I∩H=J_I`. | True | None |
| Check 2: `V₀` depends on `M` | `T₁↦diag(0,1)`, `T₂↦0`, `φ=0` on `T₁,T₂` | `J_0=(T₁,T₂)` (`p∉J_0`), `J_0M=𝔽_p e₂`, quotient `𝔽_p`. `W={2}`: `T₂ℤ_p[T₂]` acts by `0`, quotient `𝔽_p²`. | True | None |
| Check 3: `V₀` depends on `φ` | `M=ℤ_p`, `T₁,T₂↦1`, `φ(T₁)=1`, `φ(T₂)=0` | `α(H)=ℤ_p`. `T₂∈J_0` acts by `1`: `J_0M=M`. `W={1}`: `(T₁−1)` acts by `0`, quotient `ℤ_p≠0`. | True | None |
| Downstream consumers row against SelmerIwasawaCohomologyPartII §7.2 (its line 665) and contract (its line 968) | Consumer contracts `J₁` to the algebra omitting `A∪Σ⁺p`, compares `Mⁱ/J₁` and mod `λᵃ` | §3b.3 gives it when omitted places avoid `V₀`, `A=O`, `B=O_λ`; the contract keeps the prescribed-place case and Frobenius detection. | Agree | None |
| Layer guide, scope, Dependencies, Mathlib contracts | Search for §3b.3's subject | "finite support" at lines 2686 and 4845 only; "3b.3" likewise. | Incomplete, nothing false | C02 |
| §1.2 link to SemisimpleAlgebras Layer 0 | Heading on `main` and at the open revision's head | `main` line 169 ends "(supporting API, optional)"; revision line 62 has no parenthesis and no kept anchor. | Breaks at that merge | C03 |
| Description: "IntegralHeckeAndGaloisDeterminants \| §3b.3"; "README files only"; `gap:hecke-finite-support` stays declared | Folder diff against `a0d9a08`; consumer contract | +35/−0, one heading added after §3b.2, no Lean change; the contract at this head still declares the gap for the rest. | True at this head | None |

- Previous review (at `bc16063`): no findings to repair; the folder has not changed since, and its three small corrections and one format note stand as C01–C03 and N01, each re-verified at this head.
- Merge-base README against head: no layer, item or heading removed or retitled; one heading added (`### 3b.3`) with a new id; `Suggested.lean` unchanged. No file outside the pull request's own roadmap folders changed.
- Source locators checked against the text: 0. The changed passages carry no locator, and the seeded sample's targets (0.2, 0.3, 0.4, 0.6, 1.2, 1.4, 2.1, 2.3, 4.2, 5.1, 5.2, 5.3, 6.3, 6.5, 6.6) lie outside the change and are not affected by it; §3b.3's route was checked step by step instead.
- Library declarations opened at the pin: 4 (`Module.Finite.linearMap`, `isNoetherian_of_isNoetherianRing_of_finite`, `isNoetherian_of_injective`, `Algebra.adjoin_eq_span`).
- Cross-roadmap citations resolved: 3 (SelmerIwasawaCohomologyPartII §7.2 and contract at this head; SemisimpleAlgebras Layer 0 on `main` and at its open revision; ArithmeticGaloisRepresentations on `main`).
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`, no UPWARD or CYCLE line; the consumer SelmerIwasawaCohomologyPartII (423) is later in the merge order than this roadmap (29).
- Elaboration: `lake env lean` on `Suggested.lean` gave 20 `sorry` warnings and nothing else. No padding probe and no signature comparison were rerun, since no declaration changed.
- Downstream use: SelmerIwasawaCohomologyPartII §7.2, conditions PI8/PII8, 5 clauses: finite `O`-modules `Mⁱ` → consumer; Hecke algebra generated by the `T_{v,i}` → consumer; eigensystem into `O_λ` → consumer; one finite set, uniform in the exponent, beyond which omission changes no quotient → §3b.3; auxiliary places and Frobenius classes outside it → consumer (Chebotarev).

Overlap check: read DerivedModuleAlgebra, LanglandsParameterStacks, AmitsurLevitzki and DeformationAndDerivedPatchingAlgebra (the results list is empty); the object the change adds, finite support of Hecke congruence quotients, is stated only in §3b.3, with SelmerIwasawaCohomologyPartII §7.2 as its consumer; nothing shared.

Source independence: changed passages only; 2 passages (§3b.3 with its Checks, the consumer row) compared with 1 source (Chenevier, which has no comparable passage), none shared; largest share Chenevier, 83 of 267 locators, unchanged; no layer added, removed or reordered, so contents not compared.

Research link: Layers 1 and 4–5 develop Chenevier's determinants (2008 preprint), as used in Scholze's construction of Galois determinants; Layer 6 is the integral Ribet method of Dasgupta–Kakde–Silliman–Wang. §3b.3 serves the auxiliary-place conditions of Liu–Tian–Xiao–Zhang–Zhu as SelmerIwasawaCohomologyPartII §7.2 uses them. Rests on the README and that consumer.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
