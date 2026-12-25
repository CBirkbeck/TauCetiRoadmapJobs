# FIX-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~5

This round repairs the design after the review `REV-DESIGN-RicciFlatManifoldsAndSpecialHolonomyDictionary~4`.
There was one review. It has one finding, numbered F01 in its list (its summary and adversarial table
call it R01), three small corrections (C01–C03) and one format note (N01). It also repeats one
question for the author.

Files changed:

- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/README.md`
- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/design/plan.json`
- `packages/RicciFlatManifoldsAndSpecialHolonomyDictionary/sources.toml`

## F01 (P2) — applied

Old (§9.6, "The instance of sheaf moduli"): "For a complex lifting datum of `M_H(v)`, the transported
form satisfies the same relation". New: "For a complex lifting datum of `M_H(v)` whose complex fibre is
of K3^[n]-type (§9.3), the transported form satisfies the same relation". Two sentences follow. The
first names one such datum, Charles's relative moduli space. The second says that any other datum gets
the constant of its own fibre. §9.3 is added to the Needs line.

**Verification.** The finding holds.

- A complex lifting datum asks only that the complex fibre be IHS. The target of §9.6 gives
  `∫ α²ⁿ = c_f q_f(α)ⁿ`, where c_f is the Fujiki constant of that fibre.
- Charles's form q_C satisfies `∫ α²ⁿ = c_K q_C(α)ⁿ` with `c_K = (2n)!/(n! 2ⁿ)` (Cha16, Theorem 2.4
  (iii), eq. (2.1); Cha16 line 206). Both use the same trace, so `c_f q_fⁿ = c_K q_Cⁿ`.
- q_f is nondegenerate of rank `b₂ ≥ 3`, so it is irreducible over `ℚ̄_ℓ`. Hence `q_C = u q_f` and
  `c_f = uⁿ c_K`, with u an ℓ-adic unit, since both forms are primitive.
- Nothing among the stated inputs forces `uⁿ = 1`. The README therefore claimed more than its inputs
  give, for every n ≥ 2.
- For n = 1 the old claim was already true: an IHS surface is a K3 surface, which is of K3^[1]-type
  by the cited fact of §9.3. So for n = 1 the new hypothesis holds automatically, consistent with the
  first Check of §9.6.

**The instance is a datum of the restricted kind.** I read Cha16, Proposition 1.5 (Cha16 lines
128–135) and the proof of Theorem 2.4 (Cha16 lines 243–260). For k algebraically closed of positive
characteristic, X lifts with H and `c₁(v)`.

- **R and its residue field.** The lift lives over the spectrum S of a discrete valuation ring, finite
  flat over `W(k)`. That ring is complete, hence henselian. Its residue field is k, because k is
  algebraically closed.
- **𝔛.** The relative moduli space `M_H(𝒳, v)` is smooth over S (Muk84, Theorem 1.17, quoted there)
  and projective (Lan04, quoted there). Its special fibre is `M_H(v)`.
- **The complex fibre.** It is a moduli space of stable sheaves on a projective complex K3 surface.
  That is IHS and deformation equivalent to the Hilbert scheme of n points of the surface (Cha16, lines
  243–246, through O'G97 and Huybrechts's theorem on birational hyperkähler manifolds).

So the datum is of K3^[n]-type in the sense of §9.3. This is the same lift through which Charles proves
(2.1) in general ("lifting as before by Proposition 1.5", Cha16 line 260).

**Which of the review's two forms I chose.** The review offered two wordings: restrict the datum, or
keep every datum and name the fibre's constant. I used the first (the review's "smallest change") and
added the second's content as a sentence. The section therefore says what holds for every datum and
what holds for one of K3^[n]-type. It asserts no independence.

**The same pattern elsewhere.**

- **Other sentences.** I searched the README and the plan for every other use of the K3^[n] constant
  with ℓ-adic or lifted forms. §9.4's third Check is about manifolds of K3^[n]-type and is correct as it
  stands. The Summary does not state the constant.
- **Consumer line.** The Downstream consumers line for Cha16, Section 3 now reads §§9.2–9.4 and 9.6,
  because the instance uses §§9.3 and 9.4. The plan's consumer entry was changed the same way.
- **Needs and Dependencies.** §9.3 was added to the Needs line of §9.6, the Layer 9 Dependencies
  paragraph and the prerequisites of plan target 9.6. This makes no cycle: §9.3 needs §9.1 and
  suppliers only, and the section check confirms it.
