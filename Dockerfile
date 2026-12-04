# image הבסיס: Linux קטן (Alpine) ש-Node 24 כבר מותקן בו
FROM node:24-alpine

# תיקיית העבודה בתוך ה-image. הפקודות הבאות רצות בה
WORKDIR /app

# קודם רק קבצי התלויות, כדי שההתקנה תישמר ב-cache
COPY package*.json ./

# התקנה מדויקת לפי package-lock.json, בלי תלויות פיתוח
RUN npm ci --omit=dev

# עכשיו שאר הקוד (מה שרשום ב-.dockerignore לא מועתק)
COPY . .

# לא להריץ את האפליקציה כ-root
USER node

# תיעוד בלבד: האפליקציה מאזינה על 5000. את הפורט פותחים ב-docker run -p
EXPOSE 5000

# הפקודה שרצה כשהקונטיינר עולה
CMD ["node", "index.js"]
