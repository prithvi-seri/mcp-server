#!/usr/bin/env python3
"""
Entry point for the MCP File Operations Server
"""

import asyncio
from mcp_file_server.server import main

if __name__ == "__main__":
    asyncio.run(main())
