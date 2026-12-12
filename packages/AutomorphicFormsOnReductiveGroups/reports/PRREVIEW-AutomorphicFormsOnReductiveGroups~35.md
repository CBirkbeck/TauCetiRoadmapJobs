# Review of AutomorphicFormsOnReductiveGroups (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `a918dfc` found no finding. The one changed sentence, in the paragraph on downstream consumers, now says that AutomorphicSpectralTheory §§7.0b and 7.3 (rather than §7.0b alone) import §2.6's archimedean unitary dual and divides the additional targets between the two sections; both sections at this head say exactly that. The two small corrections and the format note of the previous review are carried unchanged, none blocking. One point is left to the human reviewers, as before.

## C01 — Two declaration names in §5.6 are not in the pinned Tau Ceti

§5.6 (line 864, and again in the EtaleCohomologyFoundations contract at line 1420) asks the implementer to "Instantiate `ContinuousRep.exists_stable_lattice_iff` … and `nonempty_iso_genericFibre`". Neither name exists at the pin, so a reader who searches for them finds nothing. What the pin has is `TauCeti.ContinuousRep.exists_stable_lattice` and `Subgroup.isCompact_closure_iff_exists_stable_lattice` in `TauCeti/RepresentationTheory/Continuous/StableLattice.lean`, and the generic-fibre comparison as data, `TauCeti.GaloisLattice.IntegralModel.genericFiberIso`, in `TauCeti/RepresentationTheory/Continuous/IntegralModel/Basic.lean`. Replacing the two names by these makes the sentence resolvable.

## C02 — The two supplier gaps the roadmap has on main can be closed by citation

The README still carries `gap:banach-gfinite-density` and `gap:reductive-enveloping-centers`, with the contract lines "What CompactGroups must provide" and "What LieHighestWeight must provide" (lines 1428 and 1430). Both are on main already, so this is one remark and does not block. For the first, the pinned Tau Ceti has the predicate and submodule in `TauCeti/RepresentationTheory/GFinite.lean` and the density theorem `dense_gFiniteSubmodule` in `TauCeti/RepresentationTheory/Compact/GFiniteDensity.lean`: cite these (the README writes `gFiniteSubmodule_dense`) and drop the gap wording. For the second, LieHighestWeight §9.2 exists and is already cited by §2.2's `*Needs:*` line: if it states all that line 1430 lists, cite it alone; otherwise state the missing part there as a new section at the end of its Layer 9, in this pull request, and cite it.

## N01 — The letter `E` changes meaning within §7.5a

In §7.5a's first paragraph (line 1325) `E` is "a field of characteristic zero with an involution `c`"; in §7.4 and in §7.5a's second paragraph `E` is a finite extension of `ℚ_ℓ`. Another letter for the field with involution would remove the clash.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 (previous) — not repaired: lines 864 and 1420 still name `ContinuousRep.exists_stable_lattice_iff` and `nonempty_iso_genericFibre`; written again as C01.
- C02 (previous) — not repaired: lines 1428 and 1430 still read "What CompactGroups must provide" and "What LieHighestWeight must provide"; written again as C02.
- N01 (previous) — not repaired: line 1325 still has `E` "a field of characteristic zero with an involution `c`"; written again as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §2.6 `archimedeanUnitaryDual` (unchanged; the statement the changed sentence cites): Speh blocks `u(δ,r)`, complementary pairs `0<β<1/2`, products exhaust the unitary dual | `GL₁(ℝ)`; `GL₂(ℝ)`; `β=1/2`; `L=ℂ` | `m=1`: only `u(χ,1)=χ`, the unitary characters. `m=2`: `χ₁×χ₂`, discrete series, `u(χ,2)=χ∘det`, `χν^β×χν^(−β)`: Bargmann's list. `β=1/2` reducible, its unitary quotient `χ∘det` already `u(χ,2)`. `ℂ`: `δ` only on `GL₁` | stands |
| Changed sentence: "§§7.0b and 7.3 import §2.6 … nonarchimedean unitary classification (§7.0b) … cyclic lifting, prescribed globalization … Shintani comparisons, including `ℂ/ℝ` (§7.3)" | AutomorphicSpectralTheory at this head and on main | §7.0b *Unitary induction classification*: finite places constructed there, real/complex "supplied by AutomorphicFormsOnReductiveGroups §2.6". §7.3: Speh lifting formula, globalization of prescribed `δ`, normalized operators, `ℂ/ℝ` named; "§2.6 is the sole owner" | true on both sides |

