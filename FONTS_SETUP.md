# Инструкция по добавлению шрифтов Montserrat

## Шаг 1: Скачать шрифты Montserrat

1. Скачайте шрифты Montserrat с [Google Fonts](https://fonts.google.com/specimen/Montserrat) или другого источника
2. Вам понадобятся следующие файлы (минимум):
   - `Montserrat-Regular.ttf`
   - `Montserrat-Medium.ttf`
   - `Montserrat-SemiBold.ttf`
   - `Montserrat-Bold.ttf`
   - `Montserrat-Light.ttf` (опционально)
   - `Montserrat-ExtraBold.ttf` (опционально)

## Шаг 2: Добавить файлы шрифтов в проект

1. Откройте проект в Xcode
2. Создайте папку `Fonts` в папке `Sledohodus` (если её нет)
3. Перетащите файлы `.ttf` в папку `Fonts` в Xcode
4. В диалоге "Choose options for adding these files":
   - ✅ Отметьте **"Copy items if needed"**
   - ✅ Выберите **"Create groups"** (не "Create folder references")
   - ✅ Убедитесь, что выбран правильный **Target (Sledohodus)**

## Шаг 3: Зарегистрировать шрифты в Info.plist

Поскольку проект использует автоматическую генерацию Info.plist (`GENERATE_INFOPLIST_FILE = YES`), нужно добавить ключ через настройки проекта:

### Через Xcode (рекомендуется)

1. Откройте проект в Xcode
2. Выберите **проект** в навигаторе (верхний элемент)
3. Выберите **Target "Sledohodus"**
4. Перейдите на вкладку **"Info"**
5. Найдите секцию **"Custom iOS Target Properties"**
6. Нажмите **"+"** для добавления нового ключа
7. Введите ключ: `Fonts provided by application` (или `UIAppFonts`)
8. Раскройте массив и добавьте имена файлов шрифтов:
   - `Montserrat-Regular.ttf`
   - `Montserrat-Medium.ttf`
   - `Montserrat-SemiBold.ttf`
   - `Montserrat-Bold.ttf`
   - `Montserrat-Light.ttf` (если используете)
   - `Montserrat-ExtraBold.ttf` (если используете)

**Важно:** Имена файлов должны точно совпадать с именами файлов, которые вы добавили в проект!

## Шаг 4: Проверить имена шрифтов

Важно: имя шрифта в коде может отличаться от имени файла!

Чтобы узнать точное имя шрифта, добавьте временный код в `SledohodusApp.swift`:

```swift
init() {
    // Временный код для проверки имен шрифтов
    for family in UIFont.familyNames.sorted() {
        if family.contains("Montserrat") {
            print("Family: \(family)")
            for name in UIFont.fontNames(forFamilyName: family) {
                print("  Font: \(name)")
            }
        }
    }
}
```

Запустите приложение и проверьте консоль. Обычно имена совпадают с именами файлов, но лучше проверить.

## Шаг 5: Использовать шрифты в коде

После настройки используйте шрифты через helper (`FontHelper.swift`):

```swift
// Простые варианты с размером
Text("Hello")
    .font(.montserrat(size: 17))

Text("Title")
    .font(.montserratBold(size: 28))

// Предустановленные размеры (рекомендуется)
Text("Headline")
    .font(.montserratHeadline)

Text("Body")
    .font(.montserratBody)

Text("Caption")
    .font(.montserratCaption)
```

## Пример обновления существующих Views

Можно обновить `TrackerListView.swift`:

```swift
Text(tracker.label)
    .font(.montserratHeadline)  // вместо .headline
```

И `TrackerDetailView.swift`:

```swift
Text(title)
    .font(.montserratCaption)  // вместо .caption

Text(value)
    .font(.montserratBody)  // вместо .body
```

## Важные замечания

1. **Имена файлов должны точно совпадать** с именами в `UIAppFonts`
2. **Имена шрифтов в коде** обычно совпадают с именами файлов (но лучше проверить через код выше)
3. После добавления шрифтов **пересоберите проект**:
   - Clean Build Folder: `Cmd+Shift+K`
   - Build: `Cmd+B`
4. Если шрифты не отображаются, проверьте:
   - ✅ Файлы добавлены в Target (в File Inspector)
   - ✅ Имена в `UIAppFonts` точно совпадают с именами файлов
   - ✅ Имена шрифтов в `FontHelper.swift` правильные (проверьте через код в Шаге 4)
   - ✅ Проект пересобран после добавления шрифтов

## Доступные методы в FontHelper

- `.montserrat(size:)` - Regular
- `.montserratMedium(size:)` - Medium
- `.montserratSemiBold(size:)` - SemiBold
- `.montserratBold(size:)` - Bold
- `.montserratLight(size:)` - Light
- `.montserratExtraBold(size:)` - ExtraBold

Предустановленные размеры:
- `.montserratTitle` - 28pt Bold
- `.montserratTitle2` - 22pt SemiBold
- `.montserratTitle3` - 20pt SemiBold
- `.montserratHeadline` - 17pt SemiBold
- `.montserratBody` - 17pt Regular
- `.montserratCallout` - 15pt Regular
- `.montserratSubheadline` - 13pt Regular
- `.montserratFootnote` - 12pt Regular
- `.montserratCaption` - 11pt Regular
