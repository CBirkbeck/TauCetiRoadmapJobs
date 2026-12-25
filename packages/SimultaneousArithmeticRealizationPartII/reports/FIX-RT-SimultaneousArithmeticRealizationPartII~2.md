# FIX-RT-SimultaneousArithmeticRealizationPartII~2

Repair of red-team round 2 (passes a and b) of `packages/SimultaneousArithmeticRealizationPartII`. Both passes accept the roadmap and raise no finding: pass a has one small correction (C01) and one format note (N01), pass b two small corrections (C01, C02). Pass a's C01 overlaps both corrections of pass b, so the three are settled together below. All four are applied, none disputed. The sections "For the human reviewers" were read, and nothing was changed because of them.

## RT-SimultaneousArithmeticRealizationPartII~2a/C01, RT-SimultaneousArithmeticRealizationPartII~2b/C01, RT-SimultaneousArithmeticRealizationPartII~2b/C02 (small correction) — applied

Old → new: needs of 1.1 add PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIV §2.2; 3.8 adds ActivationOfProjectedProducts 3.7, 3.8, 4.11; 6.18 adds ActivationOfProjectedProducts 3.7; 6.19 adds PressureLawsAndTaggedPacketsPartIV §5.11 (also cited at its route). The Layer Dependencies match. In the contracts, "WAPI (§2.1)" moves out of "Named in Conventions only" to its own line: "§2.1: WAPI, the hypothesis of the last clause of 1.1(f)(ii)".

Evidence, read at the heads the section check reads:
- PressureLawsAndTaggedPackets §2.1 ("The world rules") defines WAPI as the conjunction of the world rules and the tag rule at every scene and every prime. 1.1(f)(ii) holds "under WAPI" for kits with an estate, and its route says the same, so WAPI is a hypothesis of a statement, not a name used in the Conventions only.
- PressureLawsAndTaggedPacketsPartIV §2.2 defines kits, the setup of a kit, estates (the item "Hot labs, watching and estates") and traffic (the item "Traffic"). These are the objects 1.1(f)(ii) quantifies over. No own need of 1.1 reaches that section.
- 3.8(c) assumes "τ is good for U" and that f and g are live at U, and it bounds H_τ(U; output(f, g)). The Notation and the contracts place these in ActivationOfProjectedProducts 3.7 (traces, feet, good for), 3.8 (live signals) and 4.11 (H_τ). 3.8 had no own need and no citation of that roadmap.
- 6.18 defines a frame as a trace of lab(r) with an exact test for which it is good, which is ActivationOfProjectedProducts 3.7. Its only own need, 4.10, does not reach 3.7.
- PressureLawsAndTaggedPacketsPartIV §5.11 ("Fresh sector desks") defines the fresh sector reel, promotes it to a ready reel and calls the result the fresh sector station. The route of 6.19(a) takes a fresh seat of that station. Of the two repairs pass b offers, the first is taken because it is how 4.12 cites the same station. The facts the route uses of the station (typed on J, open at cap(r, J)) still come from ActivationOfProjectedProductsPartII 2.6(c) and 4.16(c), as before.

Pattern, searched over every section, needs line, Dependencies paragraph and contract line:
- The Conventions paragraph "What carries depth" said that no world rule or estate occurs in a statement of this part. 1.1(f)(ii) makes that false. It now reads: "No prism statement or zero of a zeta function occurs in a statement of this part, and world rules and estates occur only in the last clause of 1.1(f)(ii), which holds under WAPI (PressureLawsAndTaggedPackets §2.1) for kits with an estate and which no other statement of this part uses. Besides WAPI there, three hypotheses carry depth …". Traffic is now also listed as a hypothesis of 1.1(f)(ii).
- The same omission in other needs lines: a statement uses a supplier's notion that neither its needs line nor its own needs reach.
  - 4.10, 4.11 and 5.14 add ActivationOfProjectedProducts 5.12: permutations of roots in all three, and seats in 4.11 (a motor) and 5.14 (a mic).
  - 5.15 adds ActivationOfProjectedProductsPartII 2.8 (≡ in (a)–(c)).
  - 6.21 adds SimultaneousFeasibilityOfPricesPartII §0.5 (dust in 6.21(d)).
