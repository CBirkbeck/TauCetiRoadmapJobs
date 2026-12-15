# Review of HigherLocalClassFieldTheory (pull request #1813 at f68161a)

**Verdict:** needs changes

**Summary.** Changes are needed: one finding, carried unchanged from the previous review. For `n ≥ 2` in mixed characteristic every statement from 2.7 on still excludes `p = 2`, and the case has no owner; this head does not touch it. The three smaller points of the previous review are repaired, and the repairs check: dimension one in degree two through Moore's theorem and in degree `≥ 3` through unique divisibility, both cited from KTheoryFiniteLocalFields where they are stated. There is one small correction (the description does not name the two new supplier sections) and no format note. Whether the `p = 2` boundary is acceptable is a question the author puts to the human reviewers, and it is the only thing between this head and acceptance.

## R01 (P2) — For `n ≥ 2` in mixed characteristic the theorems from 2.7 on are still stated for odd `p` only, and the case `p = 2` has no owner

The convention is unchanged: "For `F` of mixed characteristic with `n ≥ 2`, the statements of 2.7, 2.9 and 2.10 and of Layers 3–5 assume `p ≠ 2`" (Conventions, lines 63–66), and Scope and ownership still lists "Higher local fields of mixed characteristic with `p = 2` and `n ≥ 2` beyond Layers 0–1, 2.1–2.4 and 2.8" under what the roadmap does not own (line 1167). A library built from this plan has no reciprocity map, no existence theorem and no injectivity for `ℚ_2{{t}}` or any field over it. The reason given is the route (Vostokov's map, defined for odd `p`), while the scope paragraph itself records that the theorems are not restricted: Fesenko states 2.7, 2.9 and the existence theorem for every `p` (Fesenko 2001, §4.7, Theorem, has no condition on `p`), and Kato's existence theorem covers every `p`. A plan restricted to the primes its chosen route handles is the "good primes only" a roadmap may not be; the scope paragraph describes the gap accurately, but describing it gives it no owner.

The change is the one asked for before, and either form settles it. (a) State 2.7, 2.9, 2.10 and Layers 3–5 for every `p` when `n ≥ 2`, and add as targets of this roadmap what proves them at `p = 2`: on the README's own account, a 2-adic form of Vostokov's map with its symbol property, or the pieces of Kato's cohomological reciprocity that give reciprocity and existence at `p = 2`. (b) Name the roadmap that owns the case (a Part II that exists as a folder or an open pull request, or a roadmap building Kato's construction), cite it in Scope and ownership and say so in the Summary. Which route carries the case is the author's choice; I have not read Kato's paper or Beliaeva–Vostokov.

## C01 — The description's dependency list and its point on `p = 2` do not name the two supplier sections this head adds

