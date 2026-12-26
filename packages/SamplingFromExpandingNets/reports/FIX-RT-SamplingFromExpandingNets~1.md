# FIX-RT-SamplingFromExpandingNets~1

Both red-team passes of round 1 accepted the package with no finding. Pass a lists three small
corrections and four format notes, pass b two small corrections and four format notes; two pairs
overlap. Every item is settled below, one section each.

## RT-SamplingFromExpandingNets~1a/C01 (small correction) — applied

1.2 Locator: "SAM/Balance.lean (…, the averaging laws), SAM/Turn.lean (the refresh law)" →
"SAM/Balance.lean (…, the averaging laws, the refresh law ravg_refresh), SAM/Turn.lean (the
reorderings of iterated averages)". Checked at commit 25d68c0: Turn.lean holds only ravg_last,
ravg_first and ravg_blocks; ravg_refresh is in Balance.lean (OAI26lib cache, Balance line 181).

## RT-SamplingFromExpandingNets~1a/C02, RT-SamplingFromExpandingNets~1b/C01 (small correction) — applied

`HyperfiniteLengthCategoriesPartIV 1.4` added to the *Needs:* line of 2.8 and to its Layer 2
Dependencies entry. The Part IV contract now names shift(X, a)_t = X_(t−a) under §1.4(d), where the
board design defines it. A scan found no other section that uses shift, span or + of flags without
§1.4.

## RT-SamplingFromExpandingNets~1a/C03 (small correction) — applied

The 2.13 Check "One round" keeps its sentence and adds an instance read from the definition. Take
one letter j, with branches to i₁ and i₂, X(i₁) ≠ ⊥ and X(i₁) ⊓ X(i₂) = ⊥. Then
y_nil ∈ X(i₁) ⊓ X(i₂), so game(1, i) = ⊥. Joining or summing the branches would give
X(i₁) ⊔ X(i₂) ≠ ⊥.

## RT-SamplingFromExpandingNets~1a/N01 (format note) — applied

`Suggested.lean`: the 156-character docstring line is broken after "flags." and the paragraph
rewrapped, so every line has at most 100 characters. The file still elaborates; it declares
nothing.

## RT-SamplingFromExpandingNets~1a/N02 (format note) — applied

"Words with other meanings" gains a clause: a tiny or slim type (1.2(c)) has budget q or q⁴. It is
not a tiny element at a scale (HyperfiniteLengthCategoriesPartII §1.2(d)), nor a slim measure. Slim
measures are HyperfiniteLengthCategoriesPartII §4.10(c), not §4.12(a) as the note says: §4.12(a)
defines *light*.

## RT-SamplingFromExpandingNets~1a/N03, RT-SamplingFromExpandingNets~1b/N04 (format note) — not actionable in this package: the package carries each addition as the unit alone

`additions.json` has no field for lines in SamplingAndDiscreteFourierAnalysis's own Dependencies.
So the sentence "2.5 uses 1.3", and the Mathlib names for its Layers 1–2, are added at the port.
The units' own *Needs:* lines are complete: 2.5 cites 1.3.

## RT-SamplingFromExpandingNets~1a/N04 (format note) — applied

The first Check of 1.4 now reads "the bound of 1.5(c) (below, used by this Check only)". The last
Check of 1.6 now reads "(2.8(d), used by this Check only)". A scan found other later ids only as
forward pointers (1.3 → 4.19, 1.7 → 4.21, 2.11 → 3.18, 3.17 → 3.18(e)), none used as an input.

## RT-SamplingFromExpandingNets~1b/C02 (small correction) — applied

Unit 1.3, clause (iii): for N = p, Γ = W over 𝔽_p and ζ = ψ(1)·, with ψ nondegenerate
(FourierDeligneTransform §0.1), its two maps are 𝔉_ψ and 𝔉_(ψ⁻¹) of FourierDeligneTransform
§0.2, and the composite is that inversion. Λ = ℤ/p with ζ = 1 shows the unit's hypothesis is weaker.
Clause (i) now names `IsPrimitiveRoot.geom_sum_eq_zero`.

## RT-SamplingFromExpandingNets~1b/N01 (format note) — applied

The three places now agree. The contract reads "§§1.1 and 1.2 in 4.19, and §2.1 … in 4.20". 4.20's
Comparison adds that for X = Z = ℂ the equality is SamplingAndDiscreteFourierAnalysis §2.1. The
closing line of Layer 4 names §§1.1, 1.2, 1.3, 2.1 and 2.5. §2.1 stays because the filed text
cites it.

