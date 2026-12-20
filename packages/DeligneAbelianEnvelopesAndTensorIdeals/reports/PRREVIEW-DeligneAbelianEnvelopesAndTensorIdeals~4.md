# Review of DeligneAbelianEnvelopesAndTensorIdeals (pull request #6828 at 01045e2)

**Verdict:** accepted

**Summary.** Accepted: the eight changed lines repair the one small correction and the two format notes of the previous review, and they introduce no new problem. The Temperley–Lieb comparison of §0.2 is now made over a finite separable extension containing a primitive cube root of unity, with the same parameter as §3.2; §3.3 names the Lean carrier; §4.3 gives Deligne 1990, Proposition 5.17, which states the perfect-field criterion. No finding, no small correction and no format note; nothing is left for a human to decide beyond the final approval.

## Previous findings

- C01 — repaired: §0.2 ends "Over a finite separable extension k′ of k containing a primitive cube root of unity q (k′=k when k contains one), compare the base change of this block with the … block at Q=−q … descent … stated in §3.2."
- N01 — repaired: §4.3 reads "the sufficient perfect-field criterion for the external tensor-product hypothesis, Deligne 1990 Proposition 5.17. This general result is stated here, and belongs with TannakianCategories §2.4"; the Source line lists Proposition 5.17.
- N02 — repaired: §3.3 opens "Define A_d=t_d.heart.FullSubcategory, written `HeartCarrier t_d` in `Suggested.lean`."

The previous report had no finding (R01–R04 of the review before it were recorded there as repaired; the passages that repaired them are unchanged at this head).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.2 comparison after extension | k = ℚ, k′ = ℚ(ζ₃), q = ζ₃, Q = −q | Q has order 6, Q ≠ ±1, Q² of order 3; −(Q+Q⁻¹) = q+q⁻¹ = −1 ∈ ℚ; §3.2 uses the same Q = −q and δ = −1 | consistent with §3.2 and with QuantumGroupsAtRootsOfUnity §10.9 (q ∈ k′ˣ, q ≠ ±1, loop −(q+q⁻¹)) | none |
| 0.2 comparison, k containing a cube root | k = ℚ(ζ₃) | k′ = k, degree 1; §10.9 applies over k itself | the parenthesis "k′=k when k contains one" is true | none |
| 0.2 extension is separable | characteristic 0; [ℚ(ζ₃):ℚ] | degree ≤ 2 (x²+x+1), separable since char k = 0 | "finite separable" holds for every k of the Conventions | none |
| 3.3 `HeartCarrier t_d` | elaborated type | `HeartCarrier t = t.heart.FullSubcategory`, an `abbrev`; all six instance binders present in the elaborated type | README name equals the declaration | none |
| 4.3 perfect-field criterion | Deligne 1990, 5.17 against the sentence; k of characteristic 0 | 5.17: under the hypotheses of 5.16 and k perfect, the tensor product of the Tᵢ is a tensor category over k; char 0 ⇒ perfect | locator supports the sentence | none |

The rows for untouched statements stand as in the previous review, of `f617d64`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | TemperleyLieb §§7.1, 7.5 | yes (main) | yes | envelope, root-of-unity quotient |
| 0.2 | QuantumGroupsAtRootsOfUnity §§10.2, 10.9 | yes (this pull request) | yes | applied over k′, where q exists; block quiver and transport to `Karoubi (Mat_ TL(k, −(q+q⁻¹)))` |
| 3.3 | BoundedTensorHomotopyCategories §1.1 | yes (this pull request) | yes | signed tensor product and duals |
| 3.3 | EtaleDualityAndPerverseSheaves §2.1 | yes (main) | yes | abstract heart theorem |
| 3.3 | QuantumGroupsAtRootsOfUnity §10.9 | yes (this pull request) | yes | finite length, projectives of block hearts |
| 4.3 | TannakianCategories §2.4 | yes (main) | yes | π(T) and its canonical action; the reconstruction theorem is a target of §4.3 itself |

- Source locators checked against the text: 1 (Deligne 1990, Proposition 5.17, printed page 150; Deligne 1990 line 1402). It is the proposition the sentence describes.
- Library declarations opened: none new; `Suggested.lean` is unchanged since `f617d64`.
- Cross-roadmap citations resolved: 6 rows above, all found; the seven sections of DeligneInterpolationCategories cited elsewhere in the README (§§0.1, 1.1, 1.2, 2.1, 3.1, 4.1, 4.2) exist under those ids on main.
- Dependency check: `depcheck: 53 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 14 lines, all `UNRESOLVED: … DeligneInterpolationCategories §…: no roadmap has that name`; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Set aside below.
- Elaboration: `Suggested.lean` elaborates with no message at all (no `sorry`, no warning).
- The pull request's title and description agree with this head (the envelope's `HeartCarrier`, any characteristic-zero field, Loewy inputs, the two supplier folders and the fingerprint record). The branch merges into main without conflict.
- The text scanners all pass on this folder (no TeX, no process words, no undeclared names).

Overlap check: read DeligneInterpolationCategories, TannakianCategories, TemperleyLieb (their scope as in the previous review; the change adds no object); the tilting-block quiver stays owned by QuantumGroupsAtRootsOfUnity §10.9 and Deligne's Théorème 8.17 stays stated here; nothing else shared.

Source independence: changed passages only; 3 passages compared with 1 source (the comparison sentence of §0.2, the naming sentence of §3.3, the criterion sentence of §4.3 against Deligne 1990, 5.17), none shared; largest share Comes–Ostrik 2013; no layer added, removed or reordered, so the comparison of contents stands: independent.

Research link: Layers 2–4 are the main results of Comes–Ostrik (2013): the tensor-ideal classification and the universal property of Deligne's Rep^ab(S_d) conjectured by Deligne (2007, 8.21.2); Layer 0 is the block description of Comes–Ostrik (2011). Rests on the README and on both papers as read.

Scope: mainstream mathematics — Comes–Ostrik, Algebra & Number Theory 8 (2014) 473–496 (Crossref record); Comes–Ostrik, Adv. Math. 226 (2011) 1331–1377; Ostrik, Geom. Funct. Anal. 17 (2008); Deligne, Grothendieck Festschrift II, Birkhäuser 1990; Deligne, Tata Inst. 2007 (the last four from the 2013 paper's bibliography).

## Not verifiable

- Martin 1996, Proposition 9: not opened; the statement and the ranges of m are taken from Comes–Ostrik 2011, §6.3, which quotes it (unchanged text).
- Deligne 1990 was read from an OCR of a scan; the statement of 5.17 is legible, its proof was not checked.

Automatic checks set aside as false positives: the fourteen unresolved citations of DeligneInterpolationCategories come from reading the branch's own tree, which was cut before that roadmap reached main; the roadmap is on main with every cited section, and the branch merges into main cleanly. The file under `goals/fingerprint-changes/` flagged as a change outside the roadmap folders is the record the repository's contribution rules require when a pull request changes the sections of an existing roadmap (here Layer 10 of QuantumGroupsAtRootsOfUnity). The dependency check's remark that the roadmap is not in the merge order is no defect: it is placed after its last supplier.

## Source issues

- none

## For the human reviewers

- none
