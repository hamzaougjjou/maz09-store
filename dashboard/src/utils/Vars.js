

export const currency = "درهم";
export const currency_abr = "د.م";


export const header_auth_options = {};

export const shipping_price = 30;


export const order_statuses = {
    pending: { color: '#FFD700', label: "قيد الانتظار" },   // أصفر ذهبي
    shipped: { color: '#1E90FF', label: "تم الشحن" },       // أزرق داكن
    confirmed: { color: '#800080', label: "تم التأكيد" },   // بنفسجي
    completed: { color: '#008000', label: "مكتمل" },       // أخضر
    returned: { color: '#FF8C00', label: "تم الإرجاع" },   // برتقالي داكن
    canceled: { color: '#808080', label: "ملغي" },         // رمادي
    failed: { color: '#FF0000', label: "فشل" },           // أحمر
};


export const orders_status_obj = {
    pending: "قيد الانتظار",
    shipped: "تم الشحن",
    confirmed: "تم التأكيد",
    completed: "مكتمل",
    returned: "تم الإرجاع",
    canceled: "ملغي",
    failed: "فشل",
};


export const product_type = ['ملف',
    'دورة',
    'سيريال لكل مستخدم',
    'سيريال واحد لكل المستخدمين'
];