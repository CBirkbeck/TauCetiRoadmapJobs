# FIX-RT-NeronModelsAndHeightsPartII~2

This round answers red-team round 2 on pull request 48285. Both passes accepted, with no finding. Pass a gave one small correction and two format notes. Pass b gave one small correction and one format note, and that note overlaps pass a's second one.

Files changed: `README.md` (one Check of §2.1), `additions/avff-frobenius-polynomial-smooth-connected-groups.md` (one sentence) and `additions/nm-local-polynomial-identity-component.md` (letters only). Files unchanged: `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, `design/plan.json`, and the other four units.

## RT-NeronModelsAndHeightsPartII~2a/C01 (small correction) — applied differently

Change: unit for AbelianVarietiesOverFiniteFields §1.9, after "This section is stated with geometric Frobenius": added "acting on `V_ℓ G` for every such `G`; it is an exception to the Frobenius row of the Conventions, which admits geometric Frobenius only as `π_A⁻¹` on `V_ℓ A` in 2.1."

Evidence. The supplier's Conventions row "Frobenius" on content main reads "Geometric Frobenius never appears except as `π_A⁻¹` on `V_ℓ A` in 2.1". An addition cannot edit that row, so the unit itself must say that it departs from it. The review's suggested wording would say that §1.9 is, *with 2.1*, where geometric Frobenius appears in that roadmap. That claim is false on main: §1.5 ("Jacobians: `P_{Jac C}` is the Weil polynomial of the function field") already states that geometric Frobenius acts on `H¹(C_{K^{sep}}, ℚ_ℓ)` as `q · π_J⁻¹`, and its fourth Check computes geometric Frobenius on the untwisted `H¹`. The new sentence therefore names §1.9 as an exception to the row and makes no claim that 1.9 and 2.1 are the only places. No statement of the unit changed.

## RT-NeronModelsAndHeightsPartII~2b/C01 (small correction) — applied

Change: §2.1 Check title "The exponent in (c) is the residue cardinality" → "The exponents that occur are the powers of `q`". Its text now shows `x ↦ x^m` is `σ⁻¹` on `C`, fixing `𝔽_q`, so `m` is a power of `q`; two failures (`p` odd; `𝔽_4[[t]]`) and the converse.

Evidence. The review's computation holds, and I extended it.

- **Reduction to an automorphism of `C`.** Suppose `σ(ζ)^m = ζ` for every root of unity `ζ`, and note `σ(0)^m = 0`. Then `(x ↦ x^m) ∘ σ` is the identity on `C`, the algebraic closure of `𝔽_p` in `F^alg`. Since `σ` permutes `C`, the map `x ↦ x^m` is `σ⁻¹` on `C`. It is therefore a field automorphism, and it fixes `F ∩ C = 𝔽_q` (route of (c), which uses the standing hypothesis of integral closedness).
- **`m` is a power of `p`.** Additivity gives `(x + 1)^m = x^m + 1` on the infinite field `C`. So every binomial coefficient `C(m, i)` with `0 < i < m` vanishes mod `p`, and by Lucas this holds exactly when `m` is a power of `p`.
- **`m` is a power of `q`.** Write `m = p^j`. Then `x ↦ x^{p^j}` fixes `𝔽_q = 𝔽_{p^f}` exactly when `f ∣ j`.
- **Converse.** `1 ⊗ φ^(−j)` gives `φ^(−j)(ζ)^{q^j} = ζ` and extends to `Gal_F` as in (c). The identity gives `m = 1`.
- **Second failing case.** For `O = 𝔽_4[[t]]` with `m = 2 = p`, squaring maps `ω ↦ ω² = ω + 1` on `𝔽_4 ⊂ F`, which is the case the old title was meant to exclude.

The new Check agrees with the others of §2.1:
- "For `O = 𝔽_q[[t]]`" is the cases `m = 1` and `m = q`.
- "*Direction*": `1 ⊗ φ` corresponds to no power of `q`.
- "*Integral closedness is needed*": there `F ∩ C = 𝔽_(p²)`, so `m = p` fails.

## RT-NeronModelsAndHeightsPartII~2a/N01 (format note) — applied

Change: in the unit for NeronModelsAndSemistableAbelianVarieties §5.9, the Néron model `N` → `M`, `N⁰` → `M⁰`, `N⁰_k` → `M_k⁰`, `N_k` → `M_k` and `N(R^sh)` → `M(R^sh)`, in the statement, the route and the Checks. No statement changed.

Evidence. On content main the supplier writes `M`, `M⁰`, `M_k⁰` in Conventions (6) ("`Φ_A = M_k/M_k⁰`"), in §§2.1 and 2.2, and in the last sections of its Layer 5 ("Néron model `M/S`, and `G = M⁰`"). Some sections of its Layer 3 use `N`, but the Conventions fix `M`. The unit had no letter `M` of its own, so the renaming clashes with nothing. This roadmap's README keeps its own `N` (the notation of NeronModelsAndHeights, defined in its Conventions), including in the contract that restates §5.9.

## RT-NeronModelsAndHeightsPartII~2a/N02, RT-NeronModelsAndHeightsPartII~2b/N01 (format note) — not actionable in this package: which of the open additions keeps SchemeAndStackFoundations §3.9 depends on the order in which they reach that roadmap, which no edit here decides

Both notes say that DivisorClassesOnSurfacesOverFiniteFieldsPartIII, two parts of TwistedBundlesAndHermitianPencils and other open work also add a §3.9 to SchemeAndStackFoundations Layer 3. §3.9 is still the next free id of that layer on content main (`8c4420fa5`, the layer ends at §3.8). The worker's placement check accepts the unit there (output below). The second addition to merge renumbers itself and its citations at the port, as both notes say. Neither note asks for an edit.

## Pattern search

- **Supplier conventions in the other units.** The other units were checked against their suppliers' Conventions for the Frobenius convention and the letter of the Néron model.
  - The unit for NeronModelsAndSemistableAbelianVarieties §5.9 uses geometric Frobenius on `H¹`, as that roadmap's Convention 9 says ("Local Euler polynomials use geometric Frobenius on `H¹`").
  - The Conventions of AbelianSchemesAndArithmeticModuli and HeightsRationalPointsAndObstructions fix neither a Frobenius nor a letter for the Néron model. So the units for §A4.15 and §1.20 stay as they are; §1.20 defines its own `N⁰`, `M⁰` for `A` and `A^∨`.
  - The unit for NeronModelsAndSemistableAbelianVarieties §5.8 names no Néron model.
- **Exponent claims elsewhere.** No other Check, docstring of `Suggested.lean` or unit claims which exponents pass the test of §2.1 (searched for "exponent" and "residue cardinality").

## Checks

**Elaboration.** I ran `lake env lean packages/NeronModelsAndHeightsPartII/Suggested.lean` from the content checkout. It exits 0. The only output is six warnings `declaration uses sorry` (lines 135, 147, 163, 187, 326, 342). The file is unchanged and no README statement carried by a Lean declaration changed, so no `#check @` comparison was needed. The elaborated types in the job's signature list still match the README.

