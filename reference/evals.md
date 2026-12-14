# Evals

When running evals, follow these rules:

* Do not accept any output without first analyzing the trajectory which produced it to ensure no
  unexpected cheating or tool failures have occurred. If you find issues which compromise the
  results, fix them and rerun or escalate to me.
  * Minor issues which are immediately fixed (such as an agent forgetting a parameter in a tool
    call, getting an error, and then providing it correctly) are allowed, provided they did not
    significantly impact the result of the eval.
  * Consider using a subagent to avoid inflating your own context unnecessarily.
* Present eval results in a table with each arm as distinct rows and each column featuring the
  different metrics being measured (pass rate, token usage, duration, etc.) along with percentage
  change in each metric.
* Each row in a particular column of a table should have the same semantics, don't have one row show
  token cost and then a second row which shows percentage improvement. Each row should be comparable
  to other rows. If you need to show distinct data, add it in a distinct column or make a second
  table with that information.
