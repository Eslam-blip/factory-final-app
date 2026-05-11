# 🏭 Factory Report System — تقرير المصانع

## طريقة التشغيل (في 3 خطوات بس)

### الخطوة 1: تنزيل المكتبات

```bash
# Backend
cd factory-app/backend
npm install

# Frontend (تانية terminal)
cd factory-app/frontend
npm install
```

### الخطوة 2: تشغيل الـ Backend

```bash
cd factory-app/backend
npm start
# هيشتغل على http://localhost:3001
```

### الخطوة 3: تشغيل الـ Frontend

```bash
cd factory-app/frontend
npm start
# هيفتح تلقائياً على http://localhost:3000
```

---

## الـ Features

### تقرير 1 — Factory Report
- ✅ عرض كل الموديلات مع KPI cards
- ✅ فلتر بالنوع / المرحلة / الحالة
- ✅ إضافة موديل جديد
- ✅ تعديل أي موديل
- ✅ حذف موديل مع تأكيد
- ✅ اضغط على أي سطر لعرض التفاصيل

### تقرير 2 — Timeline
- ✅ جدول Gantt chart للموديلات
- ✅ فلتر بالمرحلة
- ✅ ألوان مختلفة لكل مرحلة

### تقرير 3 — Delay Analysis
- ✅ كل الموديلات المتأخرة
- ✅ Pie chart أسباب التأخير
- ✅ Bar chart تأخير حسب المسؤول

### إدارة المصانع
- ✅ إضافة مصانع جديدة
- ✅ التبديل بين المصانع

---

## هيكل المشروع

```
factory-app/
├── backend/
│   ├── server.js       # Express + SQLite API
│   ├── factory.db      # قاعدة البيانات (بتتعمل تلقائياً)
│   └── package.json
└── frontend/
    ├── src/
    │   ├── App.jsx         # الـ layout الرئيسي
    │   ├── api.js          # API calls
    │   └── components/
    │       ├── UI.jsx      # مكونات مشتركة
    │       ├── Report1.jsx # Factory Report
    │       ├── Report2.jsx # Timeline
    │       ├── Report3.jsx # Delay Analysis
    │       └── ModelForm.jsx # فورم الإضافة/التعديل
    └── package.json
```
