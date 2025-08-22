// pages/api/sui-graphql.ts

import type { NextApiRequest, NextApiResponse } from 'next';

type GraphQLResponse = {
  data?: {
    epoch: {
      referenceGasPrice: string;
    };
  };
  errors?: any;
};

export default async function handler(
  req: NextApiRequest,
  res: NextApiResponse<GraphQLResponse | { message: string; error?: string }>
) {
  if (req.method !== 'GET') {
    return res.status(405).json({ message: 'Only GET requests are allowed' });
  }

  const query = `
    query {
      epoch {
        referenceGasPrice
      }
    }
  `;

  try {
    const response = await fetch('https://sui-mainnet.mystenlabs.com/graphql', {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({ query }),
    });

    if (!response.ok) {
      throw new Error(`GraphQL error: ${response.status} ${response.statusText}`);
    }

    const data: GraphQLResponse = await response.json();

    if (data.errors) {
      return res.status(500).json({ message: 'GraphQL error from Sui', error: JSON.stringify(data.errors) });
    }

    return res.status(200).json(data);
  } catch (error: any) {
    console.error('GraphQL fetch failed:', error);
    return res.status(500).json({ message: 'Failed to fetch from Sui GraphQL', error: error.message });
  }
}
