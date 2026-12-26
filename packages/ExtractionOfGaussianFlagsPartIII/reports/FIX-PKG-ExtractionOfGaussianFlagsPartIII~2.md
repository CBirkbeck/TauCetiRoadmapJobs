# FIX-PKG-ExtractionOfGaussianFlagsPartIII~2: repair of the package, round 2

One review: REV-PKG-ExtractionOfGaussianFlagsPartIII (of head cd88318). It raises one finding (F01, P2) and two small corrections (C01, C02), and no format notes. Its text calls the finding "R01" in places; it is the same finding. F01 and C02 are applied. C01 needs no edit, for the reason given in its section. Only `packages/ExtractionOfGaussianFlagsPartIII/README.md` changed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the addition unit are unchanged.

## F01 (P2) — applied

Old (1.4, opening): "Let U and R be internally finite internal types with Tape(U, R) testable". New: "Let U and R be internal types with Tape(U, R) testable". Clauses (a)–(d) keep their own hypotheses: U small at G in (b), S = U in (c), Piece small at G in (d). There is a new Check, *Columns or rows need not be finite*.

Evidence. The finding is right.
- Filed §4 says only "for tapes x with columns U and rows R", and imposes smallness of U in (b) alone.
- OAI26lib, Current/Flip.lean, declares `variable {U R : NSA.Obj.{0}}` with no finiteness (extraction line 34). The energy statements assume only `[Testable (Tape U R)]` (line 80). `cost_single` adds nothing (lines 84–85), `cost_flip` and `cost_mask` add `[G.Small U]` (lines 92 and 101), and `cost_all` assumes an `HFinset` S containing every column (lines 114–116).
- Tapes are internal maps from R to the packets on U for any internal types U and R (HyperfiniteLengthCategoriesPartVI §4.13(e)).
- Averages over the tapes need the tape type to be internally finite and nonempty (HyperfiniteLengthCategoriesPartII §4.12(d)). Testability gives the first, and the zero tape the second.

So the restriction was an unfiled narrowing. The finding's two witnesses are admitted now, and the new Check computes them.

The Check also shows what the change adds. If R is nonempty, constant rows embed the packets on U into the tapes, and indicators embed U into the packets. Testability then forces U to be internally finite, and symmetrically R when U is nonempty. So the statement gains exactly the tapes with R empty or U empty.

Pattern. "internally finite" occurs once more, in 1.1(a), where *air* is defined. Filed §1(a) defines air for a hyperfinite type, so that occurrence is as filed. No other section restricts the index types of tapes: 2.9 and 2.17 work on Vertex, whose Col and Row are [cols] and Piece × Depth. Suggested.lean does not state 1.4, so nothing in it changes.

## C01 (small correction) — applied

No edit. The package keeps CATZeroSpaces §1.4 for its addition. Main's Layer 1 ends with §1.3, and main's README names §1.4 nowhere: its only "1.4" is the source locator "Sturm, Def 1.4". So §1.4 is the next free id, and the worker's check accepts no other.

The open revision ArithmeticTensorProductFormulaPartV adds a different CATZeroSpaces §1.4. Whichever reaches main second renumbers its addition and its citations; the worker does that at the port. This package does not depend on that revision.

