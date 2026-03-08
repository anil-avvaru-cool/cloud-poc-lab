import asyncio
from my_agent import invoke

async def main():
    result = await invoke({"prompt": "What is 2+2?"})
    print(result)

asyncio.run(main())