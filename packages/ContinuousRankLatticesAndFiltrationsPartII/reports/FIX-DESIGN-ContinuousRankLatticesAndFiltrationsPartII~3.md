# FIX-DESIGN-ContinuousRankLatticesAndFiltrationsPartII~3

Repair of the review REV-DESIGN-ContinuousRankLatticesAndFiltrationsPartII~2 (head 82aa9b8): 1 finding, 2 small corrections and 2 format notes. All were checked and applied; none is disputed. The edited files are `packages/ContinuousRankLatticesAndFiltrationsPartII/design/README.md` and `packages/ContinuousRankLatticesAndFiltrationsPartII/design/plan.json`. `sources.toml` is unchanged: no source was added, and the README still names the same 34 AAC26 files.

## F01 (P2) — applied

3.1, Check "Sign convention": "b_γ(γ(s)) = cs … would be −cs" → "b_γ(γ(s)) = c²s, since f_t(γ(s)) = (c²t² − c²(t − s)²)/(2t) = c²s − c²s²/(2t) … would be −c²s. For γ(t) = 2t on ℝ this is b_γ(2s) = 4s, as in the Check "Speed"". No other occurrence of the wrong value (pattern search below).

## Evidence for F01

- From the definition of 3.1, for t ≥ s: d(γ(0), γ(t)) = ct and d(γ(s), γ(t)) = c(t − s). So f_t(γ(s)) = (c²t² − c²(t² − 2ts + s²))/(2t) = c²s − c²s²/(2t), which tends to c²s.
- Agreement with 3.1(a): ρ(u) = γ(u/c) has unit speed, and `TauCeti.busemann ρ (ρ(u))` = sup_t (t − abs(t − u)) = u. So b_γ(γ(s)) = c·β(ρ(cs)) = c·cs = c²s.
- Agreement with the Check "Speed" (c = 2): b_γ(n) = 2n, so b_γ(γ(s)) = b_γ(2s) = 4s = c²s, while cs = 2s.
- Agreement with 4.1(e): for γ(t) = t·z, c = ‖z‖ and ⟨z, s·z⟩ = s‖z‖² = c²s.
- Agreement with 3.1(c) at n = γ(1): d(γ(1), γ(1))² = 0 ≤ c² + c² − 2b_γ(γ(1)) holds with equality for c², and fails for cs = c when 0 < c < 1 (0 ≤ 2c² − 2c < 0).
- Pattern: every mention of b_γ and of the Busemann convention was re-read (Conventions "Busemann functions", 3.1 (a)–(c) and its five Checks, 4.1(d)–(e)). The Conventions' unit-speed value sup_t (t − d(γ(t), γ(s))) = s and its negative −s, the Checks "The line", "The plane" and "The tripod" (all with c = 1) and 4.1(e) all give c²s. Only the one sentence was wrong. The plan's tests of 3.1 carry no value of b_γ(γ(s)).

## C01 (small correction) — applied

Source lines now say what the files hold: 5.2 "which has the group-orbit form"; 10.1 "the inequality and the upper bound S ≤ x_a of the equality case". The same pattern was repaired at 4.4, 5.1, 5.3, 6.2, 7.3 and 10.3; 4.3 named a wrong file (ShiftConst.lean → TendstoLimUnderEqGe2.lean for (a)). Plan locators follow.

## Evidence for C01

Each named file was opened in the worker's cache (AAC26 at commit 91ea0fd) and its declarations compared with the README statement.

