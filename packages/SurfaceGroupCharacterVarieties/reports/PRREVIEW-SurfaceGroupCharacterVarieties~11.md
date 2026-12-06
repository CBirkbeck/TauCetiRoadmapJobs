# Review of SurfaceGroupCharacterVarieties (pull request #3797 at b46e5b5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 132 lines changed since `b4d1e0b`: the Fricke–Klein presentation of the invariants of triples is now stated for scheme invariants over every commutative ring, with its relation half in `Suggested.lean` as a kernel in `O(SL₂³)`, and the two readings on points now assume an infinite field instead of characteristic zero. The mathematics of the changed passages holds: the passage from `ℚ` to `ℤ` to every ring was followed step by step against SchurWeyl §§10.8 and 10.10 as they stand, the kernel was computed in characteristic 2 and at a large prime, and the file elaborates. Accepted; no finding, no small correction, one format note (carried from the previous review), not blocking. Nothing is left for a human to decide.

## N01 — SchurWeyl §10.7 and §10.9 item 4 are cited in §§0.3 and 0.5 but are in no `*Needs:*` line, nor in the supplier contract

The paragraph before item 1 of §0.5 (line 493) cites SchurWeyl §10.9 item 4 and §10.7 for the statement over a `ℚ`-algebra, and the characteristic-zero `GL₂` step of §0.3's proof sketch (line 383) uses Sibirskii's generators, which are §10.7; the `*Needs:*` lines of §§0.3 and 0.5, the layer's Dependencies and the contract "From TauCetiRoadmap.RepresentationTheory/SchurWeyl" no longer name either (the contract's §10.7 clause went with this change). Either add "§10.7 and §10.9 item 4 (commentary and the characteristic-zero `GL₂` step only)" to the contract, or take the ten generators in that step from §10.10, as the paragraph on the relations over `ℤ` already does.

## Previous findings

- The previous report (of `b4d1e0b`) had no finding (no R01): it was an acceptance with one format note.
- N01 of that report (the `*Needs:*` line of §0.5 against its opening paragraph) — not repaired: line 546 still reads "SchurWeyl §10.9 (item 3 at `n = 2`)" while line 493 cites "§10.9 item 4, with `N(2) = 3` from §10.7". Written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| `frickeKlein` at `tripleTracePolys`, variable order | 300 random triples each in `SL₂(𝔽_1000003)`, `SL₂(𝔽_1024)`; all of `SL₂(𝔽_2)³` (216), `SL₂(𝔽_3)³` (13824) | value `0` in 300/300, 300/300, 216/216, 13824/13824; with `x_13`, `x_23` swapped `0` in 0/300 at `p = 1000003` | holds; order pinned | none |
| `ker_tripleTracePolys_eq_span_frickeKlein`, characteristic 2 and large `p` | polynomials of degree `≤ 4` and `≤ 5` in seven variables vanishing on random points over `𝔽_1024` and `𝔽_10007` | degree `≤ 4`: 330 monomials, kernel dimension 1 (both fields); degree `≤ 5`: 792 monomials, kernel 8 `= 1 + 7`, the multiples of the relation | holds | none |
| same, `R = 0`, and `R` not a domain | zero ring; route over `ℤ/4`, `k[ε]` | `R = 0`: both ideals are the whole (zero) ring; general `R`: `R ⊗ ℤ[x]/(rel) = O(SL₂³_R)^(GL₂) ⊆ O(SL₂³_R)`, so injective | holds | none |
| §0.3, relations over `ℤ` | torsion argument | `ℤ[x]/(rel)` free on `1, x_123` over `ℤ[x_1..x_23]`; kernel `⊗ ℚ` is the kernel over `ℚ`, zero; torsion in torsion-free: zero | holds | none |
| §0.3, every `R` (Koszul step) | SchurWeyl §10.8 items 2, 4 at its head | item 4: `Hⁱ(GL_n, R[M_n^m]) = 0`, `i > 0`, every `R`; three Koszul terms acyclic, so invariants exact; item 2: base change of `R[M_n^m]^(GL_n)` | holds; cited correctly | none |
| §0.3, generation over every `R` | SchurWeyl §10.10 at `m = 3` | generators `det X_i` (3), `tr X_i` (3), `tr X_iX_j`, `i<j` (3), `tr X_1X_2X_3` (1): ten; on `SL₂³` dets are 1: seven | holds | none |
| `frickeKlein_dvd_iff`, `[Infinite K]` | `K = 𝔽_q` (control); infinite `K` of characteristic `p`, imperfect | `𝔽_q`: `x_1^q − x_1` vanishes on all triples, degree 0 in `x_123`, not divisible; infinite `K`: root subgroups dense, `O(SL₂³_K)` reduced | holds; hypothesis needed | none |
| `exists_eval_eq_eval_tripleTraceCoords`, `[Infinite K]` | `𝔽_q` control: indicator of `(1,1,1)`; `SL₂` to `GL₂` in characteristic 2 | coordinates `(2,…,2)` at `(1,1,1)` and at `(s,1,1)`, `tr s = 2`: indicator not a function of them; `g = s·(s⁻¹g)` over `S[s]/(s² − det g)`, free of rank 2 | holds; hypothesis needed | none |
| The three new statements: one-tactic probe | `simp` with the definitions unfolded, `rfl`, `aesop` | none closes any of the three (unsolved goals or timeout) | not padding | none |
| §0.3 sum and product (seeded sample) | Goldman2009 (5.1.1), (5.1.2); Check triple | source: sum `t_12t_3 + t_13t_2 + t_23t_1 − t_1t_2t_3`, product as stated; triple: `13 = 8+8+9−12`, `42 = 7·6` | holds; locator right | none |
| §0.5 sentence on `ℚ`-algebras | SchurWeyl §10.9 item 4, §10.7 at its head | sections exist under those numbers; not in the `*Needs:*` line | cited correctly | N01 |