## RT-SamplingFromExpandingNets~1b/N02 (format note) — applied differently

`HyperfiniteLengthCategories 4.11` (the closure rules) is now on the Needs and Dependencies of 1.2,
2.9 and 2.13, whose routes build legal families, and a Conventions sentence cites it. §4.12 stays in
the lists, since the filed notation cites HLC-I §§9–12 for legal families. No route uses packing,
so no Needs line names it.

## RT-SamplingFromExpandingNets~1b/N03 (format note) — applied

1.7(a): "internally finite internal types I and D" → "internally finite (hyperfinite) internal
types I and D". This is the filed word, and the Conventions of SamplingFromExpandingNetsPartII (at
its open head) attribute it to 1.7(a). The other sections keep "internally finite".

## Checks

- **Elaboration.** `lake env lean packages/SamplingFromExpandingNets/Suggested.lean` (run from the
  content checkout) exits 0 in 4 s, with no output. The file declares nothing, so the `#check @`
  comparison has nothing to compare. It still has one import, `Mathlib.Analysis.Real.Hyperreal`. A
  scratch `#check` confirmed `IsPrimitiveRoot.geom_sum_eq_zero` (`[IsDomain R]`, `1 < k`) and
  `IsPrimitiveRoot.isRoot_cyclotomic` (`0 < n`) at the pin. Unit 1.3 names both.
- **Dependency check.**

  ```
  depcheck: 140 roadmaps, 697 edges, 0 problem(s)
  ```

