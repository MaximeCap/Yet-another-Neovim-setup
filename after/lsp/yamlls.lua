return {
	settings = {
		yaml = {
			completion = true,
			hover = true,
			validate = true,
			schemaStore = { enable = false, url = "" },
			schemas = require("schemastore").yaml.schemas(),
		},
	},
}
