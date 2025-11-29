# 🔧 AI Chatbot Troubleshooting Guide

## Your Situation

You've created an API key (`AIzaSyCmhMSGKnuRMDCxuW-nPBOWRNsfFHi4uPk`) but getting "I'm having trouble connecting right now" error.

---

## ✅ Quick Fix Steps

### Step 1: Verify API Key Settings

Your API key might have restrictions. Let's fix it:

1. **Go to Google AI Studio:**
   - Visit: https://aistudio.google.com/app/apikey
   - Sign in with your Google account

2. **Check Your API Key:**
   - Find your key: `AIzaSyCmhMSGKnuRMDCxuW-nPBOWRNsfFHi4uPk`
   - Click on it to see details

3. **Remove Restrictions:**
   - Look for "API restrictions" section
   - Make sure it says **"None"** or **"Unrestricted"**
   - If it has restrictions, click "Edit" and remove them

4. **Save Changes**

---

### Step 2: Try a Fresh API Key

Sometimes it's easier to just create a new one:

1. **Go to:** https://aistudio.google.com/app/apikey

2. **Click "Create API Key"**

3. **Select "Create API key in new project"** (recommended)

4. **Copy the new key** (it will look like: `AIzaSy...`)

5. **In MoodFlow:**
   - Go to AI Chat tab
   - Tap settings icon (⚙️)
   - Paste the NEW key
   - Tap "Save & Start"

---

### Step 3: Check Internet Connection

Make sure you have a stable internet connection:
- Try opening a website in your browser
- Check if other apps can connect
- Try switching between WiFi and mobile data

---

### Step 4: Enable Gemini API

Your API key might not have the Gemini API enabled:

1. **Go to:** https://console.cloud.google.com/apis/library/generativelanguage.googleapis.com

2. **Click "Enable"** (if you see this button)

3. **Wait a few seconds** for it to activate

4. **Try the chat again**

---

## 🔍 Common Issues & Solutions

### Issue 1: "API Key Invalid"
**Solution:** 
- Create a NEW API key
- Make sure it's unrestricted
- Copy the FULL key (including AIza...)

### Issue 2: "API Not Enabled"
**Solution:**
- Go to: https://console.cloud.google.com/
- Enable "Generative Language API"
- Wait 1-2 minutes

### Issue 3: "Quota Exceeded"
**Solution:**
- You've hit the free tier limit (unlikely on first use)
- Wait 1 minute and try again
- Check quota at: https://console.cloud.google.com/

### Issue 4: "Network Error"
**Solution:**
- Check internet connection
- Try again in a few seconds
- Restart the app

---

## 🎯 Recommended Solution (Most Reliable)

**Do this to guarantee it works:**

1. **Visit:** https://aistudio.google.com/app/apikey

2. **Create a BRAND NEW API key:**
   - Click "Create API Key"
   - Choose "Create API key in new project"
   - Wait for it to generate

3. **Copy the ENTIRE key** (should be about 39 characters)

4. **In MoodFlow:**
   - Navigate to AI Chat tab (last tab)
   - Tap the settings icon (⚙️) in top right
   - Clear the old key
   - Paste the new key
   - Tap "Save & Start"

5. **Test it:**
   - Type: "Hello"
   - Wait 3-5 seconds
   - You should get a response!

---

## 📊 What the App Will Show

### If API Key Works:
```
✅ Connected successfully!

Hi! I'm MoodFlow AI, your emotional support companion...
```

### If API Key Has Issues:
```
⚠️ API Key Issue Detected

Your API key might be invalid or restricted...
```

### If Internet Issues:
```
I'm having trouble connecting right now. This could be due to:
• Internet connection issues
• API key problems
...
```

---

## 🔬 Advanced Debugging

### Check Browser Console (if using Chrome):

1. Press `F12` to open Developer Tools
2. Go to "Console" tab
3. Look for error messages when you send a chat
4. Common errors:
   - `API_KEY_INVALID` → Create new key
   - `PERMISSION_DENIED` → Enable API
   - `RESOURCE_EXHAUSTED` → Wait a minute

### Test Your API Key Directly:

You can test if your key works using this URL in your browser:
```
https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent?key=YOUR_API_KEY_HERE
```

Replace `YOUR_API_KEY_HERE` with your actual key.

If it shows an error page, your key has issues.

---

## ✅ Verification Checklist

Before asking for help, verify:

- [ ] API key is copied correctly (no spaces)
- [ ] API key starts with `AIza`
- [ ] API key is about 39 characters long
- [ ] Internet connection is working
- [ ] You're using the latest code (with improved error messages)
- [ ] You've tried creating a fresh API key
- [ ] You've waited at least 30 seconds after creating the key

---

## 🆘 Still Not Working?

### Option 1: Use a Different Browser
Try running the app in a different browser:
```bash
flutter run -d edge  # Try Edge instead of Chrome
```

### Option 2: Check API Status
Visit: https://status.cloud.google.com/
Make sure Google Cloud services are operational.

### Option 3: Wait and Retry
Sometimes new API keys take a few minutes to activate:
- Wait 5 minutes
- Restart the app
- Try again

### Option 4: Create New Google Cloud Project
1. Go to: https://console.cloud.google.com/
2. Create a new project
3. Enable Generative Language API
4. Create API key in that project

---

## 💡 Pro Tips

1. **Keep your API key safe** - Don't share it publicly
2. **One key is enough** - You don't need multiple keys
3. **Free tier is generous** - 60 requests/minute is plenty
4. **First message is slowest** - Initialization takes 2-3 seconds
5. **Subsequent messages are fast** - Usually under 1 second

---

## 🎯 Expected Behavior

### When It Works:
1. You type a message
2. See "Thinking..." indicator
3. Get AI response in 1-3 seconds
4. Can have unlimited conversations

### What You Can Ask:
- "How are you?"
- "I'm feeling anxious"
- "Analyze my mood patterns"
- "Give me a coping strategy"
- Anything about your emotions!

---

## 📞 Quick Reference

**Get API Key:** https://aistudio.google.com/app/apikey  
**Enable API:** https://console.cloud.google.com/apis/library/generativelanguage.googleapis.com  
**Check Status:** https://status.cloud.google.com/  
**Documentation:** https://ai.google.dev/docs  

---

## 🎉 Once It Works

You'll be able to:
- ✅ Have unlimited AI conversations
- ✅ Get mood pattern analysis
- ✅ Receive personalized advice
- ✅ Use quick action prompts
- ✅ Get crisis support if needed

The AI will know your mood history and provide context-aware support!

---

**Most likely solution: Create a brand new API key and make sure it's unrestricted!** 🔑✨
