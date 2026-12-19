# Review of GarsideTheory (pull request #7219 at 28427ac)
**Verdict:** accepted

**Summary.** Accepted: this head repairs all three findings of the previous review, and a full pass over the mathematics, the sources that can be read and the 22 Lean statements found nothing false, unsupported or unowned. There are three small corrections (two clauses of the Summary's headlines that can be stated at the pins are neither stated nor named in the module docstring; the Lean centre theorem is weaker than §6.2; `metadata.toml` lacks the core key) and one format note, none blocking. Nothing is left for a human to decide; the book of Dehornoy, Digne, Godelle, Krammer and Michel and Michel's article could not be read, so their locators remain unchecked.

## C01 — Two clauses of the Summary's headlines can be stated at the pins, and `Suggested.lean` neither states them nor names them as omitted

The module docstring says "Three headline statements of the README are not stated here", which a reader takes to mean that everything else in the headline list is in the file. Two clauses are not. The first is in "Normal forms": that `p` and `p + r` of the left normal form are the greatest and least exponents with `Δ ^ p ≤ x ≤ Δ ^ (p + r)`. The file defines `garsideInf` and `garsideSup` by these extremal descriptions and `superSummitSet` through them, but no statement ties them to the normal form of `IsGarsideMonoid.existsUnique_leftNormalForm`, so the `inf` and `sup` of §3.2 that LinearityOfBraidAndArtinGroups reads off are not tested. The second is in "Groups of fractions": that the divisibility orders extend to lattice orders on `G`.

Both elaborate against the file as it stands, with `sorry`:

```lean
theorem probe_inf_sup (h : IsGarsideMonoid Δ) (hΔ : Δ ≠ 1) (g : EnvelopingGroup N) (p : ℤ)
    (l : List N) (hl : ∀ x ∈ l, x ∣ Δ ∧ x ≠ 1 ∧ x ≠ Δ)
    (hc : l.IsChain (fun x y => ∀ s, s ∣ Δ → s ∣ x * y → s ∣ x))
    (hg : g = EnvelopingGroup.of Δ ^ p * (l.map EnvelopingGroup.of).prod) :
    garsideInf Δ g = p ∧ garsideSup Δ g = p + l.length := by sorry
theorem probe_lattice (h : IsGarsideMonoid Δ) (g g' : EnvelopingGroup N) :
    ∃ j, (∃ a : N, j = g * EnvelopingGroup.of a) ∧ (∃ a : N, j = g' * EnvelopingGroup.of a) ∧
      ∀ k, (∃ a : N, k = g * EnvelopingGroup.of a) → (∃ a : N, k = g' * EnvelopingGroup.of a) →
        ∃ a : N, k = j * EnvelopingGroup.of a := by sorry
```

The smallest change is to add the first (it is the one a consumer uses), and either add the second or say in the docstring that the lattice orders on the group are left to the README.

## C02 — `center_artinGroup_eq_zpowers` says less than §6.2

§6.2 (line 875) says which power generates the centre: `Δ` when `π` is the identity, that is when `w₀` is central in `W`, and `Δ ^ 2` otherwise. The Lean statement concludes only that the centre is `zpowers (φ Δ)` or `zpowers (φ Δ ^ 2)`, so a proof of it does not have to decide the case, and type `A₂` (where only `Δ ^ 2` is central) and `M 0 1 = 4` (where `Δ` is) are not told apart. The docstring describes the disjunction accurately, so nothing false is stated. If the full statement is wanted, the first disjunct could be made equivalent to the longest element being central, with `CoxeterSystem.IsLongest` from `TauCeti/GroupTheory/Coxeter/LongestElement.lean`; otherwise say in §6.2 that the Lean statement leaves the case open.

## C03 — `metadata.toml` does not mark the roadmap as core

The file holds only `topic = "math.GR"`. The roadmap is group theory and the theory of monoids, which the repository's README counts among the core areas, and the other `math.GR` roadmaps on main (AmenableGroups, AutomorphismsOfFreeGroups, ChevalleyGroups, CohomologyOfGroups and others) carry `core = true` after the topic. Without the line, workers that choose core roadmaps pass this one over. Add `core = true`.

## N01 — "in boundedly many ways" in the first sentence of the Summary

Line 4 describes atomicity as "every element is a finite product of atoms in boundedly many ways". What is bounded is the number of factors, not the number of factorisations; "every element is a product of atoms, with a bound on the number of factors" would say what the Conventions define.

## Verified sound

Previous findings at this head:

- R01 (headlines absent from `Suggested.lean`): repaired. The file now has 22 theorems, among them Ore's theorem, torsion freeness, the unique left normal form, the super summit set, gcds, the parabolic criterion, Crisp's theorem, the centre and the simply laced folding, and the docstring names three headlines as not statable with the missing carrier of each. What remains is C01.
- R02 (§1.1 norm bullet): repaired. "The norm `‖1‖` is `0` or `⊤`, and it is `0` exactly when `x * y = 1` implies `x = 1` and `y = 1`"; the bicyclic monoid is now a Check.
- R03 (§2.3 torsion Check): repaired. "For a group this is equivalent to Mathlib's `IsMulTorsionFree`, which asks `a ^ n = b ^ n → a = b` for `n ≠ 0` only of commuting `a` and `b`"; the two matrices are those I recomputed.
- C01–C04, N01, N02: all applied (§2.3 pointer; Summary's recognition wording; `permCoxeterSystem` and its lemmas cited in §6.3; Godelle's (L3′) and Lemme 2.4(i); Lean names in the README; Mortada's journal reference).
- The earlier question on the bound `k = ‖Δ‖` in §3.3: settled. Gebhardt and González-Meneses, proof of Corollary 3.9, quote the bound `‖Δ‖ − 1` on cyclings and decyclings for every Garside group of finite type, which implies the README's statement since cycling never lowers `inf`.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 norm of `1` | bicyclic; left cancellative with unit `1` only | `xyz = 1` with factors ≠ 1 gives `x(yz) = 1`, `yz ≠ 1`; `xy = 1` ⇒ `x(yx) = x` ⇒ `yx = 1` | holds | none |
| §1.1 criterion | `aba = b²`, ν(a)=1, ν(b)=2 | both sides 4; ν(1)+ν(1) ≤ ν(1) forces ν(1)=0 | holds | none |
| §1.1 atoms generate (Paris survey, Lemma 4.1) | source read | same statement for atomic monoids | supported | none |
| §1.2 gcd and `(ca) ∧ (cb) = c(a ∧ b)` | common divisor `d` | `d ∨ c = ce`, `e ∣ a`, `e ∣ b`, so `d ∣ c(a ∧ b)` | holds | none |
| §1.3 Ore, Lean `EnvelopingGroup.ore` | `au = bv` | `b⁻¹a = vu⁻¹`: right multiples give fractions `a b⁻¹` | sides agree | none |
| §1.3 Malcev Check | 8 generators | `b⁻¹a = b′a′⁻¹ = d′c′⁻¹`, `d⁻¹c = b′a′⁻¹` ⇒ `cc′ = dd′` in the group | holds | none |
| §2.1 Garside monoid (Dehornoy, Déf. 1.4), `IsGarsideMonoid` | trivial monoid; ℕⁿ; `aba = b²` | Δ=1 divisors {1}; (2,…,2) has 3ⁿ divisors; `ab` left, not right, divisor of `b²` | definition matches source | none |
| §2.2 `∂`, `τ`, Prop. 2.1 | B₃⁺; source read | `s∂s∂∂s = sΔ = Δτs` ⇒ `∂∂s = τs`; source lists (C0), (C1), (C2), (C3), right cancellation, atomicity deduced | holds | none |
| §2.3 torsion Check | `SL(2, ℤ)` | `xy`=[[0,1],[−1,1]], `yx`=[[1,1],[−1,0]]; products [[−1,0],[−2,−1]] and [[−1,2],[0,−1]] | holds | none |
| §2.3 irreducible fractions, torsion (Dehornoy 3.7; Paris survey 4.4) | sources read | unique `x⁻¹y` with `x ∧ y = 1`; join of `1, g, …, gⁿ⁻¹` fixed by `g` | supported | none |
| §3.1 head, greedy form (Dehornoy 3.2, 3.4, 3.5, 3.10) | B₃⁺: `x²y`, `yxyx`; local sliding | `∂x ∧ xy = yx ∧ xy = 1`; `yxyx = Δx`; `∂s = u∂(su)` ⇒ `∂(su) ∧ t′ = 1` | holds | none |
| §3.2 normal form, inverse formula; Lean `existsUnique_leftNormalForm` | `x`, `xy⁻¹` in B₃ | `x⁻¹ = Δ⁻¹τ⁻¹(yx) = Δ⁻¹(xy)`; `xy⁻¹ = Δ⁻¹·y·(yx)`, inf −1, sup 1 | holds | C01 |
| §3.3 cycling, SSS; Lean `superSummitSet` theorems | `x` in B₃; `r = 0`; trivial monoid | `c g = Δᵖx₂⋯x_rτ⁻ᵖ(x₁)`; `ι(g⁻¹) = ∂x_r`; SSS x = {x, y}; trivial group gives {1} | holds | none |
| §3.3 locators (Franco–González-Meneses 3.5, 3.7, 4.8, 4.12; Gebhardt–González-Meneses 3.2–3.5, 3.10, 3.13) | sources read | summit class = least length; chain by simple conjugations; gcd closure; `𝔭 = ι(g) ∧ ι(g⁻¹)` | supported | none |
| §4.1 reversing | `aba = b²`; `ab = b²a` | `a⁻¹baa → babba·b⁻¹a⁻¹b⁻¹` in 4 steps; `a⁻¹ba → b(a⁻¹ba)b⁻¹`; `t + 1/2` not `2ⁿt + k` | holds | none |
| §4.1 locators (Dehornoy 4.2, 4.3, 4.5, 4.7, 4.8, 4.10, 5.5, 5.10; Paris survey 4.5) | sources read | hypotheses (C0⁺), (C1), (C2); 4.10(ii) adds all right lcms | supported | none |
| §4.2 cube condition, recognition (Dehornoy 5.3, 5.6–5.9, 6.1, 6.14, 6.15) | `aba = b²` | closure {ε, a, b, ab, ba, bab}, Ω = abab; clause (iii) as in 6.14 | supported | none |
| §5.1 Artin monoid; Lean `artinMonoidRel`, `prod_map_gen_dvd_iff` | `i = j`; `M i j = 0`; `M i j = 3` | braid word `[i]`, trivial relation; empty words; `κ(sᵢ)² = σᵢ² ≠ 1` | holds | none |
| §5.2 reduction lemma, cancellation | m = 3, 2, 0; `ab = ac`; `ac = bc` | `z = 1`; `x = σⱼz`; never; second presentation is complemented, first is not | holds | none |
| §5.3 head `L` (Paris 2002, 2.1–2.3; Paris survey 3.11, 3.12) | m = 3, `σᵢσⱼσᵢσᵢ`; m = 0, `ijji` | `L = sᵢsⱼsᵢ`; `L = sᵢsⱼ`, left descent {j} of `sⱼsᵢ` is right descent of `sᵢsⱼ` | holds | none |
| §5.4 `Δ_T`; Lean `exists_forall_gen_dvd_iff_finite` | `T = ∅`; infinite `T`; A₃, `T = {0, 2}` | `x = 1`, trivial group; support finite, `W_T` infinite; length 6 | holds | none |
| §5.5 Crisp; Lean `injective_of_respectsLcms` (Godelle 1.4, 1.5, 0.1, (L3′); Paris 2002, 5.2) | one generator to 1; equal images; B₂→A₃; `M 0 1 = 3` | not injective, excluded by first hypothesis; excluded by length; both products `Δ`, length 6; lengths 5 ≠ 4 | holds | none |
| §6.1 Garside structure; Lean `exists_isGarsideMonoid` | `B = ∅`; I₂(m) | Δ = 1, card 1; 2m simples, π swaps iff m odd; `sᵢw₀ = w₀s_(πi)` | holds | none |
| §6.2 centre; Lean `center_artinGroup_eq_zpowers` | one generator; A₂; `M 0 1 = 4`; `M 0 1 = 2`; `B = ∅` | ℤ = ⟨σ⟩; Δ² = (σ₀σ₁)³; Δ central; graph disconnected; `Connected` needs nonempty | holds, Lean weaker | C02 |
| §6.3 type A | n = 3, 4; n ≤ 1 | Δ₄ = (σ₀σ₁σ₂)Δ₃, 3 + 3 = 6; trivial group | holds | none |
| §6.4 foldings; Lean `exists_injective_artinGroup_simplyLaced` | Mathlib's `B n`, `F₄`, `H₃`, `H₄`, `I`, `E₆`, `E₈`, `D` entries read | 4 at (n−2, n−1); F₄ pairs carry 2×A₂, A₃, A₂; H₃ chain 1-2-3-5; H₄ chain 1-3-4-5; each `p` covers `B′`; bipartite product has n(n+1)/2 letters | holds | none |
| Lean `garsideInf`, `garsideSup` | trivial monoid | sets are all of ℤ, junk value, harmless since the theorems need no `Δ ≠ 1` there | sound | C01 |
| One-tactic probe | all 22 theorems | none closes with `simp`, `rfl`, `infer_instance` or `constructor <;> simp` | no padding | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | RootSystems §3.4 | yes, on main | yes: product of the parabolic subgroups when the entries across are 2, each the Coxeter group of its restricted matrix | |
| 6.4 | RootSystems §3.5 | yes, on main | yes: `finite_iff_forall_connectedComponent` with the valid types; its D n joins n−2 and n−1 to n−3, the tree used for D₆ | |

Downstream use: Garside structure of a spherical Artin group, 5 clauses: `M`, finite `W` → Mathlib `CoxeterMatrix`, `Finite M.Group`; `A⁺(M)` → §5.1, `ArtinMonoid`; Garside element and lattice → §§5.3, 5.4, 6.1, `ArtinMonoid.exists_isGarsideMonoid`; embedding and fractions → §§2.3, 6.1, `ArtinMonoid.exists_injective_toArtinGroup`; torsion → §2.3, `artinGroup_eq_one_of_isOfFinOrder`.

Downstream use: `inf` and `sup` of a braid, as LinearityOfBraidAndArtinGroups §4 reads them, 3 clauses: left normal form → §3.2, `IsGarsideMonoid.existsUnique_leftNormalForm`; `inf`, `sup` → §3.2, `garsideInf`, `garsideSup`; their equality with `p`, `p + r` → §3.2 in the README, no Lean statement (C01; the trial statement elaborates).

Downstream use: simply laced folding, 5 clauses: components and products → §5.4, RootSystems §3.4; types → RootSystems §3.5; assignments → §6.4; Crisp's theorem → §5.5, `ArtinMonoid.injective_of_respectsLcms`; group-level injectivity → §§2.3, 6.1, `exists_injective_artinGroup_simplyLaced`.

- Source locators checked against the text: 59 (Dehornoy 2002, 32; Franco–González-Meneses, 4; Gebhardt–González-Meneses, 6; Paris survey, 7; Paris 2002, 6; Godelle, 4); Mortada's Theorems 2.3 and 2.7 and Lemma 2.9 were matched by their headings only.
- Library declarations opened at the pin: Mathlib `IsMulTorsionFree`, `isMulTorsionFree_iff_not_isOfFinOrder`, `OreLocalization.OreSet.ore_eq`, `CoxeterSystem.alternatingWord`, `CoxeterSystem.braidWord`, eight named Coxeter matrices; Tau Ceti 24 (Artin, braid, `permCoxeterSystem`, longest element, parabolic, restriction, graph, `DynkinType.coxeterMatrix`). No `Group` instance on an Ore localization was found in `Mathlib/GroupTheory/OreLocalization/`.
- Cross-roadmap citations resolved: RootSystems §§3.4, 3.5 (main); GeometricTopology §4.12 (main and this head); LinearityOfBraidAndArtinGroups' citations of §§3.2, 5.1–5.3, 6.1, 6.3, 6.4 all exist here.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 179 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the three folders of the pull request.
- Elaboration: 22 `sorry` warnings and nothing else; `#check @` of the declarations matches the README statements, no binder lost; all 32 Lean names occur in the README; two trial statements elaborated.
- Pull request text: the title and the description's paragraph on this folder agree with the head.

Overlap check: read RightAngledArtinGroups, SoergelBimodules, RootSystems, SurfaceBundlesAndMappingClassGroupsOfSpheres. Finite Coxeter types and products of parabolic subgroups: owner RootSystems, cited. Braid-group Garside statements: GeometricTopology §4.12 keeps its statements and, at this head, says they are obtained from GarsideTheory §§3.2, 3.3, 6.1–6.3, which proves them; SurfaceBundlesAndMappingClassGroupsOfSpheres cites GeometricTopology §4.12 for them. RightAngledArtinGroups and SoergelBimodules use Artin groups and the normal form without owning them. No other roadmap, on main or open, states an Artin monoid, an enveloping group of a monoid or a summit set.

Source independence: 59 passages compared with 6 sources at the verified locators and 8 further (the torsion argument, local sliding, the definition of respecting lcms, the reduction lemma's statement, three docstrings, the determinism bullet), none shared beyond forced formulas; largest share Dehornoy 2002, 33 of 71 citation groups; contents compared with Dehornoy 2002: independent (Layer 1 adds the norm criterion and Ore's theorem to its §1, Layer 2 draws on its §§1–2, Layer 3 joins its §3 to the conjugacy theory of two other articles, Layer 4 merges its §§4–6; the order 1 → 2 → {3, 4} is forced by the needs lines). The book of Dehornoy, Digne, Godelle, Krammer and Michel and Michel's article could not be read.

Research link: Layers 5–6 are the Brieskorn–Saito and Deligne (1972) Garside structure that Paris (2002, §5) combines with Crisp's lcm-respecting homomorphisms to embed Artin monoids in their groups; Layer 3 is the conjugacy theory of Elrifai–Morton (1994) and Gebhardt–González-Meneses (2010); LinearityOfBraidAndArtinGroups consumes Layers 3, 5, 6. Rests on the README and Paris 2002 §5 (read).

Scope: mainstream mathematics — Dehornoy (Ann. Sci. ÉNS 35, 2002), Paris (Comment. Math. Helv. 77, 2002), Brieskorn–Saito and Deligne (Invent. Math. 17, 1972), Michel (J. Algebra 215, 1999), Godelle (Algebr. Geom. Topol. 2, 2002); Godelle read from its running head, Michel by its Elsevier DOI, the others as their arXiv texts and the README give them. No cited author matches the pull request's author.

## Not verifiable

- Dehornoy, Digne, Godelle, Krammer and Michel, *Foundations of Garside Theory*: no legal copy found (arXiv holds only the front matter; an address on an author's site returned "not found"). Its 11 locators in §§2.1, 3.3, 5.2, 5.4, 6.1 and 6.2 are unchecked.
- Michel, J. Algebra 215 (1999): the DOI resolves to a paywalled page; its locators in §§5.2, 5.3, 6.1 and 6.2 are unchecked.
- Dehornoy and Paris, Proc. London Math. Soc. 79 (1999): no legal copy found; one locator in §2.1.
- Mortada: Theorems 2.3 and 2.7 and Lemma 2.9 were matched by their headings; Definitions 2.5 and 2.6 were not reread this round.
- Brieskorn–Saito, Deligne, Crisp, Elrifai–Morton, Garside and Malcev are cited without locators and were not opened.

## Source issues

- **Misprint** in Dehornoy 2002 at Définition 4.5, p. 28 (arXiv version): the source defines u\_f v as the positive word whose inverse ends the reversed word; it should be the positive word that begins it, as Lemme 4.7 and Proposition 4.8 use; affects nothing.
- **Error** in Paris 2002 at Proposition 2.1, pp. 2–3 (arXiv version): the source lets E be any finite set with the two closure properties, which the empty set satisfies; it should require E nonempty, equivalently 1 ∈ E; affects nothing.

## For the human reviewers

- none
