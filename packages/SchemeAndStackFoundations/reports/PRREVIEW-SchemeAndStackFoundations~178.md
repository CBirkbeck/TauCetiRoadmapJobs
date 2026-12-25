# Review of SchemeAndStackFoundations (pull request #7690 at 02752b8)
**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `adf8bb9`, and of the pull request's title and description against this head. The two edits, both in §4.26, are correct: clause (a) now restricts its minimal-prime and radical statements to exponents `eᵢ ≥ 1`, which is what the previous review asked for, and the route and the *Needs:* line name Tau Ceti's `exists_stalkIdeal_eq_span` with its namespace, where the declaration is at the pin. No finding. Accepted, with two small corrections (one on the description, one on untouched text) and one format note, none blocking; the question left to the human reviewers is unchanged.

## C01 — The description's list of pull requests that append another §0.32 or §4.26 leaves out two

The description says "Other open pull requests append differently titled sections under the same two ids of SchemeAndStackFoundations" and then names #7685, #7710 and #4629 for §0.32 and #7915 for §4.26. At their heads two more do the same: TwistedBundlesAndHermitianPencilsPartV (#8268) adds "### 0.32 Frobenius through a thickening" and "### 4.26 Deformation with fixed determinant", and DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589) adds "### 4.26 Bertini theorems through a rational point and over finite fields". Both conflict with this pull request in this README.

Adding those two to the paragraph would make it complete; what it says of the renumbering (the later of two to merge renumbers its addition and the citations in ResolutionInPositiveCharacteristic) holds for them as well. The rest of the description's account of this folder (two sections appended at the ends of Layers 0 and 4, nothing else changed) agrees with the head: 113 insertions, no deletion, no Lean declaration touched.

## C02 — Untouched text: `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §4.17 does not name the Tau Ceti declarations that now realise its carriers

§4.17 records its carriers under this roadmap's own names. The pinned Tau Ceti has the same structure and definitions in `TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`: `AlgebraicGeometry.Scheme.SNCData`, its `stratum` and `divisor`, `SNCData.IsTransverse` and `AlgebraicGeometry.Scheme.IdealSheafData.IsStrictNormalCrossings`. §4.26 calls the object "a transverse datum of §4.17 (Tau Ceti's `AlgebraicGeometry.Scheme.SNCData` …)", so a reader meets two names for it. A separate pull request could add an `*In Tau Ceti:*` line to §4.17; this text is not part of the change, and a repair of this review leaves it alone.

## N01 — The *Needs:* line of §0.32 names only the last lemma of its route

The route also uses that the spectrum of a localization is a monomorphism, the map `Spec 𝒪_{X,x} → X` (Mathlib's `AlgebraicGeometry.Scheme.fromSpecStalk`) and that a flat local homomorphism is faithfully flat (Mathlib's `Module.FaithfullyFlat.of_flat_of_isLocalHom`). Naming them on the line would spare an implementer the search.

## Previous findings

- The review of `adf8bb9` raised no finding (no R item). Its remarks that did not block:
- C01 (other pull requests append another §0.32 and §4.26) — partly repaired: the description now states it and names #7685, #7710, #4629 and #7915; #8268 and #8589 are missing. Written again as C01.
- C02 (4.26(a) needs every exponent at least one) — repaired: "for `n ≥ 1` with every `eᵢ ≥ 1` the minimal primes of `(x₁^{e₁} ⋯ xₙ^{eₙ})` are exactly the `(xᵢ)` and its radical is `(x₁ ⋯ xₙ)`".
- C03 (§4.17 names no Tau Ceti declaration) — not repaired, untouched text not of this pull request: written again as C02.
- N01 (*Needs:* of §0.32) — not repaired: the line still names `AlgebraicGeometry.Flat`, `…isIso_of_surjective_of_mono` and `Scheme.Hom.stalkMap` only. Written again as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.26(a), minimal primes and radical, as changed | `k[x,y]_(x,y)`, `e = (2,1)`, `(1,1)`; `n = 1`, `e = 3`; a DVR, `(π^e)`; the excluded `e = (1,0)` | `(x²y)`: minimal primes `(x), (y)`, radical `(xy)`; `(x³)`: `(x)`, `(x)`; `(π^e)`: `(π)`, `(π)`; `e = (1,0)` gave `(x)` alone, now outside the clause | holds | none |
| §4.26(a), divisor clause (unchanged, after the semicolon) | `𝔟𝔠 = (x²y)`; `𝔟𝔠 = (x)` with `e = (1,0)`; `n = 0` | `𝔟 = (xᵃyᵇ)`, `a ≤ 2`, `b ≤ 1`; `𝔟 = R` or `(x)`, `f = (0,0)` or `(1,0)`; `𝔟 = R` | holds for `eᵢ ≥ 0`, as (c) and (d) use it | none |
| Uses of (a) in the routes of (b) and (c) | converse of (b): `∏ fᵢ`; (c): `I_y` monomial | exponents all `1` in (b); `eᵢ ≥ 1` in (c) by the definition of monomial; `J_y` uses the divisor clause only | every use inside the stated range | none |
| Route of (b), converse, and *Needs:*: `exists_stalkIdeal_eq_span` | the declaration at the pin | `theorem exists_stalkIdeal_eq_span (hC : C.IsTransverse) (x : X) [IsRegularLocalRing (X.presheaf.stalk x)]`, inside `AlgebraicGeometry.Scheme` › `SNCData` › `IsTransverse`; gives `fᵢ ∈ m`, independent cotangent classes, divisor stalk `(∏ fᵢ)` | name and namespace as the text says | none |