- Dependencies paragraphs that disagreed with their sections' needs lines: 2.5 (adds PressureLawsAndTaggedPackets §1.8 and PressureLawsAndTaggedPacketsPartV §1.1), 3.9 (adds ActivationOfProjectedProductsPartII 4.14 and 4.15) and 4.11 (adds ActivationOfProjectedProducts 3.8).
- Scope and ownership: the bullet for PressureLawsAndTaggedPackets now names WAPI and §2.1.
- The use lists of the contracts follow: PressureLawsAndTaggedPacketsPartIV §2.2 (1.1(f)), ActivationOfProjectedProducts §3.7 (3.8, 6.18) and §5.12 (4.10–4.12, 5.14), ActivationOfProjectedProductsPartII §2.8 (5.15), SimultaneousFeasibilityOfPricesPartII §0.5 (6.21(d)).
- Checked and left alone:
  - 3.7, 4.12 and 5.17 use traces, live signals and τ + s, but each reaches them through its own need of 3.6.
  - "their ears are colorful" in 4.10(b). The contracts place colorful signals in ActivationOfProjectedProductsPartII 3.12, but 4.10's route (and the filed route) derives the claim from the closure of typed signals in 2.6(b), and the filed needs list no §12. That supplier has no text that could settle which of its sections states it, so the needs line is left as filed.

## RT-SimultaneousArithmeticRealizationPartII~2a/N01 (format note) — applied

Old → new: τ+{w}, τ + {w} and start{w} become τ+{root w}, τ + {root w} and start{root w} (15 places: 3.6(a), (b), the route of (b) and the Check on rate 0; 3.7(a), (c) and the route of (a); 4.12(b) and its route; the remark closing 4.13). start{z} and start{w, z} in the route of 4.13(d) become start{root z} and start{root w, root z}, and τ+{ω} in the route of 6.19(a) becomes τ+{root ω}. The `Suggested.lean` docstring's restatement of 4.12(b) changes the same way.

Evidence: the Notation defines τ + s and start(s) for a root set s (ActivationOfProjectedProducts 4.9). 5.17(b) and the route of 3.7(b) already wrote τ + {root x} and start{root z}. No statement changes meaning: each enlargement is by the start trace of the seat's one root, and the hypotheses keep root(w) ∉ roots(τ). With the new form, the fourth sentence of 3.6(a) is literally the second sentence at s = {root w}, B = w@0, g = w. The old form needed {w} to be read as {root w}. No form `{w}`, `{z}`, `{ω}` or `{w, z}` remains in the README or the Lean file.

## Checks

**Elaboration.** `lake env lean packages/SimultaneousArithmeticRealizationPartII/Suggested.lean`, run from the content checkout, before and after the docstring change: exit 0, no output (2.5 s). The file declares nothing, so the `#check @` comparison has no declaration to compare. Only its module docstring changed (the N01 notation in the restatement of 4.12(b), with the two lines rewrapped).

**Dependency check** (`gate --depcheck … --movable`):

    depcheck: 130 roadmaps, 614 edges, 0 problem(s)

No UPWARD, CYCLE or moved line.

**Section check** (`gate --sections`; the pull-request numbers are left out of the quotation):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (at 4300cfd); PressureLawsAndTaggedPacketsPartIV (at 9924448); PressureLawsAndTaggedPacketsPartV (at aa68aba); SimultaneousFeasibilityOfPricesPartII (at 2c424ca); PressureLawsAndTaggedPacketsPartII (at b8bf580); SimultaneousFeasibilityOfPricesPartIII (at cd8f9a2)
    sections: 0 finding(s) against ce88cf7c3c92 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The newly signed citations (PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIV §2.2 on 1.1 and §5.11 on 6.19, SimultaneousFeasibilityOfPricesPartII §0.5 on 6.21) resolve. The citations of ActivationOfProjectedProducts and ActivationOfProjectedProductsPartII are written without a section sign, as the Conventions fix for the three suppliers that have no text. Neither check reads them, which the second package repair settled as not actionable in this package.

**Needs against Dependencies.** A scratch comparison of every needs line with its layer's Dependencies sentence finds no difference, except where the sentence summarises in words ("its clause (f) alone needs …", "the same sections of …", "the cited sections of …").

## Supplier citations of the changed sections

