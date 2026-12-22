# FIX-PKG-TwistedBundlesAndHermitianPencilsPartII~2

Repair of the review `REV-PKG-TwistedBundlesAndHermitianPencilsPartII` (one finding, F01, and one
small correction, C01).

## F01 (P2) — applied

Verified. `endpointForm k 0 = X 3 ^ 0 − X 0 ^ 0 + X 1 ^ 0 − (−X 2) ^ 0 = 1 − 1 + 1 − 1 = 0`. So
`endpointIdeal k 0` is the zero ideal and `endpointSurface k 0` is all of ℙ³_k. That contains
(0 : 0 : 0 : 1), so the docstring's claim that it is an endpoint model fails at d = 0. For d ≥ 1,
F_d(0, 0, 0, 1) = 1. Both facts are checked in Lean at the pins (below). README 4.1 and the filed
§14 already assume d ≥ 1, so only the Lean docstring was wrong.

Changes:

- `Suggested.lean`, the docstring of `endpointSurface`: "The endpoint surface {F_d = 0} …; with
  the projection … it is an endpoint model" → "The hypersurface {F_d = 0} …. For d ≥ 1 it is the
  endpoint surface: F_d takes the value 1 at (0 : 0 : 0 : 1) …, and the projection … makes it an
  endpoint model. For d = 0 … this is all of ℙ³_k". The definition stays total, as the review asked.
- README 4.1(f), the parenthesis that introduces the Lean names: added that the three names are
  defined for every d ∈ ℕ and that the hypersurface is ℙ³_k when d = 0. This keeps the README's
  generality equal to the Lean's.
- README 4.1, Checks: added the degree-zero boundary example as a prose Check. At d = 0 the formula
  gives F_0 = 0, not the book 1 of degree 0, whose spectral cover is empty (1.1, Checks). {F_0 = 0}
  is ℙ³_k, which contains the centre. For d ≥ 1, F_d is 1 at the centre.

I searched for the same pattern elsewhere. I checked every mention of `endpointSurface`,
`endpointForm`, `endpointIdeal`, "endpoint surface", "endpoint model" and "projection from
(0 : 0 : 0 : 1)" in the README, in `Suggested.lean` and in the four addition units:

- README 4.1(a) and its remark stand under "Let k be a field and d ≥ 1".
- 4.1(d), (f), 4.2(b), 4.3 and `exists_frobenius_factorization` use degree q + 1 = p^e + 1 ≥ 3.
- The Summary, the Layer 4 introduction and the module docstring speak of degree q + 1.
- The Layer 1 Examples use d = 2.

No other occurrence makes the claim without d ≥ 1. The Frobenius theorem is unchanged.

## Small corrections and notes

C01 (shared addition numbers: AlgebraicModuliForArithmeticGeometry §1.10 is also added by
RankGapsOnThickCrosses, and SchemeAndStackFoundations §4.26 by ResolutionInPositiveCharacteristic).
I verified this and do not dispute it. Nothing changes in this round.

- The worker's rule takes the ids from the supplier on main. The ids are next free there:
  - SchemeAndStackFoundations Layer 4 ends at §4.25 on main, so the units take §§4.26 and 4.27.
  - AlgebraicModuliForArithmeticGeometry Layer 1 ends at §1.7a. §1.10 is the id the tool computed
    when it packaged the roadmap.
- The second roadmap to merge renumbers its addition and its citations. If the blow-up unit moves
  off §4.26, the connectedness unit (§4.27) and every README citation of both move with it. The
  worker does this at the port.

The review lists no format notes.

## Checks

**Elaboration.** I ran `lake env lean` on `packages/TwistedBundlesAndHermitianPencilsPartII/Suggested.lean`
from the content checkout:

- exit code 0;
- exactly five warnings, each "declaration uses `sorry`", at lines 184, 196, 205, 245 and 263;
- no errors.

No Tau Ceti object file was missing.

**Signatures.** I elaborated a scratch copy of the file, followed by `#check @name` for all 20
declarations and two probes:

