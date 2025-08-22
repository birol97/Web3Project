import WalletConnectButton from '../components/WalletConnectButton';
import CallMoveFunctionButton from '../components/CallingMoveFunc';
import  OwnedCards from '../components/OwnedCards';
export default function HomePage() {
  return (
    <main>
      <h1>Welcome to Web3 Football Draft</h1>
      <WalletConnectButton />
         <CallMoveFunctionButton />

         <OwnedCards />
      <p>
        This is a simple web3 application that allows you to connect your wallet and interact with the Sui blockchain.
        You can call a Move function and view your owned player NFTs.
      </p>
      <p>
        Make sure you have the Sui wallet extension installed and connected to the testnet.
      </p>
      <p>
        The application fetches your player NFTs and allows you to call a Move function to get your weekly football squad.
      </p>
      <p>
        If you encounter any issues, please check the console for errors or contact support.
      </p>
      <p>
        Enjoy your web3 football experience!
      </p>

      <p>
        <strong>Note:</strong> This is a demo application and does not represent a real football draft system.
      </p>

      <p>
        <strong>Disclaimer:</strong> This application is for educational purposes only. Do not use it for real transactions.
      </p>
      <p>
        <strong>Warning:</strong> Always double-check the transaction details before confirming any actions.
      </p>
      <p>
        <strong>Important:</strong> This application is not affiliated with any official football organizations or leagues.
      </p>
      <p>
        <strong>Feedback:</strong> We welcome your feedback and suggestions to improve this application.
      </p>
      <p>
        <strong>Contribute:</strong> If you want to contribute to this project, feel free to open a pull request on GitHub.
      </p>
      <p>
        <strong>License:</strong> This project is licensed under the MIT License. See the LICENSE file for more details.
      </p>
   
    </main>
  );
}