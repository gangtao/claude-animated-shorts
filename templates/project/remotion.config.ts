// Browser and GL backend come from the environment, so the same project renders on a PC with a GPU and on a server.
//   GL=angle    (default on Windows/macOS with a GPU)
//   GL=swangle  CHROME=/path/to/chromium_headless_shell   (Linux box or container without a GPU: software rendering)
import { Config } from "@remotion/cli/config";
if (process.env.GL) Config.setChromiumOpenGlRenderer(process.env.GL as "angle" | "swangle" | "egl" | "vulkan");
if (process.env.CHROME) Config.setBrowserExecutable(process.env.CHROME);
