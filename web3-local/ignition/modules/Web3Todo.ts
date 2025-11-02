import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("Web3TodoModule", (m) => {
  const web3todo = m.contract("Web3Todo");

  return { web3todo };
});
