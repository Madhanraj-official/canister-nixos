// Next.js Layout Template
import React from 'react';

export default function Layout({ children }: { children: React.ReactNode }) {
    return (
        <section>
            {/* {{*cursor*}} */}
            <main>{children}</main>
        </section>
    );
}
{{*end*}}