- **Plan target 9.6.** Its statement now says that the constant is that of the complex fibre, and
  `(2n)!/(n! 2ⁿ)` for a fibre of K3^[n]-type. Its locator adds Proposition 1.5 and the proof of Theorem
  2.4.
- **Sources.** The Cha16 locator in `sources.toml` gained "Proposition 1.5" and "and its proof".

## Small corrections and format notes

All four are applied. None is disputed.

- **C01, applied.** §8.1's route now reads "from a tubular neighbourhood of S (GeometricTopology §1.5)
  whose normal bundle is trivial". GeometricTopology §1.5 was added in five places: the Needs line of
  §8.1, the Layer 8 Dependencies paragraph, plan target 8.1 (prerequisite), the plan's GeometricTopology
  supplier entry, and the scope list. The GeometricTopology contract line names the section and
  `TauCeti.SmoothEmbedding.exists_diffeomorph_normalBundle_subset`.
  - On main, GeometricTopology §1.5 records that theorem: the whole normal bundle of a smooth embedding
    between finite-dimensional boundaryless manifolds, with M Hausdorff and second countable, is
    diffeomorphic to an open neighbourhood of the image.
  - At the pin the theorem is in `TauCeti/Geometry/Manifold/TubularNeighborhood/Existence.lean`, line
    70, in namespace `TauCeti.SmoothEmbedding`.
  - GeometricTopology is on main and already a supplier (§§1.3, 3.1).
- **C02, applied.** The first Check of §8.1 now reads "a general pencil of quartic surfaces (C and the
  member S over ∞ smooth)". It adds what fails otherwise: a singular base curve gives a singular
  blow-up, and a singular member over ∞ gives no smooth K3 fibre there. Plan test `P3` follows.
  - §8.2's second Check needs no change, because it cites "the building block from ℙ³ of §8.1".
- **C03, applied.** §8.2's cited fact now keeps the filed conjunction: under full holonomy SU(3) and V
  from a building block (semi-Fano blocks among them), N is primitive of signature `(1, rk N − 1)`.
  The sources are now split:
  - the signature and non-degeneracy come from CGN25, discussion after Definition 2.2 (CGN25 lines
    455–457, which say nothing about primitivity);
  - primitivity is CHNP15, Definition 3.5 (iii), a hypothesis on building blocks (CHNP15 line 874).
- **N01, applied.** I rewrapped the lines the note names:
  - §5.3 (the CGN25 Introduction sentence);
  - §8.4: the Kov03 sentence, plus the extra-twisted data and the ϑ = 0 Check, which also ran long;
  - §9.7 (the ComplexComparisonPartII Layer C-1 sentence);
  - the scope list's K3Surfaces item;
  - the K3Surfaces contract line.

  No code span is broken across a line. Three lines remain at 106 characters (Conventions on scaling,
  §9.2, §9.5); they were not named and have no break point inside a code span.

## The review's question for the author

- **Douady space.** The question was not acted on. §9.3 still defines K3^[n]-type through projective S,
  as the earlier rounds corrected it. I found no locator for the non-projective case beyond Huy99, 2.2.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §9.6 instance, K3^[n] fibre | n = 1, 2, 3 | `c_K = (2n)!/(n! 2ⁿ)`: 2/2 = 1, 24/8 = 3, 720/48 = 15; for n = 2, `∫ α⁴ = 3 q(α)²`, which is (2.1) `24 q² = 2·4 ∫α⁴` | true for a fibre of K3^[n]-type | F01 |
