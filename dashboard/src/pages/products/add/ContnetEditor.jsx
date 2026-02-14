import React, { useState, useRef, useMemo } from 'react';
import JoditEditor from 'jodit-react';

function BodyEditor({ product, setProduct, placeholder }) {
    // const { token } = useSelector(state => state.Auth);


    const editor = useRef(null);
    const [content, setContent] = useState('');

    const config = useMemo(
        () => ({
            minHeight: 600, // Set the minimum height in pixels
            readonly: false, // all options from https://xdsoft.net/jodit/docs/,
            placeholder: placeholder || 'وصف شامل للمنتج ...'
        }),
        [placeholder]
    );

    return (
        <div>
            <JoditEditor
                ref={editor}
                value={content}
                config={config}
                tabIndex={1} // tabIndex of textarea
                onBlur={(newContent) => setContent(newContent)} // preferred to use only this option to update the content for performance reasons
                onChange={(newContent) => { setProduct({ ...product, body: newContent }) }}
            />
        </div>
    );


}

export default BodyEditor;