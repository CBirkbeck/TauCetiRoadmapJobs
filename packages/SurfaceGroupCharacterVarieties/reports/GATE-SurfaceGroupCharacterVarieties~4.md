# GATE-SurfaceGroupCharacterVarieties~4: answer to the re-review request on 9e9751d

One comment (kim-em, 2026-12-05T23:45:13Z) makes one point, H01. It says that §0.3 now states the
Fricke–Klein presentation over every commutative ring (scheme invariants, through SchurWeyl
§§10.8 and 10.10 and flatness over `ℤ`), with the new Lean statement
`ker_tripleTracePolys_eq_span_frickeKlein`, and it asks for a re-review of the head. The repairs
from the re-review are commit b46e5b5 on the pull-request branch (not pushed). Line numbers refer
to b46e5b5.

## H01 (kim-em) — answered

The new statement is true and the route given for it holds, step by step, against SchurWeyl's
head. The re-review found three defects in the text around it, all repaired in b46e5b5:
- two new definitions were not named in the README;
- the point readings kept a characteristic-zero hypothesis that the new route no longer needs;
- the module docstring gave an inaccurate reason for leaving the generation half out of
  `Suggested.lean`.

**What was checked.**
- `ker_tripleTracePolys_eq_span_frickeKlein` (`Suggested.lean` lines 205–209):
  - `tripleTracePolys` lists the traces in the same order as the variables of `frickeKlein`:
    `x 0, …, x 6` are `x_1, x_2, x_3, x_12, x_13, x_23, x_123`, and the linear coefficient is
    `x 0 * x 5 + x 1 * x 4 + x 2 * x 3 − x 0 * x 1 * x 2`.
  - For `R = 0` both sides are `⊤`.
  - The values are computed in the table below.
- The route in README lines 389–398 matches what SchurWeyl's head states:
  - §10.8 item 2: invariants commute with every base change.
  - §10.8 item 4: `Hⁱ(GL_n, R[M_n^m]) = 0` for `i > 0` over every `R`, and restriction to
    `SL_n^m` is onto on invariants. The Koszul splitting of its route is the one §0.3 uses.
  - §10.10: generators `det X_i` and `tr(X_(i_1) ⋯ X_(i_k))` for `i_1 < ⋯ < i_k`. At `m = 3`
    these are the ten generators §0.3 names.
  - The `ℤ` step (torsion-free quotient, kernel killed by `⊗ ℚ`) is correct as written.
- An independent check of the kernel statement over `𝔽_2` and `𝔽_3`:
  - The six traces `x_1, …, x_23` are algebraically independent on `SL₂³` over `𝔽̄_p`: their
    Jacobian along the tangent space `{(AX, BY, CZ) : tr X = tr Y = tr Z = 0}` has rank 6 at
    points of `SL₂(𝔽_2)³`, `SL₂(𝔽_3)³`, `SL₂(𝔽_4)³` and `SL₂(𝔽_8)³`. In characteristic `p` a
    minimal relation has a nonzero partial derivative over a perfect field, so rank 6 at one
    point excludes any relation.
  - Transposition preserves the six traces and exchanges `tr ABC` and `tr ACB`. At the README
    triple these differ by `7 − 6 = 1`, a unit in every ring.
  - So a remainder `a + b x_123` in the kernel has `b = 0`, and then `a = 0`, over every field.
  - Remark, with no edit: this route goes from fields to `ℤ`, and then to every `R` because the
    cokernel over `ℤ` is torsion-free. It proves the Lean statement without SchurWeyl §10.8. The
    README's route is also valid, and `*Needs:*` lists its inputs.
- The comment's description is accurate for the README. In `Suggested.lean` only the relations
  half is stated over every ring. The generation half over every ring is in the README, as a
  corollary of SchurWeyl §10.10 and §10.8 item 4.

**Repairs (b46e5b5).**
1. *README and Lean disagreed.* `genericTriple` and `tripleDetOneIdeal` are declared in
   `Suggested.lean` (lines 183–199) but were named nowhere in the README. README lines 341–345 now
   name both. They also identify them as the generic tuple and the ideal of `SL_n^m` of SchurWeyl
   Layer 10 at `m = 3`, `n = 2`, the owner of these objects; the Lean docstrings (lines 181–182
   and 195–196) say the same. They stay local definitions because SchurWeyl's declarations are
   not at the pins, and their names are not SchurWeyl's.