The overlap report also says "CATZeroSpaces §1.4 … only an open revision defines; that pull request must merge first". That is a false positive here: the §1.4 this README cites (1.3's comparison and the Layer 1 Dependencies) is the unit this package adds.

## C02 (small correction) — applied

Old (1.7, Check *The weight is needed*): "1.6(d) then reads W ≤ 4W + 0.12W + 0.0012W". New: "W ≤ 4(W + 0.0004W) + 0.12W + 0.0012W = 4.1228W".

Evidence. With the constant weight, T(n) ≤ W + 4Nε and ε = W/(10000N), so 4T(n) ≤ 4.0016W. The other terms are 6·edge(g^(n), F) < 0.12W and 12Nε = 0.0012W, for a total of 4.1228W (= 10307/2500·W, as the review computes). The coefficient still exceeds 1, so the Check's point stands.

Pattern. The other numeric Checks of 1.7 were recomputed and are right: 4·2/21 + 6/50 + 12/10000 = 0.502152, and 21·T(1) ≤ 2W at n = 1. So were the route of 1.7(a): 2(1 + dim V)·ε·21N = 84W/10000 and 6N(1 + dim V)ε = 12W/10000 with ε = W/(5000(1 + dim V)N).

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.4 opening, without "internally finite" | U = ℕˢ, R = ∅ | packets on ∅: 1 element; tapes: 1 element, #Tape = 1, so testable. Every E_X(g) = e(X_a, X_a) = 0. (a): 0 ≤ 6·0 + 4·0. (b): U is not small, so vacuous. (c): no internal finite S equals ℕˢ, so vacuous | holds | admitted now; in the new Check |
| 1.4 opening | U = ∅, R = ℕˢ | packets on ∅: 1; tapes ℕˢ → packets: 1. (a): no column, vacuous. (b): U small (#U = 0); E_X(flip a) = 0 ≤ Σ over ∅ = 0; S = ∅ gives 0 ≤ res(0)·b = 0. (c): S = ∅ = U; variance(X) = 0 = avg_a E_X(flip_∅ a) = 0 | holds | admitted now; in the new Check |
| 1.4 opening | U and R both nonempty, finite analogue #U = 3, #R = 2 | #Tape = 2^6 = 64 ≥ #packets = 2^3 = 8 ≥ #U = 3 (constant rows, then indicators, both injective) | a testable tape type with R nonempty forces U finite | the embedding argument is in the new Check |
| 1.4 opening | U nonempty, finite analogue #U = 1, #R = 3 | r ↦ the tape that is 1 exactly at (r, i₀) is injective: #Tape = 2^3 = 8 ≥ 3 | U nonempty forces R finite | as above |
| 1.4(c), Check *One bit* | #U = #R = 1 | tapes {0, 1}; variance = (0 + e + e + 0)/4 = e/2; avg_a E_X(flip a) = (0 + e)/2 = e/2 | equality | none |
| 1.4(a) route | finite: A = ren(p), B = cflip(i, u) | E(ABA⁻¹) ≤ 2E(AB) + 2E(A⁻¹) ≤ 2(2E(A) + 2E(B)) + 2E(A) = 6E(A) + 4E(B) | coefficients 6 and 4 agree | none |
| 1.7, Check *The weight is needed* | u ≡ N, ε = W/(10000N) | T(n) ≤ W + 4Nε = 1.0004W; 4T(n) ≤ 4.0016W; + 0.12W + 0.0012W = 4.1228W > W | no contradiction, as the Check says | 4.1212W → 4.1228W (C02) |
| 1.7, Check *The arithmetic of the potential* | u(t) = N + 20t | 8/21 = 0.380952…; + 0.12 + 0.0012 = 0.502152 < 1 | right | none |

## Supplier citations of the changed sections

The sections whose text changed are 1.4 (the opening sentence and a Check) and 1.7 (a Check). Neither *Needs:* line changed. 1.4 names its suppliers through the Layer 1 Dependencies paragraph; those items are listed too.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.4 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer, for the bijection a ↦ x ⊕ a in (c) |
| 1.4 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | yes | (b) Σ_s c = res(card s)·c; (c) reindexing; (d) averages over nonempty internally finite types, legal over testable ones |
| 1.4 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, board design | yes | (e) packets on U, tapes (internal maps R → packets) for any internal U, R, sew and align |
| 1.7 | SamplingFromExpandingNets §1.1 | yes, open head 095dbb5 | yes | (a) 1 ≺ d in R_G, so d ≥ 1000 |
| 1.7 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board design | yes | laws of the relations ≤ₐ_d |
| 1.7 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | residue arithmetic, res(n) ≥ 1 for n ≥ 1 |
| 1.7 | ExtractionOfGaussianFlagsPartII §1.2 | yes, board design | yes | (d) propagation over a G-moderate range: from u(0)T(0) = NW with step W, u(n)T(n) ≤ NW + res(n)W = 2NW |

## Checks

Elaboration: `lake env lean packages/ExtractionOfGaussianFlagsPartIII/Suggested.lean`, run from the content checkout, took 5.5 s. It prints one warning, "declaration uses `sorry`" at line 51 (`exists_sample_abs_sub_tsum_le`), and no error. The file has no `TauCeti.*` import, so nothing needed building.

Binder check: a scratch copy of the file with `#check @TauCetiRoadmap.ExtractionOfGaussianFlagsPartIII.exists_sample_abs_sub_tsum_le` elaborated. The type is identical to the worker's record: finite support of P, 10 ≤ b, the bound on the support, log card I ≤ b, b⁸ ≤ n, and a supported n-tuple with every empirical mean within 1/b. It agrees with the README's 2.16(c). Nothing changed.

Dependency check (`gate --depcheck … --movable`):

```text
depcheck: 158 roadmaps, 827 edges, 0 problem(s)
```

(The first run after the edits printed 155 roadmaps and 808 edges with 0 problems; the counts vary between runs.)

Section check (`gate --sections …`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 885d10c4fb52 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

None of UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED appears.

Worker checks, run with the worker's own modules:
- needs-line signs (`depgraph.sign_problems`): 0 problems;
- additions (`additions.package_problems`): 0 problems;
- README scans: LaTeX, process residue, private paths, pull-request numbers, target ids and layer ids report nothing.

No gate failure was listed for this round.

## For the maintainer

- No Lean name changed, and no section id changed. 1.4 now admits every internal U and R with Tape(U, R) testable, so it is more general than before and every use of the old form still holds. ExtractionOfGaussianFlagsPartIV's design cites §§1.1, 2.9, 2.11 and 2.17 of this roadmap, not 1.4.
- CATZeroSpaces §1.4 is added by this package and by the open revision ArithmeticTensorProductFormulaPartV. The second to merge renumbers its addition and its citations (C01).

## Beyond the filed text

- 1.4: the Check *Columns or rows need not be finite*. It shows that testability of the tapes forces U and R to be internally finite unless one of them is empty, and computes the two degenerate instances.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §4 Flips and grains | 1.4 | same (single and grain are named cflip and pflip). The opening is back at the filed generality, columns U and rows R with no finiteness, after F01. One Check added |
| §7 The power law | 1.7, with 1.7(a) added | same. Only the arithmetic of a Check changed (C02) |
