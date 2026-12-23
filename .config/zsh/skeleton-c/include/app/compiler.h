
#ifndef APP_COMPILER_H
#define APP_COMPILER_H

#if defined(__STDC_VERSION__) && (__STDC_VERSION__ >= 202311L)
#if defined(__has_c_attribute)
#if __has_c_attribute(maybe_unused)
#define APP_UNUSED [[maybe_unused]]
#endif
#endif
#endif

#ifndef APP_UNUSED
#if defined(__GNUC__) || defined(__clang__)
#if !defined(__has_attribute) || __has_attribute(unused)
#define APP_UNUSED __attribute__((unused))
#else
#define APP_UNUSED
#endif
#else
#define APP_UNUSED
#endif
#endif

#endif