- 5.2: DistLePow.lean has the group-orbit bound (AAC26 DistLePow.lean line 33) and the deterministic bound under a Pythagoras-type hypothesis (line 64), not the weighted bound V/(n + 1). Confirmed as the reviewer says.
- 10.1: MaxBound.lean line 75 and ShiftIsCompl.lean line 32 state the inequality and "equality implies S ≤ x_a". The lower bound ⨆_(b>a) x_b ≤ S and uniqueness at non-atoms are not there. Confirmed.
- Pattern sweep over the 15 sections the review did not sample (1.2, 2.3, 3.1, 4.2–4.6, 5.1, 5.3, 6.2, 6.3, 7.3, 8.2, 10.3):
  - 4.3: ShiftConst.lean holds the opposite-filtration statements of Layer 9 (`shiftConst`, ShiftConst.lean line 111); 4.3(a) is `projIdentity_6` in TendstoLimUnderEqGe2.lean (line 91), already among the README's files (4.1); 4.3(b) is `antitoneGeDist` in BoxMatrixIdentityEq.lean (line 110). The line now names both files with their clause.
  - 4.4: the named files have the definition of flat sets (RadialMetricAction.lean line 29) and associativity (BoxMatrixIdentityEq.lean line 144), not (b) or (c).
  - 5.1: the cube inequality is stated for the source's complete CAT(0) class (DistLePow.lean line 30); the README states it under the quadrilateral inequality.
  - 5.3: the file has the lemma (DistLePow.lean line 42) and the conclusion for families K(S), K(T), K(S ∩ T) (line 37), not the form for arbitrary A, B, C.
  - 6.2: CompleteSpace.lean proves completeness only when every factor is complete (line 45); the countably incomplete case is the README's (KL97 Lemma 2.4.2 is its classical counterpart, as its Check says).
  - 7.3: MixedMoment.lean has superadditivity for finite-step x, y only (line 44), which is base 8.3; the general case is 4.2(b) with 7.2.
  - 10.3: FilterEqLim.lean has existence of h with the first two properties and `radius h ≤ |B|` (line 248), the bound of (a) (line 242) and the integral of f (line 44); no uniqueness, no deg(⊤) = m(h), no least B.
  - 1.2, 2.3, 3.1, 4.2, 4.5, 4.6, 6.3, 8.2: each clause was found (for example the dense criterion, PriorityNormedAddCommGroup.lean line 84; the fixed point in every closed convex set, UnivEqProj2.lean line 18; the composition of opposite pairs, ProdMkLeftHn.lean line 107; the flat set through compatible pairs, ExistsTopComapBound.lean line 16; the controlled maps, DistBound.lean line 104). Where the README is more general than the file (3.1 on pseudometric spaces, 2.3(a) for any CAT(0) space), the review accepted it and the route covers it; no clause is added there.

## C02 (small correction) — applied

10.3(b): "The first two properties already determine h and imply the third." Summary: "The first two conditions already determine h." The route "The top" is now stated for any h with the first two properties; "Values of any such h" ends "among filtrations with the first two properties". Plan statement of 10.3 follows.

## Evidence for C02

- Determination: if h has the first two properties, for S ∈ P, F_a(S) ≤ ⟨1_S, h⟩ − a·val(S) ≤ ⟨1_(h_a), h⟩ − a·val(h_a) = F_a(h_a) (first property, 10.1, second property with h_a ∈ P). So h_a is a maximiser, and every maximiser S gives equality in 10.1, hence S ≤ h_a. So h_a is the greatest maximiser of 10.2 at every a, and h is determined.
- The third property: deg(⊤) ≤ ⟨1_⊤, h⟩ = m(h) by the first. As b → −∞, val(h_b) → val(⊤) (base 3.1), so rd(h_b, ⊤) → 0, and abs(⟨1_(h_b), h⟩ − m(h)) ≤ ‖h‖·rd(h_b, ⊤)^(1/2) → 0 (base 8.1(c)). With deg(h_b) = ⟨1_(h_b), h⟩ and h_b ∈ P, closedness gives deg(⊤) ≥ m(h). This uses only closedness, which 10.3 assumes, so the claim holds also in the converse of (c).
- Instances: in the rank-two example the greatest maximisers are K² (a ≤ −2, tie with ℓ₀ at −2), ℓ₀ (−2 < a ≤ 2, tie with 0 at 2), 0 (a > 2): the h of the Checks, with m(h) = 0 = deg(K²). With P = {0, K²}, the first two properties force h = const_c with c = deg(K²)/val(K²) = 0.

## N01 (format note) — applied

Conventions: "This material is also numbered §§15–22, continuing the numbering §§1–14 that ContinuousRankLatticesAndFiltrations translates" → "The statement this roadmap was planned from numbers its material §§15–22, continuing the numbering §§1–14 of the statement ContinuousRankLatticesAndFiltrations was planned from, which that roadmap translates in its own table." The table stays.

