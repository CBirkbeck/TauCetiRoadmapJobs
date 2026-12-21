# Review of IntegralClosureOfIdealsAndReductionsPartII (pull request #7690 at dfe5efa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 102 changed lines since `18fd259`. The change is a supplier addition of three sections, §6.8 (multi-Rees algebras of fractional modules), §6.9 (stable large powers and normal charts) and §10.4 (colons by finitely generated fractional modules), which ResolutionInPositiveCharacteristic §§5.2, 5.3 and 5.6 cite. Each statement, route and Check was recomputed and holds as written, including the counterexamples showing that the nonzerodivisor, normal-chart and factoriality hypotheses are needed. Each section also states what the consumer uses. There are no findings. There is one small correction (an unused hypothesis in §6.8 (b)) and one format note; nothing is left for a human to decide.

## C01 — §6.8 (b) assumes `R` local, but neither the statement nor its route uses it

The hypothesis narrows a supplier section to the one consumer's case (ResolutionInPositiveCharacteristic §5.3, step 7, where `R` is a local localisation). The route (line 487) needs only `R·M_j = R·g_j` and `g_j ≠ 0`:
- `M_j t_j ⊆ R·g_j t_j`;
- `g_j t_j` is an `R`-combination of elements of `M_j t_j`;
- the `g_j t_j` are algebraically independent.

So the equality and the polynomial-ring conclusion hold for every subring `R ⊇ A` of `K`. One example: `A = R = k[x, y]`, `M = (x)`, `g = x` gives `R[Mt] = R[xt]`, a polynomial ring, with `R` not local. Writing "a subring" for "a local subring" in (b), line 480, states the section in this roadmap's generality, and the consumer's use is unchanged.

## N01 — `## Downstream consumers` does not mention §§6.8, 6.9, 10.4 or the roadmap that uses them

No later section of this roadmap uses the three new sections. As a result, a reader revising them cannot tell from this README that ResolutionInPositiveCharacteristic §§5.2, 5.3 and 5.6 rely on them. One entry in that list, which a supplier addition may extend, would record it.

## Verified sound

