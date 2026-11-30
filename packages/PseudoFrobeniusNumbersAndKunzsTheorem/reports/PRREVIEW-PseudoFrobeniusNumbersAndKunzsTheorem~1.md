# Review of PseudoFrobeniusNumbersAndKunzsTheorem (pull request #3354 at e0803c3)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route was found false. Every one of the twelve targets was recomputed (Layers 1–3 on all 171 numerical semigroups with `F ≤ 12` and on `ℕ`, with Lean's truncated subtraction and integer division; Layer 4 by hand through the routes) and every source locator was found at its place. There are one small correction and two format notes, none blocking. Two points are left for the human reviewers: the eight definitions copied from a Tau Ceti commit later than the pinned one, and the fact that Layer 4 is proved in the README with no literature locator for the polynomial-ring form.

## C01 — The socle formula of 4.1 holds for every submonoid of `ℕ` with a nonzero `n ∈ S`, so its hypothesis that `S` is numerical is unused

1.1 is deliberately stated for every submonoid ("Finiteness of the complement is not needed", line 80), but 4.1 (line 371, and `finrank_socle_quotient_eq_numericalType` in `Suggested.lean`) asks for a numerical semigroup, and an implementer will look for where finiteness of the complement enters. It does not: the three steps of the route use only that two elements of `Ap(S, n)` congruent modulo `n` are equal (so `Ap(S, n)` has at most `n` elements and `A` is finite-dimensional), the decomposition `s = jn + w`, and 1.1. Instance: `S = 2ℕ`, `n = 2` gives `A = k`, socle of dimension `1`, and `PF(2ℕ) = {−2}` (the README's own Check of 1.1), so `t = 1`.

The hypothesis is needed in 4.2 and 4.3, where the right-hand side is symmetry, which includes being numerical (`k[2ℕ] ≅ k[t]` is Gorenstein and `2ℕ` is not symmetric). Either drop it from 4.1 in both files, or keep it and say in one clause that it is there for uniformity with 4.2.

## N01 — The scope section and the Lean module docstring describe the state of the pin

"the Tau Ceti commit pinned by this repository predates those files" (README line 512) and "the Tau Ceti commit pinned by this repository does not contain those files" (`Suggested.lean` line 16) stop being true when the pin moves; at that point the eight copied definitions should be replaced by the library's. Wording that states the dependency without the date would survive: "the definitions are those of ClassicalArithmeticCompletion §§4.14, 4.30, 4.32, restated here with real bodies".

## N02 — 4.1 and 4.2 carry "(Proved here.)" and no locator

The routes are complete and were checked, so nothing is unsupported; if the author has a locator for the classical statements (the socle of `k[S]/(tⁿ)` has dimension the type; the Artinian quotient is self-injective exactly for symmetric `S`), adding it would let a reader compare.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Def. `pseudoFrobeniusSet`, `numericalType` | `ℕ`; `2ℕ`; `⊥`; `⟨5,6,8⟩` | `{−1}`, t=1; `{−2}`; `ℤ∖{0}` (ncard 0, excluded by `n ≠ 0 ∈ S`); `{7,9}` | determines object; ℕ-valued variant gives `PF(ℕ)=∅`, refuted by Check of 4.1 | none |
| 1.1 Apéry description | `⟨5,6,8⟩`,n=5; `ℕ`; `2ℕ`,n=2; all 171 with F≤12, all n≤13 | Ap=`{0,6,8,12,14}`, max 12,14 → `{7,9}`; `{n−1}`→`{−1}`; `{0}`→`{−2}`; equal sets in every case | true | none |
| 1.2 finite, greatest = F, `t ≤ m−1` | `ℕ`; `⟨4,5,6,7⟩`; `⟨3,5⟩`; 171 | ℕ: t=1, m=1, bound fails without `S ≠ ⊤`; t=3=m−1; t=1≤2; max PF = F always | true | none |
| 1.3 `g ≤ t·n(S)` | `ℕ`; `⟨5,7,9⟩`; `⟨3,5⟩`; `⟨6,7,9,10⟩`; 171 | 0≤0; 8≤2·6; 4=1·4; 7≤3·5; 0 failures | true | none |
| 1.4 `F + t ≤ 2g` | `ℕ`; `⟨5,6,8⟩`; `⟨3,4,5⟩`; 171 | −1+1=0≤0; 11≤12; 4≤4; 0 failures | true | none |
| 2.1 symmetric ⇔ `PF={F}` ⇔ t=1 | `ℕ`; `⟨3,5⟩`; `⟨5,6,8⟩`; 171, both directions | sym, `{−1}`, t=1; sym, `{7}`; not sym, t=2; agree in all | true | none |
| 2.2 pseudo-symmetric | `ℕ`; `⟨3,4,5⟩`; `⟨5,6,8⟩`; `⟨5,8,11,12⟩`; 171 | ℕ: `{F,F/2}={−1}` but F odd, 2g=0≠1; `{1,2}`, 4=4; F=9 odd; `{7,14}`, 16=16; agree in all | true; "F even" needed at ℕ | none |
| 2.3 three forms of `2g = F+t` | `ℕ`; `⟨6,7,9,10⟩`; `⟨5,6,8⟩`; `⟨4,5,6,7⟩`; 171, x from −30 to C+5 | all three hold; 14=14, `{3,8,11}` symmetric; 11≠12, 9−7=2∉PF; 6=6; three conditions agree in all | true | none |
| 3.1 irreducible ⇔ sym or psym | `ℕ`; `⟨5,6,8⟩`; F=4 | no proper oversemigroup; `⟨5,6,8,9⟩∩⟨5,6,7,8⟩` equals it (gaps 1,2,3,4,7 and 1,2,3,4,9); only `⟨3,5,7⟩` | true; route steps read against AG14 lines 488–516 | none |
| 3.2 finite decomposition | `⟨5,6,8⟩`; `ℕ` | `⟨5,6,7,8⟩∩⟨3,5⟩∩⟨4,5,6⟩` equals it, F = 9,7,7, all symmetric; `{ℕ}` | true | none |
| 4.1 socle dimension = t | `ℕ`; `⟨5,6,8⟩`,n=5; `⟨3,4,5⟩`,n=3; `⟨4,5,6,7⟩`,n=4; `2ℕ`,n=2 | 1=1; span of t¹²,t¹⁴, 2=2 (16−5=11∈S); 𝔪²=0, 2=2; 3=3; 1=1 | true; numerical hypothesis unused | C01 |
| 4.2 self-injective ⇔ symmetric | `ℕ`; `⟨3,5⟩`,n=3; `⟨3,4,5⟩`,n=3 | `k[t]/(tⁿ)` Frobenius; `k[y]/(y³)`; socle dim 2, not injective; pairing `λ(a·t^(M−v)) = c_v` checked | true | none |
| 4.3 Kunz, `k[S]` | `ℕ`; `⟨2,3⟩`; `⟨3,4,5⟩`; `2ℕ` (outside hypothesis) | `k[t]` inj. dim 1, symmetric; hypersurface, symmetric; `A` socle dim 2, not symmetric; `k[2ℕ]≅k[t]` shows numerical needed | true; steps match Stacks 21.1, 21.3, 21.6, 21.7 and Algebra 112.4 | none |
| Lean junk values | `C−1−x` in ℕ for gaps; `m−1`; `F/2` | gaps satisfy x ≤ C−1 so no truncation; m ≥ 2 when `S ≠ ⊤`; `(−1)/2 = −1` handled by `Even F` | sound | none |

- Source locators checked against the text: 19 in AG14 (lines 318–361, 478–546, 550–554, 578–582, 614–629, 659–664), 3 in Nar11 (lines 105–131), 2 in SY20 (lines 29–31, 614–626), 5 Stacks tags; all found, none wrong.
- Library declarations opened at the pin: `TauCeti.IsIwanagaGorenstein` (`TauCeti/RingTheory/IwanagaGorenstein.lean` 49), `TauCeti.socle` (`TauCeti/RingTheory/SimpleModule/Socle.lean` 42), `AddMonoidAlgebra.single` (`Mathlib/Algebra/MonoidAlgebra/Defs.lean` 222), `AddMonoidAlgebra.finiteType_of_fg` and `Algebra.FiniteType.isNoetherianRing` (`Mathlib/RingTheory/FiniteType.lean` 432, 183), `Module.Baer.injective` (`Mathlib/Algebra/Module/Injective.lean` 402), `Set.ncard_prod`, `Set.ncard_le_ncard_of_injOn` (`Mathlib/Data/Set/Card.lean` 735, 941), `Set.Finite.image`, `frobeniusNumber_pair`.
- The pinned Tau Ceti and Mathlib contain no numerical semigroup, pseudo-Frobenius set or type; the pinned Tau Ceti has `TauCeti/NumberTheory/FrobeniusNumber.lean` only.
- Cross-roadmap citations resolved on main: ClassicalArithmeticCompletion §§4.14, 4.30, 4.31, 4.32, 4.51–4.55, 4.70, 4.71, 4.84 (each exists with the cited content; §4.71 names pseudo-Frobenius numbers only as the source's route); DeformationAndDerivedPatchingAlgebra §3.9.
- Duplication: no roadmap on main or open pull request states pseudo-Frobenius numbers, the type, irreducible semigroups or this theorem of Kunz; EnhancedDerivedSheaves uses "Kunz's theorem" for flatness of Frobenius, a different result.
- Overlap check: the three closest-roadmap lists are empty; read ClassicalArithmeticCompletion Layer 4 and DeformationAndDerivedPatchingAlgebra §3.9; nothing shared (ClassicalArithmeticCompletion owns the invariants and symmetry, cited here, not restated as targets).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else; `#check @` compared with the README, no lost binder; one-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) closes none of the 12 theorems. Headlines: all twelve are statable and stated; no padding.

Source independence: 10 passages compared with 4 sources (AG14, Nar11, SY20, Stacks), none shared beyond statements the mathematics forces; largest share AG14, 19 of about 32 locators; contents compared with AG14 (§1, §2, §2.1): independent — the README characterizes symmetry through `PF` before irreducibility, the reverse of AG14 §2, adds Nari's results, and Layer 4 has no counterpart there.

Research link: Kunz (1970) on Gorenstein one-dimensional rings and symmetric value semigroups; Barucci–Fröberg (1997) almost symmetric semigroups and almost Gorenstein rings, continued by Nari (2013); Rosales–García-Sánchez (2009). Rests on the README's references and on Nar11 and SY20 as read.

## Not verifiable

- Tau Ceti's main branch at commit `75c8aed`: that the eight copied definitions are the library's bodies there was not checked (only the pin is available).
- The outside repositories named under *Prior formalization* (atlas-lean, formal-conjectures, solved-conjectures, lean-pool) and the abstract of Bartoletti–Bonzio–Ferrara: not opened.
- Kunz (1970), Barucci–Fröberg (1997), Rosales–García-Sánchez (2009): cited in prose without locators; not read.
- The numbering of the published version of Nari (Semigroup Forum 86) against the arXiv version read.

## Source issues

- **Error** in Nar11 at Example 2.6(1), printed page 4: the source says `⟨5, 8, 11, 12⟩` has Apéry set `{0, 8, 11, 12, 16}` at 5 and pseudo-Frobenius numbers `{6, 7, 11}`, so is not almost symmetric; it should be Apéry set `{0, 8, 11, 12, 19}`, pseudo-Frobenius numbers `{7, 14}`, pseudo-symmetric and hence almost symmetric (`2g = 16 = F + t`); affects nothing.

## For the human reviewers

- **Licence / reuse.** Eight definitions of `Suggested.lean` (lines 29–70) are stated to be verbatim copies from Tau Ceti's main branch at a commit later than the pin; that commit was not available to compare.
- **Scope.** The source with most locators (AG14, 19 of about 32) is an arXiv set of lecture notes, version 1; the refereed book of Rosales–García-Sánchez is cited without locators.
- **Scope.** 4.1–4.3 are proved in the README; the only literature locator for Kunz's theorem is a recollection in SY20 (§1, proof of Corollary 5.1), and Kunz (1970) is cited without a locator.