## N02 (format note) — applied

3.1 "The tripod": "from s on the first leg … −s then +s" → "from the point at distance s on a leg other than γ's … runs linearly from −s to s", plus a segment between two other legs (kink at o). 8.1: "normalised Euclidean metric (…)/2" → "Euclidean metric divided by √2, whose squared distance is (…)/2".

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (numbering paragraph) | ContinuousRankLatticesAndFiltrations, Conventions table "Numbering used by ContinuousRankLatticesAndFiltrationsPartII" | yes (board origin/main, accepted design) | yes | the table of §§1–14 |
| 10.3 route "The top" | ContinuousRankLatticesAndFiltrations 3.1 | yes | yes | rank function tends to val(⊤) at −∞, so h_b → ⊤ in rd |
| 10.3 route "The top" | ContinuousRankLatticesAndFiltrations 8.1(c) | yes | yes | abs(M(1_S, x) − M(1_T, x)) ≤ M(x, x)^(1/2)·rd(S, T)^(1/2) |

The other changed passages (3.1 and 8.1 Checks, source lines of 4.3, 4.4, 5.1–5.3, 6.2, 7.3, 10.1, 10.3) cite no other roadmap. Both citations of 10.3 were already on its Needs line.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.1 Check "Sign convention" | c = 0, 1, 2, 1/2; t ≥ s | f_t(γ(s)) = c²s − c²s²/(2t) → c²s: 0, s, 4s, s/4; (c) at n = γ(1): 0 ≤ 2c² − 2c² | true | F01 |
| 3.1 Check "The tripod" | segment leg 2 → leg 1 (γ's) through o; segment leg 2 → leg 3 | b = r − s (linear, −s to s); b = −abs(r − s), concave, kink at r = s | true | N02 |
| 8.1 Check "two-line plane" | x = 1_ℓ, φ(0) = u, φ(1) = v | μ_x = (1/2)δ_0 + (1/2)δ_1, d² = ((u − u′)² + (v − v′)²)/2 = (Euclidean/√2)² | true | N02 |
| 10.3(b) "first two determine h" | rank-two example; P = {0, K²}; deg = c·val | greatest maximisers K², ℓ₀, 0 with jumps −2, 2; const_0; const_c | true | C02 |
| 10.3(b) "imply the third" | rank-two example; deg = c·val; P = {0, K²} | m(h) = 0 = deg(K²); m(const_c) = c·val(⊤) = deg(⊤); m(const_0) = 0 | true | C02 |
| Summary, canonical filtration | same instances | same values as the two rows above | true | C02 |
| Source lines (4.3, 4.4, 5.1–5.3, 6.2, 7.3, 10.1, 10.3) | the cached files | declarations at the line numbers above | each clause as stated | C01 |

## Gate (dependency check)

As given in the brief (branch ORDER.txt):

    candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 40 roadmaps, 150 edges, 0 problem(s)

Against a scratch copy of the board's main ORDER.txt (which lists the base ContinuousRankLatticesAndFiltrations at line 6):

    candidate: ContinuousRankLatticesAndFiltrationsPartII is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 40 roadmaps, 151 edges, 0 problem(s)

No UPWARD or CYCLE line. The counts differ from the review's (39, 137) because the content checkout and the open-PR index moved between rounds; no edge of this README changed.

## Other checks

- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.
- `plan.json` parses as JSON; its format (indent 1, no trailing newline) is kept. Changed: the 10.3 statement, the tripod test of 3.1, and the locators of 4.3, 4.4, 5.1, 5.2, 5.3, 6.2, 7.3, 10.1, 10.3.
- No `Suggested.lean` exists at the design stage, so no `#check` comparison was run; no Lean name was added or removed.
- Ownership: the repair adds no object, carrier or target, so the ownership searches of the earlier rounds stand. Ownership against open pull requests was not re-checked.
- No machine path, source line number or process word was written into the README or the plan.

## For the maintainer

- No name or section number that other roadmaps could cite changed. 10.3 states one more fact (the first two properties determine h and imply the third); consumers may quote either form.
- The base's sentence saying this roadmap cites it by §§1–14 (noted by the review under "Not verifiable") is the base's to update; this package does not edit it.
