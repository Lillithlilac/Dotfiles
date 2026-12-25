{ lib, ... }:
{
	keymaps = [
		{
			action = "<cmd>q<CR>";
			key = "<leader>q";
			mode = "n";
			options = {
				silent = true;
			};
		}
	];
}
