# Setup_And_Deploy.bat — kaise use karein

Ye batch file khud check karta hai ki kya missing hai, sirf wahi install karta hai,
phir tumhari site GitHub par khud upload/host kar deta hai.

## Zaroori files (isi folder me hone chahiye)

- `Setup_And_Deploy.bat`
- `Address_Photo_to_Map.html` — **isko copy karke isi folder me `index.html` naam se save karo** (naam badalna zaroori hai)

## Use karna

1. `Setup_And_Deploy.bat` par **double-click** karo
2. Ye khud check karega:
   - Git installed hai ya nahi → nahi hai to khud install karega
   - GitHub CLI installed hai ya nahi → nahi hai to khud install karega
   - (Pehli baar kuch install hua to ek baar batch file **dubara** chalani padegi — isliye khud bata dega)
3. Pehli baar GitHub se login karne ke liye ek browser window khulega — **"Authorize"** dabana
4. Repository ka naam poochega — jo chaho likh do (jaise `address-map-tool`)
5. Baaki sab automatic hota hai:
   - GitHub par repo banega
   - `index.html` upload hogi
   - GitHub Pages ON ho jaayegi
   - Aakhir me tumhari live site ka link + webintoapp.com dono browser me khud khul jaayenge

## Sirf ye ek step manually karna hai

webintoapp.com khulne ke baad:
1. Jo link khud-b-khud khula tha (tumhari live site), wahi copy-paste karo
2. App ka naam do
3. **"Build APK"** dabao
4. APK download karke phone par install karo

(Ye step manual isliye hai kyunki webintoapp.com ek free third-party website hai jiska koi
script/API se automatic control possible nahi hai.)

## Agar error aaye

- **"winget nahi mila"** → Microsoft Store se "App Installer" update karo
- **"repo already exists"** → alag naam try karo, ya GitHub par jaakar purana repo delete karo
- Kisi bhi step me atko to screenshot bhej dena
