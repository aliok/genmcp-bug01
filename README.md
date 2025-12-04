UPDATE: Fixed in https://github.com/genmcp/gen-mcp/pull/222


Try with version 0.1.1
```shell
# 1. download genmcp v0.1.1
bash scripts/download-genmcp-0.1.1.sh

# 2. run genmcp server
./.genmcp/genmcp-v0.1.1 run -f mcpfile_query_param_010.yaml

# 3. make an MCP call to the get_api-products tool over `http://localhost:8080/mcp`
# make sure you fill the `q` parameter
# you can use MCP Inspector

# 4. open https://webhook.site/#!/view/2a70f8c3-c0f8-4430-9399-a926c2faf8e2/3ebe8e97-be80-48be-b13c-6e857233db7b/1
# there will be a request logged there, but the query param will be missing
```


Try with latest version
```shell
# 1. download genmcp nightly
bash scripts/download-genmcp-nightly.sh

# 2. run genmcp server
./.genmcp/genmcp-nightly run -f mcpfile_query_param_020.yaml -s mcpserver_020.yaml

# rest is same as above
```
