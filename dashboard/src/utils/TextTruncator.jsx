import TextDirection from "./TextDirection";

const TextTruncator = ({ text, len = 150, styleClass = '' }) => {

    if( !text ) return  text;
    
    let truncatedText = "";
    try {
        truncatedText = text.substring(0, len);
    } catch {
        truncatedText = "";
    }

    return (
        <div>
            <TextDirection styleClass={styleClass} text={truncatedText + (text.length > len ? '...' : "")} />
        </div>


    );
};

export default TextTruncator;
