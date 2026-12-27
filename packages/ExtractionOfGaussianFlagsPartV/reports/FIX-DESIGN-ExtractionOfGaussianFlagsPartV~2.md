# FIX-DESIGN-ExtractionOfGaussianFlagsPartV~2: repair of the design, round 2

One review: REV-DESIGN-ExtractionOfGaussianFlagsPartV. It has two findings (F01, F02), five small corrections (C01–C05) and one format note (N01). Both findings and all five corrections are applied. N01 is not disputed; it asks for no change while its condition does not hold (see For the maintainer). The edited files are `packages/ExtractionOfGaussianFlagsPartV/design/README.md` and `packages/ExtractionOfGaussianFlagsPartV/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Old (3.18(a), last sentence): "Twins carry OppBits and SplitBits, and carry Horn(X, Y, Z) to Horn(X̂, Ŷ, Ẑ) for wires Y → Ŷ and Z → Ẑ." New: "Twins (X, X′) → (X̂, X̂′) and (Y, Y′) → (Ŷ, Ŷ′) carry OppBits and SplitBits, giving OppBits(X̂, X̂′) and SplitBits(X̂, Ŷ, Ŷ′), and with a wire Z → Ẑ carry Horn(X, Y, Z) to Horn(X̂, Ŷ, Ẑ)."

Evidence. The finding is right.
- The library's `Twin.horn` takes two twins `P.Twin F X X′ U U′` and `P.Twin F Y Y′ V V′` and one wire `P.Wire Z W` (OAI26lib, Lab/Cable.lean, extraction lines 99–101). It goes through `Twin.green` (lines 89–93), which applies the cable's `go` to the cuts of Y′, so Y needs a partner.
- The filed §18(a) reads "twins carry OppBits, SplitBits and Horn(X, Y, Z) to Horn(U, V, W) (wire Z → W)": only Z is a wire. The design's "wires Y → Ŷ" departed from the filed text.
- I recomputed the review's instance and it holds. On the one-sample ensemble of dimension 2 with lines ℓ₁, ℓ₂, ℓ₃ and 1/2 not p-tiny, the walls separate the five cuts. The linked E-cuts are ⊤, ⊥ and ℓ₁, and only (⊤, ⊥) and (⊥, ⊤) among them have complementary walls. ⊤ and ⊥ link only to themselves, so u = a, u′ = a′, v = b and v′ = b′.
  - If a ⊓ b = ⊥, the image condition holds trivially. If a = b = ⊤, then c = ⊤ and w = ⊤. So Go_p is carried, and the budget 1 holds because dim ℓ₂ = dim ℓ₁ = 1/2.
  - Horn(0, bit ℓ₁, bit ℓ₁) holds: for i ≤ 0, high(bit ℓ₁, j) ≤ high(bit ℓ₁, i + j). Horn(0, bit ℓ₁, bit ℓ₂) fails at (0, 1), because ℓ₁ ≰ ℓ₂ and leak(ℓ₁, ℓ₂) = 1/2.
  - The repaired hypothesis fails there: a partner of bit(ℓ₁) needs a linked cut whose wall complements wall ℓ₁, that is ℓ₂ or ℓ₃, and neither is linked.

Pattern, repaired at the same time:
- The proof route of 3.18(a) now names the literal cuts: Go_p(cut(X, i), cut(X′, 1 − i), cut(Y, j), cut(Y′, 1 − j), c), with OppBits and SplitBits of the waves from 3.16(d), c = cut(X, i) for SplitBits and c = cut(Z, i + j) for Horn. This shows where the twin over Y is used.
- The instance is added to 3.18 as a Check: "The Horn clause needs a twin over Y."
- Plan target 3.18's statement now says "two twins … and a wire Z → Ẑ carry Horn(X, Y, Z) to Horn(X̂, Ŷ, Ẑ)".
- Other uses checked, none wrong:
  - the nearness clause of 3.18(a): a twin and a wire, as in `Twin.eq`, lines 81–84;
  - 3.18(b) sums: three twins, `Twin.add`;
  - 3.20(b): a wire for traces, a twin for energies;
  - 3.21(b) and 3.22(b): nearness and Follows through wires only.

## F02 (P2) — applied

Old (Comparison of 4.24): "whose second derivative 2w(s, x) is not differentiable at the scale of s, with the remainder min(1, 2|y|/s)·y²". New: "whose second derivative is 2w(s, x) and whose third derivative 2ϕ(x/s)/s is of size 1/s, with no bound uniform in s; hence the remainder min(1, 2|y|/s)·y²".

Evidence. The finding is right. From the closed form of the Check, φ_s = (s² + x²)Φ(x/s) + s·x·ϕ(x/s):
- φ_s′ = 2(xΦ(x/s) + sϕ(x/s)) = 2·owe(s, x);
- φ_s″ = 2Φ(x/s) = 2w(s, x);
- φ_s‴ = 2ϕ(x/s)/s, which is smooth for s > 0.

Finite differences agree: 0.7979 at (s, x) = (1, 0), 7.9786 against 7.9788 at (0.1, 0), and 0.6245 at (1, 0.7). The supremum over x is 2/(s√(2π)). ϕ is defined in the Closed-form Check just above the Comparison. No other sentence in the README or the plan claims non-differentiability (grep "differentiab": the only other hit is the planned RandomMatrices addition's "twice differentiable", which is correct).

## C01 (small correction) — applied

Locators now carry the library's names, each checked in the cached files at commit 25d68c0:
- 3.13 "Calibrated" → `Cal` (Lab/Bay.lean line 98);
- 3.14 "InBox" → `ZBox` (Lab/Integer.lean line 44);
- 3.21 "slice" → "Slice and its tray" (Lab/Slice.lean lines 25 and 39);
- 3.22 "throw" → `throwCut` (Lab/Projector.lean line 56).

The same pattern changed one more name: in 3.13, "Spans" → `Span` (`def Span`, Lab/Bay.lean line 109). `Splits` is right as it was (line 27).

## C02 (small correction) — applied

In the Summary's short-menu bullet, "along every injection, on every read set of … positions to which g descends" now reads "along every injection e : I → U, on every read set r of … positions such that g descends to the set of i with e(i) ∈ r". This is the hypothesis of the 1.3 theorem: s is the set of i with e(i) ∈ r, and g descends to s.

## C03 (small correction) — applied

The Needs lines and Dependencies bullets of these sections now cite the base sections, written as `HyperfiniteLengthCategories 3.6` like the other family citations:
- 2.5: HyperfiniteLengthCategories 4.9, 4.10 and 4.11, for the legal r;
- 2.7, 2.9 and 3.10: 3.6, 3.8, 4.9, 4.10 and 4.11, for an internally finite, testable Ω and legal families or maps;
- 3.23: 3.6 and 3.8, for internally finite U and R and testable tapes.

Plan prerequisites got the same entries. I checked the headings in the base design: 3.6 "Internal maps, predicates, finiteness, the index", 3.8 "The horizon and testable index types", 4.9–4.11 legality. None of these ids is also an id of this roadmap, so the bare form cannot be read as an own edge.

## C04 (small correction) — applied

The standing sentence of 3.22 now reads: "The type of hands is testable, and for the projector of a packed tray in (c) so are the types of 0/1 matrices, keys and hands of draws of 2.9." This matches `Tray.Packed.project`, which takes `[Testable (t.Hand Ω)] [Testable (t.Key Ω)] [Testable (t.Hand (Draw Ω))] [Testable t.Mat]` (Lab/Project.lean lines 79–81). It also matches the filed preamble's testability sentence. Plan target 3.22 gets that hypothesis.

## C05 (small correction) — applied

Old (Downstream consumers): "It names RandomMatrices §2.7 as a comparison." New: "It names, as a comparison, the section on martingale differences that this roadmap adds to RandomMatrices." At its head (#9390), ExtractionOfGaussianFlagsPartVI 4.12's classification gives no id. It says the martingale form "is a section that ExtractionOfGaussianFlagsPartV plans as an addition to RandomMatrices, beside its §2.5".

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.18(a) Horn clause, old form (wired Y) | the cable linking ⊤–⊤, ⊥–⊥, ℓ₁–ℓ₁, ℓ₁–ℓ₂ on one sample, dim 2 | linked complementary pairs only (⊤, ⊥), (⊥, ⊤); Go carried; Horn(0, bit ℓ₁, bit ℓ₁) true; Horn(0, bit ℓ₁, bit ℓ₂) false at (0, 1), as ℓ₁ ≰ ℓ₂, leak 1/2 | false | restated (F01) |
| 3.18(a) Horn clause, repaired | same cable; identity cable with twins (const_1, const_(−1)), (const_2, const_(−2)) and wire const_3 | no twin over bit ℓ₁ (complements ℓ₂, ℓ₃ unlinked), so the clause is silent; OppBits(const_1, const_(−1)): high(const_1, i) = ⊤ iff i ≤ 1, high(const_(−1), 1 − i) = ⊤ iff i ≥ 2, complements at every i; Horn(const_1, const_2, const_3) carried to itself | holds | none |
| 3.18(a) route, Go at literal cuts | Go_p(cut(X, i), cut(X′, 1 − i), cut(Y, j), cut(Y′, 1 − j), cut(Z, i + j)) | clause 1 = OppBits(X, X′) at i; clause 2 = OppBits(Y, Y′) at j; clause 3 = SplitBits(X, Y, Y′) at (i, j); clause 4 = Horn at (i, j); image clause 4 = Horn(X̂, Ŷ, Ẑ) at (i, j) | holds; equals `Twin.green`, `Twin.horn` | route sentence names them |
| 3.18 new Check | the same cable | budget: dim ℓ₂ = 1/2 ≤ 1·dim ℓ₁ = 1/2; Go_p with a ⊓ b = ⊤ forces c = w = ⊤; 0 → 0 a wire (cuts ⊤ for i ≤ 0, else ⊥) | holds | added |
| 4.24 Comparison, derivatives of φ_s | (s, x) = (1, 0), (0.1, 0), (1, 0.7), (0.5, −0.3) | φ_s″ vs 2Φ(x/s): 1.0/1.0, 1.0/1.0, 1.51607/1.51607, 0.54851/0.54851; φ_s‴ vs 2ϕ(x/s)/s: 0.7979/0.7979, 7.9786/7.9788, 0.6245/0.6245, 1.3329/1.3329 | old sentence false; new holds | reworded (F02) |
| Summary, short menu | I = {1, 2}, g the CNOT of bit 1 controlled by bit 2, e(1) ∈ r, e(2) ∉ r | the set of i with e(i) ∈ r is {1}; g does not descend to {1} (00, 01 agree on {1}, images 00, 11 do not), so excluded, as in the Check of 1.3 | agrees with 1.3 | reworded (C02) |
| 3.22(c), testable types | `Tray.Packed.project` | four class arguments: Hand Ω, Key Ω, Hand (Draw Ω), Mat; 2.9(c) carries the same four | agrees | C04 |
| C03 needs | base design headings | 3.6 finiteness, 3.8 testable types, 4.9–4.11 legality; this roadmap's own ids are 1.1–1.4, 2.5–2.9, 3.10–3.23, 4.24, so none collides | agrees | C03 |

## Checks

Dependency check (the command of the brief):

```
candidate: ExtractionOfGaussianFlagsPartV is not in the merge order yet; checked as if placed after ExtractionOfGaussianFlagsPartIV (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 960 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (the command of the brief):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ControlledPermutationNetworks (#8661 at 43db53a); ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); ExtractionOfGaussianFlagsPartIV (#9337 at 82f4fb3); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 0 finding(s) against 0979e1b9df44 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The worker's plan validator (`lanes.design.validate_plan`) returns no problems: "design of ExtractionOfGaussianFlagsPartV: 4 layers, 24 targets, 43 tests, 1 gap (1 for suppliers)". The README scans (`gates.scan_*`) give the same output before and after the edit. The design has no Lean file, so nothing was elaborated.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.24 | ExtractionOfGaussianFlags §1.2 | yes, at #9330 (head 33b19a5) | yes | owe(σ, a) and tail(σ, a) as integrals against `gaussianReal` 0 1; (d) gives tail(σ, 0)² = σ²/2 and owe(σ, 0) = abs(σ)/√(2π), used in the Check at x = 0; Needs line unchanged, Comparison sentence edited |
| 4.24 | StandardDistributions §1.10 | yes, on main | yes | absolute central moments E[abs(X − m)ⁿ] = (2v)^(n/2)Γ((n + 1)/2)/√π, giving E abs(Z)³ = 2√(2/π) |
| 2.5 | HyperfiniteLengthCategories 4.9, 4.10, 4.11 | yes, accepted board design | yes | legal elements, legality on internal types, closure rules (C03) |
| 2.7, 2.9, 3.10 | HyperfiniteLengthCategories 3.6, 3.8, 4.9, 4.10, 4.11 | yes, accepted board design | yes | internal finiteness (3.6), testable index types (3.8), legality (4.9–4.11) (C03) |
| 3.23 | HyperfiniteLengthCategories 3.6, 3.8 | yes, accepted board design | yes | internally finite U, R; testable tapes (C03) |
| 3.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted board design | yes | the relations ≼ and ≺ for val p and val q; Needs line unchanged |

## For the maintainer

- No name that other roadmaps cite changed. Every section id is kept. ExtractionOfGaussianFlagsPartVI cites 3.18 (its certificate). The repaired clause is what the library's `Twin.horn` proves, so a consumer that follows the library is unaffected. A consumer that applied the old wording to a wired Y would have used a false statement.
- N01 (format note, not disputed, no change). The note says the five HyperfiniteLengthCategories roadmaps are cited without a section sign, and that the sign belongs back once they have a content pull request. None has one: none of the five is in the brief's list of open roadmap pull requests or on main, and `roadmaps resolve` reports all five as found nowhere. So the bare form, which the Conventions explain, stays; signed, they would give "no roadmap has that name" UNRESOLVED lines. The ids added for C03 (3.6, 3.8, 4.9–4.11) do not repeat this roadmap's ids. When those designs become content pull requests, the signs go back on every family citation, including the C03 entries.
- The planned RandomMatrices addition (`gap:martingale-difference-replacement`) is unchanged.

## Beyond the filed text

- 3.18: a Check giving the cable on which Horn fails for a wired Y, and a route sentence naming the five literal cuts of Go.
- 2.5, 2.7, 2.9, 3.10 and 3.23: the base sections HyperfiniteLengthCategories 3.6, 3.8 and 4.9–4.11 on the Needs lines. The filed preamble cites the family as a whole.

## Doubts about the filed text

None new.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| §3 | 1.3; Summary bullet "A short menu" | same in 1.3; the Summary's paraphrase reworded to the theorem's hypothesis on s (C02) |
| §5 | 2.5 | same; Needs line gains HyperfiniteLengthCategories 4.9–4.11 (C03) |
| §7 | 2.7 | same; Needs line gains HyperfiniteLengthCategories 3.6, 3.8, 4.9–4.11 (C03) |
| §9 | 2.9 | same; Needs line gains HyperfiniteLengthCategories 3.6, 3.8, 4.9–4.11 (C03) |
| §10 | 3.10 | same; Needs line gains HyperfiniteLengthCategories 3.6, 3.8, 4.9–4.11 (C03) |
| §13 | 3.13 | same; locator names `Cal`, `Span` (C01) |
| §14 | 3.14 | same; locator name `ZBox` (C01) |
| §18 | 3.18 | reworded: (a)'s Horn clause now takes twins for X and Y and a wire Z → Ẑ, as filed ("Horn(X, Y, Z) to Horn(U, V, W) (wire Z → W)"). The design's "wires Y → Ŷ and Z → Ẑ" departed from the filed text and was false (F01) |
| §21 | 3.21 | same; locator "Slice and its tray" (C01) |
| §22 | 3.22 | same; the standing sentence names, for (c), the four testable types of the filed preamble (C04); locator `throwCut` (C01) |
| §23 | 3.23 | same; Needs line gains HyperfiniteLengthCategories 3.6, 3.8 (C03) |
| §24, §25 | 4.24 Comparison | same statements; the sentence on the test's derivatives corrected (F02). The filed §25 line on the remainder min(1, 2·abs(y)/s)·y² is carried |
| Why it matters | Downstream consumers | same; the sentence on Part VI's comparison now names the added section by its subject (C05) |
