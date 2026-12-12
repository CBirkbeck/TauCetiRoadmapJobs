# Review of OrbitMeasuresOnAdelicGroups (pull request #3027 at 61d121e)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/OrbitMeasuresOnAdelicGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `7b5fe43`. The change does two things: 4.1 (a) and `exists_eq_aeval_of_separable_charpoly` are now stated for every `n × n` matrix with separable characteristic polynomial, invertible or not, which repairs the one small correction of the previous review; and the citations of the centraliser theorem follow its new number, ReductiveGroups §7.5, which I read at this head and which states what 4.1 uses. No finding, no small correction and no format note: accepted. The human reviewers' decision on sections leaving the family was applied, and three facts are listed for them.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 4.1 (a), README and Lean, `g` a matrix | `n = 0`; `1 × 1`, `g = 0`; `diag(0, 1)`; `g = 0` in `M_2`; `g = 1` in `M_2`; `𝔽_2`, `X² + X + 1` | empty `y = p(g)`; `P = X` separable, `y = (b) = (C b)(g)`; `diag(a, b) = (a + (b − a)X)(g)`: `a + 0 = a`, `a + (b − a) = b`; `P = X²`, `gcd(P, P′) = X`, excluded; `P = (X − 1)²`, excluded; commutant `𝔽_4 = k[g]` | holds, singular `g` included | none |
| 4.1 (a), elaborated type | signature against README | `∀ {k} [Field k] {n} [Fintype n] [DecidableEq n] (g : Matrix n n k), g.charpoly.Separable → ∀ {y}, Commute g y → ∃ p, y = aeval g p`; no binder lost | agrees with (a) as now worded | none |
| 4.1 (a), padding probe | `simp`; `simp_all`; `exact ⟨_, rfl⟩`; `exact?` | "no progress"; "no progress"; type mismatch; no library lemma offered | not padding | none |
| 4.1 (a), consequence for `GL_n(k)` | `g` invertible, `y` invertible commuting | `y = p(g) ∈ k[g]`, `y^{−1}` commutes with `g`, so `y^{−1} ∈ k[g]`: `y ∈ k[g]^×` | holds; docstring restricts this clause to `g ∈ GL_n(k)` | none |
| 4.1 `*Corollary of:*`, §7.5 | each clause against ReductiveGroups §7.5 | smooth, reductive: (a); maximal torus ⇔ `α(s) ≠ 1`: (d); connected if derived group simply connected: (c); defined over `k`: (e) | each clause is stated there | none |
| 4.1 `*Origin:*` (sample) | Steinberg1965 lines 198–227 | 2.7 (a): `G_x°` connected reductive of rank `r`; 2.8: generators; 2.11 (a) ⇔ (b) ⇔ (e) | supported | none |

The rows of the previous review for the untouched statements (4.1 (b), 2.6, 3.4a, the headlines not statable) stand as in the previous review, of `7b5fe43`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 (and the Summary, Conventions, Layer 4 opening, Scope, supplier contracts) | ReductiveGroups §7.5 | yes, "7.5 Centralizers of semisimple elements" in Layer 7 | yes: (a), (c), (d), (e) over an algebraically closed field, every characteristic | §7.1 at this head is "Borel subgroups and maximal tori"; no citation of §7.1 remains in the folder |
| 4.1 (b), `*Needs:*` | ReductiveGroups §9D.1 | yes, "9D.1 Unitary groups of Hermitian spaces" | yes: `U(V)` and its points over an `F`-algebra | unchanged |

- Source locators checked against the text (3, in the changed target): Steinberg1965 2.7 (a), 2.8, 2.11 (lines 198–227).
- Library declarations opened at the pins: Tau Ceti `TauCeti/LinearAlgebra/Matrix/Charpoly/Separable.lean` (diagonalisation statements only, no commutant statement); no file of Mathlib or Tau Ceti states that the commutant of a matrix with separable characteristic polynomial is `k[g]`.
- Cross-roadmap citations resolved at this head (2): ReductiveGroups §7.5 and §9D.1; ReductiveGroups `Suggested.lean` has `reductive_identityComponent_centralizer` and `geometricallyConnected_centralizer_of_simplyConnected`.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`. Nothing changed outside `TauCetiRoadmap/`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 68).
- Description read against the head: its paragraph on this roadmap says "an `n × n` matrix `g` over a field `k`" and "ReductiveGroups §7.5", as the head has them.

Overlap check: read AdelicAlgebraicGroups, HermitianFormsAndLattices, ThetaKernelsForUnitaryDualPairs (the results list is empty); owners as in the previous review: AdelicAlgebraicGroups §§2.6 and 3.4a own the general theorems behind 2.6 and 3.4a, ReductiveGroups §7.5 the general centraliser theorem, HermitianFormsAndLattices (a consumer) `τ(U(V)) = 2` and Siegel's main theorem; nothing shared with ThetaKernelsForUnitaryDualPairs.

Source independence: changed passages only; 3 passages compared (the added sentence of 4.1 (a), the docstring of `exists_eq_aeval_of_separable_charpoly`, the `*Origin:*` of 4.1) with 1 source (Steinberg1965), none shared; largest share Oesterle1984, 14 of 31 citations of printed sources; contents not compared, since no layer is added, removed or reordered.

Research link: 2.6 and 3.4a are the Tamagawa-measure comparisons of Weil (1961), Oesterlé (1984) and Sansuc (1981) that HermitianFormsAndLattices uses for `τ(U(V)) = 2` and Siegel's main theorem; 4.1 is the case of Steinberg's centraliser theorem (1965) used in Alpöge's formal proof of GRH for Dirichlet L-functions (2026). Rests on the README, Oesterle1984 and Steinberg1965.

## Previous findings

- C01 — repaired: 4.1 (a) says "this holds for every `n × n` matrix `g` over `k` with separable characteristic polynomial, invertible or not", and the Lean theorem takes `g : Matrix n n k`.

The previous review had no finding (R) and no format note.

## Not verifiable

- Tate 1950, §§4.3–4.4; Weil 1961, Chapter II, §2.4; Platonov–Rapinchuk–Rapinchuk 2023, Theorem 3.71: books not among the texts held for this roadmap; I did not look elsewhere.
- Weil 1965, Proposition 6 and §§42–43: recorded as uncertified (paywalled), cited by its locator.
- The `*Method of the formal proof:*` paragraphs of 2.6 and 3.4a: statements of [FormalProof] were read at the named commit by the previous review, not their proofs; untouched by this change.

## Source issues

- none

## For the human reviewers

- Decision applied: the former 4.1 (a)–(e) is ReductiveGroups §7.5 (a)–(e) with its Checks, and its two Lean theorems are in ReductiveGroups `Suggested.lean` (lines 373, 391); 4.1 keeps its id, narrowed to the `GL_n` and unitary case.
- One clause of the former 4.1 (e), `F(C_G(s)°) = C_G(s)°` for a Frobenius or Steinberg endomorphism fixing `s`, is a target nowhere; DeligneLusztigTheory asserts it in its Layer 1 notation (README line 73) and still lists this roadmap as its consumer (line 1063).
- 3.4a *tamagawa-central-induced-quotient* is labelled "adapted"; its formula is the case of Sansuc1981, Cor. 10.5 (10.5.1), p. 77, with an induced torus as kernel. Scope and ownership says no general roadmap states it.