Previous findings: the previous review (of this folder at another pull request's head) had no findings and no small corrections. Its one format note concerned that pull request's description and does not apply here. This change adds sections only: no layer or item of the README at `18fd259` is removed, renumbered or retitled, and no list line is added.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.8 (a) `ℕ^J`-grading, degree-`d` part `(∏ M_j^{d_j})t^d` | `A = k[x,y]`, `M = (x,y)`, `d = 2`; `J = ∅` | degree-2 part `(x,y)²t²`; `J = ∅` gives `A` | holds | none |
| 6.8 (b) `R[M_j t_j] = R[g_j t_j]`, polynomial | `R = k[x,y/x]_{(x,y/x)}`, `M = (x,y)`; `R = k[x]_{(x)}`, `M = A`, `g = (1+x)⁻¹`; non-local `R = A`, `M = (x)` | `RM = Rx`, `R[Mt] = R[xt]`; `RM = R = Rg`, `R[t] = R[gt]`; `R[xt]` polynomial | holds; "local" unused (C01) | C01 |
| 6.8 Check, `R = k[x,y]_{(x,y)}` | degree one `(x,y)R·t` | `μ((x,y)R) = 2`, not principal | true; tests the hypothesis | none |
| 6.9 (a) `(𝔦^{d+m} : 𝔦^m) = 𝔦^d`, `d ≥ N` | `k[ε]/(ε²)`, `𝔦 = (ε)`; `𝔦 = A`; route: `H_n = 0`, `n ≥ D + c`; Artin–Rees `c′` | `(𝔦^{d+1}:𝔦) = (ε) ≠ 0 = 𝔦^d`, `d ≥ 2` (nzd needed); `𝔦 = A`: `A = A`; `x𝔦 ⊆ 𝔦^{n+1}` ⇒ `x ∈ 𝔦^{n+1−c′} ⊆ 𝔦^{n₁}`, then the initial form lies in `H_m = 0` | holds (Ratliff–Rush stability) | none |
| 6.9 (a′) generator test | `s` generators, uniform `m ≥ 1`; zero generator; `ε` example | product of `s(m−1)+1` generators has a factor `g_i^m`, so `x ∈ (𝔦^{d+k}:𝔦^k)`, `k = s(m−1)+1`; `g = 0` gives no constraint; `g = x = ε`, `gx = 0`, `x ∉ 𝔦^d` | holds; nzd needed | none |
| 6.9 (b) normal charts ⇒ `𝔦^d` closed, `d ≥ N` | `k[t²,t³]`, `𝔦 = (t²,t³)`; `A = k[x,y]`, `𝔦 = (x²,y²)`; `𝔦 = (x,y)` | charts `k[t]`, `k[t,t⁻¹]`, `k[t,1/(1+t)]` normal; `𝔦^d = t^{2d}k[t]` closed. Chart `k[x,y,y²/x²]` lacks `y/x`; `(x^{2d−1}y)² ∈ 𝔦^{2d}`, `x^{2d−1}y ∉ 𝔦^d`. All charts normal, `(x,y)^d` closed | holds; route's `x/g^d ∈ C = ⋃ 𝔦^m/g^m` checked | none |
| 6.9 Check 3: chart at `x²` | `A[𝔦/x²] = k[x,x⁻¹,y]` | `x/x² = x⁻¹`, `y/x² = y·x⁻²`; `x` a non-constant unit, so not a polynomial ring over `k` | true | none |
| 10.4 (a) `S⁻¹(A:M) = (S⁻¹A : S⁻¹M)` | `M = 0`; `M = A·m₁ + ⋯ + A·m_r` | `K = K`; a common `s` with `s x m_i ∈ A` gives `sx ∈ (A:M)` | holds; f.g. used | none |
| 10.4 (b) factorial: `(A:M) = dA`, `(A:(A:M)) = d⁻¹A` | `k[x,y]`, `M = y⁻¹(y,x)`; `k[x,y,z]/(xz−y²)`, `M = A + A·x/y`, `𝔭 = (y,z)` | `b = y`, `g = gcd(y,x) = 1`, `(A:M) = yA`, product `A`. Non-UFD: `v_𝔭(y,z,x) = (1,2,0)`, `v(x/y) = −1`, `(A:M) = 𝔭`, not principal | holds; factoriality needed | none |

- Downstream use (the sections the consumer cites), 3 clauses: ResolutionInPositiveCharacteristic §5.2, colon localises at `(A_i)_𝔭` and is `d·S`, `d⁻¹·S` over a factorial local `S` → §10.4 (a), (b); §5.3, step 1 term property and step 7 `R[M_ij t_j] = R[g_j t_j]` over local `R` with `R·M_ij` principal → §6.8 (a), (b); §5.6, step 2 normal charts of a nonzero ideal of a Noetherian domain ⇒ `𝔦^d` closed for `d ≥ N` → §6.9 (b).
- Library declarations opened at the pin:
  - `Submodule.mem_div_iff_forall_mul_mem` (`Mathlib/Algebra/Algebra/Operations.lean`);
  - `Ideal.exists_pow_inf_eq_pow_smul` (`Mathlib/RingTheory/Filtration.lean`; gives `𝔦ⁿ ∩ aA ⊆ a·𝔦^{n−k}`);
  - `reesAlgebra` and its Noetherian instance (`Mathlib/RingTheory/ReesAlgebra.lean`);
  - `IsIntegrallyClosed` (`Mathlib/RingTheory/IntegralClosure/IntegrallyClosed.lean`);
  - `UniqueFactorizationMonoid`, `DirectSum.Decomposition`.

  Duplication: no Ratliff–Rush statement, multi-Rees algebra of fractional modules or divisorial-ideal principality exists in Mathlib or Tau Ceti. `TauCeti.Iwasawa.divisorialCharIdeal` is a different object, and §9.3 (superficial elements) is a different statement from §6.9 (a).
- Citations resolved: §6.9 → IntegralClosureOfIdealsAndReductions §1.1 (on main) and its Conventions (integrally closed means `Ī = I`); §6.8 → §6.3 (b). No bare §6.8, §6.9 or §10.4 occurs in the README at `18fd259`; the only such strings are HS and EGA numbers. Placement and numbering follow the last units §6.7 and §10.3.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 18 `sorry` warnings, nothing else, exit 0. Dependency check: `depcheck: 70 roadmaps, 258 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18fd259ddd45`. No file changed outside the pull request's own folders; no hidden characters or HTML comments in the added lines; metadata has `core = true`.
- Title and description against the head: the description lists this folder among the supplier additions, "new sections at the end of a layer … nothing else in those folders changes". The head agrees: README only, three sections, no list line, no Lean change.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.9 | IntegralClosureOfIdealsAndReductions §1.1 | yes, on main | yes: `Ī` is an ideal of integral elements; "integrally closed" is `Ī = I` in its Conventions | — |

Overlap check: read IntegralClosureOfIdealsAndReductions (main), LocalUniformization (main and its §2.6 added by this pull request), DeformationAndDerivedPatchingAlgebraPartII (main), and the open SchemeAndStackFoundations, DeformationAndDerivedPatchingAlgebra and NormalizedLinksAndModelFunctions. Of the objects the change adds, only the chart `A[M/g]` also appears elsewhere. LocalUniformization §2.6 defines it for submodules, as notation for its blow-up points, and §6.9 (b) uses the same subring for ideals. It is a one-line definition with no shared result. The added results are owned here. Earlier shared objects and their owners are unchanged from the previous review. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 6 passages compared with 6 texts, none shared. The passages are the statements and routes of 6.8, 6.9 (a), 6.9 (b), 10.4 (a), 10.4 (b) and the 6.9 Checks. The texts are HS Lemma 8.5.8 and Definition 5.6.2, Lipman §6, and the OAI26lib files NormalCenter.lean, PolarIdeals.lean and IdealClosure.lean. An 8-word overlap check of all added lines against those texts and CoxEnvelope.lean, RationalExtension.lean and Factorial.lean found 0 shared runs. Largest share is huneke-swanson, about 147 of 172 locators. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the valuative criterion and Rees valuations (Layers 7, 12) underlie Temkin's normalized blow-ups (2023, A.1.2) and Lipman's complete ideals (1969, §§5–6); Layer 13 is Rees's and Böger's multiplicity theorems (Huneke–Swanson 2006, Ch. 11). §6.9 (a) is Ratliff–Rush stability of large powers (1978), as Rossi–Swanson (arXiv math/0209308, Remark 1.1) attribute it. These rest on the README and those texts.

Scope: mainstream mathematics — headline targets from Huneke–Swanson, Integral Closure of Ideals, Rings, and Modules (Cambridge Univ. Press, LMS Lecture Note Ser. 336, 2006; title page of the cached copy); the added sections are standard commutative algebra, §6.9 (a) being Ratliff–Rush, Indiana Univ. Math. J. 27 (1978) (venue from HS's bibliography); no source author matches the pull request's author.

## Not verifiable

- Ratliff–Rush 1978 itself was not opened. §6.9 (a) is attributed to it only through Rossi–Swanson, arXiv math/0209308, Remarks 1.1–1.2, read on the arXiv HTML page. The section cites no source and its route was checked step by step.
- The seeded-sample targets (5.2, 6.6, 6.7, 7.1, 7.2, 7.4, 8.1–8.3, 9.1, 9.5, 10.2, 12.5, 12.8, 12.10) lie in untouched text that the change does not affect, and were not re-read.

## Source issues

- none

## For the human reviewers

- none
