# Repair round FIX-RT-DimensionModulesAndDefinableSubspaces~1

Neither red-team pass (RT-DimensionModulesAndDefinableSubspaces~1a, ~1b) raises a finding: both list "Findings: none" (pass a) or "no finding (P1 or P2)" (pass b) and accept the roadmap. There is therefore no `## <finding>` section for a finding. The small corrections and format notes were each checked against the sources, the supplier heads and the pins, and applied. One part of one format note (~1a/N02, the Check of 5.1) is not applied because its premise does not hold; it has the one section below.

Overlapping items, settled once:

- ~1a/C01 and ~1b/C01 (the universe of the module of points) are the same correction.
- ~1a/C02 and ~1b/C03 (the products of 3.2 against ContinuousRankLatticesAndFiltrations §9.2) are the same correction.

## RT-DimensionModulesAndDefinableSubspaces~1a/N02 (note) — applied differently

Applied: §1.1 added to the `*Needs:*` lines and Dependencies sentences of 2.2, 2.3, 2.4 and 3.2. Each of these routes names an axiom of 1.1: (P0) in 2.2, (P2) in 2.3, (P4), (P5) and 1.1(a) in 2.4, and (P2) in 3.2. One-clause forward-pointer notes added to the Checks of 1.3 and 4.4 and to the remark after the route of 4.2. Not applied: the Check of 5.1 cites "2.1, Checks", which is an earlier section, not a forward one, and 5.1 reaches 2.1 through 2.4. No clause is needed there.

The same pattern search found 6.2: its route ("Scaling val by 1/m keeps (P0)–(P6)") names the axioms of 1.1, but its needs reached 1.1 only through 5.x and 6.1. §1.1 was added to its `*Needs:*` line and its Dependencies sentence too. Every other section whose route names (P0)–(P6) or 1.1(·) already lists §1.1. That is 1.2, 1.3, 2.1, 3.3, 3.4, 4.1, 4.2, 4.6, 5.2, 5.3, 7.1 and 7.2, found by a scan of every section.

## Small corrections and format notes applied

| item | verified against | change |
|---|---|---|
| ~1a/C01, ~1b/C01 | `Suggested.lean`: `W : Type (max u w 1)` in `CalculusData.IsStrict.exists_isRepresentation` and `CalculusData.IsDimensionModule.exists_isFiniteMassSystem`. A chain carries arities (`Type`, so in `Type 1`), objects (`Type w`) and cover matrices over R (`Type u`). | Conventions, "Rings and arities": "range over all arities and objects … the larger of that universe and the universe above the arities" → "range over all arities, objects and matrices over R … the largest of the universe of R, that universe and the universe above the arities". |
| ~1a/C02, ~1b/C03 | ContinuousRankLatticesAndFiltrations §9.2 at its open head: A ⊕ B, ∏_j A_j only for A_j ∈ Sub(ι) (one arity) as a member of Sub(ι × J), U^ι as the case A_j = U with ι = 1. | 5.1, third bullet: "the direct sums, products and powers of 3.2 are those of §9.2" → "the direct sums and powers of 3.2, and its products whose blocks all have one arity, are those of …§9.2; a product of 3.2 with blocks of different arities is the intersection of the preimages of its factors under the block projections p_j". Same pattern in the supplier contracts: "§9.2: direct sums, products and powers" → "direct sums, products of factors of one arity, and powers". The Scope sentence (§§9.1–9.4, "their constructions") makes no such claim and is unchanged. |
| ~1a/C03 | 6.2(b) needs positive mass, as its third Check says. A finite-mass system of mass 0 has W = 0 by strictness, and no dimension module exists on it (6.1(b): dim W = 1). | Second Check of 8.2: "In the dimension module of a finite-mass system (6.2)" → "… of a finite-mass system of positive mass (6.2(b))". The Dependencies sentence ("The second Check of 8.2 also uses 6.2 …") stays true. |
| ~1a/N01 | LatticeSystemsWithRealScalingAndPlaces at its open head: (L3) is in §3.1 (A ∩ t⁻¹B, tA + B, A ⊕ B are lattices); §3.2(b) has ind strictly increasing. | Third Check of 2.1: "by axiom (L3) there" → "by axiom (L3) of LatticeSystemsWithRealScalingAndPlaces §3.1"; "in §3.2(b) there" → "in LatticeSystemsWithRealScalingAndPlaces §3.2(b)". No other "there" after a section sign in the README. |
| ~1b/C02 | Pinned Tau Ceti, `TauCeti/Order/HarderNarasimhan/Basic.lean`: `structure RankDegree` with `rank : L → ℕ`, `rank_strictMono`, `rank_sup_add_rank_inf` on a lattice L. | "From Tau Ceti": the list of rank functions now adds "the strictly monotone modular rank with values in ℕ on a lattice of `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`), which carries no matrices and no relative images or preimages". "Nothing" stands: it is not a supplier. |
| ~1b/N01 | LSABC26 at commit 6b1a33c, src/New/Foundations/RankModule/Definable.lean: the formula structure's fields are Var, Eqn, fintypeVar, fintypeEqn, label, eqn, out, onto. The structures of Premodule.lean, Defs.lean, Points.lean and Hom.lean share no field name with `Suggested.lean`. | Conventions, "Sources": "No declaration name … is a declaration name of LSABC26." → "With full names, no declaration name … is a declaration name of LSABC26; two field names of `LabelledFormula`, those of its type of variables and of the finiteness of that type, are also field names of the formula structure of LSABC26." |

