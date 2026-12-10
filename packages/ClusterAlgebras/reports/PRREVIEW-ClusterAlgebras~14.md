# Review of ClusterAlgebras (pull request #5070 at 08f564c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `b21ed19`. Accepted: no finding. The new definition of cluster monomials relative to `S⊆J` in §1.3, the generation statement for `A_S`, its `I=K`, `u=1` case and the reference to it from §1.6 were computed on degenerate cases and compared with the four definitions the description cites (FZ IV 7.1, FWZ §1.2, KKKO §5.1, GHKK 4.8), which are the cases `I=K`, `S=∅`, `S=∅`, `S=J` as claimed. There is one small correction, not blocking: an untouched sentence of §5.2 that the new definition leaves without its `S`. Nothing is left for a human to decide.

## C01 — "The same for cluster monomials" in §5.2 no longer says which cluster monomials lie in which ring

Before this change a cluster monomial was `∏ x_{i;t}^{a_i}` with `a:K→ℕ`, so the third theorem of §5.2 (line 2792), "the same for cluster monomials", had one reading. Now a cluster monomial is relative to `S`, and the first bullet it refers to names two rings. Read against the first of them, the sentence fails for `S≠∅`: with no mutable index, one frozen `z` and `S=J`, `M(−e)=z⁻¹` is a cluster monomial relative to `S` and is not in `ℕ[z]`. The intended pairing is true: `M_t(a)=M_t(a|_K)·z^{a|_J}` up to a power of `u`, and `z^{a|_J}∈ℕ[z_f][z_r^{-1}:r∈S]`.

Would the sentence say it: "the same for cluster monomials relative to S, in `ℕ[z_f][z_r^{-1}:r∈S][x_{i;s}^{±1}]`, and under L7a's …". The seed-t monomial of the second paragraph of §5.2 (mutable exponents nonnegative, frozen exponents arbitrary) is then the case `S=J`, and could be called so.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §1.3 cluster monomials relative to `S` lie in `A_S` | `Λ(e₁,e₂)=1`; `s∈S` | `M(e₁+e₂)=u⁻¹X₁X₂`, `u∈Rˣ`; `M(e_s)M(−e_s)=u^{−Λ(e_s,e_s)}M(0)=1`, so `M(−e_s)=z_s⁻¹` | in `A_S`; scalar is a unit of `R` (§0.4) |
| §1.3 they generate `A_S` | generators of `A_S` | `x_{k;t}=M_t(e_k)`, `z_j=M_t(e_j)`, `z_s⁻¹=M_t(−e_s)`, all admissible exponents | holds |
| same, `K=∅`, one frozen `X` | `S=∅`; `S=J` | `{X^n:n≥0}` generates `Z_v[X]`; `{X^n:n∈ℤ}` generates `Z_v[X^{±1}]` | equals the Check of §1.6 |
| wrong variant: mutable exponents only | `K=∅`, one frozen `z` | monomial set `{1}` generates `R`, but `A_∅=R[z]` | excluded by the generation statement |
| wrong variant: all frozen exponents free, `S=∅` | same | `z⁻¹` would be a monomial; `z⁻¹∉A_∅=R[z]` | excluded |
| §1.3 case `I=K`, `u=1` | `J=S=∅` | `M(a)M(b)=M(a+b)`, so `M_t(a)=∏M_t(e_i)^{a_i}`, `a:K→ℕ`; no `Λ=0` needed | the formula of `main` |
| same, rank one, zero matrix | `x'=2/x` | monomials `x^n`, `(2/x)^n`; no mixed product | FZ IV Definition 7.1 (line 1463) |
| §1.6 quantum cluster monomials | ordinary quantum seed, `S=∅` | `M_t(a)`, `a∈ℕ^I`: KKKO §5.1 (line 1620), exponents in `ℤ_{≥0}^J` | agree |
| description: `S=∅` is FWZ | FWZ §1.2 (line 364) | monomials in cluster and frozen variables of one extended cluster | agree |
| description: `S=J` is GHKK | GHKK Definition 4.8 (line 1867) | `z^m`, `m=Σa_if'_i`, `a_i≥0` for `i∈I_uf` only | agree |
| §2.5 bar fixes cluster monomials (untouched, affected) | any `a` | `bar(X^a)=X^a` for every `a∈ℤ^I` | holds for every `S` |
| §5.2 "the same for cluster monomials" (untouched, affected) | `K=∅`, `S=J` | `z⁻¹∉ℕ[z]`, `z⁻¹∈ℕ[z][z⁻¹]` | true with matching `S`; C01 |
| §5.2 seed-t monomial (untouched, affected) | GHKK Theorem 4.9 | mutable `a_i≥0`, frozen arbitrary: the case `S=J` | consistent |

- Source locators: the changed passages carry none; 4 definitions the description cites were read at their locators (FZ IV 7.1, FWZ §1.2, KKKO §5.1, GHKK 4.8). No target of the seeded sample falls in the changed or affected text.
- Library: no declaration or mention of cluster monomials in the pinned Mathlib or Tau Ceti; `Suggested.lean` is unchanged against `main` and declares none.
- Record: 7 layers at the merge base, 7 at the head; no heading, item or Lean declaration removed.
- Cross-roadmap: no roadmap on main or open cites ClusterAlgebras §1.3 or §1.6; ScatteringDiagrams lists cluster monomials as out of its scope.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 12 warnings, all `declaration uses sorry`, no error. Nothing changes outside the folder.
- Previous review: accepted with no finding, so nothing to recheck. The eight other open pull requests that touch this folder merge cleanly with this head.
- Overlap check: read LogCalabiYauPairs, ScatteringDiagrams; nothing shared (the list by results is empty).

Source independence: changed passages only; 2 passages compared with 4 sources, none shared beyond the exponent conditions; largest share GHKK, 26 of 121 locators (count of the previous review; the change adds none); contents not compared, since the change adds, removes and reorders no layer.

Research link: The roadmap builds Fomin–Zelevinsky cluster algebras with coefficients (2007), Berenstein–Zelevinsky quantum cluster algebras (2005) and the Gross–Hacking–Keel–Kontsevich theta-function positivity of cluster monomials (2018); the changed definition is the object of GHKK Theorem 4.9. Rests on the README's references and the texts read.

## Not verifiable

- The description's sentence on two reviews of a Tau Ceti pull request reading the definition both ways: that pull request is outside this repository and was not read.

## Source issues

- none

## For the human reviewers

- none
