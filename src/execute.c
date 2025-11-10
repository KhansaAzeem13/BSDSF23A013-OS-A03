#include "shell.h"
#include <sys/types.h>
#include <sys/wait.h>

void execute(char** arglist) {
    pid_t pid = fork();

    if (pid == -1) {
        perror("fork failed");
        exit(1);
    } 
    else if (pid == 0) {
        // Child process executes the command
        execvp(arglist[0], arglist);
        perror("Command execution failed");
        exit(1);
    } 
    else {
        // Parent waits for the child
        int status;
        waitpid(pid, &status, 0);
    }
}
