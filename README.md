# Elixir type checker bug reproduction

## Environment

- Elixir 1.19.5
- Erlang/OTP 27

## Reproduction

```bash
bash reproduce.sh
```

The script:

1. Compiles `lib/outer.ex` alone, `Outer.Inner` is registered as a stub with
   no `defstruct`
2. Adds `lib/outer/inner.ex` and recompiles incrementally, the type checker
   finds the stale stub beam, sees `Outer.Inner` exists but has no struct metadata,
   and crashes

## Isolating

- If the `defstruct` is in both places, you just get a normal warning with no crash
- If the `defstruct` is not in both places, you get a compile error with no crash

## How I found this

- Was working on module `Outer` and added inline `Outer.Inner` as a stub module
- Compile passes
- Moved `Outer.Inner` to own file, forgot to delete the inline stub definition
- Added some real functionalty to `Outer.Inner`, added `defstruct`
- Mix compile failed
