# PORT-RestrictionSpacesOfStationsPartIV

- Branch: `roadmap/restriction-spaces-of-stations-part-iv`, from main at `2fbaa0e`.
- Head commit: `e5203ebd600f260ac63328f15f7feb50748a48cf` (`e5203ebd6`), "RestrictionSpacesOfStationsPartIV: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/RestrictionSpacesOfStationsPartIV/{README.md,Suggested.lean,metadata.toml}`; nothing outside the folder changed.

## Build

`lake build TauCetiRoadmap.RestrictionSpacesOfStationsPartIV.Suggested`:

    ⚠ [2699/2700] Built TauCetiRoadmap.RestrictionSpacesOfStationsPartIV.Suggested (4.4s)
    warning: TauCetiRoadmap/RestrictionSpacesOfStationsPartIV/Suggested.lean:71:8: declaration uses `sorry`
    Build completed successfully (2700 jobs).

Warning count: 1, the `sorry` of `relIndex_canonicalLattice_mul`.

## Gate

    gate RestrictionSpacesOfStationsPartIV: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)

Dependency check (`gate --depcheck … --movable`):

    depcheck: 140 roadmaps, 694 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The merge order lists this roadmap right after PressureLawsAndTaggedPacketsPartIII, its one roadmap supplier.

Section check (`gate --sections … --base origin/main`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against 2fbaa0e8bd10 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Draft pull request body

This roadmap serves three end results that the source collection's formal assemblies reach from named inputs. The zeros of the completed L-function of an elliptic curve over ℚ lie on the line Re s = 1 (ZerosOfEllipticLFunctions). The rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing). Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It reaches them through the headline of its family: every fair boat has hoisted plates satisfying the nine pages of laws. RestrictionSpacesOfStationsPartVI proves that headline after RestrictionSpacesOfStationsPartV has read the hot operations of a station as intervals between the lattices this part builds. This part, the fourth of six, builds those lattices. It works over a number field K with an embedding v : K → ℂ_p and a Witt prism at (v, J) of PressureLawsAndTaggedPacketsPartIII, and states:
- relative indices, lengths and gaps of submodules;
- counts of quotients of a commutative ring by two elements, multiplicative along bi-regular pairs;
- the localisation F = T[1/(πU)] of T = R ⊗ O_K, with its canonical, cut and relaxed lattices and its crates;
- branch powers, stitching and interpolation at nodes;
- the separated lattice, with the conductor bound p^(2m·cl)·sep(j, m) ⊆ lat(X_j^m) and the exact gap of separation m²·p^(−j)·v_p(disc K)·log p/2;
- the ratio lattice, cabins with their power lattices, and letters (matrix maps realising Galois-indexed families of matrices);
- two shifts and one realisation at two shifts;
- the lift of tensor units, with the boost of a universal order.

There are four headlines. The first, stated in `Suggested.lean`, is the index #A/(x, y) of a relaxed lattice over every commutative ring A localised away from an element. The other three are the exact gap of separation, interpolation at nodes, and the fact that a number field carrying a prism is Galois over ℚ. These three are not statable at the pins, because the prisms are in neither Mathlib nor Tau Ceti. The algebra underneath is stated for every module and every commutative ring; Mathlib's relative-index calculus, the Chinese remainder theorem and Tau Ceti's counts of quotients by a nonzerodivisor are cited, not restated.

## Roadmaps this one depends on that are still pull requests

- PressureLawsAndTaggedPacketsPartIII (sections 3.6, 3.7, 3.8 and its Conventions, read at its head `2c122f3`).

No citation of this README uses an id that only an open revision defines (overlap report: none).

## Moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form, so it is kept byte for byte:
- the two definitions the headline needs: `IsBiregularPair` and `canonicalLattice`;
- the one statable headline: `relIndex_canonicalLattice_mul` (README 2.8(e));
- a module docstring naming the three headlines that are not statable and what each lacks (the Witt prisms of PressureLawsAndTaggedPacketsPartIII §3.7).

The file has no padding, no sorry'd data, no `set_option` and no section variables. Its imports are individual Mathlib modules, all present at the pin.

Mechanical signature check: I appended `#check @` (and `#print`) for the three declarations, built once with the brief's `lake build` command, then removed the lines. The file is identical to the package's, confirmed with `cmp`. The elaborated types are:
- `IsBiregularPair : {A : Type u_1} → [CommRing A] → A → A → Prop`;
- `canonicalLattice : {A : Type u_1} → [CommRing A] → (s : A) → A → Submodule A (Localization.Away s)`;
- `relIndex_canonicalLattice_mul`. Its hypotheses are `IsBiregularPair s x`, `IsBiregularPair s y` and `IsCoprime (algebraMap A (Localization.Away s) x) (algebraMap A (Localization.Away s) y)`. Its conclusion is `(canonicalLattice s (x * y)).toAddSubgroup.relIndex (canonicalLattice s x ⊓ canonicalLattice s y).toAddSubgroup = Nat.card (A ⧸ Ideal.span {x, y})`.

Every hypothesis of README 2.8(e) is in the signature, and the generality is the same: every commutative ring, in any universe. Nothing changed.

## Supplier replacements and duplication removals

None needed in this port; nothing was deleted.

Every library name the README cites was checked at the pins, Tau Ceti `f98bd9c` and Mathlib `9a422c5`.
- Tau Ceti, all found with the statements the README uses:
  - `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors` (`TauCeti/RingTheory/Intersection/Basic.lean`);
  - `Ideal.natCard_quotient_span_singleton_mul_ideal`, `Ideal.natCard_quotient_span_singleton_mul` and `Ideal.Quotient.isLeftRegular_mk_iff` (`TauCeti/RingTheory/Ideal/Quotient/Regular.lean`);
  - `Submodule.shortExact_quotientInfSupShortComplex` (`TauCeti/Algebra/Category/ModuleCat/Quotient.lean`);
  - `IsArithFrobAt.mk_pow_smul` (`TauCeti/RingTheory/Frobenius.lean`);
  - `TauCeti.natCast_differentExponent_eq_addVal_aeval_derivative_minpoly` (`TauCeti/NumberTheory/LocalField/Different/Monogenic.lean`).
- Mathlib, all found:
  - the `Subgroup.relIndex_*` lemmas and `index_pi` (additivised, `Mathlib/GroupTheory/Index.lean`);
  - `Subgroup.Commensurable` and `Commensurable.equivalence` (additivised, `Mathlib/GroupTheory/Commensurable.lean`);
  - `RingTheory.Sequence.IsWeaklyRegular`;
  - `Ideal.mulQuot_injective`, `Ideal.exact_mulQuot_quotOfMul`, `Ideal.quotOfMul_surjective` and `Ring.ord_mul` (`Mathlib/RingTheory/OrderOfVanishing/Basic.lean`);
  - `Ideal.quotientInfRingEquivPiQuotient`, `Ideal.quotientInfToPiQuotient` and `DoubleQuot.quotQuotEquivQuotSup`;
  - `IsGalois.of_card_aut_eq_finrank`, `IsCoprime.mul_dvd` and `PadicComplex`;
  - `Algebra.TensorProduct.basis` and `NumberField.RingOfIntegers.basis`;
  - `IsLocalization.lift`, `IsLocalization.Away` and `Localization.Away`;
  - `Subring.closure`, `Subring.mem_closure`, `Subring.one_mem`, `Subring.mul_mem` and `Subring.prod_mem`;
  - `Ideal.one_eq_top`, `Ideal.pow_le_pow_right`, `Matrix.diagonal`, `Matrix.mulVec` and `Int.castRingHom`.

Supplier citations were checked against PressureLawsAndTaggedPacketsPartIII at its head:
- its Conventions define Frobenius elements at v, Frob_v and diffLog as quoted;
- §3.6(a) gives a Frobenius at v for K Galois;
- §3.7 states prisms with the conditions listed in this README's Conventions, the consequences, and PrismAPI with its clauses *fine* and *local fractions*;
- §3.8 states that PrismAPI holds.

Duplication sweep by object (`roadmaps grep` over main and every open roadmap pull request) for:
- bi-regular pairs and `IsBiregularPair`;
- canonical lattices, and relative indices of submodules of a localisation;
- separated and ratio lattices;
- weakly regular sequences;
- tensor lifts and tensor units at p, and universal orders.

Nothing on main or in an open pull request states this roadmap's objects. The phrase hits are unrelated:
- "canonical lattice" in p-adic Hodge theory and automorphic bundles;
- weakly regular sequences used as hypotheses elsewhere;
- "universal order" in DegreeTheory and Kato's Euler systems.

Ownership against open pull requests:
- RestrictionSpacesOfStationsPartIII (open, later in the merge order) mentions the separated and ratio options only as the lattice options its tolls clear.
- Its 0.14 defines "inertial at v" by the same condition as this README's Conventions. Here that is a convention used in 4.17(e) and 5.19; this roadmap states no target about it, and the two definitions agree, so there is no conflict of ownership.
- The prisms, PrismAPI and Frobenius elements are owned by PressureLawsAndTaggedPacketsPartIII and are cited, not restated.

## README changes made in the port

The package README was already in the required order: Summary, Conventions, Layers 0–5, Provenance, Downstream consumers, Scope and ownership, Exact supplier contracts, References. It was carried whole, with two edits applying the accepted review's remaining remarks. The review's N01 (`*Needs:*` lines completed with §1.4) was already applied in the package by a later repair, and nothing else changed.
- **REV-PKG C01**, Scope and ownership, Boundaries, first item: "that roadmap cites nothing of this one" → "neither roadmap takes a section from the other". This follows the review's suggested wording, which I narrowed: PressureLawsAndTaggedPacketsPartIV does name this roadmap in its Downstream consumers but cites none of its sections, and this README cites none of its sections either.
- **REV-PKG N02**, Provenance, last paragraph: "the import closure of the rebates of PressureLawsAndTaggedPacketsPartIV" → "the import closure of the library's files for the rebates of PressureLawsAndTaggedPacketsPartIV". A roadmap section has no imports. I left out the review's suggested section number "§3.7": PressureLawsAndTaggedPacketsPartIV comes later in the merge order, and this README names none of its sections.

Upstream-reviewer reading of the whole README: I found nothing false, vacuous or unsourced beyond these. The recomputed values are in the adversarial table below.

## Unresolved

- **Summary length.** The opening runs to about 615 words, above the guideline of about 500 for a long roadmap. I kept the accepted text, since shortening it would only rephrase what every review accepted. A later revision could move the layer guide under `## How to read the build`.
- **Private definitions.** `Suggested.lean` starts with `module` and has no `public section`, so its two definitions elaborate as `private` (seen with `#print`). This is the package's form: 165 roadmaps on main also use `module` without a `public section`, and both the gate and the build accept it. I left it unchanged.
- **PressureLawsAndTaggedPacketsPartIV's consumer line.** At its open head, the Downstream consumers of PressureLawsAndTaggedPacketsPartIV list "RestrictionSpacesOfStations (its Parts IV and V: 3.7)". This roadmap cites none of its sections; it only shares the normalisation of lengths. That line is outside this folder and is unchanged.
- **Questions for human reviewers, carried from the accepted review and the red-team rounds; nothing was changed for them:**
  - Scope: the headline 1.3(g) (a number field carrying a prism is Galois) and the primed clauses resting on it are derived in the README. They are in neither the formal library nor a refereed source.
  - Scope: 2.8(e), the one statement of `Suggested.lean`, generalises the library's `rix_double` from a prism to every commutative ring.
  - Licence: the openai/math texts are Apache-2.0, machine-written and unrefereed.
  - Placement: the RestrictionSpacesOfStationsPartII package states a section on the integrality of tensor lifts (its 4.21) and says it belongs in this roadmap's Layer 0. Section 0.23 says the reverse of its own definitions. A single owner is for humans to settle once RestrictionSpacesOfStationsPartII has a README.
- **Section 0.23.** It is stated here with the sentence that it belongs in RestrictionSpacesOfStationsPartII, which is on neither main nor an open pull request (it is a board package, later in the merge order). This follows the planned addition `lattice-modes-tensor-units-universal-orders` (`additions.json`: supplier this roadmap, no unit file). No other roadmap's folder is changed.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.8(e) / `relIndex_canonicalLattice_mul` | A = ℤ, s = 2, x = 3, y = 5; A = ℤ, s = 1, x = y = 2; A = ℤ[t, w], s = t, x = 2, y = 2 + t; zero ring | ℤ, s = 2: 1/2 = −1 + 3/2 and 1/2 = 8 − 15/2, so lat(3) = lat(5) = lat(15) = ℤ[1/2] and the index is 1 = #ℤ/(3, 5). ℤ, s = 1, x = y = 2: index 1, but #ℤ/(2) = 2, and coprimality fails (excluded). ℤ[t, w]: (lat x ∩ lat y)/I(xy) ≅ A/(2) × A/(2 + t) with A diagonal, so the cokernel is A/(2, t) = 𝔽₂[w], infinite: relIndex 0 = Nat.card. Zero ring: 1 = 1 | true; the junk value 0 matches on both sides | none |
| 1.3(g) | K = ℚ(∛2); K = ℚ | Two counts of N(U, X_j): Π_σ N(U, β(j, σ)) = q^(#Aut K), using (U, β) bi-regular; and (U, π·a) = (U, π) with T/(π, U) ≅ (R/m_R)^(n_K), giving q^(n_K). For ℚ(∛2), q¹ = q³ is impossible with q > 1, so no prism exists. For ℚ, 1 = 1 | true | none |
| 3.13(d), (e) at ℚ(i), p = 2, j = 0 | m = 1, 2, 3 | diffLog = v_2(−4)·log 2/2 = log 2; gap m²·2·log 2/2 = 0.693147, 2.772589, 6.238325; index q^(m²·e_0), length m²·e_0·μ = m²·log 2 | (d) and (e) agree | none |
| 3.13(a) ceiling | ℚ(√−3), p = 3 | diffLog = (log 3)/2 = 0.549306; Σ_τ c = e_j/2; cl = ⌈1/2⌉ = 1, so e_j/2 ≤ e_j; with the floor, cl = 0 and e_j/2 ≤ 0 is false | ceiling needed | none |
| Summary exact gap | general K Galois | m²·n_K·p^(−j)·diffLog/2 with diffLog = v_p(disc K)·log p/n_K gives m²·p^(−j)·v_p(disc K)·log p/2; cl = ⌈diffLog/log p⌉ = ⌈v_p(disc K)/n_K⌉ | Summary = 3.13(e′) | none |
| 0.23 Checks | ℚ(i) at p = 5 and p = 2 | p = 5: (i, i)·(i, −i) = (−1, 1); (1, 1) − (−1, 1) = (2, 0); times (1/2, 1/2) gives (1, 0). p = 2: ev: O[x] → O × O, g ↦ (g(i), g(−i)) is a ring map whose image contains (a, a) (g = a) and (a, c(a)) (g = α + βx); i^n − (−i)^n ∈ {0, 2i^n}; (1, 0) has difference 1 ∉ 2·O | (1, 0) is a lift at 5, not at 2 | none |
| 0.23(c) universal order Check | row (1, −2, 1), k = (2, 1, 0); row (1, −1, 0), k = (1, 0, 0) | ℤ/27, I = 3S, ξ = 4: (ξ − 1)² = 9 ≠ 0 = I³. ℤ/9, ξ = 4: ξ − 1 = 3 ≠ 0 = I² | exponents 2 and 1 exact | none |
| 1.1 gap additivity | 2ℤ, 3ℤ, 5ℤ; 0, ℤ, 2ℤ | ind(2ℤ, 3ℤ) = [3ℤ : 6ℤ] = 2, ind(3ℤ, 2ℤ) = 3; log(2/3) + log(3/5) = log(2/5) = log[5ℤ : 10ℤ] − log[2ℤ : 10ℤ]. gap(0, ℤ) = log 0 − log 1 = 0, gap(ℤ, 2ℤ) = 0 − log 2, gap(0, 2ℤ) = 0 | commensurability needed | none |
| 1.1(c) lanes, Λ infinite (filed form) | X ⊊ Y with [Y : X ∩ Y] = 2, Λ = ℕ | [Y^Λ : (X∩Y)^Λ] = 2^ℵ₀ is infinite, so relIndex 0 and len 0; Nat.card ℕ = 0, so #Λ·len = 0 | holds for infinite Λ with junk values (see Doubts) | none |
| 1.2 Checks | ℤ[t] counts | N(2, t(t² + t + 1)) = 2³ = 8 = 2·4; N(4, t³) = 4³ = 64 = 2^(2·3); in ℤ, N(2, 4) = 2 ≠ 4 = N(2, 2)² | bi-regularity needed | none |
| 1.3 Check, model ring | ℤ_3[[u]], e_0 = 162, e_1 = 54 | (Ξ_0, Ξ_1) = (Ξ_1, u^54(1 − u^108)) = (p, u^54), count 3^54; the e_min variant gives 3^162 | max, not min | none |
| 2.8(d) | L = lat(y); L = F | L = lat(y): N(x, y)·1 = (b). L = F: [lat(x) : lat(xy)] = [T/(x) × F/I(y) : ΔT] = [F/I(y) : T/(y)]·#T/(x, y) = ind(lat(y), F)·N(x, y), and both sides are 0 when infinite | true | none |
| Steps witness (Conventions) | K = ℚ, L = lat(Ξ_j) | U·L = U·O + I(Ξ_j) = cut(Ξ_j, u), index #R/(p·a, u) = q, so gap(U·L, L) = μ·log q/log q = μ > 0 and U·L is the smaller lattice | sign pinned | none |
| 5.20 Check | eval_(j,σ)(U) | e_j·μ = p^(−j)·log p gives p^(−1/e_j) = e^(−p^j·μ) < 1 | U is not a unit | none |
| 5.21(c) exponent inequality | (m, h, n) = (2, 3, 0), (3, 2, 1), m = 0, h = 0 | 2 ≤ 3; 3 ≤ 3; 0 ≤ 0; for h = 0, n = 0: min(m, 1) ≤ 0 + min(m, 1). General n ≥ 1: if min(m, h) = m or min(m, n) = m the right side is ≥ m, else it is h + n ≥ the left side | holds | none |
| 5.19(a) Check | ℚ(i) at 3 (inert) and 5 (split) | v(conj(i)) = v(−i) = v(i)³; 5^k ≡ 1 mod 4 gives v(i)^(5^k) = v(i) | holds | none |
| Boundaries sentence (C01) | PressureLawsAndTaggedPacketsPartIV at head `9924448` | names this roadmap only in its Downstream consumers ("its Parts IV and V: 3.7"), and no section of it; this README's `*Needs:*` lines name no section of that roadmap | new wording true | replaced |

Context: the Lean file has no `variable` block; each declaration carries its binders. Generality: the README's 2.8(e) and the Lean signature are both "every commutative ring A, any s, x, y".

## Filed text

| filed section | where in the roadmap | carried |
| --- | --- | --- |
| Scope (family, six parts, headline of Part VI under PrismAPI, fairness hypothesis) | Summary; Scope and ownership, Boundaries | reworded |
| What the statuses mean (T1, T2, "proved") | Conventions, Sources and status | reworded |
| Owned elsewhere: PL-III §§6(a), 7, 8 | Conventions; Exact supplier contracts | cited: PressureLawsAndTaggedPacketsPartIII Conventions, §§3.6(a), 3.7, 3.8 (that roadmap's own numbering table maps §§6–8 to 3.6–3.8) |
| Owned elsewhere: PL-IV §7 (the rebates using the lengths of §1) | 1.1 Known; Scope and ownership, Boundaries; Provenance | reworded (PressureLawsAndTaggedPacketsPartIV is later in the merge order; named in prose, no section cited) |
| Owned elsewhere: Part II §6(a), §18(a) (lattice modes; tensor lifts, units, universal orders) | 0.23 | moved: stated here as section 0.23, saying it belongs in RestrictionSpacesOfStationsPartII. That roadmap is not on main and is later in the merge order, so the dependency check refuses it as a supplier. This is the plan's addition `lattice-modes-tensor-units-universal-orders` |
| From Mathlib / Tau Ceti (as cited in §§2 and 8) | 1.1, 1.2, 2.7, 2.8; Exact supplier contracts | same |
| Notation and conventions | Conventions | reworded (the index type ι is written Λ) |
| §1 Relative indices, lengths and gaps | 1.1 | reworded; see Doubts on the lanes clause of (c) |
| §2 Two-element ideals, bi-regular pairs, counts, coats | 1.2 | same |
| §3 Counts at a prism | 1.3 | same for (a)–(f) |
| §4 The localised ring | 1.4 | same |
| §5 Reduction modulo an element | 1.5 | same |
| §6 Canonical lattices and cuts | 2.6 | same |
| §7 Forks | 2.7 | same |
| §8 Relaxed lattices | 2.8 | same for (a)–(d) |
| §9 Crates | 2.9 | same |
| §10 Branch powers and stitching | 3.10 | same |
| §11 Interpolation at nodes | 3.11 | same for (a)–(c) |
| §12 The separated lattice | 3.12 | same for (a)–(c) |
| §13 The conductor and the gap of separation | 3.13 | same for (a)–(e); the monogenic-different comparison is cited as the Tau Ceti declaration that HodgeTateAndCanonicalSubgroups names |
| §14 The ratio lattice | 3.14 | same |
| §15 Lanes, matrix maps and masts | 4.15 | same |
| §16 Cabins, lattice options, power lattices | 4.16 | same for (a)–(d); lattice modes from 0.23 in place of Part II §6(a) |
| §17 Letters | 4.17 | same for (a)–(e) |
| §18 Two shifts | 5.18 | same |
| §19 One realisation at two shifts | 5.19 | reworded (the index type declared "Λ a finite type") |
| §20 Cables and lifted units | 5.20 | same for (a)–(e); tensor lifts and units from 0.23 |
| §21 Trims and the boost | 5.21 | reworded (the spring's order renamed n, as h is the exponent of the universal order); universal orders from 0.23 |
| §22 The manuscripts | Provenance | reworded, with printed page numbers |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- 0.23(b), (c) and the Checks of 0.23.
- 1.3(g) and 1.3(e′).
- 2.8(e), with `IsBiregularPair`, `canonicalLattice` and `relIndex_canonicalLattice_mul` in `Suggested.lean`.
- The primed clauses without PrismAPI or without the Galois hypothesis: 3.11(b′), (c′); 3.12(c′); 3.13(e′); 4.16(d′); 4.17(e′); 5.18(c′); 5.19(c′); 5.20(d′), (e′); 5.21(b′), (c′).
- The Tau Ceti cardinality lemmas in 1.2.
- The Checks of every section, the worked witness of steps in the Conventions, and the Downstream consumers.
- The printed page numbers of the Provenance.
- In this port: the two reworded sentences above. They add no claim.

## Doubts about the filed text

- **Lanes clause of filed §1(c).** The filed clause "len(X^ι, Y^ι) = #ι·len(X, Y)" has no finiteness hypothesis. README 1.1(c) states it "for Λ finite". With Mathlib's junk values the filed form also holds for infinite Λ: Nat.card of an infinite type is 0, and the lanes index is 1 or infinite, so the length is 0 (table above). The filer's route derives (c) from (a), whose lanes clause is for finite ι, so I read the restriction as intended. I did not act on it; it is listed here as a possible narrowing of the filed clause.
- **Statuses.** "Proved in the collection's Lean development" is carried as filed. I did not open the openai/math library in this port. The accepted package review read the named declarations at commit 25d68c0 and found the hypotheses, the Galois hypothesis and PrismAPI where the README places them.
- **No filed statement found false.**


Pull request: #9137 (roadmap/restriction-spaces-of-stations-part-iv at e5203eb)
