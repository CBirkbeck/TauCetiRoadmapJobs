# Review of AutomorphicPadicLFunctionsPartII (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7d85c93`. The change replaces the declared gap `ray-tower-tame-unit-kernel` with a citation of ClassFieldTheory §13.2, which this pull request adds. That section states what the old contract asked for (the limit comparison, the unit kernel modulo the closure of the units ≡ 1 mod f, the ideal-theoretic inclusion equal to `Art(u_p)⁻¹`, compatibility of the levels), and its hypotheses, f prime to p and no infinite part, are carried by every statement here that uses the tower. Accepted, with two small corrections (§5.7 cites §13.2 although it involves no p, and the description does not order this pull request against #4629, which conflicts with it on two of the same lines) and three format notes, none blocking. One bookkeeping point is left for the human reviewers.

## C01 — §5.7 now cites the p-adic ray tower of ClassFieldTheory §13.2, which its statement and route do not use

A reader of the complex integrality theorem would take it to depend on the p-power ray tower, and to be limited to conductors prime to some p. In fact §5.7 (line 829) mentions no prime p: its f is the conductor of χ, and its route uses only ray classes and the distribution relation (KS-v4, Theorem 4.10 and its proof, pp. 51–53, mention no Artin map). ClassFieldTheory §13.2 assumes f prime to p. Take L=ℚ(i), p=5 and f=(2+i): §5.7 applies, but §13.2 does not. The only mention of Artin maps in §5.7 is the remark that the χ(c′) factor becomes the Artin translation of §8.3. Before this change the same line carried the gap token, so the over-listing is older; this pull request rewrote the line. The smallest fix is to drop "ClassFieldTheory Layers 11–13 (§13.2)" from the *Needs:* line of §5.7 and from the Layer 5 Dependencies (line 874), or to mark it "for the remark on §8.3 only".

## C02 — The description does not say how this pull request is ordered against #4629, which edits two of the same lines

Whichever pull request merges second hits a textual conflict in this README. The open pull request #4629 ("Divide the remaining large layers into sections") rewrites the *Needs:* line of §8.3 (line 1202) and the Layer 8 Dependencies (line 1262), turning "AG2.0" into "§AG2.0.4". This pull request changes the gap token on the same two lines. The description's sentence "The additions sit at the ends of layers, away from existing text" describes the supplier additions. The consumer edits here are inside existing lines. A sentence naming #4629 and saying which of the two is rebased on the other would settle it.

## N01 — Repeated entries and a garbled phrase in *Needs:* and Dependencies lines

Carried over. The Layer 5 Dependencies line (874), which this change rewrote, lists "GlobalNumberFields Layers 9–10" and then "GlobalNumberFields Layers 2, 7 and 9". The Layer 8 line (1262) lists `AbstractMeasure.dirac` twice. Untouched text: the *Needs:* line of §1.2 (178) has "P2.3/P2.8; … P2.8" and "§2.23; §2.23 (gap:…)"; that of §8.2 (1160) repeats `AbstractMeasure.dirac`; and the assumption of §7.1 (line 1004) reads "Amice contract in the integral multivariate Amice contract is needed".

## N02 — Untouched text: AlgebraicTopology is cited by its former Stage numbering

Carried over. "Stage 5 items 3–4", "Stage 6" and "Stage 8 items 5, 7 and 8" (lines 280, 292, 309, 434, 962, 996, 1049, 1287 and 1363) still resolve through that roadmap's table of former anchors. The current names are Layer 5 §§5.3–5.4, Layer 6 and Layer 8 §§8.5, 8.7 and 8.8.

## N03 — Untouched text: two locator slips

Carried over. In §7.3 (line 1057), equations (5.5.9)–(5.5.11) of KS-v4 are all on p. 72, not pp. 71–72. In §6.1 (line 884), "Propositions 5.4–5.6" takes in Lemma 5.5 as well.

## Previous findings

