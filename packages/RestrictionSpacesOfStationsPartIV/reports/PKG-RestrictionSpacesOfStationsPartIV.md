# Package report: RestrictionSpacesOfStationsPartIV

Files written: `packages/RestrictionSpacesOfStationsPartIV/README.md`,
`packages/RestrictionSpacesOfStationsPartIV/Suggested.lean`,
`packages/RestrictionSpacesOfStationsPartIV/metadata.toml` (`topic = "math.NT"`, `core = true`),
`packages/RestrictionSpacesOfStationsPartIV/additions.json` (one record, below). Unchanged:
`design/plan.json` (no `gaps` entry turned out to be stated elsewhere) and `sources.toml` (no new
source; `sources check`: 0 problems). No unit under `additions/`: the one planned statement is a
section of this roadmap. No `needs-references.toml`.

The README is the accepted design written out, with the review's three non-blocking notes applied,
one general clause added (2.8(e)), two library citations added to routes (1.1, 1.2), and the order of
the closing sections brought to the house shape (Provenance now stands after the layers and before
Downstream consumers; Scope and ownership, Exact supplier contracts and References close the file).

## Headline theorems

| headline | README | Lean |
| --- | --- | --- |
| Relaxed lattices: for a commutative ring A, s ∈ A, and x, y with (s, x), (s, y) bi-regular and coprime images in A[1/s], lat(xy) has index #A/(x, y) in lat(x) ∩ lat(y) | 2.8(e), general form of 2.8(b) | stated: `relIndex_canonicalLattice_mul`, with the definitions `IsBiregularPair` (1.2) and `canonicalLattice` (2.8(e)) |
| The exact gap of separation: p^(2m·cl)·sep(j, m) ⊆ lat(X_j^m), the two commensurable, gap m²·n_K·p^(−j)·diffLog(K, p)/2, for every prism | 3.13(c), (d), (e′) | not statable at the pins: lacks the Witt prisms of PressureLawsAndTaggedPacketsPartIII §3.7 (and the branch powers, separated lattice and lengths built on them) |
| Interpolation at nodes, for every prism | 3.11(c′) | not statable at the pins: lacks the Witt prisms (branch elements, overlap numbers) |
| Prisms live over Galois fields | 1.3(g) | not statable at the pins: lacks the Witt prisms |

The prism is declared in PressureLawsAndTaggedPacketsPartIII's `Suggested.lean` (`PrismData`,
`Prism`, some thirty fields), which this file may not import; it is not in Mathlib or Tau Ceti. I
followed the family's practice (PressureLawsAndTaggedPacketsPartIII and PressureLawsAndTaggedPacketsPartIV
name their headlines on the carriers of earlier roadmaps as not statable) rather than restating the
supplier's prism here, which would be a second declaration of an object another roadmap owns. The
module docstring says so for each of the three.