Changed sections: 1.1, 3.8, 4.10, 4.11, 5.14, 5.15, 6.18, 6.19 and 6.21 (needs lines), and 3.6, 3.7, 4.12, 4.13 and 6.19 (notation). Every citation on their needs lines gets one row. For an unchanged signed citation, the heading was checked at the head and the contents are as both passes of round 2 read them.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | unchanged; heading "Reads, tests and recoverability": reads, tests, exact reads and ≤ |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes, at its open head | yes | unchanged; flows, contexts, Dom, requests and rebates |
| 1.1 | PressureLawsAndTaggedPackets §1.8 | yes, at its open head | yes | unchanged; the flow laws |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | unchanged; setups and desks |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | added: defines WAPI as the conjunction of the world rules and the tag rule at every scene and prime, the hypothesis of the last clause of (f)(ii) |
| 1.1 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | unchanged; Grading with the clauses (f)(i) uses |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | added: defines kits, the setup of a kit, estates ("Hot labs, watching and estates") and traffic, the objects of (f)(ii) |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | unchanged; clause (a): flow laws for every kit, Grading from traffic, traffic from an estate under WAPI |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, at its open head | yes | unchanged; decks and their operations |
| 1.1 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, at its open head | yes | unchanged; rank, entropy and data processing |
| 3.6 | ActivationOfProjectedProducts 1.1 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.6 | ActivationOfProjectedProducts 1.2 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.6 | ActivationOfProjectedProducts 3.7 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.6 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.6 | ActivationOfProjectedProducts 4.9 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.6 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.6 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.6 | ActivationOfProjectedProducts 5.13 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, at its open head | yes | unchanged; the bounce, read at m = b = 0 in (b) |
| 3.6 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | unchanged; reads of pairs |
| 3.7 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.7 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.7 | ActivationOfProjectedProducts 5.13 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.7 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.7 | ActivationOfProjectedProductsPartII 4.15 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.7 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §1.3 | yes, at its open head | yes | unchanged; trampolines and err = ℓ + 3ε |
| 3.8 | ActivationOfProjectedProducts 3.7 | no: no text on main, at an open head or in the merge order | not verifiable | added (traces and feet: "τ is good for U" in (c)); settled as not actionable in this package in the second package repair |
| 3.8 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order | not verifiable | added (live signals in (c)); settled as not actionable in this package in the second package repair |
| 3.8 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order | not verifiable | added (H_τ in (c)); settled as not actionable in this package in the second package repair |
| 3.8 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.8 | ActivationOfProjectedProductsPartII 4.14 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.8 | ActivationOfProjectedProductsPartII 4.15 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.8 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.8 | SimultaneousArithmeticRealization 1.1 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.8 | SimultaneousArithmeticRealization 2.7 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 3.8 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.10 | SimultaneousFeasibilityOfPricesPartII §0.1 | yes, at its open head | yes | unchanged; grids, shapes, labels and the coordinate bijection |
| 4.10 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.10 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order | not verifiable | added (permutations of roots in (b)); settled as not actionable in this package in the second package repair |
| 4.10 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.10 | ActivationOfProjectedProductsPartII 2.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.10 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.10 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.10 | SimultaneousArithmeticRealization 2.9 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.10 | SimultaneousArithmeticRealization 2.10 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.11 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.11 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order | not verifiable | added (seats (a motor) and permutations of roots in (a)–(b)); settled as not actionable in this package in the second package repair |
| 4.11 | ActivationOfProjectedProductsPartII 2.9 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.11 | ActivationOfProjectedProductsPartII 3.13 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.11 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.12 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.12 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.12 | ActivationOfProjectedProducts 5.13 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.12 | ActivationOfProjectedProductsPartII 1.2 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.12 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.12 | ActivationOfProjectedProductsPartII 4.15 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.12 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.12 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, at its open head | yes | unchanged; defines the fresh sector station (a ready reel, so a station on α); openness is taken from ActivationOfProjectedProductsPartII 4.16(c) |
| 4.12 | SimultaneousArithmeticRealization 2.10 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.12 | SimultaneousArithmeticRealization 2.11 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 4.13 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, at its open head | yes | unchanged; dust = 1/H and fee(v) = dust + v/G^64 in (a) |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes, at its open head | yes | unchanged; machines, Works, Forward and Active |
| 4.13 | ActivationOfProjectedProductsPartII 2.9 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.14 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order | not verifiable | added (seats (a mic) and permutations of roots in (a)–(b)); settled as not actionable in this package in the second package repair |
| 5.14 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.14 | ActivationOfProjectedProductsPartII 2.9 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.14 | ActivationOfProjectedProductsPartII 3.13 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.14 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.14 | SimultaneousArithmeticRealization 1.2 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.14 | SimultaneousArithmeticRealization 1.6 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.14 | SimultaneousArithmeticRealization 2.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.14 | SimultaneousArithmeticRealization 2.11 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.15 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.15 | ActivationOfProjectedProductsPartII 2.8 | no: no text on main, at an open head or in the merge order | not verifiable | added (≡ in (a)–(c)); settled as not actionable in this package in the second package repair |
| 5.15 | ActivationOfProjectedProductsPartII 3.12 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.15 | ActivationOfProjectedProductsPartII 3.13 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 5.15 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.18 | ActivationOfProjectedProducts 3.7 | no: no text on main, at an open head or in the merge order | not verifiable | added (traces and "good for" in the definition of a frame); settled as not actionable in this package in the second package repair |
| 6.18 | ActivationOfProjectedProducts 3.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.18 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.18 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.19 | ActivationOfProjectedProducts 4.11 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.19 | ActivationOfProjectedProducts 5.12 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.19 | ActivationOfProjectedProductsPartII 2.6 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.19 | ActivationOfProjectedProductsPartII 2.8 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.19 | ActivationOfProjectedProductsPartII 2.9 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.19 | ActivationOfProjectedProductsPartII 3.12 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.19 | ActivationOfProjectedProductsPartII 4.16 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.19 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, at its open head | yes | added: defines the fresh sector station whose fresh seat the route of (a) takes; its openness and type come, as before, from ActivationOfProjectedProductsPartII 2.6(c) and 4.16(c) |
| 6.19 | SimultaneousArithmeticRealization 2.10 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.19 | SimultaneousArithmeticRealization 2.11 | no: no text on main, at an open head or in the merge order | not verifiable | settled as not actionable in this package in the second package repair |
| 6.21 | SimultaneousFeasibilityOfPricesPartII §0.5 | yes, at its open head | yes | added: dust = 1/H in (a), the constant of 6.21(d) |

