import React, { useState, useRef, useMemo } from 'react';
import JoditEditor from 'jodit-react';

function Editor({ value , setValue, placeholder }) {

    const editor = useRef(null);
    const config = useMemo(
        () => ({
            minHeight: 500, // Set the minimum height in pixels
            readonly: false, // all options from https://xdsoft.net/jodit/docs/,
            placeholder: placeholder || 'وصف شامل للمنتج ...'
        }),
        [placeholder]
    );

    return (
        <div dir='ltr'>
            <JoditEditor
                ref={editor}
                value={value}
                config={config}
                tabIndex={1} // tabIndex of textarea
                onChange={(newContent) => { setValue(newContent) }}
            />
        </div>
    );


}

export default Editor;