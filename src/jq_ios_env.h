#ifndef JQ_IOS_ENV_H
#define JQ_IOS_ENV_H

#include <sys/types.h>

// ios_system pins the command's environment until the next lookup on
// this thread. Consume the snapshot before returning to the interpreter.
extern char *ios_getenv(const char *name);
extern char **environmentVariables(pid_t pid);
extern pid_t ios_currentPid(void);

static inline char **jq_ios_environ(void) {
  return environmentVariables(ios_currentPid());
}

#endif
