# Migration Guide: moment.js → date-fns

This guide provides common moment.js patterns and their date-fns equivalents.

## Installation

```bash
npm uninstall moment
npm install date-fns
```

## Common Patterns

### 1. Getting Current Date/Time

```javascript
// moment
const now = moment();

// date-fns
const now = new Date();
```

### 2. Formatting Dates

```javascript
// moment
import moment from 'moment';
const formatted = moment().format('YYYY-MM-DD');
const dateTime = moment().format('YYYY-MM-DD HH:mm:ss');

// date-fns
import { format } from 'date-fns';
const formatted = format(new Date(), 'yyyy-MM-dd');
const dateTime = format(new Date(), 'yyyy-MM-dd HH:mm:ss');
```

**Format Token Differences:**
- `YYYY` → `yyyy` (4-digit year)
- `DD` → `dd` (day of month)
- `MM` → `MM` (month)
- `HH` → `HH` (24-hour)
- `hh` → `hh` (12-hour)
- `A` → `a` (AM/PM)

### 3. Parsing Dates

```javascript
// moment
const date = moment('2023-01-15', 'YYYY-MM-DD');

// date-fns
import { parse } from 'date-fns';
const date = parse('2023-01-15', 'yyyy-MM-dd', new Date());
```

### 4. Add/Subtract Time

```javascript
// moment
const tomorrow = moment().add(1, 'days');
const nextWeek = moment().add(7, 'days');
const lastMonth = moment().subtract(1, 'months');

// date-fns
import { addDays, addMonths, subMonths } from 'date-fns';
const tomorrow = addDays(new Date(), 1);
const nextWeek = addDays(new Date(), 7);
const lastMonth = subMonths(new Date(), 1);
```

### 5. Start/End of Time Period

```javascript
// moment
const startOfDay = moment().startOf('day');
const endOfMonth = moment().endOf('month');

// date-fns
import { startOfDay, endOfMonth } from 'date-fns';
const startOfDayDate = startOfDay(new Date());
const endOfMonthDate = endOfMonth(new Date());
```

### 6. Difference Between Dates

```javascript
// moment
const diff = moment(date2).diff(moment(date1), 'days');

// date-fns
import { differenceInDays } from 'date-fns';
const diff = differenceInDays(date2, date1);
```

### 7. Comparison

```javascript
// moment
const isAfter = moment(date1).isAfter(date2);
const isBefore = moment(date1).isBefore(date2);
const isSame = moment(date1).isSame(date2);

// date-fns
import { isAfter, isBefore, isEqual } from 'date-fns';
const after = isAfter(date1, date2);
const before = isBefore(date1, date2);
const same = isEqual(date1, date2);
```

### 8. Validation

```javascript
// moment
const isValid = moment(dateString).isValid();

// date-fns
import { isValid } from 'date-fns';
const valid = isValid(new Date(dateString));
```

### 9. Relative Time (Time Ago)

```javascript
// moment
const timeAgo = moment(date).fromNow();

// date-fns
import { formatDistanceToNow } from 'date-fns';
const timeAgo = formatDistanceToNow(date, { addSuffix: true });
// Result: "3 days ago"
```

### 10. Working with Timezones

```javascript
// moment (with moment-timezone)
const utc = moment.utc();
const la = moment.tz('America/Los_Angeles');

// date-fns (with date-fns-tz)
import { utcToZonedTime, zonedTimeToUtc } from 'date-fns-tz';
const la = utcToZonedTime(new Date(), 'America/Los_Angeles');
```

If you need timezone support:
```bash
npm install date-fns-tz
```

## Complete Example Migration

### Before (moment.js)

```javascript
import moment from 'moment';

function getUserActivity(user) {
  const now = moment();
  const lastLogin = moment(user.lastLoginAt);

  // Format dates
  const formattedDate = lastLogin.format('MMM DD, YYYY');

  // Calculate time difference
  const daysSinceLogin = now.diff(lastLogin, 'days');

  // Check if within last week
  const isRecent = lastLogin.isAfter(moment().subtract(7, 'days'));

  // Get relative time
  const timeAgo = lastLogin.fromNow();

  return {
    formattedDate,
    daysSinceLogin,
    isRecent,
    timeAgo
  };
}
```

### After (date-fns)

```javascript
import { format, differenceInDays, isAfter, subDays, formatDistanceToNow } from 'date-fns';

function getUserActivity(user) {
  const now = new Date();
  const lastLogin = new Date(user.lastLoginAt);

  // Format dates
  const formattedDate = format(lastLogin, 'MMM dd, yyyy');

  // Calculate time difference
  const daysSinceLogin = differenceInDays(now, lastLogin);

  // Check if within last week
  const isRecent = isAfter(lastLogin, subDays(now, 7));

  // Get relative time
  const timeAgo = formatDistanceToNow(lastLogin, { addSuffix: true });

  return {
    formattedDate,
    daysSinceLogin,
    isRecent,
    timeAgo
  };
}
```

## Search and Replace Patterns

Use these regex patterns to help with migration:

1. Find all moment imports:
   ```
   import.*moment
   ```

2. Find moment() calls:
   ```
   moment\(\)
   ```

3. Find moment.format() calls:
   ```
   \.format\(['"](.*?)['"]\)
   ```

## Migration Checklist

- [ ] Install date-fns: `npm install date-fns`
- [ ] Search for all `import moment` statements
- [ ] Replace moment formatting with date-fns format
- [ ] Replace moment arithmetic (add/subtract) with date-fns functions
- [ ] Replace moment comparison methods
- [ ] Replace moment.fromNow() with formatDistanceToNow
- [ ] Update date parsing logic
- [ ] Test all date-related functionality
- [ ] Remove moment from package.json: `npm uninstall moment`
- [ ] Run tests to ensure nothing broke

## Benefits After Migration

- **Bundle Size:** 230KB → 2-10KB (depending on functions used)
- **Tree Shaking:** Only import functions you use
- **Performance:** Faster load times and execution
- **Modern:** Actively maintained and updated
- **TypeScript:** Better TypeScript support

## Common Gotchas

1. **Immutability:** moment.js mutates objects, date-fns does not
   ```javascript
   // moment (mutates)
   const date = moment();
   date.add(1, 'day'); // Mutates date

   // date-fns (immutable)
   const date = new Date();
   const newDate = addDays(date, 1); // Returns new date
   ```

2. **Format tokens are different:** YYYY → yyyy, DD → dd

3. **Parse requires reference date:**
   ```javascript
   parse('2023-01-15', 'yyyy-MM-dd', new Date())
   ```

4. **No chaining:** Use function composition instead
   ```javascript
   // moment
   moment().add(1, 'day').subtract(2, 'hours').format('YYYY-MM-DD');

   // date-fns
   format(subHours(addDays(new Date(), 1), 2), 'yyyy-MM-dd');
   ```

## Resources

- [date-fns Documentation](https://date-fns.org/docs/Getting-Started)
- [Format Token Reference](https://date-fns.org/docs/format)
- [Migration from moment.js](https://github.com/date-fns/date-fns/blob/main/docs/comparison.md)