- **Section check.**

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: LogVolumesOfLabelledMatricesAndTheirModels (#7653 at 384ed7d)
  sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Supplier additions.** I ran the worker's `additions.package_problems` locally on the package
  against the content checkout: 0 problems. Units 1.3 and 2.5 still apply at the ends of
  SamplingAndDiscreteFourierAnalysis Layers 1 and 2. The `.lean` units did not change.
- **Citations.** `roadmaps resolve` lists the same six leads as before. Five are the board-only
  designs of the HyperfiniteLengthCategories family. The sixth is SamplingAndDiscreteFourierAnalysis
  §2.5, the planned addition. Nothing new.
- No gate failures were listed for this round.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.13 Check, one letter | n = 1, J = {j}, X(i₁) a line W₁, X(i₂) a line W₂ with W₁ ⊓ W₂ = ⊥ | paths of length 1 are snoc(nil, j, b) with targets r(0, i, j, b); the conditions give y_nil = y(j, left) = y(j, right) ∈ W₁ ⊓ W₂ = ⊥; y = 0 works, so game(1, i) = ⊥; (a) gives game(0, i₁) ⊓ game(0, i₂) = W₁ ⊓ W₂ = ⊥; a join gives W₁ ⊔ W₂ ⊇ W₁ ≠ ⊥ | true; the Check separates the meet from a join or sum | added |
| Conventions: closure of legality | the case rule on a non-internal condition (the Check of HyperfiniteLengthCategories §4.11) | the sentence allows case distinctions only on internal predicates, which §4.11(b) covers; evaluation of internal maps and pairing are §4.11(a), (c) | true as worded | added |
| Words: tiny or slim type | Bit (1 bit, tiny); [2^(q⁴)] (slim); the tiny element 1/q at G | 1 ≼ q and q⁴ ≼ q⁴ give budgets; 1/q ≺_(v(G)) 1 since q ≤ N ≤ v(G)^k and 1 ≺_q N, a different notion | the two meanings differ | added |
| 4.20 Comparison with SamplingAndDiscreteFourierAnalysis §2.1 | N = T = 2 cyclic, X = Z = ℂ, f₀ = a at δ = 0, f₁ = b at δ = 1, v = −1 | C(x₀, x₁) = (a x₀ + b x₁, b x₀ + a x₁) = circulant(a, b)·x; R(0) = a + b, R(1) = a − b = v̂(1); eigenvalues of circulant(a, b) are a ± b (SamplingAndDiscreteFourierAnalysis §2.1, Check N = 2) | agree | added |
| unit 1.3(i), Mathlib case | N = 4, A = ℂ, ζ = i; N = 2, ζ = −1; N = 1 | 1 + i − 1 − i = 0; 1 − 1 = 0; N = 1 excluded, because a = 1 is then divisible by N and `geom_sum_eq_zero` needs 1 < k | true | added |
| unit 1.3(iii), FourierDeligneTransform | p = 3, Λ = ℤ/7, ψ(1) = 2, W = 𝔽₃, t = indicator of {1} | Φ₃(2) = 7 ≡ 0; first map χ_c ↦ ψ(c) = (1, 2, 4); second map at g = 1: Σ_c ψ(−c)ψ(c) = 3 = 3·t(1); at g = 2: Σ_c ψ(−c) = 1 + 4 + 2 = 7 ≡ 0 = 3·t(2) | agrees with FourierDeligneTransform §0.2 (its Check gives 3 at w = 2 for 𝔉𝔉, the sign read through [−1]) | added |
| unit 1.3(iii), weaker hypothesis | Λ = ℤ/3, ζ = 1 | Φ₃(1) = 3 = 0 in ℤ/3; ψ(1) − 1 = 0 is not a unit of ℤ/3 | true | added |
| 2.8 Needs, HyperfiniteLengthCategoriesPartIV 1.4 | (d) at X = const_0, Y = const_1, a = 1 | shift(Y, 1)_t = Y_(t−1) = ⊤ for t ≤ 1 (Part IV §1.4(d)); d² = dim V = res(1)²·dim V | the cited section states what (d) uses | added |
| 1.7(a), "(hyperfinite)" | — | wording only; HyperfiniteLengthCategories §3.6(c) defines internally finite types | no change of content | reworded |

## For the maintainer

- At the port, SamplingAndDiscreteFourierAnalysis gains two sentences when the units are applied.
  Its Layer 2 Dependencies should read that 2.5 uses 1.3. Its Layers 1–2 Dependencies should name
  the Mathlib declarations the units use (`Polynomial.cyclotomic`, `Polynomial.aeval`,
  `LinearMap.pi`, `Submodule.pi`, `Module.length` and the rest of the units' *Needs:* lines).
- Unit 1.3 now names FourierDeligneTransform §§0.1 and 0.2 inside clause (iii), as a comparison.
  This follows the way unit 2.5(v) names ConvolutionLayersAdjointsAndSpectra §2.1. It is not on the
  unit's *Needs:* line, and FourierDeligneTransform cites nothing of SamplingAndDiscreteFourierAnalysis,
  so no cycle arises.
- No name that another roadmap cites changed; no section id changed. Ownership: no new construction
  was added, so no ownership question arises against the open pull requests.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| notation paragraph ("Owned elsewhere; notation") | Conventions | reworded: the "Standing data" bullet cites HyperfiniteLengthCategories §4.11 for closure of legality (the filed "legal families (§§9–12)" kept); the "Words with other meanings" bullet separates tiny and slim types from tiny elements and slim measures |
| §2 | 1.2 | same; Needs adds HyperfiniteLengthCategories 4.11; the Locator line describes Turn.lean (still named, as filed) by its content and places the refresh law in Balance.lean |
| §4 | 1.4 | same (a Check marks its forward citation) |
| §6 | 1.6 | same (a Check marks its forward citation) |
| §7 | 1.7 | same; (a) writes "internally finite (hyperfinite)", the filed word |
| §8 | 2.8 | same; Needs adds HyperfiniteLengthCategoriesPartIV 1.4 (filed "HLC-IV §§8–9" covered §3.8–3.9 only) |
| §9 | 2.9 | same; Needs adds HyperfiniteLengthCategories 4.11 |
| §13 | 2.13 | same; Needs adds HyperfiniteLengthCategories 4.11; its Check gains a computed instance |
| §19, the addition at SamplingAndDiscreteFourierAnalysis Layer 1 | SamplingAndDiscreteFourierAnalysis §1.3 (unit) | reworded as in the package; (i) and (iii) each gain a comparison sentence (Mathlib's primitive-root case, FourierDeligneTransform §0.2) |
| §20 | 4.20 | same; its Comparison names SamplingAndDiscreteFourierAnalysis §2.1, which the filed addition of §20 compares ("the diagonalisation of SDFA §2.1") |

## Beyond the filed text

- The computed instance in the Check of 2.13, the comparison of unit 1.3(iii) with
  FourierDeligneTransform §§0.1–0.2, and the comparison of unit 1.3(i) with Mathlib's
  `IsPrimitiveRoot.geom_sum_eq_zero`.
- The words-with-other-meanings clause on tiny and slim types, and the Conventions sentence on
  closure of legality.

## Doubts about the filed text

None.
