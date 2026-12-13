# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #5289 at b9c2d6d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `cc87d72`, and a check of the title and description against this head. The change repairs the carried correction: the overview, §§RD.2.31–RD.2.33, the proof sketch of §RD.2.31 and the scope paragraph on NoncommutativeAndEquivariantIwasawa now say that the roadmap extends §F.6.2's local monodromy theorem to imperfect residue fields only, which is right because the Frobenius lifts of §RD.0.5 are the overconvergent lifts of §F.6.2. The description states this change and agrees with the head. No finding; one small correction and one format note, neither blocking. Nothing is left for a human to decide.

## C01 — The supplier's table of consumers still credits this roadmap with the monodromy theorems "for general Frobenius lifts"

A reader who comes to this roadmap from NoncommutativeAndEquivariantIwasawa is told something this README no longer says. The row for this roadmap in the table after §F.6.3 there (on `main`; this pull request does not change that folder) lists as this roadmap's additional targets "the monodromy theorems for general Frobenius lifts and imperfect residue fields with nearly finite separable covers", while the scope paragraph here (the entry on §§F.6.1–F.6.2 under "Scope and ownership") now reads "the monodromy theorems for imperfect residue fields with nearly finite separable covers", and §RD.2.31 says the two classes of lifts are the same.

Nothing in this folder is wrong, and the row is outside this pull request. It would be brought into line by dropping "general Frobenius lifts and" from that row when NoncommutativeAndEquivariantIwasawa is next revised; alternatively the description could note the leftover in one clause.

## N01 — Step 3 of the proof sketch of §RD.7.23 is not a step of the proof

Carried over (line 14016). It records what Katz–Messing's Theorem 2 does not give; it would read better as a remark after the sketch, so that the route has two steps.

## Questions for the author

- §RD.5.118 rests on de Jong's Proposition 6.4, which I could not read (behind a paywall; no cached text quotes it). Does it assume a perfect or an algebraically closed residue field, and does it allow any Frobenius lift preserving `O_K[[t]]`, as the unit does? Unchanged since the previous three reviews.

## Previous findings

The previous review (of `cc87d72`) had no finding; its other remarks, one by one:

- C01 — repaired: lines 51–52 read "this roadmap extends that theorem to imperfect residue fields"; §RD.2.31 reads "whose overconvergent lifts are exactly the Frobenius lifts of §RD.0.5 … extends it to arbitrary `k`"; its sketch, "the remaining case of imperfect residue fields".
- N01 — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result; change |
| --- | --- | --- | --- |
| §RD.2.31, new clause: §F.6.2's overconvergent lifts are exactly §RD.0.5's lifts | `K = ℚ_p(π)`, `π² = p`, `σ_K(π) = −π`; `b = u^p + p·u^{−1}`; `b' = u^p + Σ pⁿu^{−pⁿ}` | `σ_K(π)^e = p·σ_K(unit)`, so `v(σ_K π) = v(π)`: valuation-preserving. `b ∈ R^int`, `b − u^p ∈ πR^int` on both sides. `b'`: `n/pⁿ → 0`, not in `R^int`, excluded on both | Classes coincide; none |
| §RD.2.31, closing sentence: perfect `k` is the supplier's theorem | `k` perfect, `φ(u) = u^q`, `φ(e₁) = e₁`, `φ(e₂) = qe₂`, `∇e₂ = e₁ du/u` | §F.6.2 proves quasi-unipotence "for perfect residue fields" for every such lift; filtration `⟨e₁⟩ ⊂ M`, both quotients horizontal, `L = k((t))` | Agree; none |
| §RD.2.31 proof sketch: "remaining case of imperfect residue fields", with step 5 kept | `k = 𝔽_p(s)`; a lift with `q = p²` not a square of a `p`-power lift | §F.6.2 gives nothing for imperfect `k`; Kedlaya-LMT Theorem 6.12 needs a power of a `p`-power lift; §RD.1.44 removes that | Step 5 and the citation of §RD.1.44 still needed; none |
| §RD.2.32, closing sentence: `m = 0` for perfect `k` | `k` perfect | `k^{q^{−m}} = k` for every `m`, so `K₀ = K`; §F.6.2's cover is finite separable over `k((t))` | `m = 0`, as stated; none |
| §RD.2.33, closing sentence: logarithmic horizontal basis | the rank-two module above | `∇(e₂ − log(u)e₁) = e₁ du/u − (du/u)e₁ = 0`; basis `e₁, e₂ − log(u)e₁`; §F.6.2's Check gives the same basis | Agree; none |
| Overview (lines 51–52) and scope paragraph (lines 14279–14282) | against §F.6.2 on main | §F.6.2: slopes for arbitrary `k_C`; horizontality, quasi-unipotence, finite-étale and logarithmic forms for perfect `k_C`; this roadmap adds imperfect `k` (§RD.2.30) | True of the head; supplier's consumer row differs (C01) |