**Dependency check.**

```
depcheck: 157 roadmaps, 1036 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line.

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); NeronModelsAndHeights (#9780 at f376c6a); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6)
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations** (`roadmaps resolve`). It returns the same three leads as in round 1:
- AbelianDualityAndLifting §1.1, an accepted board design;
- AbelianSchemesAndArithmeticModuli §A4.15 and HeightsRationalPointsAndObstructions §1.20, which are this package's units.

It finds no Lean name that resolves nowhere.

**Supplier additions.** I ran the worker's `additions.apply_package` on a temporary copy of the content tree's `TauCetiRoadmap/` folder, then `supplier_addition` for each supplier. Results:
- apply problems `[]`;
- AbelianVarietiesOverFiniteFields `[]`, SchemeAndStackFoundations `[]`, NeronModelsAndSemistableAbelianVarieties `[]`, AbelianSchemesAndArithmeticModuli `[]`, HeightsRationalPointsAndObstructions `[]`.

The content checkout is unmodified (`git status --short` is empty).

## Supplier citations of the changed sections

The changed text adds no citation. The two changed units cite the same sections as before; I re-read them for the sentences touched.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AbelianVarietiesOverFiniteFields §1.9 (unit) | WeightsInEtaleCohomology §2.1 | main | yes | geometric Frobenius is `π_A⁻¹` on `V_ℓ A`; sentence unchanged apart from the added clause |
| NeronModelsAndSemistableAbelianVarieties §5.9 (unit) | ArithmeticGaloisRepresentations §6.3 | main | yes | **Local Euler factors**; renaming only |
| NeronModelsAndSemistableAbelianVarieties §5.9 (unit) | AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.1 | main | yes | polarization over `K`, dual pairing; renaming only |

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.1 Check, exponents that occur | `𝔽_q[[t]]` with `m = 1, q, q²`; `p` odd with `m = 2`; `𝔽_4[[t]]` with `m = 2`; `𝔽_2[[t]]` with `m = 4` | `id`: `ζ¹ = ζ`; `1 ⊗ φ⁻ʲ`: `φ⁻ʲ(ζ)^{qʲ} = ζ`; `(x + 1)² − x² − 1 = 2x ≠ 0`; on `𝔽_4`, `ω² = ω + 1 ≠ ω`; `q = 2`, `m = 4 = q²` passes via `1 ⊗ φ⁻²` | true in both directions | retitled, completed |
| §2.1 Check against the other Checks of §2.1 | *Direction* (`1 ⊗ φ`); *Integral closedness* (`𝔽_p + t𝔽_(p²)[[t]]`) | `1 ⊗ φ` gives `σ(ζ)^m = ζ` only for `m` with `φ^{−1} = x^m`, no positive `m`; `F ∩ C = 𝔽_(p²)` there, so `m = p` fails | agree | none |
| unit §1.9, sentence on the Conventions | §1.5 and §2.1 of the supplier | both use geometric Frobenius on main; the sentence names §1.9 an exception to the row and nothing more | true | applied differently |
| unit §5.9, renamed letters | split `I_n`, nonsplit, additive, good | `M_k⁰ = 𝔾_m`: `det(1 − qT·q⁻¹) = 1 − T`; norm-one torus: `1 + T`; unipotent: `1`; `(1 − ᾱT)(1 − αT)` | values unchanged | letters only |

## Notes for the maintainer

- **No names changed.** No Lean name or section id of this roadmap changed, and no citation changed.
- **The renaming is unit text only.** The letter change in the unit for NeronModelsAndSemistableAbelianVarieties §5.9 is text inside the unit. This roadmap's README still writes `N`, `N⁰` for the Néron model in its own sections and in the contract that restates §5.9, as its Conventions define them.
- **After the port.** AbelianVarietiesOverFiniteFields will have a Conventions row ("Geometric Frobenius never appears except as `π_A⁻¹` on `V_ℓ A` in 2.1") that its own §1.5 and the new §1.9 both go beyond. The unit now says so for §1.9. Correcting the row is that roadmap's next revision, which an addition may not make.
- **Ownership against open pull requests.** I did not re-check it: no new statement or construction was added.

## Beyond the filed text

- The completed §2.1 Check: the exponents that pass the root-of-unity test are exactly the powers of `q`, with two failing exponents as controls.
- The sentence in the unit for AbelianVarietiesOverFiniteFields §1.9 relating it to that roadmap's Frobenius convention.

## Doubts about the filed text

None.

## Filed text

| filed section (board issue 45399) | where in the roadmap | status |
| --- | --- | --- |
| §1 Needs, addition (1) | AbelianVarietiesOverFiniteFields §1.9 (unit) | statement same; one explanatory sentence extended (2a/C01) |
| §1 Needs, addition (3) | NeronModelsAndSemistableAbelianVarieties §5.9 (unit) | statement same; the Néron model written `M`, `M⁰` as the supplier writes it (2a/N01) |
| §2 (g) (route through §2.1) | §2.1 Checks | statement same; one Check retitled and completed (2b/C01) |
