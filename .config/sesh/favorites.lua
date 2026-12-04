-- Depth 1 lists the immediate subfolders of a path.
return {
	{ path = "~", depth = 1 },
	{ path = "~/code", depth = 2 },
	{ path = "~/data", depth = 1 },

	-- Exact directory names to skip, including their subfolders.
	ignore = { "node_modules", ".git", ".hg", ".svn", "__pycache__" },
}