The rows for untouched statements stand as in the previous review, of `cc87d72`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §RD.2.31 | NoncommutativeAndEquivariantIwasawa §F.6.2 *Field slopes and local monodromy* | yes, on main | yes: horizontality of the filtration and of the pure models, quasi-unipotence, for perfect residue fields and every overconvergent lift | lift classes compared in row 1 |
| §RD.2.32 | NoncommutativeAndEquivariantIwasawa §F.6.2 | yes | yes: a finite separable residue cover lifted to an integral finite étale Robba extension makes the module unipotent | none |
| §RD.2.33 | NoncommutativeAndEquivariantIwasawa §F.6.2 | yes | yes: adjoining the logarithm gives a full horizontal basis | none |

- Source locators checked against a text: 5, all beside changed sentences (Kedlaya-SFR line 283, Remark 2.2.5; line 429, Convention 2.3.1; line 2629, Theorem 7.2.5; Kedlaya-LMT line 127, Theorem 1.1; line 3273, the precise form that Theorem 1.1 follows from). The seeded sample names only kinds of statement; the three theorems the change touches were checked.
- Library declarations opened at the pin: none (the change names no declaration; `Suggested.lean` is unchanged).
- Cross-roadmap citations resolved: 3 (table), against NoncommutativeAndEquivariantIwasawa on main, which this pull request does not change; internal §§RD.0.5, RD.1.44, RD.2.30 exist under those ids.
- Record: 8 layers at the merge base and at the head; 0 headings removed, 6 added; this change adds or removes no heading.
- Title and description against the head: 35 + 2 + 4 + 6 + 4 + 1 = 52 declarations closed, as the title says; 24 README files and 5 `Suggested.lean` files changed, the five the description names; this folder's six new units are the six headings added; the sentences on this folder's overview, §§RD.2.31–RD.2.33, the proof sketch, the scope paragraph and the eight citations are true of the head. The description was read in full on the pull request's page.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: 14 `sorry` warnings, no error.
- Dependency check output: "depcheck: 36 roadmaps, 169 edges, 0 problem(s)"; no UPWARD or CYCLE line.
- Files changed outside the folder: only the roadmap folders the pull request names as its own. Two other open pull requests conflict with this one in other folders (AdicCoefficientsAndComparisonsPartII, AutomorphicCongruences, CstConjectureForDaggerVarieties), not in this one; two other open pull requests also add AlgebraicModuliForArithmeticGeometry §7.10.3, and the second to merge renumbers its addition and its citations.

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology and PadicHodgeTheory (main); nothing shared.

Source independence: changed passages only; 5 passages (the overview sentence, the closing sentences of §§RD.2.31–RD.2.33 and the opening of the proof sketch of §RD.2.31) compared with 2 sources (Kedlaya-LMT, Kedlaya-SFR), none shared; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The roadmap develops p-adic differential equations and rigid cohomology after Kedlaya (2001–2005); the new units supply results of Drinfeld–Kedlaya (2017), Abe–Esnault (2019), André (2002) and de Jong (1998) to the Bessel-isocrystal, potential-automorphy and pro-étale roadmaps that cite them. Rests on the README and the three sources read.

## Not verifiable

- Berthelot–Breen–Messing, Théorème 2.5.6 and Proposition 3.3.7 (step 1 of §RD.7.23): behind the publisher's paywall; unchanged since the previous review.
- de Jong, *Homomorphisms of Barsotti–Tate groups and crystals in positive characteristic*, Proposition 6.4 (§RD.5.118): behind the publisher's paywall, cited by locator alone; not read.

## Source issues

- none

## For the human reviewers

- none