The previous review of this folder (of the pull request that added it) raised no finding and no small correction. Its three format notes lie in text this change does not affect, apart from the rewritten Dependencies lines, and are carried above as N01–N03.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Supplier contract, line 1317: §13.2 gives kernel (O_L⊗ℤ_p)^×/closure(O_f^×) over Cl_f | L=ℚ(i), p=5, f=(3) | Cl_(3·5^n) order 8·16·25^(n−1)/4; Cl_3 order 2; kernel 16·25^(n−1) = (O/5^n)^×, U_f=1 | Agrees with §13.2 and the §8.3 Check (U_f=1); none |
| Same, f=O_L | L=ℚ(i), p=5 | Kernel (O/5^n)^×/μ₄ = full unit closure; Cl_1 = 1 | Agrees with line 1315 ("full unit closure"); none |
| Hypothesis "f prime to p" in the contract | L=ℚ(i), p=5, f=(2+i), n=1 | Kernel of Cl_(5(2+i))→Cl_(2+i): order 80/4 = 20; (O/5)^×/U_f: order 16 (U_f=1) | Hypothesis needed; §8.3 and §8.5 carry "tame f prime to p"; none |
| Direction of the inclusion (contract, Conventions, §8.3) | u=7, L=ℚ(i), p=5, f=(3), χ((λ))=λ⁻⁴ | λ=7 (7≡1 mod 3): χ((7))=1/2401; §13.2 ι(u)=Art(u_p)⁻¹, so χ(Art(7_p))=2401 | Matches the §8.3 Check; none |
| Kernel group in KS-v4 proof of Thm 5.27, Step 1, p. 74 vs §8.3 | L=ℚ(i), p=5, f=(3) | Source: (O⊗ℤ_5)^×/μ₄, order 4·25^(n−1) at level n; true kernel 16·25^(n−1) | Roadmap's closure(U_f) is right; source issue recorded |
| §5.7 (sample; *Needs:* changed) vs KS-v4 Thm 4.10, p. 51 | f≠O_L, c prime to f; f=O_L, c,c′ coprime | Ring O_E R[1/(fNc)], factor χ(c)Nc−1; ring O_E R[1/N(cc′)], factor (1−χ(c′))(χ(c)Nc−1): both as in source | Statement sound; C01 on the citation only |
| §8.2 (sample) vs KS-v4 Steps 2 and 4, pp. 77, 79 | χ(c)=2, Nc=7 | δ_c(χ)=7−1/2=13/2; χ(c)Nc−1=13; ratio χ(c)=2; source δ_c=Nc−c⁻¹, δ′_(c′)=1−c′ | Agrees; none |
| §8.3 smoothed moment sign (affected: cites §13.2) | L=ℚ(i), c=(7), α=4, β=0, d=1 | δ_c(χ)=49−2401=−2352; ε exponent 0+4+0+1=5, ε=−1; product +2352·U | Agrees with the §8.3 Check; none |
| Headline §8.5, class sign | d=1, (α,β)=(3,1) | Exponent 0+3+1+1=5, ε(1,2,1)=−1 | Agrees with the Check at line 1247; none |

Downstream use: §8.3/§8.5 on G_f=Gal(L(p^∞f)/L), 5 clauses: f nonzero integral prime to p → Conventions and §8.5 hypothesis; G_f ≃ lim Cl_(fp^n) → ClassFieldTheory §13.2 (transitions and limit); 1→(O_L⊗ℤ_p)^×/closure(U_f)→G_f→Cl_f→1 → §13.2 (limit sequence) with §13.1 Artin isomorphism; ideal-theoretic inclusion = Art(u_p)⁻¹ → §13.2 (idelic description); Art(a_i) for ideals prime to fp → ClassFieldTheory §13.1.

- Source locators checked against the text: 4 (KS-v4 Theorem 4.10 and its proof, pp. 51–53; Corollary 4.13, p. 52; proof of Theorem 5.27 Step 1, p. 74; Steps 2 and 4, pp. 77 and 79), read in the arXiv v4 text (KS-v4 lines 2413–2499, 3381–3445, 3624–3749).
- Cross-roadmap citations resolved: ClassFieldTheory §13.2 at this head (new; absent at the merge base and on main), its consumer line naming this roadmap, and Layer 13 Dependencies. The other 9 gap slugs are unchanged. No layer, item or heading was removed or renamed (0 of 9 layers).
- Library declarations opened: none newly cited. Suggested.lean is unchanged: `lake env lean` gives only the two `sorry` warnings (lines 67 and 91); no `set_option`, no `lemma`, single `import Mathlib`.
- Dependency check: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Nothing changed outside the roadmap folders the brief names.
- Automatic checks: all pass on this head.
- Overlaps: #4628 does not touch this README; #4629 conflicts on lines 1202 and 1262 (C02). No id this README cites is dropped by an open pull request.
- Ownership of the one object the change touches (the unit kernel of the fp∞ ray tower): searched by object on main; no roadmap states it. ModularIwasawaMainConjecturesPartII cites ClassFieldTheory Layer 13 for the same limit, and NoncommutativeAndEquivariantIwasawa and NonordinaryCMSpecialValues use the tower without stating its kernel.

Overlap check: read NonordinaryCMSpecialValues, ModularIwasawaMainConjecturesPartII, GrossZagierAndArithmeticHeights; the only object the change touches, the unit kernel of the fp∞ ray tower, is owned by ClassFieldTheory §13.2; nothing else shared.

Source independence: changed passages only; 1 prose passage (the contract sentence, line 1317) compared with 1 source (KS-v4, proof of Theorem 5.27, Step 1, p. 74), no shared run beyond notation; the four other changed lines are citation lists. Largest share KS-v4, 56 of 66 locators. No layer added, removed or reordered, so the contents were not compared again.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024): Theorem 4.10, Corollaries 4.14–4.15 and Theorem 5.27. They extend Katz's measure for CM fields (Hida–Tilouine 1993) and Bannai–Kobayashi 2010 at d=1. This rests on the README's references and on KS-v4 as read.

## Not verifiable

- The rows of the earlier reviews for untouched statements stand. They were not recomputed because the change does not affect them.

## Source issues

- **Error** in KS-v4 at the proof of Theorem 5.27, Step 1, p. 74: the source says the kernel of Gal(L(p^∞f)/L)→Gal(L(f)/L) is (O_L⊗ℤ_p)^× modulo the closure of all global units; it should be modulo the closure of the units ≡ 1 mod f (the two agree only when every global unit is ≡ 1 mod f, as for f=O_L); affects the proof.

## For the human reviewers

- The board's package design still lists `gap:ray-tower-tame-unit-kernel` (supplier ClassFieldTheory). The README no longer declares it: ClassFieldTheory §13.2, added in this pull request, answers it. Any request announced to ClassFieldTheory for it is now settled. The README states 9 gap slugs.
