# Review of ExceptionalThetaCorrespondencesForG2 (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `6efc72c`. The lines replace §10.7's declared real-unitarity contract by a citation of AutomorphicFormsOnReductiveGroups §2.18, which this pull request adds and which, at this head, is stated for every real reductive group of that roadmap's class with the explicit constant `C_G=max⟨ρ,α∨⟩`. I checked the contract sentence against that statement and against LL §8.4, recomputed `C_G` for both groups and its fit with the §10.7 consequence, and reran the dependency check and the elaboration. Accepted, with one small correction (a sentence of Layer 10 still points to supplier gaps on its Needs lines, and none is left) and three format notes; nothing blocks and nothing is left for a human to decide.

## C01 — Layer 10's Dependencies still says its supplier gaps are on the Needs lines, but no Needs line of Layer 10 declares one any more

A reader who follows the sentence looks for a gap that this change removed. At the merge base the only gap named in Layer 10 was §10.7's real-unitarity contract; at this head §10.7 cites §2.18 instead and no Needs line of §§10.1–10.7 names a gap. In the Dependencies paragraph of Layer 10 (line 1648), "The exact additional supplier gaps are those on the individual Needs lines" would become "Layer 10 declares no supplier gap", or be deleted.

## N01 — "its good-range bound" in §10.7 (line 1634) names something §2.18 does not have

§2.18 calls its constant `C_G` (equal to 5 for both groups) and never uses "good range", which is Vogan's term for a condition on the parameter of `A_𝔮(λ)`. "only after checking its bound `C_G`" would say what is meant.

## N02 — The new contract sentence (line 1764) keeps "(LL lines 1038–1040)"

That is a position in a text extraction a reader does not hold. "LL, §8.4, proof of Lemma 8.3, p. 25" is a locator a reader can follow.

## N03 — Untouched text: README throughout, line-number locators

About 150 source locators carry an extraction line number, for example "(LL line 1024)" in §10.7, and the From Tau Ceti contract (line 1696) gives library line numbers after file names, such as `GroupScheme.lean:120`. For a separate pull request: keep the theorem, section or printed page, and the declaration's name and file.

## Previous findings

- The previous review (at 34bb553) had no finding. The folder is unchanged since that head, so its small correction and its three format notes stand and are repeated above as C01 and N01–N03. The supplier section §2.18 was rewritten since that head (from the two split groups to a general real reductive group), and the changed passages were checked again against it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract sentence (line 1764) against AutomorphicFormsOnReductiveGroups §2.18 at this head | C₃; G₂; trivial module; SL₂(ℝ) | C₃: ρ=(3,2,1), coroot pairings {1,1,1,2,2,3,3,4,5}, max 5. G₂: pairings {1,1,2,3,4,5}, max 5 at (2α+β)∨=2α∨+3β∨. Trivial: Λ=ρ, pairing 1≤5, excluded. SL₂: C=1, Λ=1 trivial | agrees: §2.18's C_G=5 gives the existence of C | none |
| §10.7 consequence consuming §2.18 (H=PGSp₆) | Λ=ρ of G₂ transported through G₂^∨⊂Spin₇ | B₃ roots restrict to short roots of G₂^∨ twice, long once: {1,2,3}×2 ∪ {1,4,5} = {1,1,1,2,2,3,3,4,5}, the C₃ pairings of ρ_H; all G pairings >5 ⇒ all H pairings >5 | fits | none |
| Disconnected group in the contract | PGSp₆(ℝ), split G₂(ℝ) | PGSp₆(ℝ) has 2 components; §2.18 now treats disconnected G by restriction to (𝔤,K°). G₂(ℝ) split: connected | agrees | none |
| §2.18's general form against the consumer's two groups | group with no compact-mod-centre Cartan; the two groups | General: hypothesis on Λ unsatisfiable, statement vacuous there; G₂ and PGSp₆ are equal rank, so not vacuous | agrees | none |
| §10.7 Needs line (1636) and Layer 10 Dependencies (1648) | existence, order, cycle | §2.18 is a heading of the supplier at this head; supplier at position 66 of the merge order, this roadmap at 325; §2.18 needs §§2.2, 2.4, 5.4 and RootSystems Layer 4 | agrees | none |
| Layer 10's closing sentence on gaps (1648) | gaps named on Layer 10 Needs lines | merge base: 1; head: 0 | out of date | C01 |
| LL §8.4, p. 25 (line 1764) | LL lines 1025, 1030–1040 | Printed running head "Forum of Mathematics, Pi 25"; the source uses, for Σ∞, that far from the walls at discrete-series infinitesimal characters only discrete series are unitary | supports the sentence | N02 (form) |
| "good-range bound" (1634) | supplier README | 0 occurrences of "good range"; the constant is `C_G` | wording | N01 |