The relaxed-lattice headline uses nothing of the prism but cleanness and coprimality, so it is
stated, and the README carries it in the same generality as a new clause 2.8(e) (below, "Beyond the
filed text"). The library's `rix_double` (OAI26lib, Rectangle/Local/Double.lean, read at commit 25d68c0) is
the prism case: rix(lat(xy), double(x, y)) = mult x y under
`Fork x y`.

## Elaboration

`lake env lean <Suggested.lean>` from the content checkout: exactly **1** warning,
`Suggested.lean:71:8: warning: declaration uses `sorry``; no other message. The file has no
`TauCeti.*` import. Header: the modules `#min_imports` printed (Mathlib.Algebra.Algebra.Operations,
Mathlib.GroupTheory.Index, Mathlib.GroupTheory.MonoidLocalization.Away, Mathlib.RingTheory.Coprime.Basic,
Mathlib.RingTheory.Ideal.Quotient.Defs, Mathlib.RingTheory.Ideal.Span,
Mathlib.RingTheory.OreLocalization.Ring); the file elaborates with them, as shown.

Binder check: a scratch copy with `#check @IsBiregularPair`, `#check @canonicalLattice`,
`#check @relIndex_canonicalLattice_mul` was elaborated once. The elaborated types are
`{A : Type u_1} → [CommRing A] → A → A → Prop`, `{A} → [CommRing A] → (s : A) → A → Submodule A
(Localization.Away s)` and `∀ {A} [CommRing A] {s x y : A}, IsBiregularPair s x → IsBiregularPair s y
→ IsCoprime (algebraMap A _ x) (algebraMap A _ y) → (canonicalLattice s (x * y)).toAddSubgroup.relIndex
(canonicalLattice s x ⊓ canonicalLattice s y).toAddSubgroup = Nat.card (A ⧸ Ideal.span {x, y})`. The
file has no section `variable`s; every hypothesis of README 2.8(e) is in the signature. Nothing
changed.

## Library names

Every backticked library name of the README (52 of Mathlib and three Tau Ceti modules with object
files) went through one scratch file of `#check @…` lines (`import Mathlib` and those Tau Ceti
modules): all resolve except `ZLattice`, which Mathlib does not declare; the Conventions now say
"not a lattice in the sense of Mathlib's `IsZLattice`" (`Mathlib/Algebra/Module/ZLattice/Basic.lean`
line 434). The four Tau Ceti names in modules without object files were read in source at the pin:
`Ideal.natCard_quotient_span_singleton_mul_ideal` (`TauCeti/RingTheory/Ideal/Quotient/Regular.lean`
line 140), `Ideal.natCard_quotient_span_singleton_mul` (line 171), `Ideal.Quotient.isLeftRegular_mk_iff`
(line 199, namespace `Ideal.Quotient`), `TauCeti.length_quotient_span_pair_mul_eq_add_of_mem_nonZeroDivisors`
(`TauCeti/RingTheory/Intersection/Basic.lean` line 215). `AddSubgroup.Commensurable.map` is absent:
`Subgroup.Commensurable.map`, `.comap` (`Mathlib/GroupTheory/Commensurable.lean` lines 108, 112) carry
no `to_additive`, as the supplier contracts say. Pins: Mathlib 9a422c5, Tau Ceti f98bd9c, as in the
plan's baseline.

## Review notes applied (REV-DESIGN-RestrictionSpacesOfStationsPartIV~2)

- C01: 5.19 now says, after its statement, that by 1.3(g) the Galois hypothesis is a restriction only
  for (a) and holds wherever (b) and (c) apply; its Needs line and the Layer 5 Dependencies list 1.3.
- N01: 0.23 quantifies a universal order over commutative rings in the lowest universe and says why
  the universe does not change the notion (the Laurent polynomial ring over the finitely many ξ_a in
  the image of ℓ, with I₀ = (ξ_a − 1), maps to every other case and lies in the lowest universe), and
  that F of 1.4 lies there.
- N02: the Needs lines of 2.6 and 2.8 list 1.2 (the count N), that of 5.21 lists 4.16 (cabins); the
  Layer 2 and Layer 5 Dependencies follow.

## Other changes to the design text

- 1.1, route of the lanes clause: reads it from Mathlib `AddSubgroup.index_pi` (index of a product of
  subgroups, finite index type) in the product of the copies of Y; added to Needs and the contracts.
- 1.2: the definition carries its Lean name `IsBiregularPair`; the route of (b) and the Known paragraph
  cite Tau Ceti `Ideal.natCard_quotient_span_singleton_mul(_ideal)` (count form at a nonzerodivisor),
  read in B = A/(x) with Mathlib `DoubleQuot.quotQuotEquivQuotSup`; Needs and contracts follow.
- 2.8: new clause (e) (general form of (b)), its route, its Status, a Check (ℤ[t], s = t, x = 2,
  y = 2 + t, index 2; and the failure without coprimality in ℤ, s = 1, x = y = 2). Needs gains Mathlib
  `Localization.Away`, `Ideal.quotientInfRingEquivPiQuotient` and Tau Ceti
  `Submodule.shortExact_quotientInfSupShortComplex`.
- Summary: the relaxed-lattice headline in the generality of 2.8(e); the layer guide shortened. It is
  615 words (the design's was about 600), above the house's "about 500" for a long roadmap; the
  extra length is the four headlines with their hypotheses.
- Layer 2 intro, Scope and ownership, supplier contracts: updated for the above. "packages a shift" in
  the Layer 4 intro became "bundles a shift".

## What the README could not support

Nothing of the design was dropped. `design/plan.json` is read-only for this lane and does not list
2.8(e); the README and `Suggested.lean` carry it.

## Notions moved down from later roadmaps

None.

## Duplication sweep

By object, against main, the open roadmap pull requests (`roadmaps grep`: bi-regular pairs; tensor
lifts or units at p and universal orders; canonical, relaxed or separated lattices; relative indices in
a localisation; the Tau Ceti count lemma), the board's packages of the family and the pinned libraries.

- Removals: none. Nothing the roadmap states is stated by another roadmap or by the pins in the same
  form.
- Kept, with the library now cited in the route: 1.2(b) (the pair form N(x, yz) = N(x, y)·N(x, z) for a
  bi-regular pair is a filed statement; Tau Ceti states the principal form #R/(a·I) = #R/(a)·#R/I at a
  nonzerodivisor, from which (b) follows in one step in A/(x)); 1.1 lanes clause (Mathlib
  `AddSubgroup.index_pi` is the absolute index of a product subgroup, the clause is the relative index
  of lanes).
- Already cited by the design and still so: the relative-index calculus and commensurability (Mathlib),
  weak regularity, the exact sequence of a quotient by a product and its length form, the Mayer–Vietoris
  sequence, the Chinese remainder theorem, localisation, the Galois criterion, iterated arithmetic
  Frobenius, the monogenic different.
- The planned addition `lattice-modes-tensor-units-universal-orders`: stated nowhere else (only
  homonyms: tensor lifts of coalgebras in BordismFormalGroups and graded tensor lifts in
  SymplecticFieldTheory and RationalHomotopyModels on main). RestrictionSpacesOfStationsPartII, where
  it belongs, has no README (board target with a triage only; not on main, not in a pull request,
  not in the merge order), so it is section 0.23 of this roadmap, with the sentence saying where it
  belongs. `additions.json`: `{"slug": "lattice-modes-tensor-units-universal-orders", "supplier":
  "RestrictionSpacesOfStationsPartIV", "layer": "Layer 0: lattice modes, tensor units and universal
  orders", "id": "0.23", "title": "Lattice modes, tensor lifts, tensor units and universal orders"}`.
  The plan's `gaps` entry stays.

## Ownership against open pull requests

Checked (the tools give the heads of all open roadmap pull requests): no other owner of any object of
this roadmap. The board design of RestrictionSpacesOfStationsPartVI (later in the merge order) cites
RestrictionSpacesOfStationsPartII §§1.6 and 4.18 for lattice modes, tensor units and universal orders;
when Part II gets a README it should take over 0.23 or cite it, and Part VI can cite 0.23 meanwhile.
Part VI's citations of this roadmap (§2.7, the focus of a forking pair; §5.19, one realisation at two
shifts) exist here with those subjects.

## Adversarial pass (statements written or changed)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.8(e) / `relIndex_canonicalLattice_mul` | zero ring (s = x = y = 0) | 0 is a nonzerodivisor of the zero ring, IsCoprime 0 0 holds (1 = 0); index of ⊤ in ⊤ = 1; #0/(0) = 1 | holds | none |
| 2.8(e) | s a unit | A[1/s] = A, every canonical lattice is A, index 1; coprime ⇒ (x, y) = A, count 1 | holds | none |
| 2.8(e) | x = 1 | lat(1) = A[1/s]; lat(1) ∩ lat(y) = lat(y) = lat(1·y); index 1 = #A/(1, y) | holds | none |
| 2.8(e) | x = y = s | (s, s) bi-regular forces s ∣ z for all z, i.e. s a unit; then index 1 = #A/(s) | holds | none |
| 2.8(e) | A = ℤ[t], s = t, x = 2, y = 2 + t | both pairs bi-regular (mod t: 2); y − x = t a unit of ℤ[t, 1/t]; modulo I(x), I(y): 𝔽₂[t] ⊂ 𝔽₂[t, 1/t], ℤ ⊂ ℤ[1/2]; cokernel ℤ[t]/(2, t) = 𝔽₂: index 2 | holds | Check added |
| 2.8(e) | A = ℤ[t], s = t, x = 4, y = 4 + t² | y − x = t² a unit of F; count #ℤ[t]/(4, t²) = 16 | holds (route: lat(xy)/I(xy) ≅ ℤ[t]/(4(4 + t²)) into ℤ[t]/(4) × ℤ[t]/(4 + t²), cokernel order 16) | none |
| 2.8(e), coprimality | A = ℤ, s = 1, x = y = 2 | (1, 2) bi-regular; every canonical lattice ℤ; index 1; #ℤ/(2, 2) = 2 | 1 ≠ 2: the hypothesis is needed | negative Check added |
| 2.8(e) | A = ℤ, s = 2, x = 3, y = 5 | 2 a unit mod 3 and mod 5, so lat(3) = lat(5) = lat(15) = ℤ[1/2]; index 1 = #ℤ/(3, 5) | holds | none |
| `canonicalLattice` (definition) | s a unit; x = 1; A = ℤ[t], s = t, x = 2 | ⊤; ⊤; 1/t ∉ ι(ℤ[t]) + 2·F (mod 2: 1/t ∉ 𝔽₂[t]) | determines its object; the wrong model ι(A) + ι(x)·ι(A) = ι(A) gives index 1, not 2, in the ℤ[t] Check | none |
| Lean relIndex direction | lat(xy) ⊆ double | `H.relIndex K` = [K : H ∩ K]: with H = lat(xy), K = double this is [double : lat(xy)]; the reverse order is always 1 | matches ind(X, Y) = [Y : X ∩ Y] of 1.1 | none |
| `IsBiregularPair` | (2, t) and (t, 2) in ℤ[t]; (2, 2) in ℤ | 2 ∣ tz ⇒ 2 ∣ z; t ∣ 2z ⇒ t ∣ z; 2 ∣ 2·1, 2 ∤ 1 | symmetric on the example, as 1.2(a); non-example fails | none |
| Summary headline 1 | hypotheses against 2.8(e) | "s, x, y nonzerodivisors of A, x, y nonzerodivisors of A/(s)" ⇔ (s, x), (s, y) bi-regular (s ∣ xz ⇒ s ∣ z says that x̄ is a nonzerodivisor of A/(s)) | same statement | none |
| 0.23, universe sentence | row (1, −2, 1), k = (2, 1, 0) in S₀ = ℤ[ξ^(±1)], I₀ = (ξ − 1) | entry (ξ − 1)² ∈ I₀², not in I₀³ (ξ − 1 is prime in S₀, valuation 2); S₀ → ℤ/27, ξ ↦ 4 sends I₀ into 3ℤ/27 and (ξ − 1)² to 9 ∉ I³ = 0 | universal case agrees with the Check | none |
| 1.1 lanes via `AddSubgroup.index_pi` | Λ = {1, 2}, X = 2ℤ, Y = ℤ; Λ empty | [ℤ² : (2ℤ)²] = 4 = 2²; empty product 1 = 2^0 | holds | none |
| 1.2(b) via Tau Ceti | A = ℤ[t], x = 2, y = t, z = t² + t + 1; A = ℤ, x = y = z = 2 | B = 𝔽₂[t], t a nonzerodivisor, #B/(t·(t² + t + 1)) = 8 = 2·4; B = ℤ/2, ȳ = 0 not a nonzerodivisor, #B/(0) = 2 ≠ 2·2 | holds; hypothesis needed (the existing Check) | none |
| 5.19, the Galois note | K = ℚ(∛2), p = 5 | x³ − 2 ≡ (x − 3)(x² + 3x + 4) mod 5, the quadratic irreducible (discriminant 3, a non-square mod 5); at v through the residue-degree-2 prime, v(∛2) has residue in 𝔽₂₅ ∖ 𝔽₅, so the only automorphism (the identity) fails the congruence v(x)^5 ≡ v(x) modulo the maximal ideal | (a) needs K Galois; no prism over ℚ(∛2) (1.3 Check), so (b), (c) are not affected | note added |
| Needs 2.6, 2.8, 5.19, 5.21 | routes read | 2.6(c) and 2.8(b) use N of 1.2; 2.8(e) uses 1.2(a); 5.19 uses 1.3(g); 5.21 uses cabins of 4.16 | lines complete | added |

## Dependency check

```
depcheck: 138 roadmaps, 678 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line (the merge order lists this roadmap right after
PressureLawsAndTaggedPacketsPartIII, its only roadmap supplier).

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against 0c7a0c289074 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Also: `signs`: 0 problems; `roadmaps resolve`: no cross-roadmap citation and no Lean name found
nowhere (library names checked by hand, above).

## Supplier citations

PressureLawsAndTaggedPacketsPartIII at its open head: Conventions (Frobenius at v, Frob_v, diffLog,
Gal(K/ℚ) as the automorphism group), §3.6(a) (a Frobenius exists for K Galois), §3.7 (the prism with
the conditions the Conventions list, the consequences, PrismAPI as fine ∧ local fractions), §3.8
(PrismAPI holds) read and matched. The prism there also has the Teichmüller condition on map(u), the
Frobenius coupling at unramified p and the discriminant bound, which this roadmap's Conventions name as
unused.

## Sources

No source added to `sources.toml`. Rectangle/Local/Double.lean (same repository and commit as the
OAI26lib entry, whose locator names Local/Double) was read through the sources service into a scratch
manifest, to confirm the declaration named in the Lean docstring. The README's References are the
collection's texts only. Statements new with them (not classical): lengths and gaps of submodules
normalised by a mesh (1.1(c)–(d)), counts and coats of two-element ideals as stated (1.2(b)–(c)),
everything built on the prisms of PressureLawsAndTaggedPacketsPartIII (1.3–5.21), and the general
form 2.8(e) written here; the relative-index calculus, bi-regularity, the Chinese remainder theorem,
the Mayer–Vietoris sequence and the count multiplicativity at a nonzerodivisor are cited to Mathlib and
Tau Ceti.

## Filed text

| filed section | where in the roadmap | carried |
| --- | --- | --- |
| Scope (family, headline, fairness hypothesis) | Summary (end goal and family headline); Scope and ownership, Boundaries | reworded |
| Scope (this part, layers, PrismAPI local fractions) | Summary; Conventions (Sources and status, Numbering) | reworded |
| What the statuses mean (T1, T2) | Conventions, Sources and status | reworded |
| Owned elsewhere: PL-III §6(a), §7, §8 | PressureLawsAndTaggedPacketsPartIII §§3.6(a), 3.7, 3.8 (that README's numbering table maps §n to minor id n) | moved |
| Owned elsewhere: PL-IV §7 | Known paragraph of 1.1; Scope and ownership, Boundaries (prose, no edge) | reworded |
| Owned elsewhere: Part II §6(a), §18(a) | 0.23, a section of this roadmap saying it belongs in RestrictionSpacesOfStationsPartII | moved: the section check refuses the citation (that roadmap has no README), so it is recorded as the brief records a supplier gap, as a section of this roadmap |
| Owned elsewhere: Mathlib, Tau Ceti lists | Known paragraphs of 1.1, 1.2, 2.7, 2.8; Exact supplier contracts | same (IsLocalization.Away found at the pin) |
| Notation and conventions | Conventions | reworded (index types Λ) |
| §1 | 1.1 | reworded (letters V, V′); Mathlib clauses cited: `AddSubgroup.relIndex_*`, `AddSubgroup.Commensurable.equivalence` |
| §2 | 1.2 | same; route of (b) also cites Tau Ceti `Ideal.natCard_quotient_span_singleton_mul` |
| §3 | 1.3 | same; (g), (e′) added |
| §4 | 1.4 | same |
| §5 | 1.5 | reworded (the lattice N of (e) written M) |
| §6 | 2.6 | same |
| §7 | 2.7 | same |
| §8 | 2.8 | same; (e) added |
| §9 | 2.9 | reworded (index type Λ) |
| §10 | 3.10 | same |
| §11 | 3.11 | same; (b′), (c′) added |
| §12 | 3.12 | same; (c′) added |
| §13 | 3.13 | same; (e′) added |
| §14 | 3.14 | same |
| §15 | 4.15 | reworded (index type Λ) |
| §16 | 4.16 | same (lattice mode from 0.23); (d′) added |
| §17 | 4.17 | same; (e′) added |
| §18 | 5.18 | same ("node quotient"); (c′) added |
| §19 | 5.19 | reworded (k ∈ ℕ fixed before the alternative); (c′) added; note on the Galois hypothesis |
| §20 | 5.20 | same (tensor lifts and units from 0.23); (d′), (e′) added |
| §21 | 5.21 | same (universal orders from 0.23; spring of order n); (b′), (c′) added |
| §22 | Provenance, items 1–10 | reworded; manuscripts by printed number and page |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References; sources.toml | reworded |

## Beyond the filed text

- 2.8(e): the index of relaxed lattices over every commutative ring A localised away from any s ∈ A,
  with the Lean declarations `IsBiregularPair`, `canonicalLattice`, `relIndex_canonicalLattice_mul`;
  filed §8(b) is its case and stays a target.
- From the design, kept: 1.3(g) and the Galois-free primed clauses; the PrismAPI-free primed clauses;
  0.23 clauses (a)–(c); the Conventions' witnesses; the Checks; Downstream consumers.
- Added here: the universe sentence of 0.23, the note of 5.19, the Check of 2.8(e), the citations of
  Mathlib `AddSubgroup.index_pi`, `DoubleQuot.quotQuotEquivQuotSup` and Tau Ceti
  `Ideal.natCard_quotient_span_singleton_mul(_ideal)`, `Ideal.Quotient.isLeftRegular_mk_iff`.

## Doubts about the filed text

None. (The design's plain slip stays corrected: the filed remark that `IsLocalization.Away` was found
only in another Mathlib revision is dropped; it is at the pin.)

## For the maintainer

- The review's scope flag (1.3(g) is the roadmap's own, in no source) is unchanged; its route is T1.
- When RestrictionSpacesOfStationsPartII is designed, 0.23 should move there or be cited from there.

## Untrusted text

Nothing read for this job (filed text, design, reviews, sibling READMEs and Lean files, library files)
asked for any action; no passage was treated as an instruction.