| §9.6, arbitrary datum | n ≥ 2, fibre IHS of unknown type | `c_f q_fⁿ = c_K q_Cⁿ` ⇒ `q_C = u q_f`, `c_f = uⁿ c_K`, u ∈ ℤ_ℓ^×; `uⁿ = 1` not derivable | old claim unsupported; new text gives `c_f` only | F01 |
| §9.6, n = 1 | IHS surface | IHS surface = K3 = K3^[1]-type (cited fact of §9.3); `c_K = 1`, q = cup product | hypothesis automatic; agrees with first Check | none |
| §9.6, Charles's lift as a datum | k = k̄, char p | S = Spec of a DVR finite over `W(k)`: complete ⇒ henselian; residue field k; `M_H(𝒳, v)` smooth, projective; fibre over ℂ ≃ moduli of sheaves on `𝒳_ℂ`, deformation equivalent to `𝒳_ℂ^[n]`, n = (v² + 2)/2 | a datum of K3^[n]-type | F01 |
| §8.1 route | S a fibre of f | `N_S = O_Z(S)|_S = f*O(1)|_S ≅ O_S`; tube ≅ `S × D²`; `S × (D² ∖ 0) ≅ ℝ_(>0) × S¹ × S` by `(r, θ) ↦ (−log r, θ)` | true, through GeometricTopology §1.5 | C01 |
| §8.1 first Check | general pencil ⟨F, G⟩; singular C | Z = `{sF = tG} ⊂ ℙ³ × ℙ¹`; C a (4, 4) complete intersection, `deg K_C = 4·16 = 64`, g = 33; `H³(Z) ≅ H¹(C) ≅ ℤ⁶⁶`; `−K_Z = 4H − E`, E-coefficient −1 ⇒ primitive; at x ∈ Sing C, ∇F(x) ∥ ∇G(x), so `s∇F − t∇G = 0` for some [s:t]: Z singular there | building block exactly in the general case | C02 |
| §8.2 cited fact | the ℙ³ block; `2ℤ ⊂ ℤ` | `N = ℤ H|_S ≅ ⟨4⟩`, rk 1, signature (1, 0) = (1, rk N − 1); H|_S primitive: `H = kD` ⇒ `k² D² = 4` with D² even ⇒ k = 1; `2ℤ ⊂ ℤ` has quotient ℤ/2, not primitive | conjunction true for blocks; CGN25 gives signature only | C03 |
| §5.3, §8.4, §9.7, contracts (rewrap) | the old and new text, word by word | the old and new text have the same words; no code span is broken across a line | text unchanged | N01 |

## Checks run

**Dependency check** (`gate --candidate … --only RicciFlatManifoldsAndSpecialHolonomyDictionary`), exit 0:

```
candidate: RicciFlatManifoldsAndSpecialHolonomyDictionary is not in the merge order yet; checked as if placed after HyperkahlerAndQuaternionKahlerGeometryDictionary (the intake inserts it when its design is accepted)
depcheck: 113 roadmaps, 514 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line.

**Section check** (`gate --sections …`), exit 0:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HyperkahlerAndQuaternionKahlerGeometryDictionary (#6774 at dcb1c3c); LengthSpacesAndPointedLimitsDictionary (#6314 at 53b7c0e); MinimalModelProgramDictionary (#6482 at 392e33b)
sections: 0 finding(s) against 6c5cf4c4e2d9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Other checks.**

- **Plan.** `validate_plan` reports no problem: 9 layers, 31 targets, 92 tests, 5 gaps (5 for
  suppliers). The counts and the `gaps` entries are unchanged.
- **`sources check`** on `sources.toml`: 0 problems.
- **`roadmaps resolve`** on the README: no cross-roadmap citation and no Lean name found nowhere. I
  checked the newly backticked Tau Ceti name by grep at the pin, as above.
- **Gate failures.** The brief listed none.
- **Lean.** A design has no `Suggested.lean`, so nothing was elaborated and there was no `#check`
  comparison.

## For the maintainer

- **Other roadmaps.** No other roadmap cites this one, and no section id or Lean name changed.
- **New supplier citation.** GeometricTopology §1.5 is on main and is a section of an existing
  supplier. No other supplier was added, and the planned additions (`gaps`) are unchanged.
- **Ownership.** The repair adds no construction. Tubular neighbourhoods are cited to GeometricTopology
  §1.5 and Tau Ceti, not restated.
- **Sources.** No source was fetched. Only the Cha16 locator grew, to include Proposition 1.5 and the
  proof of Theorem 2.4.
- **Suspicious text.** None was found in the review or the sources.

## Filed text

| Filed entry | Where | Status |
| --- | --- | --- |
| Polarising lattice | §8.2 | reworded (C03). The cited fact now states the filed conjunction "under the usual hypotheses (full SU(3) holonomy, semi-Fano building blocks) it is primitive of signature (1, rk N − 1)", with each half on its own locator. The earlier text had "or" between the hypotheses. Check 2 (the ℙ³ block, via §8.1, now a general pencil) is otherwise unchanged. |
| Beauville–Bogomolov–Fujiki form (the ℓ-adic part) | §9.6 | same. The filed text asks to keep "the data and any independence assertion explicit". F01 changes the design's added sentence on sheaf moduli, which now claims the K3^[n] constant only for data whose complex fibre is of K3^[n]-type. No filed wording changes. |

## Beyond the filed text

- §9.6: the K3^[n]-type condition on the datum, Charles's relative moduli space as an instance
  (Cha16, Proposition 1.5 and the proof of Theorem 2.4), and the sentence on other data.
- §8.1: the citation of GeometricTopology §1.5, and the general-pencil condition in its first Check
  with the two failures.
