# multi 夹具

`cli/steps_native/41_multi_example` 的端到端夹具，覆盖 `pack` / 运行 / `test` / `fmt` / `doc`。

workspace 根 `vuna.toml` 同时是包（`multi`，入口 `apps/Main.vuna`），成员包 `greet` 通过
`[export]` 公开 `Greet` / `Greet.Internal`，根包以相对路径依赖 `greet` 与 `vuna-base`。

改动夹具后跑：

```console
nix develop .#check -c vuna-test --all --only cli/steps_native/41_multi_example
```