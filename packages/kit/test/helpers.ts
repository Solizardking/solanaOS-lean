import type { FetchLike } from '../src/http';

export interface Call {
    url: string;
    method: string;
    headers: Record<string, string>;
    body: any;
}

export type Route = (call: Call) => Response | Promise<Response>;

export function jsonResponse(body: unknown, status = 200): Response {
    return new Response(typeof body === 'string' ? body : JSON.stringify(body), { status, headers: { 'content-type': 'application/json' } });
}

export function mockFetch(routes: Array<[RegExp, Route]>) {
    const calls: Call[] = [];
    const fetch: FetchLike = async (input, init) => {
        const call: Call = {
            url: String(input),
            method: init?.method ?? 'GET',
            headers: Object.fromEntries(Object.entries((init?.headers ?? {}) as Record<string, string>).map(([k, v]) => [k.toLowerCase(), v])),
            body: init?.body ? JSON.parse(String(init.body)) : undefined,
        };
        calls.push(call);
        const hit = routes.find(([re]) => re.test(call.url));
        if (!hit) return jsonResponse({ error: 'no route' }, 404);
        return hit[1](call);
    };
    return { fetch, calls };
}
