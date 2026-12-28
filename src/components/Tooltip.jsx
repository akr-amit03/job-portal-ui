import { useState } from "react";

const Tooltip = ({ children, content }) => {
  const [visible, setVisible] = useState(false);

  return (
    <div
      className="relative inline-block"
      onMouseEnter={() => setVisible(true)}
      onMouseLeave={() => setVisible(false)}
    >
      {children}
      {visible && (
        <div className="absolute bottom-full left-1/2 -translate-x-1/2 mb-3 z-50 w-64 pointer-events-none">
          <div className="relative bg-gray-900 border border-gray-700/60 rounded-xl px-4 py-3 shadow-2xl">
            <div className="absolute inset-0 rounded-xl bg-gradient-to-br from-primary-600/10 to-purple-600/10 pointer-events-none"></div>
            <p className="relative text-xs text-gray-300 leading-relaxed">{content}</p>
            {/* Arrow */}
            <div className="absolute top-full left-1/2 -translate-x-1/2 w-0 h-0 border-l-4 border-r-4 border-t-4 border-l-transparent border-r-transparent border-t-gray-700/60"></div>
          </div>
        </div>
      )}
    </div>
  );
};

export default Tooltip;
