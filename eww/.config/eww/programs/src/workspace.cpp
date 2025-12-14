#include <stdexcept>
#include <string>
#include <thread>

#include "ipc/sock.h"

#include <fmt/core.h>
#include <nlohmann/json.hpp>

using namespace std::chrono_literals;

using json = nlohmann::json;

namespace icons
{
    inline static constexpr std::string_view active { "" },
        inactive { "󰺕" };
};

void echo_workspaces(size_t active_workspace, size_t numWorkspaces)
{
    [[maybe_unused]] static constexpr std::array workspaceIcons {
        "󰲠", "󰲢", "󰲤", "󰲦", "󰲨",
        "󰲪", "󰲬", "󰲮", "󰲰", "󰿬"
    };

    if (numWorkspaces < 3)
    {
        numWorkspaces = 3;
    }

    std::string eww_literal = "(box :class \"workspaces\" :orientation \"h\" "
                              ":spacing 5 :space-evenly \"false\" ";

    for (size_t i = 0; i < numWorkspaces; ++i)
    {
        bool active = active_workspace - 1 == i;

        eww_literal.append(
            fmt::format("(eventbox :cursor \"pointer\" (button "
                        ":class "
                        "\"workspace_{1}\" :onclick \"hyprctl "
                        "dispatch workspace {0}\" (label "
                        ":markup \"{2}\" :class "
                        "\"workspace_buttons\"))) ",
                        i + 1,
                        active ? "active" : "inactive",
                        active ? icons::active : icons::inactive));
    }

    eww_literal.append(")");

    system(fmt::format("echo '{}'", eww_literal).c_str());
}

auto main() -> int
{
    std::unique_ptr<HyprIPCSocket> hyprSock1;
    std::unique_ptr<HyprIPCSocket> hyprSock2;

    try
    {
        hyprSock1 = HyprIPCSocket::createSock1();
        hyprSock2 = HyprIPCSocket::createSock2();
    }
    catch (std::runtime_error const& err)
    {
        fmt::println("Couldn't connect to the sockets: '{}'", err.what());
        exit(1);
    }

    uint32_t numWorkspaces = HyprIPCSocket::createSock1()
                                 ->requestAndGetResponse("workspaces")
                                 .size();

    uint32_t initialWorkspace =
        HyprIPCSocket::createSock1()->requestAndGetResponse(
            "activeworkspace")["id"];

    echo_workspaces(initialWorkspace, numWorkspaces);

    while (true)
    {
        std::string msg = hyprSock2->read();

        if (msg.empty())
        {
            std::this_thread::sleep_for(1ms);
            continue;
        }

        constexpr std::string_view delimiter = ">>";

        auto delimiter_pos = msg.find(delimiter);

        std::string event = msg.substr(0, delimiter_pos);

        if (event != "workspace")
        {
            continue;
        }

        std::string data = msg.substr(event.size() + delimiter.size());

        uint32_t numWorkspaces = HyprIPCSocket::createSock1()
                                     ->requestAndGetResponse("workspaces")
                                     .size();

        echo_workspaces(static_cast<uint32_t>(atoi(data.c_str())),
                        numWorkspaces);
    }
}
