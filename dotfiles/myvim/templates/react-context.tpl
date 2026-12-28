// React Context Template
import React, { createContext, useContext, useState } from 'react';

interface ContextType {
    value: string;
    setValue: (val: string) => void;
}

const AppContext = createContext<ContextType | undefined>(undefined);

export const AppProvider: React.FC<{children: React.ReactNode}> = ({ children }) => {
    const [value, setValue] = useState("default");
    // {{*cursor*}}
    return (
        <AppContext.Provider value={{ value, setValue }}>
            {children}
        </AppContext.Provider>
    );
};

export const useApp = () => {
    const context = useContext(AppContext);
    if (!context) throw new Error("useApp must be used inside Provider");
    return context;
};
{{*end*}}