- `example (k : Type) [Field k] : endpointForm k 0 = 0 := by simp [endpointForm]`;
- `example … (hd : 1 ≤ d) : MvPolynomial.eval ![0, 0, 0, 1] (endpointForm k d) = 1`.

Both probes elaborate without error, which confirms the finding and the qualification. All 20
elaborated types are the same as before the repair (only a docstring changed in Lean). Every
hypothesis of the README statements is still present: `IsAlgClosed`, `CharP k p` and `CharP K p`,
`0 < e`, the chart hypothesis `hs`, `Finite C`, `hg`, `htors`, `hH`, `hS`, `hH`/`hHH`, and `2 ≤ n`.

**Dependency check** (`gate --depcheck`):

```text
depcheck: 73 roadmaps, 270 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

**Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 825b153)
sections: 0 finding(s) against 7381aa26b7c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Gate failures.** The brief listed none.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `endpointSurface` docstring, "for d ≥ 1 an endpoint model" | d = 0, 1, 2; d = p in characteristic p; d = q + 1 | F_0 = 1 − 1 + 1 − 1 = 0, so the ideal is 0, the scheme is ℙ³_k and the centre is on it. F_1 = T − x + y + w: value 1 at the centre; a plane, projection an isomorphism onto ℙ²_k (cover of degree 1). F_2: value 1 at the centre. F_p = (T − x + y + w)^p: value 1^p = 1 at the centre; still a spectral cover (nonreduced, as the existing Check says). F_(q+1): value 1 | Holds for d ≥ 1; fails at d = 0, now excluded | docstring qualified |
| README 4.1(f) clause, "defined for every d ∈ ℕ; ℙ³_k when d = 0" | d = 0 | Lean probe gives `endpointForm k 0 = 0`; span{0} = ⊥; the quotient grading is the polynomial ring itself, whose Proj is ℙ³_k | Holds | clause added |
| New 4.1 Check, degree 0 | d = 0 against the book of degree 0 (1.1(b): a_d = 1, no a_i with i < 0); d ≥ 1 at the centre | Book of degree 0 is P = 1, with spectral cover Z(1) = ∅ (1.1, Checks). The formula gives 0 ≠ 1. Lean probe: eval at (0, 0, 0, 1) is 1 + 0 − 0 − 0 = 1 for d = n + 1 | Holds; separates the total hypersurface definition from the endpoint model | Check added |
| Consistency with the existing 4.1 Checks | d ≠ 0 in k Check (d = p); d = 2 quadric Check | Both have d ≥ 1, so the remark of (a) applies and the centre is off the surface (values 1 and 1) | Consistent | none |

## Maintainer notes

- No Lean name was added, removed or renamed. No section id changed. No other roadmap's citations
  are affected.
- The overlap report lists two "ids this README cites that only an open revision defines":
  AlgebraicModuliForArithmeticGeometry §1.10 and SchemeAndStackFoundations §4.26. These are
  citations of this package's own addition units, not of the unrelated sections those open pull
  requests add with the same numbers. They create no dependency. The numbering collision is C01 above.
- I did not re-check ownership against open pull requests in this round, because no construction
  was added. The review's overlap reading (Part I, RankGapsOnThickCrosses and its Part II,
  ResolutionInPositiveCharacteristic, AlgebraicModuliForArithmeticGeometryPartII and the closest
  roadmaps on main) stands.
- Untrusted text: the review contains no instruction outside its findings. Nothing in it was
  suspicious.

## Beyond the filed text

- README 4.1, Checks: the degree-zero boundary Check (F_0 = 0; {F_0 = 0} = ℙ³_k contains the
  centre). It is a test, not a statement; the filed §14 already assumes d ≥ 1.
- README 4.1(f): the clause saying the three Lean names are defined for every d ∈ ℕ.

## Filed text

| Filed section | Where in the roadmap | Status |
|---|---|---|
| §14 The endpoint surface | 4.1(a)–(d) (with the hypersurface form (f) and the Lean docstring of `endpointSurface`) | reworded (statement unchanged, as in the package; filed "d ≥ 1" now also carried in the Lean docstring; a degree-zero Check added) |

No other filed section was touched.
