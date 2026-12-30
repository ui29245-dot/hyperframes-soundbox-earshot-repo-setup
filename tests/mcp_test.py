import asyncio
from pathlib import Path
from mcp import Client, StdioServerParameters, stdio_client
ROOT = Path(__file__).resolve().parent.parent


async def m():
    p=StdioServerParameters(command=str(ROOT / "earshot/.venv/bin/earshot"),args=["mcp"],env={"EARSHOT_HOME":str(ROOT / "earshot/.cache"),"EARSHOT_THREADS":"2","PATH":"/usr/local/bin:/usr/bin:/bin"})
    async with Client(stdio_client(p)) as c:
        t=await c.list_tools(); print("tools",len(t.tools))
        r=await c.call_tool("sounds",{}); print(str(r.content[0].text)[:200])
asyncio.run(m())
