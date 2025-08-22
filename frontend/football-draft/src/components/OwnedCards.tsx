'use client';

import { useCurrentAccount, useSuiClient } from '@mysten/dapp-kit';
import { useEffect, useState } from 'react';

type PlayerNFT = {
  objectId: string;
  name: string;
  position: string;
  club: string;
  rating: number;
  image_url: string;
};

export default function OwnedCards() {
  const account = useCurrentAccount();
  const client = useSuiClient();

  const [nfts, setNfts] = useState<PlayerNFT[]>([]);
  const [loading, setLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [fetched, setFetched] = useState(false);

  const fetchNFTs = async () => {
    if (!account?.address) return;

    setLoading(true);
    setError(null);
    setFetched(true);

    try {
      const result = await client.getOwnedObjects({
        owner: account.address,
        filter: {
          StructType:
            '0x642b75e013552d3f21f55795f2eb6fc1eaff91e9aa1c4decac05b0f5ac4340f8::player_nft::PlayerNFT',
        },
        options: {
          showContent: true,
        },
      });

      const extracted = result.data
        .map((object) => {
          const content = object.data?.content as any;
          if (!content || !content.fields) return null;

          return {
            objectId: object.data?.objectId,
            name: content.fields.name,
            position: content.fields.position,
            club: content.fields.club,
            rating: content.fields.rating,
            image_url: content.fields.image_url,
          };
        })
        .filter(Boolean) as PlayerNFT[];

      setNfts(extracted);
    } catch (err: any) {
      setError(err.message || 'Failed to fetch NFTs');
    } finally {
      setLoading(false);
    }
  };

  if (!account?.address) return <p>Wallet not connected.</p>;

  return (
    <div style={{ textAlign: 'center', padding: '2rem' }}>
      <button
        onClick={fetchNFTs}
        disabled={loading}
        style={{
          padding: '0.6rem 1.2rem',
          fontSize: '1rem',
          backgroundColor: '#1a73e8',
          color: '#fff',
          border: 'none',
          borderRadius: '6px',
          cursor: 'pointer',
          marginBottom: '2rem',
        }}
      >
        {loading ? 'Loading NFTs...' : 'Show My Player NFTs'}
      </button>

      {error && <p style={{ color: 'red' }}>Error: {error}</p>}
      {fetched && nfts.length === 0 && !loading && <p>No Player NFTs found.</p>}

      <div
        style={{
          display: 'flex',
          flexWrap: 'wrap',
          justifyContent: 'center',
          gap: '1rem',
        }}
      >
        {nfts.map((nft) => (
          <div
            key={nft.objectId}
            style={{
              width: '250px',
              border: '1px solid #ccc',
              borderRadius: '10px',
              padding: '1rem',
              background: '#f9f9f9',
            }}
          >
            <img
              src={nft.image_url}
              alt={nft.name}
              style={{
                width: '100%',
                height: '160px',
                objectFit: 'cover',
                borderRadius: '6px',
                marginBottom: '0.5rem',
              }}
            />
            <h3>{nft.name}</h3>
            <p><strong>Position:</strong> {nft.position}</p>
            <p><strong>Club:</strong> {nft.club}</p>
            <p><strong>Rating:</strong> {nft.rating}</p>
          </div>
        ))}
      </div>
    </div>
  );
}
