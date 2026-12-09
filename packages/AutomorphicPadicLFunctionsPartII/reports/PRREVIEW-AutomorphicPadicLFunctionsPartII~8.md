# Review of AutomorphicPadicLFunctionsPartII (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `7d85c93`. The change replaces the declared gap `ray-tower-tame-unit-kernel` by a citation of ClassFieldTheory §13.2, which this pull request adds; I checked that §13.2 states each clause of the old contract (limit comparison, unit kernel modulo the closure of the units ≡ 1 mod f, ideal-theoretic inclusion equal to `Art(u_p)⁻¹`, level compatibility), recomputed the kernel and the direction of the inclusion on ℚ(i), and confirmed that §§8.3 and 8.5 carry §13.2's hypotheses (f prime to p, no infinite part). Accepted, with one small correction (§5.7 cites §13.2 although it involves no p) and three format notes, none blocking. One bookkeeping point is left for the human reviewers.

## C01 — §5.7 cites the p-adic ray tower of ClassFieldTheory §13.2, which neither its statement nor its route uses

A reader of the complex integrality theorem would take it to depend on the `f·p^∞` tower, and so to be limited to conductors prime to some p. The *Needs:* line of §5.7 (line 829) now reads "ClassFieldTheory Layers 11–13 (§13.2)", but §5.7 names no prime p: its f is the conductor of χ, and its route (sum §5.6 over ray classes, then the four-term distribution) uses ray classes only, as does the source (KS-v4, Theorem 4.10 and its proof, pp. 51 and 53: no Artin map, no p). §13.2 assumes f prime to p; for L=ℚ(i), p=5, f=(2+i), §5.7 applies and §13.2 does not (the kernel of `Cl_(5(2+i)) → Cl_(2+i)` has order 80/4=20, while `(O/5)^×/U_f` has order 16). The only contact with Artin maps is the remark that the χ(c′) factor becomes the Artin translation of §8.3. The line carried the gap token before, so the over-listing is older, but this change rewrote it. Smallest change: drop "(§13.2)" (or the whole ClassFieldTheory entry) from the *Needs:* line of §5.7 and from the Layer 5 Dependencies (line 874), or mark it "for the remark on §8.3 only".

## N01 — Repeated entries in the rewritten Dependencies lines

The Layer 5 Dependencies (line 874) list "GlobalNumberFields Layers 9–10" and then "GlobalNumberFields Layers 2, 7 and 9"; the Layer 8 Dependencies (line 1262) list Mathlib `AbstractMeasure.dirac` twice. Both lines were rewritten here and could be tidied in passing.

## N02 — Untouched text: AlgebraicTopology is cited by its former Stage numbering

README.md, seven citations of "AlgebraicTopology Stage 5/6/8" (in the *Needs:* lines of Layers 1, 2 and 7 and in the supplier contracts). They still resolve through that roadmap's table of former anchors; the present names are Layers 5, 6 and 8 with their §k.m sections.

## N03 — Untouched text: two locator slips in §6.1 and §7.3

README.md §7.3 (line 1057): equations (5.5.9)–(5.5.11) of KS-v4 are all on p. 72 (KS-v4 lines 3303–3313). §6.1 (line 884): "Propositions 5.4–5.6" takes in 5.5, which is a Lemma (KS-v4 line 2684).

## Previous findings