The rows for the statements the change does not touch stand as in the previous review, of `adf8bb9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.26 | SchemeAndStackFoundations §4.17 (its own) | yes | yes: transverse data and strict normal crossings divisors | no other roadmap is cited by the changed section |
| §4.26 | Tau Ceti `AlgebraicGeometry.Scheme.SNCData.IsTransverse` and `exists_stalkIdeal_eq_span` in its namespace | `TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean` | yes: local equations, part of a regular system of parameters, product generating the divisor's stalk | asks `IsRegularLocalRing` at the point; `Y` regular gives it |

- Scope of the change: 7 insertions and 7 deletions in §4.26 of the README; no section, target, source, layer or Lean declaration added or removed; no file outside the pull request's five folders changed against `main`.
- Library declarations opened at the pin: 1 (`exists_stalkIdeal_eq_span`, with its enclosing namespaces).
- Overlap: headings `### 0.32` and `### 4.26` read at the heads of #7685, #7710, #7915, #8268 and #8589; the head of #4629 was not available to read, and the description's account of it is taken from the previous review.
- Automatic checks: `depcheck: 130 roadmaps, 638 edges, 0 problem(s)`; `sections: 0 finding(s) against 18fd259ddd45`; no supplier gap; no fingerprint of this folder changes; `lake env lean` on the unchanged `Suggested.lean` exits 0 with 66 warnings, all `declaration uses 'sorry'`.
- Seeded sample: none of the fifteen targets lies in the changed passages.
- Title and description: read against the head; the one sentence that is incomplete is C01. The title names the roadmap the pull request adds, and the description names this folder as a supplier addition.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations, VirtualFundamentalClassPartII; nothing shared (none of the three states a flat-monomorphism criterion or monomial ideals along a strict normal crossings divisor, the objects of the changed §§0.32 and 4.26).

Source independence: changed passages only; 2 passages compared with 1 source (the reworded clause of 4.26(a) and the sentence naming `exists_stalkIdeal_eq_span`, with the docstrings of Tau Ceti's `NormalCrossings/Strict.lean`), nothing shared beyond what the mathematics forces; the changed passages carry no source locator; the arrangement was not compared, no layer being added, removed or reordered.

Research link: §4.26 is the boundary condition of log resolution (given ideals monomial along a strict normal crossings boundary) that ResolutionInPositiveCharacteristic states in its (R)_k and takes from openai/math; §0.32 is the local form of Stacks 025G (Lazard 1969) used in its sections 9.1–9.2. Rests on that roadmap's README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for §4.26's condition `SNC(D, M)` and clause (c), carried by openai/math. §0.32 is Lazard, Bull. SMF 97 (1969), IV Prop. 2.4, read on Numdam. The field is mathematics; no cited author or owner is the pull request's author; both sections rest directly on pinned declarations.

## Filed text

Filed text: none found.

## Not verifiable

- The head of #4629 (its §0.32 on G-rings under strict henselization, as the description gives it): no copy of that head was available to read in this round.
- de Jong 1996, 2.3–2.4, which §4.17 cites and §4.26(b) compares with: settled as uncertified, the text was not read.

## Source issues

- none

## For the human reviewers

- §4.26's condition `SNC(D, M)` and clause (c) have openai/math as their only source; the Scope line applies decision 1 to these two statements, added to SchemeAndStackFoundations, whose own headlines that collection does not carry.
