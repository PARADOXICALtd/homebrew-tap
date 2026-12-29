# paradoxicai

Plan how much more input will fit in a model's context window. Enter the window size, the tokens already used and the number to reserve for the reply. All counts are tokens.

```sh
paradoxicai context 32000 18000 4000   # 10,000 tokens available
paradoxicai context 32000 30000 4000   # 2,000 tokens over budget
```

This standalone calculator uses the counts you supply. It runs offline and never sends a prompt or calls a model. Include any system messages and tool results in the used count.

The window must be positive. Counts must be whole numbers from 0 to 4,294,967,295. The exit status is 0 when the input fits, 1 when the budget is exceeded and 2 for invalid arguments.

[PARADOXICA Ltd.](https://paradoxica.co.uk)
