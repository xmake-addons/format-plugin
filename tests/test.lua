--!Code formatting addon for xmake
--
-- run all the tests of this addon:
--
--   $ xmake l tests/test.lua
--
-- @author      ruki
-- @file        test.lua
--

-- imports
import("core.base.global")

-- the addon name, it's the directory name when installing it from a local repository
local ADDONNAME = "format-plugin"

function _rootdir()
    return path.absolute(path.directory(os.scriptdir()))
end

function _installdir()
    return path.join(global.directory(), "addons", ADDONNAME, "latest")
end

function _remove_addon()
    try { function () os.runv("xmake", {"addon", "--remove", "--force", ADDONNAME}) end }
end

function _install_addon()
    _remove_addon()
    -- @note `-y` must come before the positional arguments
    os.vrunv("xmake", {"addon", "--install", "-y", _rootdir()})
end

-- only the payloads should be installed, not our own files, e.g. tests and ci scripts
function test_install()
    local installdir = _installdir()
    assert(os.isfile(path.join(installdir, "plugins", "format", "xmake.lua")), "the plugin is not installed!")
    for _, ourfile in ipairs({"tests", ".github", "README.md"}) do
        assert(not os.exists(path.join(installdir, ourfile)), "%s should not be installed!", ourfile)
    end
    assert(os.iorunv("xmake", {"addon", "--list"}):find(ADDONNAME, 1, true), "the addon is not listed!")
    print("test_install: ok")
end

-- the `xmake format` command should be available
--
-- @note xmake still ships a builtin format plugin, it takes precedence over ours until
-- it is removed, so we only check that the command is available here
function test_plugin()
    local menu = os.iorunv("xmake", {"format", "--help"})
    assert(menu:find("xmake format", 1, true), "the format plugin is not available!")
    assert(menu:find("--dry-run", 1, true), "the format options are missing!")
    print("test_plugin: ok")
end

function main()
    _install_addon()
    try
    {
        function ()
            test_install()
            test_plugin()
        end,
        finally
        {
            -- @note try() swallows the errors if we do not re-raise them here
            function (ok, errors)
                _remove_addon()
                if not ok then
                    raise(errors)
                end
            end
        }
    }
    print("all tests passed!")
end
