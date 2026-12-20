# Comparator setup for C(26,9,3) = 39

**Pending comparator execution and human review.** These are inputs for verification. No successful comparator result is claimed.

[Paper and verified Lean archive](https://doi.org/10.5281/zenodo.25433971) · [Formalization](https://github.com/jamessmath/c26-covering-design/tree/main/formalization) · [Diderot v2](https://projectdiderot.com/papers/91d51655-77c6-4cb9-983f-88da80f50a98)

## Human review

Read Challenge.lean independently. It imports only Init. It asks for 39 indexed nine-element subsets of 26 points covering all triples of distinct points, and rules out every family with at most 38 members. Allowing repetitions does not change the minimum. The placeholder in Challenge.lean is deliberate and is confined to the specification. No solution imports the challenge. Solution.lean translates the unconditional theorem into this existential statement in both directions needed.

Check the numerical statement, the block size, the three distinctness conditions and the universal lower bound. Compare the argument with Sections 1, 6 and 8 of the paper. In particular, the formal classification replaces some historical enumerations with counting arguments and uses kernel-checked certificates for the two-coordinate case.

## Prepare

On Linux, use the pinned Lean 4.19.0 toolchain with Lake and at least 16 GiB of available RAM. Download the original proof ZIP linked above. From this checkout run

    bash prepare.sh /absolute/path/to/C26_Lean_Review_RC1.zip

The script verifies the pinned digest, extracts the proof into a new directory, performs the staged rebuild and checks its manifest before adding the two comparator modules in a separate sibling project. The project depends on the extracted proof by relative path. The challenge specification produces an expected placeholder warning. The proof and solution must be free of placeholders. It prints the working directory to use. To test extraction only, set PREPARE_ONLY=1. That option skips all proof builds.

## Separate comparison required

Use a compatible standalone [Lean Comparator](https://github.com/leanprover/comparator) installation with lean4export compatible with Lean 4.19.0 and the upstream sandbox requirements. Follow its documented isolated verification procedure in the prepared project with configuration.json. Do not assume that a recent built-in comparator is available on Lean 4.19.0. Tool compatibility and an end-to-end comparison have yet to be confirmed.

Record the exact comparator and exporter revisions, command, exit status and transcript before reporting a successful comparison. A human must separately assess the statement and argument before issuing a Diderot attestation.

Prepared with ChatGPT for James S. Original code under MIT.
