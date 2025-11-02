import hre from "hardhat";
import ethers from "@nomicfoundation/hardhat-ethers";

async function main() {
  // Отримуємо фабрику контракту
  const Web3Todo = await ethers.getContractFactory("Web3Todo");

  // Деплоїмо
  const web3todo = await Web3Todo.deploy();

  // Чекаємо завершення деплою
  await web3todo.waitForDeployment();

  // Виводимо адресу
  const address = await web3todo.getAddress();
  console.log("✅ Web3Todo deployed to:", address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
