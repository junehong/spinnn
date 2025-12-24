# Dependency Audit Report

**Project:** spinnn
**Date:** 2025-12-24
**Total Dependencies:** 578 packages (177 production, 399 dev)

---

## Executive Summary

The audit revealed **3 high-severity security vulnerabilities**, several **outdated packages with available updates**, and opportunities to **reduce bundle size** by replacing deprecated or bloated dependencies.

### Key Findings:
- ⚠️ **3 HIGH severity vulnerabilities** requiring immediate attention
- 📦 **9 packages with available updates** (3 major versions)
- 🗑️ **1 deprecated package** (moment.js)
- 💾 **Potential bundle size reduction** of ~230KB+ by replacing moment.js

---

## 🚨 Security Vulnerabilities (CRITICAL)

### 1. nodemon - Regular Expression Denial of Service (ReDoS)
- **Severity:** HIGH (CVSS 7.5)
- **Current Version:** 2.0.20
- **Fixed Version:** 3.1.11
- **Impact:** Affects development environment only
- **CVE:** [GHSA-c2qf-rxjj-qqgw](https://github.com/advisories/GHSA-c2qf-rxjj-qqgw)
- **Affected Package Chain:** nodemon → simple-update-notifier → semver

**Recommendation:** Upgrade to nodemon@^3.1.11
```bash
npm install --save-dev nodemon@^3.1.11
```

---

## 📦 Outdated Packages

### High Priority Updates (Security/Stability)

#### axios: 1.6.0 → 1.13.2
- **Type:** Patch/Minor updates
- **Breaking Changes:** None expected
- **Reason:** Bug fixes and security improvements
```bash
npm install axios@^1.13.2
```

### Major Version Updates (Breaking Changes)

#### 1. express: 4.18.2 → 5.2.1
- **Type:** Major version upgrade
- **Breaking Changes:** YES - Significant API changes
- **Recommendation:** Research breaking changes before upgrading
- **Note:** Express 5 has been in development for years. Only upgrade if you need new features.
- **Action:** Consider staying on v4 for stability unless specific v5 features are needed

#### 2. mongoose: 7.0.0 → 9.0.2
- **Type:** Major version upgrade (7 → 9)
- **Breaking Changes:** YES - Multiple versions skipped
- **Recommendation:** Review migration guides for v8 and v9
```bash
npm install mongoose@^9.0.2  # After reviewing migration guide
```

#### 3. dotenv: 16.0.3 → 17.2.3
- **Type:** Major version upgrade
- **Breaking Changes:** Minimal - mostly internal
- **Recommendation:** Safe to upgrade
```bash
npm install dotenv@^17.2.3
```

#### 4. bcrypt: 5.1.0 → 6.0.0
- **Type:** Major version upgrade
- **Breaking Changes:** May affect Node.js version compatibility
- **Recommendation:** Check Node.js version requirements before upgrading
```bash
npm install bcrypt@^6.0.0
```

### DevDependencies Updates

#### eslint: 8.36.0 → 9.x
- **Type:** Major version upgrade
- **Breaking Changes:** Flat config system (major change)
- **Recommendation:** Research flat config before upgrading
- **Current Status:** 8.x is stable, upgrade when ready for new config system

#### prettier: 2.8.4 → 3.x
- **Type:** Major version upgrade
- **Breaking Changes:** Some formatting changes
- **Recommendation:** Safe to upgrade, but expect formatting differences
```bash
npm install --save-dev prettier@^3.4.2
```

#### webpack: 5.75.0 → 5.x (latest patch)
- **Type:** Patch updates within v5
- **Breaking Changes:** None
- **Recommendation:** Update to latest 5.x
```bash
npm install --save-dev webpack@^5.97.1
```

#### jest: 29.5.0 → 30.x
- **Type:** Major version available
- **Breaking Changes:** Check release notes
- **Recommendation:** Review changelog before upgrading

---

## 🗑️ Deprecated & Bloated Dependencies

### 1. moment.js - DEPRECATED (CRITICAL)

**Status:** ⛔ Project is in maintenance mode (no new features since 2020)

**Current Impact:**
- Bundle size: ~230KB (minified + gzip: ~71KB)
- No longer actively maintained
- Better alternatives available

**Recommended Replacements:**

#### Option A: date-fns (Recommended)
- Modular design (import only what you need)
- Tree-shakeable (~2KB per function)
- Modern API
- Actively maintained
```bash
npm uninstall moment
npm install date-fns
```

**Migration example:**
```javascript
// Before (moment)
const now = moment();
const formatted = moment().format('YYYY-MM-DD');

// After (date-fns)
import { format } from 'date-fns';
const formatted = format(new Date(), 'yyyy-MM-dd');
```

#### Option B: dayjs
- Very similar API to moment (easier migration)
- Small size (~2KB)
- Plugin system
```bash
npm uninstall moment
npm install dayjs
```

### 2. lodash - Consider Optimization

**Current Impact:**
- Full lodash bundle: ~70KB (minified + gzip: ~25KB)
- Many functions can be replaced with native ES6+ methods

**Recommendations:**

#### Option A: Use lodash-es (ES modules - tree-shakeable)
```bash
npm uninstall lodash
npm install lodash-es
```

#### Option B: Import specific functions only
```javascript
// Instead of
import _ from 'lodash';

// Use
import debounce from 'lodash/debounce';
import throttle from 'lodash/throttle';
```

#### Option C: Replace with native methods where possible
```javascript
// lodash → native equivalents
_.map(arr, fn)         → arr.map(fn)
_.filter(arr, fn)      → arr.filter(fn)
_.includes(arr, val)   → arr.includes(val)
_.keys(obj)            → Object.keys(obj)
_.values(obj)          → Object.values(obj)
_.assign(obj1, obj2)   → Object.assign(obj1, obj2) or {...obj1, ...obj2}
```

---

## 📊 Dependency Analysis

### Total Package Count: 578
- **Production:** 177 packages
- **Development:** 399 packages
- **Optional:** 4 packages

### Bundle Size Concerns:
1. **moment.js** - 230KB → Replace with date-fns/dayjs (2KB)
2. **lodash** - 70KB → Use lodash-es or native methods
3. **Potential savings:** 250KB+ in production bundle

---

## ✅ Recommended Action Plan

### Phase 1: Immediate (Security Fixes)
```bash
# Fix security vulnerabilities
npm install --save-dev nodemon@^3.1.11

# Update axios (safe patch/minor update)
npm install axios@^1.13.2
```

### Phase 2: Replace Deprecated Packages
```bash
# Replace moment.js with date-fns
npm uninstall moment
npm install date-fns

# Update code to use date-fns instead of moment
# (Search for all moment() usages and replace)
```

### Phase 3: Safe Major Updates
```bash
# Safe major version updates
npm install dotenv@^17.2.3
npm install bcrypt@^6.0.0  # After checking Node.js compatibility
npm install --save-dev prettier@^3.4.2
npm install --save-dev webpack@^5.97.1
```

### Phase 4: Optimize lodash
```bash
# Switch to lodash-es for better tree-shaking
npm uninstall lodash
npm install lodash-es

# OR audit lodash usage and replace with native methods
```

### Phase 5: Evaluate Major Updates (Research Required)
- **express v5:** Review breaking changes, test thoroughly
- **mongoose v9:** Review v8 and v9 migration guides
- **eslint v9:** Learn flat config system
- **jest v30:** Review changelog

---

## 🔍 Additional Recommendations

### 1. Add npm-check-updates for ongoing monitoring
```bash
npm install -g npm-check-updates
ncu  # Check for updates
ncu -u  # Update package.json (review before installing)
```

### 2. Implement automated security scanning
- Use `npm audit` in CI/CD pipeline
- Consider GitHub Dependabot for automated PR updates
- Set up Snyk or similar security monitoring

### 3. Establish dependency update policy
- Review and update dependencies monthly
- Pin major versions, allow minor/patch updates
- Test thoroughly before merging dependency updates

### 4. Bundle size monitoring
- Use `webpack-bundle-analyzer` to visualize bundle size
```bash
npm install --save-dev webpack-bundle-analyzer
```

### 5. Consider peer dependencies
- Ensure peer dependency versions are compatible
- Use `npm ls` to check for version conflicts

---

## 📝 Updated package.json (Recommended)

See `package.json.recommended` for the suggested dependency versions after implementing Phase 1-3 changes.

---

## Summary of Changes

**Immediate Actions:**
- ✅ Fix 3 high-severity vulnerabilities (nodemon)
- ✅ Update axios for security
- ✅ Replace moment.js with date-fns
- ✅ Optimize or replace lodash

**Expected Benefits:**
- 🔒 Eliminate all known security vulnerabilities
- 📦 Reduce bundle size by 250KB+
- 🚀 Improve build times with modern, maintained packages
- 🔄 Better tree-shaking with ES modules

**Estimated Time:**
- Phase 1: 15 minutes
- Phase 2: 2-4 hours (moment.js migration)
- Phase 3: 30 minutes
- Phase 4: 1-2 hours (lodash optimization)

---

**Report Generated:** 2025-12-24
**Next Audit Recommended:** 2026-01-24 (monthly)
