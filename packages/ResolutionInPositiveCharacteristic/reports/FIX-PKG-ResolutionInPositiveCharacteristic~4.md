# FIX-PKG-ResolutionInPositiveCharacteristic~4

One review: REV-PKG-ResolutionInPositiveCharacteristic~3. It has one finding (F01, P2), two small corrections (C01, C02) and no format notes. Files changed: `packages/ResolutionInPositiveCharacteristic/README.md` and `packages/ResolutionInPositiveCharacteristic/sources.toml`. `Suggested.lean`, `metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## F01 (P2) — applied differently

**Verified.** Filed §2, Statement (i), says that a strongly projective f is proper *and* that the pullback of O(1) along (f, g) is an f-very ample invertible sheaf, with Needs "AMAG §1.4 (relative very ampleness)". The package kept properness (clause (a) of `additions/h-projective-morphisms.md`) but dropped the very-ampleness clause. The design had marked AlgebraicModuliForArithmeticGeometry §1.4 "unused" (`reports/DESIGN-ResolutionInPositiveCharacteristic.md`, line 67). The owner the review names exists on main: `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/README.md` §1.4 (lines 516–549). It defines L as very ample relative to f : X → S when L ≅ i*O(1) for an immersion i : X → P_S(E) over S, E quasi-coherent (line 518). Neither the pinned Mathlib nor the pinned Tau Ceti defines very ampleness: a grep for `VeryAmple` and "very ample" finds only prose in ampleness files.

**Changed.** Old: no statement of the clause. New: §8.2, *The very ample sheaf of an H-projective embedding*. If f : X → S is H-projective and i : X → ℙⁿ_S is a closed immersion over S, then i*O(1) is very ample relative to f (AlgebraicModuliForArithmeticGeometry §1.4). In form (e), this sheaf is g*O(1). The section has a three-step route, three Checks, and a Needs line naming AlgebraicModuliForArithmeticGeometry §§1.1 and 1.4.

**Why differently.** The review asks for the clause in "the H-projectivity comparison", which here is the StableReduction §2.9 addition. That would make a cycle. AlgebraicModuliForArithmeticGeometry §§1.1 and 1.4 list "StableReduction Layer 2" on their Needs lines (lines 142 and 533 of its README), and §2.9 belongs to that layer. So §2.9 citing §1.4 would close the loop StableReduction → AlgebraicModuliForArithmeticGeometry → StableReduction. The clause is therefore stated in this roadmap, as the filed text had it (filed §2 is a section of this roadmap and needs AMAG §1.4). A sentence under "Stated elsewhere and used here" in Scope and ownership gives the reason.

**Related edits (pattern).**
- Conventions, *Projectivity*: one sentence pointing to 8.2.
- Layer guide and Scope (Layer 8 entry): now mention 8.2.
- `### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry`: new subsection listing §§1.1 and 1.4.
- `### From TauCetiRoadmap.StableReduction`: new §2.5 bullet (relative Proj over an affine base; base change with twisting sheaves).
- From Mathlib: new bullet for `AlgebraicGeometry.IsImmersion`.
- Layer 8: one Examples sentence and one Dependencies sentence.
- References and `sources.toml`: Stacks Definition 01VM, printed p. 86, added for 8.2.

The source-route paragraph of 8.1 also mentions the pullback of O(1) along a closed immersion. It cites the twist theorem of Tau Ceti and was left unchanged.

## Small corrections

- **C02 — applied.** The Summary now opens with the two end goals of the planned roadmap DivisorClassesOnSurfacesOverFiniteFields, both stated there given named inputs:
  - line-bundle classes span the Frobenius-fixed part of ℓ-adic H²(1) for smooth projective schemes of dimension at most two over finite fields;
  - Ш is finite, with the rank and leading-coefficient formula, for abelian varieties over global function fields.

  It then says that roadmap takes (R)_k as its input for the second goal and (R₀)_k behind both, as the filed "Why it matters" says. The Downstream consumers paragraph already records the planned status. No roadmap stands between, so none is named.
