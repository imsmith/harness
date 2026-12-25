# Consult Ian's prior work

Before proposing or building a substantial tool, workflow, design, or research project, look for an earlier attempt. Also do this when Ian describes a recurring problem. Run the lookup yourself in the current turn.

1. Derive two or three search terms from the problem. Include older vocabulary, likely artifacts, and symptoms. Try a different phrasing if the first pass misses.
2. Locate files with curly-umbrella's cu_search first. Use basename globs, or path=true for project and institution names in directory paths. For archive and LAN searches pass all=true to include network-mounted shards. If cu_search is absent from the agent's tool list, invoke the installed ~/bin/cu-index-mcp stdio server directly. For example, send this JSON line on stdin:
   `{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"cu_search","arguments":{"pattern":"*pattern language*","all":true,"limit":40}}}`
3. Open promising catalog hits and verify contents, dates, authorship, and whether the file still exists. Use docindex where available for content discovery. For text searches, scope them to relevant files or collections. Reserve direct filesystem discovery for specific catalog gaps such as dotfiles or files created since indexing. Use CodeGraph first for code discovery inside an indexed repository.
4. Bring the strongest relevant finding into the work: cite the original file and explain which implementation, decision, or failure applies. Check that reused code still fits. If a bounded search finds nothing relevant, proceed. A routine edit or a continuation with prior work already checked needs no fresh survey.
