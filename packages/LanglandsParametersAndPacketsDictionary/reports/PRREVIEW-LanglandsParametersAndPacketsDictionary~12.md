# Review of LanglandsParametersAndPacketsDictionary (pull request #7670 at 9a25a96)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `89a29d6`, made to read the pull request's title and description, which changed with the new roadmap's Hodge–Tate convention, against this head. Every sentence that bears on this folder, or on the new roadmap that consumes §3.4, agrees with the files, and no change of the pull request is left unstated. No finding, no small correction, one format note carried from the previous report; nothing is left for a human to decide.

## N01 — The References entry for Buzzard–Gee gives the arXiv version only

The other entries name the published venue beside the arXiv version. This one could add: in *Automorphic Forms and Galois Representations*, vol. 1, Cambridge University Press (2014), 135–187. The page numbers 12–13 are those of arXiv v3, as the entry implies.

## Previous findings

The previous report had no finding (R-numbered). Its one format note, on the References entry, is unanswered at this unchanged head and is written again as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.4 (cited by the description: "depends only on the parameter"): `α = A(i,i) J`, `α² = 1`, class independent of the sign of `i` | `GL₁`, `‖·‖`: `A(x,y) = xy`, `J = 1`. `GL₂`: `A = diag(x,y)`, `J = [[0,−1],[1,0]]` | `GL₁`: `α = i·i·1 = −1`, `α² = 1`; with `−i`: `(−i)(−i) = −1`, same. `GL₂`: `(iJ)² = −J² = I`; `diag(−1,1)·iJ·diag(−1,1) = −iJ`, the value for `−i` | holds | none |
| Description: cyclotomic character has Hodge–Tate weight +1; "multiplicity at jump `−m` is 1 exactly when `m = 1`" | `ℚ_p(1)`; `ℂ_p(r)` with `m = r` and `m ≠ r` | PadicHodgeTheory §4.6 Check: `Θ = 1`, `μ(t) = t` for `ℚ_p(1)`. Eigencondition at `m`: invariants of `ℂ_p(r − m)`, nonzero iff `m = r`. Jump of `ℤ_p(1)` is `−1`, so count at `−m` is 1 iff `m = 1` | agrees with the new roadmap's Conventions, §5.2 and both Lean examples | none |
| Description: "changes five fingerprints editorially" | the record file and the diff against main | 5 units (Layer 3, 3.1, 3.2, 1.13, 3.3); the one changed old line is Layer 3's Dependencies paragraph, which gains a sentence on §3.4 | agrees | none |

The rows of the previous review, of `89a29d6`, for the untouched statements stand as there.

- The pull request's text against the head, for this folder: "adds §3.4 to `LanglandsParametersAndPacketsDictionary`" (the one heading added; 36 insertions, 1 deletion, README only); the involution of Buzzard–Gee Lemma 2.3.2 (§3.4 cites it at that page); "cites the real Weil identities and Buzzard–Gee v3, and explains the comparison of the two algebraicity tests" (the `*Needs:*` line, the Tau Ceti contracts, the References entry, the fourth paragraph of §3.4); "The existing statements and their inputs are unchanged" (no old line changed but the Dependencies paragraph).
- The description's sentences on the new roadmap, read at its head: the three local conditions (its Summary and §6.1: cofinitely many finite places away from p, every place over p, every real place); geometric Frobenius and weight +1 after Buzzard–Gee §2.4 and PadicHodgeTheory §4.6 (its Conventions; the linked lines of PadicHodgeTheory are §4.6 and its Checks); `μ_j = λ_σ` in §5.2 with the corrected Remark 3.2.3; the two `example`s of its `Suggested.lean` at the linked lines (the weight of `ℂ_p(r)`; the jump multiplicity of the cyclotomic line); the docstring names §6.1 and §§7.1–7.4 as not statable; the imports include two crossed-cocycle modules and the fixed-basis period-ring module; the closed immersion in §5.1, real `GLₙ` in §7.3, the matrix coefficient argument in §7.4. All agree. §3.4 of this folder says nothing about Hodge–Tate weights, so the change of convention does not touch it.
- Title: names the new roadmap; the revision of this roadmap is stated in the body. The description has no generated summary block.
- Changes outside the two roadmap folders and the record file: none.
- Automatic checks: all passed. Dependency check: `depcheck: 70 roadmaps, 264 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`. `lake env lean` on this folder's `Suggested.lean`: no error, no warning (unchanged against main); on the new roadmap's `Suggested.lean`: no error, no warning, so both examples are proved as the description says.
- Fingerprints: 5 units recorded `editorial`, read so by the check; `editorial` is right (row above).
- Overlap check: read LocalLanglandsCorrespondenceForG2, GanGrossPrasadUnitaryGroups, EndoscopicTransferAndUnitaryTraceComparison, TwistedAutomorphicDescents; nothing shared. No open pull request changes this roadmap or drops an id it cites.
- Filed text: none found.

Source independence: 0 passages compared (changed passages only; the folder did not change), none shared; largest share among the passages this pull request adds buzzard-gee, 2 of 2 locators; contents not compared (no layer added, removed or reordered).

Research link: §3.4 is the involution of Buzzard–Gee (2014), Lemma 2.3.2, which enters their Conjecture 3.2.1 on Galois representations attached to L-algebraic automorphic representations as the image of complex conjugation; rests on the source as read (§§2.3, 3.2) and the README's §3.4.

Scope: mainstream mathematics — the added section is Definition 2.3.1 and Lemma 2.3.2 of Buzzard–Gee, *Automorphic Forms and Galois Representations* vol. 1, Cambridge University Press 2014, pp. 135–187, verified on the publisher's page; the pull request's author is a coauthor, and the statement is in that refereed volume.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
