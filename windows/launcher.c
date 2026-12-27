/* Small launcher: starts editors.exe from the same folder, adding LAUNCH_ARG. */
#include <windows.h>
#include <wchar.h>
int WINAPI wWinMain(HINSTANCE h, HINSTANCE p, PWSTR args, int show)
{
    static wchar_t dir[MAX_PATH], exe[MAX_PATH + 32], cmd[32768];
    STARTUPINFOW si = { sizeof(si) };
    PROCESS_INFORMATION pi;
    wchar_t *slash;
    DWORD n = GetModuleFileNameW(NULL, dir, MAX_PATH);
    if (!n || n >= MAX_PATH || !(slash = wcsrchr(dir, L'\\'))) return 1;
    *slash = 0;
    swprintf(exe, MAX_PATH + 32, L"%ls\\editors.exe", dir);
    /* the engine DLLs live in the converter subfolder */
    {
        static wchar_t path[65536];
        int used = swprintf(path, 65536, L"%ls\\converter;%ls;", dir, dir);
        GetEnvironmentVariableW(L"PATH", path + used, 65536 - used);
        SetEnvironmentVariableW(L"PATH", path);
    }
    /* a file passed in takes priority over creating a new one */
    swprintf(cmd, 32768, L"\"%ls\" %ls", exe, *args ? args : LAUNCH_ARG);
    if (!CreateProcessW(exe, cmd, NULL, NULL, FALSE, 0, NULL, NULL, &si, &pi)) {
        MessageBoxW(NULL, L"editors.exe could not be started.", L"KRYOFFICE", MB_ICONERROR);
        return 1;
    }
    CloseHandle(pi.hThread);
    CloseHandle(pi.hProcess);
    return 0;
}