- **C01 — no edit, not disputed.** `roadmaps overlaps` confirms that open revision #4629 also adds an id 0.32 to SchemeAndStackFoundations (G-rings under strict henselisation). The flat-monomorphisms unit keeps §0.32. That is the next free id of SchemeAndStackFoundations Layer 0 on main, and the worker's check demands it. Whichever of the two merges second renumbers its addition and its citations, which is the standard remark for two adders of one id. Nothing in this package depends on #4629's G-ring statement.

## Checks

**Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

The extra edge (234 before) is AlgebraicModuliForArithmeticGeometry. It is on main and earlier in the merge order. There is no UPWARD or CYCLE line.

**Section check** (`gate --sections`):

```text
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Elaboration.** `lake env lean packages/ResolutionInPositiveCharacteristic/Suggested.lean`, run from the content checkout, exits 0. It prints twelve warnings, all `declaration uses 'sorry'`, and no errors. No `TauCeti.*` module needed building.

**Signatures.** A scratch copy of `Suggested.lean` with `#check @TauCetiRoadmap.ResolutionInPositiveCharacteristic.<name>` for all 35 declarations elaborates with exit 0. Its 35 elaborated types are identical, token for token, to the elaborated signatures the worker supplied. The file did not change, so no binder changed.

**Citations** (`roadmaps resolve`). The same four leads as before: SchemeAndStackFoundations §4.26, LocalUniformization §§0.5 and 2.6, and StableReduction §2.9. All four are this package's own additions. AlgebraicModuliForArithmeticGeometry §§1.1 and 1.4 and StableReduction §2.5 resolve on main.

### Citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.2 | StableReduction §2.5 | main, lines 477–505 | yes | over an affine S, relativeProj is Mathlib's Proj of A(S); its formation commutes with base change, compatibly with twisting sheaves |
| 8.2 | StableReduction Layer 2 (§2.9) | addition | yes | H-projective morphisms and form (e) |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.1 | main, lines 123–181 | yes | P_S(E) = Proj_S Sym(E); P_T(f*E) ≅ P_S(E) ×_S T preserving the quotient; base change carries O(m) to O(m); P_S(L) ≅ S with O(1) = L |
| 8.2 | AlgebraicModuliForArithmeticGeometry §1.4 | main, lines 516–539 | yes | definition of relative very ampleness by an immersion into P_S(E) and a pullback isomorphism |