- Earlier C01 (§5.7 cites §13.2): not repaired; the line is unchanged ("ClassFieldTheory Layers 11–13 (§13.2)"). Carried as C01 above; it does not block.
- Earlier C02 (no stated order against #4629, which rewrites the *Needs:* line of §8.3 and the Layer 8 Dependencies): repaired. The description now says the changes "conflict textually with several of them; whichever merges second is rebased on the other". The conflict itself stands (#4629 turns "AG2.0" into "§AG2.0.4" on lines 1202 and 1262 and keeps the gap token there).
- Earlier N01–N03: not repaired; carried above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Supplier contract (line 1317): kernel over Cl_f is `(O_L⊗ℤ_p)^×/closure(U_f)` | L=ℚ(i), p=5, f=(3) | `#Cl_(3·5^n)` = 8·16·25^(n−1)/4; `#Cl_3` = 8/4 = 2; kernel 16·25^(n−1) = `#(O/5^n)^×`, U_f=1 | Agrees with §13.2 level sequence; none |
| Same at f=O_L | L=ℚ(i), p=5 | Kernel `(O/5^n)^×/μ₄`, order 4·25^(n−1); Cl_1=1 | Agrees with "full unit closure" (line 1315); none |
| Hypothesis "f prime to p" in the contract | L=ℚ(i), p=5, f=(2+i), n=1 | True kernel order φ((2+i)²(2−i))/4 = 20; `(O/5)^×/U_f` order 16 | Hypothesis needed; §§8.3, 8.5 state "f prime to p"; none |
| Direction of the inclusion (contract, §8.3 Check) | u=7, f=(3), χ((λ))=λ⁻⁴ | 7≡1 mod 3, λ=7: χ((7))=7⁻⁴=1/2401; §13.2 gives ι(u)=Art(u_p)⁻¹, so χ(Art(7_p))=2401 | Matches §8.3 Check; none |
| §8.3 exact sequence vs KS-v4, proof of Thm 5.27 Step 1, p. 74 | L=ℚ(i), p=5, f=(3) | Source: quotient by closure of all of O_L^×, level-n order 4·25^(n−1); true kernel 16·25^(n−1) | README's closure(U_f) is right; source issue below |
| §5.7 (its *Needs:* changed) vs KS-v4 Thm 4.10, p. 51 | f≠O_L; f=O_L | Rings `O_E R[1/(f Nc)]`, `O_E R[1/N(cc′)]`; factors (χ(c)Nc−1), (1−χ(c′))(χ(c)Nc−1): same both sides | Statement sound; C01 on the citation |
| §5.7 Check, raw factor | χ=λ⁻⁴, c=(7), c′=(3) | (81−1)(49−2401) = −188160; ×1/(2401·81) = −1280/1323 | Agrees; none |
| §8.3 smoothed moment sign (cites §13.2) | L=ℚ(i), c=(7), α=4, β=0, d=1 | δ_c(χ)=49−2401=−2352; exponent 0+4+0+1=5, ε=−1; product +2352·U | Agrees with the Check; none |
| Headline §8.5 (hypotheses vs §13.2 and KS-v4 Thm 5.27, p. 74) | f prime to p; d=1, (α,β)=(3,1) | Both require f coprime to p; exponent 0+3+1+1=5, ε(1,2,1)=−1 | Agrees; none |

Downstream use: the measure of §§8.3/8.5 on `G_f=Gal(L(p^∞f)/L)`, 5 clauses: f nonzero integral prime to p → §8.5 hypothesis; `G_f ≃ lim Cl_(f p^n)` → ClassFieldTheory §13.2 (transitions and the limit); `1→(O_L⊗ℤ_p)^×/closure(U_f)→G_f→Cl_f→1` → §13.2 (limit sequence) with the Artin isomorphism of §13.1; ideal-theoretic inclusion = `Art(u_p)⁻¹` → §13.2 (idelic description); `Art(a_i)` for ideals prime to fp → ClassFieldTheory §13.1.

- Seeded sample: none of the fifteen targets lies in a changed or affected passage (the change touches the *Needs:* lines of §§5.7 and 8.3, two Dependencies lines and one contract sentence), so none was re-read.
- Source locators checked against the text: 3 (KS-v4 Theorem 4.10, p. 51, line 2413; its proof, p. 53, line 2482; Theorem 5.27 and Step 1, p. 74, lines 3392–3440), plus the two of N03.
- Cross-roadmap citations resolved: ClassFieldTheory §13.2 at this head (its README line 1867; its consumer sentence names this roadmap); absent on main and at the head of #4629. No layer, item or heading removed or renamed (9 layers at the merge base, 9 here).
- Library declarations: none newly cited; `Suggested.lean` unchanged (two theorems, both `sorry`; no `set_option`, no `lemma`).
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 67 and 91).
- Dependency check output: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed on this head. Changes outside this folder lie only in the other roadmap folders of this pull request.
- Ownership of the one object the change touches: searched by object ("closure(U_f)", the unit kernel of the ray tower) on main and at the open heads; only this roadmap uses it and ClassFieldTheory §13.2 states it.

Overlap check: read NonordinaryCMSpecialValues, ModularIwasawaMainConjecturesPartII, GrossZagierAndArithmeticHeights; all three cite ClassFieldTheory Layer 13 for ray or ring class fields and state no unit kernel of the `f·p^∞` tower, whose owner is ClassFieldTheory §13.2; nothing else shared.

Source independence: changed passages only; 1 prose passage (the contract sentence, line 1317) compared with 1 source (KS-v4, proof of Theorem 5.27, Step 1, p. 74), no shared run beyond notation; the other four changed lines are citation lists. Largest share KS-v4 (the README's main source; 56 of 66 locators by the earlier review's count, not recounted). No layer added, removed or reordered, so the arrangement was not compared.

Research link: The headline targets are the main theorems of Kings–Sprang (arXiv v4, 2024; Annals of Mathematics 2025): integrality of critical Hecke L-values (Theorem 4.10) and their p-adic interpolation for ordinary CM types (Theorem 5.27), which the source relates to Colmez–Schneps 1992. Rests on the README's references and KS-v4 as read.

## Not verifiable

- Statements of untouched, unaffected sections were not recomputed; the change does not bear on them.

## Source issues

- **Error** in KS-v4 at the proof of Theorem 5.27, Step 1, printed p. 74: the source says the kernel of Gal(L(p^∞f)/L)→Gal(L(f)/L) is the local unit group modulo the closure of all global units; it should be modulo the closure of the units congruent to 1 mod f (equal only when every unit is, as for f=O_L); affects the proof.

## For the human reviewers

- The package design's gap list still has `gap:ray-tower-tame-unit-kernel` (supplier ClassFieldTheory); the README no longer declares it, since ClassFieldTheory §13.2 of this pull request answers it. The README now declares 9 gap slugs.
