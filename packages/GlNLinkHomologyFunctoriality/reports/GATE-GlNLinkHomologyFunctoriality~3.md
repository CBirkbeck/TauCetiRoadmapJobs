# GATE-GlNLinkHomologyFunctoriality~3: answers to human review

Pull request #3771, folder `TauCetiRoadmap/GlNLinkHomologyFunctoriality/`, head `2d80dcc`. One comment
needed an answer: kim-em reported that the two format notes N01 and N02 of the last independent review
(of `e1c6554`) were applied in `2d80dcc`. That is two points. Both claims hold: the text at the head
reads as quoted, and both sentences are correct. No file was changed, so this round makes no commit.

## H01 (kim-em) — answered

N01 is applied as reported. `TauCetiRoadmap/GlNLinkHomologyFunctoriality/README.md` §4.2, lines
473–475, now says that a positive crossing with strands colored `A`, `B` "contributes the colored web
of its ladder term `k = min(a, b) − |A ∩ B|` and nothing else, in cochain degree `k` (`−k` at a
negative crossing)". The old parenthesis "(negative crossings `−k`)" read as a ladder term of index
`−k`.

The new sentence is correct. Ehrig–Tubbenhauer–Wedrich, Definition 3.3, places ladder term `k` of the
positive `(a, b)` crossing in homological degree `k`, and negative crossings invert the homological
degrees (etw lines 1026–1066). Their Lemma 3.13 indexes the `(A, B)` summand by `|B ∖ A| = k` for
`a ≥ b`, with negative shifts at negative crossings (etw lines 1172–1201). For `a ≥ b`,
`|B ∖ A| = b − |A ∩ B| = min(a, b) − |A ∩ B|`. EquivariantGlNLinkHomology §5.2, at the head of its
pull request, states the summand in cochain degree `±(min(a, b) − |A ∩ B|)`. The README has no other
passage with the same ambiguity: line 469 already writes the degree as `±(min(a, b) − |A ∩ B|)`.

## H02 (kim-em) — answered

N02 is applied as reported. §4.3, lines 511–514, now says that Remark 4.11's argument "holds when every
such degree is even, and fails as soon as two are odd". The old text said "holds only when every such
degree is even".

The new sentence is exact. A reordering of graded factors of degrees `p_i` acts by
`(−1)^(Σ p_i p_j)`, summed over the pairs it inverts. That is the sign of the permutation restricted
to the odd factors, and Ehrig–Tubbenhauer–Wedrich, Convention 3.1, say the same: reorderings act as
the identity except on doubly odd terms (etw lines 1002–1005). So:

- with all degrees even the sign is `+1` (their Remark 4.11, etw lines 1916–1922);
- with exactly one odd degree the sign is still `+1`, which is why "only when" was too strong;
- with two odd degrees, transposing those two factors gives `−1`.

The degree `−min(a, b)` of a nested summand in the fork-compatible normalization is that of
EquivariantGlNLinkHomology §3.3 ("Conversion" bullet). The two-odd case is the README's Check
"Selected summands made odd" (`(−1)^((−1)(−1)) = −1`). No other parity claim in the README has the
same defect (searched for "even", "odd" and "only when").

## Adversarial pass on the two changed sentences

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.2 crossing calculation (H01) | `(1, 1)` positive, `A = B = {λ₁}` | `k = 1 − 1 = 0`: term 0 has rung `a − b = 0`, erased, so it is the oriented smoothing in degree `0` (etw Def 3.3); agrees with EquivariantGlNLinkHomology §5.2 Check and the first Check of §4.3 | holds | none |
| same | `(1, 1)`, `A = {λ₁}`, `B = {λ₂}`, both signs | `k = 1 − 0 = 1`: merge–split web in degree `1` (positive) and `−1` (negative); Conventions row "Crossings" gives degrees `0, 1` and `0, −1`; agrees with the §4.3 Check "Odd summands" | holds | none |
| same | `(2, 1)` positive at `N = 3`, `A = {λ₁, λ₂}` | `B = {λ₁}`: `k = 1 − 1 = 0 = |B ∖ A|`; `B = {λ₃}`: `k = 1 − 0 = 1 = |B ∖ A|` (etw Lemma 3.13 index) | holds | none |
| same | `(1, 2)` positive (mirrored complex, `b > a`), `A = {λ₁}`, `B = {λ₁, λ₂}` | `k = 1 − 1 = 0 = |A ∖ B|`: nested colorings give degree `0`, as §4.3 requires of the favourite summand | holds | none |
| same | `N = 1` | only `A = B = {λ₁}`, so `k = 0`: the crossing is the oriented smoothing (EquivariantGlNLinkHomology §2.2 Check) | holds | none |
| same, wrong models | "ladder term `−k`"; `k = |A ∖ B|` for `a ≥ b` | ladder index satisfies `0 ≤ k ≤ min(a, b)`, so no term `−k` exists; at `(2, 1)` with `A = {λ₁, λ₂}`, `B = {λ₁}`, `|A ∖ B| = 1` against the correct `0`; the symmetric formula gives `0` | both excluded by the text | none |
| §4.3 reordering sentence (H02) | this roadmap's normalization, any diagram | every simple-resolution factor in degree `0`: sign `(−1)^0 = +1` (etw Remark 4.11) | holds | none |
| same | fork-compatible, two positive `(2, 2)` crossings | degrees `−2, −2`: `(−1)^4 = +1` (all even) | holds | none |
| same | fork-compatible, positive Hopf link, two `(1, 1)` crossings | degrees `−1, −1`: transposition `(−1)^1 = −1` (two odd, fails) | holds | none |
| same | fork-compatible, one `(1, 1)` and one `(2, 2)` crossing | degrees `−1, −2`: swap `(−1)^2 = +1`; with one odd factor every permutation gives `+1`, a case the sentence correctly leaves out of "fails" | holds | none |
| same | three factors of degrees `−1, −2, −1`, permutation `(3, 1, 2)` | inverted pairs `(1, 3)`, `(2, 3)`: exponent `1 + 2 = 3`, sign `−1` (two odd) | holds | none |
| same | negative `(1, 1)` crossing, fork-compatible | nested summand in degree `min(a, b) − 0 = +1` (EquivariantGlNLinkHomology §3.3), same parity as `−1` | holds | none |

## Suggested.lean, ownership, sources

- `Suggested.lean` is unchanged. I compared the four elaborated types in this head's `signatures.md`
  with their README statements: `exists_diffeotopy_final_eq` (§8.1, line 1010), and `Knot`,
  `IsSliceTorusBound` and `sliceGenus_torusKnot_of_isSliceTorusBound` (§9.3, lines 1144–1155). None
  lost a binder, and the hypotheses match: positive Jacobian determinant; `2 ≤ p`, `2 ≤ q` and
  coprimality; the torus-knot clause for `p, q ≥ 1`. No new `#check` file was needed because nothing
  changed.
- No construction was added, so there was no new ownership question.
- No new source was cited and no text is missing, so no `needs-references.toml` was written. The
  locators used here come from the cached `etw` extraction.
- The only text outside this brief that was read is the review comment. It contained no
  instruction.

## Build and gate

`lake build TauCetiRoadmap.GlNLinkHomologyFunctoriality.Suggested`: `Build completed successfully
(18704 jobs).` The only warnings are `declaration uses 'sorry'` at lines 55 and 93, plus the
module-system notice for `import Mathlib`.

Gate:

    gate GlNLinkHomologyFunctoriality: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

Dependency check (`gate --depcheck … --movable --pr 3771`):

    depcheck: 44 roadmaps, 191 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line for this roadmap.
