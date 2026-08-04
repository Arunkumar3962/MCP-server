from fastmcp import FastMCP
from utils.system_info import get_system_information

# Create MCP Server
mcp = FastMCP("CoffeeWeb MCP Server")


@mcp.tool
def hello_coffeeweb() -> str:
    """
    Returns a welcome message.
    """
    return "Hello! Welcome to the CoffeeWeb MCP Server."


@mcp.tool
def system_information() -> dict:
    """
    Returns basic system information.
    """
    return get_system_information()