2. *The point readings were narrower than their route.*
   - `exists_eval_eq_eval_tripleTraceCoords` and `frickeKlein_dvd_iff` kept `[CharZero K]` from the
     earlier characteristic-zero route. Once the kernel and the generation hold over every ring,
     density of `SL₂(K)` in `SL₂` gives both for every infinite field.
   - Old `{K : Type*} [Field K] [CharZero K]`, new `{K : Type*} [Field K] [Infinite K]`
     (lines 161 and 176), with the docstrings to match (lines 158 and 173).
   - README line 345: "Over a field `K` of characteristic zero" becomes "Over an infinite field `K`".
   - README lines 400–408 add the derivation:
     - density of `SL₂(K)` through its root subgroups;
     - a polynomial vanishing on `SL₂(K)³` lies in `(det X_i − 1)`;
     - invariance under `SL₂(K)` gives invariance under the group scheme `SL₂`, and that gives
       invariance under `GL₂` over the faithfully flat extension `S[s]/(s² − det g)`.
   - README line 352: "the reading on points fails" becomes "neither half holds on points".
   - The finite-field Check (lines 426–432) now covers both halves over every `𝔽_q`:
     - relations: `x_1^q − x_1`;
     - generation: the indicator function of `(1, 1, 1)`, which is invariant under conjugation. Its
       value differs between `(1, 1, 1)` and `(s, 1, 1)`, and all seven coordinates are equal at the
       two triples.
3. *The module docstring gave the wrong reason* (lines 34–37).
   - Old: "over every commutative ring the generation half needs SchurWeyl's scheme invariants,
     which are not at the pins".
   - New: "for scheme invariants over every commutative ring the generation half is SchurWeyl
     §10.10 at `m = 3`, restricted to `SL₂³` along §10.8 item 4, and is not restated".
   - Scheme invariance is a predicate with a real body and can be stated at the pins: SchurWeyl
     states `IsSLTupleConjInvariant` and `exists_schemeMatrixInvariants_of_isSLTupleConjInvariant`
     against the same pins. So the half is absent because it is SchurWeyl's statement at `n = 2`,
     which is the docstring's existing rule for `n = 2` cases, not because it cannot be stated.

**Two inconsistencies left in SchurWeyl, outside this pull request.** SchurWeyl's head has not
caught up with 9e9751d:
- Its §10.6 says that SurfaceGroupCharacterVarieties §0.3 consumes §10.6.
- Its ownership paragraph says that Layer 0 consumes §§10.6–10.11.

Since 9e9751d, §0.3 uses §10.8 items 2 and 4 and §10.10, and Layer 0 uses no part of §§10.6–10.7.
That is SchurWeyl's text and was not edited here.

## Suggested.lean: signatures

Six `#check @…` lines were appended temporarily to `Suggested.lean`, one for each of the six §0.3
declarations that are new in 9e9751d or changed here. They were elaborated by
`lake build TauCetiRoadmap.SurfaceGroupCharacterVarieties.Suggested` and then removed; the
committed file has no `#check`. The elaborated types:
- `exists_eval_eq_eval_tripleTraceCoords : ∀ {K} [Field K] [Infinite K] (f : MvPolynomial (Fin 3 × Fin 2 × Fin 2) K), (∀ g A, eval (g A g⁻¹ entries) f = eval (A entries) f) → ∃ P, ∀ A, eval (A entries) f = eval (tripleTraceCoords (A 0) (A 1) (A 2)) P`;
- `frickeKlein_dvd_iff : ∀ {K} [Field K] [Infinite K] P, frickeKlein K ∣ P ↔ ∀ A B C, eval (tripleTraceCoords A B C) P = 0`;
- `genericTriple : (R : Type u_1) → [CommRing R] → Fin 3 → Matrix (Fin 2) (Fin 2) (MvPolynomial (Fin 3 × Fin 2 × Fin 2) R)`;
- `tripleTracePolys : (R : Type u_1) → [CommRing R] → Fin 7 → MvPolynomial (Fin 3 × Fin 2 × Fin 2) R`;
- `tripleDetOneIdeal : (R : Type u_1) → [CommRing R] → Ideal (MvPolynomial (Fin 3 × Fin 2 × Fin 2) R)`;
- `ker_tripleTracePolys_eq_span_frickeKlein : ∀ (R) [CommRing R], RingHom.ker ((Ideal.Quotient.mk (tripleDetOneIdeal R)).comp (MvPolynomial.aeval (tripleTracePolys R)).toRingHom) = Ideal.span {frickeKlein R}`.

Each matches README §0.3: an infinite field; conjugation by `SL₂(K)`; every commutative ring for
the kernel; the same coordinate order. None of them uses the section variables. The other 47
declarations did not change, and the elaborated signatures from before this round apply to them
(none had lost a binder).

## Ownership

No new object was introduced in this round.
- `genericTriple` and `tripleDetOneIdeal` are SchurWeyl's generic tuple and ideal of `SL_n^m` at
  `m = 3`, `n = 2`, and the README now names that owner.
- No roadmap on main or in an open pull request, and neither pinned library, has the Fricke–Klein
  polynomial, the trace coordinates of triples or the kernel statement. Searched with
  `roadmaps grep` for `Fricke.Klein|frickeKlein|genericTriple|tripleTrace|invariants of triples`.
  The only other hits assign these objects to this roadmap: SchurWeyl's ownership paragraph and
  GeometricTopologyPartII's supplier contract.
- The pinned Tau Ceti has no conjugation coaction on matrix tuples or on `O(SL₂^m)`. The searches
  for `integral_trace_coordinates`, `conjCoaction` and "simultaneous conjugation" hit only files
  about permutation triples.