The rows of the previous review, of `b4d1e0b`, for the statements this change does not touch (§§0.1, 0.2, 0.4–0.8, the irreducibility and `GL₂` rows of §0.3) stand as they are there.

- Source locators checked against the text this round: Goldman2009 §1 (the presentation of the character ring of `F₃`, Goldman2009 lines 198–213), (5.1.1)–(5.1.3) and the equation after it (lines 2549–2580), Proposition 5.1.1 (line 2599). No locator of the README is flagged as unverified.
- Seeded sample: only §0.3 lies in the changed text; checked above. The other sampled targets are in untouched text the change does not affect.
- Cross-roadmap citations resolved at SchurWeyl's open head `062e583`: §10.8 items 2 and 4, §10.10 (`schemeMatrixInvariants_fin_two` for every `m`; restriction to `SL_n^m` surjective), §10.9 items 3–4, §10.7; its `genericTuple` and `detOneIdeal` at `m = 3`, `n = 2` are literally `genericTriple` and `tripleDetOneIdeal` here. SchurWeyl cites this roadmap's §§4.1, 7.2 and Layer 0 as a consumer only: no cycle.
- Library declarations opened at the pin: Mathlib `IsLocalization.height_map_of_disjoint` (`Mathlib/RingTheory/Ideal/Height.lean`), `MvPolynomial.aeval`, `Ideal.Quotient.mk`, `RingHom.ker`.
- Headlines: the relation half over every ring and both halves on points over infinite fields are stated; the generation half for scheme invariants over every ring is named in the module docstring as SchurWeyl's §10.10 with §10.8 item 4 and is not restated, its carrier (the scheme-invariance predicate) being that roadmap's.
- Automatic checks: all passed, rerun on this head. Dependency check: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file outside the folder changed; no layer or heading of the base removed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 32 warnings, all ``declaration uses `sorry` ``, no error, no `set_option`. `#check @name` on the eight declarations of §0.3: `genericTriple`, `tripleTracePolys`, `tripleDetOneIdeal`, `frickeKlein` keep `[CommRing R]`; the two point theorems carry `[Field K] [Infinite K]`; the kernel theorem is over every `[CommRing R]`, as the README states.
- Pull request text: it describes the presentation "over every commutative ring … through SchurWeyl §§10.8 and 10.10 and flatness over `ℤ`", names SchurWeyl as the open supplier and the roadmap as a revision adding Layer 0; no sentence is contradicted by this head.

Overlap check: read SchurWeyl (open head; §§10.6–10.11 and its scope), and the scope lines of GeometricTopologyPartII and TanglesLongKnotsAndSatellites as in the previous review; integral invariants of `2 × 2` matrix tuples and restriction to `SL_n^m`: owner SchurWeyl §§10.8, 10.10, cited here; the presentation of the invariants of triples by seven traces and one relation: owner this roadmap (SchurWeyl names it as this roadmap's §0.3). MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, MordellLawrenceVenkatesh and SurfaceBundlesAndMappingClassGroupsOfSpheres share nothing with the changed passages.

Source independence: changed passages only. 5 passages compared with 1 source (Goldman2009 §1 and §5.1), none shared beyond formulas; the new arguments (torsion-freeness over `ℤ`, the Koszul resolution, density of points) have no counterpart in it; largest share in Layer 0 Goldman2009, as counted in the previous review (10 of 21 locators); the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 0 is the `SL₂` trace calculus of Vogt 1889 and Fricke–Klein as surveyed by Goldman 2009 for trace coordinates on Fricke spaces, the rank-two case of Procesi's invariant theory of matrix tuples, now in the integral form of Donkin and Domokos–Kuzmin–Zubkov through SchurWeyl §§10.8, 10.10; §0.7 follows Macasieb–Petersen–van Luijk 2011. Rests on the README and the sources read.

## Not verifiable

- The theorems of Donkin 1992 and Domokos–Kuzmin–Zubkov 2002 behind SchurWeyl §§10.8 and 10.10 are that roadmap's sources and are not among this roadmap's texts; the citations were checked against SchurWeyl's statements at its open head, not against those papers.
- The presentation over every commutative ring and its `GL₂` form have no source locator of their own; the README says so, and they were checked by following the proof sketch and by the computations in the table.

## Source issues

- none

## For the human reviewers

- none
