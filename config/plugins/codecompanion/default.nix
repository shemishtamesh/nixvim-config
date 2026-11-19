{ lib, utils, ... }:
{
  plugins.codecompanion = {
    enable = true;
    settings = {
      opts.completion_provider = "cmp";
      display = {
        action_palette.provider = "telescope";
        chat = {
          start_in_insert_mode = true;
          input = {
            layout = "split";
            height = 8;
          };
        };
      };
      interactions =
        lib.genAttrs [ "background" "cmd" ] (_: {
          adapter = {
            name = "ollama";
            model = "ornith";
          };
        })
        // {
          chat.adapter = "pi_acp";
          chat.keymaps = lib.genAttrs [ "scroll_chat_down" "scroll_chat_up" ] (name: {
            modes = {
              n = if name == "scroll_chat_down" then "<M-J>" else "<M-K>";
              i = if name == "scroll_chat_down" then "<M-J>" else "<M-K>";
            };
          });
          inline.adapter = "pi_acp";
          cli = {
            agent = "pi";
            agents.pi.cmd = "pi";
            opts.reload = true;
          };
        };
      adapters.acp = {
        opts.show_presets = false;
        pi_acp.__raw = ''
          function()
            return require("codecompanion.adapters.acp").extend({
              name = "pi_acp",
              formatted_name = "Pi",
              type = "acp",
              roles = { llm = "assistant", user = "user" },
              commands = {
                default = { "pi-acp" },
              },
              defaults = { mcpServers = {}, timeout = 20000 },
              parameters = {
                protocolVersion = 1,
                clientCapabilities = {
                  fs = { readTextFile = true, writeTextFile = true },
                },
                clientInfo = { name = "CodeCompanion.nvim", version = "1.0.0" },
              },
              handlers = {
                request = {
                  build_messages = require("codecompanion.adapters.acp.helpers").build_messages,
                },
              },
            })
          end
        '';
      };
      adapters.http = {
        opts.show_presets = false;
        ollama.__raw = ''
          function()
            return require("codecompanion.adapters").extend("openai_compatible", {
              name = "Ollama"
            })
          end
        '';
        openrouter.__raw = ''
          function()
            return require("codecompanion.adapters").extend("openai_compatible", {
              name = "Open Router",
              formatted_name = "Open Router",
              env = {
                url = "https://openrouter.ai/api",
                api_key = "OPENROUTER_API_KEY",
                chat_url = "/v1/chat/completions",
              },
              schema = {
                model = {
                  default = "openrouter/free",
                },
              },
            })
          end
        '';
      };
    };
  };
  keymaps = [
    (utils.map [ "n" "v" ] "<M-a>" "<cmd>CodeCompanion<cr>" { desc = "CodeCompanion"; })
    (utils.map [
      "n"
      "v"
    ] "<leader>ap" ''<cmd>lua require("codecompanion").cli({ prompt = true })<cr>'' { desc = "CodeCompanion CLI (prompt)"; })
    (utils.map [ "n" "v" ] "<leader>ac" "<cmd>CodeCompanionCLI<cr>" { desc = "CodeCompanion CLI"; })
    (utils.map [ "n" "v" ] "<leader><C-a>" "<cmd>CodeCompanionActions<cr>" { desc = "CodeCompanion actions"; })
    (utils.map "n" "<leader>A" "<cmd>CodeCompanionChat Toggle<cr>" { desc = "Toggle CodeCompanion chat"; })
    (utils.map "v" "<leader>A" "<cmd>CodeCompanionChat Add<cr>" { desc = "Add selection to chat"; })
    (utils.map "ca" "CC" "CodeCompanion" { })
  ];
  extraConfigLua = builtins.readFile ./config.lua;
}