## The adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Universe of the module of points (Conventions) | R : Type 0, objects in Type 0; R : Type 2, objects in Type 0; R : Type 0, objects in Type 3 | type of chains in Type (max 1 w u): Type 1, Type 2, Type 3; F ⊆ Π_σ (ν_σ → R) in the same universe; Lean `max u w 1` gives 1, 2, 3 | agrees with the Lean | stated |
| 5.1: products with blocks of one arity are those of §9.2 | J = {1, 2}, μ_j = ι, e(j, i) = (i, j) | 3.2: x∘e(j, ·) ∈ A_j; §9.2: (x(i, j))_i ∈ A_j: the same set | holds | stated |
| 5.1: a general product is ⋂_j p_j⁻¹A_j | 𝔽₂³ split as 1 + 2, A_1 = 0, A_2 = diagonal; J = ∅ | {(0, a, a)} on both sides; empty product = W^∅ = 0 = the one subspace = empty intersection in W^∅ | holds (3.2(a)) | stated |
| 5.1: direct sums and powers | two blocks; U^ι as all blocks of arity one with A_j = U | §9.2 A ⊕ B and U^ι (the case A_j = U, ι = 1): same points | holds | none |
| 8.2, second Check, with positive mass | E = ℤ/4 over ℤ, mass 1, Λ = {g}, U_g = 2ℤ/4, e = g with data (g; no rows; (1)); system on W = 0 | value p(U_g ∩ ker k) = 2ℤ/4 = e(U); mass 0: 6.2(b) excluded, and 1 = dim ⊤ ≤ dim ⊥ = 0 rules out a dimension module | holds; the hypothesis is needed | hypothesis added |
| 2.1, third Check, citations | (L3) and §3.2(b) at the supplier head | (L3) gives tA + B and A ∩ t⁻¹B in L(ι); for A ⊊ B, ind B − ind A = rel(B, A) > 0 | holds | citation named |
| From Tau Ceti, `TauCeti.RankDegree` | the structure's fields at the pin | rank : L → ℕ, strictly monotone, modular; no matrix, no module | as stated | stated |
| Field-name sentence (Conventions) | all field names of `Suggested.lean` against the structures of five LSABC26 files | coincide: Var, fintypeVar; differ: Eqn/Equation, fintypeEqn/fintypeEquation, label/labelling, eqn/equations, out/output, onto/surjective_fromRows, Obj/Object, hom/homSet, mapSup/relImage, infComap/relPreimage, val/value, eq_of_val_le/eq_of_one_mem_homSet | two coincide | stated |
| Needs of 2.2, 2.3, 2.4, 3.2, 6.2 with §1.1 | edges 2.2→1.1, 2.3→1.1, 2.4→1.1, 3.2→1.1, 6.2→1.1 | every edge points to an earlier section; section check 0 findings | no cycle | added |
| Forward pointers of 1.3, 4.2, 4.4 | the needs of 1.3 (§1.1), 4.2 (§§1.1, 3.1, 3.3, 4.1), 4.4 (§§3.2, 4.1, 4.3) | none contains 2.1, 3.2, 5.2 or 4.6; 4.6's route uses 4.4(a), so the 4.4 Check is forward | true | clause added |

## Checks

- **Elaboration.** `lake env lean packages/DimensionModulesAndDefinableSubspaces/Suggested.lean` (from the content checkout): no errors. Five warnings "declaration uses `sorry`", at lines 173, 193, 294, 308 and 382: the five headline theorems. `Suggested.lean` is unchanged this round.
- **Binders.** A scratch copy of the file with `#check @name` for all 24 declarations elaborated once. Every declaration carries its binders in its own signature (the file has no `variable` block). Each elaborated type agrees with its README statement, including `W : Type (max u w 1)` in the two existence theorems, which the corrected Conventions now describe. No change.
- **Dependency check**, as run:

      depcheck: 55 roadmaps, 190 edges, 0 problem(s)

- **Section check**, as run:

      sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Citations** (`roadmaps resolve` on the README after the edits): no cross-roadmap citation and no Lean name found nowhere. `TauCeti.RankDegree` resolves at the pin.
- **Gate failures listed in the brief:** none.

## For the maintainer

- No Lean name changed and no section id changed. Nothing other roadmaps cite is affected. No supplier addition (`additions.json` stays `{"additions": []}`), and `plan.json`, `metadata.toml` and `sources.toml` are unchanged. No new source is cited. The LSABC26 files read to check ~1b/N01 are those the manifest's LSABC26 entry already covers, at the same commit.
- The `*Needs:*` and Dependencies lines keep the bare form `ContinuousRankLatticesAndFiltrations 10.1` for suppliers that are still open pull requests. With `§` the package section check reports them UNRESOLVED against main. The edges are the same either way, and the signs can be restored once the suppliers reach main. This round added only ids of this roadmap's own to those lines.
- Ownership: no new construction was added this round, so there was no ownership question to settle. Both passes searched main and the open roadmap pull requests by object and found no other owner.
- Both passes raise scope and licence questions for the humans (LSABC26 as the only source of the headlines). Those are for the maintainers, and nothing here changes because of them.