## The adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| "What carries depth", first sentence | every statement and route mentioning WAPI, estates, prisms or zeta zeros; 2.5(d) | WAPI/estate in statements: only 1.1(f)(ii) (its route repeats it). Prism and WAPI elsewhere: only the chain under Downstream consumers, Scope and contracts. 2.5(d) uses 1.1(f)(i) with the traffic of a rolling theater, not the estate clause | new sentence true; old one false at 1.1(f)(ii) | reworded |
| "What carries depth", the three hypotheses | users of each | activation inequality: 3.7, 3.8(c), 4.12(b), 4.13(c)–(d), 5.17(b). Ready: 3.9(c), 5.17. Traffic: 1.1(f)(ii), 2.4(b), 2.5(d) | true with 1.1(f)(ii) added to traffic | 1.1(f)(ii) added |
| 1.1 needs | the chain of (f)(ii): a kit with an estate under WAPI | §2.1 (WAPI) → PressureLawsAndTaggedPacketsPartIV §2.3(a) (traffic, then Grading) → (f)(i). Objects: kit, setup, estate, traffic of its §2.2 | needs now cover the statement | §2.1, §2.2 added |
| 3.8 needs | (a), (b) against (c) | (a) n ≤ k ≤ H² and (b) val ≥ (1 − ℓ − s²)·xCap are on reals and the problem's data. (c) uses "good for", "live" and H_τ: three notions, three sections | needs now cover (c) | 3 ids added |
| 6.18 needs | the definition of a frame | trace τ of lab(r) good for Γ: ActivationOfProjectedProducts 3.7. Live, ⇝, H_τ: 3.8 and 4.11, already cited | covered | 3.7 added |
| 6.19(a) route with §5.11 | the station's facts the route uses | openness: mass(J)·log #R·n/Z(r) = mass(J)·log #R/E(r) = cap(r, J), as n/Z(r) = 1/E(r) (Notation). §5.11(a) is not used, so the estate clause of that section does not enter | route unchanged in content | citation added |
| 4.10, 4.11, 5.14 needs | permutations π of roots; seats | 4.10(b): closure under permutations of roots. 4.11(a), (b): motor = seat, T_(π·w)(f ∘ π) = (T_w f) ∘ π. 5.14(a), (b): mic = seat, O_(π·w)(f ∘ π) = (O_w f) ∘ π. Their own needs (3.9, 4.10) do not reach ActivationOfProjectedProducts 5.12 | covered | 5.12 added |
| 5.15 needs | (a)–(c) | each states an agreement ≡ up to a transparent signal; no own need | covered | ActivationOfProjectedProductsPartII 2.8 added |
| 6.21 needs | 6.21(d) at s = 10^(−6) | s^5 + s² ≈ 1.0·10^(−12) ≤ 2s² = 2·10^(−12) ≤ s^(1/10^4) ≈ 0.99862 ≤ 1/H (H^10000 ≤ 1/s, (F2)); dust = 1/H is SimultaneousFeasibilityOfPricesPartII §0.5(a) | covered; constant unchanged | §0.5 added |
| N01 in 3.6(a) | s = {root w}, B = w@0, g = w in the second sentence | H_(τ+{root w})(A + w@0; (f, w)) = H_τ(A; f) + H_(start{root w})(w@0; w) = H_τ(A; f) + rate(p) | the fourth sentence is the second, literally | notation |
| N01 in the route of 4.13(d) | 4.12(b) at τ = start{root z}, U = z@0, roots distinct | start{root z} + {root w} = start{root w, root z} (disjoint root sets, 3.6(c) fourth bullet); bound vol a ≤ H(…) + 2·vol(a)/N unchanged | consistent | notation |
| N01 in the route of 6.19(a) | ω a fresh seat off roots(τ) | H_(τ+{root ω})(Γ + ω@0; (x, ω)) = H(x) + cap(r, J) by 3.6(a) at rate cap(r, J) | consistent | notation |

