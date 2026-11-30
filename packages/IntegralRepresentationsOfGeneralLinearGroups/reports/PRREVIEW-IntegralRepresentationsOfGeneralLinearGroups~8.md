# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #3298 at c985849)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `2e0177e`, together with a check of the pull request's title and description against this head. The three small corrections of the previous review are repaired: the description now lists the suppliers this roadmap gains, 7.4 (b) names FiniteReductiveGroups §4.6 (b) with a sign computation that I recomputed, and the Origin lines of 7.4 and 7.5 now state the identity and the pages meant. The title and description agree with the head for this folder. Accepted, with two format notes, neither blocking; one point is left to the human reviewers (Green (1955) could not be read).

## N01 — The Origin of 7.4 now writes out Carter's identity but still gives no proposition or page

The identity `R_T^G(θ)·St_G = ε_Gε_T·Ind_{T^F}^{G^F}θ` (line 1734) is now stated, so a reader knows what is attributed to Carter (1985); the proposition number would let them find it in the book. I could not read the book, so I do not propose the number.

## N02 — Untouched text: three sentences narrate the library's history (1.2 line 261, 2.3 line 491, 6.8 line 1547)

The sentences beginning "On Tau Ceti's main branch, later than the revision pinned here" describe a state of the library rather than a fact at the pin. For a separate pull request: drop them, or restate them as `*In Tau Ceti:*` lines once the pin has the declarations.

## Previous findings

The previous review had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: the description now has the bullet "IntegralRepresentationsOfGeneralLinearGroups gains suppliers outside the family ShortGRH, all on main, from which only its Layer 7 takes results: …", and its list agrees section by section with README lines 2057–2063.
- C02 — repaired for Shintani ("28 (1976), 396–414", with FiniteReductiveGroups §5.11 (a), (b), (d) named); partly for Carter: the identity is written out, no proposition number (N01).
- C03 — repaired: 7.4 (b) reads "These are the values of the Steinberg character in FiniteReductiveGroups §4.6 (b)", and the *Needs:* line and the supplier list name §4.6 (b).
- N01 (previous) — not repaired, untouched text: lines 261, 491, 1547 (N02).

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result |
|---|---|---|---|
| 7.4 (b), new sentence: `St_n(g) = ε_{GL_n}ε_C·|C^F|_p` | general `d`, `Q`; `n = 2` elliptic (`d = 1`); `g = 1` (`d = n`); `n = 4`, `d = 2` | `∏_{0≤i<d}(−Q^i) = (−1)^d Q^{d(d−1)/2}`; `ε_{GL_n} = (−1)^n`, `ε_C = (−1)^d` (rank of `Res GL_d`); `−1`; `q^{n(n−1)/2}`; `+q²` both sides | holds; agrees with FiniteReductiveGroups §4.6 (b) on main |
| 7.4 Origin: `R_T^G(θ)·St_G = ε_Gε_T·Ind θ`, Coxeter torus sign `(−1)^{m−1}` | `m = 1`; `m = 2` at `1` | `ε_G = (−1)^m`, `ε_T = −1`, product `(−1)^{m−1}`; `m = 2`: `−(q−1)·q` vs `−q(q−1)(q²−1)/(q²−1)` | holds; consistent with 7.4 (c) |
| 7.5 Origin: norm classes (a), lift (b), cuspidal lift in prime degree (d) | FiniteReductiveGroups §5.11 on main | (a) "Norm classes", (b) "The Shintani lift", (d) "Cuspidal characters in prime degree", `Sh_l(χ_{σ_θ}) = ε·tr(τ∘A)` | citation resolves as described |
| Supplier list, line 2061 | every FiniteReductiveGroups citation of the head | §§4.6 (b), 5.2, 5.4, 5.6 (b), 5.11 used in 7.3, 7.4, 7.5 | complete |
| Description: counts and scope | diff of the family against the base | 122 added numbered sections, 243 added **In standard terms** paragraphs, 22 roadmaps, 27 files all in the family's roadmap folders; this folder: 10 headings added, 0 removed, no Lean change | agrees |

The rows of the previous review for untouched statements stand as in that review, of `2e0177e`.

- Source locators checked: Shintani (1976), volume 28, pp. 396–414, title and pages confirmed in the Crossref record of the article; no text locator in the changed passages could be read (see below).
- Cross-roadmap citations resolved on main: FiniteReductiveGroups §4.6 (heading "The Steinberg character and the two averages", item (b)) and §5.11 (a), (b), (d); its Conventions use `ε_G`, `R_T^G` as 7.4 writes them.
- Title and description read against the head: the Layer 7 bullet names 7.1–7.9 as the headings stand; the supplier bullet agrees with the README; "no Lean declaration is added, removed or restated" and the absence of this folder from the five changed `Suggested.lean` files hold.
- Record against the merge base: Layers 1–6 keep ids and titles; Layer 7 added; nothing removed.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, no output (it declares nothing, so no `#check` comparison and no one-tactic probe applies).
- Headline theorems: unchanged; `Suggested.lean` declares nothing and its docstring names each headline with the missing carriers.
- Overlap check: read FiniteReductiveGroups, IntegralWeylModulesOfGeneralLinearGroups, DeterminantsOfThetaLiftChains (main), DeligneLusztigTheory, LocalFactorsOfTwistsAndTypes, BaseChangeAndGaloisRepresentationsForUnitaryGroups (open and main); shared objects: the values of the Steinberg character, owner FiniteReductiveGroups §4.6 (b) (now cited); the Iwahori–Jacquet bijection, owner LocalFactorsOfTwistsAndTypes §2.1 (cited); Green's characters and Shintani descent, owner FiniteReductiveGroups §§5.2–5.11 (cited).

Source independence: changed passages only. 4 passages (the Origin lines of 7.4 and 7.5, the new sentences of 7.4 (b), the supplier paragraph) compared with FiniteReductiveGroups §§4.6, 5.11 on main, the only text they follow that could be read: none shared beyond formulas and section titles; Carter (1985) and Shintani (1976) could not be read. Among the literature sources Green (1955) has the largest share, 7 dated citations; its text and contents could not be read. The change adds, removes or reorders no layer.
Research link: Layer 7 identifies the route's objects with Green's characters of `GL_n(𝔽_q)` (Green 1955), Shintani descent (Shintani 1976), Casselman's comparison of Iwahori-fixed vectors with Jacquet modules (Casselman 1980) and Tadić's unitary dual of `GL_N` (Tadić 1986); rests on the README's Summary and Origin lines and on Tadic1986 and Casselman1980 as read.

## Not verifiable

- Carter (1985) (Origin of 7.4): a book with no legal open copy; the identity attributed to it was checked by computation only (table, row 2).
- Shintani (1976) (Origin of 7.5): the journal's open page offers no readable file; only the bibliographic data were confirmed.
- Green (1955), Goodman and Wallach (2009), Fulton and Harris (1991), Bernstein (1984): as in the previous review; untouched by this change.
- The sampled sections other than 7.4 and 7.5 are untouched since `2e0177e` and were not read again.

## Source issues

- none

## For the human reviewers

- Not tested: Green (1955), the literature source cited most in the README (7 dated citations), could not be read; wording and arrangement were not compared with it. Layer 7 follows the roadmap's own layer order.
