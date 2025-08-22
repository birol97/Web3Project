'use client';

import { useCurrentAccount, useSignAndExecuteTransaction } from '@mysten/dapp-kit';
import { Transaction } from '@mysten/sui/transactions';
import { SuiClient, getFullnodeUrl } from '@mysten/sui/client';


const client = new SuiClient({ url: getFullnodeUrl('testnet') });

export default function CallMoveFunctionButton() {
  const account = useCurrentAccount();
  const { mutate: signAndExecute, status, data, error } = useSignAndExecuteTransaction();

  const handleCall = async () => {
    if (!account) return;

    // 🔍 Fetch coin object ID
    const coins = await client.getCoins({
      owner: account.address,
      coinType: '0x2::sui::SUI',
    });

    const coinObjectId = coins.data[0]?.coinObjectId;
    if (!coinObjectId) {
      alert('No SUI coins found in wallet');
      return;
    }

    const tx = new Transaction();

    const arg1 = tx.object('0x3d4fac6301b50d04bc8aa701a157fbf6b44f95345437a78a8546b8b2094f87a1');
    const arg2 =  tx.object.random(); // u8 literal
    const arg3 = tx.object(coinObjectId); // ✅ From fetched coins

    tx.moveCall({
      target: '0x642b75e013552d3f21f55795f2eb6fc1eaff91e9aa1c4decac05b0f5ac4340f8::player_nft::get_weekly_football_squad',
      arguments: [arg1,arg3, tx.object.random()],
      typeArguments: [],
    });

    signAndExecute({
      transaction: tx,
      account,
    });
  };

  return (
    <div>
      <button onClick={handleCall} disabled={!account || status === 'pending'}>
        Call Move Function
      </button>
      {status === 'success' && <div>✅ Success! Tx Digest: {data?.digest}</div>}
      {status === 'pending' && <div>⏳ Waiting for approval...</div>}
      {error && <div>❌ Error: {error.message}</div>}
    </div>
  );
}