## Notes for the maintainer

- No id, heading or Lean name changed. SimultaneousArithmeticRealizationPartIV, which cites this roadmap at its open head, cites nothing that changed meaning. `additions.json` (the one record, 2.24, a section of this roadmap), `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged.
- The citations of the three suppliers without a text (SimultaneousArithmeticRealization, ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII) stay unsigned, under the Conventions. The 8 ids added for two of them are invisible to both checks, as the existing ones are.
- When ActivationOfProjectedProductsPartII has a text, the place of "colorful" (its 2.6 or its 3.12) should be checked against 4.10(b) and the needs line adjusted if needed.
- The question of round 1, pass a, about where the type and openness of fresh sector stations are stated, is unchanged. The new citation of PressureLawsAndTaggedPacketsPartIV §5.11 on 6.19 is for the definition only, as on 4.12.

## Beyond the filed text

- Needs lines carry more than the filed needs:
  - PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIV §2.2 on 1.1;
  - ActivationOfProjectedProducts 3.7, 3.8 and 4.11 on 3.8;
  - ActivationOfProjectedProducts 5.12 on 4.10, 4.11 and 5.14;
  - ActivationOfProjectedProductsPartII 2.8 on 5.15;
  - ActivationOfProjectedProducts 3.7 on 6.18;
  - PressureLawsAndTaggedPacketsPartIV §5.11 on 6.19;
  - SimultaneousFeasibilityOfPricesPartII §0.5 on 6.21.
- Each is a definition its section's statement or route uses, as the evidence above shows.
- The Conventions paragraph on what carries depth names the WAPI clause of 1.1(f)(ii), which is itself beyond the filed text.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | how carried |
| --- | --- | --- |
| preamble "Deep terms" | Conventions, "What carries depth" | corrected: RT-SimultaneousArithmeticRealizationPartII~2b/C01. Filed: "No world rule, prism statement, estate or zero of a zeta function occurs in this part's files". Now: no prism statement or zero of a zeta function occurs in a statement, and world rules and estates occur only in the WAPI clause of 1.1(f)(ii). The filed sentence was true of the filed text; the clause added as 1.1(f)(ii) makes it false |
| §1 | 1.1 | same statement; needs line extended (PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIV §2.2) |
| §6 | 3.6 | reworded: τ + {root w}, start{root w} for the filed τ + {w}, start{w}; same statements |
| §7 | 3.7 | reworded: τ + {root w}; same statements |
| §8 | 3.8 | same statement; needs line extended |
| §10 | 4.10 | same statement; needs line extended |
| §11 | 4.11 | same statement; needs line extended |
| §12 | 4.12 | reworded: τ + {root w}; same statement |
| §13 | 4.13 | same statement; route and closing remark reworded with root sets |
| §14 | 5.14 | same statement; needs line extended |
| §15 | 5.15 | same statement; needs line extended |
| §18 | 6.18 | same statement; needs line extended |
| §19 | 6.19 | same statement; needs line extended and §5.11 cited at the route; τ + {root ω} there |
| §21 | 6.21 | same statement; needs line extended |