## Adversarial pass (new and changed statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 8.2, i*O(1) is f-very ample | S = Spec k, X = ℙ¹_k, i = id | i*O(1) = O(1), sections x₀, x₁, classifying map [x₀ : x₁] ↦ [x₀ : x₁], an immersion | holds | Check added |
| 8.2, wrong model: properness alone, or O_X | same X, L = O | a quotient V ⊗ O → O factors through V → Γ(ℙ¹, O) = k, so the classifying map is constant and not an immersion | O is not very ample; the clause names a specific sheaf | Check added |
| 8.2, wrong model: one sheaf attached to f | conic [s : t] ↦ [s² : st : t²] | image x₀x₂ = x₁² (s²t² = (st)²); pullbacks of x₀, x₁, x₂ have degree 2, so i*O(1) = O(2) ≠ O(1) | the sheaf depends on i; the statement is about the given i | Check added |
| 8.2, sign of O(1) | ℙ¹_k, identity | Γ(O(1)) = ⟨x₀, x₁⟩ (dimension 2); Γ(O(−1)) = 0 | quotient convention of AlgebraicModuliForArithmeticGeometry §1.1 matches the twisting sheaf of Proj | none |
| 8.2, n = 0 | f a closed immersion | ℙ⁰_S = S ×_ℤ Proj ℤ[x₀] = S ×_ℤ Spec ℤ = S; O(1) = O·x₀ ≅ O; P_S(O_S) = S with O(1) = O_S | i*O(1) = O_X is f-very ample | Check added |
| 8.2(e), I empty | X → S × Proj ℤ | Proj ℤ (degree 0 only) = ∅, so X = ∅; ∅ → S is a closed immersion and every sheaf on ∅ is 0 | holds trivially | route step 3 |
| 8.2(e), pullback along (f, g) | I = {0, 1}, S = Spec k | (f, g)*pr₂*O(1) = (pr₂∘(f, g))*O(1) = g*O(1) | holds | none |
| 8.2, generality | arbitrary S, n ≥ 0; E = O_S^(n+1) | O_S^(n+1) is quasi-coherent; closed immersions are immersions (Mathlib, `Morphisms/Immersion.lean` line 134); no finiteness on S needed by the definition of §1.4 | README and route agree; no hypothesis missing | none |
| route 1, ℙⁿ_S = P_S(O_S^(n+1)) | S → Spec ℤ | O_S^(n+1) = pullback of ℤ^(n+1); Sym(ℤ^(n+1)) = ℤ[x₀, …, xₙ]; relative Proj over Spec ℤ = Proj ℤ[x₀, …, xₙ] (StableReduction §2.5) | identification and O(1) agree | none |
| Conventions sentence | as 8.2 | as above | agrees with 8.2 | none |
| Summary, end goals | filed "Why it matters"; triage of DivisorClassesOnSurfacesOverFiniteFields | filed: "dimension ≤ 2 over finite fields … Frobenius-fixed part of ℓ-adic H²(1)"; "finite Ш and the rank and leading-coefficient formula"; (R) is the input for the second, its weaker form behind both | agrees; stated as given named inputs, nothing asserted | C02 |

Ownership by object: `roadmaps grep -i` for H-projective together with very ample, on main and the open heads, finds no statement of the comparison. Its only nearby hit is a prose mention in AbelianVarietiesOverFiniteFields, line 2579. AlgebraicModuliForArithmeticGeometry owns relative very ampleness and StableReduction §2.9 (this package's addition) owns H-projectivity. 8.2 owns only the comparison, and the cycle above stops it from living in either supplier.

## For the maintainer

- **New section id.** 8.2 is new; it has no Lean declaration (not a headline). No Lean name changed, and no name another roadmap cites changed.
- **New supplier.** AlgebraicModuliForArithmeticGeometry (on main, line 45 of the merge order) is a new supplier of this roadmap, through §§1.1 and 1.4.
- **Overlap tool false positive.** The tool lists SchemeAndStackFoundations §0.32 as "only an open revision defines" (#4629). That id is this package's own addition (`additions/flat-monomorphisms-local-rings.md`), not #4629's G-ring section. Nothing here depends on #4629. The id collision is C01: the second to merge renumbers.
- **Summary length.** The Summary now has 532 words, a little above the guide for a long roadmap. The extra length is the end-goal opening that C02 asked for.
- **Design copy.** `design/plan.json` gains no gap: 8.2 is stated here, not as a supplier addition.

## Beyond the filed text

- The form of 8.2 for a closed immersion into ℙⁿ_S, as well as for form (e).
- Its route through AlgebraicModuliForArithmeticGeometry §1.1 and StableReduction §2.5, which identify ℙⁿ_S with the projective bundle of O_S^(n+1).
- Its three Checks: the identity embedding with O not very ample, the conic giving O(2), and n = 0.
- The Stacks citation of Definition 01VM (Stacks line 3919; printed p. 86).

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2 (Statement (i): the pullback of O(1) along (f, g) is f-very ample; Needs AMAG §1.4) | 8.2; Conventions (*Projectivity*); From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry | reworded (restored after F01). Stated for a closed immersion into ℙⁿ_S and in the form (f, g); cited through AlgebraicModuliForArithmeticGeometry §1.4, as filed. Properness, the rest of (i), stays in clause (a) of the StableReduction §2.9 addition |

The Summary change (C02) carries the end goal of the filed "Why it matters", which is not a numbered section.
