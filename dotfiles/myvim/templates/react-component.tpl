// React TSX Component Template
import React from 'react';

export interface {{*camel_case_file*}}Props {
    title?: string;
}

export const {{*camel_case_file*}}: React.FC<{{*camel_case_file*}}Props> = ({ title }) => {
    // {{*cursor*}}
    return (
        <div className="{{*camel_case_file*}}">
            <h1>{title || 'Component'}</h1>
        </div>
    );
};
{{*end*}}