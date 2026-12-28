// Next.js API Route handler
import type { NextApiRequest, NextApiResponse } from 'next';

export default async function handler(
    req: NextApiRequest,
    res: NextApiResponse
) {
    // {{*cursor*}}
    res.status(200).json({ status: 'OK' });
}
{{*end*}}