## Adversarial pass (statements added or changed in 9e9751d and here)

Exact arithmetic over `ℤ` and `𝔽_p`; `𝔽_4`, `𝔽_8` as `𝔽_2[a]/(a² + a + 1)`, `𝔽_2[a]/(a³ + a + 1)`.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `ker_…_frickeKlein`, `⊇`: Fricke–Klein polynomial vanishes on `SL₂³` | all of `SL₂(𝔽_2)³` and `SL₂(𝔽_3)³`; 500 random triples each in `SL₂(𝔽_5)`, `SL₂(𝔽_7)`, `SL₂(𝔽_1000003)` | nonzero values: 0 of 216, 0 of 13824, 0 of 500 (three times) | holds | none |
| `ker_…_frickeKlein`, `⊆`, over `𝔽_2`, `𝔽_3` | Jacobian of the six traces on the tangent space of `SL₂³` | max rank 6: at 36 of 216 points (`𝔽_2`), 5040 of 13824 (`𝔽_3`), 2049 of 3000 random (`𝔽_4`), 2565 of 3000 (`𝔽_8`); with `tr ABC` added the rank stays 6 | six traces independent; one relation | none |
| transposition separates `t`, `t'` in every characteristic | README triple | coordinates `(2,2,3,3,4,4,7)`, `t' = 6`, `t − t' = 1`; mod 2 `(0,0,1,1,0,0,1)`, `t' = 0` | unit difference | none |
| `ker_…_frickeKlein`, `R = 0` | zero ring | kernel `⊤`, `span {0} = ⊤` | holds | none |
| variable order | `tripleTracePolys` against `frickeKlein` | `x 6² − (x 0 x 5 + x 1 x 4 + x 2 x 3 − x 0 x 1 x 2) x 6 + (… − x 0 x 1 x 3 − x 1 x 2 x 5 − x 0 x 2 x 4 + x 3 x 4 x 5 − 4)` is `x_123² − P x_123 + Q` with `(u, v, w) = (x_12, x_23, x_13)` | matches | none |
| `GL₂` sum and product formulas (README lines 353–357) | 1000 random triples in `M₂(ℤ)`, entries in `[−9, 9]` | failures: 0 (sum), 0 (product) | holds | none |
| Koszul step: `det X_i − 1` regular over every `R` | each in its own four variables | constant coefficient `−1`, so no `r ≠ 0` kills it (McCoy); `O(SL₂)` free over `ℤ` | holds | none |
| `frickeKlein_dvd_iff` needs `K` infinite | `𝔽_q`, `P = x_1^q − x_1` | `P` vanishes at every point; `x_123`-degree `0` against `2`, `P ≠ 0` | fails over finite fields | `[CharZero K]` → `[Infinite K]`; Check |
| `exists_eval_eq_eval_tripleTraceCoords` needs `K` infinite | `𝔽_q`, `q = 2, 3, 5, 7`, indicator function of `(1, 1, 1)` | coordinates of `(1,1,1)` and `(s,1,1)`: `(0,…,0)` and `(0,…,0)` for `q = 2`, `(2,…,2)` and `(2,…,2)` for `q = 3, 5, 7`; indicator `1` and `0` | fails over finite fields | `[CharZero K]` → `[Infinite K]`; Check |
| `GL₂` reduced to `SL₂` over a square root of `det` | `g = diag(2, 1)` over `ℚ`, `s² = 2` | `s⁻¹ g = diag(s, s⁻¹)`, determinant `1`; scalars fix `A` | holds | proof sketch |
| `SL₂(K)` dense for `K` infinite | root subgroups `[[1,a],[0,1]]`, `[[1,0],[a,1]]`, `a ∈ K` | each `K`-point set dense in `𝔾_a`; together they generate `SL₂` (the argument of SchurWeyl §10.4) | holds | proof sketch |

## Sources

No source was fetched and no `needs-references.toml` was written. No locator changed. Goldman2009
§1, §5.1 and Proposition 5.1.1 are cited as before, and were checked in the earlier round
(Goldman2009 lines 193–217 and 2512–2881).

## Build and gate

`lake build TauCetiRoadmap.SurfaceGroupCharacterVarieties.Suggested`: `Build completed successfully
(18606 jobs)`, with 32 `declaration uses sorry` warnings and no other diagnostic.

Gate at b46e5b5: `gate SurfaceGroupCharacterVarieties: set_option=0 blob=0 latex=0 tex=0 prnum=0
sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0
no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0
empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0
stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`

Dependency check: `depcheck: 49 roadmaps, 238 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved
line.

Only an open revision defines these ids: SchurWeyl Layer 10 (§§10.8, 10.9, 10.10, 10.11, cited in
§0.3, §0.5, §§0.6 and 0.8, Layer 0's Dependencies and the SchurWeyl supplier contract). They exist
only at the head of SchurWeyl's open revision (#3794), which must merge first. This round adds no
new citation of it.