The description says "`KTheoryFiniteLocalFields`: §3.0, the differential symbol in characteristic `p`; §3.0a, the norm residue isomorphism", and lists the classical inputs in dimension one as "the basis of `Fˣ/Fˣᵖ`, Hilbert 90 and the index of norm groups". At this head 2.7 and 2.9 also use KTheoryFiniteLocalFields §3.5 (Moore's theorem, for `n = 1` in degree two) and §6.10 (unique divisibility of `K_m` of a local field for `m ≥ 3`), and the supplier contracts list both (lines 1216–1221). Add "§3.5, Moore's theorem; §6.10, unique divisibility in degree `≥ 3` (both for `n = 1`)" to the dependency line, and Moore's theorem to the list of classical inputs.

## Previous findings

- R01 — not repaired: "For `F` of mixed characteristic with `n ≥ 2`, the statements of 2.7, 2.9 and 2.10 and of Layers 3–5 assume `p ≠ 2`" (lines 63–65), unchanged. R01 above.
- C01 — repaired: "In degree two, Moore's theorem (KTheoryFiniteLocalFields §3.5) identifies `K_2^top(F)` with `μ(F)`" (2.7); 2.9 treats `m = 1`, `m = 2`, `m ≥ 3` separately, with a Check at `ℚ_2`.
- N01 — repaired: "by Corollary (1) of (6.5) there when `ζ_p ∉ F`. When `ζ_p ∈ F`, Corollary (2) there makes them a basis modulo `p^r` … reducing modulo `p` gives the basis" (2.7).
- N02 — repaired: "run through Vostokov's map, which [Fesenko 2001, §3.2] defines for odd `p` only." No quotation remains.
- The two questions of the previous report (Fesenko 1991a, §§3–4 and Proposition 3.3) stand as asked; the text they concern did not change.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
|---|---|---|---|
| 2.7, `n = 1`, degree two | `ℚ_2`; `ℚ_3`; `ℚ_3(ζ_3)` | `μ(F)/p`: `ℤ/2`; `(ℤ/2)/3 = 0`; `(ℤ/6)/3 = ℤ/3`. List for `m = n + 1`: one symbol iff `ζ_p ∈ F`: 1; 0; 1 | agrees |
| 2.7, `n = 1`, degree two, generator | `ℚ_2`: `e = 1`, `pe/(p−1) = 2` | symbol `{1 + 4, 2} = {5, 2}`; `(5, 2)_2 = (−1)^{(25−1)/8} = −1`, a generator of `μ_2` | agrees |
| 2.7, `n = 1`, degree one, citation | `ζ_p ∉ F`; `ζ_p ∈ F` | (6.5) Cor. (1): basis of the `ℤ_p`-module `U_1`; Cor. (2): basis of `U_1/U_1^{p^r}`, `r` maximal; both reduce to a basis modulo `p` | agrees |
| 2.9, `n = 1`, `m = 2`: `Λ_2 = ker h` | Moore: `K_2 = U ⊕ T`, `U = ker h`, `T ≅ μ(F)` | `ker h` open (index `w`), so `⊇ Λ_2`; `U = ⋂ lK_2 ⊆ Λ_2` by 2.3; `⋂ l(U ⊕ T) = U` as `T` is finite | holds |
| 2.9, `n = 1`, `m = 2`: `p^r`-torsion | `ℚ_2`, `r = 1`; general `w` | `ℚ_2`: `(−1, −1)_2 = −1`, so `{−1}·ℚ_2ˣ` is all of `μ_2`. General: image `μ_w^{w/p^r} = μ_{p^r}`, the `p^r`-torsion of `μ_w` | holds |
| 2.9, `ζ_w` of order `w` in `Fˣ/F^{×w}` | `ζ_w^d = b^w`, `d ∣ w`, `d < w`, `ℓ ∣ w/d` | `ζ_w^{w/ℓ} = (b^{w/(dℓ)})^w`; `c^w` of order `ℓ` forces `ord(c) ∤ w`, impossible in `μ(F)` | holds |
| 2.9, `n = 1`, `m ≥ 3` | `m = 3` | `K_3(F)` uniquely divisible, so `⋂ lK_3 = K_3 ⊆ Λ_3` (2.3), `K_3^top = 0`; torsion statement `0 = {ζ}·K_2^top` in `K_3^top` | holds |
| 2.9, Check at `ℚ_2` | `{5, 2}`, `{−1, −1}` | `(5, 2)_2 = −1`, `(−1, −1)_2 = −1`; `μ(ℚ_2) = {±1}` | true |
| Convention, `n ≥ 2`, `p = 2` | `ℚ_2{{t}}` | excluded from 2.7 on; Fesenko 2001 §4.7 Theorem: no condition on `p` | R01 |

The rows for the untouched statements stand as in the previous review, of `549417c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.7 | KTheoryFiniteLocalFields §3.5 | yes, on main | yes | `K₂(E) = U(E) ⊕ K₂(E)_tors`, `h_E` identifies the torsion with `μ(E)`, `U(E) = ⋂ mK₂(E)`; `U(E) = ker h_E` by its §3.3; both kinds of local field |
| 2.9 | KTheoryFiniteLocalFields §3.5 | yes, on main | yes | as above; the surjectivity of `(ζ, −)_w` that 2.9 rederives is also its §3.3 |
| 2.9 | KTheoryFiniteLocalFields §6.10 | yes, on main | yes | `K^M_n(E)` uniquely divisible for `n ≥ 3`, either kind of local field (`localMilnor_uniqueDivisible`) |
| 2.9 | KTheoryFiniteLocalFields §§3.0, 3.0a | yes, on main | yes | unchanged items of the changed `*Needs:*` line |
| 2.9 | K2SymbolsBrauer §10.24 | yes, on main | yes | unchanged item |
| 2.9 | ProfiniteCohomology Layers 10, 12 | yes, on main | yes | unchanged items |

- Source locators checked against the text this round: 2 (Fesenko–Vostokov 2002, author's copy: Ch. I, Proposition (6.4) and Corollary (1)–(2) of (6.5), at lines 969–991 and 1022–1030 of the extraction).
- Library declarations: `Suggested.lean` is unchanged; `moore_localK2`, `moore_normResidue` and `localMilnor_uniqueDivisible` were opened in `TauCetiRoadmap/KTheoryFiniteLocalFields/Suggested.lean` on main and agree with what the supplier contract says of them.
- Cross-roadmap citations resolved: 6 (table above); §3.5 and §6.10 are also present at the heads of the two open revisions of KTheoryFiniteLocalFields.
- Dependency check: `depcheck: 33 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is checked as placed after its last supplier.
- Automatic checks: all passed on this head; no change outside the roadmap folder.
- Elaboration of `Suggested.lean` under the defaults: three `sorry` warnings (lines 49, 54, 79) and nothing else.
- Seeded sample: of the sampled targets only 2.7 and 2.9 fall in changed passages; both are in the table.

Overlap check: read FunctionFieldArithmetic, KTheoryFiniteLocalFields, LocalAnabelianGeometryPartII, LocalFieldsRamification (scopes as in the previous review); Moore's theorem and the unique divisibility of `K_m` of a local field are owned by KTheoryFiniteLocalFields and cited, not restated; nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (Fesenko–Vostokov 2002), none shared; the quotation the previous review noted is gone; largest share Fesenko 2000a, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 3–5 are the explicit higher local class field theory of Fesenko (1991, 2000, 2001) for the reciprocity map of Parshin (1984) and Kato (1979–82), with Vostokov's (1985) formula and Bloch–Kato (1986); it rests on the README's references and on the texts read.

## Not verifiable

- Fesenko 1991a (2.7: §§3–4; 3.2: Proposition 4.1; 5.4: Proposition 3.3): behind a paywall, no open copy found.
- Kurihara 1998, Beliaeva–Vostokov 1998 and Kato's existence theorem (scope paragraph): not read; known only through Fesenko 2001, §4.7.
- The K-book and Handbook locators of KTheoryFiniteLocalFields §§3.5 and 6.10 belong to that roadmap and were not checked here.

## Source issues

- none

## For the human reviewers

- Scope: the only finding is that mixed characteristic with `p = 2` and `n ≥ 2` is excluded from 2.7 on and has no owner (README lines 63–69, 1167–1178). The description asks whether this boundary is acceptable; the verdict rests on that decision alone.
- Name: K2SymbolsBrauer and CrystallineCohomology on main name a consumer `HigherLocalFieldsAndHigherClassFieldTheory`; this folder is `HigherLocalClassFieldTheory`. Whether the names are aligned is yours to decide.
- Sources: the README cites sixteen works and four are recorded for it. Fesenko 2001, Bloch–Kato 1986 and Fesenko–Vostokov 2002 (author's page) were read and are unrecorded; Fesenko 1991a, 1991b, Kurihara 1998, Beliaeva–Vostokov 1998 and Serre were not read.
