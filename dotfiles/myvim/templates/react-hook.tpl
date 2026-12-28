// React Custom Hook Template
import { useState, useEffect } from 'react';

export function use{{*camel_case_file*}}() {
    const [state, setState] = useState<unknown>(null);

    useEffect(() => {
        // {{*cursor*}}
    }, []);

    return state;
}
{{*end*}}