- Source locators checked against the text: 1 (LL §8.4, p. 25), the only one in a changed passage. None of the 15 seeded-sample targets lies in a changed or affected passage, and the README flags no locator as unverified.
- Library declarations opened at the pin: 1 (`TauCeti.D4Tripled.groupScheme`, in TauCeti/Algebra/Lie/D4/Tripled/GroupScheme.lean, still where line 1696 says).
- Cross-roadmap citations resolved: AutomorphicFormsOnReductiveGroups §2.18 (new in this pull request, read in full at this head) and §§2.1–2.7, 5.4; that roadmap's consumer paragraph names this roadmap for §2.18; LocalLanglandsCorrespondenceForG2 cites the same §2.18.
- Dependency check: `depcheck: 47 roadmaps, 189 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed (one form note on the bare `import Mathlib`, not raised). `lake env lean` on Suggested.lean: no output. The file declares nothing, so the `#check` comparison and the one-tactic probe have no subject; its docstring names real infinitesimal-character matching as not statable, which the change does not alter.
- Record: the head keeps all 11 layers of the merge-base README with their titles; 0 headings and 0 Lean declarations removed.
- Files changed outside the folder: 36 README files, all in roadmap folders that are the pull request's own.
- The pull request's text: for this folder it says a gap declaration becomes a citation of a new unit, §2.18, and that no Lean file changes; both hold at this head. The board's design plan still lists the slug regular-real-unitarity, which the README no longer declares.

Downstream use: §10.7's discrete-series H output, 5 clauses: real G₂×PGSp₆ pair and its minimal module → §§10.1, 2.4; Harish–Chandra modules and infinitesimal characters → AutomorphicFormsOnReductiveGroups §§2.1–2.7; central-character matching → §10.7 itself (HPS); unitary and very regular ⇒ discrete series → AutomorphicFormsOnReductiveGroups §2.18; discrete series and `A_𝔮(λ)` → AutomorphicFormsOnReductiveGroups §§2.4, 5.4.

Overlap check: read LocalLanglandsCorrespondenceForG2, AutomorphicLFunctionsAndLocalFactorsPartII and MetaplecticAutomorphicForms; the one object the changed passages share is the real unitarity bound, owned by AutomorphicFormsOnReductiveGroups §2.18 and cited by this roadmap and by LocalLanglandsCorrespondenceForG2.

Source independence: 4 changed passages compared with 1 source (LL §8.4), changed passages only; at most 2 consecutive words shared ("discrete series"); largest share GS, as at the previous review (88 of 149 locators); contents not compared, since the diff adds, removes and reorders no layer.

Research link: the local exceptional theta correspondences and Layer 10 are the inputs of Gan–Savin's proof of the local Langlands correspondence for G₂ (LL, 2023); §10.7 is the archimedean step of the globalization in LL §8.4. Rests on the README and on LL §8.4.

## Not verifiable

- HPS (waived), the infinitesimal-character correspondence that §10.7 cites: untouched text; the change only drops its mention from the contract sentence.
- Salamanca-Riba (1999), cited by the supplier's §2.18 for the classification step: not read here; it belongs to the review of AutomorphicFormsOnReductiveGroups.

## Source issues

- none

## For the human reviewers

- none