The rows for untouched statements stand as in the previous review, of `a918dfc`.

The changed passage is in the downstream-consumer paragraph; no `*Needs:*` line changed. Its citations:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (line 1388) | AutomorphicSpectralTheory §7.0b | yes, at this head and on main | yes: finite-place unitary induction classification as its own target; §2.6 imported in its `*Needs:*` line | — |
| Downstream consumers (line 1388) | AutomorphicSpectralTheory §7.3 | yes, at this head and on main | yes: Speh lifting, globalization, normalized-operator and archimedean Shintani comparisons "constructed here"; §2.6 imported | — |

- What changed since `a918dfc`: one sentence of `README.md` (line 1388), brought by merging main, where the same sentence stands; against main the folder's own change is unchanged (`README.md` only, 49 insertions, 6 deletions: §6.8a, §7.5a and their references).
- Cross-roadmap citations resolved: 2 (above). Ownership is consistent in both directions: §2.6 says it is the sole owner of the real and complex classification, and AutomorphicSpectralTheory §§7.0b and 7.3 say the same.
- Seeded sample: none of the 15 targets lies in the changed passage; they stand as previously reviewed. No locator is flagged unverified in the README; no source locator changed.
- Record check: 8 layers at the merge base, none removed or retitled; no heading removed; no Lean declaration changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (line 47).
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 37 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: its sentence on this roadmap (§7.5a "for every group meeting its §7.4 hypotheses, with the proof in the section") agrees with the head; the change since `a918dfc` alters nothing it describes. The quoted description is cut short, so whether it states an order against the other open pull request below could not be read.
- Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, GL2AutomorphicRepresentationsAndTransfer (main); nothing shared: the archimedean unitary dual is owned here (§2.6) and cited by AutomorphicSpectralTheory. No open pull request drops an id this roadmap cites, and this pull request drops none. Another open pull request (closing declared supplier gaps of the automorphic roadmaps) changes this README and its head conflicts with this one; whichever merges second is rebased on the other.
- Source independence: changed passages only; the one changed sentence names sections of another roadmap and cites no source; 0 passages compared, none shared; shares and contents as in the previous reviews (no layer added, removed or reordered).
- Research link: §7.5a is the duality behind Thorne (2012), Lemma 6.4, the freeness of algebraic modular forms over a diamond group ring used in Taylor–Wiles patching on definite unitary groups; §6.8a is Harish-Chandra's (1955–56) holomorphic discrete series, feeding Layer 6's coherent cohomology (Harris; Boxer–Pilloni). Rests on the README and Thorne's text.

## Not verifiable

- Harish-Chandra, *Representations of semisimple Lie groups V* and *VI*, Amer. J. Math. 78 (1956), and Knapp, *Representation theory of semisimple groups* (1986), Ch. VI, §4, Theorem 6.6: no legal open copy; as in the previous reviews, confirmed only through restatements (Taïbi; Chenevier–Lannes). Not re-read: no locator changed.
- Whether LieHighestWeight §9.2 states every item of the contract at line 1430 was not checked item by item (C02 is conditional on it).
- The pull request's description beyond the part quoted to this review.

## Source issues

- none

## For the human reviewers

- Not tested: Harish-Chandra V and VI and Knapp 1986 (`TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/README.md`, §6.8a and the references) have no legal open copy; their locators were confirmed through restatements in Taïbi and Chenevier–Lannes, not in the texts.
- No decision of the human reviewers recorded for this pull request bears on this folder; none was applied.
