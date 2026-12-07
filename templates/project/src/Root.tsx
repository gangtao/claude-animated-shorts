// One <Composition> per short. Copy templates/bridge/ to src/videos/<name>/, rename Bridge.tsx and its exports,
// then add a line here.
import React from "react";
import { Composition } from "remotion";
import { BridgeShort, BRIDGE_FRAMES } from "./videos/bridge/Bridge";
export const Root: React.FC = () => (<>
  <Composition id="BridgeShort" component={BridgeShort} durationInFrames={BRIDGE_FRAMES} fps={30} width={1080} height={1920} />
</>);
