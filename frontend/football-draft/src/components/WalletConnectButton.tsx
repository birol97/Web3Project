// src/components/WalletConnectButton.tsx
'use client';

import { ConnectButton } from '@mysten/dapp-kit';

export default function WalletConnectButton() {
  return (
    <div style={{ padding: '1rem' }}>
      <ConnectButton />
    </div>
  );
}